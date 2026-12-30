/* Binary-safe platform services for the Linux adapter. */
#include <string.h>

#include <curl/curl.h>
#include <openssl/evp.h>
#include <openssl/rand.h>
#include <zlib.h>
#include <lua.h>
#include <lauxlib.h>

#define POST_LIMIT 65536
#define RESPONSE_LIMIT 131072
#define MD5_CTX_NAME "luagram.md5_context"

static int fail(lua_State *L, const char *error) {
    lua_pushnil(L);
    lua_pushstring(L, error);
    return 2;
}

static int random_bytes(lua_State *L) {
    lua_Integer count = luaL_checkinteger(L, 1);
    unsigned char buffer[1024];
    luaL_argcheck(L, count > 0 && count <= (lua_Integer)sizeof buffer, 1, "expected 1-1024");
    if (RAND_bytes(buffer, (int)count) != 1) return luaL_error(L, "random unavailable");
    lua_pushlstring(L, (const char *)buffer, (size_t)count);
    OPENSSL_cleanse(buffer, sizeof buffer);
    return 1;
}

static int digest(lua_State *L, const EVP_MD *algorithm) {
    size_t len;
    luaL_checktype(L, 1, LUA_TSTRING);
    const char *input = lua_tolstring(L, 1, &len);
    unsigned char result[EVP_MAX_MD_SIZE];
    unsigned int count;
    if (!EVP_Digest(input, len, result, &count, algorithm, NULL))
        return luaL_error(L, "digest unavailable");
    lua_pushlstring(L, (const char *)result, count);
    return 1;
}

static int sha1(lua_State *L) { return digest(L, EVP_sha1()); }
static int sha256(lua_State *L) { return digest(L, EVP_sha256()); }
static int md5(lua_State *L) { return digest(L, EVP_md5()); }

/* Telegram SRP takes PH1, a 32-byte binary hash, never the user's raw password. */
static int pbkdf2_sha512(lua_State *L) {
    size_t ph1_len, salt_len;
    luaL_checktype(L, 1, LUA_TSTRING);
    luaL_checktype(L, 2, LUA_TSTRING);
    const char *ph1 = lua_tolstring(L, 1, &ph1_len);
    const unsigned char *salt = (const unsigned char *)lua_tolstring(L, 2, &salt_len);
    lua_Integer iterations = luaL_checkinteger(L, 3);
    luaL_argcheck(L, ph1_len == 32, 1, "expected 32 bytes");
    luaL_argcheck(L, salt_len > 0 && salt_len <= 256, 2, "invalid SRP salt size");
    luaL_argcheck(L, iterations == 100000, 3, "expected 100000 iterations");
    unsigned char result[64];
    int ok = PKCS5_PBKDF2_HMAC(ph1, (int)ph1_len, salt, (int)salt_len,
                               (int)iterations, EVP_sha512(), (int)sizeof result, result);
    if (ok == 1) lua_pushlstring(L, (const char *)result, sizeof result);
    OPENSSL_cleanse(result, sizeof result);
    if (ok != 1) return luaL_error(L, "PBKDF2 unavailable");
    return 1;
}

/* Telegram small-file checksums, streamed to avoid retaining the upload. */
static int md5_close(lua_State *L) {
    EVP_MD_CTX **p = luaL_checkudata(L, 1, MD5_CTX_NAME);
    EVP_MD_CTX_free(*p);
    *p = NULL;
    return 0;
}

static int md5_chunk(lua_State *L) {
    EVP_MD_CTX **p = luaL_checkudata(L, lua_upvalueindex(1), MD5_CTX_NAME);
    if (!*p) return luaL_error(L, "digest already finalized");
    if (lua_isnoneornil(L, 1)) {
        unsigned char result[EVP_MAX_MD_SIZE];
        unsigned int count;
        int ok = EVP_DigestFinal_ex(*p, result, &count);
        EVP_MD_CTX_free(*p);
        *p = NULL;
        if (!ok) return luaL_error(L, "digest finalization failed");
        lua_pushlstring(L, (const char *)result, count);
    } else {
        size_t len;
        luaL_checktype(L, 1, LUA_TSTRING);
        const char *chunk = lua_tolstring(L, 1, &len);
        if (!EVP_DigestUpdate(*p, chunk, len)) return luaL_error(L, "digest update failed");
        lua_pushboolean(L, 1);
    }
    return 1;
}

static int md5_new(lua_State *L) {
    EVP_MD_CTX **p = lua_newuserdata(L, sizeof *p);
    *p = NULL;
    luaL_setmetatable(L, MD5_CTX_NAME);
    *p = EVP_MD_CTX_new();
    if (!*p || !EVP_DigestInit_ex(*p, EVP_md5(), NULL))
        return luaL_error(L, "MD5 checksum unavailable");
    lua_pushcclosure(L, md5_chunk, 1);
    return 1;
}

/* OpenSSL supplies AES-256. IGE feedback is the same as in luagram/aes.lua. */
static int ige(lua_State *L) {
    size_t len, key_len, iv_len;
    for (int i = 1; i <= 3; i++) luaL_checktype(L, i, LUA_TSTRING);
    const unsigned char *data = (const unsigned char *)lua_tolstring(L, 1, &len);
    const unsigned char *key = (const unsigned char *)lua_tolstring(L, 2, &key_len);
    const unsigned char *iv = (const unsigned char *)lua_tolstring(L, 3, &iv_len);
    int decrypt = lua_toboolean(L, 4);
    luaL_argcheck(L, len <= RESPONSE_LIMIT && len % 16 == 0, 1, "invalid size");
    luaL_argcheck(L, key_len == 32, 2, "expected 32 bytes");
    luaL_argcheck(L, iv_len == 32, 3, "expected 32 bytes");
    unsigned char *output = lua_newuserdata(L, len + EVP_MAX_BLOCK_LENGTH);
    const unsigned char *prev_out = iv + (decrypt ? 16 : 0);
    const unsigned char *prev_in = iv + (decrypt ? 0 : 16);
    EVP_CIPHER_CTX *ctx = EVP_CIPHER_CTX_new();
    int ok = ctx && EVP_CipherInit_ex(ctx, EVP_aes_256_ecb(), NULL, key, NULL, !decrypt)
             && EVP_CIPHER_CTX_set_padding(ctx, 0);
    int written;
    unsigned char block[16];
    for (size_t i = 0; ok && i < len; i += 16) {
        for (int j = 0; j < 16; j++) block[j] = data[i+j] ^ prev_out[j];
        ok = EVP_CipherUpdate(ctx, output+i, &written, block, 16) && written == 16;
        if (!ok) break;
        for (int j = 0; j < 16; j++) output[i+j] ^= prev_in[j];
        prev_out = output+i;
        prev_in = data+i;
    }
    ok = ok && EVP_CipherFinal_ex(ctx, output+len, &written) && written == 0;
    EVP_CIPHER_CTX_free(ctx);
    OPENSSL_cleanse(block, sizeof block);
    if (ok) lua_pushlstring(L, (const char *)output, len);
    OPENSSL_cleanse(output, len);
    if (!ok) return luaL_error(L, "AES unavailable");
    return 1;
}

static int gunzip(lua_State *L) {
    size_t input_len;
    luaL_checktype(L, 1, LUA_TSTRING);
    const char *data = lua_tolstring(L, 1, &input_len);
    lua_Integer cap = luaL_optinteger(L, 2, RESPONSE_LIMIT);
    if (input_len > RESPONSE_LIMIT || cap < 0 || cap > RESPONSE_LIMIT)
        return fail(L, "limit_exceeded");
    z_stream stream = {0};
    stream.next_in = (Bytef *)data;
    stream.avail_in = (uInt)input_len;
    stream.avail_out = (uInt)cap + 1;
    Bytef *output = lua_newuserdata(L, stream.avail_out);
    stream.next_out = output;
    if (inflateInit2(&stream, MAX_WBITS + 16) != Z_OK)
        return fail(L, "decompression_failed");
    int status = inflate(&stream, Z_FINISH);
    inflateEnd(&stream);
    if (stream.total_out > (uLong)cap) return fail(L, "limit_exceeded");
    if (status != Z_STREAM_END || stream.avail_in != 0)
        return fail(L, "invalid_gzip");
    lua_pushlstring(L, (const char *)output, stream.total_out);
    return 1;
}

struct response {
    size_t length;
    char bytes[RESPONSE_LIMIT];
};

static size_t receive(char *data, size_t size, size_t n, void *user) {
    struct response *r = user;
    if (!size || n > (sizeof r->bytes - r->length) / size) return 0;
    size_t length = n * size;
    memcpy(r->bytes + r->length, data, length);
    r->length += length;
    return length;
}

static int approved(const char *url, size_t n) {
    static const char *const allowed[] = {
#define DC(s) "https://" s ".web.telegram.org/apiw1", "https://" s ".web.telegram.org/apiw_test1", \
              "https://" s ".web.telegram.org/api", "https://" s ".web.telegram.org/api_test"
        DC("pluto"), DC("venus"), DC("aurora"), DC("vesta"), DC("flora")
#undef DC
    };
    for (size_t i = 0; i < sizeof allowed / sizeof allowed[0]; i++) {
        if (n == strlen(allowed[i]) && memcmp(url, allowed[i], n) == 0) return 1;
    }
    return 0;
}

static int post(lua_State *L) {
    size_t n;
    if (lua_type(L, 1) != LUA_TSTRING) return fail(L, "invalid_endpoint");
    const char *url = lua_tolstring(L, 1, &n);
    if (!approved(url, n)) return fail(L, "invalid_endpoint");
    if (lua_type(L, 2) != LUA_TSTRING) return fail(L, "invalid_body");
    const char *data = lua_tolstring(L, 2, &n);
    if (!n || n > POST_LIMIT) return fail(L, "invalid_body");
    struct response *r = lua_newuserdata(L, sizeof *r);
    r->length = 0;
    CURL *curl = curl_easy_init();
    if (!curl) return fail(L, "io_error");
    struct curl_slist header = {"Content-Type: application/octet-stream", NULL};
    long status = 0;
    CURLcode rc;
#define SET(option, value) do { if ((rc = curl_easy_setopt(curl, option, value))) goto done; } while (0)
    SET(CURLOPT_URL, url);
    SET(CURLOPT_FOLLOWLOCATION, 0L);
    SET(CURLOPT_SSL_VERIFYHOST, 2L);
    SET(CURLOPT_SSL_VERIFYPEER, 1L);
    SET(CURLOPT_SSLVERSION, (long)CURL_SSLVERSION_TLSv1_2);
    SET(CURLOPT_HTTP_VERSION, (long)CURL_HTTP_VERSION_1_1);
    SET(CURLOPT_POSTFIELDSIZE, (long)n);
    SET(CURLOPT_POSTFIELDS, data);
    SET(CURLOPT_HTTPHEADER, &header);
    SET(CURLOPT_WRITEFUNCTION, receive);
    SET(CURLOPT_WRITEDATA, r);
    SET(CURLOPT_NOSIGNAL, 1L);
    SET(CURLOPT_CONNECTTIMEOUT, 10L);
    SET(CURLOPT_TIMEOUT, 30L);
#undef SET
    rc = curl_easy_perform(curl);
    if (rc == CURLE_OK) rc = curl_easy_getinfo(curl, CURLINFO_RESPONSE_CODE, &status);
done:
    curl_easy_cleanup(curl);
    if (rc == CURLE_OPERATION_TIMEDOUT) return fail(L, "timeout");
    if (rc == CURLE_WRITE_ERROR) return fail(L, "limit_exceeded");
    if (rc != CURLE_OK) return fail(L, "io_error");
    if (status != 200) {
        lua_pushnil(L);
        lua_pushfstring(L, "http_%d", (int)status);
        return 2;
    }
    if (!r->length) return fail(L, "invalid_response");
    lua_pushlstring(L, r->bytes, r->length);
    return 1;
}

int luaopen_luagram_linux_native(lua_State *L) {
    static const luaL_Reg functions[] = {
        {"random", random_bytes}, {"sha1", sha1}, {"sha256", sha256}, {"ige", ige},
        {"pbkdf2_sha512", pbkdf2_sha512},
        {"md5", md5}, {"md5_new", md5_new}, {"gunzip", gunzip}, {"post", post},
        {NULL, NULL}
    };
    luaL_checkversion(L);
    if (curl_global_init(CURL_GLOBAL_DEFAULT)) return luaL_error(L, "libcurl unavailable");
    luaL_newmetatable(L, MD5_CTX_NAME);
    lua_pushcfunction(L, md5_close);
    lua_setfield(L, -2, "__gc");
    lua_pop(L, 1);
    luaL_newlib(L, functions);
    return 1;
}

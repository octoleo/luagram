/* Optional POSIX binding to TDLib's modern, process-wide JSON interface.
 * https://github.com/tdlib/td/blob/master/td/telegram/td_json_client.h
 */
#include <dlfcn.h>
#include <limits.h>
#include <math.h>
#include <string.h>

#include <lua.h>
#include <lauxlib.h>

typedef struct {
    int (*create)(void);
    void (*send)(int, const char *);
    const char *(*receive)(double);
    const char *(*execute)(const char *);
} td_api;

static td_api *api(lua_State *L) {
    return lua_touserdata(L, lua_upvalueindex(1));
}

static const char *checked_string(lua_State *L, int index) {
    size_t length;
    luaL_checktype(L, index, LUA_TSTRING);
    const char *str = lua_tolstring(L, index, &length);
    luaL_argcheck(L, length > 0 && !memchr(str, '\0', length), index,
                  "expected a nonempty string without NUL bytes");
    return str;
}

static int create_client_id(lua_State *L) {
    int id = api(L)->create();
    if (id <= 0) return luaL_error(L, "TDLib client creation failed");
    lua_pushinteger(L, id);
    return 1;
}

static int send_request(lua_State *L) {
    lua_Integer id = luaL_checkinteger(L, 1);
    luaL_argcheck(L, id > 0 && id <= INT_MAX, 1, "invalid client id");
    api(L)->send((int)id, checked_string(L, 2));
    return 0;
}

static int receive_response(lua_State *L) {
    double timeout = luaL_checknumber(L, 1);
    luaL_argcheck(L, isfinite(timeout) && timeout >= 0 && timeout <= 86400,
                  1, "invalid timeout in seconds");
    /* lua_pushstring takes a copy before another TDLib call can invalidate
       the borrowed pointer. It pushes nil on timeout (NULL). */
    lua_pushstring(L, api(L)->receive(timeout));
    return 1;
}

static int execute_request(lua_State *L) {
    lua_pushstring(L, api(L)->execute(checked_string(L, 1)));
    return 1;
}

static const luaL_Reg exports[] = {
    { "td_create_client_id", create_client_id },
    { "td_send", send_request },
    { "td_receive", receive_response },
    { "td_execute", execute_request },
    { NULL, NULL }
};

static int open_library(lua_State *L) {
    const char *path = "libtdjson.so";
    if (!lua_isnoneornil(L, 1)) {
        path = checked_string(L, 1);
        luaL_argcheck(L, path[0] == '/', 1, "expected an absolute library path");
    }

    void *handle = dlopen(path, RTLD_LOCAL | RTLD_NOW);
    if (!handle) return luaL_error(L, "cannot load libtdjson: %s", dlerror());
    /* POSIX defines dlsym for function symbols. Copy each pointer into
       its typed slot without an ISO C object-to-function pointer cast. */
    td_api loaded;
#define RESOLVE(field, name) do { \
    void *symbol = dlsym(handle, name); \
    _Static_assert(sizeof loaded.field == sizeof symbol, "POSIX pointers required"); \
    memcpy(&loaded.field, &symbol, sizeof symbol); \
} while (0)
    RESOLVE(create, "td_create_client_id");
    RESOLVE(send, "td_send");
    RESOLVE(receive, "td_receive");
    RESOLVE(execute, "td_execute");
#undef RESOLVE
    if (!loaded.create || !loaded.send || !loaded.receive || !loaded.execute) {
        dlclose(handle);
        return luaL_error(L, "libtdjson lacks the modern JSON API");
    }

    /* Keep the library loaded for process lifetime. TDLib owns worker threads,
       which may still be running when Lua garbage-collects the function table. */
    loaded.execute("{\"@type\":\"setLogVerbosityLevel\",\"new_verbosity_level\":0}");
    lua_newtable(L);
    td_api *functions = lua_newuserdata(L, sizeof(td_api));
    *functions = loaded;
    luaL_setfuncs(L, exports, 1);
    return 1;
}

int luaopen_luagram_tdjson(lua_State *L) {
    luaL_checkversion(L);
    lua_pushcfunction(L, open_library);
    return 1;
}

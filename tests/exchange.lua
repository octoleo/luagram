-- Synthetic production-format transcript, generated independently with
-- Python int.to_bytes / pow, hashlib and OpenSSL AES via cryptography.
-- The two public challenge values come from Telegram's samples-auth_key.
-- Every nonce, exponent and salt here uses a deterministic counting sequence.
-- Digest lookups keyed by their exact input keep this suite native-free.
local exchange = require("luagram.exchange")
local big = require("luagram.big")
local session = require("luagram.session")
local aes = require("luagram.aes")
local function hex(text)
    return (text:gsub("%s", ""):gsub("..", function(pair) return string.char(tonumber(pair, 16)) end))
end

local function sequence(offset, size)
    local t = {}
    for i = 1, size do t[i] = string.char((i - 1 + offset) % 256) end
    return table.concat(t)
end

local function word(n) return string.pack("<I4", n) end
local function long(s) return word(#s * 256 + 254) .. s end
local function flip(s, i) return s:sub(1,i-1) .. string.char(s:byte(i) ~ 1) .. s:sub(i+1) end

local rejected_padding_hash = hex("68210b35e71549f116fde9772f9e1744edbbcea7b4018ece7884691c347ae4e6")
local rejected_mask_hash = hex("f9912af920e52561f15b5a3fac88a403ac7825e72a3940a9b4d14b46a66ad49d")
local rejected_encrypted = hex([[
    90edf55b098f410efa841d3d004db192113b223b6c0d6c4107075ebcb7871441e602a5ed04a3015c387b59ea038f8293
    728a3867923d13c7ee8ce2f96774857dea88b5fd7f286023762cb0eec0e55fd758e271c9abe540d2d3b4f1dfcb03f770
    a6cdaa80d76d23c61756d9828e03cb37a89873df40241ba4e7150f94e6cce4f1f140c7d6f7c59a0a188f85179da823a1
    359c7884cd71fadfc43ffeb0c4e82d9c5e86bf908b3165dd354101dfeffb1f00ff4ba5f461b89b6702b146581060f971
    9cc13298f1d190b48da7dfef3eab2c372a355bd770327de30b46b1cdb69920e9
]])
local padding_offset = 1
local padding_hash = hex("cdab9b53fd7d3be0b61332b670dab1d9dfe2755ca20f685fed004f665f2fe659")
local mask_hash = hex("240693fd89e543eeceb6b86e2b2a1a163309c15cac03bb78a65e70504515cc72")
local encrypted = hex([[
    1a675b823c775d577bf62d55e92ac6fbf12f7d49f5fdeb74b8434b30a6b5a27899ce50ea89710d6c2bd74b2ea623af76
    2fb343f0f0a88950da018dd93a8d7ef30f19cb5d39904841208b2652f936281001a3b3b7a3c7828f5b7b85e47d96cce1
    224855b6f8a9faf0e5e04460941b54f19a23600fb343f088e09c44311726bb5e5a3c26a2911b14e339376d3ff40f5124
    1d062d7929c55e78e9d2921d61a1b0c9f4bd5e34cd7f5177f6b6a494682c26e5da8eb67ae33e30be05ef25471ac117ef
    d24a8f987a5d90ca8f0fec9714c9807fbd8343ca1296a2486e1e5aea3d71cab1
]])
local rsa_block = hex([[
    9e1ad9e8d860004bb13b5dd45f3a30086c53b3f246dbf54da7fdeb0e831ae26cd19a6ef3bcef68328bfce01c2ddf2667
    b6f41984c5924148f70fc4bb04d64aad3ebabd14d7a4b7c1acc0e53e751f8968e9c95b202cce962a7aa9d504c11b9cd8
    1c845a40fc146e061ad163d82f7a5675f21e5c744b5e24e46f9fe19f17360809880fd2e7cf73ae2f736afe967524dcdc
    0be51c34d91f78c61c9d9835b98b79be208461c6f43a0347c1faf84eadc8fe00f83104e0c8858b035090cddabb207e70
    8c451b33ee9bdac5aee1068f977d706b04b03f2fa92d9429dd85d6b90513764da8bd988dab76990e37a2155dd160af02
    c9463028d1b79231c490c4cb672487e9
]])

local ga = hex([[
    5472e1983402f6bd53aae061d3b2832673ee2f75a9f1614497d6b72c1fefb7bce97659c6807185789b47d6bbdfa6ba68
    da4b338e32146461c69bdddc7d9855c36f23160a0ce965f0b9d3bfa72e33f4ae1dec35a674fb843684a557d710ef9bc1
    7617affe5a2846b62bef497666be5625ca10b80d6fdd9fcd24341a90ee9e76ab161e2a7b2665e500d4a9c15d075181c0
    6fc4112bcfd2bdb9b3ccfabe64a28af1594a12839151e2b036b1b9b5ff1aa6998fe6a737adedd4c6dff9fb5e5101a635
    bc2b69aec8ddc0c7ca0c9d12a0b49fd82929c758e52daebc5a1e29c94d5d0f324bd1951b7cb5924f006b1c2973dda8c5
    a1a2ae01bbe95ff890a3980f6a62869d
]])
local answer_hash = hex("319b402f677be18364f62c98a1ee5b1c8f483d08")
local server_block = hex([[
    330914bbcf0e057bad4f8c5fa97e967403bd43b2338c39c2d206264fbb970c7a6cc35dc1ca63485da6e3a5594cfbdaa7
    fa2feef82bb2200de0d9c660248ee9ccb3d62f23eb765c483adf54b6a64160e785262283fde06d4970c463ee739c7240
    d19f7bed9cdafc5a64f68780975edf38f95e942fbb094858cd83aa067774279d4ac39bb70a7534989d47f7feb68fe072
    72fbe369ecc1a1004a4c0ea72e95025f8e8ae3155056ae69ff7a64e30395d175e77bca4835db988fdc1b7ad3a3c3a1fb
    ebef24c1864b383e4344c63bbf920ba24afeb582b9b7b3e56a10501bc078067e8fff6896d470f6b0663b7026e0731333
    ffb949d7a835502e7ccdb0ec2731aab2c6fc3a99b21acaaca5959feddf89ca8de7ec550ba2cd1b62c28d1ece8cc36850
    96f11a59ec22485a5446d0d3f8e2761f113014fda0142f557ffb6ea9e098c3dc9d7dc816c6b0177def56f4a262f5ce96
    2d2a75c16c284e568f2dbcd008ed4e9b1326825a9347723afcf045d201a7bb3b992f3c192313a35838c7e56f8d7fd21a
    bce77af6d38804c19d73d55be020c1b221827aaa3bca4902e9858101b7d2e0f9cb1861d502dce1e4e525699ddef93a18
    ccb2abfe5a66f8bb89e27022c3519c4f0241969ea48e759b788c2bc11080e95377760be08ff54daa8f34ab43f9fc16b9
    39a18345dc6687815fdbfc3cd8e67c71fa05509f3984cbece9265d016da97049da97528d0e1cc70ab9bc74439c1e6b4d
    bbdeb4534066d9407eb348381b1616d93377f56843df0ceca2c5c25642d0a5327b21e1fe7b60cde67ca1af4a6e24299b
    3a9ffbd9fb781f341ea8d90e07fa4d51
]])
local k1 = hex("a4360f98a239df8263edf9ec52dd8bf07dc8c1eb")
local k2 = hex("304135f06ac854484d38bffeb00b78b22544b874")
local k3 = hex("56fbadbac4aa33c212d18cb4eee3c9103c26bb33")
local initial_salt = hex("6662621e1e222226")

local gb1 = hex([[
    c1a5b707bd25fcc404916e93746154e162cb2678cb04f9c7fef2d469a9e73294e7c19e6b67882c0addb2d267dc7b25b2
    652cf9a994adca29a209db62204e268a3075ae742da380bfa58e0258c87619343d42ea5cdd4ae4a08b4a036485f84cf0
    30ab17dd9dbe401ad8a7b8bbc177e8e8741adeeaa80937c09b4f071c19140a53889ea5d277815767924a42c33e7e9248
    acb769e458c215052d99f3593e04135ea9706942f891547a30224861530998b8043ebdc16f2e8323a56837f7c5f66556
    24c276107f0499c4ff244a655dfbda0fcae0b9fdb9da4b3cb730b108d7fffcaec6c01f932d8186b09bb616f3cb38860f
    1c56e58761deb1a4c9747e151b18b8d3
]])
local auth1 = hex([[
    2e32f17727e21d85b4637cb14a8df07cae44ebcb7502008307c2748c870e468dc6f8be82407dbf79a644a606886a3235
    649e351cf608c15588939eb44cd526fdea92b55254ad7f0c747501f6fd17e1a96d5af7f2ab969543ac88ad58007d3447
    63dc6ffd375c3016e2fc88164ebe8da2ee87ce8c1d71a9d2ebad2b1158f8f21ce361f544d4d27204b38a2b6785267b52
    8f3aa3fc7ce40cc770bee06a5bd2c1f81286945ed18aa33b80c272471c18ce3b7d5bd6172dda0447a31678469cac0405
    0dac73396c9eebff098aa34fd6e7a0bb1e8342dff5ba23a20d258fca8aad3acf75e49d03fb064d48c22ac28ab7487a82
    65a338fbf1074a91eddc0b8f25bf2790
]])
local inner_hash1 = hex("f460bf27ff0aae79eba1f94796feb4b246cbcf14")
local client_block1 = hex([[
    91440ac59941cb6f08e6b196d2125a8a6adfac79869408e4cd9695f56d08aec201ff8d189957788d3c5af8eb5342cc88
    0be775d779407df4d8e38971c739b0fb935c6a40fa5b3b33e2b8d9c074409b01c50b8b7b98659ede2b5fd7bac2a414e9
    5f6ee0e9bee8776bab430d58b44efe7d1343234e47ab4073fe9087c4bb70bbdaf6d22806d3d6ed1885478dfab2e73267
    13fd9bf2903010353a84e6702a913cf05e0afeea847badedaedc0a0fb74996ed9001a7f2f23b70c835277c58aa2809fa
    37a5a66fa203ba95c4426c35b75c14ef09c973530f1407c2c9bb7706dde74ae8add97d18797fd993ffba29a264ff8ab6
    616bef6c4fc6669c99b0b44438fc0ceca571ecd3a556c5999485a3a244b315449eb73aced6dce8211c3c10cd3d4c59a4
    bcbac5f25978c58b8f1759cd3dc38adba64d6f2bcd8809bd2ec9ab18478a4db7c37c67d90ffb0d069ab9fe4060e77692
]])
local auth_hash1 = hex("63bb6076e7625f29177fcda9c782098bb6837123")
local check1_1 = hex("b4ddacf7d74dba4ea77a6c683a9a14f90eb23653")
local check1_2 = hex("fb302b47349336be548afcbd85de18bcc5915d9b")
local check1_3 = hex("30be9c1a9fb3f5c8b2b07e382c2ac36e3960fdde")

local gb2 = hex([[
    78d3a821b41a66091297432092a049524d5736a038b51d310ec0a8494acb0628c0232be4f6d9189da4f9cf03bbe39820
    a72a80d756fcfc24b808d2c6878e73054b71131dca978aa5e17f2fc14e5fd49dc11fb8223fa255a775c9b9adde16058e
    d8a863da32c247719602dbbdcac63564568fdf993314f96400e308c72dc8c9984bd27fdfda31b97d891823e18a1ff8c0
    d1ad04831ed2e2b3550ed070bada5b0b5a60207a17b24c8befdd39c895d1f793c4b296f7d474ea7efeb7af205256eac5
    e454abb92a433f05455d7651a94c388749b28e330a3c658cad2cea4a85c3ae826b7fe2d9e18d67545dc700a7dd2fbd11
    87bab5e90faf3d73ef3355cf0dbadcef
]])
local auth2 = hex([[
    425baf65787db29ac50e7e6262808e35027655fc681d61f03211763c83a9514b2a5d74c3e74d03bab58996e8dca03635
    06292a3fc0f119e666d89abdd3230246f073e603831cd78baf4ef7294e9dc067eb34991b4c516d099389602179ab486d
    0eb4c91290121d2e5b9c90df26d157209fedc1b5469fce0b4d29fb1d547e32d5a1252203e807781012d360dc0a294d71
    947cfd9f3e9dfe59312f5e993422afd3cf0c53614a172426ba0f0b0a545e6ca9024417fa58cec2c2ba298f94fd9e50d1
    284d3e7d3f85547b3d8d5037c84cba92fe740351eced50061e2aa7e32781fe491407d9fba79c3195aba4e348dadf363b
    f8b4df98002581092d3e46fa31ccb8f0
]])
local inner_hash2 = hex("afe22ff75279d4169498e58983d98e8380283fe2")
local client_block2 = hex([[
    2a6f0cb9683fe5ebbc12814aa7d2b11d893f73e2cb26f2e50dfbe3570696c62bf4a5bd51128153f4e4a0b27c5be17bfe
    f6bcacd298cf75236ae4b2d33944917dcf302b8c01f2a949d14706e57f7f169aa3a07e6bdbe4c6d19693389de3c7d175
    c826500106b9e0175585ec845fc8af2046119f05a0900dd7aa62ae8a9bb67fe46f6073b7b344edd7c9f8db07901983d6
    b4dc92ed23c6bf8a9c1725f4d69c6fc9838be8db933158762808aa27dd9bba01e599d824362720d0a5e46965ac0c0147
    bc3c2a1ad9537d67da5526dc5e294cbd25c8e67e09f5ac975301ff9da0bf81a0f5fd0cced888b4f7a7634be713897968
    9af3b4bd8e5c210e80c2743cb87bb2e1a0026104a82ef179d86a56bb47c02cc154f3407ef4bea04957c08f4aad71b8cb
    7ef4eb91753d8c805c5c21f3131f51f7db563ef7e130bf5b236715ba936db4766bd25699ff078e9ef31104f7b531bed8
]])
local auth_hash2 = hex("17a7e4795273da896f4040c84daa90f044da2e3f")
local check2_1 = hex("9d88d9147d5f3a0d00e62a7aa225ec41055c1fcb")
local check2_2 = hex("a670a312ba345277c280569fddc0f5015ac1ff44")

local gb3 = hex([[
    9b05a804136a56e417fe8ce44a911b7e3b8e118a7ae6679aa37f97bbd40fbafdfe6b91fcb6a5df1451f1670aad34bd28
    08719c667f8f374aad65d13bbd629182b7c91faf6e0897e67bbac0d719aa556e957dcb0e2f1a181a1df491dc614dcdc2
    a6db18cbe94d78a543bedf01545ef86b21ff0061ea63910ea54a302b203d579e352f95e59258f9ead28e7268d0f096c1
    bc035d9ca132fc02a315bdc01039cd9173db00f23c64178fea0adf0d8a966e7c16d78a5b376e6fdf3bcc6bb257ca4b55
    d14437629a00c8978e93f0e6cf8cf93ecfdd4cd3fac7b79cf4e2c38496d772cf2436456728f03e1bcf7fcda1189df7ba
    41ce549836fd3aaef5545f6e83d0abc1
]])
local auth3 = hex([[
    409ac87258804d5755cd9dcd6004c491bb4331219f2b5f2a041c73f5f56cb9a5582f6cf8bca9bd5632fb321478c9c148
    cb8aadd9d603a358a896500ab39ad3a4b86b402554b1d6494e3128c16d0cff6d4c0c284a54ecd6bcff4fbef20f02baf4
    e44ad6ba85a26d415c90384678e5470d97a41d2dc2f8a7e59a1f2f05bff875ac408d367dc7ad6c69257bb8dbf7574d58
    cd896f765ab2f4e49a9b4929f65bc3bf6e86935eb221fdf0d02f19d97ee88d39090c6904d36a6a0f9005d031fa629262
    8b51a4a9c77e9c72f77a01f3fdd794106f30ddef5dee5687f13a4b1d66d3c1e264ed248a6818479759a8f6e0efdaa2aa
    c8648525cd1da0f686ec00f52bab8d99
]])
local inner_hash3 = hex("dc00c4b67b37ef3c338941589071989a087234d3")
local client_block3 = hex([[
    12b8d2a64bb6a79d2685a2236ae98ae0308229d256a6bff466727358da2602239e00692705215b52614bf76f6e0133fa
    89ef4cf9344398a94b6a35542d701a3e84f0cd03f09184b8b6abfa7c47c3abe9860e460bfba3fb840eeea7272da30882
    8a004226f015eb7436dc0e1806e835c5ba017ab19bdb962ff81aae3a27e5b086a889c329d610017b1e2d6c0a1a188224
    d9a17ad6538dba9e4d610bdbbad59331def9557c6cbb1b38227c1657e7e5a576828e611ec25bd70671db3107da1be210
    615ef74f59ad5aec6a186a528dd1a03a8b07d3bff9e8b6f3508cf732cfb1f0cdb61f67747d65ebc04a4ec5c6819070bf
    e99ce5a69310d17cf908a5469a340e786ae2ccc8d106a0680da2f66a502138f244a344dbb224bc9b7c4768a00b99b1f9
    9bf4c79294d05029e142d6a3bbbc72a7c92c48d05f7aa7ea530191bd763fab264ef3931713f9c9846147d5b3fd642bca
]])
local auth_hash3 = hex("43f853e70e2fb2742045b624aa2938aa55cf051c")
local check3_1 = hex("4b0c8b40b311d1ee7fa0e15c65c630e794ab510b")
local check3_2 = hex("89c33e0149b2cec5b1b9ceab1e8229af270e1272")

local zero, now = ("\0"):rep(8), 1760000000
local nonce, server, secret = sequence(1,16), sequence(61,16), sequence(91,32)
local pair = nonce .. server
local pq, p, q = hex("2e9cdb98c80cda4b"), hex("6a794259"), hex("7012c543")
local challenge = "\8" .. pq .. "\0\0\0"
local factors = "\4" .. p .. "\0\0\0\4" .. q .. "\0\0\0"
local fingerprint = hex("85fd64de851d9dd0")
local padded = hex("955ff5a9") .. challenge .. factors .. pair .. secret .. word(2) .. sequence(123,92)
local answer = hex("ba0d89b5") .. pair .. word(3) .. long(big.prime) .. long(ga) .. word(now)
local sha256 = {
    [sequence(0,32) .. padded] = rejected_padding_hash,
    [rejected_encrypted] = rejected_mask_hash,
    [sequence(padding_offset,32) .. padded] = padding_hash,
    [encrypted] = mask_hash,
}
local sha1 = {
    [secret .. server] = k1, [server .. secret] = k2, [secret .. secret] = k3,
    [answer] = answer_hash,
}
local public, shared = {gb1, gb2, gb3}, {auth1, auth2, auth3}
local hashes = {auth_hash1, auth_hash2, auth_hash3}
local inner_hash = {inner_hash1, inner_hash2, inner_hash3}
local checks = {{check1_1, check1_2, check1_3}, {check2_1, check2_2}, {check3_1, check3_2}}
local tags = {0x3bcbf734, 0x46dc1fb9, 0xa69dae02}
local blocks = {client_block1, client_block2, client_block3}
local expected = {
    word(0xbe7e8ef1) .. nonce,
    word(0xd712e4be) .. pair .. factors .. fingerprint .. long(rsa_block),
}
local res_pq = word(0x05162463) .. pair .. challenge .. word(0x1cb5c415) .. word(2) .. zero .. fingerprint
local dh = word(0xd0e8075c) .. pair .. long(server_block)
local random = {nonce, word(0), secret, sequence(123,92), sequence(0,32), sequence(1,32)}
local retry = zero
for i = 1, 3 do
    local data = word(0x6643b654) .. pair .. retry .. long(public[i])
    sha1[data] = inner_hash[i]
    sha1[shared[i]] = hashes[i]
    retry = hashes[i]:sub(1,8)
    for code, hash in ipairs(checks[i]) do
        sha1[secret .. string.char(code) .. retry] = hash
    end
    expected[i+2] = word(0xf5045f1f) .. pair .. long(blocks[i])
    random[#random+1] = sequence(i*11, 256)
    random[#random+1] = sequence(211, 12)
end

local function transcript(options)
    local index, call = 0, 0
    local host = {
        now = function() return now end,
        random = function(n)
            index = index + 1
            if options.entropy then return options.entropy(index, n) end
            assert(#random[index] == n, "unexpected random size")
            return random[index]
        end,
        pq = options.proof or function(bytes)
            assert(bytes == pq)
            return p, q
        end,
        sha256 = function(s) return assert(sha256[s], "unexpected RSA_PAD input") end,
        sha1 = function(s)
            if options.inner and s == options.inner then return answer_hash end
            -- Unpad also hashes up to three incorrect candidate lengths.
            return sha1[s] or ("\0"):rep(20)
        end,
    }
    if options.inner then
        host.ige = function(data, key, iv, decrypt)
            if not decrypt then return aes.ige(data, key, iv, false) end
            return answer_hash .. options.inner .. ("\0"):rep(#data - 20 - #options.inner)
        end
    end
    local function send(packet)
        call = call + 1
        local payload = assert(expected[call], "unexpected exchange request")
        assert(packet == zero .. word(4*call) .. word(now) .. word(#payload) .. payload,
            "outbound MTProto transcript mismatch")
        local reply = call == 1 and res_pq or dh
        if call >= 3 then
            local n = call - 2
            local kind = options.codes and options.codes[n] or 1
            reply = word(tags[kind]) .. pair .. checks[n][kind]:sub(5)
        end
        local frame = zero .. word(call*4+1) .. word(now) .. word(#reply) .. reply
        if call == options.at then return options.mutate(frame) end
        return frame
    end
    local id
    if not options.diagnostic then id = 12345 end
    return exchange.run(host, 2, id, send)
end

local result = transcript({})
assert(result.auth_key == auth1 and result.salt == initial_salt and result.dc == 2 and not result.test)
assert(result.api_id == 12345 and session.decode(session.encode(result)).auth_key == auth1)

-- Repeat the negative/retry cases against the already checked transcript.
-- Keep real group validation and RSA, replace only the two expensive powers.
local original = big.group
big.group = function(prime, generator)
    local group = original(prime, generator)
    return {
        valid = function(_, value) return group:valid(value) end,
        pow = function(_, base, exponent)
            local i = exponent:byte(1) // 11
            assert(exponent == sequence(i*11, 256))
            if base == ga then return shared[i] end
            assert(base == big.num(3))
            return public[i]
        end,
    }
end

local diagnostic = transcript({diagnostic = true, codes = {2, 1}})
assert(diagnostic.auth_key == auth2 and diagnostic.salt == initial_salt)
assert(not pcall(session.encode, diagnostic))

local function rejected(options, reason)
    local ok, why = pcall(transcript, options)
    assert(not ok and tostring(why):find(reason, 1, true), tostring(why))
end
local function tamper(at, byte, reason)
    rejected({at = at, mutate = function(frame) return flip(frame, byte) end}, reason)
end
tamper(1, 1, "invalid plain envelope")
tamper(1, 9, "invalid plain envelope")
tamper(1, 17, "invalid plain envelope")
tamper(1, 25, "invalid resPQ")
tamper(1, 68, "invalid TL padding")
tamper(1, 73, "invalid fingerprint vector")
tamper(1, 85, "unrecognized Telegram production key")
tamper(2, 25, "invalid DH response")
tamper(2, 41, "invalid DH response")
tamper(2, 61, "invalid server DH answer")
tamper(3, 25, "invalid DH confirmation")
tamper(3, 41, "invalid DH confirmation")
tamper(3, 57, "invalid DH confirmation")
rejected({at = 1, mutate = function(data)
    return data:sub(1,12) .. word(now+31) .. data:sub(17)
end}, "exchange outside clock window")
rejected({at = 2, mutate = function(data)
    return data:sub(1,8) .. word(5) .. data:sub(13)
end}, "replayed message")
rejected({entropy = function(_, n) return ("\0"):rep(n) end}, "random source failed")
rejected({proof = function() return q, p end}, "invalid proof")
rejected({proof = function() return flip(p, 2), q end}, "invalid proof")
rejected({inner = flip(answer, 5)}, "invalid DH answer")
rejected({inner = flip(answer, 21)}, "invalid DH answer")
rejected({inner = flip(answer, 37)}, "invalid_group")
rejected({inner = flip(answer, 45)}, "invalid_group")
rejected({inner = answer:sub(1,304) .. big.num(1) .. word(now)}, "invalid server DH value")
rejected({codes = {2}, at = 3, mutate = function(s) return flip(s, 59) end}, "invalid DH confirmation")
rejected({codes = {3}}, "DH rejected")
rejected({codes = {2,2,2}}, "DH retry limit")
big.group = original
print("MTProto production-key transcript, DH retries and malformed replies passed")

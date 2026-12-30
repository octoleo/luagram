LUA ?= lua5.4
LUA_PKG ?= lua5.4
LUA_CFLAGS ?= $(shell pkg-config --cflags $(LUA_PKG))
CFLAGS ?= -O2
SOFLAGS = -std=c11 -fPIC -shared -Wall -Wextra -Wpedantic -Werror
SUITES = tl mtproto authorize exchange srp client actions media tdlib xtapp live pair_peers pair footprint

.PHONY: test native check test-native test-tdlib clean

test:
	@set -e; for suite in $(SUITES); do $(LUA) tests/$$suite.lua; done

native: luagram/linux_native.so luagram/tdjson.so

luagram/linux_native.so: native/linux.c
	$(CC) $(CFLAGS) $(SOFLAGS) $(LUA_CFLAGS) -o $@ $< -lcurl -lcrypto -lz

luagram/tdjson.so: native/tdjson.c
	$(CC) $(CFLAGS) $(SOFLAGS) $(LUA_CFLAGS) -o $@ $< -ldl

tests/tdjson_fixture.so: tests/tdjson_fixture.c
	$(CC) $(CFLAGS) $(SOFLAGS) -o $@ $<

test-native: native tests/tdjson_fixture.so
	$(LUA) tests/linux.lua
	LUAGRAM_TEST_TDJSON=1 $(LUA) tests/tdlib.lua

test-tdlib: luagram/tdjson.so
	$(LUA) tests/tdlib_real.lua

check: test test-native

clean:
	rm -f luagram/tdjson.so luagram/linux_native.so tests/tdjson_fixture.so

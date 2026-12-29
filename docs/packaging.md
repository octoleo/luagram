# Install and publish LuaGram

The LuaRocks and Debian packages are both named `luagram`. Applications
load the library with `require("luagram")`.

The portable rock and Debian package contain the same Lua 5.3–5.5 modules, including
the Telegram schema. The host supplies a session and transport primitives.
See [the client guide](client.md) for setup. Linux and TDLib adapters need
separate native builds.

## Install a development build

Download the `luagram-luarocks` artifact from a trusted
[main workflow run](https://github.com/octoleo/luagram/actions/workflows/packages.yml?query=branch%3Amain).
Extract it into an empty directory and run these commands there.

```bash
sha256sum --check SHA256SUMS.luarocks
luarocks --lua-version=5.4 install --local ./luagram-scm-1.all.rock
eval "$(luarocks --lua-version=5.4 path)"
lua5.4 -e 'assert(require("luagram").new)'
```

The `.all.rock` file installs directly. The `.src.rock` file contains the
rockspec, license and portable sources for rebuilding. Install the archive
to use that exact build. Installing the development rockspec alone fetches
the current default branch.

## Install from LuaRocks

The default LuaRocks index already lists [another project called
`luagram`](https://luarocks.org/modules/hereadvertise/luagram). Running an
unqualified `luarocks install luagram` would select that project. Use
separate LuaRocks trees if you need both.

Use [llewellyn/luagram](https://luarocks.org/modules/llewellyn/luagram)
to select the correct publisher. LuaRocks uses `0.1.0-1` for the first
packaging revision of LuaGram 0.1.0.

```bash
luarocks --lua-version=5.4 install --local llewellyn/luagram 0.1.0-1
eval "$(luarocks --lua-version=5.4 path)"
lua5.4 -e 'assert(require("luagram").new)'
```

Alternatively, install the prebuilt portable rock directly from GitHub.

```bash
luarocks --lua-version=5.4 install --local https://github.com/octoleo/luagram/releases/download/v0.1.0/luagram-0.1.0-1.all.rock
```

The checksums attached to [GitHub Releases](https://github.com/octoleo/luagram/releases)
apply to those exact downloads. LuaRocks can repack the source archive
from the tagged commit, so its archive checksum can differ.

## Build and verify locally

From a checkout on Ubuntu, run the same tests used in CI.

```bash
sudo apt-get update
sudo apt-get install -y lua5.4 liblua5.4-dev luarocks zip unzip
bash tools/package-rock
(cd dist && sha256sum --check SHA256SUMS.luarocks)
```

The script packages only files listed in the portable rockspec plus the
license. It builds the binary rock from the source rock, installs it in an
empty temporary tree and imports every module with the repository and native
libraries removed from the Lua search paths. No Telegram credentials are used.
To test a versioned build locally, run `bash tools/package-rock v0.1.0`.
The script does not create tags or publish packages.

## Ubuntu and the VDM APT repository

On Ubuntu 24.04 or 26.04 with the OctoLeo VDM feed configured, run

```bash
sudo apt update
sudo apt install lua5.4 luagram
lua5.4 -e 'assert(require("luagram").new)'
```

For a development snapshot, download the `luagram-debian` artifact
from the desired trusted workflow run. Extract into an empty directory,
run `sha256sum --check SHA256SUMS.debian` and install with
`sudo apt install lua5.4 ./luagram_*_all.deb`.
Use a single installation method for each application to avoid loading an
older local copy ahead of the system package.

To build and test the same package without installing it, run

```bash
sudo apt-get install -y dpkg-dev lua5.3 lua5.4
packaging/build-deb.sh 0~git1
tests/deb.sh 0~git1
```

The smoke test checks the file list, ownership, hashes, Lua 5.3–5.5 paths
and isolated imports on Lua 5.3 and 5.4, plus 5.5 when available.

## Release checklist

1. If publishing to [LuaRocks](https://luarocks.org/docs), create an API key
   in the intended publisher account. The account that owns this key
   determines the namespace. Verify its username matches the install
   command above and save the key using the hidden GitHub CLI prompt.

   ```bash
   gh secret set LUAROCKS_API_KEY --repo octoleo/luagram
   ```

2. Give this repository access to the existing `VDM_PACKAGES_USER` variable
   and `VDM_PACKAGES_TOKEN` secret, either directly or via the
   `vdm-packages` GitHub environment. The token needs package write access
   for OctoLeo. The `VDM_PACKAGES_URL` variable defaults to
   `https://get.vastdevelopmentmethod.com`. Never put a token in the URL.
3. Confirm the checks for the intended commit passed. Publish a stable
   GitHub release from that commit with a tag of the form `vMAJOR.MINOR.PATCH`.
   For example, `v0.1.0` produces the rock version `0.1.0-1`.
4. Verify the GitHub release has the versioned rockspec, both rocks, the
   Debian package and both checksum files. The Debian job compares the
   public downloads on Noble and Resolute with the tested artifact and
   fails if credentials are missing or a version has conflicting bytes.
   When the LuaRocks key is configured, verify the published version by
   installing it from the publisher's namespace in a fresh tree.

Pull requests and pushes to main only build and test development artifacts.
Only published stable releases in `octoleo/luagram` run the publishing job.
Without the registry key the release assets remain available on GitHub.
The workflow does not overwrite existing assets or registry versions.

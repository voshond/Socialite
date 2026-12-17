#!/usr/bin/env bash
# Renders Socialite's UI proof: Titan Panel's bar with the Socialite button and
# its tooltip, per scenario, to .proof/<scenario>.png and .proof/index.html,
# with the library's render CLI (wowproof/cli.lua; --tree, --debug, --at N).
#   bash scripts/proof.sh [scenario name...] [options]
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."
command -v luajit >/dev/null || { echo 'LuaJIT is required for UI proof (the BLP decoder uses its ffi).' >&2; exit 1; }
command -v magick >/dev/null || command -v convert >/dev/null \
	|| echo 'ImageMagick not found: .tga and .blp textures render as placeholders.' >&2

lib="$(bash scripts/fetch-wut.sh)"
exec luajit "$lib/wowproof/cli.lua" "$@"

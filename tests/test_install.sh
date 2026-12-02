#!/usr/bin/env bash
set -eu
ROOT=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
TMP=$(mktemp -d)
trap 'rm -rf -- "$TMP"' EXIT
export HOME="$TMP/home with spaces"
mkdir -p -- "$HOME"

bash "$ROOT/install.sh" --local "$ROOT/bin/focuscli" >/dev/null
installed="$HOME/.local/bin/focuscli"
[[ -x "$installed" ]]
[[ $("$installed" --version) == 'FocusCLI 1.0.0' ]]
(cd /tmp && PATH="$HOME/.local/bin:$PATH" focuscli --version)
bash "$ROOT/install.sh" --local "$ROOT/bin/focuscli" >/dev/null

export HOME="$TMP/conflict"
mkdir -p -- "$HOME/.local/bin"
printf 'existing file\n' > "$HOME/.local/bin/focuscli"
if bash "$ROOT/install.sh" --local "$ROOT/bin/focuscli" >/dev/null 2>&1; then
    printf 'FAIL: conflicting install succeeded\n' >&2
    exit 1
fi
[[ $(cat "$HOME/.local/bin/focuscli") == 'existing file' ]]

export HOME="$TMP/invalid"
mkdir -p -- "$HOME"
printf 'if then\n' > "$TMP/bad-script"
if bash "$ROOT/install.sh" --local "TMP/bad-script" >/dev/null 2>&1; then
    printf 'FAIL: invalid source installation\n' >&2
    exit 1
fi
[[ ! -e "$HOME/.local/bin/focuscli" ]]
[[ -z $(find "$HOME/.local/bin" -name '.focuscli.*' -print) ]]
printf 'Installer test passed.\n'
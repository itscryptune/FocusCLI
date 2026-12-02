#!/usr/bin/env bash
set -eu
ROOT=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
TMP=$(mktemp -d)
trap 'rm -rf -- "$TMP"' EXIT
export HOME="$TMP/home with spaces"
export XDG_DATA_HOME="$TMP/data"
export XDG_CONFIG_HOME="$TMP/config"
mkdir -p -- "$HOME" "$XDG_DATA_HOME/focuscli" "$XDG_CONFIG_HOME/focuscli" 

printf 'history fixture\n' > "$XDG_DATA_HOME/focuscli/sessions.tsv"
printf 'focus=25\n' > "$XDG_CONFIG_HOME/focuscli/sessions.conf"
bash "$ROOT/install.sh" --local "$ROOT/bin/focuscli" >/dev/null
bash "$ROOT/uninstall.sh" >/dev/null
[[ ! -e "$HOME/.local/bin/focuscli" ]]
[[ $(cat "$XDG_DATA_HOME/focuscli/sessions.tsv") == 'history fixture' ]]
[[ $(cat "$XDG_CONFIG_HOME/focuscli/sessions.conf") == 'focus=25' ]]

bash "$ROOT/uninstall.sh" >/dev/null
printf 'different program\n' > "$HOME/.local/bin/focuscli"
if bash "$ROOT/uninstall.sh" >/dev/null 2>&1; then
    printf 'FAIL: removed unmatched file\n' >&2
    exit 1
fi
[[ $(cat "$HOME/.local/bin/focuscli") == 'different program' ]]
printf 'Uninstaller test passed.\n'

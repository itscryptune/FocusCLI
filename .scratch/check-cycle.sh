#!/usr/bin/env bash
TMP=$(mktemp -d) || exit 1
trap 'rm -rf -- "$TMP"' EXIT
export XDG_DATA_HOME="$TMP/complete"
source bin/focuscli

run_timer() { return 0; }
main cycle 1 2
main history

DATA_DIR="$TMP/partial/focuscli"
HISTORY="$DATA_DIR/sessions.tsv"
calls=0
run_timer() {
    calls=$((calls + 1))
    (( calls == 1))
}
main cycle 1 1
printf 'status: %s\n' "$?"
main history
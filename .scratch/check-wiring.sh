#!/usr/bin/env bash
TMP=$(mktemp -d) || exit 1
trap 'rm -rf -- "$TMP"' EXIT
export XDG_DATA_HOME="$TMP/data"
source bin/focuscli

run_timer() { return 0; }
start_session focus 1 'wiring test'
cat "$HISTORY"

run_timer() { return 1; }
start_session focus 1 'should not save'
printf 'status: %s\n' "$?"
wc -l < "$HISTORY"

DATA_DIR="$TMP/blocked"
HISTORY="$DATA_DIR/sessions.tsv"
printf 'fixture\n' > "$DATA_DIR"
run_timer() { return 0; }
start_session focus 1
printf 'status: %s\n' "$?"
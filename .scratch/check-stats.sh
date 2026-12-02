#!/usr/bin/env bash
set -e
TMP=$(mktemp -d)
trap 'rm -rf -- "$TMP"' EXIT
export XDG_DATA_HOME="$TMP/data"
source bin/focuscli

record_session focus $((25 * 60)) study
record_session break $((5 * 60))
record_session focus $((15 * 60)) reading
main history
main stats

printf 'broken row\n' >> "$HISTORY"
status=0
main history || status=$?
printf 'history status: %s\n' "$status"
status=0
main status || status=$?
printf 'stats status: %s\n' "$status"

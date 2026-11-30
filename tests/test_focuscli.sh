#!/usr/bin/env bash
set -eu
ROOT=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
TMP=$(mktemp -d)
trap 'rm -rf -- "$TMP"' EXIT
export XDG_DATA_HOME="$TMP/data"
source "$ROOT/bin/focuscli"

fail() {
    printf 'FAIL: %s\n' "$*" >&2
    exit 1
}

expect_equal() {
    [[ "$1" == "$2" ]] || fail "expected [$2], got [$1]"
}

#Test Clock formatting and allowed durations
expect_equal "$(format_time 0)" '00:00'
expect_equal "$(format_time 59)" '00:59'
expect_equal "$(format_time 60)" '01:00'
expect_equal "$(format_time 65)" '01:05'
expect_equal "$(format_time $((180 * 60)))" '180:00'

for n in 1 25 180; do
    valid_minutes "$n" || fail "rejected $n"
done

for n in '' 0 181 01 -1 1.5 abc 99999999999999999999; do
    if valid_minutes "$n"; then fail "accepted $n"; fi
done

valid_label 'read chapter 2' || fail 'ordinary label rejected'
if valid_label $'a\tb'; then fail 'tab accepted'; fi
if valid_label $'a\nb'; then fail 'newline accepted'; fi
long_label=$(printf '%81s' '')
if valid_label "$long_label"; then fail 'long label accepted'; fi

expect_equal "$(run_timer 2)" '00:00'
expect_equal "$(show_history)" 'No completed sessions yet.'
[[ ! -e "$HISTORY" ]] || fail 'reading created history'
empty_stats=$(show_stats)
[[ "$empty_stats" == *'Focus: 0 session(s), 0.0 minutes'* ]] || fail 'empty focus stats'
[[ "$empty_stats" == *'Break: 0 session(s), 0.0 minutes'* ]] || fail 'empty break stats'


#Test input rejection and completion wiring
run_timer() {
    TIMER_STARTED=$(date -u '+%Y-%m-%dT%H:%M:%SZ')
    TIMER_ACTIVE=$1
    return 0
 }
status=0

main --help extra >/dev/null 2>&1 || status=$?
expect_equal "$status" 2
status=0

main start 0 >/dev/null 2>&1 || status=$?
expect_equal "$status" 2
[[ ! -e "$HISTORY" ]] || fail 'invalid session created history'
status=0

main cycle 1 0 >/dev/null 2>&1 || status=$?
expect_equal "$status" 2
[[ ! -e "$HISTORY" ]] || fail 'invalid cycle created history'

main start 1 'test label with spaces' >/dev/null
main break 2 >/dev/null
expect_equal "$(wc -l < "$HISTORY" | tr -d ' ')" 2
expect_equal "$(awk -F '\t' 'NR == 1 { print $3, $4, $5, $6, $8 }' "$HISTORY")" 'focus 60 60 completed test label with spaces'
expect_equal "$(awk -F '\t' 'NR == 2 { print $3, $4, $5, $6, $8 }' "$HISTORY")" 'break 120 120 completed -'

actual=$(main stats)
[[ "$actual" == *'Focus: 1 session(s), 1.0 minutes'* ]] || fail 'focus total'
[[ "$actual" == *'Break: 1 session(s), 2.0 minutes'* ]] || fail 'break total'


#Test failure and partial cycle persistence
run_timer() { return 1; }
status=0
main start 1 >/dev/null 2>&1 || status=$?
expect_equal "$status" 1
expect_equal "$(wc -l < "$HISTORY" | tr -d ' ')" 2

calls=0
run_timer() { 
    calls=$((calls + 1))
    TIMER_STARTED=$(date -u '+%Y-%m-%dT%H:%M:%SZ')
    TIMER_ACTIVE=$1
    (( calls == 1 ))
}
status=0
main cycle 1 1 >/dev/null 2>&1 || status=$?
expect_equal "$status" 1
expect_equal "$(wc -l < "$HISTORY" | tr -d ' ')" 3
expect_equal "$(awk -F '\t' 'END { print $3 }' "$HISTORY")" focus


#Test corrupted history and save errors
printf 'malformed row\n' >> "$HISTORY"
status=0
main history >/dev/null 2>&1 || status=$?
expect_equal "$status" 1
status=0
main stats >/dev/null 2>&1 || status=$?
expect_equal "$status" 1
DATA_DIR="$TMP/blocked"
HISTORY="$DATA_DIR/sessions.tsv"
printf 'fixture\n' > "$DATA_DIR"
run_timer() { 
    TIMER_STARTED=$(date -u '+%Y-%m-%dT%H:%M:%SZ')
    TIMER_ACTIVE=$1
    return 0
}
status=0
main start 1 >/dev/null 2>&1 || status=$?
expect_equal "$status" 1
printf 'FocusCLI tests passed.\n'

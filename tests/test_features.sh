#!/usr/bin/env bash
set -eu
ROOT=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
TMP=$(mktemp -d)
trap 'rm -rf -- "$TMP"' EXIT
export XDG_DATA_HOME="$TMP/data"
export XDG_CONFIG_HOME="$TMP/config"
source "$ROOT/bin/focuscli"

fail() { printf 'FAIL: %s\n' "$*" >&2; exit 1; }

expect_equal() { [[ "$1" == "$2" ]] || fail "expected [$2], got [$1]"; }

expect_contains() { [[ "$1" == *"$2"* ]] || fail "missing [$2]"; }

expect_equal "$(progress_bar 0 60)" '[--------------------]'
expect_equal "$(progress_bar 30 60)" '[##########----------]'
expect_equal "$(progress_bar 60 60)" '[####################]'
select_preset classic
expect_equal "$PRESET_FOCUS/$PRESET_SHORT/$PRESET_LONG" '25/5/15'
select_preset deep
expect_equal "$PRESET_FOCUS/$PRESET_SHORT/$PRESET_LONG" '50/10/20'
select_preset quick
expect_equal "$PRESET_FOCUS/$PRESET_SHORT/$PRESET_LONG" '15/3/10'
if select_preset missing >/dev/null 2>&1; then fail 'unknown preset'; fi

main settings focus 15 >/dev/null
main settings daily_goal 90 >/dev/null
expect_contains "$(bash "$ROOT/bin/focuscli" settings)" 'focus=15'
expect_contains "$(bash "$ROOT/bin/focuscli" settings)" 'daily_goal=90'
if main settings focus 0 >/dev/null 2>&1; then fail 'invalid focus'; fi
if main settings theme rainbow >/dev/null 2>&1; then fail 'invalid theme'; fi
expect_contains "$(main settings)" 'focus=15'
select_preset custom
expect_equal "$PRESET_FOCUS" 15


# check argument through main without waiting for a timer. 
(
    start_session() {
        expect_equal "$#" 4
        expect_equal "$1/$2/$3/$4" "focus/50/Read notes/deep"
    }
    main preset deep "Read notes"
)
printf 'unknown=1\n' > "$CONFIG"
if main settings >/dev/null 2>&1; then fail 'unknown config accepted'; fi
rm -- "$CONFIG"
load_config
expect_equal "$FOCUS_MINUTES" 25

today=$(date -u +%F)
yesterday=$(date -u -d "$today - 1 day" +%F)
stamp=$(date -u '+%Y-%m-%dT%H:%M:%SZ')
mkdir -p -- "$DATA_DIR"
# One completed minute yesterday, in the current format.
printf '%s\t%s\tfocus\t60\t60\tcompleted\tcustom\tReading\n' \
    "${yesterday}T12:00:00Z" "${yesterday}T12:01:00Z" > "$HISTORY"
expect_contains "$(show_history)" 'Reading'
 
run_timer() {
    TIMER_STARTED=$stamp
    TIMER_ACTIVE=30
    return 130
}
status=0
main start 1 Reading >/dev/null || status=$?
expect_equal "$status" 130
expect_equal "$(awk -F '\t' 'END {print $3, $4, $5, $6, $7, $8}' "$HISTORY")" \
    'focus 60 30 stopped custom Reading'
run_timer() {
    TIMER_STARTED=$stamp
    TIMER_ACTIVE=$1
    return 0
}

main start 1 'Notes, "draft"' >/dev/null
expect_contains "$(main history --task Reading)" 'stopped'
expect_contains "$(main history --date "$yesterday")" 'Reading'
expect_equal "$(main history --task absent)" 'No matching sessions.'
if main history --date 2026-02-30 >/dev/null 2>&1; then fail 'invalid date'; fi
actual=$(main stats)
expect_contains "$actual" 'Focus: 2 session(s), 2.5 minutes'
expect_contains "$actual" 'Last 7 days: 2.5 min focus, 2 completed'
expect_contains "$actual" 'Top task (7 days): Reading (1.5 min)'
expect_contains "$actual" 'Today: 1.5 / 120 min'
expect_contains "$actual" 'Active-day streak: 2 day(s)'

# Exercise menu navigation without waiting for real timers.
(
    start_session() { printf 'SESSION %s %s\n' "$1" "$2"; }
    show_stats() { printf 'REPORT MARKER\n'; }
    result=$(main_menu <<< $'4\n\n2\n\n0')
    expect_contains "$result" 'REPORT MARKER'
    expect_contains "$result" 'SESSION break 5'
    expect_contains "$result" 'Press Enter to continue'
)
(
    result=$(history_menu <<< $'3\nReading\n\n0')
    expect_contains "$result" 'Reading'
    result=$(settings_menu <<< $'9\n\n0')
    expect_contains "$result" 'Choose a number from 0 to 8'
)
(
    run_pomodoro() {
        select_preset "$1" || return $?
        printf 'CUSTOM %s/%s/%s %s\n' \
            "$PRESET_FOCUS" "$PRESET_SHORT" "$PRESET_LONG" "$2"
    }
    old_focus=$FOCUS_MINUTES
    preset_menu <<< $'4\n1\n2\n3\nTask\n' > "$TMP/preset-menu"
    expect_contains "$(cat "$TMP/preset-menu")" 'CUSTOM 1/2/3 Task'
    expect_equal "$FOCUS_MINUTES" "$old_focus"
)


interactive_terminal() { return 0; }
start_session() {
    printf '%s %s %s\n' "$1" "$2" "$4" >> "$TMP/cycle-calls"
}
AUTO_NEXT=on
CYCLE_COUNT=4
run_pomodoro classic >/dev/null
expect_equal "$(cat "$TMP/cycle-calls")" 'focus 25 classic
break 5 classic
focus 25 classic 
break 5 classic
focus 25 classic
break 5 classic
focus 25 classic
break 15 classic'
: > "$TMP/cycle-calls"
AUTO_NEXT=off
CYCLE_COUNT=2

#no short break, yes to another focus, no long break.
run_pomodoro quick >/dev/null <<< $'n\ny\nn'
expect_equal "$(cat "$TMP/cycle-calls")" 'focus 15 quick
focus 15 quick'

printf 'Feature tests passed. \n'
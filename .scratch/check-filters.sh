#!/usr/bin/env bash

TMP=$(mktemp -d "$PWD/.scratch/filter-test.XXXXXX")

export XDG_DATA_HOME="$TMP/data"
export XDG_CONFIG_HOME="$TMP/config"

echo "Filter by task:"
bash bin/focuscli history --task "control check"

echo "Filter by date:"
bash bin/focuscli history --date "$(date -u +%F)"

echo
echo "Invalid date:"
bash bin/focuscli history --date 2026-02-30
echo "Status: $?"

echo
echo "Statistics:"
bash bin/focuscli stats 

echo
echo
echo "Statistics with extra argument:"
bash bin/focuscli stats extra
echo "Status: $?"

rm -rf -- "$TMP"
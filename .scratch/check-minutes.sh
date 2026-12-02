#!/usr/bin/env bash
source bin/focuscli
for n in 1 25 180 0 181 01 -1 1.5 abc; do
    if valid_minutes "$n"; then
        printf '%s: yes\n' "$n"
    else
        printf '%s: no\n' "$n"
    fi
done
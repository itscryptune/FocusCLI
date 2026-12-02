#!/usr/bin/env bash
source bin/focuscli
for n in 59 60 61 $((60 * 60)) $((180 * 60)); do
    format_time "$n"
    printf '\n'
done
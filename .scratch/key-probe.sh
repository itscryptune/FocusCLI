#!/usr/bin/env bash
printf 'Press p within three seconds:'
if IFS= read -r -s -n 1 -t 3 key; then
    printf '\nKey: %s\n' "$key"
else
    printf '\nNo key received\n'
fi
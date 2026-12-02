#!/usr/bin/env bash
source bin/focuscli

for label in 'read chapter 2' $'bad\tlabel' $'bad\nlabel'; do
    valid_label "$label"
    printf 'label status: %s\n' "$?"
done

max_length=$(printf '%80s')
valid_label "$max_length"; echo "$?"
valid_label "${max_length}x"; echo "$?"
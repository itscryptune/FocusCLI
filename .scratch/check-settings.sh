#!/usr/bin/env bash
set -e

TMP=$(mktemp -d "$PWD/.scratch/settings-test.XXXXXX")

export XDG_DATA_HOME="$TMP/data"
export XDG_CONFIG_HOME="$TMP/config"

bash bin/focuscli settings
bash bin/focuscli settings focus 15
cat "$XDG_CONFIG_HOME/focuscli/settings.conf"
bash bin/focuscli settings
bash bin/focuscli settings focus 25

rm -rf -- "$TMP"
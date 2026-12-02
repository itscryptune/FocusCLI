#!/usr/bin/env bash

if command -v shellcheck >/dev/null; then
    shellcheck -x bin/focuscli tests/test_focuscli.sh
else
    echo 'Shellcheck not installed; skipped'
fi
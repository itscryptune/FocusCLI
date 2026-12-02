#!/usr/bin/env bash
export XDG_DATA_HOME="$PWD/.scratch/labels"
source bin/focuscli

record_session focus 60 "read chapter 2"
record_session break 60 ""

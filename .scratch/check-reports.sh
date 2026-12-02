#!/usr/bin/env bash

XDG_DATA_HOME="$PWD/.scratch/app-data"
XDG_CONFIG_HOME="$PWD/.scratch/app-config"
bash bin/focuscli stats
bash tests/test_focuscli.sh
#!/usr/bin/env bash
XDG_DATA_HOME="$PWD/.scratch/app-data" 
XDG_CONFIG_HOME="$PWD/.scratch/app-config"
bash bin/focuscli start 1 "control check"
echo $? 

XDG_DATA_HOME="$PWD/.scratch/app-data" 
XDG_CONFIG_HOME="$PWD/.scratch/app-config"
bash bin/focuscli history
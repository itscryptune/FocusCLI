#!/usr/bin/env bash
relative_loop() {
    local remaining=4
    while (( remaining > 0)); do
        sleep 0.3
        sleep 1
        remaining=$((remaining-1))
    done
}

deadline_loop() {
    local deadline=$((SECONDS +4))
    while (( SECONDS < deadline)); do
        sleep 0.3
        sleep 1
    done
}

echo 'relative:'
time relative_loop
echo 'deadline:'
time deadline_loop
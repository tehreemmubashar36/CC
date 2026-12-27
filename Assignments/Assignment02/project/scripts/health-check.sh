#!/bin/bash
LOG="$HOME/backend-health.log"

while true; do
    for ip in 10.0.10.29 10.0.10.102 10.0.10.191; do
        timestamp=$(date '+%Y-%m-%d %H:%M:%S')
        if curl -fsS --max-time 5 "http://$ip/" > /dev/null; then
            echo "$timestamp - $ip - HEALTHY" | tee -a "$LOG"
        else
            echo "$timestamp - $ip - FAILED - ALERT" | tee -a "$LOG"
        fi
    done
    sleep 30
done

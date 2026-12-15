#!/usr/bin/env bash
# fake_roboter.sh: simuliert einen Motor, der jede Sekunde seine Temperatur meldet

temperatur=30

while true; do
    temperatur=$((temperatur + 1))
    zeit=$(date '+%H:%M:%S')
    if [ "$temperatur" -gt 45 ]; then
        echo "$zeit ERROR motor: Temperatur $temperatur Grad, zu heiss" >> roboter_live.log
    else
        echo "$zeit INFO  motor: Temperatur $temperatur Grad" >> roboter_live.log
    fi
    sleep 1
done

#!/bin/sh

if [ "$(cat /sys/class/power_supply/AC/online)" = "1" ]; then
    /usr/bin/powerprofilesctl set performance
    runuser -u nico -- env DISPLAY=:0 xset s off
else
    /usr/bin/powerprofilesctl set balanced
    runuser -u nico -- env DISPLAY=:0 xset s default
fi
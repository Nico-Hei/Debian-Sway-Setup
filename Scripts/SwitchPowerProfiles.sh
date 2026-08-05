#!/bin/sh

if [ "$(cat /sys/class/power_supply/AC/online)" = "1" ]; then
    /usr/bin/powerprofilesctl set performance
    runuser -u nico -- env DISPLAY=:0 xset -dpms
else
    /usr/bin/powerprofilesctl set balanced
    runuser -u nico -- env DISPLAY=:0 xset +dpms
    runuser -u nico -- env DISPLAY=:0 xset dpms 600 0 0
fi
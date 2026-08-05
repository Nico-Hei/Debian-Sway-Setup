#!/bin/sh

if [ "$(cat /sys/class/power_supply/AC/online)" = "1" ]; then
    /usr/bin/powerprofilesctl set performance
    /usr/bin/xset s off
else
    /usr/bin/powerprofilesctl set balanced
    /usr/bin/xset s default
fi
#!/usr/bin/env bash

# Script for launching my custom polybar (3 blocks) across all connected monitors

# Terminate polybar running instances
killall -q polybar

while pgrep -u $UID -x polybar >/dev/null; do sleep 1; done

if type "xrandr" >/dev/null; then
  for m in $(xrandr --listactivemonitors | tail -n +2 | awk '{print $4}'); do
    MONITOR=$m polybar --reload left 2>&1 | tee -a "/tmp/polybar_left_${m}.log" &
    MONITOR=$m polybar --reload center 2>&1 | tee -a "/tmp/polybar_center_${m}.log" &
    MONITOR=$m polybar --reload right 2>&1 | tee -a "/tmp/polybar_right_${m}.log" &
  done
else
  polybar --reload left 2>&1 | tee -a /tmp/polybar_left.log &
  polybar --reload center 2>&1 | tee -a /tmp/polybar_center.log &
  polybar --reload right 2>&1 | tee -a /tmp/polybar_right.log &
fi

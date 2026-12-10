#!/bin/bash
LAPTOP="eDP-1"

# Preveri, ali je zunanji monitor priključen (štetje števila monitorjev, ki niso eDP-1)
MONITOR_COUNT=$(swaymsg -t get_outputs | grep -c '"name"')

if [ "$MONITOR_COUNT" -gt 1 ]; then
  # Zunanji monitor je priključen: onemogoči zaslon prenosnika, ne zaustavi sistema
  swaymsg output "$LAPTOP" disable
else
  # Brez zunanjega monitorja: zakleni in zaustavi sistem
  swaylock -f -c 000000 &
  sleep 1
  systemctl suspend
fi

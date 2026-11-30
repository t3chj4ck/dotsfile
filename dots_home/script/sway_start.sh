#!/usr/bin/env bash

systemctl --user set-environment XDG_CURRENT_DESKTOP=sway

dbus-update-activation-environment --systemd \
    XDG_CURRENT_DESKTOP=sway \
    WAYLAND_DISPLAY SWAYSOCK


/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1 &
fcitx5 -d &
wl-paste --type text --watch cliphist store &
io.github._2dust.v2rayN &
~/script/swaybg_startup.sh &
~/script/wifi_monitor.sh &
xrdb -merge ~/.Xresources &

exec swayidle -w \
    timeout 300 'swaylock -f -c 000000' \
    before-sleep 'swaylock -f -c 000000'

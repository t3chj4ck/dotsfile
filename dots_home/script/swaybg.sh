#!/usr/bin/env bash
kitty -e yazi $HOME/Pictures/wallpaper/ --chooser-file=$HOME/script/wallpaper_dir


wallpaper=$(cat $HOME/script/wallpaper_dir)

if [ -f $HOME/script/wallpaper_dir ]; then
	pkill swaybg
	swaybg -i $wallpaper -m fill
fi




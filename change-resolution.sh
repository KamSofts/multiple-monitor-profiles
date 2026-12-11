#!/bin/bash
if [[ "$1" = "-h" || "$1" = "--help" ]]; then
	echo "./change-resolution.sh [OPTIONS]"
	echo "OPTIONS :"
	echo "  --multi : ACER + HP640" 
	echo "  --acer  : ACER ONLY" 
	echo "  --hp    : HP640 ONLY" 
	exit 0
fi
if [ "$1" = "--multi" ]; then
./gnome-monitor-config/build/src/gnome-monitor-config set \
	--logical-monitor --primary --monitor=HDMI-1 \
	--mode=1368x768@59.949 --transform=normal \
	--logical-monitor --monitor=eDP-1 \
	--mode=1368x768@59.882 --x=1368 --y=0 --transform=normal
elif [ "$1" = "--acer" ]; then
./gnome-monitor-config/build/src/gnome-monitor-config set \
	--logical-monitor --primary --monitor=HDMI-1 \
	--mode=1368x768@59.949 --transform=normal
elif [ "$1" = "--hp" ]; then
./gnome-monitor-config/build/src/gnome-monitor-config set \
	--logical-monitor --primary --monitor=eDP-1 \
	--mode=1368x768@59.882 --transform=normal 
else
./gnome-monitor-config/build/src/gnome-monitor-config set \
 	--logical-monitor --primary --monitor=HDMI-1 \
 	--mode=1920x1080@60.000 --transform=normal \
	--logical-monitor --monitor=eDP-1 \
	--mode=1920x1080@60.020 --x=1920 --y=0 --transform=normal
fi

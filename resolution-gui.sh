#!/bin/bash

<<HOW_TO_INSTALL
SOURCE : https://github.com/jadahl/gnome-monitor-config/tree/master

sudo apt update
sudo apt install git meson gcc libglib2.0-dev libgtk-4-dev libmutter-14-dev

git clone https://github.com/jadahl/gnome-monitor-config.git
cd gnome-monitor-config
meson setup build
meson compile -C build
HOW_TO_INSTALL

# Display a radio-button menu using Zenity
CHOICE=$(zenity --list \
    --radiolist \
    --title="Monitor Configuration" \
    --text="Select your display layout:" \
    --width=420 --height=420 \
    --column="Select" --column="Option" --column="Description" \
    FALSE "default" 	"Multi: 1920x1080 (ACER + HP640)" \
    FALSE "single"	"Single: ACER ONLY (1920x1080)" \
    FALSE "multi"	"Multi: 1368x768 (ACER + HP640)" \
    TRUE "acer"		"Single: ACER ONLY (1368x768)" \
    FALSE "hp"		"Single: HP640 ONLY (1368x768)")

# Exit if the user clicks Cancel or closes the window
if [ -z "$CHOICE" ]; then
    exit 0
fi

# Path to your binary (using $(dirname "$0") makes it work from anywhere)
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CMD="$DIR/gnome-monitor-config/build/src/gnome-monitor-config"

# Execute based on selection
case "$CHOICE" in
    "multi")
        "$CMD" set \
            --logical-monitor --primary --monitor=HDMI-1 \
            --mode=1368x768@59.949 --transform=normal \
            --logical-monitor --monitor=eDP-1 \
            --mode=1368x768@59.882 --x=1368 --y=0 --transform=normal
        ;;
    "acer")
        "$CMD" set \
            --logical-monitor --primary --monitor=HDMI-1 \
            --mode=1368x768@59.949 --transform=normal
        ;;
    "hp")
        "$CMD" set \
            --logical-monitor --primary --monitor=eDP-1 \
            --mode=1368x768@59.882 --transform=normal 
        ;;
    "single")
        "$CMD" set \
            --logical-monitor --primary --monitor=HDMI-1 \
            --mode=1920x1080@60.000 --transform=normal
	;;
    "default")
        "$CMD" set \
            --logical-monitor --primary --monitor=HDMI-1 \
            --mode=1920x1080@60.000 --transform=normal \
            --logical-monitor --monitor=eDP-1 \
            --mode=1920x1080@60.020 --x=1920 --y=0 --transform=normal
        ;;
esac
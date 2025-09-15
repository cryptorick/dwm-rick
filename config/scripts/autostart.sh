#!/bin/sh

CONFDIR=$HOME/.config/dwm-rick

xrandr --output eDP-1 --scale 0.5x0.5 & # make hi-res lappy monitor readable.

slstatus-rick &

# background
feh --bg-scale $CONFDIR/walls/Black-Metal-Framed-Light-Sconce-in-Woods.jpg &

# sxhkd
# (re)load sxhkd for keybinds
if hash sxhkd >/dev/null 2>&1; then
	pkill sxhkd
	sleep 0.5
	sxhkd -c $CONFDIR/sxhkd/sxhkdrc &
fi

dunst -config $CONFDIR/dunst/dunstrc &
picom --config $CONFDIR/picom/picom.conf -b &

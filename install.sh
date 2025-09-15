#!/bin/sh

CONFDIR=~/.config/dwm-rick

# build and install dwm and friends.
./build.sh

# Install extra/supporting config bits.
rm -fr $CONFDIR && cp -R config $CONFDIR

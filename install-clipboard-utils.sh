#!/bin/bash

# =======
# Clipboard utilities installation script
# =======

# Install common clipboard utilities for terminal usage
# in chrooted Linux environments on Android.

# Includes: xclip, xsel, wl-clipboard
# These utilities enable clipboard operations in terminal
# and integration with X11/Wayland display servers.

# Targeted for any distro with **apt**, **apk** and **yum** at the moment.
# To be tested...

set -e

if [ $(id -u) -ne 0 ]
then
echo 'It should be run as root!' >&2
echo '(Emulated by PRoot)' >&2
exit 1
fi

echo 'Installing clipboard utilities...'
echo

(
which apt-get >/dev/null 2>&1 && {
apt-get update
apt-get install -y xclip xsel wl-clipboard
exit 0
}
which apk >/dev/null 2>&1 && {
apk update
apk add xclip xsel wl-clipboard
exit 0
}
which yum >/dev/null 2>&1 && {
yum install -y xclip xsel wl-clipboard
exit 0
}
which pacman >/dev/null 2>&1 && {
pacman -Sy --noconfirm xclip xsel wl-clipboard
exit 0
}
echo 'No idea about your distribution...'
echo 'Please install clipboard utilities manually.'
exit 1
)

echo
echo '============================================'
echo 'Clipboard utilities installed successfully!'
echo '============================================'
echo
echo 'Available utilities:'
echo
echo '1. xclip - Command line interface to X selections'
echo '   Usage:'
echo '     Copy: echo "text" | xclip -selection clipboard'
echo '     Paste: xclip -selection clipboard -o'
echo
echo '2. xsel - Manipulate the X selection'
echo '   Usage:'
echo '     Copy: echo "text" | xsel --clipboard --input'
echo '     Paste: xsel --clipboard --output'
echo
echo '3. wl-clipboard - Wayland clipboard utilities'
echo '   Usage:'
echo '     Copy: echo "text" | wl-copy'
echo '     Paste: wl-paste'
echo
echo 'Note: X11 utilities (xclip, xsel) require DISPLAY variable set.'
echo 'Wayland utilities (wl-clipboard) require a Wayland compositor.'
echo
echo 'For AnotherTerm with X server, you may need to:'
echo 'export DISPLAY=:0'
echo
echo 'Enjoy!'

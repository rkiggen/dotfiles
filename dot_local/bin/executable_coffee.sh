#!/usr/bin/env bash
#requires:
# 'xprintidle' for inactivity check (in ms)
# 'xdotool' to move the mouse pointer or send a key
#
#usage:
# coffee.sh [mousemove|keypress]
#   mousemove (default) - nudge the mouse pointer
#   keypress            - send a keypress

print_help() {
	cat <<EOF
Usage: $0 [mousemove|keypress] [-h|--help]

Keeps the screen from locking/sleeping by periodically nudging the
mouse or sending a keypress, but only while the system is idle (so it
won't interrupt you while you're actually using the machine).

Arguments:
  mousemove   (default) Move the mouse pointer slightly to simulate activity.
  keypress    Send a harmless keypress (shift) to simulate activity.
  -h, --help  Show this help message and exit.

Press ctrl+c to stop.
EOF
}

mode="${1:-mousemove}"
if [ "$mode" = "-h" ] || [ "$mode" = "--help" ]; then
	print_help
	exit 0
fi
if [ "$mode" != "mousemove" ] && [ "$mode" != "keypress" ]; then
	echo "Usage: $0 [mousemove|keypress]" >&2
	exit 1
fi

scriptpath="$( cd -- "$(dirname "$0")" >/dev/null 2>&1 ; pwd -P )"
artfile="$scriptpath/coffee.ascii"
if [ -e "$artfile" ]; then
	cat $artfile
fi

echo "Taking a coffee break"
echo "Press ctrl+c to start working again..."

while :; do
    if  [ $(xprintidle) -gt 5000 ]
    then
        if [ "$mode" = "keypress" ]; then
            xdotool key shift
        else
            xdotool mousemove_relative --polar 90 1
        fi
    fi

    sleep 30
done

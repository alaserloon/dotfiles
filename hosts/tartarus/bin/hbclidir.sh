#!/bin/bash
#
# Change this to specify a different handbrake preset. You can list them by running: "HandBrakeCLI --preset-list"
#
if [ -z "$1" ] ; then
    TRANSCODEDIR="."
else
    TRANSCODEDIR="$1"
fi
    find "$TRANSCODEDIR"/*.mkv -type f -exec bash -c '/usr/bin/HandBrakeCLI --preset-import-file /home/loon/bin/x265_10bit.json -i "$1" -o "${1%\.*}".mp4' __ {} \;
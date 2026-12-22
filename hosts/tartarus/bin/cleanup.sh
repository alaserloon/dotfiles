#!/usr/bin/env bash
find . -type f -name '*.mkv' -exec sh -c '
    for pathname do
        mp4_pathname=${pathname%.mkv}.mp4
        if [ -f "$mp4_pathname" ]; then
            printf "Removing duplicate %s\n" "$pathname"
             rm "$pathname"
        fi
    done' sh {} +
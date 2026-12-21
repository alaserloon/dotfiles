find . -type f -name '*.avi' -exec sh -c '
    for pathname do
        mp4_pathname=${pathname%.avi}.mp4
        if [ -f "$mp4_pathname" ]; then
            printf "Removing duplicate %s\n" "$pathname"
             rm "$pathname"
        fi
    done' sh {} +
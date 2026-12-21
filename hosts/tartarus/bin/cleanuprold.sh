find . -type f -name '*r.mp4' -exec sh -c '
    for pathname do
        mp4_pathname=${pathname%r.mp4}.mp4
        if [ -f "$mp4_pathname" ]; then
            printf "Moving re-encode to %s\n" "$pathname"
             mv "$pathname" "$mp4_pathname"
        fi
    done' sh {} +
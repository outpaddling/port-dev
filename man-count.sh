#!/bin/sh -e

printf "Man:       %s\n" $(ls Man/* | wc -l)
printf "Scripts: %s\n" $(ls Scripts/* | wc -l)
printf "TBD:\n"
for script in $(ls Scripts/*); do
    if ! fgrep -q 'Add man page template' $script; then
	echo $script
    fi
done


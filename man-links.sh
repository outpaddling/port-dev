#!/bin/sh -e

for man in $(ls -F Man/* | grep '@$'); do
    man=${man%@}
    echo $man
    rm $man
done

for script in $(ls -F Scripts/* | grep '@$'); do
    script=${script%@}
    base=${script#*/}
    if [ ! -e Man/$base.1 ]; then
	source=$(/bin/ls -l $script | awk '{ print $NF }')
	if [ -e Man/$source.1 ]; then
	    printf "$base -> $source\n"
	    (cd Man && ln -s $source.1 $base.1)
	    git add Man/$base.1
	fi
    fi
done

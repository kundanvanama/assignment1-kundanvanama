#!/bin/bash

#exit if number of arguments are not 2
if [ $# -ne 2 ]; then
    echo "Error: Two arguments required."
    echo "Usage: $0 <filesdir> <searchstr>"
    exit 1
fi

filesdir=$1;
searchstr=$2;


if [ ! -d "$filesdir" ]; then
    echo "Error: $filesdir is not a directory."
    exit 1
fi

X=$(find ${filesdir} -type f | wc -l)
Y=$(grep "${searchstr}" -r ${filesdir}| wc -l)

echo "The number of files are $X and the number of matching lines are $Y"

#!/bin/sh
# Shell script to write a string to a file
# Author: Zayed Hallab

# check input arguments
if [ $# -lt 2 ]; then
    echo "too few arguments"
    exit 1
elif [ $# -gt 2 ]; then
    echo "too many arguments"
    exit 1  
fi

writefile="$1"
writestr="$2"

directory=$(dirname "$writefile")
if ! mkdir -p "$directory"; then
    echo "failed to create directory $directory"
    exit 1
fi

if ! echo "$writestr" > "$writefile"; then
    echo "failed to write to file $writefile"
    exit 1
fi
exit 0

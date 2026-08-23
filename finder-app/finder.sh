#!/bin/sh
# Sell script to find the number of files in a directory and the number of matching lines in those files 
# Author: Zayed Hallab

# check input arguments
if [ $# -lt 2 ]; then
    echo "too few arguments"
    exit 1
elif [ $# -gt 2 ]; then
    echo "too many arguments"
    exit 1  
elif [ ! -d "$1" ]; then
    echo "first argument is not a directory"
    exit 1
elif [ ! -r "$1" ]; then
    echo "first argument is not readable"
    exit 1
fi

filesdir="$1"
searchstr="$2"
echo "Searching for '$searchstr' in '$filesdir'"

X=$(grep -r -l "$searchstr" "$filesdir" | wc -l )
Y=$(grep -r -n "$searchstr" "$filesdir" | wc -l )
echo "The number of files are $X and the number of matching lines are $Y"
exit 0
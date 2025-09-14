#!/bin/sh
# Author: Abdul Hannan

INPUT_PARAM=$#

# check if any parameter is missing
if [ $INPUT_PARAM -lt 2 ]; then
	echo "Error: One or both of required arguemtns are missing."
        exit 1
fi

filesdir=$1

# check if given directoy exists on the system
if [ ! -d "$filesdir" ]; then
	echo "Error: No such directory exist on this system."
        exit 1
fi

searchstr=$2

# couunt number of files int he directory
file_count=$(find "$filesdir" -type f | wc -l)

# how many lines match with the sarchstr
line_count=$(grep -r "$searchstr" "$filesdir" 2>/dev/null | wc -l)

#echo "The number of files in $filesdir are $file_count and number of matching lines are $line_count"
echo "The number of files are $file_count and the number of matching lines are $line_count"
exit 0

#!/bin/sh
# Author: Abdul Hannan

INPUT_PARAM=$#

# check if any parameter is missing
if [ $INPUT_PARAM -lt 2 ]; then
	echo "Error: One or both of required arguemtns are missing."
        exit 1
fi

writefile=$1
writestr=$2

dir_to_create=$(dirname "$writefile")

mkdir -p "$dir_to_create"

if [ $? -ne 0 ]; then
	echo "Error: could not create directory"
	exit 1
fi

touch "$writefile"
if [ $? -ne 0 ]; then
	echo "Erro: could not be create file"
	exit 1
fi

echo "$writestr" > "$writefile"

exit 0




#!/bin/bash

# Prints "File exists" for a regular file, otherwise "File not found".
# A directory is NOT a regular file, so it also gives "File not found".

file="$1";

if [ -z "$file" ]
then
	echo "File not found /Error"

elif [ -f "$file" ]
then
	echo "File exists"
	
else
	echo "File not found"
fi


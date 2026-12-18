#!/usr/bin/env bash

echo "Before shift:"
echo "First: $1"
echo "Second: $2"
echo "Third: $3"

shift

echo "After shift:"
echo "First: $1"
echo "Second: $2"
echo "Remaining count: $#"


while [ "$#" -gt 0 ]
do
    echo "Processing: $1"
    shift
done

echo "All parameters processed."

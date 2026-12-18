#!/bin/bash

read -rp "Enter process name: " process

if [[ -z "$process" ]];
then
	echo "Error: process name required" >&2
	exit 1
fi

while pgrep -x "$process" > /dev/null;
do
	sleep 2;
done

echo "Process $process has stopped!"


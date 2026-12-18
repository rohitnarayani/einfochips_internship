#!/bin/bash

# Reads an integer from the user and prints whether it is Even or Odd.
# Works for zero and negative numbers (decided by the last digit).

read -rp "Enter a number: " n

if [[ ! "$n" =~ ^-?[0-9]+$ ]]
then
	echo "Error: Please enter a valid integer.";

elif (( "$n" % 2 == 0 ))
then
	echo "Even"
else
	echo "Odd"
fi


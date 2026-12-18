#!/bin/bash

read -rp "Enter a string or number: " input

#convert input to lowercase
input=${input,,}

#reverse the input
reverse=""

for (( i=${#input}-1; i>=0; i-- ))
do
	reverse+="${input:i:1}";
done

#Compare original and reversed strings
if [[ "$input" == "$reverse" ]]
then
	echo "Palindrome";
else
	echo "Not a palindrome";
fi


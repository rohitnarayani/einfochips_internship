#!/bin/bash

<<comment
arr=(10 20 30 40 50 60);

for (( i=0; i<"${#arr[*]}"; i++))
do
	echo "${arr[$i]}";
done

echo "${arr[*]}";

myArr=( 10 20.4 40.3333333333 Hello "Welcome to borderland" )
echo "${myArr[*]}";
echo "Length of an array: ${#myArr[*]}";

echo "Slicing: starting index : number of values u want from starting index...";
echo "${myArr[*]:2:3}";


#Updating an array/adding new values to array

myArr+=(143 "jon snow " "rob stark");
echo "${myArr[*]}";
comment
#Storing key-value pairs in array

#first declare the array using -A

declare -A temp

temp=( [name]="Rohit" [age]=20 [gender]=Male );
echo "${temp[*]}";
echo "${temp[name]} , ${temp[age]}";

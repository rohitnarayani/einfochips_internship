#!/bin/bash

while getopts "n:a" opt
do
    case $opt in
        n)
            echo "Name: $OPTARG"
            ;;
        a)
            echo "Option A selected"
            ;;
        \?)
            echo "Invalid option"
            ;;
    esac
done

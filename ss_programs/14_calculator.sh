#!/bin/bash

echo "========== SIMPLE CALCULATOR =========="
echo "1. Addition"
echo "2. Subtraction"
echo "3. Multiplication"
echo "4. Division"
echo "======================================="

# Take user's choice
read -r -p "Enter your choice (1-4): " choice

# Validate choice
if [[ ! "$choice" =~ ^[1-4]$ ]]; then
    echo "Error: Invalid choice"
    exit 1
fi

# Take two numbers
read -r -p "Enter first number: " num1
read -r -p "Enter second number: " num2

# Validate numbers
if [[ ! "$num1" =~ ^-?[0-9]+$ ]] || [[ ! "$num2" =~ ^-?[0-9]+$ ]]; then
    echo "Error: Please enter valid integers"
    exit 1
fi

# Perform selected operation
case "$choice" in
    1)
        result=$((num1 + num2))
        echo "Result: $result"
        ;;

    2)
        result=$((num1 - num2))
        echo "Result: $result"
        ;;

    3)
        result=$((num1 * num2))
        echo "Result: $result"
        ;;

    4)
        if (( num2 == 0 )); then
            echo "Error: Cannot divide by zero"
            exit 1
        else
            result=$((num1 / num2))
            echo "Result: $result"
        fi
        ;;
esac

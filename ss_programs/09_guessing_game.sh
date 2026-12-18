#!/bin/bash

# Generate a random number between 1 and 50
secret=$(( RANDOM % 50 + 1 ))

echo "Welcome to the Number Guessing Game!"
echo "Guess a number between 1 and 50."

while true
do
    # Take input from the user
    read -r -p "Enter your guess: " guess

    # Validate input
    if [[ ! "$guess" =~ ^[0-9]+$ ]]; then
        echo "Error: Please enter a number"
        continue
    fi

    # Check whether the guess is within range
    if (( guess < 1 || guess > 50 )); then
        echo "Error: Please enter a number between 1 and 50"
        continue
    fi

    # Compare the guess with the secret number
    if (( guess == secret )); then
        echo "Correct!"
        break
    elif (( guess < secret )); then
        echo "Too low"
    else
        echo "Too high"
    fi
done


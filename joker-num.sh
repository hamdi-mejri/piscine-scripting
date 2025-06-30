#!/bin/bash

# Check argument count and if argument is a number between 1 and 100
if [ "$#" -ne 1 ] || ! [[ "$1" =~ ^[0-9]+$ ]] || [ "$1" -lt 1 ] || [ "$1" -gt 100 ]; then
    echo "Error: wrong argument"
    exit 1
fi

secret=$1
tries=5
moves=0

for ((i=tries; i>0; )); do
    echo "Enter your guess ($i tries left):"
    read guess
    # Validate input is a number and in range 1-100
    if ! [[ "$guess" =~ ^[0-9]+$ ]] || [ "$guess" -lt 1 ] || [ "$guess" -gt 100 ]; then
        continue
    fi
    moves=$((moves+1))
    if [ "$guess" -eq "$secret" ]; then
        echo "Congratulations, you found the number in $moves moves!"
        exit 0
    elif [ "$guess" -gt "$secret" ]; then
        echo "Go down"
    else
        echo "Go up"
    fi
    i=$((i-1))
done

echo "You lost, the number was $secret"
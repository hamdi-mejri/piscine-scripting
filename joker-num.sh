#! /bin/bash

secret=$1
tries_left=5

if [ "$#" -ne 1 ] || [ "$secret" -lt 1 ] || [ "$secret" -gt 100 ]; then
  echo "Error: wrong argument"
  exit 1
fi



for i in {1..5}; do

echo "Enter your guess ($tries_left tries left)"

    read guess
  if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
    continue

    elif [[ $guess -gt $secret ]]; then
    echo "Go down"
  
    ((tries_left--))
     elif [[ $guess -lt $secret ]]; then
    echo "Go Up"
  
    ((tries_left--))
    elif [[ $guess -eq $secret ]]; then
    echo "Congratulations, you found the number in $i moves!"
    exit 0
      fi
      if [[ $tries_left -eq 0 ]]; then
      echo "You lost, the number was $secret"
      fi
done
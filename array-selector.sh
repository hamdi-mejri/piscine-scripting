#! /bin/bash

couleur=("red" "blue" "green" "white" "black")
taille=${#couleur[@]}
echo $1
if ! [[ "$1" =~ ^-?[1-9]+$ ]]; then
  
  echo "Error"
  
  exit 1
fi

if [ "$#" -ne 1 ]; then
    echo "Error"
    exit 1
fi

if [ "$1" -gt "$taille" ]; then
    echo "Error"
    exit 1
fi

echo "${couleur[$(($1-1))]}"

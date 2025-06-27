#! /bin/bash

couleur=("red" "blue" "green" "white" "black")
taille=${#couleur[@]}

if ! [[ "$1" =~ ^-?[0-9]+$ ]]; then
  
  echo "Error"
  

fi

if [ "$#" -ne 1 ]; then
    echo "Error"

fi

if [ "$1" -gt "$taille" ]; then
    echo "Error"

fi

echo "${couleur[$(($1-1))]}"

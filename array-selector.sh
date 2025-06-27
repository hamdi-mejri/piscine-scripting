#! /bin/bash

couleur=("red" "blue" "green" "white" "black")


if ! [[ "$1" =~ ^-?[0-9]+$ ]] || [ "$#" -ne 1 ]; then
  
  echo "Error"
  

else
    pos=$(( $1 - 1 ))
    
    taille=${#couleur[@]} 

    if (( $pos < 0 || $pos >= $taille )); then
    echo "Error"

    else
    echo "${couleur[$pos]}"

    fi
fi

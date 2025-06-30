#!/bin/bash

noms=()
grades=()

if [ "$#" -ne 1 ]; then
    >&2 echo "Error: expect 1 argument only!"
    exit 1
fi

for i in $(seq 1 $1); do
    read -p "Student Name #$i: " nom
    #read nom 
    read -p "Student Grade #$i: " grade
    #if expr "$grade" + 0 >/dev/null 2>&1; then
    #if expr "$grade" : '^[0-9]\+$' >/dev/null || [ "$grade" -ge 0 ] || [ "$grade" -le 100 ]; then
    if [[ "$grade" =~ ^[0-9]+$ ]]; then
        if [ "$grade" -ge 0 ] && [ "$grade" -le 100 ]; then
        #if [ "$grade" -ge 0 ] && [ "$grade" -le 100 ]; then
            noms+=("$nom")
            grades+=("$grade")
        else
            >&2 echo "Error: The grade '$grade' is not a valid input. Only numerical grades between 0 and 100 are accepted."
            exit 1
        fi
    else
        >&2 echo "Error: The grade '$grade' is not a valid input. Only numerical grades between 0 and 100 are accepted."
        exit 1
    fi
done

#for i in $(seq 1 $1); do
for ((i = 0; i < $1; i++)); do
    grade="${grades[$i]}"
    nom="${noms[$i]}"

    if [ "$grade" -ge 90 ]; then
        echo "$nom: You did an excellent job!"
    elif [ "$grade" -ge 70 ]; then
        echo "$nom: You did a good job!"
    elif [ "$grade" -ge 50 ]; then
        echo "$nom: You need a bit more effort!"
    else
        echo "$nom: You had a poor performance!"
    fi
done





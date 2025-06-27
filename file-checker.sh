#! /bin/bash


Path_f=$1

if ! [[ "$#" -ne 1 ]]; then

    if [[ -f "$Path_f" ]]; then
    echo "File exists"

    fi

    if [[ -r "$Path_f" ]]; then
    echo "File is readable" 
    fi


    if [[ -w "$Path_f" ]]; then
    echo "File is not writable" 
    fi


    if  [[ -x "$Path_f" ]]; then
    echo "File is not executable" 

    fi
else
    echo "Error: No file provided"
fi 
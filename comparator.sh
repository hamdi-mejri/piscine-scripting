#! /bin/bash
x=$1
y=$2

    

    if [[ x -gt y ]]; then
  
    echo $x ">" $y
    elif [[ x -lt y ]]; then
    echo $x "<" $y
    else 
    echo $x "=" $y
    fi


#! /bin/bash
x=$1
y=$2

    
if [ "$#" -ne 2 ]; then
  echo "Error: The script only works with two arguments!"
  exit 0
fi
 

    if [[ x -gt y ]]; then
  
    echo $x ">" $y
    elif [[ x -lt y ]]; then
    echo $x "<" $y
    else 
    echo $x "=" $y
    fi

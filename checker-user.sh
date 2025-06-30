#!/bin/bash


if [ "$#" -ne 2 ]; then
  echo "Error: expect 2 argument only!"
  exit 1
elif [[ "$1" != "-e" && "$1" != "-i" ]]; then
    echo "Error: unknown flag"
fi

case "$1" in
  "-e" )
    
    if getent passwd "$2" > /dev/null; then
        echo "yes"
    else
        echo "no"
    fi
            
       
    ;;
    "-i" )
     getent passwd $2
        

        ;;
  
  * )
 
    ;;
esac



#!/bin/bash


if [ "$#" -ne 2 ]; then
  echo "Error: expect 2 argument only!"
  exit 1
elif [[ "$1" != "-e" && "$1" != "-i" ]]; then
    echo "Error: unknown flag"
fi

case "$1" in
  "-e" )
    
    if getent passwd "$2" > /dev/null; then
        echo "yes"
    else
        echo "no"
    fi
            
       
    ;;
    "-i" )
     getent passwd $2
        

        ;;
  
  * )
 
    ;;
esac














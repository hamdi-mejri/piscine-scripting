#! /bin/bash

op=$2


do_add(){
x=$1

y=$2
echo $((x + y))
}
do_sub(){
x=$1
y=$2
    echo $(( x - y ))
}

do_mult(){
x=$1
y=$2
    echo $(( x * y ))
}

do_divide(){
x=$1
y=$2
    if [ "$y" ==  0 ]; then
echo "Error: division by 0"
exit 2
fi
    echo $(( x / y ))
}



if [ "$#" -ne 3 ]; then
  echo "Error: expect 3 arguments"
  exit 1
  
  fi
if ! [[ "$1" =~ ^-?[0-9]+$ ]] || ! [[ "$3" =~ ^-?[0-9]+$ ]]; then
    echo "Error: invalid number"
    exit 4
fi
case "$op" in
  "+" )
  
         
       do_add $1 $3
    ;;
    "-" )
 
        do_sub $1 $3
        ;;
    "*" )
  
        do_mult $1 $3
        ;;
    "/")

        do_divide $1 $3  
    ;;  
    
  * )
    echo "Error: invalid operator"
    exit 3
    ;;
esac
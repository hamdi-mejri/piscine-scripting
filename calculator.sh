#! /bin/bash

x=$1
op=$2
y=$3

do_add(){

    echo $(( $x + $y ))
}
do_sub(){

    echo $(( $x - $y ))
}

do_mult(){

    echo $(( $x * $y ))
}

do_divide(){
    if [ "$y" ==  0 ]; then
echo "Error: division by 0"
exit 2
fi
    echo $(( $x / $y ))
}



if [ "$#" -ne 3 ]; then
  echo "Error: expect 3 arguments"
  exit 1
  
  fi
if ! [[ "$x" =~ ^-?[0-9]+$ ]] || ! [[ "$y" =~ ^-?[0-9]+$ ]]; then
    echo "Error: invalid number"
    exit 4
fi
case "$op" in
  "+"|"-"|"*"|"/" )
  if [[ "$op" == "+" ]]; then
         
       do_add $x $y
  elif [[ "$op" == "-" ]]; then
        do_sub $x $y
  elif [[ "$op" == "*" ]]; then
        do_mult $x $y
  elif [[ "$op" == "/" ]]; then
        do_divide $x $y  
   
  fi
  
    ;;
  * )
    echo "Error: invalid operator"
    exit 3
    ;;
esac
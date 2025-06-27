#! /bin/bash
x=$1
y=$2

if [ -z "$x" ] || [ -z "$y" ]; then
  echo "Error: Two arguments are required"
exit 0
fi
if [ "$y" ==  0 ]; then
echo "Error: division by zero is not allowed"
exit 0
fi

if ! [[ "$x" =~ ^-?[0-9]+$ ]]; then
  echo "Error: x is not an integer"
  exit 0
fi
if ! [[ "$y" =~ ^-?[0-9]+$ ]]; then
  echo "Error: y is not an integer"
  exit 0
fi


echo $(( x / y ))
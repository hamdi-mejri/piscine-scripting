#! /bin/bash
x=$1
y=$2

if [ -z "$x" ] || [ -z "$y" ]; then
  echo "Error: Two arguments are required"
exit 0
fi

if ! [[ "$x" =~ ^-?[0-9]+$ ]] || ! [[ "$y" =~ ^-?[0-9]+$ ]]; then
  echo "Error: both arguments must be integers"
 exit 0 
fi


if [[ "$x" ==  0 || "$y" == 0 ]]; then
echo "Error: division by zero is not allowed"
exit 0
fi




resultat=$(echo "$x" / "$y" | bc -l )
resultat=$(echo "$resultat" | sed 's/\.0*$//;s/\.\([0-9]*[1-9]\)0*$/.\1/')
resultat=$(echo $resultat | cut -d. -f1)
echo "$resultat"
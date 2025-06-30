#!/bin/bash

nbr_student=$1

if [ "$#" -ne 1 ]; then
 >&2 echo "Error: expect 1 argument only!"
  exit 1
fi


for ((i=1; i<=$nbr_student; i++)) do



echo 
read -p "Student Name #$i " name

read -p "Student Grade #$i " grade
if  [[ $grade -gt  100 ]] || ! [[ "$grade" =~ ^-?[0-9]+$ ]]; then
>&2 echo "Error: The grade $grade is not a valid input. Only numerical grades between 0 and 100 are accepted."
exit 1


elif [[ $grade -ge 90 ]]; then
echo $name: "You did an excellent job!"

elif [[ $grade -ge 70 ]]; then
echo $name: "You did a good job!"
elif [[ $grade -ge 50 ]]; then
echo $name: "You need a bit more effort!"

elif [[ $grade -lt 50 ]]; then
echo $name: "You had a poor performance!"

fi


done

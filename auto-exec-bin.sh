#! /bin/bash

mkdir -p ~/myBins 
printf "Hello 01 Scripting Pool" > ~/myBins/01exec
chmod +x ~/myBins/01exec

export PATH="$HOME/myBins:$PATH"

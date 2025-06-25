#! /bin/bash

mkdir -p ~/myBins 
echo "Hello 01 Scripting Pool" > ~/myBins/01exec
chmod +x ~/myBins/01exec

export PATH=$PATH:$HOME/myBins

#!/bin/bash


nohup bash -c '
    grep "moon" facts && echo "The moon fact was found!" > output.txt
' &
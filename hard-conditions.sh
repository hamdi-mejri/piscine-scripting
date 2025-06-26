#! /bin/bash

if  test -f "$1" && test -x "$1" ; then
    echo "File is executable "
else
    echo "File is executable"
fi

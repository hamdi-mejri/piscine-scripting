#! /bin/bash

if  test -f "$1" && test -x "$1" ; then
    echo "true\n"
else
    echo "false\n"
fi

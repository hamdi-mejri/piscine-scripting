#!/bin/bash

if [[ "$#" -ne 2 ]]; then
    echo "Error: expect 2 arguments" >&2
    exit 1
fi

flag="$1"
username="$2"

if [[ "$flag" != "-e" && "$flag" != "-i" ]]; then
    echo "Error: unknown flag" >&2
    exit 1
fi

user_info=$(getent passwd "$username")

if [[ "$flag" == "-e" ]]; then
    if [[ -n "$user_info" ]]; then
        echo "yes"
    else
        echo "no"
    fi

elif [[ "$flag" == "-i" ]]; then
    if [[ -n "$user_info" ]]; then
        echo "$user_info"
    fi
fi

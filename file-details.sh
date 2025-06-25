#! /bin/bash

ls -l  hard-perm/ --time-style=long-iso | sed '1d' | awk '{print $1,$6,$7,$8}'



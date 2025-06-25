#! /bin/bash
cd hard-perm
ls -l  --time-style=long-iso | sed '1d' | awk '{print $1,$6,$7,$8}'



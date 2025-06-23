#! /bin/bash
read ligne < file-researcher/facts.txt
printf "%s\n" "$ligne"
grep -n "year" file-researcher/facts.txt


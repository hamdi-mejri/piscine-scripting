#!/usr/bin/env python3
import os
import sys
import sys
import os


if len(sys.argv) != 2:
    sys.exit(1)

filepath = sys.argv[1]

if not os.path.isfile(filepath) or not os.access(filepath, os.R_OK):
    sys.exit(1)


with open(filepath, 'r', encoding='utf-8') as infile, open('out.txt', 'w', encoding='utf-8') as outfile:
    for line in infile:
        if 'pineapple' not in line:
            outfile.write(line)

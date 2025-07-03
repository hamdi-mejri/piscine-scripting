#!/usr/bin/env python3
import os
import sys

filepath=sys.argv[1]



if len(sys.argv) !=2 or not os.access(filepath, os.R_OK): 
    
    print(exit(1))
else:
  print("ok")
  with open(filepath ,'r', encoding='utf-8') as f:
        with open('out.txt', 'w', encoding='utf-8') as d:
            for line in f:
                if 'pineapple' in line:
                        break
                d.write(line)
                
            
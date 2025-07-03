#!/usr/bin/env python3
import sys

if len(sys.argv) != 2:
    print("Error: wrong number of arguments")
    sys.exit(1)

# Si on arrive ici, on a exactement un argument
arg = int(sys.argv[1])
number = arg


candidates ={}
for i in range(number):
    print("Add a new candidate:\n")
    name = input("name:")
    age = int(input("age:"))
    candidates[name]=age
    
    
for name, age in candidates.items():
    if age < 18:
        print(f"{name} is not eligible (underaged)")
    elif age > 60:
        print(f"{name} is not eligible (over the legal age)")
    else:
        print(f"{name} is eligible")
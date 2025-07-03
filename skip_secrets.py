#!/usr/bin/env python3
import sys
import os

# Vérification du nombre d'arguments
if len(sys.argv) != 2:
    sys.exit(1)

filepath = sys.argv[1]

# Vérifie si le fichier existe et est lisible
if not os.path.isfile(filepath) or not os.access(filepath, os.R_OK):
    sys.exit(1)

# Lecture du fichier et écriture dans out.txt en sautant les lignes contenant "pineapple"
with open(filepath, 'r', encoding='utf-8') as infile, open('out.txt', 'w', encoding='utf-8') as outfile:
    for line in infile:
        if 'pineapple' not in line:
            outfile.write(line)

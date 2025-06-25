#!/bin/bash

touch file1.txt                           # Création du fichier
truncate -s 1000 file1.txt                # Taille à 1000 octets
chmod 600 file1.txt                       # Permissions rw-------
touch -a -m -t 202201010000 file1.txt     # Dates d'accès/modif à 1er janv. 2022

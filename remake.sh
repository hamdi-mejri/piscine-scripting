#! /bin/bash


if [ "$#" -ne 1 ] || ! [ -d $1 ]; then
    echo "Error"
    exit 1
fi

touch ./dossier/ciao && chmod 442 ./dossier/ciao
touch ./dossier/mamma && chmod 777 ./dossier/mamma
touch ./dossier/guarda && chmod 400 ./dossier/guarda
touch ./dossier/come && chmod 642 ./dossier/come
touch ./dossier/mi && chmod 452 ./dossier/mi
touch ./dossier/diverto && chmod 421 ./dossier/diverto
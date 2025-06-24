#! /bin/bash

find . -iregex ".*\.txt"  | cut -d '/' -f3 | cut -d '.' -f1




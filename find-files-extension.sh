#! /bin/bash

find . -regex ".*\.txt"  && cut -d '/' -f3 | cut -d '.' -f1




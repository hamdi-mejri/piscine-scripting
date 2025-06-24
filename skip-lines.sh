#! /bin/bash

ls -l | sed -n '2p' | ls -l | sed -n 'p;n'


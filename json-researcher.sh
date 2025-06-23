#! /bin/bash

curl -s https://one.devops-cloud.01edu.ai/assets/superhero/all.json  | jq '.[] | select(.id == 1)'  | grep -E '"name"|"power"'


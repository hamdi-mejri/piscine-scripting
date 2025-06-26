#!/bin/bash

cat << 'EOF' > show-info.sh

cat -e << EOT
The current directory is: $PWD
The default paths are: $PATH
The current user is: $USERNAME
EOT
EOF




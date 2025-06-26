#!/bin/bash

cat << 'EOF' > show-info.sh

cat -e << EOT
The current directory is: $PATH
The default paths are: $HOME
The current user is: $USERNAME
EOT
EOF




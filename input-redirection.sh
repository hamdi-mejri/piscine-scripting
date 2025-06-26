#!/bin/bash

cat << 'EOF' > show-info.sh
#!/bin/bash
cat -e << EOT
The current directory is: $PATH
The default paths are: $HOME
The current user is: $USERNAME
EOT
EOF




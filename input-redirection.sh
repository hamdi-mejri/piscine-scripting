#! /bin/bash
cat << 'EOF' > show-info.sh

cat -e << EOT
PATH: $PATH
HOME: $HOME
USER: $USER
EOT
EOF

chmod +x show-info.sh


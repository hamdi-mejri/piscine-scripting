#! /bin/bash
cat << 'EOF' > show-info.sh

cat -e << end
PATH: $PATH
HOME: $HOME
USER: $USER
end
EOF



#! /bin/bash
cat << 'EOF' > show-info.sh

cat -e << end
The current directory is:$PWD
The default paths are:$PATH
The current user is:$USER
end
EOF

chmod +x show-info.sh

	

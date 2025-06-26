#! /bin/bash
cat << 'EOF' > show-info.sh

cat -e << end
The current directory is:"PWD: $PWD
The default paths are:PATH: $PATH
The current user is:USER: $USER
end
EOF

	

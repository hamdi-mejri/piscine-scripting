#! /bin/bash

export PATH="$HOME/myBins:$PATH"

cat > "$HOME/myBins/01exec" <<'EOF'
#! /bin/bash
printf "Executing auto-exec-bin.sh...\n"
EOF

chmod +x "$HOME/myBins/01exec"``




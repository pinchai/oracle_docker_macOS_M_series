#!/bin/bash
set -e

echo "Running OScript.sql against FREEPDB1..."
export TWO_TASK=localhost:1521/FREEPDB1
cd /tmp
sqlplus -s /nolog <<'EOF'
@/opt/oracle/OScript.sql
EXIT;
EOF
echo "OScript.sql execution completed."

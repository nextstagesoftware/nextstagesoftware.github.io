#!/bin/bash
# Move to the directory containing this script
cd "$(dirname "$0")"

echo "=========================================================="
echo " Starting local development server for Next Stage Software"
echo " Access your site locally at: http://localhost:8005"
echo "=========================================================="
python3 -m http.server 8005

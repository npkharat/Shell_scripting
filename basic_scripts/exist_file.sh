#!/bin/bash

cat <<EOF
###########################
# Checking if file exists #
###########################
EOF

read -p "Enter the file name: " file_name
read -p "Enter the path: " path_name

result=$(find "$path_name" -type f -name "$file_name" 2>/dev/null -print -quit)
if [ -n "$result" ]
then
	echo "File Exists, path= $result"
else
	echo "File doesnt exists"

fi

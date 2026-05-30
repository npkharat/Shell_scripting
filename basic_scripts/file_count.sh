#!/bin/bash

echo "---------------------------"
cat <<EOF

##################################
# Counting file in the directory #
##################################

EOF

echo "Counting file in the directory"

read -p "Enter dir to count files(example: /root/home): " dir


count=$(find $dir -type f 2>>/dev/null | wc -l)


echo "Total file in the directory are $count"


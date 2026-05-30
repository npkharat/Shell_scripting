#!/bin/bash

cat <<EOF
#################
#disk monitoring#
#################
EOF

THRESHOLD=80
MESSAGE=""
while read -r usage mount

do
	usage=$(echo $usage | tr -d '%')
	
	if [ "$usage" -le "$THRESHOLD" ]
	then
		MESSAGE+="${usage}% of $mount is greater than limits"$'\n'	

	fi

done < <(df -hP | awk '$6=="/" || $6=="/boot" {print $5, $6}')

echo -e "$MESSAGE"


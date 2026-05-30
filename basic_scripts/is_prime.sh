#!/bin/bash

cat << EOF
###############################
# checking if number is prime #
###############################
EOF

read -p "Enter the number: " number

if [ "$number" -le 1 ];
then
	echo "Enter number greater than 1"
	exit 0

elif [ "$number" -eq 2 ] || [ "$number" -eq 3 ];
then
	echo "$number is prime"
	exit 0
fi

end=$(echo "sqrt($number)" | bc -l | cut -d'.' -f1)

for i in $(seq 2 "$end");
do
	if [ $((number % i)) -eq 0 ];
	then
		echo "Number is not prime"
		exit 0
	fi
done

echo "Number is Prime"

#!/bin/bash

echo "Enter any number for which you want to see table"
echo "--------------------------------------"

read -p "Enter the number:" number

for i in {1..10}
do 
	answer=$((number * i))
	echo "$number X $i = $answer"
done

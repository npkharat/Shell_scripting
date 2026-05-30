#!/bin/bash

echo "Finding largest number"

read -p "Enter number 1", num1
read -p "Enter number 2", num2
read -p "Enter number 3", num3

if [ $num1 -ge $num2 ] && [ $num1 -ge $num3 ]
then
	echo "Number 1 is greater, $num1"
elif [ $num2 -ge $num3 ]
then
	echo "Number 2 is greater, $num2"
else
	echo "Number 3 is greater, $num3"

fi

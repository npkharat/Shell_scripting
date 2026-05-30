#!/bin/bash
echo "Adding two numbers"

echo "Enter number 1: "
read num1

echo "Entered number 1 is $num1"

echo "Enter number 2: "
read num2

echo "Entered number 2 is : $num2"

SUM=$(($num1+$num2))
echo "Addition of $num1 & $num2 is $SUM"

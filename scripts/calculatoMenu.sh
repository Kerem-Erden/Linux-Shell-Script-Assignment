#!/bin/bash

echo "Choose one: "
echo "1) Addition"
echo "2) Subtraction"
echo "3) Multiplication"
echo "4) Division"
echo "5) Modulus"
echo "6) Exit"
read choosen

echo "Print first number: "
read num1
echo "Print second number: "
read num2
result

case $choosen in
	1)
	result=((num1 + num2));;
	2)
	result=((num1 - num2));;
	3)
	result=((num1 * num2));;
	4)
	result=((num1 / num2));;
	5)
	result=((num1 % num2));;
esac


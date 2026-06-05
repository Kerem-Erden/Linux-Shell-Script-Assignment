#!/bin/bash

greeting() {
    name=$1
    echo "Hello $name welcome."
}

addition() {
    num1=$1
    num2=$2
    sum=$(( num1 + num2 ))
    echo "Sum: $sum"
}

echo "Enter your name:"
read username

echo "Enter first number:"
read firstNum

echo "Enter second number:"
read secondNum

greeting "$username"
addition "$firstNum" "$secondNum"

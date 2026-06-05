#!/bin/bash

echo "Print a number:"
read number

if (( number <= 1 ))
then
    echo "$number is not prime."
    exit 0
fi

isPrime=1

for (( i=2; i<number; i++ ))
do
    if (( number % i == 0 ))
    then
        isPrime=0
        break
    fi
done

if (( isPrime == 1 ))
then
    echo "$number is prime."
else
    echo "$number is not prime."
fi

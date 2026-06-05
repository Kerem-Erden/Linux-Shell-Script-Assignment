#!/bin/bash

n=$1
fact=1
i=1

while [ $i -le $n ]
do
    fact=$(( fact * i ))
    ((i++))
done

echo "Factorial: $fact"

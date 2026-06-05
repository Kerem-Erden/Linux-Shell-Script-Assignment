#!/bin/bash

x1=0
x2=1
x3
i=1
n=$1

while  [ $i -le $n ]
do
	x3=$(( x1+ x2 ))
	echo "$x3"
	x1=$x2
	x2=$x3
	((++i))
done	

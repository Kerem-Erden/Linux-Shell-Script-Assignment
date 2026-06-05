#!/bin/bash

i=1

while [ $i -le 20 ]
do
	if [ $(( i % 2 )) -eq 0 ]
	then 
	echo "$i (even)"
	else
	echo "$i"
	fi
	((++i))
done

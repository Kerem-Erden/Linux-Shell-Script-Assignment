#!/bin/bash

echo "Print the score (0-100):"
read score

if [ -z "$score" ]
then
    echo "Missing argument."
elif (( score < 0 || score > 100 ))
then
    echo "Score range must be 0-100."
elif (( score >= 90 ))
then
    echo "A"
elif (( score >= 80 ))
then
    echo "B"
elif (( score >= 70 ))
then
    echo "C"
elif (( score >= 60 ))
then
    echo "D"
else
    echo "F"
fi

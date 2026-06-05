#!/bin/bash

echo "What is your name? "
read name
echo "What is your lastname? "
read lastname
echo "How old are you? "
read age

currentDate="$(date +%Y)"
bornYear="$((currentDate - age))"

echo "Hello $name $lastname you were born in: $bornYear"


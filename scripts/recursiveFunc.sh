#!/bin/bash

factorial() {
    local n=$1

    if (( n == 0 || n == 1 ))
    then
        echo 1
    else
        local res=$(factorial $(( n - 1 )))
        echo $(( n * res ))
    fi
}

echo "Enter a number:"
read number

if (( number < 0 ))
then
    echo "Negative numbers are not allowed."
    exit 1
fi

result=$(factorial "$number")

echo "Result : $result"

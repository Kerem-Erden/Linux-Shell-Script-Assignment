#!/bin/bash

echo "Print first string:"
read firstString

echo "Print second string:"
read secondString

if [ "$firstString" = "$secondString" ]
then
    echo "Equal"
else
    if [[ "$firstString" < "$secondString" ]]
    then
        echo "$firstString comes first alphabetically."
    else
        echo "$secondString comes first alphabetically."
    fi
fi

#!/bin/bash

filename=$1

if [ $# -eq 0 ]
then
    echo "Usage: $0 filename"
    exit 1
fi

if [ -e "$filename" ]
then
    echo "Exists"
else
    echo "Does not exist"
fi

if [ -f "$filename" ]
then
    echo "This is a regular file."
fi

if [ -d "$filename" ]
then
    echo "This is a directory."
fi

if [ -w "$filename" ]
then
    echo "Writable"
fi

if [ -r "$filename" ]
then
    echo "Readable"
fi

if [ -x "$filename" ]
then
    echo "Executable"
fi

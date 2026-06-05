#!/bin/bash

touch exist.txt

ls exist.txt
status=$?
echo "Exist status: $status"
echo "0 means success"

ls notExist.txt
status=$?
echo "Non-exist status: $status"
echo "Non-zero means error"

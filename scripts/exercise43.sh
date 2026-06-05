#!/bin/bash

echo "A"
mkdir test_folder && echo "Test folder created." || echo "Error test folder doesn't created!"

echo -e "\nB"
touch removedFile.txt
rm removedFile.txt && echo "Test file removed." || echo "Error test file dosen't removed!"

echo -e "\nC"
mkdir newFolder && cd newFolder && echo "New folder created and opened." || echo "Error new folder dosen't created and opened!"

#!/bin/bash

echo "Print a letter: "
read letter

case $letter in 
	"a")
	echo "$letter is a vowel.";;
	
	"e")
        echo "$letter is a vowel.";;
	
	"i")
        echo "$letter is a vowel.";;
	
	"o")
        echo "$letter is a vowel.";;
	
	"u")
        echo "$letter is a vowel.";;
	
	"A")
        echo "$letter is a vowel.";;
        
	"E")
        echo "$letter is a vowel.";;
        
	"I")
        echo "$letter is a vowel.";;
        
	"O")
        echo "$letter is a vowel.";;
        
	"U")
        echo "$letter is a vowel.";;
	
	*)
	echo "$letter is a consonant"
esac


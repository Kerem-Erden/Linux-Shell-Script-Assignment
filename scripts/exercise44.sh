#!/bin/bash

echo "Cikti dosyaya yaziliyor"
ls > output.txt

echo "Hata mesaji dosyaya yaziliyor"
ls /olmayan2 > error.txt


echo "Hem cikti hem hata ayni dosyaya yaziliyor"
ls /etc /olmayan2 &> combined.txt

#!/bin/bash

# Gecici dosya adi
TEMP_FILE="gecici_veriler.txt"

# Sinyal yakalayici fonksiyon (Cleanup)
# Kullanici CTRL+C (SIGINT) bastiginda burasi calisacak
cleanup() {
    echo -e "\nSinyal yakalandi! Gecici dosya siliniyor: $TEMP_FILE"
    rm -f "$TEMP_FILE"
    exit 1
}

# SIGINT (CTRL+C) sinyalini yakala ve cleanup fonksiyonunu calistir
trap cleanup SIGINT

# Gecici dosyayi olustur
touch "$TEMP_FILE"
echo "Dosya olusturuldu: $TEMP_FILE. Veri yaziliyor (Durdurmak icin CTRL+C basin)"

# Sonsuz dongude veri yazma islemi
sayac=1
while true
do
    echo "$sayac" >> "$TEMP_FILE"
    ((sayac++))
done

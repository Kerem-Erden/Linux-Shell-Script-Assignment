#!/bin/bash

echo -e "Exercise 56\n"
touch studentData.txt
dosya="studentDatas.txt"

> "$dosya"

i=1
while ((i <= 5))
do
    echo "Print $i - student name and 3 exams: (EX: kerem 10 20 30)"
    read name ex1 ex2 ex3
    echo "$name $ex1 $ex2 $ex3" >> "$dosya"
    ((i++))
done

awk '
BEGIN {
    printf "\n Awk Process"
}
{
    name = $1
    n1 = $2
    n2 = $3
    n3 = $4

    high = n1
    if (n2 > high) high = n2
    if (n3 > high) high = n3

    low = n1
    if (n2 < low) low = n2
    if (n3 < low) low = n3

    ortalama = int((n1 + n2 + n3) / 3)
    
    toplamOrtalama += ortalama

    if (ortalama >= 90 && ortalama <= 100) { harf = "A" }
    else if (ortalama >= 80 && ortalama < 90) { harf = "B" }
    else if (ortalama >= 70 && ortalama < 80) { harf = "C" }
    else if (ortalama >= 60 && ortalama < 70) { harf = "D" }
    else { harf = "F" }

    printf "%s Grade: %s, Average: %d, High Score: %d, Lowest Score: %d\n", name, harf, ortalama, high, low
    satir++
}
END {
    if (satir > 0) {
        genelOrtalama = int(toplamOrtalama / satir)
    }

    if (genelOrtalama >= 90 && genelOrtalama <= 100) { gHarf = "A" }
    else if (genelOrtalama >= 80 && genelOrtalama < 90) { gHarf = "B" }
    else if (genelOrtalama >= 70 && genelOrtalama < 80) { gHarf = "C" }
    else if (genelOrtalama >= 60 && genelOrtalama < 70) { gHarf = "D" }
    else { gHarf = "F" }

    printf "General Average: %d (%s)\n", genelOrtalama, gHarf
}' "$dosya"

BEGIN {
    printf "Exercise 53\n"
}
{
    ortalama = (($3 + $4 + $5) / 3)
    
    if (ortalama >= 90 && ortalama <= 100) {
        harf = "A"
    }
    else if (ortalama >= 80 && ortalama < 90) {
        harf = "B"
    }
    else if (ortalama >= 70 && ortalama < 80) {
        harf = "C"
    }
    else if (ortalama >= 60 && ortalama < 70) {
        harf = "D"
    }
    else {
        harf = "F"
    }
    
    printf "%s %s %s average: %d\n", $1, $2, harf, ortalama
    genelOrt += ortalama

    if (NF > 0) {
        i++
    }
}
END {
    printf "\n"
    if (i > 0) {
        genelOrt = (genelOrt / i)
    }
    
    if (genelOrt >= 90 && genelOrt <= 100) {
        genelHarf = "A"
    }
    else if (genelOrt >= 80 && genelOrt < 90) {
        genelHarf = "B"
    }
    else if (genelOrt >= 70 && genelOrt < 80) {
        genelHarf = "C"
    }
    else if (genelOrt >= 60 && genelOrt < 70) {
        genelHarf = "D"
    }
    else {
        genelHarf = "F"
    }
    
    printf "General Average: %d (%s)\n", genelOrt, genelHarf
}

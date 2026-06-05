BEGIN { 
    printf "Exercise 51\n"
} 
{ 
    printf "%3d %-12s %10.2f\n", NR, $2, $4
    toplam += ($3 * $4) 
} 
END { 
    printf "GENEL TOPLAM: %.2f\n", toplam
}

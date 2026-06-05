BEGIN { 
    print "Rapor"
} 
{ 
    toplam += ($3 * $4) 
} 
END { 
    print "GENEL TOPLAM: " toplam " TL"
}

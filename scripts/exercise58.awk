BEGIN {
    printf "%-6s %-12s %-12s %-10s %-10s %-10s\n", "ID", "İsim", "Kategori", "Adet", "Fiyat", "Toplam"
}
{
    id = $1
    isim = $2
    kategori = $3
    adet = $4
    fiyat = $5
    
    satirToplam = adet * fiyat
    
    kategoriAdet[kategori] += adet
    kategoriMaliyet[kategori] += satirToplam
    
    genelAdet += adet
    genelMaliyet += satirToplam

    printf "%-6s %-12s %-12s %-10d %-10.2f %-10.2f", id, isim, kategori, adet, fiyat, satirToplam

    if (adet < 5) {
        printf " -> [KRITIK STOK!]"
    }
    printf "\n"
}
END {
    printf "KATEGORİ BAZLI ALT TOPLAMLAR:\n"
    printf "%-15s %-15s %-15s\n", "Kategori", "Toplam Adet", "Toplam Maliyet"
    for (kat in kategoriMaliyet) {
        printf "%-15s %-15d %-15.2f\n", kat, kategoriAdet[kat], kategoriMaliyet[kat]
    }
    
    printf "%-32s %-15d %-15.2f\n", "GENEL TOPLAM:", genelAdet, genelMaliyet
}

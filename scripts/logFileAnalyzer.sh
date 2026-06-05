#!/bin/bash

log_dosyasi="test.log"

awk '
BEGIN {
    print "            ERİŞİM LOG ANALİZ RAPORU              "
}
{
    
    ip = $3
    durum = $5
    zaman = $2
    
    split(zaman, zaman_dizisi, ":")
    saat = zaman_dizisi[1]

    toplam_istek++

    ip_sayilari[ip]++

    if (durum == "200") {
        basarili++
    } else if (durum == "404" || durum == "500") {
        basarisiz++
    }

    saatlik_istek[saat]++
}
END {
    printf " (a) Toplam İstek Sayısı: %d\n", toplam_istek

    en_yuksek_frekans = 0
    en_aktif_ip = ""
    for (i in ip_sayilari) {
        if (ip_sayilari[i] > en_yuksek_frekans) {
            en_yuksek_frekans = ip_sayilari[i]
            en_aktif_ip = i
        }
    }
    printf " (b) En Sık İstek Atan IP : %s (%d kez)\n", en_aktif_ip, en_yuksek_frekans

    printf " (c) Durum Kodları Dağılımı:\n"
    printf "     - Başarılı (200)   : %d\n", basarili
    printf "     - Başarısız (404/500): %d\n", basarisiz

    printf " (d) Alfabetik Sıralı Benzersiz IP Listesi:\n"
    
    benzersiz_ip_sayisi = asorti(ip_sayilari, sirali_ipleri, "@ind_str_asc")
    
    for (idx = 1; idx <= benzersiz_ip_sayisi; idx++) {
        printf "     - %s\n", sirali_ipleri[idx]
    }
    print "--------------------------------------------------"

    printf " (e) Saatlik İstek Yoğunluğu:\n"
    for (h = 0; h <= 23; h++) {
        saat_str = sprintf("%02d", h)
        if (saat_str in saatlik_istek) {
            printf "     - Saat %s:00 -> %d istek\n", saat_str, saatlik_istek[saat_str]
        }
    }
}' "$log_dosyasi"

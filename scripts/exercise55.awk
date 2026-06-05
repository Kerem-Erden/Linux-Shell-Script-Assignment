BEGIN {
    printf "Sayiyi girin: "
    getline sayi < "-"

    gecici = sayi
    ters_sayi = 0

    while (gecici > 0) {
        kalan = gecici % 10
        ters_sayi = (ters_sayi * 10) + kalan
        gecici = int(gecici / 10)
    }

    printf "Girilen Sayi : %s\n", sayi
    printf "Tersi        : %d\n", ters_sayi
}

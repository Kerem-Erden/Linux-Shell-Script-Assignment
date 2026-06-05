BEGIN {
    printf "Sayı girin: "
    getline sayi < "-"

    printf "\n%d için Çarpım Tablosu:\n", sayi

    for (i = 1; i <= 10; i++) {
        printf "%d x %d = %d\n", sayi, i, (sayi * i)
    }
}

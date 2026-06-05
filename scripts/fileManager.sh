#!/bin/bash

while true
do
    echo "        Dosya Yonetimi      "
    echo "1) Klasördeki Dosyaları Listele"
    echo "2) İsme Göre Dosya Ara"
    echo "3) Dosya İçeriğini Satır Numaralarıyla Göster"
    echo "4) Dosyadaki Kelime ve Satır Sayısını Say"
    echo "5) İki Dosyayı Karşılaştır ve Farkları Göster"
    echo "6) Dosyayı Sıkıştır (.gz)"
    echo "7) Bir Klasörün Disk Kullanımını Göster"
    echo "8) Çıkış"
    read -p "Lütfen bir seçenek girin (1-8): " secim

    case $secim in
        1)
            read -p "Listelenecek klasör yolunu girin (Boş bırakırsanız şu anki dizin): " dizin
            [ -z "$dizin" ] && dizin="."
            ls -lh "$dizin"
            ;;

        2)
            read -p "Aranacak klasör yolunu girin: " dizin
            read -p "Aranacak dosya adını (veya bir kısmını) girin: " dosya_adi
            find "$dizin" -type f -name "*$dosya_adi*" 2>/dev/null
            ;;

        3)
            read -p "İçeriği gösterilecek dosya yolunu girin: " dosya
            awk '{printf "%d: %s\n", NR, $0}' "$dosya"
            ;;

        4)
            read -p "Sayım yapılacak dosya yolunu girin: " dosya
            satir=$(wc -l < "$dosya")
            kelime=$(wc -w < "$dosya")
            echo "Toplam Satır Sayısı : $satir"
            echo "Toplam Kelime Sayısı: $kelime"
            ;;

        5)
            read -p "Birinci dosya yolunu girin: " dosya1
            read -p "İkinci dosya yolunu girin: " dosya2
            diff -u "$dosya1" "$dosya2"
            if [ $? -eq 0 ]; then
                echo "İki dosya arasında hiçbir fark bulunamadı."
            fi
            ;;

        6)
            read -p "Sıkıştırılacak dosya yolunu girin: " dosya
            gzip -k "$dosya"
            echo "İşlem Başarılı! '$dosya.gz' oluşturuldu."
            ;;

        7)
            read -p "Disk kullanımı gösterilecek klasör yolunu girin: " dizin
            du -sh "$dizin" 2>/dev/null
            ;;

        8)
            echo "Utility programından çıkılıyor."
            exit 0
            ;;

        *)
            echo "GEÇERSİZ SEÇENEK! Lütfen 1 ile 8 arasında bir rakam girin."
            ;;
    esac

    read -p -n 1 -s -r -p $'\nDevam etmek için bir tuşa basın...'
    echo ""
done

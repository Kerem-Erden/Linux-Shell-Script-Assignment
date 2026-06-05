#!/bin/bash

timestamp=$(date +"%Y-%m-%d_%H-%M-%S")
rapor_dosyasi="system_report_${timestamp}.txt"

yazdir() {
    echo -e "$1" | tee -a "$rapor_dosyasi"
}

yazdir "                     SİSTEM BİLGİLERİ DASHBOARD                      "
yazdir "         Rapor Tarihi: $(date +'%Y-%m-%d %H:%M:%S')                  "

yazdir "\n[a] KULLANICI VE GİRİŞ BİLGİLERİ"
yazdir "Aktif Kullanıcı  : $(whoami)"

giris_zamani=$(who | grep "$(whoami)" | awk '{print $3, $4}' | head -n 1)
[ -z "$giris_zamani" ] && giris_zamani="WSL/Local Oturumu Açık"
yazdir "Giriş Zamanı     : $giris_zamani"

yazdir "\n[b] SİSTEM ÇALIŞMA SÜRESİ (UPTIME)"
yazdir "-----------------------------------------"
yazdir "Uptime Bilgisi   : $(uptime -p)"

yazdir "\n[c] KABUK VE İŞLETİM SİSTEMİ TİPİ"
yazdir "-----------------------------------------"
yazdir "Mevcut Shell     : $SHELL"
yazdir "OS Tipi          : $(uname -o)"

if [ -f /etc/os-release ]; then
    os_name=$(awk -F= '/^NAME=/{print $2}' /etc/os-release | tr -d '"')
    yazdir "Dağıtım İsmi     : $os_name"
fi

yazdir "\n[d] DİZİN BİLGİLERİ"
yazdir "-----------------------------------------"
yazdir "Ev (Home) Dizini : $HOME"
yazdir "Mevcut Dizin     : $(pwd)"

yazdir "\n[e] CPU BİLGİSİ"
yazdir "-----------------------------------------"
if [ -f /proc/cpuinfo ]; then
    cpu_model=$(awk -F: '/model name/ {print $2; exit}' /proc/cpuinfo | sed 's/^[ \t]*//')
    cpu_cekirdek=$(awk '/cpu cores/ {print $4; exit}' /proc/cpuinfo)
    [ -z "$cpu_cekirdek" ] && cpu_cekirdek=$(nproc)
    yazdir "CPU Modeli       : $cpu_model"
    yazdir "Çekirdek Sayısı  : $cpu_cekirdek"
else
    yazdir "CPU Bilgisi      : Alınamadı (/proc/cpuinfo yok)"
fi

yazdir "\n[f] BELLEK (MEMORY) KULLANIMI"
yazdir "-----------------------------------------"

if [ -f /proc/meminfo ]; then
    free -m | awk 'NR==1{print "         Total(MB)   Used(MB)   Free(MB)"} NR==2{printf "RAM:     %-11d %-10d %-10d\n", $2, $3, $4}'
else
    yazdir "Bellek Bilgisi   : Alınamadı"
fi

yazdir "\n[g] DİSK KULLANIM ÖZETİ"
yazdir "-----------------------------------------"

df -h | awk 'NR==1 || /^\/dev/ || /^C:/ || /^D:/ {printf "%-20s %-6s %-6s %-6s %-5s %s\n", $1, $2, $3, $4, $5, $6}'

yazdir "\n[h] ÇALIŞAN PROSES SAYISI"
yazdir "-----------------------------------------"

proses_sayisi=$(ps -ax 2>/dev/null | wc -l)
yazdir "Aktif Proses     : $proses_sayisi adet"

yazdir "\n[i] AĞ ARAYÜZLERİ VE IP ADRESLERİ"
yazdir "-----------------------------------------"

if command -v ip &> /dev/null; then
    ip -o addr show | awk '{split($4, a, "/"); printf "Arayüz: %-10s | IP: %s\n", $2, a[1]}' | grep -v "127.0.0.1"
elif command -v ifconfig &> /dev/null; then
    ifconfig | awk '/inet / && !/127.0.0.1/ {printf "IP Adresi: %s\n", $2}'
else
    yazdir "HATA: ip veya ifconfig komutu sistemde bulunamadı."
fi

yazdir "\n====================================================================="
yazdir "Rapor başarıyla kaydedildi: $rapor_dosyasi"

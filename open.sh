#!/bin/bash

# Fungsi untuk kembali ke menu utama
function home_menu() {
    clear
    echo "--------------------------------------"
    echo "          SCREEN MIRRORING           "
    echo "--------------------------------------"
    echo "1. USB"
    echo "2. WiFi"
    echo "3. Keluar"
    echo ""
    read -p "pilih: " main_choice

    case $main_choice in
        1) usb_menu ;;
        2) wifi_menu ;;
        3) exit ;;
        *) home_menu ;;
    esac
}

# Menu USB
function usb_menu() {
    clear
    echo "connect to your phone use cable with usb otg"
    echo "--------------------------------------"
    echo "2. Connect"
    echo "(@c untuk balik ke home)"
    echo ""
    read -p "pilih: " usb_choice
    
    if [ "$usb_choice" == "2" ]; then
        echo "Mencari sambungan USB..."
        # Menjalankan scrcpy dalam mod kotak (windowed)
        scrcpy --no-audio --no-control --max-fps=15 --window-title "Mirror-USB"
        home_menu
    elif [ "$usb_choice" == "@c" ]; then
        home_menu
    else
        usb_menu
    fi
}

# Menu WiFi
function wifi_menu() {
    clear
    echo "pls connect"
    echo "--------------------------------------"
    echo "1. Pair"
    echo "2. Connect"
    echo "(@c untuk balik ke home)"
    echo ""
    read -p "pilih: " wifi_choice

    case $wifi_choice in
        1)
            read -p "ip: " ip
            read -p "port: " port
            read -p "pair code: " pcode
            adb pair $ip:$port $pcode
            echo "Pairing selesai! Sila pilih Connect sekarang."
            sleep 2
            wifi_menu
            ;;
        2)
            echo "(warning: if your phone not support wireless debugging port can be 5555)"
            read -p "ip: " ip
            read -p "port: " port
            echo "--------------------------------------"
            echo "1. Connect"
            read -p "pilih: " c_choice
            if [ "$c_choice" == "1" ]; then
                adb connect $ip:$port
                scrcpy --no-audio --no-control --max-fps=15 --window-title "Mirror-WiFi"
                home_menu
            fi
            ;;
        "@c") home_menu ;;
        *) wifi_menu ;;
    esac
}

# Jalankan skrip
home_menu


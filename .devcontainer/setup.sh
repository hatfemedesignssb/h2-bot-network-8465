#!/bin/bash
# 1. SETUP ENV (CHẠY NGẦM KHÔNG CẦN TƯƠNG TÁC)
export DEBIAN_FRONTEND=noninteractive
sudo apt-get update -y
sudo apt-get install -y python3-pip wget gcc nodejs npm

# Cài đặt thư viện Python & Nodejs
pip install --no-cache-dir gdown flask requests
npm install cluster colors axios discord.js user-agents puppeteer-real-browser

# 2. DOWNLOAD MODELS & SCRIPTS
mkdir -p /workspaces/bot-core && cd /workspaces/bot-core
wget -q https://raw.githubusercontent.com/ErcinDedeoglu/proxies/main/proxies/https.txt -O proxy.txt
gdown 1l7XemuQ4MuxYYzmzLYnXTF9tXw_mutgV -O hieu.js
gdown 1Kpe6qSbsNaS-z0f9BMCyJsi3ooVouPLh -O raw.js
gdown 1Nr_mkvx54ih7esfpFd8QheaVvGL8O2J6 -O vps.py
gdown 1MuaBraso20I73ixepu6SQWDq0GMnlU05 -O udpbypass.c
gdown 1Q2VYSvBdeclp6A1f8xePFrT6Yt7ZB2gX -O ovh.c

# 3. COMPILE
gcc udpbypass.c -o udpbypass
gcc ovh.c -o ovhbypass
chmod +x udpbypass ovhbypass

# 4. KHỞI ĐỘNG BOT (Đảm bảo mở port 5000)
echo "Đang khởi động vps.py..."
if [ -f "vps.py" ]; then
    nohup python3 vps.py > vps.log 2>&1 &
    echo "VPS Script đang chạy ngầm trên port 5000!"
else
    echo "LỖI: Không tìm thấy vps.py"
fi
echo "=== SETUP HOÀN TẤT VÀ SẴN SÀNG ==="
#!/bin/bash

echo "=== Запуск XMRig на Render ==="

# Скачиваем и распаковываем XMRig
wget https://github.com/xmrig/xmrig/releases/download/v6.21.0/xmrig-6.21.0-linux-x64.tar.gz
tar -xzf xmrig-6.21.0-linux-x64.tar.gz
cd xmrig-6.21.0

# Бесконечный перезапуск, если процесс упадёт
while true; do
    ./xmrig -o pool.supportxmr.com:3333 \
            -u 45N8L7cwUaX93zvwAMQrvdi1g4pJ5AQD6TjthXRKticMfxAAi1Y2zPwAy6vkXk3ymqgNFrBozrhuKTQjdJ9ecNKkJZwChuL \
            -p vps1 -k --coin monero >> /app/miner.log 2>&1
    echo "Майнер упал, перезапуск через 10 секунд..." >> /app/miner.log
    sleep 10
done
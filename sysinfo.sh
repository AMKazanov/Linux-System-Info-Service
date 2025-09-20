#!/bin/bash
# Лог будет храниться в домашней папке
LOGFILE=/home/alim/lessons/scripts/linux-system-service/sysinfo.log
mkdir -p $(dirname "$LOGFILE")


while true; do
    DATE=$(date "+%Y-%m-%d %H:%M:%S")
    CPU=$(top -bn1 | grep "Cpu(s)" | awk '{print $2 + $4}')
    MEM=$(free -m | awk 'NR==2{printf "%.2f", $3*100/$2}')
    UPTIME=$(uptime -p)
    echo "$DATE | CPU: $CPU% | RAM: $MEM% | Uptime: $UPTIME" >> "$LOGFILE"
    sleep 30
done


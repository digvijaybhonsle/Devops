#!/bin/bash

echo "================================="
echo "       LINUX HEALTH CHECK"
echo "================================="

echo
echo "[1] SYSTEM INFORMATION"

hostname
uname -r
uptime

echo
echo "[2] CPU INFORMATION"

nproc

echo
echo "[3] MEMORY INFORMATION"

free -h

echo
echo "[4] DISK INFORMATION"

df -h

echo
echo "[5] TOP CPU PROCESSES"

ps aux --sort=-%cpu | head -n 6

echo
echo "[6] TOP MEMORY PROCESSES"

ps aux --sort=-%mem | head -n 6

echo
echo "[7] APPLICATION SERVICE"

systemctl is-active day7-app || true

echo
echo "[8] APPLICATION PORT"

ss -ltn | grep ':8081' || true

echo
echo "[9] APPLICATION HEALTH"

if curl -fsS http://127.0.0.1:8081; then
    echo
    echo "Application is healthy"
else
    echo "Application health check FAILED"
fi

echo
echo "================================="
echo "        CHECK COMPLETED"
echo "================================="

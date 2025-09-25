#!/bin/bash
set -euo pipefail

# Generate random root password at runtime
ROOT_PASS=$(openssl rand -base64 12)
echo "root:$ROOT_PASS" | chpasswd
echo "You made it to root!" > /root/root.txt
echo "Flag: $ROOT_PASS" >> /root/root.txt
chmod 600 /root/root.txt
echo "[INFO] Root password saved in /root/root.txt"

# Start cron
service cron start

# Keep container running
tail -F /var/log/server.log


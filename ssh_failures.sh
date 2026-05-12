#!/usr/bin/env bash

LOG_FILE="/var/log/auth.log"

if [ ! -f "LOG_FILE" ]; then
   echo "Log file $LOG_FILE not found. Try /var/log/secure on some distros."
   exit 1
fi

echo "=== Failed SSH logins (last 200 lines) ==="
sudo tail -n 200 "$LOG_FILE" | grep -i "failed password" | awk '{print $1, $2, $3,
 $9, $11}' | sort | uniq -c | sort -nr
else
   echo "[auth.log not found - falling back to journalctl]"
   sudo journalctl -u ssh -n 200 | grep -i "failed" | awk '{print $1, $2, $3, $4, $9,
$11}' | sort | uniq -c | sort -nr
fi

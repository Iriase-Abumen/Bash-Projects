#!/usr/bin/env

SERVICES=("ssh" "docker" "cron")

echo "===== SYSTEM HEALTH CHECK ====="

for SERVICE in "${SERVICES[@]}"
do

    if systemctl is-active --quiet "$SERVICE"; then

        echo "$SERVICE: RUNNING"

    else

        echo "$SERVICE: NOT RUNNING"

    fi

done

echo "================================"

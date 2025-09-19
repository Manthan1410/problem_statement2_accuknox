#!/bin/bash

APP_URL="https://www.google.com"

LOG_FILE="/var/log/app_health.log"

HTTP_STATUS=$(curl -s -o /dev/null -w "%{http_code}" $APP_URL)

if [ "$HTTP_STATUS" -eq 200 ]; then
    echo "$(date): Application is UP (Status: $HTTP_STATUS)" | tee -a $LOG_FILE
else
    echo "$(date): Application is DOWN (Status: $HTTP_STATUS)" | tee -a $LOG_FILE
fi


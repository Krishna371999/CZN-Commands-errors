#!/bin/bash

THRESHOLD=80
EMAIL="vamsi.krishna@cognitivzen.com"

# Get disk usage percentage (only number)
USAGE=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')

if [ "$USAGE" -ge "$THRESHOLD" ]; then
    echo "Disk usage is ${USAGE}% on $(hostname). Services may be impacted." \
    | mail -s "Disk Alert 🚨" $EMAIL
fi      
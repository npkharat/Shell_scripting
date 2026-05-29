#!/bin/bash

THRESHOLD=80
LOG_FILE="/home/logs/all.log"

usage=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')
timestamp=$(date)

if [ "$usage" -gt "$THRESHOLD" ]; then
	status="Warning"
else
	status="Normal"
fi

cat <<EOF >>/home/logs/all.log
{"timestamp": $timestamp,"metric": "disk_usage","threshold": $THRESHOLD,"usage": $usage,"status": $status}
EOF

tail -n 10 "$LOG_FILE" >	"$LOG_FILE.tmp" && mv "$LOG_FILE.tmp" "$LOG_FILE"

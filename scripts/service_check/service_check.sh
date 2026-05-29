#!/bin/bash

FILE="services.txt"
OUTPUT="service_report.csv"

# Create CSV header
echo "SERVICE,STATUS" > "$OUTPUT"

# Temp file for sorting
TMP="temp_services.txt"
> "$TMP"

while read -r service
do
    if systemctl is-active --quiet "$service"
    then
        status="RUNNING"
    else
        status="NOT RUNNING"
    fi

    echo "$service,$status" >> "$TMP"
done < "$FILE"

# Sort: RUNNING first, then NOT RUNNING
sort -t',' -k2,2r "$TMP" >> "$OUTPUT"

# Remove temp file
rm -f "$TMP"

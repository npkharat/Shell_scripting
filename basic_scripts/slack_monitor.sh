#!/bin/bash

source /etc/monitor.env
THRESHOLD=80	

# ---------------------------
# CPU USAGE
# ---------------------------

CPU_IDLE=$(top -bn1 | grep "Cpu(s)" | awk -F',' '{print $4}' | awk '{print $1}')
CPU_USAGE=$(echo "100 - $CPU_IDLE" | bc | cut -d. -f1)

# ---------------------------
# MEMORY USAGE
# ---------------------------
MEM_TOTAL=$(free -m | awk '/Mem:/ {print $2}')
MEM_AVAILABLE=$(free -m | awk '/Mem:/ {print $7}')
MEM_USAGE=$(( (MEM_TOTAL - MEM_AVAILABLE) * 100 / MEM_TOTAL ))
# ---------------------------
# DISK USAGE
# ---------------------------
DISK_ALERT=""

while read -r usage partition
do
    usage=${usage%\%}

    if [ "$usage" -ge "$THRESHOLD" ]; then
        DISK_ALERT+="🚨 $partition at ${usage}%\n"
    fi
done < <(df -hP | awk 'NR>1 {print $5, $6}')

# ---------------------------
# BUILD SLACK MESSAGE
# ---------------------------
MESSAGE="📊 *SYSTEM HEALTH REPORT*

━━━━━━━━━━━━━━━━━━━━━━
🖥 *CPU USAGE*        : ${CPU_USAGE}%
🧠 *MEMORY USAGE*     : ${MEM_USAGE}%
💽 *DISK STATUS*
${DISK_ALERT:-✅ All disks healthy (below 80%)}
━━━━━━━━━━━━━━━━━━━━━━
🟢 Status: ACTIVE MONITORING
⏱ Timestamp: $(date '+%Y-%m-%d %H:%M:%S')
"

if [ -n "$DISK_ALERT" ]; then
    MESSAGE+="$DISK_ALERT"
else
    MESSAGE+="✅ All disks healthy (below ${THRESHOLD}%)"
fi

# ---------------------------
# SEND TO SLACK
# ---------------------------
curl -s -X POST -H "Content-type: application/json" \
--data "{\"text\":\"$MESSAGE\"}" \
"$SLACK_WEBHOOK_URL"

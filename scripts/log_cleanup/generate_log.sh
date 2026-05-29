#!/bin/bash

#Time of generating log
TIME_Gen=$(date)
#Snapshot of top
TOP="top_output.txt"
FILENAME_DATE=$(date | awk '{print $4}' | sed 's/:/_/g')
> "$TOP"

top -b -n 1 >> "$TOP"

DISK=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')

CPU=$(grep "%Cpu(s):" "$TOP" | awk '{print (100-$8)}')

MEMORY=$(grep "Mem" "$TOP" | awk 'NR==1 {print ($8/$4)*100}')


cat <<EOF >>/home/logs/"$FILENAME_DATE.log"
{	
	TIME: $TIME_Gen,
	DISK_USED:$DISK,
	CPU_USED:$CPU,
	MEMORY_USED:$MEMORY
}
EOF

rm -rf "$TOP"

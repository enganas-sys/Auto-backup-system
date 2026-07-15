#!/bin/bash

LOG_FILE="backup.log"
DATE=$(date "+%Y-%m-%d %H:%M:%S")

#calculating disk usa percentage.

SPACE_USED=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')

if [ "$SPACE_USED" -lt 90 ]; then
    echo "[$DATE] Disk space is good ($SPACE_USED% used). Starting backup..." >> $LOG_FILE
    #Run Python and point the output (success or failure) to a log file.
    python3 backup.py >> $LOG_FILE 2>&1
else
    echo "[$DATE] ERROR: Not enough disk space ($SPACE_USED% used). Backup aborted." >> $LOG_FILE
fi

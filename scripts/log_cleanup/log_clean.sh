#!/bin/bash

LOG_DIR="/home/logs"

find $LOG_DIR -type f -name "*.log" -mmin +5 -exec rm -f {} \;




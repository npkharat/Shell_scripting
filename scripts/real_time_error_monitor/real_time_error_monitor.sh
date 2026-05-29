#!/bin/bash
tail -f /var/log/syslog | grep --line-buffered -E "error|fail|critical"

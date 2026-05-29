#!/bin/bash

process="ssh"

if pgrep $process > /dev/null
then
	echo "$process is running"
else
	echo "$process no running"
fi

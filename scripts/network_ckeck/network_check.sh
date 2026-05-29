#!/bin/bash 


servers=("google.com" "git.com" "youtube.com" "8.8.8.8" "amazon.com" "127.0.0.1");

for server in "${servers[@]}"
do 
	if ping -c 2 $server > /dev/null
	then
		echo "$server reachable"
	else
		echo "$server unreachable"
	fi
done;



#!/bin/bash

exec >> remote-health.log 2>&1
echo "=========="
echo "Check started: $(date '+%Y-%m-%d %H:%M:%S')"

while IFS= read -r SERVER; do

	if [ -z "$SERVER" ]; then
		continue
	fi

	echo "Checking server: $SERVER"

	if ssh -n -o BatchMode=yes -o ConnectTimeout=5 "$SERVER" hostname; then
		echo "[OK] $SERVER"
	else
		echo "[ERROR] Cannot connect to $SERVER"
	fi

done < servers.txt

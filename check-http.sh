#!/bin/bash

URL="$1"

if [ -z "$URL" ]; then
	echo -e "[ERROR] Не указан адрес сайта.\nИспользование: bash check-http.sh <URL>"
	exit 1
fi

HTTP_CODE=$(curl -s -o /dev/null -w "%{http_code}" "$URL")
CURL_EXIT=$?

if [ "$CURL_EXIT" -ne 0 ]; then
	echo "[ERROR] Ошибка curl. Код: $CURL_EXIT"
	exit 4
fi 

if [ "$HTTP_CODE" -eq 200 ]; then 
	echo "[OK] $URL - HTTP $HTTP_CODE"
	exit 0
elif [ "$HTTP_CODE" -eq 404 ]; then 
	echo "[ERROR] Ошибка проверки сайта $URL. HTTP-код: $HTTP_CODE"
	exit 2
else
	echo "[ERROR] Ошибка проверки сайта $URL - $HTTP_CODE"
	exit 3
fi

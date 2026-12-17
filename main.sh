#!/bin/bash

cd "$(dirname "$0")" || exit 1
source ./lib.sh

check_args "$@"
check_param "$1"

if ls nginx_*.log >/dev/null 2>&1; then
    LOGS="nginx_*.log"
elif ls ../04/nginx_*.log >/dev/null 2>&1; then
    LOGS="../04/nginx_*.log"
else
    echo "Ошибка: логи nginx не найдены "
    exit 1
fi

run_awk "$1" "$LOGS"

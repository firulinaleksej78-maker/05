#!/bin/bash

check_args() {
    if [ "$#" -ne 1 ]; then
        echo "Ошибка: нужен 1 параметр (1, 2, 3 или 4)"
        exit 1
    fi
}

check_param() {
    if [[ "$1" != "1" && "$1" != "2" && "$1" != "3" && "$1" != "4" ]]; then
        echo "Ошибка: параметр должен быть 1, 2, 3 или 4"
        exit 1
    fi
}

run_awk() {
    local mode="$1"
    local files="$2"

    if [ "$mode" = "1" ]; then
        awk '{print $9, $0}' $files | sort -n | cut -d' ' -f2-
    elif [ "$mode" = "2" ]; then
        awk '!a[$1]++ {print $1}' $files
    elif [ "$mode" = "3" ]; then
        awk '$9 ~ /^[45]/' $files
    elif [ "$mode" = "4" ]; then
        awk '$9 ~ /^[45]/ && !a[$1]++ {print $1}' $files
    fi
}

#!/bin/bash

target="${1}"
alive_host="test"
ports=()

if [[ ! -f "${target}" ]] || [[ ! -s "${target}" ]]; then

    echo "[-] File not found"
    exit 1

fi

ports=($(grep "Ports" "${target}" | awk -F'Ports: ' '{print $2}' | sed 's/, /\n/g' | awk -F'/' '{print $1}'))

alive_host=$(grep "Ports" "${target}" | awk '{print $2}')

echo "[${alive_host}]"
grep "Ports" "${target}" | awk -F'Ports: ' '{print $2}' | sed 's/, /\n/g' | awk -F'/' '{print $1"/"$3, $4, $5, $7}'
echo "Total open ports: ${#ports[@]}"
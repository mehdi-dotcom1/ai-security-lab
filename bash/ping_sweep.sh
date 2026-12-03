#!/bin/bash

network="${1}"
alive=()
count=0

if [[ -z "${network}" ]]; then

    echo "You didn't specified a network to check"
    exit 1

else

    echo "Scanning ${network}.0/24"

fi

for i in $(seq 1 254); do

    ping -c 1 -w 1 "${network}.${i}" &> /dev/null
    
    if [[ $? -eq 0 ]]; then

        ((count++))

        echo "${network}.${i} is Alive"
        alive+=("${network}.${i}")

    fi

done

echo "Total Alive IPs are ${count}"

printf "%s\n" "${alive[@]}" > live_hosts.txt

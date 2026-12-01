#!/bin/bash

user=$(whoami)
host=$(hostname)
today=$(date +%y-%m-%d)

echo "[*] Scan started by ${user} on ${host} at ${today}"

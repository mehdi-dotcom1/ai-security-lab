#!/bin/bash

scanner=$(whoami)
tools=(namp gobuster nikto)
last_tool="${tools[-1]}"

echo "${scanner} will use 3 tools"
echo "starting with ${tools[0]}"
echo "finishing with ${last_tool}"


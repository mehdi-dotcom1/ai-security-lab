#!/bin/bash

target=(10.10.10.1 10.10.10.2 10.10.10.3 10.10.10.4)

echo "First Target: ${target[0]}"
echo "Second Target: ${target[1]}"
echo "Third Target: ${target[2]}"
echo "Fourth Target: ${target[3]}"

echo "All targets: ${target[*]}"

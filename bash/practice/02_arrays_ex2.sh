#!/bin/bash

ports=(22 80 443)

ports[3]=8080

unset ports[1]

echo "${ports[*]}"

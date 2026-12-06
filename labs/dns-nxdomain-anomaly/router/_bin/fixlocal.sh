#!/bin/bash

password="$1"
log_file=/tmp/fixlocal.output

echo "fixlocal start $(date)" >> "$log_file"

if ! printf '%s\n' "$password" | sudo -S true 2>> "$log_file"; then
    echo "Could not authenticate sudo. Check $log_file."
    exit 1
fi

mkdir -p /home/ubuntu/logs

# rc.local turns on forwarding; record its state.
echo "ip_forward=$(cat /proc/sys/net/ipv4/ip_forward)" >> "$log_file"

echo "fixlocal done $(date)" >> "$log_file"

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

# rc.local applies the DNS policy at boot; apply again (no duplicates) and record it.
if ! sudo /usr/local/bin/fwpolicy.sh apply >> "$log_file" 2>&1; then
    echo "Could not apply the DNS policy. Check $log_file."
    exit 1
fi
sudo /usr/local/bin/fwpolicy.sh status >> "$log_file" 2>&1

echo "fixlocal done $(date)" >> "$log_file"

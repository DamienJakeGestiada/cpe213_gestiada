#!/bin/bash

N=$1
if [ -z "$N" ]; then
    echo "Usage: $0 <number_of_instances>"
    exit 1
fi

echo "Launching $N instances..."
for i in $(seq 1 "$N"); do
    incus launch images:ubuntu/24.04 "node$i"
done

echo ""
echo "NAME        IPV4"
echo "----        ----"
for i in $(seq 1 "$N"); do
    name="node$i"
    ip=""

    while [ -z "$ip" ]; do
        ip=$(incus list "$name" -c 4 --format csv | awk '{print $1}')
        if [ -z "$ip" ]; then
           sleep 1
        fi
    done
    printf "%-11s %s\n" "$name" "$ip"
done

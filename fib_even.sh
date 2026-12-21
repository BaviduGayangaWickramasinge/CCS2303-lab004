#!/bin/bash
a=0
b=1
while [ "$a" -lt 1000 ]; do
    if [ $((a % 2)) -eq 0 ]; then
        echo -n "$a "
    fi
    next=$((a + b))
    a=$b
    b=$next
done
echo

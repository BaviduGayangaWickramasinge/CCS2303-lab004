#!/bin/bash
read -p "How many terms? n: " n
if [[ ! "$n" =~ ^[0-9]+$ ]]; then
    echo "Error: Please enter a valid non-negative integer."
    exit 1
fi
a=0
b=1
echo "Fibonacci series:"
for (( i=0; i<n; i++ )); do
    echo -n "$a "
    next=$((a + b))
    a=$b
    b=$next
done
echo

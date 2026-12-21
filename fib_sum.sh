#!/bin/bash
read -p "Enter n: " n
if [[ ! "$n" =~ ^[0-9]+$ ]]; then
    echo "Error: Please enter a valid non-negative integer."
    exit 1
fi
a=0
b=1
sum=0
for (( i=0; i<n; i++ )); do
    sum=$((sum + a))
    next=$((a + b))
    a=$b
    b=$next
done
echo "Sum of first $n Fibonacci numbers = $sum"

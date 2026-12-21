#!/bin/bash
read -p "Enter a non-negative integer: " n
if [[ ! "$n" =~ ^[0-9]+$ ]]; then
    echo "Error: Please enter a valid non-negative integer."
    exit 1
fi
fact=1
for (( i=2; i<=n; i++ )); do
    fact=$((fact * i))
done
echo "$n! = $fact"

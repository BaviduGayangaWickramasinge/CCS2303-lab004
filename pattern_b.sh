#!/bin/bash
read -p "Enter height n: " n
if [[ ! "$n" =~ ^[0-9]+$ ]] || [ "$n" -le 0 ]; then
    echo "Error: Enter a positive integer."
    exit 1
fi
for (( row=1; row<=n; row++ )); do
    for (( col=1; col<=row; col++ )); do
        echo -n "$col "
    done
    echo
done

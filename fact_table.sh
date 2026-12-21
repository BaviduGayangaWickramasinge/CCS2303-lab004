#!/bin/bash
for (( n=1; n<=10; n++ )); do
    fact=1
    for (( i=2; i<=n; i++ )); do
        fact=$((fact * i))
    done
    printf "%2d! = %d\n" "$n" "$fact"
done

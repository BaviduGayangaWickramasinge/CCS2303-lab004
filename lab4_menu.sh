#!/bin/bash
factorial() {
    local num=$1
    local fact=1
    for (( i=2; i<=num; i++ )); do
        fact=$((fact * i))
    done
    echo "$num! = $fact"
}
fibonacci() {
    local terms=$1
    local a=0 b=1 next
    for (( i=0; i<terms; i++ )); do
        echo -n "$a "
        next=$((a + b))
        a=$b
        b=$next
    done
    echo
}
choice=0
while [ "$choice" -ne 4 ]; do
    echo "1. Factorial of a number"
    echo "2. Fibonacci series"
    echo "3. Multiplication table of a number"
    echo "4. Exit"
    read -p "Enter your choice (1-4): " choice
    case "$choice" in
        1)
            read -p "Enter a non-negative integer: " n
            if [[ "$n" =~ ^[0-9]+$ ]]; then
                factorial "$n"
            else
                echo "Invalid input."
            fi
            ;;
        2)
            read -p "How many terms? " n
            if [[ "$n" =~ ^[0-9]+$ ]]; then
                fibonacci "$n"
            else
                echo "Invalid input."
            fi
            ;;
        3)
            read -p "Enter a number: " n
            if [[ "$n" =~ ^-?[0-9]+$ ]]; then
                for (( i=1; i<=10; i++ )); do
                    printf "%d x %2d = %d\n" "$n" "$i" "$((n * i))"
                done
            else
                echo "Invalid input."
            fi
            ;;
        4)
            echo "Exiting..."
            ;;
        *)
            echo "Invalid choice"
            ;;
    esac
done

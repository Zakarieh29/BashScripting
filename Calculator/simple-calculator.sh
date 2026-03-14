#!/bin/bash

set -euo pipefail

# Ask for the first number
read -p "Enter the first number: " first

# Ask for the second number
read -p "Enter the second number: " second

# Check if input is empty
if [ -z "$first" ] || [ -z "$second" ]; then
   echo "Invalid input"
   exit 1
fi

# Check if input is whole numbers only
if ! [[ "$first" =~ ^[0-9]+$ ]] || ! [[ "$second" =~ ^[0-9]+$ ]]; then
    echo "Invalid input"
    exit 1
fi

# Arithmetic Expressions
add=$((first + second))
sub=$((first - second))
mult=$((first * second))

if [[ $second -eq 0 ]]; then
   div="Division by zero not allowed"
else
  div=$((first / second))
fi

echo "$first + $second = $add"
echo "$first - $second = $sub"
echo "$first * $second = $mult"
echo "$first / $second = $div"

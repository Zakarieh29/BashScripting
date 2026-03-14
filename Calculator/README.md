# Bash Calculator Script

## Overview
This Bash script is a simple command-line calculator that asks the user to enter two whole numbers and then performs basic arithmetic operations on them. The script validates the input to ensure that only non-empty whole numbers are accepted and prevents division by zero.

The calculator performs the following operations:

- Addition
- Subtraction
- Multiplication
- Division

---

## How the Script Works

### 1. Script Setup

```bash
#!/bin/bash
set -euo pipefail
```

- `#!/bin/bash` tells the system to run the script using the Bash shell.
- `set -euo pipefail` improves script safety:
  - `-e` stops the script if a command fails.
  - `-u` treats unset variables as errors.
  - `-o pipefail` ensures pipeline errors are detected.

---

### 2. User Input

The script asks the user to enter two numbers:

```bash
read -p "Enter the first number: " first
read -p "Enter the second number: " second
```

- `read` collects user input.
- `-p` allows a prompt message to be displayed.
- The first value is stored in the variable `first`.
- The second value is stored in the variable `second`.

---

### 3. Input Validation (Empty Check)

```bash
if [ -z "$first" ] || [ -z "$second" ]; then
   echo "Invalid input"
   exit 1
fi
```

This ensures that the user does not leave either input blank.

- `-z` checks if a variable is empty.
- If either value is empty, the script prints an error message and exits.

---

### 4. Input Validation (Whole Numbers Only)

```bash
if ! [[ "$first" =~ ^[0-9]+$ ]] || ! [[ "$second" =~ ^[0-9]+$ ]]; then
    echo "Invalid input"
    exit 1
fi
```

This section checks that both inputs are whole numbers.

- The script uses a **regular expression** (`^[0-9]+$`) to ensure the input contains only digits.
- If either input contains letters, symbols, or decimals, the script stops.

---

### 5. Arithmetic Operations

The script performs four arithmetic calculations:

```bash
add=$((first + second))
sub=$((first - second))
mult=$((first * second))
```

These variables store the results of:

- Addition
- Subtraction
- Multiplication

Bash arithmetic expansion `$(( ))` is used to perform the calculations.

---

### 6. Division With Zero Protection

```bash
if [[ $second -eq 0 ]]; then
   div="Division by zero not allowed"
else
  div=$((first / second))
fi
```

Division by zero would cause an error, so the script checks:

- If the second number is `0`
- If it is, the script prints a warning instead of attempting the calculation.

---

### 7. Displaying Results

Finally, the script prints all results:

```bash
echo "$first + $second = $add"
echo "$first - $second = $sub"
echo "$first * $second = $mult"
echo "$first / $second = $div"
```

Example output:

```
Enter the first number: 10
Enter the second number: 5

10 + 5 = 15
10 - 5 = 5
10 * 5 = 50
10 / 5 = 2
```

---

## How to Run the Script

1. Save the script to a file (for example `calculator.sh`)

2. Make the script executable:

```bash
chmod +x calculator.sh
```

3. Run the script:

```bash
./calculator.sh
```

---

## Features

- User-friendly prompts
- Input validation
- Prevents empty input
- Accepts only whole numbers
- Protects against division by zero
- Performs four basic arithmetic operations

---

## Try this out!
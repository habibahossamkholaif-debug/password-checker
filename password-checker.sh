
#!/bin/bash

echo "=============================="
echo "   PASSWORD STRENGTH CHECKER  "
echo "=============================="

read -p "Enter your password: " password

echo "Password received successfully"

# Calculate password length
length=${#password}

# Check password length
if [ "$length" -lt 8 ]
then
    echo "Length status: Too short"
else
    echo "Length status: Acceptable"
fi

# Check for uppercase
if [[ "$password" =~ [A-Z] ]]
then
    echo "Uppercase: Found"
else
    echo "Uppercase: Missing"
fi

# Check for lowercase letters
if [[ "$password" =~ [a-z] ]]
then
    echo "Lowercase: Found"
else
    echo "Lowercase: Missing"
fi

# Check for numbers
if [[ "$password" =~ [0-9] ]]
then
    echo "Numbers: Found"
else
    echo "Numbers: Missing"
fi

# Check for special characters
if [[ "$password" =~ [^a-zA-Z0-9] ]]
then
    echo "Special characters: Found"
else
    echo "Special characters: Missing"
fi

# Calculate password score
score=0

if [ "$length" -ge 8 ]
then
    score=$((score + 1))
fi

if [[ "$password" =~ [A-Z] ]]
then
    score=$((score + 1))
fi

if [[ "$password" =~ [a-z] ]]
then
    score=$((score + 1))
fi

if [[ "$password" =~ [0-9] ]]
then
    score=$((score + 1))
fi

if [[ "$password" =~ [^a-zA-Z0-9] ]]
then
    score=$((score + 1))
fi

echo "=============================="
echo "Password Score: $score / 5"

# Determine final password strength based on score
if (( score <= 2 ))
then
    echo "Password Strength: Weak"
elif (( score <= 4 ))
then
    echo "Password Strength: Medium"
else
    echo "Password Strength: Strong"
fi

#!/bin/sh

# Baley Eccles - 652137
# Script that allows users to access and modify peopeles phone numbers based on their name and number. 

FILE="./teledir.txt"

# Validate the existence of the directory file.
if [ ! -f "$FILE" ]; then
    echo "Directory file does not exist."
    exit 1
fi

# Function to validate name
valid_name() {
    echo "$1" | grep -qE '^[a-zA-Z ]+$'
}

# Function to validate phone number
valid_phone() {
    echo "$1" | grep -qE '^[1-9][0-9]{7}$'
}

# Check arguments
if [ $# -eq 0 ]; then
    echo "No arguments provided."
    exit 1
fi

INPUT_1=$(echo "$1" | awk '{print tolower($0)}')
INPUT_2=$(echo "$2" | awk '{print tolower($0)}')

if [ -z "$2" ]; then
    # Searching for name or phone number
    while IFS= read -r LINE; do
        FIRST_NAME=$(echo "$LINE" | awk '{print tolower($1)}')
        LAST_NAME=$(echo "$LINE" | awk '{print tolower($2)}' | awk -F: '{print tolower($1)}')
        PHONE=$(echo "$LINE" | awk '{print tolower($2)}' | awk -F: '{print tolower($2)}')

        if [ "$FIRST_NAME" = "$INPUT_1" ] || [ "$LAST_NAME" = "$INPUT_1" ] || \
           [ "$FIRST_NAME $LAST_NAME" = "$INPUT_1" ] || [ "$PHONE" = "$INPUT_1" ]; then
            echo "$LINE"
            exit 0
        fi
    done < "$FILE"

    # Ensure proper validation for name and number
    if [[ $1 =~ ^[0-9]+ && $1 =~ ^0 ]]; then
        echo "Invalid phone number"
    elif [[ $1 =~ ^[0-9]+$ ]]; then
        echo "Number does not exist"
    elif [[ $1 =~ [0-9] ]]; then
         echo "Invalid name"
    else
        echo "Name does not exist"
    fi
    
    
else
    # Ensure proper validation for name and number
    if ! valid_name "$1"; then
        echo "Invalid name"
        exit 1
    fi

    if ! valid_phone "$2"; then
        echo "Invalid phone number"
        exit 1
    fi

    # Check for existing entry
    while IFS= read -r LINE; do
        FIRST_NAME=$(echo "$LINE" | awk '{print tolower($1)}')
        LAST_NAME=$(echo "$LINE" | awk '{print tolower($2)}' | awk -F: '{print tolower($1)}')
        FULL_NAME=$(echo "$FIRST_NAME $LAST_NAME")
        PHONE=$(echo "$LINE" | awk -F: '{print tolower($2)}')

        if [ "$FULL_NAME" = "$INPUT_1" ] && [ "$PHONE" = "$INPUT_2" ]; then
            echo "$LINE"
            exit 0
        fi
    done < "$FILE"

    # If entry does not exist, add new
    echo "$1:$2" >> "$FILE"
    echo "New entry $1:$2 added"
fi

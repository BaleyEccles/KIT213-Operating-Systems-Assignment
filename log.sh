#!/bin/sh

# Baley Eccles - 652137
# This script monitors the users on the unix system. Every three seconds it check is a user has logged in or out and then print them if so.

# Location of the tmp files
PREV_USERS="./prev_users.txt"
CURRENT_USERS="./current_users.txt"

# Get the current users
who | cut -d ' ' -f 1 | sort -u > "$CURRENT_USERS"
cat "$CURRENT_USERS" > "$PREV_USERS"

# Print the time
echo "The current time is:"
date

# Print current users
echo -e "\nThe current users are:"
cat "$CURRENT_USERS"
echo -e ""

while true; do
    # Get the current users
    who | cut -d ' ' -f 1 | sort -u > "$CURRENT_USERS"

    sort "$CURRENT_USERS" > tmp.txt
    cat tmp.txt > "$CURRENT_USERS"
    
    sort "$PREV_USERS" > tmp.txt
    cat tmp.txt > "$PREV_USERS"

    # Print users that have logged in in the past three seconds
    NEW_USERS=$(comm -13 "$PREV_USERS" "$CURRENT_USERS")
    if [ -n "$NEW_USERS" ]; then
        echo "$NEW_USERS" | awk '{print "User " $0 " has logged in."}'
    fi

    # Print users that have logged out in the past three seconds
    OLD_USERS=$(comm -23 "$PREV_USERS" "$CURRENT_USERS")
    if [ -n "$OLD_USERS" ]; then
        echo "$OLD_USERS" | awk '{print "User " $0 " has logged out."}'
    fi
    
    # Print if no users have logged in or out
    if [ -z "$OLD_USERS" ] && [ -z "$NEW_USERS" ]; then
        echo "No user has logged in/out in the last 3 seconds."
    fi
    
    echo -e ""

    # Wait three seconds
    sleep 3
    cat "$CURRENT_USERS" > "$PREV_USERS"
done

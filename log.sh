#!/bin/sh

PREV_USERS="./prev_users.txt"
CURRENT_USERS="./current_users.txt"

who | cut -d ' ' -f 1 | sort -u > "$CURRENT_USERS"
cat "$CURRENT_USERS" > "$PREV_USERS"

echo "The current time is:"
date

echo -e "\nThe current users are:"
cat "$CURRENT_USERS"
echo -e ""

while true; do
    who | cut -d ' ' -f 1 | sort -u > "$CURRENT_USERS"
    
    sort "$CURRENT_USERS" > tmp.txt
    cat tmp.txt > "$CURRENT_USERS"
    
    sort "$PREV_USERS" > tmp.txt
    cat tmp.txt > "$PREV_USERS"

    
    NEW_USERS=$(comm -13 "$PREV_USERS" "$CURRENT_USERS")
    if [ -n "$NEW_USERS" ]; then
        echo "$NEW_USERS" | awk '{print "User " $0 " has logged in."}'
    fi

    OLD_USERS=$(comm -23 "$PREV_USERS" "$CURRENT_USERS")
    if [ -n "$OLD_USERS" ]; then
        echo "$OLD_USERS" | awk '{print "User " $0 " has logged out."}'
    fi
    

    if [ -z "$OLD_USERS" ] && [ -z "$NEW_USERS" ]; then
        echo "No user has logged in/out in the last 3 seconds."
    fi
        
    echo -e ""
    
    sleep 3
    cat "$CURRENT_USERS" > "$PREV_USERS"
done

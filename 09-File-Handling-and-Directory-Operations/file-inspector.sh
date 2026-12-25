#!/bin/bash

FILE="application.log"

echo "Checking file: $FILE"
echo "-------------------------"

if [ -e "$FILE" ]; then

    echo "File exists"

    if [ -f "$FILE" ]; then
        echo "Type: Regular File"
    fi

    if [ -r "$FILE" ]; then
        echo "Permission: Readable"
    fi

    if [ -w "$FILE" ]; then
        echo "Permission: Writable"
    fi

    if [ -s "$FILE" ]; then
        echo "Content: File is not empty"
    else
        echo "Content: File is empty"
    fi

else
    echo "File does not exist"
fi

#!/bin/bash

message="Welcome to Bash Scripting"

if [[ "$message" == *"Bash"* ]]; then
    echo "Bash found!"
else
    echo "Bash not found!"
fi

#!/bin/bash

filename="report.sh"

case "$filename" in
    *.txt)
        echo "Text file detected"
        ;;
    *.sh)
        echo "Bash script detected"
        ;;
    *)
        echo "Unknown file type"
        ;;
esac

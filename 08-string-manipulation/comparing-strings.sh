#Operator	Meaning
#==	Strings are equal
#!=	Strings are different
#-z	String is empty
#-n	String is not empty
#
#!/bin/bash

username=""

if [[ -z "$username" ]]; then
    echo "Username cannot be empty"
fi

#!/bin/bash

password="admin123"

if [[ "$password" == "admin123" ]]; then
    echo "Correct password"
else
    echo "Incorrect password"
fi

name="taha shafiq"
#remove characters from start of the string to that first character
echo "${name#*a}"
#remove characters from start of the string to that last occurence of that character
echo "${name##*a}"
#remove characters from end of the string to that first occurence of that character
echo "${name%a*}"
#remove characters from end of the string to that last occurence of that character
echo "${name%%a*}"

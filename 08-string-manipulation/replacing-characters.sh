string="I love go and I currently doing go"
#replacing the only first occurence for maching word

firstchange="${string/go/java}"
#replacing all the occurence for maching word

allchange="${string//go/java}"
echo "${firstchange}"

echo "${allchange}"

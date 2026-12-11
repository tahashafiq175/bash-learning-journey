fruits=("Apple" "Banana")
#adding to the array
fruits+=("Mango")
fruits+=("PineApple")

echo "${fruits[@]}"
#deleting an element from the array
unset 'fruits[3]'

echo "${fruits[@]}"
#finding the length of the array
echo "${#fruits[@]}"

#deleting an entire array
unset 'fruits'

echo "${fruits[@]}"

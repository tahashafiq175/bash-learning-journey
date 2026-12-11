languages=("Java" "Golang" "Bash" "Python")
#accessing the elements of array one by one
for language in "${languages[@]}"
do
  echo "language is " "$language"
done
#accessing the index of array one by one and then printing the array elements through the index
for i in "${!languages[@]}"
do
   echo "$i is the index of language ${languages[i]}"
done

#reading the array by the user

echo "Enter your favorite programming languages:"

read -a languages

for language in "${languages[@]}"
do
  echo "language is " "$language"
done

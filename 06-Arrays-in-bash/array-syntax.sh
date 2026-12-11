fruits=("Apple" "Banana" "Orange")

echo "${fruits[0]}"

#accessing or printing all elements of an array

echo "${fruits[*]}"


# B.                      Associative arrays
#  Associative arrays use named keys instead of numerical indexes.
declare -A student

student[name]="Ali"
student[age]=22
student[department]="Computer Science"

echo "${student[name]}"
echo "${student[age]}"
echo "${student[department]}"


return_one(){
  echo $(("$1" + "$2"))
}

result=$(return_one 10 29)

echo $result


return_two(){
 if [ "$1" -lt 10 ]
  then
      return 10
 else
      return 0
 fi
}

return_two 2
echo $?

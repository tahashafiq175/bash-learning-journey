for number in {1..10}
do
  if [ "$number" -eq 6 ]
  then
      break
  fi
echo "number : $number"
done

for number in {1..5}
do
  if [ "$number" -eq 3 ]
  then
      continue
  fi
echo "Number : $number"
done

counter=1
while [ "$counter" -le 5 ]
do 
  echo "iteration: $counter"
  counter=$(("$counter + 1"))
done

numbers=40
if [ "$numbers" -gt 90 ]
then 
    echo "You have Secured A+ Grade"
elif [ "$numbers" -gt 80 ]
then
    echo "You have Secured A Grade"
elif [ "$numbers" -gt 70 ]
then
    echo "You have Secured B Grade"
elif [ "$numbers" -gt 60 ]
then
    echo "You have Secured C Grade"
else
    echo "You have Secured F Grade"
fi

username=""
if [ -z "$username" ]
then
    echo "Error: UserName Cannot Be Empty"
elif [ "$username" = "admin" ]
then
    echo "Welcome to you sir"
else
    echo "You are just Oridnary Guy"
fi


if [ -x "application.config" ]
then
    echo "this file has execute access"
elif [ -w "application.config" ]
then
    echo "this file has the write access"
elif [ -r "application.config" ]
then
    echo "this file has the read access"
fi


#check whether the file exists inside the folder
if [ -f "demo.txt" ]
then
    echo "File exists"
else
    echo "File does not exists"
fi
#echeck whether the folder or path exists inside the folder or same folder as script is writing
if [ -e "demo.txt" ]
then
    echo "Path exists"
else
    echo "Path does not exists"
fi
#check whether the directory exists inside the folder
if [ -d "tmp" ]
then
    echo "directory exists"
else
    echo "Directory does not exists"
fi

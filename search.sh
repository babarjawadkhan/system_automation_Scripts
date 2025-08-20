#!/bin/bash 

if test "$1" = ""
      then 
            echo "please supply user name for search"
            exit
fi

if test "$2" = ""
    then 
        echo "please supply file system search starting point :"
        exit
fi
echo 
echo "please wait, seeking files owned by "$1

find $2 -user $1

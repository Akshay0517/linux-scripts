#!/bin/bash

echo "Enter file name:"
read FILE

if [ -f "$FILE" ]
then
    echo "File exists"
else
    echo "File does not exist"
fi

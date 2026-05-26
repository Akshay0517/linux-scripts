#!/bin/bash

echo "Enter package name:"
read package

rpm -q $package

if [ $? -eq 0 ]
then
    echo "$package is installed"
else
    echo "$package is not installed"
fi

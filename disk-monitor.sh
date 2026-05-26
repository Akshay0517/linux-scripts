#!/bin/bash

echo "Enter disk usage limit percentage:"
read THRESHOLD

echo "Checking Disk Usage..."

df -h | tail -n +2 | while read line
do
    usage=$(echo $line | awk '{print $5}' | cut -d'%' -f1)

    partition=$(echo $line | awk '{print $1}')

    if [ $usage -ge $THRESHOLD ]
    then
        echo "WARNING: Disk usage on $partition is ${usage}%"
    else
        echo "Disk usage on $partition is normal"
    fi
done

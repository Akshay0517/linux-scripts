#!/bin/bash

echo "Enter file/folder path to backup:"
read SOURCE

echo "Enter destination path:"
read DEST

DATE=$(date +%Y-%m-%d)

mkdir -p $DEST

tar -czf $DEST/backup-$DATE.tar.gz $SOURCE

echo "Backup Completed Successfully"

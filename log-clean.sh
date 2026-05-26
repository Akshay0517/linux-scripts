#!/bin/bash

echo "Enter log folder path:"
read LOG_DIR

echo "Deleting logs older than 7 days..."

find $LOG_DIR -name "*.log" -mtime +7 -delete

echo "Old logs deleted successfully"

#!/bin/bash

SERVICE="sshd"

systemctl is-active --quiet $SERVICE

if [ $? -eq 0 ]
then
  echo "$SERVICE service is running"
else
  echo "$SERVICE service is stopped"
  echo "Starting service..."
  sudo systemctl start $SERVICE
fi

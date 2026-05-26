#!/bin/bash

echo "Enter Username:"
read username

sudo useradd $username

echo "Set Password for $username"
sudo passwd $username

echo "User Created Successfully"

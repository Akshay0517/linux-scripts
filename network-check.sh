#!/bin/bash

echo "===== NETWORK INFORMATION ====="

echo ""
echo "1. Hostname:"
hostname

echo ""
echo "2. IP Address:"
hostname -I

echo ""
echo "3. DNS Server:"
cat /etc/resolv.conf | grep nameserver

echo ""
echo "4. Default Gateway:"
ip route | grep default

echo ""
echo "5. Network Interfaces:"
ip a

echo ""
echo "6. Internet Connectivity Check:"
ping -c 4 google.com

echo ""
echo "7. Open Ports:"
ss -tuln

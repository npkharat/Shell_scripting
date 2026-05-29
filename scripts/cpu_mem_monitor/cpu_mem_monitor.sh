#!/bin/bash

echo "Memory"
echo ""
free -h

echo ""

echo "CPU"
echo ""
top -bn1 | grep "%Cpu(s):"

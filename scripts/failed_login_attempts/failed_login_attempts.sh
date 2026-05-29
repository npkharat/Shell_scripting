#!/bin/bash

grep -i "Failed password" /var/log/auth.log >failed_login.txt

echo "Saved failed attampts in file"

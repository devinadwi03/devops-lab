#!/bin/bash

# Mencoba EXIT STATUS

ls /devops
echo $?

if ls /etc/passwd > /dev/null 2>&1; then
    echo "File check successful."
else
    echo "File check failed."
fi

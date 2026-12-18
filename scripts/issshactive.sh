#!/bin/bash

# Cek apakah ssh aktif

if systemctl is-active --quiet ssh; then
    echo "SSH service is running."
else
    echo "SSH service is not running."
fi

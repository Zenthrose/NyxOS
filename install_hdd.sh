#!/bin/bash
# NyxOS HDD Installer

echo "Installing NyxOS to separate HDD..."

# Assume HDD is /dev/sdb (change as needed)
HDD="/dev/sdb"
ISO="nyxos.iso"

# Write ISO to HDD
dd if=$ISO of=$HDD bs=4M status=progress

echo "NyxOS installed to $HDD. Set BIOS to boot from HDD."
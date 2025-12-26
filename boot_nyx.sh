#!/bin/bash
# NyxOS Boot Script
echo "Booting NyxOS..."
# Load kernel
qemu-system-x86_64 -kernel linux/linux-6.18.2/arch/x86/boot/bzImage -append "root=/dev/sda1" -hda /dev/null
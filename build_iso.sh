#!/bin/bash
# NyxOS ISO Builder

echo "Building NyxOS ISO..."

# Assume bzImage is built
KERNEL_IMG="linux/linux-6.18.2/arch/x86/boot/bzImage"
INITRD="initramfs.img"  # Placeholder
GRUB_CFG="grub.cfg"

# Create ISO directory
mkdir -p iso/boot/grub
cp $KERNEL_IMG iso/boot/vmlinuz
cp $INITRD iso/boot/
cp $GRUB_CFG iso/boot/grub/

# Generate ISO
grub-mkrescue -o nyxos.iso iso/

echo "NyxOS ISO built: nyxos.iso"
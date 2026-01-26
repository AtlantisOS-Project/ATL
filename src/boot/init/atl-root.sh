#!/bin/sh
#/etc/initramfs-tools/scripts/init-premount/atl-root

PREREQ=""

prereqs() {
    echo "$PREREQ"
}

case "$1" in
    prereqs)
        prereqs
        exit 0
        ;;
esac

. /scripts/functions

SYSTEM_IMG=$(cat /proc/cmdline | sed -n 's/.*atlantis.system_img=\([^ ]*\).*/\1/p')

if [ -z "$SYSTEM_IMG" ]; then
    echo "No system.img specified"
    panic
fi

mkdir -p /mnt/root
mount -o ro /dev/disk/by-label/ROOT /mnt/root || panic

mkdir -p /newroot
mount -t squashfs -o ro /mnt/root$SYSTEM_IMG /newroot || panic

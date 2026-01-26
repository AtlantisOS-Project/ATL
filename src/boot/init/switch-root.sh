#!/bin/sh
#/etc/initramfs-tools/scripts/init-bottom/swicth-root.sh

mount --move /proc /newroot/proc
mount --move /sys /newroot/sys
mount --move /dev /newroot/dev

exec switch_root /newroot /sbin/init

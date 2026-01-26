#!/bin/bash
# setup-grub.sh TODO: in C
set -e

BOOT=/boot
IMG=/system.img

KERNEL=$(ls $BOOT/vmlinuz-* | sort | tail -1)
INITRD=$(ls $BOOT/initrd.img-* | sort | tail -1)

cat > /etc/grub.d/40_atlantis <<EOF
#!/bin/sh
exec tail -n +3 \$0

menuentry "AtlantisOS (system.img)" {
    insmod gzio
    insmod part_gpt
    insmod ext2

    linux $KERNEL root=/dev/ram0 ro quiet splash \
          atlantis.system_img=$IMG

    initrd $INITRD
}
EOF

chmod +x /etc/grub.d/40_atlantis
update-grub

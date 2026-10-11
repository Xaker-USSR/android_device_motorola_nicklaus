#!/system/bin/sh
echo "=== BOOTLOG START $(date) ===" > /dev/pmsg0
exec /system/bin/toybox cat /proc/kmsg > /dev/pmsg0

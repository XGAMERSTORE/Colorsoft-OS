#!/bin/sh
# Read-only hardware discovery. Run on Kindle shell.
set -eu
out="${1:-/mnt/us/colorsoft-hardware.txt}"
{
uname -m
uname -r
for p in /proc/device-tree/model /proc/device-tree/compatible; do
 if [ -r "$p" ]; then tr '\000' '\n' < "$p"; fi
done
grep -E 'MemTotal|MemAvailable' /proc/meminfo
cat /proc/filesystems
for p in /sys/class/graphics/fb*/name /sys/class/graphics/fb*/virtual_size /sys/class/graphics/fb*/bits_per_pixel /sys/class/graphics/fb*/stride /sys/class/input/event*/device/name; do
 if [ -r "$p" ]; then printf '%s: %s\n' "$p" "$(cat "$p")"; fi
done
ls -ld /dev/binder* /dev/dri /dev/fb* /dev/input 2>/dev/null || :
if [ -r /proc/config.gz ]; then zcat /proc/config.gz | grep -E '^CONFIG_(ANDROID|CGROUP|NAMESPACES|SECCOMP|DRM|FB|SELINUX|SECURITY_SELINUX)' || :; fi
} > "$out"
printf 'Report: %s\n' "$out"

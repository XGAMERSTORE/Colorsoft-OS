#!/bin/sh
set -u
uname -m
uname -r
grep -E 'MemTotal|MemAvailable' /proc/meminfo
for p in /sys/class/graphics/fb*/name /sys/class/graphics/fb*/virtual_size /sys/class/graphics/fb*/bits_per_pixel; do
 [ ! -r "$p" ] || printf '%s: %s\n' "$p" "$(cat "$p")"
done
for p in /dev/binder /dev/hwbinder /dev/vndbinder /dev/dri /dev/input; do
 [ ! -e "$p" ] || ls -ld "$p"
done
grep -E 'binder|cgroup' /proc/filesystems || :
if [ -r /proc/config.gz ]; then
 zcat /proc/config.gz | grep -E '^CONFIG_(ANDROID_BINDER|CGROUP|NAMESPACES|SECCOMP|DMABUF|DRM|FB)' || :
fi

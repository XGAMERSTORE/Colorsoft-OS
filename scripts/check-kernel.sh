#!/bin/sh
# Preliminary compatibility gate, not proof of Android compatibility.
set -eu
cfg="${1:?Provide extracted target kernel config}"
test -r "$cfg"
failed=0
for key in ANDROID_BINDER_IPC CGROUPS NAMESPACES SECCOMP SECURITY_SELINUX; do
 if grep -Eq "^CONFIG_${key}=(y|m)$" "$cfg"; then echo "FOUND $key"; else echo "MISSING $key"; failed=1; fi
done
exit "$failed"

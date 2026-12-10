#!/usr/bin/env bash
set -eo pipefail
# Generic reference only. Not a Kindle ROM.
command -v repo >/dev/null
mkdir -p "${1:-aosp16}"
cd "${1:-aosp16}"
repo init -u https://android.googlesource.com/platform/manifest -b android16-release
repo sync -c -j4
source build/envsetup.sh
lunch gsi_arm64-userdebug
m -j4 systemimage

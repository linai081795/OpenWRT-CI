#!/bin/bash
set -euo pipefail

packages=$(mktemp -d)
trap 'rm -rf "$packages"' EXIT
revision=cee5ce9f61b7b923e9240343fce557790b187ef8
git -C "$packages" init -q
git -C "$packages" fetch -q --depth=1 https://github.com/Hyy2001X/AutoBuild-Packages.git "$revision"
git -C "$packages" checkout -q --detach FETCH_HEAD
git -C "$packages" apply "$GITHUB_WORKSPACE/Scripts/AutoUpdate.patch"

mkdir -p package/owrt-autoupdate
cp -a "$packages/autoupdate" "$packages/luci-app-autoupdate" package/owrt-autoupdate/
version=${WRT_DATE//[.-]/}
cat >> package/owrt-autoupdate/autoupdate/files/etc/autoupdate/default <<EOF
Author=${GITHUB_REPOSITORY%%/*}
Github=https://github.com/${GITHUB_REPOSITORY}
TARGET_PROFILE=generic
TARGET_FLAG=owrt-x86-64-squashfs-efi
OP_VERSION=R1-20${version}
OP_AUTHOR=${WRT_SOURCE%%/*}
OP_REPO=${WRT_SOURCE#*/}
OP_BRANCH=${WRT_BRANCH}
EOF

cat >> .config <<'EOF'
CONFIG_PACKAGE_luci-app-autoupdate=y
CONFIG_PACKAGE_luci-compat=y
CONFIG_PACKAGE_curl=y
CONFIG_PACKAGE_ca-bundle=y
CONFIG_TARGET_ROOTFS_SQUASHFS=y
CONFIG_GRUB_EFI_IMAGES=y
EOF

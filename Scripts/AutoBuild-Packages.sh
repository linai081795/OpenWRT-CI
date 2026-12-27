#!/bin/bash
set -euo pipefail

packages=$(mktemp -d)
trap 'rm -rf "$packages"' EXIT
revision=cee5ce9f61b7b923e9240343fce557790b187ef8
git -C "$packages" init -q
git -C "$packages" fetch -q --depth=1 https://github.com/Hyy2001X/AutoBuild-Packages.git "$revision"
git -C "$packages" checkout -q --detach FETCH_HEAD

destination=package/autobuild-packages
mkdir -p "$destination"
for makefile in "$packages"/*/Makefile; do
    directory=${makefile%/Makefile}
    name=${directory##*/}
    case "$name" in
        autoupdate|luci-app-autoupdate) continue ;;
    esac

    existing=$(find package feeds -type f -path "*/$name/Makefile" -print -quit)
    if [[ -n "$existing" ]]; then
        echo "Keeping existing $name package: $existing"
        continue
    fi
    cp -a "$directory" "$destination/"
done

if [[ "${1:-false}" != true ]]; then
    exit 0
fi

git -C "$packages" apply "$GITHUB_WORKSPACE/Scripts/AutoUpdate.patch"

cp -a "$packages/autoupdate" "$packages/luci-app-autoupdate" "$destination/"
version=${WRT_DATE//[.-]/}
cat >> "$destination/autoupdate/files/etc/autoupdate/default" <<EOF
Author=${GITHUB_REPOSITORY%%/*}
Github=https://github.com/${GITHUB_REPOSITORY}
TARGET_PROFILE=generic
TARGET_FLAG=AutoBuild-immortalwrt-x86_64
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

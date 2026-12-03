#!/usr/bin/env bash
set -oue pipefail
sed -i 's/^PRETTY_NAME=.*/PRETTY_NAME="CN-PLAY OS"/' /usr/lib/os-release
sed -i 's/^NAME=.*/NAME="CN-PLAY OS"/' /usr/lib/os-release
chmod +x /usr/bin/cn-play-shell
mkdir -p /boot/efi
cp -av /usr/lib/efi/*/*/EFI /boot/efi/
cp -v /boot/efi/EFI/fedora/grubx64.efi /boot/efi/EFI/BOOT/fbx64.efi

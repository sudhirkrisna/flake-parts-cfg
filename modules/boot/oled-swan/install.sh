#!/bin/sh
set -e
[ "$(id -u)" -eq 0 ] || { echo "Run with: sudo sh install.sh"; exit 1; }
cd "$(dirname "$0")"
DIR=/usr/share/plymouth/themes/oled-swan
install -d "$DIR"
install -m 644 oled-swan.plymouth oled-swan.script *.png "$DIR"

if command -v plymouth-set-default-theme >/dev/null; then
    plymouth-set-default-theme -R oled-swan          # Arch, Fedora, openSUSE
elif command -v update-initramfs >/dev/null; then    # Debian, Ubuntu, Mint
    update-alternatives --install /usr/share/plymouth/themes/default.plymouth \
        default.plymouth "$DIR/oled-swan.plymouth" 200
    update-alternatives --set default.plymouth "$DIR/oled-swan.plymouth"
    update-initramfs -u
else
    echo "Files copied. Set the theme and rebuild your initramfs manually."
fi

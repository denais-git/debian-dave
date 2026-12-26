#!/bin/bash
# Script untuk merestore aplikasi dan konfigurasi debian
echo "Updating system..."
SUDO_ASKPASS="$__hermes_sudo_dir/a" sudo "${__hermes_sudo_o[@]}" apt update && SUDO_ASKPASS="$__hermes_sudo_dir/a" sudo "${__hermes_sudo_o[@]}" apt upgrade -y

echo "Restoring packages..."
SUDO_ASKPASS="$__hermes_sudo_dir/a" sudo "${__hermes_sudo_o[@]}" dpkg --set-selections < installed-packages.txt
SUDO_ASKPASS="$__hermes_sudo_dir/a" sudo "${__hermes_sudo_o[@]}" apt-get dselect-upgrade -y

echo "Restoration complete!"

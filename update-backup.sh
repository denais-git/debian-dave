#!/bin/bash
echo "Updating installed packages list..."
dpkg --get-selections > installed-packages.txt

echo "Backing up essential user configs (~/.config/ ...)"
# Kita backup file config penting (misal: dconf settings, tlp, dll, exclude cache yg besar)
rsync -a --exclude='Cache*' --exclude='Code/Cache*' --exclude='google-chrome*' --exclude='BraveSoftware*' ~/.config/ .config-backup/ 2>/dev/null

git add .
git commit -m "Auto-update package list and configs $(date)"
echo "Done! Ready to git push."

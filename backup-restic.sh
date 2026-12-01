#!/bin/sh

cat << EOF
Run as doas:
## cryptsetup open /dev/sda1 cryptciccio
## mount /dev/mapper/cryptciccio mnt
Afterwards:
## umount mnt
## cryptsetup close cryptciccio

To restore:
# restic -r ~/mnt/backup/restic-repo restore latest --target /home/XXX
To browse files:
# restic -r ~/mnt/backup/restic-repo mount /path/to/mountpoint
EOF

[ -d "${HOME}/mnt/backup/restic-repo" ] || { echo "Restic repo not found!"; exit 1; }

echo "Starting restic backup..."

restic -r "${HOME}/mnt/backup/restic-repo" backup \
  --verbose \
  --files-from "${HOME}/Segretaria/file-list-nomulti.txt"

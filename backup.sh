#!/bin/sh

cat << EOF
# mkdir mnt
Run as doas:
## cryptsetup open /dev/sda1 cryptciccio
## mount /dev/mapper/cryptciccio mnt
Afterwards:
## umount mnt
## cryptsetup close cryptciccio
# rmdir mnt
To restore:
# rsync -aAXv --delete full-home/. /home/XXX
EOF

[ -d "${HOME}/mnt/backup/full-home" ] || return 1

rsync -arEi --delete-delay --progress \
 --files-from="${HOME}/Segretaria/file-list-nomulti.txt" \
 "${HOME}" "${HOME}/mnt/backup/full-home"

# –log-file=  --dry-run

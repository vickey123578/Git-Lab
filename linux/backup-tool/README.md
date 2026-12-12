# Backup Tool


A simple Bash script that creates a compressed backup of a folder and keeeps only
the latest backups.


## Features


- Creates a timestamped .tar.gz archive
- Settings live in config/backup.conf
- Automatically deletes old backups (keeps the latest 7)
- Safe default: KEEP falls back to 7 if it is empty


## Structure


- config/backup.conf : SOURCE_DIR, BACKUP_DIR, KEEP
- scripts/backup.sh : the backup script


## Usage


Run manually:


    ./scripts/backup.sh


Run daily at 2 AM with cron (crontab -e)


    0 2 * * * /root/Git-Lab/linux/backup-tool/scripts/backup.sh >> /root/backup-cron.log 2>&1

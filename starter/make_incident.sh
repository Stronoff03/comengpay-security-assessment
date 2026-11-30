#!/usr/bin/env bash
# COMP 4441 Term Project, Part D: the "actor" runs this on the "staff" Linux VM (Debian/Ubuntu).
# It performs the incident steps and writes a timestamped answer sheet.
# All data is fictional. Run as root:  sudo bash make_incident.sh [cover.png stego.py]
# Optional: put cover.png and stego.py (from the guide) in the current folder to hide a message in a PNG.
set -u
[ "$(id -u)" -eq 0 ] || { echo "Run with sudo."; exit 1; }
ANSWER=/root/answer_sheet.txt
log() { echo "$(date '+%F %T')  $*" | tee -a "$ANSWER"; }
: > "$ANSWER"
U=analyst1

log "1. Create user $U"
id "$U" >/dev/null 2>&1 || adduser --disabled-password --gecos "" "$U"
log "1b. Log in as $U (creates an entry in the authentication log)"
su - "$U" -c 'true'

log "2. Create customers.csv with 25 fictional records in /home/$U"
runuser -u "$U" -- bash -c 'cd ~ && for i in $(seq 1 25); do echo "Customer$i,fake$i@example.test,TR000$i" >> customers.csv; done'

log "3. Copy customers.csv to /tmp/.cache_backup.csv, then delete the original"
runuser -u "$U" -- bash -c 'cp ~/customers.csv /tmp/.cache_backup.csv && rm ~/customers.csv'

log "4. Add a cron job for $U (writes a line to /tmp/beacon.log every 10 minutes)"
if command -v crontab >/dev/null; then
  runuser -u "$U" -- bash -c '(crontab -l 2>/dev/null; echo "*/10 * * * * echo beacon >> /tmp/beacon.log") | crontab -'
else
  echo "cron is not installed: run  apt install cron  and repeat step 4" | tee -a "$ANSWER"
fi

log "5. Hide a message in ~/Pictures/holiday.png"
if [ -f cover.png ] && [ -f stego.py ]; then
  mkdir -p "/home/$U/Pictures"
  python3 stego.py embed cover.png "Meet at the usual place" "/home/$U/Pictures/holiday.png" \
    && chown -R "$U:$U" "/home/$U/Pictures"
else
  echo "cover.png and stego.py not found here: hide a message manually, then note the time." | tee -a "$ANSWER"
fi

log "6. Clear the shell history of $U"
: > "/home/$U/.bash_history"; chown "$U:$U" "/home/$U/.bash_history"

log "7. Done. Shut the VM down next:  sudo shutdown now"
echo
echo "Answer sheet saved to $ANSWER. Copy it out and keep it sealed until the investigators finish."
echo "Then export the disk image from the host (see the guide) and hash it."

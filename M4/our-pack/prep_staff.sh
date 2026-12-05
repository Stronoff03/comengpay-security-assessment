#!/usr/bin/env bash
# COMP 4441 M4 - staff VM preparation (before the incident). Run with sudo.
set -euo pipefail
[ "$(id -u)" -eq 0 ] || { echo "Run with sudo."; exit 1; }
U=${SUDO_USER:-employee}
echo "[$(date -u '+%F %T') UTC] 1. SSH key for $U"
install -d -m 700 -o "$U" -g "$U" /home/$U/.ssh
grep -qF "<public key of the host, removed>" /home/$U/.ssh/authorized_keys 2>/dev/null || echo "<public key of the host, removed>" >> /home/$U/.ssh/authorized_keys
chown "$U:$U" /home/$U/.ssh/authorized_keys; chmod 600 /home/$U/.ssh/authorized_keys
echo "2. Stop automatic updates (keep the disk stable)"
systemctl disable --now unattended-upgrades apt-daily.timer apt-daily-upgrade.timer || true
echo "3. Install packages for the incident script"
APT="apt-get -y -o DPkg::Lock::Timeout=300"
$APT update -qq
DEBIAN_FRONTEND=noninteractive $APT install -qq python3-pil python3-numpy cron
systemctl enable --now cron
echo "4. Check"
timedatectl | grep -E "Time zone|synchronized"
python3 -c "import PIL, numpy; print('PIL', PIL.__version__, 'numpy', numpy.__version__)"
systemctl is-active cron
rm -f /home/$U/prep_staff.sh
echo "HAZIRLIK_TAMAM"

#!/usr/bin/env bash
# COMP 4441 - ComEngPay portal VM setup (role B, Tuna Ozsinan).
# Installs Docker from the Ubuntu archive and starts OWASP Juice Shop as the
# "ComEngPay customer portal" on port 3000. Run once on the portal VM:
#   sudo bash ~/setup_portal.sh
# Everything it prints is also saved to ~/setup_portal.log (evidence for the appendix).
set -euo pipefail
[ "$(id -u)" -eq 0 ] || { echo "Run with sudo."; exit 1; }

LOG=/home/${SUDO_USER:-tuna}/setup_portal.log
exec > >(tee -a "$LOG") 2>&1
log() { echo "[$(date -u '+%F %T') UTC] $*"; }
APT="apt-get -y -o DPkg::Lock::Timeout=300"

log "1. Installing Docker (docker.io from the Ubuntu archive)"
$APT update -qq
DEBIAN_FRONTEND=noninteractive $APT install -qq docker.io curl
systemctl enable --now docker
docker --version

log "2. Pulling OWASP Juice Shop"
docker pull bkimminich/juice-shop
docker image inspect bkimminich/juice-shop --format 'Image digest: {{index .RepoDigests 0}}'

log "3. Starting the portal as container 'comengpay' on port 3000 (restarts after reboot)"
docker rm -f comengpay >/dev/null 2>&1 || true
docker run -d --name comengpay --restart unless-stopped -p 3000:3000 bkimminich/juice-shop

log "4. Waiting for the portal to answer"
for i in $(seq 1 60); do
  curl -s -o /dev/null http://127.0.0.1:3000 && break
  sleep 2
done
curl -sI http://127.0.0.1:3000 | head -1

log "Done. From Windows open: http://192.168.229.128:3000"

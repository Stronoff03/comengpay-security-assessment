#!/usr/bin/env bash
# COMP 4441 Term Project, Part A (M1): start the ComEngPay portal and run the first scans.
# Run on YOUR OWN computer or VM only. Everything is bound to 127.0.0.1.
# Usage: bash lab_setup.sh        (needs Docker, nmap; Wireshark and ZAP are used by hand)
set -u
OUT="evidence_partA"; mkdir -p "$OUT"
log() { echo "[$(date '+%F %T')] $*" | tee -a "$OUT/steps.log"; }

command -v docker >/dev/null || { echo "Docker is not installed. Install Docker (or use WSL2 + Docker) first."; exit 1; }
command -v nmap   >/dev/null || { echo "nmap is not installed. Run: sudo apt install nmap"; exit 1; }

log "Starting the portal (OWASP Juice Shop) on 127.0.0.1:3000 only"
docker rm -f comengpay >/dev/null 2>&1
docker run -d --name comengpay -p 127.0.0.1:3000:3000 bkimminich/juice-shop >/dev/null || { echo "docker run failed"; exit 1; }

log "Waiting for the portal to answer"
for i in $(seq 1 30); do
  curl -s -o /dev/null http://127.0.0.1:3000 && break; sleep 2
done
curl -sI http://127.0.0.1:3000 | tee "$OUT/headers.txt"

log "Nmap: service and version detection on port 3000"
nmap -sV -sC -p 3000 127.0.0.1 -oN "$OUT/nmap_3000.txt"
log "Nmap: all ports on this machine"
nmap -p- 127.0.0.1 -oN "$OUT/nmap_allports.txt"

cat <<MSG

Done. Evidence is in ./$OUT  (steps.log, headers.txt, nmap_*.txt).
Next, by hand:
  1. Wireshark: capture on the loopback interface, log in to http://127.0.0.1:3000, filter: http
  2. OWASP ZAP: Automated Scan against http://127.0.0.1:3000
  3. Test the weaknesses manually and fill in the findings table.
Stop the portal when finished:  docker rm -f comengpay
MSG

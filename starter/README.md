# COMP 4441 Term Project: Starter Files

All data is fictional. Use these files only inside your own lab.

| File | Used in | What it does |
|------|---------|--------------|
| lab_setup.sh | Part A / M1 | Starts the ComEngPay portal (Juice Shop, 127.0.0.1 only) and runs the first Nmap scans |
| hp_check.c | Part C / M3 | Training "licence check" program. The writer changes the secret and compiles it; the analyst gets only the binary |
| stego.py | Part C / M3 and Part D | Hides, extracts and visualises text in the lowest bits of a PNG (`pip install pillow numpy`) |
| cover.png | Part C / M3 | A sample cover image (any lossless PNG works) |
| make_incident.sh | Part D / M4 | Run as root on the "staff" VM. Performs the incident steps and writes /root/answer_sheet.txt |
| investigate_commands.txt | Part D / M4 | Commands for checking, mounting and examining the disk image you receive |

Quick start
1. Week 10: `bash lab_setup.sh`, then test the portal with Wireshark, ZAP and by hand.
2. `gcc -O0 -o hp_check hp_check.c` (change the secret first), then analyse the binary in Ghidra.
3. `python3 stego.py embed cover.png "your message" stego.png` and try to detect it.
4. Week 11: on the staff VM run `sudo bash make_incident.sh cover.png stego.py` (put both files next to the script), shut the VM down, export the image and hash it.
5. Week 12: investigate your partner team's image with `investigate_commands.txt`.

# M4 – Our Incident Pack: Production Notes and Chain of Custody

**Prepared by:** Tuna Özsinan (B) · **Pack:** `staff.img` · **Status:** produced, waiting for hand-over

> The answer sheet and anything that reveals the incident steps or their times are **not** in this repository. They go only to the instructor.

## 1. Environment

| Item | Value |
|---|---|
| Host | Windows 10, VMware Workstation |
| Staff VM | Fresh Ubuntu Server 24.04.5 LTS, hostname `comengpay-staff`, user `employee` |
| Disk | 10 GiB, single virtual disk, no LVM, one ext4 root partition, time zone UTC |
| Network | Host-only (VMnet1) only during the incident; NAT used only for package installation before the incident, then disconnected |
| Snapshots | None (the pack disk was never snapshotted) |

## 2. How the pack was produced

1. Installed Ubuntu Server from the official ISO (checked with SHA-256 before use).
2. Prepared the VM with `prep_staff.sh`: installed `python3-pil`, `python3-numpy` and `cron`; disabled automatic updates (`unattended-upgrades`, `apt-daily` timers) so the disk would not change by itself.
3. Disconnected the NAT adapter. From then on the VM had no internet access.
4. Logged in on the VM console and ran the provided `make_incident.sh` as root (via `sudo`), together with the provided `stego.py` and `cover.png`. The three starter files were placed in RAM (`/dev/shm`) so that they are not written to the pack disk.
5. Copied `/root/answer_sheet.txt` off the VM for the instructor, then removed it from the VM with `shred -u`, so the answer sheet is not inside the image.
6. Waited at least 20 minutes so the scheduled task could run, then shut the VM down.
7. Exported the disk on the host as a raw image and calculated its SHA-256 hash.

Export command (VMware equivalent of `VBoxManage clonemedium … --format RAW`):

```
vmware-vdiskmanager -r ComEngPay-Staff.vmdk -t 2 staff.vmdk
# -t 2 writes a flat (raw) disk file staff-flat.vmdk, renamed to staff.img
```

Hash command (Git Bash on the host, same as the brief):

```
sha256sum staff.img | tee staff.img.sha256
```

## 3. Image details

| Item | Value |
|---|---|
| File | `staff.img` (raw disk, GPT, 10,737,418,240 bytes) |
| SHA-256 | `a65f5f2166914cec0af25a1445ae316b7b446b92dc8d92f858d6b75e2df84f83` |
| Hash file | [`staff.img.sha256`](staff.img.sha256) |
| Evidence | [`M4_staff_img_sha256.png`](M4_staff_img_sha256.png) |

The investigating team should check the hash before and after their work:

```
sha256sum -c staff.img.sha256
```

## 4. Chain of custody

| Date and time (UTC) | Who | What was done with the image | SHA-256 checked? |
|---|---|---|---|
| 2026-12-03 15:17 | Tuna Özsinan | Staff VM shut down after the incident; VM not started again | — |
| 2026-12-03 15:18 | Tuna Özsinan | Disk exported to `staff.img` on the host (`D:\M4_export`) | — |
| 2026-12-03 15:32 | Tuna Özsinan | SHA-256 calculated and saved to `staff.img.sha256` | Yes (created) |
| _to fill in_ | Tuna Özsinan | Image and hash uploaded to the team Google Drive | _hash of the uploaded copy_ |
| _to fill in_ | Tuna Özsinan → partner team | Drive link shared with the partner team | Partner verifies |
| _to fill in_ | Team → instructor | Answer sheet handed to the instructor | — |

## 5. Files in this folder

| File | What |
|---|---|
| `M4_pack_notes.md` | This file |
| `staff.img.sha256` | SHA-256 of the pack image |
| `M4_staff_img_sha256.png` | Screenshot of the hash calculation |
| `prep_staff.sh` | VM preparation script used before the incident (host public key removed) |

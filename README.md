# ComEngPay Ltd. — Security Assessment Project (COMP4441)

This repository is the workspace for the comprehensive security assessment report prepared by our 5-person team for the fictional company **ComEngPay Ltd.** The project consists of 5 milestones: web/network security (M1), malware and MITRE ATT&CK analysis (M2), reverse engineering/steganography/OSINT (M3), digital forensics investigation (M4), and legal/governance assessment (M5).

- **Official Deadline:** December 18, 2026, 23:59
- **Internal Team Submission (Upload) Date:** December 17, 2026

---

## Team and Roles

| Letter | Name | Role | Branch |
|--------|------|------|--------|
| A | Poyraz Erdoğan | Web pentest (M1) + Appendix/ZIP | `m1-web` |
| B | Tuna Özsinan | Nmap/Wireshark (M1) + Digital forensics (M4) | `m1-web`, `m4-forensics` |
| C | İbrahim Atasoy | Malware/ATT&CK (M2) + Presentation | `m2-malware` |
| D | Can Çolak | Ghidra + Stego + OSINT (M3), M4 support | `m3-re-stego`, `m4-forensics` |
| E | Bora Ersoy | Legal/Governance (M5) + Editor + Coordinator | `m5-governance` |

---

## Directory Structure and Ownership

| Directory | Owner | Contents |
|-----------|-------|----------|
| `docs/` | Bora Ersoy | Assignment PDF, roadmap PDF, report template, `ai-usage.md` |
| `starter/` | Shared (read-only) | Instructor-provided starter files (kept unmodified) |
| `M1/web/` | Poyraz Erdoğan | ZAP reports, manual testing screenshots, finding notes |
| `M1/network/` | Tuna Özsinan | Nmap outputs, Wireshark screenshots / small filtered captures |
| `M2/` | İbrahim Atasoy | WannaCry summary, ATT&CK Navigator layer JSON, reference list |
| `M3/re/` | Can Çolak | Ghidra screenshots, analysis notes |
| `M3/stego/` | Can Çolak | Stego images, `zsteg` output, LSB plane image |
| `M3/osint/` | Can Çolak | OSINT profile (source + confidence level for each finding) |
| `M4/our-pack/` | Tuna Özsinan | Our incident pack's `.sha256` hash and chain of custody form (**not the image itself**) |
| `M4/investigation/` | Tuna Özsinan + Can Çolak | Investigation of the partner team's image, timeline |
| `M5/` | Bora Ersoy | NIST CSF 2.0, GDPR/KVKK, responsible disclosure |
| `rapor/` | Bora Ersoy | Consolidated final report and figures |
| `logs/` | Entire team (per member) | Each member's individual contribution log |

---

## Branch Rules

1. Every branch is created from `main` — never from another branch.
2. Everyone writes only to their own directory. `README.md`, `.gitignore`, `rapor/`, and `docs/` are modified on `main` only by Bora.
3. Work is merged into `main` via **Pull Request**. Checkpoints are **December 6** and **December 13**, and the final merge is **December 16**.
4. Instead of `git add .`, stage only your own directory, such as `git add M2/`.
5. Commit messages must start with the milestone prefix: `"M2: add WannaCry propagation summary"`.
6. If two people share a branch (`m1-web` or `m4-forensics`), always run `git pull` before starting work.

---

## Daily Git Commands

Switch to your working branch:
```bash
git checkout m2-malware
```

Pull the latest remote changes before starting work (especially on shared branches):
```bash
git pull origin m2-malware
```

Stage only your own directory (and your own contribution log):
```bash
git add M2/ logs/ibrahim-atasoy.md
```

Create a descriptive commit with the milestone prefix:
```bash
git commit -m "M2: add WannaCry propagation summary"
```

Push your changes to your branch on GitHub:
```bash
git push origin m2-malware
```

---

## Prohibited Items

- **No files over 100 MB:** Disk images (`.img`, `.raw`, `.vdi`, etc.) and large `.pcap`/`.pcapng` captures must not be added to the repository; use Google Drive instead.
- **No `answer_sheet`:** `answer_sheet*.txt` is sent only to the instructor and must **NEVER** be committed to the repository.
- **No real personal data:** OSINT, reports, or screenshots must not contain personally identifiable information (PII) of real individuals.
- **No live malware:** Live/real malware samples or executable malicious binaries must **NEVER** be uploaded to the repository.

---

## M3 Notice (`hp_check.c`)

Bora's modified `hp_check.c` with the updated secret **must NOT enter the repository until Can finishes reverse engineering**. Only the compiled binary is shared first; the source code is added after the analysis is complete. The original `hp_check.c` under `starter/` (containing `"CHANGE-ME"`) is already permitted.

# M1 – Network scan notes (role B, Tuna Özsinan)

**Target:** ComEngPay customer portal VM `comengpay-portal`, 192.168.229.128 (VMware host-only network VMnet1, no internet access during testing)
**Scanner:** Nmap 7.993 on the Windows host (192.168.229.1)
**Date:** 2 December 2026, 12:25–12:26 UTC
**Scope check:** route to the target goes only through the VMnet1 virtual adapter; the school Wi-Fi (10.253.64.0/18) is a different network and was never scanned.

## Commands and evidence files
| Command | File |
|---|---|
| `nmap -sV -sC 192.168.229.128 -oN M1_nmap_sV_sC.txt` | `M1_nmap_sV_sC.txt` |
| `nmap -p- -T4 192.168.229.128 -oN M1_nmap_allports.txt` | `M1_nmap_allports.txt` |
| `curl -sI http://192.168.229.128:3000` | `M1_http_headers.txt` |
| Wireshark on VMnet1, filtered copy: `tshark -r M1_N1_cleartext_login.pcapng -Y "tcp.stream eq 21" -w M1_N1_login_stream.pcapng` | `M1_N1_login_stream.pcapng` |
| Portal setup on the lab VM | `lab/setup_portal.sh` |

## Result
Only 2 of 65,535 TCP ports are open:

| Port | Service | Version / detail |
|---|---|---|
| 22/tcp | SSH | OpenSSH 9.6p1 Ubuntu 3ubuntu13.20 (server administration) |
| 3000/tcp | HTTP (Node.js, OWASP Juice Shop) | Nmap labels it "ppp?" because 3000 is not a standard web port; the fingerprint shows an HTTP 200 response with the Juice Shop page |

## Candidate findings for the M1 table (network side)
| # | Finding | OWASP 2021 | CWE | Evidence |
|---|---|---|---|---|
| N1 | Portal served over plain HTTP, no TLS: the login request carries e-mail and password in clear text, and the response returns the session JWT in clear text (session hijack possible) | A02 Cryptographic Failures | CWE-319 | `M1_N1_login_stream.pcapng` (frame 4: `POST /rest/user/login` at 2026-12-02 12:36:10 UTC), `M1_N1_cleartext_login_stream.jpg`, `M1_N1_login_request_list.png`, `M1_portal_browser.png` ("Not secure" in Chrome) |
| N2 | Wildcard CORS: `Access-Control-Allow-Origin: *` on every response | A05 Security Misconfiguration | CWE-942 | `M1_http_headers.txt` |
| N3 | Missing security headers: no `Content-Security-Policy`, no `Strict-Transport-Security` | A05 Security Misconfiguration | CWE-693 | `M1_http_headers.txt` (ZAP will confirm) |
| N4 | Version and product disclosure: SSH banner shows exact OpenSSH/Ubuntu build; page title and `X-Recruiting` header reveal the product | A05 Security Misconfiguration | CWE-200 | `M1_nmap_sV_sC.txt` |

## Wireshark capture (N1)
- Interface: VMware Network Adapter VMnet1 only (not Wi-Fi). Display filter: `http.request.method == "POST"`, then Follow → HTTP Stream.
- Test account used: `tuna@comengpay.test` / `Test12345!` (fictional, lab only).
- Captured body: `{"email":"tuna@comengpay.test","password":"Test12345!"}` sent from 192.168.229.1 to 192.168.229.128:3000.
- Full capture `M1_N1_cleartext_login.pcapng` (1,778 packets, 1.3 MB) is kept outside the repo (team Drive), SHA-256 `A86050EFC2401E478F9888F24662D4DB006F9FAB1F748B95DD792F614D0715F4`.
- Repo copy `M1_N1_login_stream.pcapng` holds only the login TCP stream (`tcp.stream eq 21`), SHA-256 `503f25bc23ab9e0795cd64d66b6142afefd3ce6157fcaa79169fb10f7f83e34e`.
- Fix: serve the portal only over HTTPS (TLS 1.2+), redirect HTTP to HTTPS, add `Strict-Transport-Security`, mark session cookies `Secure`.

## Severity (CVSS 3.1 base scores)
Calculated with the FIRST CVSS v3.1 calculator (https://www.first.org/cvss/calculator/3.1). Open the calculator link with the vector after `#` to see every choice.

| # | Score | Severity | Vector | Why these choices |
|---|---|---|---|---|
| N1 | **7.3** | **High** | `CVSS:3.1/AV:A/AC:L/PR:N/UI:R/S:U/C:H/I:H/A:N` | Attacker must share the network path (A); a user must log in (R); password and session token are exposed (C:H), and the stolen token lets the attacker act as the user (I:H) |
| N4 | 5.3 | Medium | `CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:L/I:N/A:N` | Anyone who can reach the server reads the banners with no effort; only product/version information leaks (C:L). Formula gives Medium, but in practice it is a low-priority hardening item |
| N2 | 3.1 | Low | `CVSS:3.1/AV:N/AC:H/PR:N/UI:R/S:U/C:L/I:N/A:N` | A victim must visit an attacker's site (R); the API uses a bearer token, not cookies, so a foreign site can read only limited data (AC:H, C:L) |
| N3 | 3.1 | Low | `CVSS:3.1/AV:N/AC:H/PR:N/UI:R/S:U/C:L/I:N/A:N` | Missing headers are not exploitable alone; they make other attacks (XSS, downgrade) easier (AC:H, C:L) |

Positive note for the report: the attack surface is small (2 open ports).

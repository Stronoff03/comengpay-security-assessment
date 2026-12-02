# 5. Malware / APT Case and ATT&CK Mapping (M2)

*Case selected:* **WannaCry Ransomware / Cryptoworm (May 2017)** — MITRE ATT&CK Software **S0366** [1]  
*Prepared by:* İbrahim Atasoy (Member C — Malware & Threat Analysis)  
*Target length:* ≤ 3 pages in consolidated PDF report (no live malware handled; analysis strictly derived from published analyst and government reports)

---

## 5.1 Executive Summary of Propagation and End-to-End Behaviour

On **12 May 2017**, the **WannaCry** (also tracked as *WannaCrypt*, *WanaCrypt0r*, or *WCry*) ransomware cryptoworm launched one of the fastest global cyber outbreaks recorded, infecting an estimated **300,000+ Microsoft Windows systems across ~150 countries** within days and severely disrupting critical operations including the UK National Health Service (NHS), logistics firms, and telecommunications providers [3][5]. Unlike traditional ransomware that relies on phishing or stolen credentials to spread, WannaCry combined a **self-propagating network worm** with a **hybrid-cryptography ransomware payload**, requiring zero user interaction on unpatched hosts [3][5].

Its end-to-end execution chain progressed through five distinct stages:

1. **Kill-Switch Pre-Execution Check:** Upon launch, the worm dropper issued an HTTP `GET` request to a hardcoded, unregistered domain (`iuqerfsodp9ifjaposdfjhgosurijfaewrwergwea.com`) [3][5]. If the request succeeded, WannaCry immediately exited—behaviour widely assessed as a rudimentary anti-sandbox check. Security researcher Marcus Hutchins registered and sinkholed this domain on 12 May 2017, abruptly halting propagation on internet-connected hosts without interfering proxies; however, air-gapped networks or hosts behind strict proxies that returned errors still executed the payload [3][5].
2. **Persistence and Worm Propagation:** When the kill-switch domain was unreachable, WannaCry installed itself as a persistent Windows service named `mssecsvc2.0` (*"Microsoft Security Center (2.0) Service"*) [1]. It spawned parallel scanning threads targeting both local LAN subnets and randomly generated external IPv4 addresses on **TCP port 445** [1][3]. On vulnerable Windows machines, it exploited **SMBv1** using the leaked **EternalBlue** exploit (**MS17-010** / **CVE-2017-0144**) and checked for or installed the **DoublePulsar** kernel backdoor to inject and execute copies of itself remotely [1][3][4].
3. **Payload Extraction and Defense Evasion:** Simultaneously, the dropper unpacked an embedded, password-protected ZIP archive containing the encryption payload (`tasksche.exe`), the ransom user interface (`@WanaDecryptor@.exe`), and a bundled Tor client [1][3]. To impede manual inspection and guarantee unobstructed file operations, it hid its working directory (`attrib +h .`) and granted full permissions (`icacls . /grant Everyone:F /T /C /Q`) [1][5].
4. **Discovery, Service Termination, and Hybrid Encryption:** The ransomware enumerated local drives and accessible network shares for **176+ targeted file extensions** (office documents, PDFs, databases, archives, source code, and cryptographic keys) [1][3]. Before encrypting, it executed `taskkill` commands to stop database and mail services—such as Microsoft SQL Server, MySQL, and Microsoft Exchange—releasing file locks on business-critical data stores [1][5]. Each file was then encrypted with a unique **AES-128-CBC** key wrapped by an embedded **RSA-2048** public key and renamed with the `.WNCRY` extension [1][5].
5. **Recovery Inhibition and Extortion:** To block restoration without payment, WannaCry deleted Windows Volume Shadow Copies, wiped backup catalogs, and disabled startup recovery (`vssadmin delete shadows /all /quiet`, `wmic shadowcopy delete`, `wbadmin delete catalog -quiet`, `bcdedit /set {default} recoveryenabled no`) [1][3]. Finally, it displayed a multi-language ransom note demanding USD 300 (doubling to USD 600 after three days) in Bitcoin and routed C2/payment-verification traffic over Tor `.onion` hidden services [1][3].

![Figure 5.1 — WannaCry End-to-End Attack Path and Defensive Breakpoints](wannacry-kill-chain.png)

*Figure 5.1 — End-to-end WannaCry (S0366) attack chain across five stages paired with the corresponding ComEngPay Ltd. defensive breakpoints (Table 5.2).*

---

## 5.2 MITRE ATT&CK Mapping

Table 5.1 maps **10 source-backed WannaCry (S0366) techniques** across six Enterprise ATT&CK tactics. The corresponding machine-readable layer file (`M2/wannacry-attack-layer.json`, Navigator Format v4.5) is included in the project repository and evidence package for direct import into MITRE ATT&CK Navigator.

**Table 5.1 — MITRE ATT&CK Enterprise Mapping for WannaCry (S0366)**

| Tactic | Technique (ID and name) | How the attack used it | Source |
|--------|-------------------------|------------------------|--------|
| Persistence | **T1543.003** — Create or Modify System Process: Windows Service | Installed a persistent Windows service named `mssecsvc2.0` (*Microsoft Security Center (2.0) Service*) to sustain execution and drive SMB scanning/exploitation threads. | [1], [3] |
| Defense Evasion | **T1222.001** — File and Directory Permissions Modification: Windows File and Directory Permissions | Executed `icacls . /grant Everyone:F /T /C /Q` to modify directory ACLs so dropped ransomware components could access and encrypt files without permission errors. | [1], [5] |
| Defense Evasion | **T1564.001** — Hide Artifacts: Hidden Files and Directories | Executed `attrib +h .` to set the hidden attribute on its working directory and dropped payloads, concealing artifacts from casual inspection. | [1], [3] |
| Discovery | **T1083** — File and Directory Discovery | Recursively enumerated local drives, directories, and mounted network shares to identify user and server files matching 176+ targeted extensions. | [1], [3] |
| Discovery | **T1018** — Remote System Discovery | Scanned both internal LAN subnets and randomly generated external IPv4 addresses on TCP port 445 to discover reachable Windows SMBv1 targets. | [1], [3] |
| Lateral Movement | **T1210** — Exploitation of Remote Services | Exploited the Windows SMBv1 remote code execution vulnerability MS17-010 (**CVE-2017-0144** / EternalBlue) and DoublePulsar implant to self-propagate across networks. | [1], [3], [4] |
| Command and Control | **T1090.003** — Proxy: Multi-hop Proxy | Bundled a Tor client to anonymise command-and-control and decryption-key verification communications with hardcoded `.onion` servers. | [1], [3] |
| Impact | **T1486** — Data Encrypted for Impact | Encrypted victim files using per-file AES-128-CBC keys protected by RSA-2048, appended the `.WNCRY` extension, and demanded Bitcoin ransom payments. | [1], [3], [5] |
| Impact | **T1489** — Service Stop | Terminated database and email services (Microsoft SQL Server, MySQL, Microsoft Exchange) via `taskkill` to release file locks prior to encrypting data stores. | [1], [5] |
| Impact | **T1490** — Inhibit System Recovery | Deleted Volume Shadow Copies and backup catalogs and disabled Windows boot recovery using `vssadmin`, `wmic`, `wbadmin`, and `bcdedit` commands. | [1], [3] |

![Figure 5.2 — MITRE ATT&CK Navigator Matrix for WannaCry (S0366)](wannacry-attack-navigator.png)

*Figure 5.2 — MITRE ATT&CK Enterprise v16 Navigator matrix generated from `M2/wannacry-attack-layer.json`, highlighting the 10 mapped WannaCry (S0366) techniques: **Recon** (blue: Discovery & Defense Evasion), **Spread** (orange: Persistence, Lateral Movement & C2), and **Impact** (red: Direct Ransomware Impact).*

---

## 5.3 Threat Group Attribution and Confidence Assessment

WannaCry is publicly attributed to the **Lazarus Group** (MITRE ATT&CK **G0032**; also tracked as *HIDDEN COBRA*, *ZINC*, and *Diamond Sleet*), a state-sponsored cyber threat actor operating on behalf of the Democratic People's Republic of Korea (DPRK) [2][7].

- **Technical Code-Overlap Evidence:** Days after the May 2017 outbreak, Google researcher Neel Mehta identified a substantial byte-level code overlap between an early February 2017 WannaCry sample and a 2015 variant of the **Contopee** backdoor previously used by Lazarus Group [8]. Independent analyses by **Kaspersky Lab (GReAT)** [8] and **Symantec Security Response** [9] corroborated shared custom cryptographic/wiping functions, compilation patterns, and overlapping tooling with earlier Lazarus campaigns (including the 2014 Sony Pictures intrusion and 2016 Bangladesh Bank heist) [8][9].
- **Government and Law-Enforcement Attribution:** Following technical corroboration and classified intelligence assessments, the UK **National Cyber Security Centre (NCSC)** (October 2017) and the U.S. government alongside Australia, Canada, Japan, and New Zealand (December 2017) formally attributed WannaCry to North Korea's Lazarus Group [3][7]. In September 2018, the U.S. Department of Justice unsealed criminal charges against North Korean programmer Park Jin Hyok for his role in WannaCry and related Lazarus operations—an action publicly endorsed by the UK NCSC [7].

**Confidence Assessment and Unknowns:**
- *Actor Attribution (Lazarus Group / DPRK):* **High Confidence** — independently supported by both public technical forensic code overlap [8][9] and coordinated multi-government intelligence/indictment findings [3][7].
- *Operational Intent and Kill-Switch Purpose:* **Low-to-Medium Confidence (Partial Unknown)** — it remains uncertain whether the May 2017 release was intended primarily for financial gain, geopolitical disruption, or resulted from a premature deployment of an unfinished build. Notably, WannaCry reused only three static Bitcoin wallets without reliable automated victim-to-payment tracking and included an unencrypted plaintext kill-switch domain, yielding comparatively low ransom revenue (~USD 140,000) relative to its massive global disruption.

---

## 5.4 Related CVE and CWE Analysis

WannaCry's worm propagation relied on Microsoft Security Bulletin **MS17-010** (released **14 March 2017**, nearly two months before the attack), which patched six SMBv1 vulnerabilities (**CVE-2017-0143** through **CVE-2017-0148**) [3][4]. The primary vulnerability weaponised by EternalBlue is **CVE-2017-0144** [4][6]:

- **CVE-2017-0144 (Windows SMBv1 Remote Code Execution):** Rated **CVSS v3.1 Base Score 8.8 (High)** by NIST NVD (`CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:H`) and listed in CISA's **Known Exploited Vulnerabilities (KEV)** catalog [6]. *(Note: Although NVD's vector scores `PR:L`, EternalBlue achieves unauthenticated pre-auth exploitation over SMBv1 sessions in default Windows configurations, making its real-world worm severity critical—reflected by Microsoft's "Critical" MS17-010 rating [4].)*
- **CWE Root-Cause Classification:** NIST NVD officially records `NVD-CWE-noinfo` for CVE-2017-0144 because Microsoft's original bulletin omitted low-level memory internals [6]. However, post-disclosure binary patch analysis establishes the underlying software weaknesses in the `srv.sys` kernel driver as:
  - **CWE-119** (*Improper Restriction of Operations within the Bounds of a Memory Buffer*) and **CWE-787** (*Out-of-bounds Write*): improper buffer-size calculation when converting an OS/2 File Extended Attributes (`FEA`) list into an NT `FEA` list caused a kernel non-paged pool overflow, enabling `SYSTEM`-level arbitrary code execution.
  - **CWE-190** (*Integer Overflow or Wraparound*): a casting/size miscalculation in `SrvOs2FeaListSizeToNt` under-allocated the destination kernel buffer relative to attacker-controlled SMB transaction packets.

---

## 5.5 What Would Have Stopped It? (Lessons for ComEngPay Ltd.)

Because ComEngPay Ltd. operates a customer-facing payment portal alongside internal staff workstations and payment databases, a worm-enabled ransomware outbreak poses an existential availability and regulatory risk. Table 5.2 prioritises the concrete controls that would have prevented, contained, or neutralised WannaCry—aligned with **NIST CSF 2.0** and **ISO/IEC 27001:2022**.

**Table 5.2 — Controls That Would Have Stopped or Contained WannaCry**

| Priority | Control / Countermeasure | ATT&CK Stage Disrupted | NIST CSF 2.0 / ISO 27001 | Relevance to ComEngPay Ltd. |
|----------|--------------------------|------------------------|--------------------------|-----------------------------|
| **1 (Critical)** | **Timely Patch Management & End-of-Life Removal:** Apply MS17-010 within 30 days of release; retire unsupported OS (e.g., Windows XP/Server 2003) that lacked regular patches until MSRC's emergency out-of-band release [4][5]. | `T1210` (blocks EternalBlue exploitation completely) | **Protect** (`PR.PS-02`) / ISO A.8.8 | Enforces automated patching on all payment servers and staff laptops before weaponised exploits circulate. |
| **2 (Critical)** | **Disable Legacy SMBv1 & Segment Networks:** Disable SMBv1 globally, block TCP/445 at perimeter firewalls, and isolate the web portal DMZ, database tier, and staff VLANs [3]. | `T1018`, `T1210` (stops both initial entry and lateral worm spread) | **Protect** (`PR.IR-01`) / ISO A.8.22 | Ensures a compromised staff laptop cannot reach ComEngPay's customer portal or transaction database over SMB. |
| **3 (High)** | **Immutable, Offline 3-2-1 Backups:** Maintain versioned, air-gapped or immutable backups inaccessible from Windows domain credentials and test restores quarterly [3]. | `T1486`, `T1490` (neutralises shadow-copy deletion and ransom leverage) | **Protect / Recover** (`PR.DS-11`, `RC.RP`) / ISO A.8.13 | Guarantees payment ledger and customer data recovery even if endpoints are encrypted. |
| **4 (High)** | **EDR & Least-Privilege Hardening:** Restrict local administrator rights and deploy behavioural EDR rules alerting on `vssadmin`/`wmic` shadow-copy deletion, rogue service creation (`mssecsvc2.0`), and database `taskkill` events. | `T1543.003`, `T1489`, `T1490`, `T1222.001` | **Detect / Protect** (`DE.CM-09`, `PR.AA-05`) / ISO A.8.16 | Rapidly detects and isolates ransomware encryption before full database corruption occurs. |
| **5 (Medium)** | **Egress DNS/HTTP Filtering & Tor Blocking:** Filter outbound traffic via monitored DNS/proxy policies, block Tor relays where unneeded, and subscribe to threat-intelligence sinkholes. | `T1090.003` (disrupts C2/extortion channels and flags anomalous lookups) | **Detect / Protect** (`DE.CM-01`) / ISO A.8.23 | Limits adversary C2 visibility and surfaces anomalous high-volume SMB/DNS scanning from infected hosts. |

---

## 5.6 References

1. MITRE, "WannaCry (Software S0366)," *MITRE ATT&CK*, accessed Nov. 30, 2026. https://attack.mitre.org/software/S0366/
2. MITRE, "Lazarus Group (Group G0032)," *MITRE ATT&CK*, accessed Nov. 30, 2026. https://attack.mitre.org/groups/G0032/
3. CISA (US-CERT), "Alert (TA17-132A): Indicators Associated With WannaCry Ransomware," May 12, 2017. https://www.cisa.gov/news-events/alerts/2017/05/12/indicators-associated-wannacry-ransomware
4. Microsoft, "Microsoft Security Bulletin MS17-010 – Critical: Security Update for Microsoft Windows SMB Server (4013389)," Mar. 14, 2017. https://learn.microsoft.com/en-us/security-updates/securitybulletins/2017/ms17-010
5. Microsoft Security Response Center (MSRC), "Customer Guidance for WannaCrypt attacks," May 12, 2017. https://msrc.microsoft.com/blog/2017/05/customer-guidance-for-wannacrypt-attacks/
6. NIST, "CVE-2017-0144 Detail," *National Vulnerability Database (NVD)*, accessed Nov. 30, 2026. https://nvd.nist.gov/vuln/detail/CVE-2017-0144
7. UK National Cyber Security Centre (NCSC), "UK supports US charges against North Korean cyber actors," Sep. 6, 2018. https://www.ncsc.gov.uk/news/uk-supports-us-charges-against-north-korean-cyber-actors
8. Kaspersky Lab (GReAT), "WannaCry and Lazarus Group – the missing link?," *Securelist*, May 15, 2017. https://securelist.com/wannacry-and-lazarus-group-the-missing-link/78431/
9. Symantec Security Response, "WannaCry: Ransomware attacks show strong links to Lazarus group," *Symantec Connect*, May 22, 2017. https://www.symantec.com/connect/blogs/wannacry-ransomware-attacks-show-strong-links-lazarus-group

# Katkı Günlüğü — Tuna Özsinan

- **Üye:** B — Tuna Özsinan
- **Rol:** Nmap/Wireshark (M1) + Adli bilişim (M4)
- **Branch:** `m1-web`, `m4-forensics`

> **Not:** Dersin kişisel değerlendirme notu bu günlüğe bakılarak verilmektedir. Her çalışma sonrasında tarih, yapılan iş, süre ve ilgili commit/dosya kanıtını ekleyin.

| Tarih | Görev | Süre (saat) | Kanıt (commit/dosya) |
|-------|-------|-------------|----------------------|
| 30.11.2026 | Ödev metni, başlangıç dosyaları ve rol dağılımı incelendi (B: ağ + adli bilişim) | 0.5 | — |
| 30.11.2026 | Lab hazırlığı: Nmap 7.993 kuruldu, VMware ve host-only ağ (VMnet1) kontrol edildi, Ubuntu Server 24.04.5 ISO indirilip SHA-256 ile doğrulandı | 1.0 | — |
| 30.11.2026 | ComEngPay portal VM'i kuruldu (Ubuntu Server, host-only + geçici NAT, LVM yok, UTC), host'tan anahtarla SSH erişimi ayarlandı | 1.5 | `M1/network/lab/` |
| 02.12.2026 | Docker + OWASP Juice Shop kuruldu, VM'nin internet erişimi kesildi, taramanın sadece VMnet1'de kaldığı doğrulandı; Nmap `-sV -sC` ve `-p-` taramaları | 1.0 | `M1/network/M1_nmap_*.txt`, `lab/setup_portal.sh` |
| 02.12.2026 | Wireshark ile giriş trafiği kaydedildi: şifre ve oturum token'ı açık metin (CWE-319); N1–N4 bulguları ve CVSS 3.1 puanları yazıldı | 1.0 | `M1/network/M1_network_notes.md`, `M1_N1_*` |

**Toplam saat:** 5.0

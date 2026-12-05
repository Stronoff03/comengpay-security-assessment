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
| 03.12.2026 | M4 personel VM'i kuruldu ve hazırlandı (Ubuntu Server, LVM yok, UTC, otomatik güncellemeler kapalı, internet kesildi); ilk deneme temiz olmadığı için VM sıfırdan yeniden kuruldu | 1.5 | `M4/our-pack/prep_staff.sh` |
| 03.12.2026 | `make_incident.sh` konsolda çalıştırıldı, cevap kâğıdı VM dışına alınıp VM'den silindi, cron için beklendi; disk RAW imaja çevrildi, SHA-256 hesaplandı | 1.5 | `M4/our-pack/staff.img.sha256`, `M4_staff_img_sha256.png` |
| 05.12.2026 | Paket üretim notları ve delil zinciri (chain of custody) tablosu yazıldı | 0.5 | `M4/our-pack/M4_pack_notes.md` |

**Toplam saat:** 8.5

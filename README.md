# ComEngPay Ltd. — Güvenlik Değerlendirme Projesi (COMP4441)

Bu repo, hayali **ComEngPay Ltd.** şirketi için 5 kişilik ekibimiz tarafından hazırlanan kapsamlı güvenlik değerlendirme raporunun çalışma alanıdır. Proje web/ağ güvenliği (M1), zararlı yazılım ve MITRE ATT&CK analizi (M2), tersine mühendislik/steganografi/OSINT (M3), adli bilişim incelemesi (M4) ve hukuk/yönetişim değerlendirmesi (M5) olmak üzere 5 milestone'dan oluşur.

- **Resmî Son Teslim:** 18 Aralık 2026, 23:59
- **Ekip İç Teslim (Yükleme) Tarihi:** 17 Aralık 2026

---

## Ekip ve Roller

| Harf | İsim | Rol | Branch |
|------|------|-----|--------|
| A | Poyraz Erdoğan | Web pentest (M1) + Ek bölüm/ZIP | `m1-web` |
| B | Tuna Özsinan | Nmap/Wireshark (M1) + Adli bilişim (M4) | `m1-web`, `m4-forensics` |
| C | İbrahim Atasoy | Malware/ATT&CK (M2) + Sunum | `m2-malware` |
| D | Can Çolak | Ghidra + Stego + OSINT (M3), M4 destek | `m3-re-stego`, `m4-forensics` |
| E | Bora Ersoy | Hukuk/Yönetim (M5) + Editör + Koordinatör | `m5-governance` |

---

## Klasör Yapısı ve Sahiplik

| Klasör | Sahibi | İçerik |
|--------|--------|--------|
| `docs/` | Bora Ersoy | Ödev PDF'i, yol haritası PDF'i, rapor şablonu, `ai-usage.md` |
| `starter/` | Ortak (salt okunur) | Hocanın verdiği başlangıç dosyaları (değiştirilmeden saklanır) |
| `M1/web/` | Poyraz Erdoğan | ZAP raporları, manuel test ekran görüntüleri, bulgu notları |
| `M1/network/` | Tuna Özsinan | Nmap çıktıları, Wireshark ekran görüntüleri / küçük filtrelenmiş kayıtlar |
| `M2/` | İbrahim Atasoy | WannaCry özeti, ATT&CK Navigator layer JSON'u, kaynak listesi |
| `M3/re/` | Can Çolak | Ghidra ekran görüntüleri, analiz notları |
| `M3/stego/` | Can Çolak | Stego görseller, `zsteg` çıktısı, LSB plane görseli |
| `M3/osint/` | Can Çolak | OSINT profili (her bilgi için kaynak + güven seviyesi) |
| `M4/our-pack/` | Tuna Özsinan | Kendi incident pack'imizin `.sha256` hash'i ve delil zinciri formu (**imajın kendisi değil**) |
| `M4/investigation/` | Tuna Özsinan + Can Çolak | Partner takımın imajının incelemesi, zaman çizelgesi |
| `M5/` | Bora Ersoy | NIST CSF 2.0, GDPR/KVKK, responsible disclosure |
| `rapor/` | Bora Ersoy | Birleştirilmiş final rapor ve şekiller |
| `logs/` | Tüm ekip (kişi başı) | Her üyenin kendi katkı günlüğü |

---

## Branch Kuralları

1. Her branch `main`'den açılır. Başka bir branch'ten açılmaz.
2. Herkes sadece kendi klasörüne yazar. `README.md`, `.gitignore`, `rapor/` ve `docs/` yalnızca Bora tarafından `main`'de değiştirilir.
3. İş **Pull Request** ile `main`'e birleşir. Kontrol noktaları **6 Aralık** ve **13 Aralık**, final birleştirme **16 Aralık**'tır.
4. `git add .` yerine `git add M2/` gibi sadece kendi klasörünü ekle.
5. Commit mesajı milestone ile başlar: `"M2: WannaCry yayılma özeti eklendi"`.
6. Aynı branch'te iki kişi varsa (`m1-web` veya `m4-forensics`) çalışmaya başlamadan önce mutlaka `git pull` yap.

---

## Günlük Kullanım Komutları

Kendi çalışma branch'ine geçmek için:
```bash
git checkout m2-malware
```

Çalışmaya başlamadan önce remote'taki güncel değişiklikleri çekmek için (özellikle ortak branch'lerde):
```bash
git pull origin m2-malware
```

Yalnızca kendi sorumlu olduğun klasörü (ve kendi katkı günlüğünü) stage'e almak için:
```bash
git add M2/ logs/ibrahim-atasoy.md
```

Milestone önekiyle açıklayıcı bir commit oluşturmak için:
```bash
git commit -m "M2: WannaCry yayılma özeti eklendi"
```

Değişiklikleri GitHub'daki kendi branch'ine göndermek için:
```bash
git push origin m2-malware
```

---

## Yasaklar

- **100 MB üstü dosya yok:** Disk imajları (`.img`, `.raw`, `.vdi` vb.) ve büyük `.pcap`/`.pcapng` kayıtları repoya eklenmez; Google Drive kullanılır.
- **`answer_sheet` yok:** `answer_sheet*.txt` dosyası yalnızca hocaya gönderilir, repoya **ASLA** girmez.
- **Gerçek kişisel veri yok:** OSINT, rapor veya ekran görüntülerinde gerçek kişilere ait kişisel veri (PII) bulunmaz.
- **Gerçek malware yok:** Canlı/gerçek zararlı yazılım örnekleri veya çalıştırılabilir zararlı ikili dosyalar repoya **ASLA** yüklenmez.

---

## M3 Uyarısı (`hp_check.c`)

Bora'nın secret'ı değiştirilmiş `hp_check.c` dosyası, **Can tersine mühendisliği bitirene kadar repoya GİRMEZ**. Önce yalnızca derlenmiş binary paylaşılır; kaynak kod analiz tamamlandıktan sonra eklenir. `starter/` altındaki orijinal `hp_check.c` (`"CHANGE-ME"` içeren) zaten serbesttir.

# M4/our-pack/ — Kendi Incident Pack Kanıtlarımız

**Sorumlu:** Tuna Özsinan  
**Branch:** `m4-forensics`

## Bu Klasöre Ne Konur?
- Kendi ürettiğimiz incident pack disk imajının `.sha256` doğrulama hash dosyası
- Delil zinciri (Chain of Custody) formu ve paket üretim notları

> **ÖNEMLİ:** Disk imajının kendisi (`.img`, `.raw` vb.) repoya **ASLA** konulmaz; Google Drive üzerinden paylaşılır. `answer_sheet*.txt` dosyası da repoya **ASLA** eklenmez, yalnızca hocaya teslim edilir.

## Teslim Kontrol Listesi
- [ ] Incident pack üretildi ve Google Drive'a yüklendi
- [ ] İmajın `.sha256` hash dosyası bu klasöre eklendi
- [ ] Delil zinciri (Chain of Custody) formu dolduruldu
- [ ] İmaj dosyasının ve `answer_sheet*.txt` dosyasının repoda olmadığı doğrulandı
- [ ] `m4-forensics` branch'inden `main`'e Pull Request açıldı

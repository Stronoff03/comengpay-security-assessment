# M2/ — Zararlı Yazılım Analizi ve MITRE ATT&CK Haritalaması

**Sorumlu:** İbrahim Atasoy  
**Branch:** `m2-malware`

## Bu Klasördeki Dosyalar
- `m2-wannacry-report.md` — Final raporun 5. bölümü (WannaCry yayılma/davranış özeti, 10 teknikli ATT&CK tablosu, Lazarus Group G0032 atfı ve güven seviyeleri, CVE-2017-0144 / CWE kök neden analizi, "Bu saldırıyı ne durdururdu?" kontrol tablosu)
- `wannacry-attack-layer.json` — MITRE ATT&CK Navigator (Layer Format v4.5, Enterprise ATT&CK) katman dosyası (10 kaynaklı teknik)
- `sources.md` — Doğrulanmış 9 yetkili analiz raporu ve standart referans listesi (Wikipedia hariç)
- *(Eklenecek)* `wannacry-attack-navigator.png` — `wannacry-attack-layer.json` dosyasının https://mitre-attack.github.io/attack-navigator/ üzerinde açılıp dışa aktarılmış görseli

## Teslim Kontrol Listesi
- [x] WannaCry teknik özeti ve yayılma/şifreleme mekanizması analizi tamamlandı (`m2-wannacry-report.md`)
- [x] MITRE ATT&CK Navigator layer `.json` dosyası eklendi (`wannacry-attack-layer.json` — 10 teknik)
- [ ] ATT&CK Navigator görseli (`wannacry-attack-navigator.png`) web arayüzünden dışa aktarılarak eklendi
- [x] Tüm kaynaklar ve referanslar listelendi (`sources.md` — 9 doğrulanmış kaynak)
- [x] Gerçek zararlı yazılım veya zararlı ikili dosya bulunmadığı doğrulandı
- [ ] `m2-malware` branch'inden `main`'e Pull Request açıldı (6 Aralık kontrol noktası öncesi)

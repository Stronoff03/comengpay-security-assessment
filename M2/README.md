# M2/ — Zararlı Yazılım Analizi ve MITRE ATT&CK Haritalaması

**Sorumlu:** İbrahim Atasoy  
**Branch:** `m2-malware`

## Bu Klasördeki Dosyalar
- `m2-wannacry-report.md` — Final raporun 5. bölümü (WannaCry yayılma/davranış özeti, 10 teknikli ATT&CK tablosu, Lazarus Group G0032 atfı ve güven seviyeleri, CVE-2017-0144 / CWE kök neden analizi, "Bu saldırıyı ne durdururdu?" kontrol tablosu)
- `m2-wannacry-report.docx` — Editörün (`rapor/`) final rapora doğrudan birleştirebileceği, şekilleri gömülü ve ≤ 3 sayfa formatlanmış Word sürümü
- `wannacry-attack-layer.json` — MITRE ATT&CK Navigator (Layer Format v4.5, Enterprise ATT&CK) katman dosyası (10 kaynaklı teknik)
- `sources.md` — Doğrulanmış 9 yetkili analiz raporu ve standart referans listesi (Wikipedia hariç)
- `wannacry-attack-navigator.png` & `wannacry-attack-navigator.svg` — MITRE ATT&CK Navigator üzerinden dışa aktarılmış matris görselleri (yüksek çözünürlüklü PNG + vektör SVG)
- `wannacry-kill-chain.png` — Uçtan uca WannaCry saldırı zinciri ve ComEngPay Ltd. savunma kırılma noktaları diyagramı

## Teslim Kontrol Listesi
- [x] WannaCry teknik özeti ve yayılma/şifreleme mekanizması analizi tamamlandı (`m2-wannacry-report.md` ve `m2-wannacry-report.docx`)
- [x] MITRE ATT&CK Navigator layer `.json` dosyası eklendi (`wannacry-attack-layer.json` — 10 teknik)
- [x] ATT&CK Navigator görseli (`wannacry-attack-navigator.png` ve `.svg`) ve kill-chain diyagramı (`wannacry-kill-chain.png`) eklendi
- [x] Tüm kaynaklar ve referanslar listelendi (`sources.md` — 9 doğrulanmış kaynak)
- [x] Gerçek zararlı yazılım veya zararlı ikili dosya bulunmadığı doğrulandı
- [x] Katkı günlüğü (`logs/ibrahim-atasoy.md`) güncel commit ve saatlerle işlendi
- [ ] `m2-malware` branch'inden `main`'e Pull Request açıldı (6 Aralık kontrol noktası öncesi)

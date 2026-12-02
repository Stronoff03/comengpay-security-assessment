# M3 Ekran Görüntüsü Listesi

Kural: `M3_<bölüm>_<sıra>_<kısa_konu>.png`. Bölüm kodları: `RE` (tersine mühendislik), `ST` (stego), `OS` (OSINT).
Plane görselleri ekran görüntüsü değil, `out/` içindeki orijinal PNG'lerin kopyasıdır. Dosya ilgili alt klasöre konur (`M3/re/`, `M3/stego/`, `M3/osint/`). Çekince kutuyu işaretle.

## Tersine mühendislik (M3/re/)

- [ ] `M3_RE_01_strings.png`: strings çıktısında aday anahtar (2.3)
- [ ] `M3_RE_02_ghidra_main.png`: Ghidra'da main fonksiyonu (2.4)
- [ ] `M3_RE_03_ghidra_check.png`: check fonksiyonunun decompiler çıktısı (2.4)
- [ ] `M3_RE_04_strings_xref.png`: Defined Strings ve XREF (2.4)
- [ ] `M3_RE_05_verify.png`: "Access granted" doğrulaması (2.6)

## Steganografi (M3/stego/)

- [x] `M3_ST_01_embed_extract.png`: embed ve extract terminali (1.3)
- [x] `M3_ST_02_zsteg.png`: zsteg çıktısı (1.3)
- [x] `M3_ST_02b_zsteg_hex.png`: b1,rgb,lsb,xy kanalının ilk 64 baytı, hex (1.3)
- [x] `M3_ST_03_plane_cover.png`: kapak resminin LSB düzlemi (1.3)
- [x] `M3_ST_04_plane_stego.png`: stego resminin LSB düzlemi (1.3)
- [x] `M3_ST_05_plane_zoom.png`: mesaj bölgesinin büyütülmüş kesiti (1.3)

## OSINT (M3/osint/)

- [ ] `M3_OS_00_onay.png`: hocanın kurum onayı (4.1)
- [ ] `M3_OS_01_…png` ve sonrası: findings.csv'deki her bulgu için bir tane (4.3, 4.5)

## M4 desteği (M4/investigation/)

- [ ] `M4_ST_01_holiday_extract.png`: holiday.png'den çıkan mesaj (3.2)
- [ ] `M4_ST_02_holiday_plane.png`: holiday.png LSB düzlemi (3.2)

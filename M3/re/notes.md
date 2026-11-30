# M3 / Tersine Mühendislik: Çalışma Notları

> Bu dosyayı Can doldurur. Analiz, yorum ve sonuçlar kendi cümlelerin olsun; sunumda açıklayacaksın.
> `<...>` ile işaretli yerleri doldur, işin bitince işareti sil.

## 1. Binary'nin teslim alınması (roadmap 2.1)

| Alan | Değer |
|---|---|
| Kimden alındı | Bora Ersoy |
| Ne zaman (tarih, saat) | `<...>` |
| Nasıl (Drive, WhatsApp, USB...) | `<...>` |
| Dosya adı | `hp_check` |
| SHA-256 | `<triage.sh çıktısından>` |
| `file` çıktısı (mimari, ELF/Mach-O, stripped mi) | `<...>` |
| Kaynak kod görüldü mü | Hayır (analiz bitene kadar) |

## 2. Çalışma ortamı

- macOS 26, Apple Silicon (arm64)
- Ghidra 12.2 (`ghidra_12.2_PUBLIC_20261016.zip`, SHA-256 `2c2cd776…a7be67`), decompiler arm64 için yerelde derlendi (`gradlew buildNatives`)
- JDK: Temurin 25
- Doğrulama ortamı: `<Linux makinesi: kimin, hangi dağıtım>`

## 3. Yöntem 1: `strings` ile hızlı yol (roadmap 2.3)

- Komut: `<...>`
- Dikkat çeken dizgiler: `<...>`
- Aday anahtar ve neden aday olduğu: `<...>`
- Ekran görüntüsü: `M3_RE_01_strings.png`

## 4. Yöntem 2: Ghidra ile analiz (roadmap 2.4)

- İzlenen yol (main → check): `<...>`
- `check` fonksiyonunun decompiler çıktısında ne görülüyor: `<...>`
- Karşılaştırma nasıl yapılıyor (hangi fonksiyon, hangi argümanlar): `<...>`
- Defined Strings / XREF ile ne doğrulandı: `<...>`
- Ekran görüntüleri: `M3_RE_02_ghidra_main.png`, `M3_RE_03_ghidra_check.png`, `M3_RE_04_strings_xref.png`

## 5. Doğrulama (roadmap 2.6)

- Komut ve çıktı: `<...>`
- Ekran görüntüsü: `M3_RE_05_verify.png`

## 6. Sonuç: program neyi kontrol ediyor?

`<Kendi cümlelerinle 3–5 cümle: girdi nasıl alınıyor, nasıl temizleniyor, neyle karşılaştırılıyor, sonuç ne zaman "granted".>`

## 7. Zayıflık ve öneriler

| Zayıflık | CWE | Neden sorun | Öneri |
|---|---|---|---|
| `<...>` | `<...>` | `<...>` | `<...>` |

## 8. Açık sorular / emin olmadıklarım

- `<...>`

## 9. Karşılaştırma (roadmap 5.5, analizden sonra)

- Bora'nın kaynak kodundaki gizli değer, bulduğumla aynı mı: `<...>`

# M3 / Steganografi: Çalışma Notları

> Bu dosyayı Can doldurur. `<...>` ile işaretli yerleri doldur.

## 1. Girdiler (roadmap 1.1)

| Alan | Değer |
|---|---|
| Kapak resmi | `<starter/cover.png ya da kendi PNG'n>` |
| Kapak boyutu (genişlik × yükseklik) | `<...>` |
| Kapak SHA-256 | `<run_stego.sh çıktısından>` |
| Gizlenen mesaj (kurgusal) | `<...>` |
| Stego resmi SHA-256 | `<...>` |

## 2. Gizleme: araç ve yöntem

- Araç: `starter/stego.py` (hocanın verdiği eğitim aracı)
- Komut: `<...>`
- Yöntem kendi cümlelerinle (hangi bitler, hangi sırayla, mesajın önüne ne ekleniyor): `<...>`
- Kapasite: bu resme en fazla kaç bayt sığar, hesabı: `<...>`
- Ekran görüntüsü: `M3_ST_01_embed_extract.png`

## 3. Tespit: ikinci araç (roadmap 1.3–1.4)

- Araç: `zsteg 0.2.14`
- Komut: `<...>`
- Mesaj hangi satırda bulundu: `<...>`
- Mesajın önündeki ek baytlar neden var: `<...>`
- Ekran görüntüsü: `M3_ST_02_zsteg.png`

## 4. LSB düzlemi (plane) görselleri

- Kapak ve stego plane görselleri: `M3_ST_03_plane_cover.png`, `M3_ST_04_plane_stego.png`
- Büyütülmüş kesit: `M3_ST_05_plane_zoom.png`
- Görselde ne fark ediliyor, neden sadece orada: `<...>`

## 5. Opsiyonel deney (roadmap 1.5)

- JPEG'e çevirince ne oldu, neden: `<...>`
- Kapak ile stego arasında değişen bit sayısı ve yorumu: `<...>`

## 6. Savunma tarafı

- Bir şirket bu tekniği nasıl fark edebilir / sınırlayabilir: `<...>`

## 7. Açık sorular / emin olmadıklarım

- `<...>`

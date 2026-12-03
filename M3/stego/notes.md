# M3 / Steganografi: Çalışma Notları

## 1. Girdiler (roadmap 1.1)

| Alan | Değer |
|---|---|
| Kapak resmi | `M3/stego/cover_sensor01.png`: Poyraz Erdoğan'ın `images/welcome-to-hell.svg` görselinin (commit `459962a`) PNG ekran görüntüsü |
| Kapak boyutu | 1200 × 875 piksel, RGBA (tüm pikseller opak; stego.py RGB'ye çevirir) |
| Kapak SHA-256 | `28432fd6c1bfc399af200e87931ded802be402b43a489fd40ae0e1cabce5ffc3` |
| Gizlenen mesaj (kurgusal) | `Abandon all hope, ye who enter here` (35 karakter; Dante'nin Cehennem'indeki kapı yazısı, görseldeki "Welcome to Hell" temasıyla uyumlu) |
| Stego resmi SHA-256 | `5af1d1e004493b98f42fc56b68a1eb282e2299ead75a2c871a90321546b5a93d` |
| stego.py SHA-256 | `7182cc3cea132839136952f04e11f646f4bb5ad0e4b6602e41537fd9647f56a9` |

Tüm çıktıların hash'leri: `M3/stego/out/hashes.sha256`. Komutların zaman damgalı kaydı: `M3/stego/out/run_log.txt` (2026-12-02 15:29 +03).
İşlem deterministik: aynı kapak ve mesajla yapılan ayrı bir deneme çalıştırması aynı stego hash'ini verdi.

## 2. Gizleme: araç ve yöntem

- Araç: `starter/stego.py` (hocanın verdiği eğitim aracı), Python 3.9.6, Pillow 11.3.0, numpy 2.0.2, macOS arm64
- Komut:
  `bash M3/stego/run_stego.sh M3/stego/cover_sensor01.png "Abandon all hope, ye who enter here"`
  (içinde: `python starter/stego.py embed M3/stego/cover_sensor01.png "<mesaj>" M3/stego/out/stego.png`)
- Yöntem:
  - Resim RGB'ye çevrilir ve tüm piksel değerleri tek bir dizi gibi sıralanır: R, G, B, R, G, B, … (sol üstten başlayıp satır satır, soldan sağa).
  - Mesajın önüne 4 baytlık uzunluk bilgisi eklenir (big-endian). 35 karakter için `00 00 00 23`.
  - Uzunluk + mesaj baytları bitlere açılır, her bit sıradaki renk değerinin en anlamsız bitine (LSB) yazılır.
  - Bir değer en fazla ±1 değişir. Göz bu farkı göremez. PNG kayıpsız olduğu için bitler korunur.
- Mesajın kapladığı alan: (4 + 35) bayt × 8 = 312 bit. Her piksel 3 bit taşıdığı için 104 piksel. Bu, ilk satırın (1200 piksel) başında kalır.
- Gerçekte değişen: 312 bitin 168'i (kalanların LSB'si zaten doğru değerdeydi). 92 piksel etkilendi (1.050.000 pikselin içinde). Her değer en fazla 1 değişti.
- Kapasite: 1200 × 875 × 3 = 3.150.000 bit = 393.750 bayt. 4 bayt uzunluk çıkınca en fazla 393.746 baytlık mesaj sığar. Mesajımız bunun yaklaşık %0,01'i.
- Geri çıkarma doğrulandı: `stego.py extract` mesajı birebir verdi (`RESULT: extracted message matches`).
- Ekran görüntüsü: `M3_ST_01_embed_extract.png`

## 3. Tespit: ikinci araç (roadmap 1.3–1.4)

- Araç: `zsteg 0.2.14` (Ruby). stego.py'den bağımsız, LSB'ye dayalı genel bir tarayıcı.
- Komut: `zsteg M3/stego/out/stego.png` (çıktı: `out/zsteg_stego.txt`). Ham bayt dökümü: `zsteg -E b1,rgb,lsb,xy M3/stego/out/stego.png | head -c 64 | xxd`
- Bulunduğu kanal: `b1,rgb,lsb,xy`. Bu ad şunu söylüyor: her renk değerinin 1 biti (b1), R-G-B sırasıyla (rgb), en anlamsız bit (lsb), soldan sağa, yukarıdan aşağı (xy). stego.py'nin yazma biçimiyle aynı.
- zsteg çıktısı: `"#Abandon all hope, ye who enter herem"`
  - **Baştaki `#`:** mesajın bir parçası değil. stego.py'nin eklediği uzunluk bilgisi `00 00 00 23`. `0x23` = 35 (mesajın karakter sayısı) ve ASCII'de `#` karakteri. zsteg bu yapıyı bilmediği için baytları metin olarak gösteriyor; `00` baytları yazdırılamadığı için görünmüyor.
  - **Sondaki `m`:** mesaj bittikten sonraki bitler kapak resminin kendi bitleri (kapakta aynı bölgede de `6d b6 de 6d b6 de…`). `0x6d` ASCII'de `m`. zsteg mesajın nerede bittiğini bilmediği için okumaya devam ediyor. Desenin düzenli olması, sol üst köşedeki piksellerin aynı renkte olmasından (RGB 66, 9, 17; LSB'leri 0, 1, 1).
- **Yanlış alarmlar:** zsteg başka adaylar da gösterdi (`"U" repeated 230 times`, `"UVUV…"`, `"$IR$IR…"`, "MIPS executable", "font file"). Bunların aynıları ya da benzerleri mesaj gizlenmemiş kapak resminde de var (`out/zsteg_cover.txt`). Sebebi arka planın yumuşak renk geçişi: komşu pikseller aynı renkte olduğu için düşük bitler rastgele değil, düzenli tekrar ediyor ve zsteg bunları metin ya da dosya imzası sanıyor.
- **Gerçek bulguyu ayıran şey:** `b1,rgb,lsb,xy` satırı sadece stego resminde var, kapakta yok, ve orada anlamlı bir İngilizce cümle çıkıyor. Kapak resmini kontrol grubu olarak taramak bu ayrımı mümkün kıldı.
- Ekran görüntüleri: `M3_ST_02_zsteg.png`, `M3_ST_02b_zsteg_hex.png`

## 4. LSB düzlemi (plane) görselleri

- Görseller: `M3_ST_03_plane_cover.png`, `M3_ST_04_plane_stego.png`, büyütülmüş kesit `M3_ST_05_plane_zoom.png` (orijinalleri `out/` içinde).
- Plane görseli, her renk değerinin sadece LSB'sini gösterir (0 → siyah, 1 → tam renk).
- Kapak resminin LSB düzlemi düzenli, tekrarlayan bir desen. Stego resminde bu desen ilk satırın ilk 104 pikselinde bozuluyor. Büyütülmüş kesitteki kırmızı çizgi mesajın bittiği yeri (104. piksel) gösteriyor; çizginin sağında orijinal desen devam ediyor.
- Değişikliğin sadece orada görünmesinin sebebi: mesaj 104 piksele sığıyor ve stego.py her zaman sol üstten başlayıp soldan sağa yazıyor.
- Tam boyutlu plane görsellerinde bu alan çok küçük (1200 piksellik satırın 104 pikseli). Büyütmeden fark etmek zor.

## 5. Opsiyonel deney (roadmap 1.5)

- Script: `M3/stego/jpeg_experiment.py`. Sonuç: `M3/stego/out/jpeg/result.txt`, JPEG dosyaları aynı klasörde (hash'leri result.txt içinde).
- Stego PNG, Pillow ile 5 farklı JPEG kalitesinde kaydedildi (100, 95, 90, 75, 50), sonra tekrar açılıp mesaj bitleri kontrol edildi:

| JPEG kalitesi | Doğru kalan mesaj biti | Uzunluk alanının okunan değeri | Değişen piksel | Mesaj bulundu mu |
|---|---|---|---|---|
| 100 | 160 / 312 | 3.067.833.709 | 905.985 | Hayır |
| 95 | 147 / 312 | 2.109.166.152 | 956.902 | Hayır |
| 90 | 142 / 312 | 670.782.133 | 957.618 | Hayır |
| 75 | 160 / 312 | 1.859.574.710 | 993.389 | Hayır |
| 50 | 160 / 312 | 4.275.788.653 | 1.028.023 | Hayır |

- Yorum:
  - Her kalitede bitlerin yaklaşık yarısı doğru. Bu, yazı-tura ile tahmin etmekle aynı. Yani mesajdan hiçbir bilgi kalmıyor.
  - Uzunluk alanı anlamsız, milyarlarca baytlık bir değer gösteriyor. Bu yüzden `stego.py extract` mesajı okuyamıyor.
  - Kalite 100'de bile piksellerin %86'sı değişiyor. JPEG kayıplı bir format: renkleri 8×8'lik bloklar halinde yeniden hesaplıyor ve renk bilgisini sıkıştırıyor. Bu işlem son bitleri baştan yazıyor. Görsel olarak resim aynı görünse de LSB'deki veri kayboluyor.
  - Sonuç: LSB steganografi sadece kayıpsız formatlarda (PNG, BMP) çalışır. Bu, savunma tarafında bir önlem olarak kullanılabilir: dışarı gönderilen resimleri JPEG'e çevirmek ya da yeniden kodlamak bu tür gizli veriyi yok eder (bkz. bölüm 6).
- Kapak ile stego arasında değişen bitler: 312 bitin 168'i değişti, 92 piksel etkilendi. Değişikliklerin tamamı ilk 312 renk değerinin içinde, resmin geri kalanı bit bit aynı (bkz. bölüm 2).

## 6. Sonuç ve savunma tarafı

- **Göze karşı gizli, araca karşı değil:** Değişiklik görsel olarak fark edilmiyor (değerler en fazla ±1), ama hazır bir araç (zsteg) mesajı saniyeler içinde, varsayılan taramada buldu.
- **Kolay tespit edilmesinin sebepleri:**
  - Mesaj her zaman aynı yerden (sol üst köşe) ve en basit sırayla yazılıyor.
  - Mesaj şifrelenmemiş, düz metin.
  - Uzunluk bilgisi açıkta duruyor.
  - Yumuşak, düzenli bir arka planda değiştirilen bitler LSB düzleminde desen bozulması olarak öne çıkıyor.
- **Bir şirket bu tekniği nasıl fark edebilir ya da sınırlayabilir:**
  - Dışarı giden resimleri zsteg gibi araçlarla taramak.
  - LSB düzlemini ya da bit istatistiklerini kontrol etmek.
  - Aynı resmin bilinen bir orijinali varsa hash veya piksel karşılaştırması yapmak.
  - Gönderilen resimleri yeniden kodlamak (örneğin JPEG'e çevirmek ya da yeniden boyutlandırmak). Bu, LSB'deki veriyi bozar.
- **Sınırlılık:** Mesaj şifrelenseydi ya da rastgele piksellere dağıtılsaydı, zsteg okunabilir bir metin bulamazdı. Tespit için o zaman istatistiksel yöntemler (örneğin ki-kare testi) gerekirdi.

## 7. Açık sorular / emin olmadıklarım

- Yok (2026-12-03).

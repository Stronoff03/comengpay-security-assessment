# M1/network/ — Ağ Keşfi ve Trafik Analizi

**Sorumlu:** Tuna Özsinan  
**Branch:** `m1-web`

## Bu Klasöre Ne Konur?
- Nmap tarama çıktıları (`.txt`, `.xml` veya özet notlar)
- Wireshark analiz ekran görüntüleri ve bulgu notları
- Gerekirse yalnızca çok küçük ve filtrelenmiş trafik kayıtları (`git add -f` ile; büyük `.pcap`/`.pcapng` dosyaları repoya eklenmez)

## İçerik
| Dosya | Ne |
|---|---|
| `M1_network_notes.md` | Kapsam, komutlar, sonuçlar, N1–N4 bulguları, CVSS 3.1 puanları (rapora girecek metin) |
| `M1_nmap_sV_sC.txt` / `M1_nmap_allports.txt` | Nmap servis taraması ve 65.535 port taraması |
| `M1_nmap_terminal.png` | Nmap komutunun terminal ekran görüntüsü |
| `M1_http_headers.txt` | Portalın HTTP yanıt başlıkları (N2, N3 kanıtı) |
| `M1_N1_login_stream.pcapng` | Sadece giriş isteğini içeren küçük filtrelenmiş kayıt (12 KB) |
| `M1_N1_cleartext_login_stream.jpg` / `M1_N1_login_request_list.png` | Wireshark'ta açık metin şifre ve giriş isteği |
| `M1_portal_browser.png` | Portal tarayıcıda, Chrome "Güvenli değil" uyarısı |
| `lab/setup_portal.sh` | Portal VM'ye Docker + Juice Shop kuran script |

## Teslim Kontrol Listesi
- [x] Nmap port ve servis tarama çıktıları eklendi
- [x] Wireshark paket analizi ekran görüntüleri eklendi
- [x] Ağ güvenlik bulguları ve değerlendirme notları yazıldı
- [x] Büyük `.pcap`/`.pcapng` dosyalarının commit edilmediği doğrulandı (tam kayıt Drive'da, repoda sadece 12 KB'lık filtrelenmiş kopya)
- [x] `m1-web` branch'inden `main`'e Pull Request açıldı

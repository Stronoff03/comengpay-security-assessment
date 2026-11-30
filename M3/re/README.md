# M3/re/ — Tersine Mühendislik (Ghidra)

**Sorumlu:** Can Çolak  
**Branch:** `m3-re-stego`

## Bu Klasöre Ne Konur?
- Ghidra decompiler / disassembly ekran görüntüleri (Ghidra proje klasörleri `.rep/` ve `.gpr` **hariç**)
- İkili dosya (`hp_check`) analiz notları, kontrol akışı ve elde edilen bulgular

> **M3 Uyarısı:** Bora'nın secret'ı değiştirilmiş `hp_check.c` kaynak kodu, Can tersine mühendislik analizini bitirene kadar repoya **girmez**. Önce yalnızca derlenmiş binary paylaşılır; kaynak kod analiz tamamlandıktan sonra eklenir.

## Teslim Kontrol Listesi
- [ ] Derlenmiş binary üzerinde Ghidra analizi tamamlandı
- [ ] Decompile edilmiş fonksiyon ve önemli bulguların ekran görüntüleri eklendi
- [ ] Analiz notları ve çıkarılan gizli değer/mantık raporlandı
- [ ] `.rep/` ve `.gpr` dosyalarının repoya girmediği doğrulandı
- [ ] `m3-re-stego` branch'inden `main`'e Pull Request açıldı

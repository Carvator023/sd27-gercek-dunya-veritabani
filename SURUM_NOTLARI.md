# Sürüm notları

## 27.12.2026 - v4.0: Demo ve itch.io / Steam otomatik kurulum desteği

- **Demo desteği eklendi:** Kurucu artık hem **Sporting Director 27 (Tam Sürüm)** hem de **Sporting Director 27 Demo** sürümlerine (veya ikisine birden) kurulum ve kaldırma yapabilir.
- **itch.io / Steam otomatik algılama:** Microsoft Store'a ek olarak **itch.io ve Steam** (Windows) sürümleri de elle klasör seçmeye gerek kalmadan otomatik bulunur.
- **Türkçe / İngilizce arayüz:** Kurucu, Windows diline göre otomatik olarak Türkçe veya İngilizce açılır.
- **Daha hızlı ve güvenli kurulum:** 4 iş parçacıklı kurulum, uzun dosya yolu desteği, disk alanı denetimi, durdurma ve dosya bütünlüğü doğrulaması eklendi.

### Kurulum (Microsoft Store, itch.io / Steam — Tam & Demo)
1. Oyunu (veya Demosunu) en güncel sürüme güncelleyip bir kez açıp kapatın (Microsoft Store tam sürüm için `1.1.5.0+`, Demo için 26 Aralık 2026 sonrası sürüm gerekir).
2. `SportingDirector27_GercekDunya_Kurucu_v4.exe` dosyasını indirip çalıştırın. Kurucu bilgisayardaki oyunları kendisi listeler.
3. Kurmak istediğiniz oyun(lar)ı işaretleyip **Kur** (**Install**) düğmesine basın ve bitmesini bekleyin.
4. Oyunu açın: **Yeni Kariyer → GERÇEK DÜNYA VERİTABANI**.

### Teknik
- Dosya: `SportingDirector27_GercekDunya_Kurucu_v4.exe` (752.756.422 bayt, 40.755 dosya kurar; oyun başına ~1 GB boş alan gerekir)
- SHA-256: `3ced377fe71b459051fbfd1e26cf8eb4af820d984091510d644ca51bc8923efd`

---

## 22.12.2026 - Microsoft Store desteği

- Paket artık **Microsoft Store (Tam) 1.1.5.0 ve sonrası** ile çalışır. Daha eski Store sürümleri ve Demo paketi görmez.
- ZIP yerine tek dosyalık kurucu geldi: `SportingDirector27_GercekDunya_Kurucu.exe`. Oyunun klasörünü her bilgisayarda kendisi bulur.
- Store sürümü için gereken ad eşleme dosyası (`data/kod_adlari.json`) eklendi.

### İçerik
- 2.027 kulüp logosu, 131 lig logosu, 17 turnuva + 10 kupa görseli, 215 bayrak
- 33.228 oyuncu yüzü fotoğrafı (33.240 oyuncu kaydı)
- 1.860 kulübün 2026-27 forması
- 1.607 stadyum fotoğrafı, 1.910 teknik heyet fotoğrafı
- 65 kariyer veri dosyası (transfer geçmişi + sezon istatistikleri)
- 1.065 marka / sponsor logosu, 114 basın hesabı ve 50 basın fotoğrafı
- 63.327 oyuncu görünüm kaydı (ten, saç, sakal, vücut)
- Gerçek dünya veritabanı dosyaları: 402 dosya (141 MB, `data/`)
- Gerçek teknik direktör / başkan adları, UEFA turnuva adları, gerçek basın kuruluşları

### Microsoft Store sürümüne kurulum
1. Oyunu Microsoft Store'dan **1.1.5.0 veya daha yeni** sürüme güncelleyin.
2. Oyunu bir kez açıp kapatın.
3. Aşağıdaki `SportingDirector27_GercekDunya_Kurucu.exe` dosyasını indirip çalıştırın. Store klasörünü kendisi bulur.
4. **Kurulumu Başlat** deyin, bitmesini bekleyin.
5. Oyunu açın: **Yeni Kariyer → GERÇEK DÜNYA VERİTABANI**.

### Teknik
- Dosya: 752.731.846 bayt, 40.755 dosya kurar
- SHA-256: `6fd77cc719153e7c189f159e6cc46886814c256f9883ef8f70b42181b9316134`

### Yasal
Resmî lisanslı ürün değildir; ücretsiz hayran veri paketidir. Hak sahiplerinin talebi üzerine yayından kaldırılır.

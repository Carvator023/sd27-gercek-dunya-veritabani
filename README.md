# SD27 - Gerçek Dünya Veritabanı

**Sporting Director 27 (SD27)** için ücretsiz, hayran yapımı veri paketi. Oyunun **Microsoft Store (Tam, 1.1.5.0 ve sonrası)** ve **masaüstü (Windows)** sürümlerine gerçek dünya içeriğini ekler: gerçek kulüp ve lig adları, logolar, oyuncu yüzleri, 2026-27 formaları, stadyum ve teknik heyet fotoğrafları, oyuncu kariyer geçmişleri, sponsor / forma üreticisi markaları ve gerçek spor basını. Paketle birlikte gerçek dünya veritabanı dosyaları (`data/`, 402 dosya) da gelir.

> **Önemli:** Microsoft Store sürümünde **1.1.5.0 veya daha yeni** bir oyun sürümü gerekir; daha eski sürümler paketi görmez. Demo sürümü paketleri desteklemez.

> **İndir:** [Releases sayfasından en son sürüm](../../releases/latest)
> **Dosya:** `SportingDirector27_GercekDunya_Kurucu.exe` · 752,7 MB · 40.755 dosya kurar
> **SHA-256:** `6fd77cc719153e7c189f159e6cc46886814c256f9883ef8f70b42181b9316134`

## Neler ekler?

| İçerik | Adet |
|---|---|
| Kulüp logosu | 2.027 |
| Lig logosu | 131 |
| Turnuva / kupa görseli | 17 + 10 |
| Bayrak | 215 (220 kayıt) |
| Oyuncu yüzü | 33.228 fotoğraf (33.240 oyuncu kaydı) |
| 2026-27 forması | 1.860 kulüp |
| Stadyum fotoğrafı | 1.607 |
| Teknik heyet fotoğrafı | 1.910 |
| Kariyer verisi | 65 dosya (transfer geçmişi + sezon istatistikleri) |
| Marka / sponsor logosu | 1.065 |
| Basın hesabı / fotoğrafı | 114 hesap, 50 fotoğraf |
| Oyuncu görünüm kaydı | 63.327 (ten, saç, sakal, vücut) |
| Gerçek dünya veritabanı | 402 dosya (141 MB: ligler, kulüpler, oyuncular, serbest oyuncular, milli takımlar, finans, haberler, transferler) |

Paketle birlikte oyunda gerçek teknik direktör ve başkan adları, UEFA turnuva adları (UEFA Şampiyonlar Ligi vb.) ve gerçek basın kuruluşları da görünür.

## Kurulum: Microsoft Store sürümü

1. **Oyunu güncelleyin.** Microsoft Store → **Kitaplık** (veya **İndirilenler**) → güncellemeleri denetleyin. Oyun sürümü **1.1.5.0 veya daha yeni** olmalı.
2. **Oyunu bir kez açıp kapatın.** Oyunun veri klasörü ilk açılışta oluşur.
3. **Kurucuyu indirin.** [Releases](../../releases/latest) sayfasındaki `SportingDirector27_GercekDunya_Kurucu.exe` dosyasına tıklayın (752,7 MB). Kurulum için yaklaşık 1 GB boş alan daha gerekir.
4. **Kurucuyu çalıştırın.** Hedef olarak **Microsoft Store (Önerilen)** kendiliğinden seçili gelir; klasör aramanız gerekmez.
5. **Kurulumu Başlat** deyin ve "Kurulum başarıyla tamamlandı!" yazısını bekleyin. Bu sırada pencereyi kapatmayın.
6. **Oyunu açın** → **Yeni Kariyer** → **GERÇEK DÜNYA VERİTABANI** seçeneğini seçin.

Kurucu imzasız olduğu için Windows SmartScreen uyarı gösterebilir. İndirdiğiniz dosyayı yukarıdaki SHA-256 değeriyle karşılaştırabilirsiniz.

## Kurulum: masaüstü sürümü

Kurucuda **Değiştir...** düğmesiyle şu klasörü seçin, sonra **Kurulumu Başlat** deyin:

```text
%APPDATA%\Godot\app_userdata\Sd-pro-27-cloud-son 1\mods\packs\gercek_dunya
```

## Kullanım

1. Oyunu açın → **Yeni Kariyer**.
2. **Veritabanını seç** ekranında **GERÇEK DÜNYA VERİTABANI** seçeneğine tıklayın.
3. Lig ve kulüp seçimine devam edin.

- Paket yalnızca **yeni kariyerlerde** görünür; mevcut kayıtlarınız değişmez.
- Seçim kariyere kaydedilir; o kariyer her açıldığında paket otomatik etkinleşir.
- Oyun açıkken kurulum yaptıysanız Ana Menü'ye dönüp yeniden **Yeni Kariyer** demeniz yeterlidir (oyunu kapatmanız gerekmez).
- Microsoft Store (Tam) 1.1.5.0 ve sonrası ile masaüstü (Windows) sürümü içindir.

## Kaldırma

Kurucuyu açıp **Kaldır** deyin. Kayıtlı oyunlarınız silinmez.

## Sorun giderme

- **Paket listede görünmüyor:** Oyun sürümünün 1.1.5.0 veya daha yeni olduğunu kontrol edin, oyunu tamamen kapatıp açın.
- **Kurucu oyunu bulamıyor:** Oyunu bir kez açıp kapatın, sonra **Yeniden Tara** deyin.
- **Kurulum yavaş:** 40 bin küçük dosya kopyalanır; hızlı bir SSD'de yaklaşık 20 saniye, yavaş disklerde birkaç dakika sürebilir.
- **Eski kayıtlar:** Paketle açılmış bir kayıt, paket kaldırılırsa standart (lisanssız) görünümle açılır.

## Teknik ayrıntılar

- Paket kimliği: `gercek_dunya` · tür: `licensed` · sürüm: `1.0` · yazar: `SD27`
- Oyun paketi `user://mods/packs/<id>/` altında arar; `pack.json` + `manifest.json` yeterlidir.
- Paket, oyunun iç adlarını gerçek adlara bağlayan `data/kod_adlari.json` dosyasını da içerir (Store sürümü için gereklidir).
- Kaynak: `licensed/` klasörü ve gerçek dünya `data/` dosyaları. Geliştirici raporları, yedekler ve `gorunum` çıktıları pakete dahil edilmemiştir.

## Yasal not

Bu paket **resmî bir lisanslı ürün değildir** ve SD27 için hazırlanmış **ücretsiz bir hayran veri paketidir**. Kulüp armaları, lig ve turnuva logoları, forma ve sponsor markaları, oyuncu / teknik heyet fotoğrafları, stadyum görselleri ve basın adları ilgili hak sahiplerine aittir. Ticari amaçla kullanılamaz. Hak sahiplerinin talebi üzerine yayından kaldırılır.

---

## English (short)

**SD27 - Real World Database** is a free fan-made mod pack for *Sporting Director 27* on Windows: real club and league names, logos, player faces, 2026-27 kits, stadium and staff photos, career histories, brands and press names.

> **Requires version 1.1.5.0 or later** of the Microsoft Store build. Older versions do not see the pack. The Demo does not support packs.

1. Start the game once and close it.
2. Download `SportingDirector27_GercekDunya_Kurucu.exe` from [Releases](../../releases/latest) and run it. It finds the Microsoft Store build by itself.
3. In game: **Yeni Kariyer** → choose **GERÇEK DÜNYA VERİTABANI** on the database screen.

Desktop build: choose `%APPDATA%\Godot\app_userdata\Sd-pro-27-cloud-son 1\mods\packs\gercek_dunya` as the target folder in the installer.

*Not an officially licensed product. Club crests, league logos, brands, photos and press names belong to their respective owners. Free, non-commercial fan content; removed upon rights holders' request.*

# SD27 - Gerçek Dünya Veritabanı (v1.0)

**Sporting Director 27 (SD27)** için ücretsiz, hayran yapımı veri paketi. Oyunun **Steam / masaüstü (Windows)** sürümüne gerçek dünya içeriğini ekler: gerçek kulüp ve lig adları, logolar, oyuncu yüzleri, 2026-27 formaları, stadyum ve teknik heyet fotoğrafları, oyuncu kariyer geçmişleri, sponsor / forma üreticisi markaları ve gerçek spor basını. Paketle birlikte gerçek dünya veritabanı dosyaları (`data/`, 402 dosya) da gelir.

> **Önemli:** Microsoft Store sürümü hayali adlarla ve lisanssız içerikle derlenir; mod paketlerini taramaz. Bu paket **yalnızca Steam / masaüstü sürümünde** çalışır.

> **İndir:** [Releases sayfasından en son sürüm](../../releases/latest)
> **Sürüm:** v1.0 · **ZIP:** 713,8 MiB (748,4 MB) · **Kurulum sonrası:** 876,7 MB, 40.732 dosya
> **SHA-256:** `9e265b179315842ed7e85eb17c656c1bb8d09b69714d3e1942a7b52ef8cd7f25`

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

## Kurulum

### En kolay yol (önerilen)

1. [Releases](../../releases/latest) sayfasından `SD27_Gercek_Dunya_Veritabani_v1.0.zip` dosyasını indirin.
2. ZIP'i bir klasöre tamamen çıkarın (sağ tık → **Tümünü ayıkla...**).
3. Klasördeki **`kur.bat`** dosyasına çift tıklayın ve **`[1]` Steam / Masaüstü sürümü** seçeneğini seçin.
4. "Kurulum tamamlandı" mesajından sonra oyunu açın.

`kur.bat` yalnızca dosya kopyalar (Robocopy); oyun dosyalarına dokunmaz. Windows SmartScreen uyarısı çıkarsa **Ek bilgi → Yine de çalıştır** deyin. İsterseniz `kur.ps1` dosyasını Not Defteri ile inceleyebilirsiniz.

### Elle kurulum

ZIP içindeki `gercek_dunya` klasörünü şu konuma kopyalayın:

| Sürüm | Hedef klasör |
|---|---|
| Steam / Masaüstü | `%APPDATA%\Godot\app_userdata\Sd-pro-27-cloud-son 1\mods\packs\` |

Sonuç şöyle olmalı:

```text
...\mods\packs\gercek_dunya\pack.json
...\mods\packs\gercek_dunya\manifest.json
...\mods\packs\gercek_dunya\clubs\...
...\mods\packs\gercek_dunya\players\...
...\mods\packs\gercek_dunya\data\...
```

`%APPDATA%` klasörünü açmak için: `Win+R` → `%APPDATA%` → Enter.

> **Microsoft Store notu:** Mağaza sürümü hayali verilerle ve lisanssız içerikle derlenir; mod paketlerini hiç taramaz. Paketi Store klasörüne kopyalamak sonucu değiştirmez. Gerçek veritabanı için Steam / masaüstü sürümünü kullanın.

## Kullanım

1. Oyunu açın → **Yeni Kariyer**.
2. **Veritabanını seç** ekranında **GERÇEK DÜNYA VERİTABANI** seçeneğine tıklayın.
3. Lig ve kulüp seçimine devam edin.

- Paket yalnızca **yeni kariyerlerde** görünür; mevcut kayıtlarınız değişmez.
- Seçim kariyere kaydedilir; o kariyer her açıldığında paket otomatik etkinleşir.
- Oyun açıkken kurulum yaptıysanız Ana Menü'ye dönüp yeniden **Yeni Kariyer** demeniz yeterlidir (oyunu kapatmanız gerekmez).
- Yalnızca **Steam / masaüstü (Windows)** sürümüyle uyumludur.

## Kaldırma

Klasördeki **`kaldir.bat`** dosyasını çalıştırın ya da `...\mods\packs\gercek_dunya` klasörünü elle silin.

## Sorun giderme

- **Paket listede görünmüyor:** Steam / masaüstü sürümünü kullandığınızdan emin olun; Microsoft Store sürümü paketleri taramaz. Doğru klasöre kurduğunuzu kontrol edin (`%APPDATA%\Godot\app_userdata\Sd-pro-27-cloud-son 1\mods\packs\gercek_dunya\pack.json`). Oyunu tamamen kapatıp açın.
- **"Paket dosyaları bulunamadı" hatası:** ZIP'i çıkarmadan içinden `kur.bat` çalıştırılmış olabilir. Önce sağ tık → **Tümünü ayıkla** ile bir klasöre çıkarın.
- **Kurulum yavaş:** 40 bin küçük dosya kopyalanır; hızlı bir SSD'de yaklaşık 20 saniye, yavaş disklerde birkaç dakika sürebilir.
- **Eski kayıtlar:** Paketle açılmış bir kayıt, paket kaldırılırsa standart (lisanssız) görünümle açılır.

## Teknik ayrıntılar

- Paket kimliği: `gercek_dunya` · tür: `licensed` · sürüm: `1.0` · yazar: `SD27`
- Oyun paketi `user://mods/packs/<id>/` altında arar; `pack.json` + `manifest.json` yeterlidir.
- ZIP içeriği: `gercek_dunya/` (40.732 dosya: medya + `data/` veritabanı) + `kur.bat`, `kaldir.bat`, `kur.ps1`, `KURULUM.txt`, `INSTALL.txt`.
- Kaynak: `licensed/` klasörü ve gerçek dünya `data/` dosyaları. Geliştirici raporları, yedekler ve `gorunum` çıktıları pakete dahil edilmemiştir.

## Yasal not

Bu paket **resmî bir lisanslı ürün değildir** ve SD27 için hazırlanmış **ücretsiz bir hayran veri paketidir**. Kulüp armaları, lig ve turnuva logoları, forma ve sponsor markaları, oyuncu / teknik heyet fotoğrafları, stadyum görselleri ve basın adları ilgili hak sahiplerine aittir. Ticari amaçla kullanılamaz. Hak sahiplerinin talebi üzerine yayından kaldırılır.

---

## English (short)

**SD27 - Real World Database (v1.0)** is a free fan-made mod pack for the **Steam / desktop (Windows)** build of *Sporting Director 27*. It adds real club and league names, logos, player faces, 2026-27 kits, stadium and staff photos, career histories, brands and real press names, and includes the full real-world database files (`data/`, 402 files).

> **Note:** The Microsoft Store build is compiled with fictional names and unlicensed content and does not scan mod packs. This pack works only with the Steam / desktop build.

1. Download the ZIP from [Releases](../../releases/latest) and extract it completely.
2. Run `kur.bat` and choose `[1]` Steam / Desktop build.
3. In game: **Yeni Kariyer** → choose **GERÇEK DÜNYA VERİTABANI** on the database screen.

Manual install: copy the `gercek_dunya` folder to `%APPDATA%\Godot\app_userdata\Sd-pro-27-cloud-son 1\mods\packs\`. Uninstall with `kaldir.bat`.

*Not an officially licensed product. Club crests, league logos, brands, photos and press names belong to their respective owners. Free, non-commercial fan content; removed upon rights holders' request.*

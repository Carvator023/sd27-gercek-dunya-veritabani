# ============================================================
#  SD27 - Gerçek Dünya Veritabanı (v1.0)
#  Kurulum / kaldırma yardımcısı  (Windows PowerShell 5.1+)
#
#  kur.bat      -> kurulum menüsü
#  kaldir.bat   -> kaldırma menüsü (bu dosyayı -Kaldir ile açar)
#
#  Yalnızca Steam / masaüstü sürümü desteklenir. Microsoft Store
#  sürümü hayali verilerle derlenir ve mod paketlerini taramaz.
#  Bu betik yalnızca dosya kopyalar / siler; oyun dosyalarına dokunmaz.
# ============================================================
param([switch]$Kaldir)

$ErrorActionPreference = 'Stop'
$PackId    = 'gercek_dunya'
$PackName  = 'Gerçek Dünya Veritabanı'
$PackVer   = '1.0'
$Src       = Join-Path $PSScriptRoot $PackId
$AppData   = $env:APPDATA

$Targets = @(
  [pscustomobject]@{ Num = '1'; Key = 'steam'; Ad = 'Steam / Masaüstü sürümü'; Sub = @('Godot', 'app_userdata', 'Sd-pro-27-cloud-son 1') }
)

function Show-Header {
  Clear-Host
  Write-Host '============================================================' -ForegroundColor DarkYellow
  $mod = 'Kurulum'
  if ($Kaldir) { $mod = 'Kaldırma' }
  Write-Host ("  SD27  |  {0}  (v{1})  -  {2}" -f $PackName, $PackVer, $mod) -ForegroundColor Yellow
  Write-Host '============================================================' -ForegroundColor DarkYellow
  Write-Host ''
}

function Get-PackDestinations {
  param([pscustomobject]$T)
  $userDir = $T.Sub -join '\'
  return @(Join-Path $AppData ($userDir + '\mods\packs\' + $PackId))
}

function Copy-Pack {
  param([string]$From, [string]$To)
  $parent = Split-Path -Parent $To
  if (-not (Test-Path -LiteralPath $parent)) {
    New-Item -ItemType Directory -Path $parent -Force | Out-Null
  }
  Write-Host ('  Kopyalanıyor: ' + $To) -ForegroundColor Gray
  Write-Host '  (paket büyük: 40 bin dosya, birkaç dakika sürebilir)' -ForegroundColor DarkGray
  & robocopy $From $To /E /NFL /NDL /NJH /NJS /NP /R:1 /W:1 /MT:8 | Out-Null
  $code = $LASTEXITCODE
  $global:LASTEXITCODE = 0
  if ($code -ge 8) { throw ("Kopyalama başarısız (robocopy kodu: {0})" -f $code) }
}

function Remove-Pack {
  param([string]$Dir)
  if (Test-Path -LiteralPath $Dir) {
    Write-Host ('  Siliniyor: ' + $Dir) -ForegroundColor Gray
    Remove-Item -LiteralPath $Dir -Recurse -Force
    return $true
  }
  return $false
}

Show-Header

# ------------------------------------------------------------
#  KALDIRMA
# ------------------------------------------------------------
if ($Kaldir) {
  Write-Host '  Bu işlem kurulu "gercek_dunya" paket klasörünü aşağıdaki konumlardan siler.'
  Write-Host '  Oyunun kendisi ve mevcut kayıtlarınız silinmez.'
  Write-Host ''
  $found = @()
  foreach ($t in $Targets) {
    foreach ($d in (Get-PackDestinations $t)) {
      if (Test-Path -LiteralPath $d) {
        $found += [pscustomobject]@{ Target = $t.Ad; Dir = $d }
      }
    }
  }
  if ($found.Count -eq 0) {
    Write-Host '  Kurulu paket bulunamadı.' -ForegroundColor Yellow
  } else {
    foreach ($f in $found) {
      Write-Host ('  - ' + $f.Target)
      Write-Host ('    ' + $f.Dir)
    }
    Write-Host ''
    $c = Read-Host '  Bu klasörler silinsin mi? (E/H)'
    if ($c -match '^[Ee]') {
      foreach ($f in $found) { [void](Remove-Pack $f.Dir) }
      Write-Host ''
      Write-Host '  Paket kaldırıldı.' -ForegroundColor Green
    } else {
      Write-Host '  İptal edildi.'
    }
  }
  Write-Host ''
  [void](Read-Host 'Kapatmak için Enter tuşuna basın')
  exit 0
}

# ------------------------------------------------------------
#  KURULUM
# ------------------------------------------------------------
Write-Host '  Bu paket SD27''nin Steam / masaüstü sürümüne gerçek kulüp ve lig'
Write-Host '  adlarını, logoları, formaları, oyuncu yüzlerini, kariyer geçmişlerini,'
Write-Host '  sponsor markalarını ve gerçek spor basınını ekler. Oyun dosyalarını'
Write-Host '  değiştirmez.'
Write-Host ''
Write-Host '  Not: Microsoft Store sürümü hayali verilerle derlenir ve mod' -ForegroundColor DarkYellow
Write-Host '  paketlerini taramaz; bu paket yalnızca Steam / masaüstü sürümünde çalışır.' -ForegroundColor DarkYellow
Write-Host ''

$pj = Join-Path $Src 'pack.json'
$mf = Join-Path $Src 'manifest.json'
if (-not ((Test-Path -LiteralPath $pj) -and (Test-Path -LiteralPath $mf))) {
  Write-Host '  HATA: Paket dosyaları bulunamadı.' -ForegroundColor Red
  Write-Host '  ZIP dosyasını önce bir klasöre tamamen çıkarın (sağ tık > Tümünü ayıkla),'
  Write-Host '  sonra o klasördeki kur.bat dosyasına çift tıklayın.'
  Write-Host ''
  [void](Read-Host 'Kapatmak için Enter tuşuna basın')
  exit 1
}

Write-Host '  Hangi sürüm için kurulsun?'
Write-Host ''
foreach ($t in $Targets) { Write-Host ('    [' + $t.Num + '] ' + $t.Ad) }
Write-Host '    [0] Çıkış'
Write-Host ''

$chosen = @()
while ($true) {
  $sel = (Read-Host '  Seçiminiz (0-1)').Trim()
  if ($sel -eq '0') { break }
  $hit = @($Targets | Where-Object { $_.Num -eq $sel })
  if ($hit.Count -gt 0) { $chosen = $hit; break }
  Write-Host '  Geçersiz seçim. 0-1 arasında bir sayı girin.' -ForegroundColor Yellow
}

if ($chosen.Count -eq 0) {
  Write-Host '  İptal edildi.'
} else {
  Write-Host ''
  $okDirs = @()
  $hata = $false
  foreach ($t in $chosen) {
    Write-Host ('  >> ' + $t.Ad) -ForegroundColor Cyan
    foreach ($d in (Get-PackDestinations $t)) {
      try {
        Copy-Pack -From $Src -To $d
        $okDirs += $d
      } catch {
        $hata = $true
        Write-Host ('  HATA: ' + $_.Exception.Message) -ForegroundColor Red
      }
    }
  }
  Write-Host ''
  if ($okDirs.Count -gt 0) {
    Write-Host '  Kurulum tamamlandı.' -ForegroundColor Green
    Write-Host ''
    Write-Host '  Oyunu açın ve şu adımları izleyin:'
    Write-Host '    1) Yeni Kariyer'
    Write-Host '    2) "Veritabanını seç" ekranında "GERÇEK DÜNYA VERİTABANI" seçeneğini seçin'
    Write-Host '    3) Ligleri ve kulübünüzü seçip kariyere başlayın'
    Write-Host ''
    Write-Host '  Not: Paket yalnızca yeni kariyerlerde geçerlidir; mevcut kayıtlarınız değişmez.'
    Write-Host '  Oyun açıkken kurduysanız Ana Menüye dönüp Yeni Kariyer demeniz yeterlidir.'
  }
  if ($hata) {
    Write-Host '  Bazı kopyalamalar başarısız oldu (yukarıdaki hata mesajlarına bakın).' -ForegroundColor Yellow
  }
}

Write-Host ''
[void](Read-Host 'Kapatmak için Enter tuşuna basın')

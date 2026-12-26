# Windows

Windows 11 ayarları: Smooth, Windows Terminal ve PowerShell profili.

| Dosya | Ne işe yarar | Nereye kopyalanır |
| --- | --- | --- |
| `smooth-config.toml` | [Smooth](https://github.com/fursonek/smooth) ayarları (görev çubuğu, Başlat, Alt+Tab) | `%LOCALAPPDATA%\Smooth\config.toml` |
| `windows-terminal.json` | Windows Terminal ayarları | `%LOCALAPPDATA%\Packages\Microsoft.WindowsTerminal_8wekyb3d8bbwe\LocalState\settings.json` |
| `Microsoft.PowerShell_profile.ps1` | Windows PowerShell 5.1 profili | `Documents\WindowsPowerShell\` |

> Aşağıdaki komutlar bu dizinde (`windows/`), PowerShell ile çalıştırılır.
> Kopyalama komutları hedefteki dosyanın üzerine yazar, gerekiyorsa önce yedek al.

## Smooth

Windows 11 için Rust ile yazılmış çubuk, Başlat menüsü ve pencere değiştirici.

- Proje: <https://github.com/fursonek/smooth>
- Sürümler: <https://github.com/fursonek/smooth/releases>
- Buradaki ayarlar **0.5.0** ile alındı.

### Defender uyarısı

`smooth.exe` imzasız. Defender 0.5.0 sürümünü `Wacatac.B!ml` adıyla işaretleyip siliyor
([#580](https://github.com/fursonek/smooth/issues/580), [#601](https://github.com/fursonek/smooth/issues/601)).
Yanlış alarm gibi görünüyor ama kesin doğrulanmış değil. Riski kabul ediyorsan istisna ekle.
Yeni sürüm imzalıysa ya da artık işaretlenmiyorsa 1. adımı atla.

### Kurulum

**1. Defender istisnası:** PowerShell'i **yönetici olarak** aç. İstisna klasöre değil, tek dosyaya eklenir:

```powershell
Add-MpPreference -ExclusionPath "$env:LOCALAPPDATA\Programs\Smooth\smooth.exe"
```

**2. İndir, doğrula, kur:** Normal PowerShell'de. Dosya doğrudan istisna eklenen yere iner,
`Downloads` klasörüne inerse Defender siler. Hash tutmazsa kurulum yapılmaz:

```powershell
$exe  = "$env:LOCALAPPDATA\Programs\Smooth\smooth.exe"
$hash = "021c7aa1c31902a1327bb6ffe1932b7f3e88d5820c7375cbc1104b5bf909d2e5"

New-Item -ItemType Directory -Force (Split-Path $exe), "$env:LOCALAPPDATA\Smooth" | Out-Null
curl.exe -L --fail -o $exe https://github.com/fursonek/smooth/releases/download/v0.5.0/smooth.exe

if ((Get-FileHash $exe).Hash -eq $hash) {
    Copy-Item .\smooth-config.toml "$env:LOCALAPPDATA\Smooth\config.toml"
    (Start-Process $exe --install -PassThru).WaitForExit()
    Start-Process $exe
} else {
    Write-Warning "Hash tutmuyor, kurulmadı."
}
```

> Başka bir sürüm kurarken linki ve hash'i değiştir. Hash, sürüm sayfasında dosyanın yanında yazar.

**3. Otomatik başlatma:** Ayar dosyasında tutulmaz. Smooth → Settings → General → **Start with Windows**.

**4. Claude limitleri (isteğe bağlı):** Smooth → Settings → AI limits → Claude Code → **Connect**.
Claude Code'un durum satırını Smooth üzerinden çalıştırır, eskisini korur.

### Ayarlar

- Çubuk sırası: bellek, işlemci, ağ, pill, uygulamalar, AI limits, GitHub, durum
- Koyu tema, çubuk altta, bir pencere üstüne gelince gizlenir
- Hava durumu: Ankara
- `start_pins` içindeki bazı yollar bu bilgisayara özel (`C:\Users\shyuuhei\...`), başka bilgisayarda düzenle
- `[feeds] github` alanında kendi GitHub kullanıcı adın olmalı

`config.toml` yalnızca açılışta okunur. Elle düzenlemeden önce Smooth'u kapat:

```powershell
& "$env:LOCALAPPDATA\Programs\Smooth\smooth.exe" --quit
notepad "$env:LOCALAPPDATA\Smooth\config.toml"
```

Güncel ayarları repoya almak için:

```powershell
Copy-Item "$env:LOCALAPPDATA\Smooth\config.toml" .\smooth-config.toml
```

> `%LOCALAPPDATA%\Smooth` klasörünün tamamını repoya **koyma**: `stash.json` pano geçmişini tutar.
> `config.toml` içindeki `[feeds] calendars` alanına gizli takvim adresi eklediysen commit etmeden önce sil.

### Kısayollar

| Kısayol | İşlem |
| --- | --- |
| `Win` | Başlat ve arama |
| `Win + A` | Hızlı ayarlar (Bluetooth kutusundaki `›` cihazları ve şarjlarını gösterir) |
| `Win + N` | Bildirimler |
| `Win + V` | Pano geçmişi |
| `Win + 1…9` | Çubuktaki uygulama |
| `Alt + Tab` | Pencereler |

### Sorun olursa

Windows görev çubuğu geri gelmezse:

```powershell
& "$env:LOCALAPPDATA\Programs\Smooth\smooth.exe" --restore
```

**Kaldırma:** Önce *Yüklü uygulamalar*'dan Smooth'u kaldır. İstisnayı **ancak ondan sonra**, yönetici
PowerShell'inde sil. Smooth kuruluyken silersen Defender programı kaldırır:

```powershell
Remove-MpPreference -ExclusionPath "$env:LOCALAPPDATA\Programs\Smooth\smooth.exe"
```

## Windows Terminal

Yazı tipi olarak [CaskaydiaCove Nerd Font](https://www.nerdfonts.com/font-downloads) kurulu olmalı.

```powershell
Copy-Item .\windows-terminal.json "$env:LOCALAPPDATA\Packages\Microsoft.WindowsTerminal_8wekyb3d8bbwe\LocalState\settings.json"
```

## PowerShell profili

Oh My Posh temasını ve Terminal-Icons modülünü yükler.

```powershell
winget install JanDeDobbeleer.OhMyPosh -s winget
Install-Module Terminal-Icons -Scope CurrentUser

New-Item -ItemType Directory -Force (Split-Path $PROFILE) | Out-Null
Copy-Item .\Microsoft.PowerShell_profile.ps1 $PROFILE
Copy-Item ..\common\mytheme.omp.json (Split-Path $PROFILE)
```

> Profildeki `ssh` fonksiyonu sunucu anahtarı kontrolünü kapatır (`StrictHostKeyChecking no`).
> Yalnızca güvendiğin ağlarda kullan ya da profilden çıkar.

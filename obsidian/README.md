# Obsidian

Notsuz, kullanıma hazır Obsidian kasası: tema, eklentiler, ayarlar, kısayollar ve örnek bir not şablonu.
Tema [AnuPpuccin](https://github.com/AnuPpuccin/AnuPpuccin) (Catppuccin Mocha, Lavender vurgu, Border düzeni).

**Gereken:** Obsidian 1.13.0 veya üstü (1.16.2 ile hazırlandı) ve Cascadia Mono NF yazı tipi.

## Kurulum

### Yeni kasa

1. `vault/` klasörünü istediğin yere kopyala ve adını değiştir. Depodaki kopyayı doğrudan açma, notların git'e karışır.

   ```bash
   # Linux / macOS
   cp -r obsidian/vault ~/Documents/kasam
   ```

   ```powershell
   # Windows
   Copy-Item -Recurse obsidian\vault "$HOME\Documents\kasam"
   ```

2. Obsidian'da **Open folder as vault** ile bu klasörü aç.
3. Eklentilere güvenip güvenmediğini sorarsa onayla. Sormazsa: **Settings → Community plugins → Exit Restricted mode**, "Re-enable installed plugins" açık kalsın.

> Aynı sayfada sonradan çıkan **Restricted mode → Turn on** düğmesi eklentileri açmaz, **kapatır**.

### Var olan kasaya yalnızca görünüm

1. Obsidian'ı kapat, kasandaki `.obsidian` klasörünü yedekle.
2. `vault/.obsidian/themes/AnuPpuccin/` ve `vault/.obsidian/plugins/obsidian-style-settings/` klasörlerini kasandaki aynı yerlere kopyala.
3. Obsidian'ı aç, **Settings → Appearance → Themes** altından AnuPpuccin'i seç.
4. **Settings → Community plugins** altından Style Settings'i etkinleştir.

## Tema

| Tema | Sürüm | Kurulum | Gereken |
| --- | --- | --- | --- |
| [AnuPpuccin](https://github.com/AnuPpuccin/AnuPpuccin) | 1.6.1 | 26.12.2026 | Obsidian 1.13.0+ |

Önceki tema [Catppuccin](https://github.com/catppuccin/obsidian) 0.4.42 idi, bu pakette yok. AnuPpuccin'in renk ve düzen ayarları [Style Settings](https://github.com/community-archive/obsidian-style-settings) eklentisiyle yapılır.

### Ayarlar

Kayıtlı oldukları yer: `vault/.obsidian/plugins/obsidian-style-settings/data.json`

| Ayar | Değer |
| --- | --- |
| Dark Theme | Catppuccin Mocha |
| Dark Theme Accent | Lavender |
| Workspace Layout variant | Border |

Elle yüklemek için **Style Settings → Import** içine yapıştır:

```json
{
  "anuppuccin-theme-settings@@anuppuccin-theme-dark": "ctp-mocha",
  "anuppuccin-theme-settings@@anuppuccin-theme-accents": "ctp-accent-lavender",
  "anuppuccin-theme-settings@@anp-layout-select": "anp-border-layout"
}
```

Dosyadaki `catppuccin-*` satırları eski Catppuccin temasından kalma, AnuPpuccin'i etkilemez.

**Yazı tipi:** Arayüz, metin ve kod için Cascadia Mono NF (`appearance.json`). Temanın GitHub görsellerine daha yakın durması için arayüz ve metinde [Rubik](https://fonts.google.com/specimen/Rubik) kullanılabilir.

**Paneller:** Sol panel kapalı. Sağda üstte takvim ve etiketler, altta outline ve bağlantılar.

## Eklentiler

| Eklenti | Sürüm | Ne için |
| --- | --- | --- |
| [Style Settings](https://github.com/community-archive/obsidian-style-settings) | 1.0.9 | Tema ayarları |
| [Calendar](https://github.com/liamcain/obsidian-calendar-plugin) | 1.5.10 | Günlük notlar için takvim |
| [Iconic](https://github.com/gfxholo/iconic) | 1.1.1 | Dosya ve klasör simgeleri |
| [Templater](https://github.com/silentvoid13/Templater) | 2.10.0 | Not şablonları |
| [Homepage](https://github.com/mirnovov/obsidian-homepage) | 4.1 | Açılışta `Homepage` notunu açar, açık notları kapatır |
| [Tag Wrangler](https://github.com/pjeby/tag-wrangler) | 0.6.4 | Etiketleri yeniden adlandırma, birleştirme |
| [Excalidraw](https://github.com/zsviczian/obsidian-excalidraw-plugin) | 2.9.2 | Çizim |
| [Linter](https://github.com/platers/obsidian-linter) | 1.28.0 | Not biçimlendirme (kaydederken otomatik çalışmaz) |
| [Callout menu](https://github.com/anareaty/callout-menu) | 1.1.0 | Callout sağ tık menüsü |
| [Callout Toggles](https://github.com/alythobani/obsidian-callout-toggles) | 1.2.1 | Callout ekleme, değiştirme |
| [Callout Copy Buttons](https://github.com/alythobani/obsidian-callout-copy-buttons) | 1.0.1 | Callout kopyalama düğmesi |
| [Multi-Column Markdown](https://github.com/ckrobinson/multi-column-markdown) | 0.9.1 | Çok sütunlu not |

Güncellemek için: **Settings → Community plugins → Check for updates**. Tema ve eklentiler kendi lisanslarına tabidir.

## Kısayollar

`Ctrl + Alt` ile birlikte (macOS: `Cmd + Option`):

| Tuş | Seçili satırlar |
| --- | --- |
| `N` | note |
| `I` | info |
| `K` | tip |
| `S` | success |
| `E` | example |
| `B` | bug |
| `D` | danger |
| `F` | failure |
| `C` | kod bloğu ekler |

## Klasörler

| Yol | İçerik |
| --- | --- |
| `Homepage.md` | Açılış sayfası |
| `01 - Works/`, `02 - Notlar/` | Notlar (boş) |
| `Categories/Example.md` | Örnek kategori sayfası, notları otomatik listeler |
| `Daily/` | Günlük notlar (`YYYY-MM-DD`), şablonsuz |
| `Attachments/` | Ekler |
| `Templates/Example Template.md` | Örnek not şablonu |
| `Templates/Bases/Example.base` | Kategori sayfasındaki tablo |

Şablondan oluşturulan not, `categories` alanı sayesinde kategori sayfasındaki tabloda görünür.
Yeni kategori için üç Example dosyasını kopyala, dosya adlarındaki ve içlerindeki `Example` yazan yerleri yeni adla değiştir.

## Şablonu güncellerken

Bu depo herkese açık. Kendi kasandan `.obsidian` kopyalarsan şu iki dosya not adlarını da taşır, önce temizle:

- `workspace.json`: son açılan dosyalar (`lastOpenFiles`) ve panellerdeki dosya yolları
- `plugins/iconic/data.json`: simge verilmiş dosyaların adları (`fileIcons`)

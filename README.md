# Dotfile

## Dizin Yapısı
| Dizin | İçerik |
| --- | --- |
| `common/` | Platformdan bağımsız genel ayarlar (alias, oh-my-posh teması, kurulum scripti) |
| `starship/` | Starship prompt ayarları — `starship.toml` genel, `garuda.toml` Garuda varyantı, `catppuccin.toml` Catppuccin teması |
| `fastfetch/` | Fastfetch ayarları (distro bağımsız) |
| `neofetch/` | Neofetch ayarları (distro bağımsız) |
| `windows/` | Windows'a özel ayarlar (Smooth, PowerShell profili, Windows Terminal) |
| `garuda-linux/` | Garuda Linux / KDE'ye özel ayarlar |
| `hyprland/` | Hyprland masaüstü ortamına özel ayarlar |
| `tmux/` | tmux yapılandırması ve tek akorlu kısayollar (fish bind taşımaları dahil) |
| `tlp/` | TLP pil/güç ayarları (ThinkPad şarj eşiği %75-80, CPU profilleri) |
| `logind/` | Kapak ve uyku ayarları (pilde kapak kapanınca uyur, prizde uyanık kalır) |
| `battery-warn/` | Pil %10 altına inince şarja takana kadar tekrarlayan bildirim ve alarm (systemd user timer) |
| `herdr/` | Herdr pencere düzeni — space → terminal ağacı olan sol menü, Cascadia fontu, Catppuccin Mocha renkleri (`install.sh` ile kurulur) |
| `docs/` | Notlar ve tek satırlık scriptler |

## Hyprland Kısayolları

`SUPER` = `$mainMod`. Vim yönleri: `H` sol, `J` aşağı, `K` yukarı, `L` sağ.

> **Not:** Kısayollar doğrudan `hyprland/config/keybinds.lua` içinde tanımlı (Serpantinum v2).
> Kurulum ve dosya yerleri için `hyprland/README.md`.

### Pencere Yönetimi
| Kısayol | İşlem |
| --- | --- |
| `SUPER + ← / → / ↓` | Pencereleri yer değiştir (swap) |
| `SUPER + ↑` | Tam ekran |
| `SUPER + CTRL + H/J/K/L` | Odağı taşı |
| `SUPER + SHIFT + H/J/K/L` | Pencereyi boyutlandır (50px adım, basılı tutulabilir) |
| `SUPER + Q` | Pencereyi kapat |
| `SUPER + TAB` | Diğer monitöre geç |
| `SUPER + ALT + ← / → / ↑ / ↓` | Odağı taşı |
| `ALT + SPACE` | Pencereyi float yap (%60, ortala) |
| `SUPER + D` | Masaüstünü göster / geri getir |
| `SUPER + sol tık sürükle` | Pencereyi taşı |
| `SUPER + sağ tık sürükle` | Pencereyi boyutlandır |

> Boyutlandırma ve odak neden ok tuşlarında değil: dahili ThinkPad klavyesinde
> `SUPER + <modifier> + sağ ok` kombinasyonu klavye matrisinde raporlanmıyor (ghosting).
> Ok tuşları bu yüzden yalnızca tek modifier ile, üçlü kombinasyonlar harf tuşlarıyla kullanılıyor.

### Çalışma Alanları
| Kısayol | İşlem |
| --- | --- |
| `SUPER + 1…4` | Çalışma alanına geç (1-4) |
| `SUPER + SHIFT + 1…4` | Pencereyi çalışma alanına taşı |
| `3 parmak yatay kaydırma` | Çalışma alanları arasında geçiş |

### Uygulamalar
| Kısayol | İşlem |
| --- | --- |
| `SUPER + T` | Terminal (kitty) |
| `SUPER + F` | Tarayıcı (zen-browser) |
| `SUPER + E` | Dosya yöneticisi (nautilus) |
| `SUPER + C` | VS Code |
| `SUPER + I` | Uygulama başlatıcı |
| `SUPER + R` | Shell'i yeniden yükle |

### Serpantinum Panelleri
| Kısayol | İşlem |
| --- | --- |
| `SUPER + M` | Müzik |
| `SUPER + B` | Sistem paneli (batarya dahil) |
| `SUPER + W` | Duvar kağıdı seçici |
| `SUPER + S` | Takvim |
| `SUPER + N` | Ağ |
| `SUPER + V` | Pano geçmişi |
| `SUPER + H` | Yardım / kılavuz |
| `SUPER + SHIFT + S` | Ayarlar |
| `SUPER + SHIFT + T` | Kılavuz (odak zamanlayıcı burada) |

### Ekran Görüntüsü
| Kısayol | İşlem |
| --- | --- |
| `Print` | Bölge seç |
| `SHIFT + Print` | Bölge seç, ardından düzenle |
| `SUPER + Print` | Tam ekran |
| `SUPER + SHIFT + Print` | Tam ekran, ardından düzenle |

### Medya ve Sistem
| Kısayol | İşlem |
| --- | --- |
| `SUPER + SPACE` | Oynat / duraklat |
| `Oynat / Duraklat` (medya tuşu) | Oynat / duraklat |
| `Ses Aç / Kıs` | Ses seviyesi (OSD ile) |
| `Ses Kapat` | Sesi sustur |
| `Mikrofon Kapat` | Mikrofonu sustur |
| `Parlaklık Aç / Kıs` | Ekran parlaklığı (OSD ile) |
| `Caps Lock` | Caps Lock durum göstergesi |
| `SUPER + L` | Ekranı kilitle |
| `Güç tuşu` | Ekranı kilitle |

### Oh My Posh terminal.conf dosyası
Kurulurken font seçme yerine geldiğinizde **Symbols Nerd Font Mon** seçmelisiniz.
Kullandığım fontlar;
- UbuntuMono Nerd Font 
- Ubuntu Nerd Font Propo Bold 12 size.

### Vim Ayarları
- Vim girinti eklentisi
````bash
git clone https://github.com/Yggdroot/indentLine.git ~/.vim/pack/vendor/start/indentLine
vim -u NONE -c "helptags  ~/.vim/pack/vendor/start/indentLine/doc" -c "q"
````
- Vim satır sayılarını gösterme
````bash
echo ':set number' >> ~/.vim/vimrc
````


## IP Adresli PS1
````bash
echo 'export PS1="\[\e[38;5;48m\]\u\[\e[m\]\[\e[38;5;141m\]@\[\e[38;5;206m\]\h\[\e[38;5;203m\][\$(hostname -I | awk '\''{print \$1}'\'')]\[\e[m\]\[\e[38;5;215m\] \w\[\e[38;5;141m\] > \[\e[m\]"' >> ~/.bashrc
````
## Zen Browser Copy Paste Ayarı

```bash
1. Elle (about:config):
1. Normal Zen'de adres çubuğuna about:config yazın, uyarıyı kabul edin.
2. dom.events.testing.asyncClipboard arayın ve değerini true yapın. Değeri değiştirmek için çift tıklamanız yeterli.
3. Zen'i kapatıp açın.
```

## vscode eklentileir
```bash
- Theme
birdlinux.catppuccin-dark-theme

- ICON
thang-nm.flow-icons

- TOOLS
includable.file-duplicate
firejump.frame-indent-rainbow
mhutchie.git-graph
bierner.markdown-preview-github-style
maciejdems.add-to-gitignore

- TODO
fabiospampinato.vscode-todo-plus
wayou.vscode-todo-highlight

```

## vscode settings
```bash
.vscode
 - settings.json
```
```bash
{
  // todo.md is a Todo+ file; the extension does not claim *.md by itself.
  "files.associations": {
    "todo.md": "todo"
  },
  // Dates the extension writes match the ones the repo already uses.
  "todo.timekeeping.started.format": "YYYY-MM-DD HH:mm",
  "todo.timekeeping.finished.format": "YYYY-MM-DD"
}

```
## Todo+ Kullanım Notları
```bash

| Kısayol            | İşlem                                |
| ------------------ | ------------------------------------ |
| `:`                | Todo başlık oluşturur                |
| `Ctrl + Enter`     | Todo checkbox oluştur                |
| `Alt + Enter`      | Todo checkbox oluştur                |
| `Alt + D`          | Todo'yu tamamlandı olarak işaretle   |
| `Alt + C`          | Todo'yu iptal edildi olarak işaretle |
| `Alt + S`          | Todo'yu başlat                       |
```

## Claude Code Hazır Komutlar

Plugin değil, Claude Code ile gelir. Kurulum yok, kaldırılamaz, Claude Code ile güncellenir.

| Komut | Ne zaman | Ne yapar |
| --- | --- | --- |
| `/init` | Projede ilk kez Claude açınca | Repoyu tarar, CLAUDE.md oluşturur (build/test komutları, yapı) |
| `/simplify` | Kod yazdıktan sonra | Değişen kodu (git diff) sadeleştirir, düzeltmeyi dosyaya uygular. Bug aramaz |
| `/code-review` | Commit/PR öncesi | Değişen kodda bug arar. `/code-review high`, `/code-review 42` (PR no), `--fix` ile düzeltir |
| `/security-review` | Commit/PR öncesi | Değişen kodda güvenlik açığı arar (injection, secret, yetki) |
| `/loop`, `/schedule` | Tekrarlı iş | `/loop 5m <komut>` oturum içinde, `/schedule` bulutta zamanlı |

Sıra: kodu yaz → `/simplify` → `/code-review` → `/security-review` → `/commit`

> `/simplify` dosyaları değiştirir, öncesinde commit at ki `git diff` ile görüp geri alabilesin.

## RuleForge

[RuleForge](https://github.com/murat-akpinar/RuleForge): Yeni projeye Claude Code ile başlarken kopyaladığım şablon. İş akışı, güvenlik ve test kuralları, hook'lar ve ajanlar içinde gelir; bu yüzden aşağıdaki plugin listesi kısa.

```bash
git clone https://github.com/murat-akpinar/RuleForge.git
mkdir -p ~/yeni-projem && cp -r RuleForge/template/. ~/yeni-projem/
cd ~/yeni-projem && claude
```

## Claude Code Plugin Listesi

Bu PC'de kurulu olanların birebir listesi (2026-12-29); tek istisna `caveman`, henüz kurulu değil.

Kurulu ama kapalı: `gopls-lsp`, `commit-commands`. Açmak için `claude plugin enable <isim>@<marketplace>`.

| Ad | Tür | İşlem | Öncelik |
| --- | --- | --- | --- |
| `rust-analyzer-lsp` | plugin | Rust hataları ve tipleri Claude'a görünür | Şart |
| `gopls-lsp` | plugin | Go dil sunucusu (imaj taramaz) | Şart |
| `commit-commands` | plugin | `/commit`, `/commit-push-pr`, `/clean_gone` | Şart |
| `claude-security` | plugin | Tüm repo güvenlik taraması | Şart |
| `security-guidance` | plugin | Kod yazarken güvenlik uyarısı (hook) | Şart |
| `security-audit` | skill | Güvenlik sorularına rehberlik, istenirse tam audit/pentest raporu (`~/.claude/skills`) | Duruma göre |
| `pano` | mod (kendi yazdığım) | Prompt üstünde arka plan görevleri; kube context, push bekleyen commit, disk, `target/` ve core dump uyarısı (`~/.claude/skills/pano`) | Faydalı |
| `ponytail` | plugin | Over-engineering freni | Faydalı |
| `caveman` | plugin | Kısa cevap, token tasarrufu; kodu değil konuşmayı etkiler. "normal mode" ponytail'i de kapatır (**kurulu değil**) | Duruma göre |
| `superpowers` | plugin | Beyin fırtınası → plan → uygulama akışı, TDD ve hata ayıklama disiplini | Duruma göre |
| `feature-dev` | plugin | Büyük, çok dosyalı özellik geliştirme | Duruma göre |
| `mattpocock-skills` | plugin | tdd, diagnosing-bugs, grilling | Duruma göre |

### Kurulum
```bash
# Resmi marketplace (claude-plugins-official, varsayılan ekli)
for p in rust-analyzer-lsp gopls-lsp commit-commands claude-security \
         security-guidance feature-dev mattpocock-skills; do
  claude plugin install $p@claude-plugins-official
done

# Üçüncü parti (GitHub marketplace)
claude plugin marketplace add DietrichGebert/ponytail
claude plugin install ponytail@ponytail

# İsteğe bağlı, bu PC'de kurulu değil
# claude plugin marketplace add JuliusBrussee/caveman
# claude plugin install caveman@caveman

# Anthropic Directory (Claude Code ile gelir, marketplace eklemek gerekmez)
claude plugin install superpowers@anthropic-plugin-directory

# LSP plugin'leri sadece köprü, asıl binary'ler ayrıca lazım
sudo pacman -S rust-analyzer gopls

# claude-security ayarı (Claude Code içinde)
# /plugin configure claude-security@claude-plugins-official
```
Kurduktan sonra Claude Code içinde `/reload-plugins`.

```bash
claude plugin list                                  # kurulu olanlar
claude plugin uninstall <isim>@<marketplace>        # kaldır
claude plugin disable <isim>@<marketplace>          # silmeden kapat
```

### claude.ai'dan eşitlenen skill'ler

Elle kurulmaz, claude.ai hesabından `~/.claude/skills/synced` altına kendiliğinden gelir:
`docs`, `docx`, `pdf`, `pptx`, `xlsx`, `google-workspace`, `deep-research`, `skill-creator`, `morning`, `import-memory`, `built-in-browser`, `chrome-browser`, `computer-use`, `android-widget-builder`, `iphone-widget-builder`

### İleride bakılacak (kurulu değil)

- [skills.sh](https://www.skills.sh/): Vercel'in skill dizini ve sıralaması. Kurulum: `npx skills add <owner/repo>`
- `find-skills`: Yapılacak işi anlatırsın, skills.sh'de uygun skill'i bulur ve kurar
  ([rehber](https://guides.yasinarsal.com/skill-bulan-skill-find-skills-kurulum-rehberi)). Node 22.20 veya üstü gerekir.
  ```bash
  npx skills add vercel-labs/skills --skill find-skills -g -a claude-code
  ```
  Üçüncü parti skill'i kurmadan önce `SKILL.md` dosyasını oku. Kurulum sayısının yüksek olması güvenilir olduğunu göstermez.


> **Not:** Claude Code CachyOS reposundan (pacman) kuruluysa `claude update` çalışmaz,
> wrapper `DISABLE_UPDATES=1` set ediyor. Güncelleme `sudo pacman -Syu` ile gelir.

# Hyprland + Serpantinum v2

Shell: https://github.com/ilyamiro/serpantinum (v2.5.4). Hyprland 0.57+ Lua config.

## Kurulum

```bash
bash -c "$(curl -fsSL https://raw.githubusercontent.com/ilyamiro/serpantinum/master/install/install.sh)"
```

Installer menüsünde: **SDDM kapalı**, **Replace display manager kapalı**.
Güncellemek için installer'ı tekrar çalıştırıp **update** seç: `~/.config/hypr`, kitty ve
`settings.json` dosyalarına dokunmaz. **Reinstall** ise `~/.config/hypr` ve `~/.config/kitty/kitty.conf`
dosyalarının üzerine yazar (hypr yedeklenir, kitty yedeklenmez).

## Dosyaların yeri

| Repo | Sistem |
| --- | --- |
| `hyprland.lua`, `config/*.lua` | `~/.config/hypr/` |
| `scripts/*.sh` | `~/.local/share/hypr-scripts/` |
| `kitty/*` | `~/.config/kitty/` |
| `serpantinum/settings.json` | `~/.config/serpantinum/settings.json` |

```bash
cp hyprland.lua ~/.config/hypr/ && cp config/*.lua ~/.config/hypr/config/
mkdir -p ~/.local/share/hypr-scripts && cp scripts/*.sh ~/.local/share/hypr-scripts/
cp kitty/* ~/.config/kitty/
cp serpantinum/settings.json ~/.config/serpantinum/settings.json
serpantinum set theme app kitty off   # kitty catppuccin kalsın, shell renkleri ezmesin
```

## Notlar

- `settings.json` içindeki `display.monitors.<ad>.enabled` ekranı değil, o ekrandaki
  **mavi ışık filtresini** açar/kapatır.
- `general.location` repo'da yok; shell ilk açılışta konumu kendisi bulur.
- Workspace sayısı 4: `bar.workspaceCount` ve `config/keybinds.lua` içindeki `for i = 1, 4`.

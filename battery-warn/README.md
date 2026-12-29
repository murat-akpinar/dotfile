# battery-warn — düşük pil uyarısı

Pil %10 veya altındaysa ve şarj olmuyorsa, fişe takılana kadar 2 dakikada bir
kritik bildirim gösterir ve alarm çalar. Kritik seviyede gittiği için
Serpantinum'da Rahatsız Etme açıkken de görünür.

## Kurulum

```bash
install -Dm755 battery-warn ~/.local/bin/battery-warn
install -Dm644 -t ~/.config/systemd/user battery-warn.service battery-warn.timer
systemctl --user daemon-reload
systemctl --user enable --now battery-warn.timer
```

Eşik: script içindeki `LIMIT` (varsayılan 10). Pil yolu: `BAT` (varsayılan `BAT0`).

## Kapatma

```bash
systemctl --user disable --now battery-warn.timer
```

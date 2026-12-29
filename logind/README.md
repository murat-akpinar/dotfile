# logind — kapak ve uyku ayarları

| Durum | Davranış |
| --- | --- |
| Pilde, kapak kapalı | Uyur |
| Prizde, kapak kapalı | Uyanık kalır |
| Kapak açık | Kendiliğinden uyumaz |

Çantaya koyarken önce fişi çek, sonra kapağı kapat.

## Kurulum

```bash
sudo systemctl unmask sleep.target suspend.target   # maskeliyse laptop hiç uyumaz
sudo install -Dm644 lid.conf /etc/systemd/logind.conf.d/lid.conf
sudo systemctl reload systemd-logind
```

Boşta kalınca uyutma Serpantinum'da kapalı: `hyprland/serpantinum/settings.json`
içinde `idle.actions.suspend.enabled = false`.

## Kontrol

```bash
systemctl is-enabled sleep.target suspend.target               # "masked" olmamalı
grep . /sys/power/suspend_stats/{success,fail,last_hw_sleep}   # uyandıktan sonra: last_hw_sleep > 0
```

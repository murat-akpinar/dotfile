# TLP — pil ve güç ayarları

ThinkPad E14 Gen 4 (21E4, i5-1235U), CachyOS.

## Kurulum

```bash
sudo pacman -S tlp tlp-rdw
sudo systemctl mask power-profiles-daemon   # TLP ile çakışır
sudo systemctl enable --now tlp NetworkManager-dispatcher
sudo cp 01-custom.conf /etc/tlp.d/
sudo tlp start
```

## Ayarlar (`01-custom.conf`)

| | Prizde | Pilde |
| --- | --- | --- |
| CPU enerji politikası | `balance_performance` | `balance_power` |
| Turbo boost | açık | kapalı |
| Platform profili | `performance` | `low-power` |

**Şarj eşiği:** pil %80'de şarjı durdurur, %75'in altına inince yeniden başlar.
Prizdeyken "Not charging" görünmesi normal; laptop adaptörden çalışır, pil yıpranmaz.

## Komutlar

```bash
sudo tlp fullcharge        # bir kereliğine %100 (yeniden başlatınca eşik geri gelir)
sudo tlp-stat -b           # pil durumu ve eşikler
cat /sys/class/power_supply/BAT0/charge_control_end_threshold
```

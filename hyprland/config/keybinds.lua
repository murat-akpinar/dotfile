-- Kendi kısayolların (eski config/keybindings.conf), Serpantinum v2 için çevrildi.
-- Reinstall'dan sonra şuraya kopyala: ~/.config/hypr/config/keybinds.lua
local mainMod = _G.mainMod or "SUPER"
local terminal = _G.terminal or "kitty"
local S = os.getenv("HOME") .. "/.local/share/hypr-scripts/"

local function qs(target) return hl.dsp.exec_cmd("serpantinum msg toggle " .. target) end

-- Çekirdek
hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Pencere
hl.bind("ALT + SPACE", hl.dsp.exec_cmd(S .. "toggle_float.sh"))
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + up", hl.dsp.window.fullscreen())
hl.bind(mainMod .. " + left", hl.dsp.window.swap({ direction = "l" }))
hl.bind(mainMod .. " + right", hl.dsp.window.swap({ direction = "r" }))
hl.bind(mainMod .. " + down", hl.dsp.window.swap({ direction = "d" }))

hl.bind(mainMod .. " + SHIFT_L + H", hl.dsp.window.resize({ x = -50, y = 0, relative = true }), { repeating = true })
hl.bind(mainMod .. " + SHIFT_L + L", hl.dsp.window.resize({ x = 50, y = 0, relative = true }), { repeating = true })
hl.bind(mainMod .. " + SHIFT_L + K", hl.dsp.window.resize({ x = 0, y = -50, relative = true }), { repeating = true })
hl.bind(mainMod .. " + SHIFT_L + J", hl.dsp.window.resize({ x = 0, y = 50, relative = true }), { repeating = true })

for key, dir in pairs({ H = "l", L = "r", K = "u", J = "d" }) do
  hl.bind(mainMod .. " + CTRL + " .. key, hl.dsp.focus({ direction = dir }))
end
for key, dir in pairs({ left = "l", right = "r", up = "u", down = "d" }) do
  hl.bind(mainMod .. " + ALT + " .. key, hl.dsp.focus({ direction = dir }))
end

hl.bind(mainMod .. " + TAB", hl.dsp.exec_cmd(S .. "focus_next_monitor.sh"))
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd(S .. "show_desktop.sh"))

-- Uygulamalar
hl.bind(mainMod .. " + T", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + F", hl.dsp.exec_cmd("zen-browser"))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd("nautilus"))
hl.bind(mainMod .. " + C", hl.dsp.exec_cmd("code"))

-- Shell panelleri (qs_manager.sh -> serpantinum msg)
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd("serpantinum reload"))
hl.bind(mainMod .. " + I", qs("launcher"))        -- eski: applauncher
hl.bind(mainMod .. " + SHIFT_L + S", qs("settings"))
hl.bind(mainMod .. " + B", qs("system"))          -- eski: battery (v2'de system paneli)
hl.bind(mainMod .. " + W", qs("wallpaper"))
hl.bind(mainMod .. " + S", qs("calendar"))
hl.bind(mainMod .. " + N", qs("network"))
hl.bind(mainMod .. " + SHIFT_L + T", qs("guide"))  -- eski: focustime (v2'de guide içinde wellbeing)
hl.bind(mainMod .. " + V", qs("clipboard"))
hl.bind(mainMod .. " + H", qs("guide"))
hl.bind(mainMod .. " + M", qs("music"))
-- SUPER+P (movies): v2'de karşılığı yok, atlandı.

-- Workspace'ler
for i = 1, 4 do
  local ws, key = tostring(i), tostring(i % 10)
  hl.bind(mainMod .. " + " .. key, hl.dsp.exec_cmd("serpantinum msg workspace " .. ws))
  hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.exec_cmd("serpantinum msg workspace " .. ws .. " move"))
end

-- Ekran görüntüsü / kilit
hl.bind("Print", hl.dsp.exec_cmd("serpantinum screenshot"), { locked = true })
hl.bind("SHIFT_L + Print", hl.dsp.exec_cmd("serpantinum screenshot --edit"), { locked = true })
hl.bind(mainMod .. " + Print", hl.dsp.exec_cmd("serpantinum screenshot --full"), { locked = true })
hl.bind(mainMod .. " + SHIFT_L + Print", hl.dsp.exec_cmd("serpantinum screenshot --full --edit"), { locked = true })
hl.bind("XF86PowerOff", hl.dsp.exec_cmd("serpantinum lock"), { locked = true })
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd("serpantinum lock"), { repeating = true, locked = true })

-- Medya / ses / parlaklık
hl.bind(mainMod .. " + SPACE", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("serpantinum volume mic-toggle"), { locked = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("serpantinum volume mute-toggle"), { locked = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("serpantinum volume lower"), { repeating = true, locked = true })
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("serpantinum volume raise"), { repeating = true, locked = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("serpantinum brightness lower"), { locked = true })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("serpantinum brightness raise"), { locked = true })
hl.bind("Caps_Lock", hl.dsp.exec_cmd("sleep 0.1 && swayosd-client --caps-lock"), { locked = true })

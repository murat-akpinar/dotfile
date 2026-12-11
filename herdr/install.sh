#!/usr/bin/env bash
# Builds the Herdr "murat" layout from scratch: Command Center mods + bettr-spaces sidebar + fonts.
# Safe to re-run; it never clobbers settings or keys you already use.
#
#   sh herdr/install.sh                      install or update
#   HERDR_SRC=~/src sh herdr/install.sh      put the upstream clones somewhere else
set -eu

APP="${HERDR_APP_HOME:-$HOME/.config/herdr-app}"
SRC="${HERDR_SRC:-$HOME/.cache/herdr-setup}"
HERE="$(cd "$(dirname "$0")" && pwd)"

for c in herdr-app node git python3; do
  command -v "$c" >/dev/null || { echo "missing: $c"; exit 1; }
done
[ -d "$APP" ] || { echo "no Herdr app folder at $APP (run Herdr once first)"; exit 1; }

mkdir -p "$SRC"
pull() { # pull <url> <dir>
  if [ -d "$2/.git" ]; then git -C "$2" pull --ff-only -q || echo "  warning: could not update $2, using the copy on disk"
  else git clone --depth 1 -q "$1" "$2"; fi
}

echo "1/5 Command Center mods"
pull https://github.com/digitaltracer/herdr-plugins.git "$SRC/herdr-plugins"
# Its own installer: writes the cc-* mods and the command-center layout. NOT --hooks, which
# adds a global Stop hook to ~/.claude/CLAUDE.md and settings.json and bills a run per turn.
( cd "$SRC/herdr-plugins" && node install.mjs >/dev/null ) || { echo "  install.mjs failed"; exit 1; }

echo "2/5 bettr-spaces sidebar"
pull https://github.com/dissimulate/bettr.git "$SRC/bettr"
rm -rf "$APP/mods/bettr-spaces"
cp -r "$SRC/bettr/mods/bettr-spaces" "$APP/mods/bettr-spaces"

echo "3/5 bettr-spaces patches"
python3 - "$APP" <<'PY'
import sys, pathlib
f = pathlib.Path(sys.argv[1]) / "mods" / "bettr-spaces" / "main.js"
s = f.read_text()
# 1) Show plain terminals too, not just agents. The toggle's UI lives in bettr-chrome, not installed here.
a_old = 'const plain = shared("bettr.plainTabs") !== true ? [] :'
a_new = 'const plain = shared("bettr.plainTabs") === false ? [] :'
# 2) With one machine the "This computer" header is skipped, and the new-space (+) button goes with it.
b_old = '    if (!remote.length) return loading(null) && !rows.length ? [loadingRow(null)] : rows.flatMap(draw);\n'
done = []
for name, old, new in (("plainTabs", a_old, a_new), ("machine header", b_old, "")):
    if new and new in s or (not new and old not in s):
        done.append(f"{name}: already applied"); continue
    if s.count(old) != 1:
        sys.exit(f"  PATCH DID NOT APPLY ({name}): bettr-spaces has changed upstream, look by hand")
    s = s.replace(old, new); done.append(f"{name}: applied")
f.write_text(s)
print("   " + " | ".join(done))
PY
herdr-app check "$APP/mods/bettr-spaces" >/dev/null || { echo "  the mod did not load"; exit 1; }

echo "4/5 layout, theme, fonts and keys"
cp "$HERE/layouts/murat.json" "$APP/layouts/murat.json"
mkdir -p "$APP/themes" && cp "$HERE/themes/catppuccin-mocha.json" "$APP/themes/"
python3 - "$APP" <<'PY'
import sys, json, pathlib
app = pathlib.Path(sys.argv[1])

FONT = "CaskaydiaMono Nerd Font Mono"   # not installed? Herdr falls back to its own default
f = app / "settings.json"
d = json.loads(f.read_text()) if f.exists() else {}
d.update({"font": FONT, "ui_font": FONT, "theme": "catppuccin-mocha"})
f.write_text(json.dumps(d, indent=2, ensure_ascii=False) + "\n")

# cmd-* only works on macOS; these are the Linux/Windows equivalents. A key you already use is left alone.
f = app / "keys.json"
d = json.loads(f.read_text()) if f.exists() else {}
g = d.setdefault("global", {})
for key, act in {"ctrl-alt-i": "cc-tabs.inbox", "ctrl-alt-l": "cc-tabs.linear", "ctrl-alt-t": "cc-tabs.tasks",
                 "ctrl-alt-1": "cc-tabs.terminals", "ctrl-alt-2": "cc-tabs.board"}.items():
    if key in g and g[key] != act: print(f"   keys.json: {key} is already {g[key]}, left it")
    else: g[key] = act
f.write_text(json.dumps(d, indent=2, ensure_ascii=False) + "\n")
PY

echo "5/5 switching to the layout"
herdr-app do layout.switch '{"name":"main"}' >/dev/null 2>&1 || true
herdr-app do layout.switch '{"name":"murat"}'
echo "done."

# Herdr — the "murat" layout

A [Herdr](https://herdr.dev) window layout whose sidebar is one tree of
machine → space → that space's terminals, with everything set in Cascadia Nerd Font Mono and the Catppuccin Mocha colours (`themes/catppuccin-mocha.json`).

## What this is made of

Nothing here is a from-scratch layout. It is one upstream layout with its sidebar swapped
for a mod taken from a second project, plus two patches of our own.

| Piece | Where it comes from | State |
| --- | --- | --- |
| `command-center` layout | [digitaltracer/herdr-plugins](https://github.com/digitaltracer/herdr-plugins) (MIT) | base; everything but the sidebar kept as shipped |
| `cc-*` mods (11) | same | unmodified, installed by that repo's own `install.mjs` |
| `bettr-spaces` mod | [dissimulate/bettr](https://github.com/dissimulate/bettr) (no licence) | fetched at install time, **two local patches** |
| `spaces`, `agents`, `cc-usage` | Herdr / herdr-plugins | **dropped** from the sidebar |
| `workspace-chrome`, `files`, `changes`, `pane` | Herdr built-ins | used as the layout already did |
| `layouts/murat.json` | this repo | the merged result |

`bettr-spaces` is itself a fork of Herdr's own `spaces` mod (`cloned_from: spaces 0.1.12`),
so the sidebar is a Herdr mod either way — bettr's version is the one that nests terminals
under their space. Herdr's stock `spaces` cannot: *"Agent state lives in the agents list, not here."*

### What we edited in the layout

Only the sidebar column. The tab bar, the Terminals/Board stack, the right-hand panel
(Inbox · Linear · Tasks · Files · Changes) and the status bar are command-center's, untouched.

```
command-center (upstream)          murat (here)
  sidebar                            sidebar
    brand        workspace-chrome      brand          workspace-chrome
    sidebar-lists                      bettr-spaces   bettr-spaces
      spaces     spaces                sidebar-footer workspace-chrome
      agents     agents
    usage        cc-usage
    sidebar-footer workspace-chrome
```

Three blocks became one: the separate Spaces and Agents lists are what `bettr-spaces` merges
into a single tree, and `cc-usage` was dropped because it reads Claude Code's login from the
macOS Keychain and cannot work anywhere else.

It is saved as a personal layout named `murat` rather than as an edit to `command-center`,
because herdr-plugins' `install.mjs` rewrites `command-center.json` on every run and would
undo the swap. `murat.json` is never touched by it.

### The two bettr-spaces patches

The mod is fetched and patched at install time, not vendored here: bettr ships no licence,
so redistributing its code in this repo would not be right.

| Patch | Why |
| --- | --- |
| `bettr.plainTabs` defaults on | Off, it hides terminals that have no agent, so spaces with a plain shell look empty. The toggle's UI lives in `bettr-chrome`, which this layout does not install |
| Draw the machine header with one machine | Upstream returns early when there are no remote machines, and the header carries the **new-space (+) button** — so with a single machine that button disappears. bettr's own preview has two machines, which is why it is not visible there |

If bettr changes upstream and a patch no longer matches, `install.sh` stops with an error
instead of installing a half-patched mod.

## Install

```sh
sh herdr/install.sh
```

Safe to re-run. Upstream repos are cloned into `~/.cache/herdr-setup` (`HERDR_SRC` to change).
Needs `herdr-app`, `node`, `git`, `python3`. The font is `CaskaydiaMono Nerd Font Mono`;
without it Herdr falls back to its own default and the layout still works.

| Step | What it does |
| --- | --- |
| 1 | Fetch herdr-plugins, run its `install.mjs` → `cc-*` mods + `command-center` layout |
| 2 | Fetch bettr, take **only** `mods/bettr-spaces` |
| 3 | Apply the two patches, then `herdr-app check` the mod |
| 4 | Install `layouts/murat.json` and `themes/catppuccin-mocha.json`, set `font`/`ui_font`/`theme`, add the `ctrl-alt-*` keys |
| 5 | Switch to the `murat` layout |

Step 1 deliberately does not pass `--hooks`: that adds a global Stop hook to `~/.claude/CLAUDE.md`
and `~/.claude/settings.json` which bills a model run after every turn that edits a file.

## Keys

The upstream installer binds `cmd-*`, which only exists on macOS. These are the equivalents:

| Key | Action |
| --- | --- |
| `Ctrl+Alt+1` / `Ctrl+Alt+2` | Terminals / Board |
| `Ctrl+Alt+I` | Inbox |
| `Ctrl+Alt+L` | Linear |
| `Ctrl+Alt+T` | Tasks |

## Known gaps off macOS

Command Center targets macOS. On Linux:

- **GitHub panels** need `gh` (`sudo apt install gh && gh auth login`). Without it the status bar
  shows a red line; to silence it instead, set `github.enabled = false` in
  `~/.config/herdr-app/command-center.json`.
- **Usage bars** (`cc-usage`) read the macOS Keychain — already dropped from this sidebar.
- **Standup's Copy button** shells out to `pbcopy`. On X11: install `xclip` and put a
  `~/.local/bin/pbcopy` script containing `exec xclip -selection clipboard`.
- **Linear and Slack** go through claude.ai connectors and bill a model run on a schedule.
  Linear is off here (`linear.enabled = false`); Slack and the standup draft ship off.

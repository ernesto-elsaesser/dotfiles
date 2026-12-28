# Files

- [RULES.md](RULES.md) contains general instructions for coding agents
- [bashrc](bashrc) should be sourced from `~/.bashrc`
- [vimrc](vimrc) is loaded via the `vim` aliases in bashrc
- [keymap/](keymap/) contains scripts to remap keyboard and mouse buttons

The vim config contains mappings for German umlaut keys, and thus works best with German keyboards.

## Terminal Setup

Clone the repository into the `HOME` folder and run:

```bash
echo "source $HOME/dotfiles/bashrc" >> $HOME/.bashrc
```

On Windows, install Git for Windows and add Windows Terminal profile:

```
"C:\Program Files\Git\bin\bash.exe" -i -l
```

If not started as login shell, the default profile isn't loaded,
resulting in missing locale and other issues.

## Coding Agents

Use `\ + Enter` or `Ctrl + J` for line breaks.

Scrolling usually works with mouse or `PageUp` / `PageDown`. In vim `Ctrl+W N`
should work.

### Antigravity

```bash
curl -fsSL https://antigravity.google/cli/install.sh | bash
ln -s $HOME/dotfiles/RULES.md $HOME/.gemini/GEMINI.md
```

### Copilot

```bash
curl -fsSL https://gh.io/copilot-install | bash
ln -s $HOME/dotfiles/RULES.md $HOME/.copilot/copilot-instructions.md
```

### Pi

```bash
curl -fsSL https://pi.dev/install.sh | sh
ln -s $HOME/dotfiles/RULES.md $HOME/.pi/agent/AGENTS.md
```

## Key Mapping

### Caps Lock As Ctrl

Map the CapsLock key to Control in different operating systems.

#### Mac

Configure via "Settings > Keyboard > Keyboard Shortcuts ... > Modifier Keys".

#### Windows

Install [caps-to-ctrl.reg](keymap/caps-to-ctrl.reg) to remap scancodes via Registry.
A full restart is required for the mapping to take effect.

### No Dead Keys

Remap "dead" accent keys (waiting for second keystroke) to directly output the accent itself.

#### Mac

Copy [German - Standard Alive.bundle](<keymap/German - Standard Alive.bundle>)
to `~/Library/Keyboard Layouts` and select via "Settings > Keyboard > Text Input > Input Sources > Edit ...".

- "German" is a legacy layout kept for backwards compatibility. Different `Option` shortcuts for special chars (@, €, |, ~, etc.)
- "German - Standard" is the official, modern, DIN-compliant layout. Matches physical keyboard keys.
- "German - Standard Alive" is a copy of "German - Standard" with accents as direct keys (not dead)

#### Windows

Download and extract [Deutsch-ohne-Tottasten](https://github.com/RAnders00/Deutsch-ohne-Tottasten/releases/tag/v1.1).
Use `python3 -m zipfile -e Deutsch-ohne-Tottasten-1.1.zip extracted` of Windows
Explorer fails to extract the archive.

Alternatively, [mappings.ahk](keymap/mappings.ahk) is an AutoHotkey script that
with mappings for ´ and \`. It also re-maps the mouse side buttons:

- Side Button 1 (Mouse 4): Enter
- Side Button 2 (Mouse 5): Backspace


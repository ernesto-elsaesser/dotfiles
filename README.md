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

#### Linux

In KDE Plasma, enable "Caps Lock as Ctrl" under Settings > Keyboard > Key Bindings > Configure keyboard options.

Otherwise copy [caps-to-ctrl.conf](keymap/caps-to-ctrl.conf) into `/etc/X11/xorg.conf.d/`:

```bash
sudo cp keymap/caps-to-ctrl.conf /etc/X11/xorg.conf.d/99-caps-to-ctrl.conf
```

When working in the console (TTY), load [caps-to-ctrl.map](keymap/caps-to-ctrl.map)
via `loadkeys` to patch the current keymap:

```bash
loadkeys keymap/caps-to-ctrl.map
```

### Dead Keys

Convert "dead" accent keys (waiting for second keystroke) to directly output the accent itself.

#### Mac

Copy [German - Standard Alive.bundle](<keymap/German - Standard Alive.bundle>) to `~/Library/Keyboard Layouts`
and select via "Settings > Keyboard > Text Input > Input Sources > Edit ...".

- "German" is a legacy layout kept for backwards compatibility. Different `Option` shortcuts for special chars (@, €, |, ~, etc.)
- "German - Standard" is the official, modern, DIN-compliant layout. Matches physical keyboard keys.
- "German - Standard Alive" is a copy of "German - Standard" with accents as direct keys (not dead)

#### Windows

[mappings.ahk](keymap/mappings.ahk) is an AutoHotkey script that contains the mappings.

It also re-maps the mouse side buttons:

- Side Button 1 (Mouse 4): Enter
- Side Button 2 (Mouse 5): Backspace


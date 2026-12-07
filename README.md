# Files

- [RULES.md](RULES.md) contains general instructions for coding agents
- [bashrc](bashrc) should be sourced from `~/.bashrc`
- [vimrc](vimrc) is loaded via the `vim` aliases in bashrc
- [leader.vim](leader.vim) with additional leader mappings is sourced by `vimrc`
- [keymap/](keymap/) contains scripts to remap keyboard and mouse buttons

The vim config contain mappings for German umlaut keys, and thus works best with German keyboards.

## Bash Hook

Clone the repository into the `HOME` folder and run:

```bash
echo "source $HOME/dotfiles/bashrc" >> $HOME/.bashrc
```

## Coding Agent

Install e.g. Antigravity CLI:

```bash
curl -fsSL https://antigravity.google/cli/install.sh | bash
```

Link `RULES.md`:

```bash
ln -s $HOME/dotfiles/RULES.md $HOME/.gemini/GEMINI.md
ln -s $HOME/dotfiles/RULES.md $HOME/.copilot/copilot-instructions.md
ln -s $HOME/dotfiles/RULES.md $HOME/.claude/CLAUDE.md
ln -s $HOME/dotfiles/RULES.md $HOME/.pi/agent/AGENTS.md
```

Type `\` + `Enter` for line breaks.

In Anitgravity, the scrollback buffer works as expected (Ctrl+W N).

## Key Mapping

### Caps Lock As Ctrl

Map the CapsLock key to Control in different operating systems.

#### Mac

Configure via "Settings > Keyboard > Keyboard Shortcuts ... > Modifier Keys".

#### Windows

Install [caps-to-ctrl.reg](keymap/caps-to-ctrl.reg) to remap scancodes via Registry.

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

#### Windows

[mappings.ahk](keymap/mappings.ahk) is an AutoHotkey script that contains the mappings.

It also re-maps the mouse side buttons:

- Side Button 1 (Mouse 4): Enter
- Side Button 2 (Mouse 5): Backspace


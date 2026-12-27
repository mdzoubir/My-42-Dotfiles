# Dotfiles: Neovim, Kitty, tmux

The configs live in `config/`.

## What each file is for

| Path | Purpose |
|---|---|
| `config/kitty/kitty.conf` | Main terminal config: font, colors, window, splits, tabs, shortcuts |
| `config/kitty/extras.conf` | Tab style, prompt jumping, split tools, sessions (loaded by `kitty.conf`) |
| `config/kitty/current-theme.conf` | Color theme, used only if `kitty.conf` includes it |
| `config/kitty/GruvBox_DarkHard.conf` | Alternative Gruvbox theme |
| `config/tmux/tmux.conf` | Terminal multiplexer: prefix `Ctrl+A`, vim-style panes, status bar |
| `config/nvim/init.lua` | Neovim entry point (LazyVim) |
| `config/nvim/lazyvim.json` | Enabled LazyVim extras |
| `config/nvim/lazy-lock.json` | Plugin versions |
| `config/nvim/lua/config/` | Options, keymaps, autocommands, plugin manager setup |
| `config/nvim/lua/plugins/catppuccin.lua` | Catppuccin Mocha theme |
| `config/nvim/lua/plugins/ui.lua` | Transparency, borders, statusline, start screen |
| `config/nvim/lua/plugins/python.lua` | Python language server and linters |
| `config/nvim/lua/plugins/snacks.lua` | File explorer shows gitignored files |

## Set up a new machine

### 1. Install the tools

Arch Linux:

```bash
sudo pacman -S --needed git neovim kitty tmux wl-clipboard ttf-jetbrains-mono-nerd \
  base-devel ripgrep fd nodejs npm python
```

Without `sudo` (school machines), check what is already there:

```bash
command -v git nvim kitty tmux node python3
```

`wl-clipboard` is for Wayland. The configs expect JetBrainsMono Nerd Font.

### 2. Clone

```bash
git clone https://github.com/mdzoubir/My-42-Dotfiles.git ~/My-42-Dotfiles
```

### 3. Copy the configs

Existing folders are kept as `<name>.bak-<date and time>`.

```bash
mkdir -p ~/.config ~/.local/share/kitty/sessions
for d in nvim kitty tmux; do
  [ -e ~/.config/$d ] && mv ~/.config/$d ~/.config/$d.bak-$(date +%F-%H%M%S)
  cp -r ~/My-42-Dotfiles/config/$d ~/.config/
done
```

### 4. First start

1. Open `nvim` and wait for the plugins to install. This needs internet.
2. Run `:Lazy restore` to get the versions in `lazy-lock.json`.
3. Run `:checkhealth` to find missing tools.
4. Restart kitty.

### 5. Per machine

- Hyprland: `hide_window_decorations yes` in `kitty.conf` hides the title bar.
- Other desktops: remove that line if you want a title bar.

## Shortcuts

### Kitty

| Keys | Action |
|---|---|
| `Ctrl+Shift+Enter` / `\` | Split side by side / stacked |
| `Ctrl+Shift+H/J/K/L` | Move between splits |
| `Ctrl+Alt+H/J/K/L` | Resize splits |
| `Ctrl+Shift+Z` | Zoom split |
| `Ctrl+Shift+T` / `Alt+1-5` | New tab / go to tab |
| `Ctrl+Shift+Up/Down` | Previous / next prompt |
| `Ctrl+Shift+O` / `M` | Rotate / swap splits |
| `Ctrl+Shift+N` | Quick Neovim |
| `Ctrl+Shift+B` | Type into all splits |
| `Ctrl+Shift+S`, then `S` / `G` | Save / open session |
| `Ctrl+Shift+F5` | Reload config |

### tmux (press `Ctrl+A` first)

| Key | Action |
|---|---|
| `\|` / `-` | Split side by side / stacked |
| `h j k l` | Move between panes |
| `H J K L` | Resize panes |
| `c` | New window |
| `S` | Session picker |
| `r` | Reload config |

## Save changes back

```bash
cd ~/My-42-Dotfiles
for d in nvim kitty tmux; do
  rsync -a --exclude .git --exclude .venv --exclude '*.bak' --exclude '*.school' \
    ~/.config/$d/ config/$d/
done
git add config
git status    # check for tokens or unwanted files
git commit -m "Update configs"
git push
```

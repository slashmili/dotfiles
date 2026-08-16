Dotfiles
========

Managed with [GNU Stow](https://www.gnu.org/software/stow/): each top-level
directory is a "package" that mirrors the layout of `$HOME`. Stowing a
package symlinks its contents into place; unstowing removes those symlinks
again. Nothing outside a package's own files is touched.

Clone
-----
```
$ git clone https://github.com/slashmili/dotfiles.git ~/.dotfiles
```

Install Stow
------------
```
# Arch / Omarchy
$ sudo pacman -S stow

# Fedora
$ sudo dnf install stow

# macOS
$ brew install stow
```

Use it
------
Run from inside `~/.dotfiles` — Stow's default target is the parent
directory, which is `$HOME`:
```
$ cd ~/.dotfiles

# Symlink one or more packages into $HOME
$ stow bash git nvim

# Remove the symlinks for a package
$ stow -D nvim

# Re-link after changing which files a package owns
$ stow -R nvim
```
If a real file already exists where a symlink would go (e.g. a fresh
install's default `~/.bashrc`, or Omarchy's default `~/.config/nvim`),
Stow refuses the whole batch rather than overwriting it:
```
WARNING! stowing nvim would cause conflicts:
  * cannot stow .dotfiles/nvim/.config/nvim/init.lua over existing
    target .config/nvim/init.lua since neither a link nor a directory
    and --adopt not specified
```
On a new machine this is normal — pull those existing files into the repo
instead of hand-removing them, then review what came in:
```
$ stow --adopt bash git nvim fish omarchy
$ git diff              # see what this machine's files actually differed by
$ git checkout -- .     # discard anything you don't want to keep
```
`--adopt` symlinks in the same pass, so there's no need to re-run `stow`
afterward — `git checkout` just swaps the repo file's content back without
touching the symlink.

You don't have to stow everything — pick whatever applies to the machine
you're on (see the table below).

Packages
--------
| Package | Links | Notes |
|---|---|---|
| `bash` | `.bashrc`, `.bash_aliases`, `.git-prompt.sh` | |
| `git` | `.gitconfig` | |
| `vim` | `.vimrc`, `.vim/` | Legacy vim; `nvim` is the primary editor now |
| `nvim` | `.config/nvim/` | LazyVim-based (Omarchy's default starter). Portable across machines — see below |
| `ssh` | `.ssh/config` | Client options only, no keys |
| `hg` | `.hgrc` | |
| `screen` | `.screenrc` | |
| `editline` | `.editrc` | |
| `iterm2` | `.iterm2` | macOS only |
| `scripts` | `.scripts/` | |
| `weather` | `weather` | `wttr.in` CLI script |
| `fish` | `.config/fish/` | Sources starship in `config.fish`, guarded by `command -q starship` |
| `starship` | `.config/starship.toml` | Cross-shell prompt config; portable, works from `bash` or `fish` alike |
| `awesome` | `.config/awesome/` | Legacy WM config |
| `alacritty` | `.config/alacritty/` | Imports Omarchy's live theme (`~/.local/state/omarchy/current/theme/alacritty.toml`) — only stow this on an Omarchy box |
| `tmux` | `.config/tmux/` | |
| `xremap` | `.config/xremap/` | |
| `systemd` | `.config/systemd/` | |
| `zed` | `.config/zed/` | |
| `local` | `.local/bin/kswitch-theme` | |
| `omarchy` | `.config/hypr/{bindings,autostart}.lua`, `.config/voxtype/config.toml`, `.config/omarchy/extensions/omarchy-menu.jsonc`, `.local/bin/omarchy-voxtype-mode-toggle` | Hyprland/Omarchy-only. Only ever stow this on an Omarchy box |

### Neovim across machines

The `nvim` package is Omarchy's default LazyVim starter plus a few personal
additions (editing keymaps, Neogit/blame.nvim, Elixir LSP/treesitter/testing,
vim-slime, numbertoggle) — all plain LazyVim, nothing Omarchy-specific, so
it works the same on Fedora as it does here.

The one exception is `lua/plugins/theme.lua`, which handles Omarchy's live
theme integration without hardcoding it:
- **On Omarchy**, it reads `~/.local/state/omarchy/current/theme/neovim.lua`
  at runtime and returns whatever theme is currently active, so `omarchy
  theme set` keeps working exactly as it did before this file existed. The
  current theme itself is never committed to this repo.
- **Elsewhere** (e.g. Fedora), that path doesn't exist, so it falls back to
  a static `tokyonight` colorscheme instead.

Three Omarchy-owned files are deliberately left alone and *not* tracked
here, since Omarchy generates/manages them itself on install:
`lua/plugins/all-themes.lua`, `lua/plugins/omarchy-theme-hotreload.lua`, and
the theme symlink that `theme.lua` above replaces. Stow's directory-folding
means stowing `nvim` only ever touches the specific files this package
owns — everything else LazyVim/Omarchy installed stays untouched.

### Not tracked here (machine-specific)

- `~/.config/hypr/monitors.lua` — display scale/layout tuned to this
  specific screen; wouldn't make sense to force onto another machine.
- Omarchy's active theme state — see above.

Adding a new package
---------------------
```
$ mkdir -p ~/.dotfiles/<package>/<path-mirroring-\$HOME>
$ mv ~/<path> ~/.dotfiles/<package>/<path>
$ cd ~/.dotfiles && stow <package>
```

Extra packages (non-dotfiles)
------------------------------
```
$ brew install rg
```

# 🍵 Dotfiles

![macOS](https://img.shields.io/badge/macOS-303446?logo=apple&logoColor=c6d0f5)
[![GNU Stow](https://img.shields.io/badge/GNU_Stow-a6d189?labelColor=303446)](https://www.gnu.org/software/stow/)
[![Catppuccin Frappé](https://img.shields.io/badge/Catppuccin-Frapp%C3%A9-ca9ee6?labelColor=303446)](https://github.com/catppuccin/catppuccin)
[![MIT License](https://img.shields.io/badge/license-MIT-8caaee?labelColor=303446)](LICENSE)

My macOS terminal setup, with Catppuccin Frappé and JetBrainsMono Nerd Font Mono.
Each tool has its own GNU Stow package, so you can try a single config or combine several.

[Overview](#overview) · [Quick start](#quick-start) · [Packages](#packages) · [Maintenance](#maintenance) · [Notes](#notes)

## Overview

| Category | Configs |
| --- | --- |
| Shells | [Zsh](zsh/), [Bash](bash/), [Fish](fish/), [Nushell](nushell/) |
| Prompt & highlighting | [Starship](starship/), [Fast Syntax Highlighting](fsh/) |
| Editors | [Neovim](neovim/), [Helix](helix/), [Vim](vim/), [Zed](zed/) |
| Terminals | [Ghostty](ghostty/), [Kitty](kitty/), [WezTerm](wezterm/), [tmux](tmux/) |
| Files & search | [Yazi](yazi/), [Television](tv/) |
| Developer tools | [Lazygit](lazygit/), [k9s](k9s/), [Sofka](sofka/), [Herdr](herdr/), [Herdr App](herdr-app/) |
| AI | [Claude Code](claude-code/) |

The [custom Zsh plugins](zsh/.config/zsh/custom/plugins/) include integrations for
[awsctx](zsh/.config/zsh/custom/plugins/awsctx.plugin.zsh),
[Codex](zsh/.config/zsh/custom/plugins/codex.plugin.zsh), and
[Pulumi](zsh/.config/zsh/custom/plugins/pulumi.plugin.zsh).

## Quick start

On macOS with [Homebrew](https://brew.sh/) and Git installed, preview the links for Zsh, Ghostty, and Neovim:

```sh
brew install stow
git clone https://github.com/lnw9jv/dotfiles.git ~/.dotfiles
cd ~/.dotfiles
stow -nv zsh ghostty neovim
```

> [!IMPORTANT]
> Review the configs and back up any conflicting files before applying changes.
> Stow links files into your home directory. Install the apps and font separately.

Keep only the package names you want, then run:

```sh
stow zsh ghostty neovim
```

## Packages

Each package mirrors the paths under `$HOME`. For example, `stow tv` links the Television config into `~/.config/television/`.

<details>
<summary>Shells and Prompt</summary>

| Package | Configuration |
| --- | --- |
| [`bash`](bash/) | `.bash_profile`, `.bashrc` |
| [`fish`](fish/) | `.config/fish/` |
| [`nushell`](nushell/) | `.config/nushell/` |
| [`starship`](starship/) | `.config/starship.toml` |
| [`zsh`](zsh/) | `.zshrc`, `.zshenv`, `.zprofile`, and custom plugins |

</details>

<details>
<summary>Editors</summary>

| Package | Configuration |
| --- | --- |
| [`helix`](helix/) | `.config/helix/` |
| [`neovim`](neovim/) | `.config/nvim/` |
| [`vim`](vim/) | `.vimrc` |
| [`zed`](zed/) | `.config/zed/` |

</details>

<details>
<summary>Terminals and Multiplexers</summary>

| Package | Configuration |
| --- | --- |
| [`ghostty`](ghostty/) | `.config/ghostty/` |
| [`kitty`](kitty/) | `.config/kitty/` |
| [`tmux`](tmux/) | `.tmux.conf` |
| [`wezterm`](wezterm/) | `.config/wezterm/` |

</details>

<details>
<summary>CLI and TUI Tools</summary>

| Package | Configuration |
| --- | --- |
| [`fsh`](fsh/) | `.config/fsh/` |
| [`herdr`](herdr/) | `.config/herdr/` |
| [`herdr-app`](herdr-app/) | `.config/herdr-app/` |
| [`k9s`](k9s/) | `.config/k9s/` |
| [`lazygit`](lazygit/) | `.config/lazygit/` |
| [`sofka`](sofka/) | `.config/sofka/` |
| [`tv`](tv/) | `.config/television/` |
| [`yazi`](yazi/) | `.config/yazi/` |

</details>

<details>
<summary>AI Tools</summary>

| Package | Configuration |
| --- | --- |
| [`claude-code`](claude-code/) | `.claude/` |

</details>

## Maintenance

Run these commands from `~/.dotfiles`. Stow uses the parent directory as its default target.

| Command | Action |
| --- | --- |
| `stow -nv zsh` | Preview changes without writing anything |
| `stow zsh` | Link the package |
| `stow -R zsh` | Refresh links after moving or renaming files |
| `stow -D zsh` | Remove links and keep the source files in this repo |

## Notes

- Editing a linked file also changes the copy in this repository.
- Zsh and Neovim may download plugin managers and dependencies on first launch.

## License

[MIT](LICENSE)

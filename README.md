# Dotfiles

Personal macOS development environment managed with **GNU Stow**.

## Stack Roadmap
- [x] **Ghostty** — terminal emulator
- [x] **Git** — global config and ignore rules
- [x] **Zsh + Zoxide** — shell, Starship prompt, fzf, and smart directory jumping
- [x] **Tmux** — terminal multiplexer (Catppuccin Mocha + sesh)
- [ ] **Neovim** — editor
- [ ] **Bootstrap** — automated setup script

## Applying Configs

Install dependencies with Homebrew:

```sh
brew bundle
```

Symlink a specific tool into `$HOME` using Stow:

```sh
stow -t ~ ghostty
stow -t ~ git
stow -t ~ zsh
stow -t ~ starship
stow -t ~ tmux
stow -t ~ sesh
```

Or remove its symlinks:

```sh
stow -D -t ~ ghostty
```

> **Tip:** Press `Cmd+Shift+,` inside Ghostty to reload config changes live.

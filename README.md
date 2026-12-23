# Dotfiles

Personal macOS development environment styled with [Catppuccin Mocha](https://catppuccin.com/) and managed with [GNU Stow](https://www.gnu.org/software/stow/).

## Stack

* **Terminal:** [Ghostty](https://ghostty.org/)
* **Shell & Prompt:** [Zsh](https://www.zsh.org/), [Starship](https://starship.rs/)
* **Multiplexer:** [Tmux](https://github.com/tmux/tmux), [sesh](https://github.com/joshmedeski/sesh)
* **Editor:** [Neovim 0.13](https://neovim.io/), with LSP, Linters and Formatters managed in BrewFile

## Setup

1. Install [Homebrew](https://brew.sh).
2. Install packages:

```sh
brew bundle
```

3. Symlink configs:

```sh
stow -t ~ ghostty git zsh starship tmux sesh nvim
```

4. Install [TPM](https://github.com/tmux-plugins/tpm) (then press `Ctrl+a` + `I` inside tmux):

```sh
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
```

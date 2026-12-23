# Dotfiles

| Layer               | Tools                                                                                        |
| ------------------- | -------------------------------------------------------------------------------------------- |
| **Terminal**        | [Ghostty](https://ghostty.org/)                                                              |
| **Shell**           | [Zsh](https://www.zsh.org/),                                                                 |
| **Multiplexer**     | [Tmux](https://github.com/tmux/tmux), [sesh](https://github.com/joshmedeski/sesh)            |
| **Editor**          | [Neovim 0.13](https://neovim.io/)                                                            |
| **Theme & Manager** | [Catppuccin Mocha](https://catppuccin.com/) · [GNU Stow](https://www.gnu.org/software/stow/) |

## Setup

1. Install [Homebrew](https://brew.sh).
2. Install packages:

```sh
brew bundle
```

3. Symlink all configs:

```sh
stow -t ~ ghostty git nvim sesh starship tmux zsh
```

4. Install [TPM](https://github.com/tmux-plugins/tpm) (then press `Ctrl+a` + `I` inside tmux):

```sh
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
```

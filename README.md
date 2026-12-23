# Dotfiles

1. Install [Homebrew](https://brew.sh).
2. Install packages:

```sh
brew bundle
```

3. Symlink configs:

```sh
stow -t ~ ghostty git zsh starship tmux sesh nvim
```

4. Install [TPM](https://github.com/tmux-plugins/tpm) for tmux plugins (then press `Ctrl+a` + `I` inside tmux):

```sh
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
```

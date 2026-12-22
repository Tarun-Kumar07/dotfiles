export EDITOR="nvim"
export VISUAL="nvim"

HISTFILE="$HOME/.zsh_history"
HISTSIZE=50000
SAVEHIST=50000

setopt APPEND_HISTORY
setopt SHARE_HISTORY
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_REDUCE_BLANKS
setopt HIST_VERIFY

bindkey -e
autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
bindkey '^[[A' up-line-or-beginning-search
bindkey '^[OA' up-line-or-beginning-search
bindkey '^[[B' down-line-or-beginning-search
bindkey '^[OB' down-line-or-beginning-search
bindkey '^[[1;3C' forward-word
bindkey '^[[1;3D' backward-word

autoload -Uz compinit
_zcompdump_stale=(~/.zcompdump(N.mh+24))
if [[ ! -f ~/.zcompdump || ${#_zcompdump_stale} -gt 0 ]]; then
  compinit
else
  compinit -C
fi
unset _zcompdump_stale

zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'

export FZF_DEFAULT_COMMAND="fd --type f --strip-cwd-prefix --hidden --follow --exclude .git"
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_ALT_C_COMMAND="fd --type d --strip-cwd-prefix --hidden --follow --exclude .git"

(( $+commands[fzf] )) && source <(fzf --zsh)
(( $+commands[zoxide] )) && eval "$(zoxide init zsh)"

(( $+commands[starship] )) && eval "$(starship init zsh)"

if (( $+commands[lla] )); then
  alias ls="lla"
  alias ll="lla -l"
  alias la="lla -T -a"
else
  alias la="ls -lAhG"
fi

if (( $+commands[sesh] && $+commands[fzf] )); then
  function s() {
    local session
    session=$(sesh list -d --icons | fzf --height 60% --reverse --no-sort --ansi --border-label ' sesh ' --prompt '⚡  ' --preview-window 'right:55%' --preview 'sesh preview {}')
    [[ -n "$session" ]] && sesh connect "$session"
  }
fi

[[ -r ~/.zshrc.local ]] && source ~/.zshrc.local

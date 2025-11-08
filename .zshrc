# -----------------------------
# Zsh Configuration by Animesh
# -----------------------------

# Load Oh My Zsh if installed
if [ -d "$HOME/.oh-my-zsh" ]; then
  export ZSH="$HOME/.oh-my-zsh"
  ZSH_THEME="robbyrussell" # You can change to agnoster, powerlevel10k, etc.
  plugins=(git zsh-autosuggestions zsh-syntax-highlighting)
  source $ZSH/oh-my-zsh.sh
fi

# -----------------------------
# General settings
# -----------------------------
export LANG=en_US.UTF-8
export EDITOR='nvim'
export VISUAL='nvim'
export HISTSIZE=10000
export SAVEHIST=10000
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_SAVE_NO_DUPS
setopt SHARE_HISTORY
setopt INC_APPEND_HISTORY
setopt AUTO_CD
setopt CORRECT
setopt EXTENDED_GLOB
autoload -U colors && colors

# -----------------------------
# Prompt (shows git branch)
# -----------------------------
autoload -Uz vcs_info
precmd() { vcs_info }
zstyle ':vcs_info:git:*' formats '(%b)'
PROMPT='%F{cyan}%n@%m%f %F{yellow}%~%f %F{green}${vcs_info_msg_0_}%f %# '

# -----------------------------
# Aliases
# -----------------------------
alias ll='ls -la --color=auto'
alias la='ls -A'
alias l='ls -CF'
alias gs='git status'
alias ga='git add .'
alias gc='git commit -m'
alias gp='git push'
alias gl='git pull'
alias ..='cd ..'
alias ...='cd ../..'
alias c='clear'
alias e='nvim'
alias p='pnpm'
alias y='yarn'

# -----------------------------
# PATH setup
# -----------------------------
export PATH="$HOME/.local/bin:$HOME/bin:/usr/local/bin:$PATH"

# -----------------------------
# Keybindings
# -----------------------------

# Move cursor word-by-word
bindkey "^[[1;5D" backward-word   # Ctrl + Left Arrow
bindkey "^[[1;5C" forward-word    # Ctrl + Right Arrow

# Delete words
bindkey "^H" backward-kill-word   # Ctrl + Backspace
bindkey "^[[3;5~" kill-word       # Ctrl + Delete

# Enable Emacs-style editing (for the above bindings)
bindkey -e

# -----------------------------
# Plugins (manual source if not Oh My Zsh)
# -----------------------------
if [ -f /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh ]; then
  source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
fi

if [ -f /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]; then
  source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
fi

# -----------------------------
# Extras
# -----------------------------
# Enable command correction
setopt CORRECT

# Show red dots for background jobs
setopt NOTIFY

# Better completion
autoload -Uz compinit && compinit

# -----------------------------
# Load local overrides if present
# -----------------------------
[[ -f ~/.zshrc.local ]] && source ~/.zshrc.local

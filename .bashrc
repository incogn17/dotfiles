# ~/.bashrc
[ -z "$PS1" ] && return

HISTSIZE=10000
HISTFILESIZE=20000
HISTCONTROL=ignoreboth
shopt -s histappend checkwinsize

export EDITOR=vim
export PATH="$HOME/.local/bin:$PATH"

alias ll='ls -alF'
alias la='ls -A'
alias ..='cd ..'
alias ...='cd ../..'
alias gs='git status -sb'
alias gl='git log --oneline --graph -20'

# docker / k8s
alias d='docker'
alias dps='docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"'
alias dc='docker compose'
alias k='kubectl'
alias kgp='kubectl get pods'
alias kl='kubectl logs -f --tail=200'
command -v kubectl >/dev/null && source <(kubectl completion bash) && complete -o default -F __start_kubectl k

parse_git_branch() { git branch 2>/dev/null | sed -n 's/^\* //p'; }
PS1='\[\e[32m\]\u@\h\[\e[0m\]:\[\e[34m\]\w\[\e[33m\] $(parse_git_branch)\[\e[0m\]\$ '

[ -f ~/.bashrc.local ] && . ~/.bashrc.local

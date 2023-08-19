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

parse_git_branch() { git branch 2>/dev/null | sed -n 's/^\* //p'; }
PS1='\[\e[32m\]\u@\h\[\e[0m\]:\[\e[34m\]\w\[\e[33m\] $(parse_git_branch)\[\e[0m\]\$ '

[ -f ~/.bashrc.local ] && . ~/.bashrc.local

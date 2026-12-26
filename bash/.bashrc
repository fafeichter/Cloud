# ~/.bashrc: executed by bash(1) for non-login shells.

# Note: PS1 and umask are already set in /etc/profile. You should not
# need this unless you want different defaults for root.
# PS1='${debian_chroot:+($debian_chroot)}\h:\w\$ '
# umask 022

# You may uncomment the following lines if you want `ls' to be colorized:
export LS_OPTIONS='--color=auto'
eval "`dircolors`"
alias ls='ls $LS_OPTIONS'
alias ll='ls $LS_OPTIONS -la'
# alias l='ls $LS_OPTIONS -lA'
#
# Some more alias to avoid making mistakes:
# alias rm='rm -i'
# alias cp='cp -i'
# alias mv='mv -i'

# define git-specific functions
function parse_git_dirty {
  [[ $(git status --short 2> /dev/null | wc -l) -gt 0 ]] && echo " *"
}

function parse_git_branch {
  git branch 2> /dev/null | sed -e '/^[^*]/d' -e "s/* \(.*\)/ [\1$(parse_git_dirty)]/"
}

# add git-completion
[ -f ~/.git-completion.bash ] && . ~/.git-completion.bash

# define exports
export LC_ALL=en_US.UTF-8
export LC_CTYPE=en_US.UTF-8
export LS_COLORS='di=1;36:fi=0:ln=35:so=32:pi=33:ex=0:bd=36:cd=33:su=91:sg=36:tw=1;36:ow=1;36:st=1;36'
export PS1='\[\033[1;95m\]\u\[\033[90m\]@\[\033[1;95m\]\h:\[\033[33;1m\]\w\[\033[1;32m\]$(parse_git_branch) \[\033[37m\]$\[\033[00m\] '

# define alias
alias master='git com && git p && git f && git prune'
alias shutdown='shutdown -h now'
alias bashrc_config='nano ~/.bashrc'
alias reload='. ~/.bashrc'

alias g='git'
alias d='docker'
alias h='history'
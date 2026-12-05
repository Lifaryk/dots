# .bashrc

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
PS1='[\u@\h \W]\$ '
export PATH="$HOME/.local/bin:$PATH"
export PF_INFO="ascii title host wm term shell memory"
export PF_COL1=2
export PF_COL3=2

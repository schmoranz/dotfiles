#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

# Switch to zsh if available
if [ -x /usr/bin/zsh ] && [ -z "$ZSH_VERSION" ]; then
    exec /usr/bin/zsh
fi

alias ls='ls --color=auto'
PS1='[\u@\h \W]\$ '

powerline-daemon -q
POWERLINE_BASH_CONTINUATION=1
POWERLINE_BASH_SELECT=1
./usr/lib/python3.6/site-packages/powerline/bindings/bash/powerline.sh

export GTK_IM_MODULE=fcitx
export QT_IM_MODULE=fcitx
export XMODIFIERS=@im=fcitx
. "$HOME/.cargo/env"

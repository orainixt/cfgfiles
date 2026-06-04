autoload -U colors && colors

zmodload zsh/complist
eval "$(dircolors -b)"
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}
autoload -Uz compinit && compinit
zstyle ':completion:*' menu select
autoload -Uz vcs_info

setopt autocd
setopt EXTENDED_HISTORY
setopt SHARE_HISTORY
setopt HIST_IGNORE_DUPS 
setopt PROMPT_SUBST

export WORK_DIR="$HOME/m1_s2"
export HISTFILE='$HOME/.zsh_history'
export HISTSIZE=10000
export SAVEHIST=10000

zstyle ':vcs_info:git:*' formats ' %F{5} %b%f'

precmd() { 
  vcs_info 
  if [[ "$PWD" == "$WORK_DIR"* ]]; then
    DIR_ICON="%F{3} %f"
  else
    DIR_ICON="%F{8} %f"
  fi
}

zstyle ':vcs_info:git:*' formats ' %F{5} %b%f'

ERROR_INDICATOR="%(?.%F{2}❯%f.%F{1}❯%f)"

PROMPT='
 %F{8}┌─%f ${DIR_ICON} %B%F{6}%~%f%b${vcs_info_msg_0_}
 %F{8}└─%f${ERROR_INDICATOR} '

RPROMPT='%(?.%F{8}✔.%F{1}✘ %?) %F{8}[%*]%f'

autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search

bindkey '^[[A' up-line-or-beginning-search
bindkey '^[[B' down-line-or-beginning-search

alias ls='ls --color=auto'
alias grep='grep --color=auto'
alias vpnlille='sudo openvpn --config ~/VPN/ULILLE_VPN_ETU_TCP_v4_Linux.ovpn'
alias lumup='sudo brightnessctl -d acpi_video0 set +10%'
alias lumdw='sudo brightnessctl -d acpi_video0 set 10%-'
alias screenshot='grim -g "$(slurp)" ~/screenshots/$(date +%F_%T).png'
alias start-vivado='source /opt/Xilinx/2025.2/Vivado/settings64.sh'
alias eduask='nmcli connection up eduroam --ask'
alias config-git='/usr/bin/git --git-dir=$HOME/.cfgfiles/ --work-tree=$HOME'

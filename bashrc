#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

# alias
alias ls='ls --color=auto'
alias grep='grep --color=auto'
# custom
alias sleep='systemctl suspend'
alias update='arch-update.sh'
alias ssarea='grim -g "$(slurp)" - | wl-copy'
alias sssave='grim -g "$(slurp)" "$HOME/Downloads/screenshot/$(date +%Y%m%d-%H%M%S).png"'

## scrcpy adb close
alias scrcpy='scrcpy --kill-adb-on-close'
## website
alias GPT='firefox --new-window https://chatgpt.com/ >/dev/null 2>&1 &'

#PATH
export PATH="$HOME/.local/bin:$PATH"

# source
source "$HOME/shared_storage/m0squito_wiki/98_Src/m0squito_wiki.sh"

# Git information
git_prompt() {
  local branch dirty

  branch=$(git symbolic-ref --short HEAD 2>/dev/null ||
    git rev-parse --short HEAD 2>/dev/null) || return

  if [[ -n "$(git status --porcelain 2>/dev/null)" ]]; then
    dirty=" ✱"
  fi

  printf '  %s%s' "$branch" "$dirty"
}

# Prompt
set_prompt() {
  local status=$?
  local arrow_color='\[\e[38;5;114m\]'

  if ((status != 0)); then
    arrow_color='\[\e[38;5;203m\]'
  fi

  PS1='\[\e[38;5;240m\]╭─ '
  PS1+='\[\e[38;5;255m\]\u'
  PS1+='\[\e[38;5;240m\]@'
  PS1+='\[\e[38;5;250m\]\h'
  PS1+='\[\e[38;5;240m\] │ '
  PS1+='\[\e[38;5;252m\]\w'
  PS1+='\[\e[38;5;114m\]$(git_prompt)'
  PS1+='\n\[\e[38;5;240m\]╰─'
  PS1+="${arrow_color}❯ "
  PS1+='\[\e[0m\]'
}

PROMPT_COMMAND=set_prompt

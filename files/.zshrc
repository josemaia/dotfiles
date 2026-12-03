export DOTFILES=$HOME/.dotfiles
export ZSH=$HOME/.oh-my-zsh
ZSH_CUSTOM=$DOTFILES

eval "$(brew shellenv)"

#set the array of all zsh plugins you want to install
plugins=(git docker battery pip python vagrant asdf)

source $ZSH/oh-my-zsh.sh

eval "$(starship init zsh)"

#place any "secret" environment variables in localrc so they don't get accidentally committed
if [[ -a ~/.localrc ]]
then
  source ~/.localrc
fi

source /opt/homebrew/opt/zsh-syntax-highlighting/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

test -e "${HOME}/.iterm2_shell_integration.zsh" && source "${HOME}/.iterm2_shell_integration.zsh"


# ADDED BY 4WM TEAM
builtin source /Users/ctw00143/.4wm/functions.sh
builtin source /Users/ctw00143/.4wm/alias.sh

# bun completions
[ -s "/Users/ctw00143/.bun/_bun" ] && source "/Users/ctw00143/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# peon-ping quick controls
alias peon="bash /Users/ctw00143/.claude/hooks/peon-ping/peon.sh"
[ -f /Users/ctw00143/.claude/hooks/peon-ping/completions.bash ] && source /Users/ctw00143/.claude/hooks/peon-ping/completions.bash

# Created by `pipx` on 2026-09-24 13:48:41
export PATH="$PATH:/Users/ctw00143/.local/bin"

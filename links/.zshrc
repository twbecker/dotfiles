DOTFILES=~/.dotfiles
ZSH=$DOTFILES/zsh
fpath=($ZSH/functions $DOTFILES/zsh-completions/src $fpath)
source $ZSH/options.zsh
for f in $ZSH/functions/^_*(N.:t); do
    autoload -U $f
done

HISTFILE=~/.zsh_history
HISTSIZE=1000
SAVEHIST=1000

source $ZSH/${$(uname):l}.zsh
source $ZSH/commands.zsh
source $ZSH/completion.zsh
source $ZSH/theme.zsh
source $ZSH/keys.zsh
source $ZSH/alias.zsh
[[ -f $ZSH/local.zsh ]] && source $ZSH/local.zsh

export EDITOR=vim
export LESS=FRX
export CLICOLOR=1

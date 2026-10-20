# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:/usr/local/bin:$PATH

###############################################################################
#                                  Oh My Zsh                                  #
###############################################################################

export ZSH="$HOME/.oh-my-zsh"

#ZSH_THEME="dracula-pro"
ZSH_THEME="minimal"

plugins=(
  git
  kubectl
  zsh-syntax-highlighting
  docker
)

source $ZSH/oh-my-zsh.sh

###############################################################################
#                                 Environment                                 #
###############################################################################

source "$HOME/.zshrc.d/exports.zsh"

###############################################################################
#                              Zsh configuration                              #
###############################################################################

source "$HOME/.zshrc.d/options.zsh"
source "$HOME/.zshrc.d/completion.zsh"
#source "$HOME/.zshrc.d/zsh-syntax-highlighting.zsh"

###############################################################################
#                             Aliases & Functions                             #
###############################################################################

source "$HOME/.zshrc.d/aliases.zsh"
source "$HOME/.zshrc.d/functions.zsh"

###############################################################################
#                                    Tools                                    #
###############################################################################

source "$HOME/.zshrc.d/tools.zsh"

systemctl --user import-environment PATH

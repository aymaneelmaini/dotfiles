for config_file ($HOME/.zsh/config/*.zsh) source $config_file
for custom_file ($HOME/.zsh/custom/*.zsh) source $custom_file

source $ZSH/oh-my-zsh.sh
source <(fzf --zsh)

export PATH=$HOME/.local/bin:$PATH
export PATH=$PATH:/opt/zig

alias gccc="gcc -Wall -Wextra"
alias vim="nvim"

alias gl='git log --pretty=format:"%C(magenta)%h %C(white) %an  %ar%C(auto)  %D%n%s%n"'

export NVM_DIR="$HOME/.nvm"
source /usr/share/nvm/init-nvm.sh

#THIS MUST BE AT THE END OF THE FILE FOR SDKMAN TO WORK!!!
export SDKMAN_DIR="/home/geek/.sdkman"
[[ -s "/home/geek/.sdkman/bin/sdkman-init.sh" ]] && source "/home/geek/.sdkman/bin/sdkman-init.sh"

# pnpm
export PNPM_HOME="/home/geek/.local/share/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME/bin:"*) ;;
  *) export PATH="$PNPM_HOME/bin:$PATH" ;;
esac
# pnpm end

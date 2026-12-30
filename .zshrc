export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="robbyrussell"
plugins=(
    aws
    git
    docker-compose
    docker
    gh
    gitignore
    fluxcd
    kubectl
    tmux
    uv
)

source $ZSH/oh-my-zsh.sh
export PATH="/opt/homebrew/bin:/opt/homebrew/sbin:$PATH"

export EDITOR='nvim'
function weather() {
    curl https://wttr.in/"$@";
}
alias vim="nvim"
source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh

# uv installer env; zshrc.local holds secrets and stays untracked
[ -f "$HOME/.local/bin/env" ] && source "$HOME/.local/bin/env"
[ -f "$HOME/.zshrc.local" ] && source "$HOME/.zshrc.local"

alias gexec='kubectl exec -n garage deploy/garage -- /garage'
export CDK_DOCKER="podman"
export PATH="/opt/homebrew/opt/expat/bin:$PATH"
export DYLD_LIBRARY_PATH="$(brew --prefix expat)/lib:$DYLD_LIBRARY_PATH"
export TERM=xterm-256color

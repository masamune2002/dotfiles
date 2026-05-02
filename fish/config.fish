fnm env --use-on-cd --shell fish | source

fish_add_path ~/.local/bin

function fish_prompt
    set -l exit_code $status
    set -l modules "venv,cwd,git"
    powerline-go -error $exit_code -shell bare -newline -modules $modules -git-disable-stats stash
end

set -x VIRTUAL_ENV_DISABLE_PROMPT 1
set -gx HOMEBREW_PREFIX /opt/homebrew
set -gx HOMEBREW_CELLAR /opt/homebrew/Cellar
set -gx HOMEBREW_REPOSITORY /opt/homebrew

alias ls='eza --oneline --icons --hyperlink'
alias cat='bat'
alias fm='yazi'

#config
alias config='/usr/bin/git --git-dir=$HOME/.myconf/ --work-tree=$HOME'

#Git
alias ga='git add'
alias gaa='git add -A'
alias p='git pull'
alias gc='git commit -m'
alias blah='ls -F'
alias gp='git push'
alias gpo='git push origin'
alias gs='git status'
alias dev='git checkout develop'
alias br='git branch'
alias r='git rebase develop'
alias ri='git rebase develop -i'

#Neovim
alias n='nvim'
alias nh='nvim .'
alias ndf='nvim ~/Code/dotfiles/'
alias nfp='nvim ~/Code/dotfiles/fish/config.fish'

#PostgreSQL
alias pgstart='pg_ctl -D /usr/local/var/postgres -l /usr/local/var/postgres/server.log start'
alias pgstop='pg_ctl -D /usr/local/var/postgres stop -s -m fast'

#Opencode
alias oc='~/Code/scripts/opencode-login-anthropic.exp'
alias oci='opencode auth login'
alias oca='cat ~/.local/share/opencode/auth.json'
alias ocac='oc && jq -r '.anthropic.access' ~/.local/share/opencode/auth.json > /tmp/opencode-token.txt && cat /tmp/opencode-token.txt | pbcopy'

#Sand/Sketch
alias sbuild='cd ~/Code/flow && container build --tag local-sketch-flow ./sand/images/dev && cd -'
alias snew='cd ~/Code/flow && sand new -i local-sketch-flow:latest local-sketch-flow && cd -'
alias sstart='cd ~/Code/flow && sand shell local-sketch-flow'
alias sstop='cd ~/Code/flow && sand stop local-sketch-flow && cd -'

#Misc.
alias bp='nvim ~/.bash_profile'
alias srcprofile='source ~/.bash_profile'
alias vprofile='nvim ~/.config/nvim/'
alias code='cd ~/Code'
alias cfg='cd ~/.config'

alias vimia='python3 ~/Apps/chronicles-of-vimia/src/run_arcade_mode.py'

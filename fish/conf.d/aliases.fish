alias ls='eza --oneline --icons --hyperlink --all'
alias cat='bat'
alias y='yazi'

#config
alias config='/usr/bin/git --git-dir=$HOME/.myconf/ --work-tree=$HOME'

#Git
alias ga='git add'
alias gaa='git add -A'
alias pull='git pull'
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

# SpikeOS Flow
alias flow-dangerous='PROJECTOR_IMAGE=projector-flow PROJECTOR_PORTS=\'3000:3000 4000:4000 5173:5173 8000:8000\' PROJECTOR_PGDATA='~/docker/postgresql' PROJECTOR_DANGEROUSLY_SKIP_PERMISSIONS=1 ~/Code/projector/docker/claude-docker.sh'

#Sand/Sketch
alias sbuild='cd ~/Code/flow && container build --tag local-sketch-flow ./sand/images/dev && cd -'
alias snew='cd ~/Code/flow && sand new -i local-sketch-flow:latest local-sketch-flow && cd -'
alias sstart='cd ~/Code/flow && sand shell local-sketch-flow'
alias sstop='cd ~/Code/flow && sand stop local-sketch-flow && cd -'

#Projector
alias p='projector load'
alias pd='projector delete'

#Misc.
alias bp='nvim ~/.bash_profile'
alias srcprofile='source ~/.bash_profile'
alias vprofile='nvim ~/.config/nvim/'
alias code='cd ~/Code'
alias cfg='cd ~/.config'

alias vimia='python3 ~/Apps/chronicles-of-vimia/src/run_arcade_mode.py'


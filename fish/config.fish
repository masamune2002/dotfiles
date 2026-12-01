fish_add_path ~/.local/bin

if type -q fnm
    fnm env --use-on-cd --shell fish | source
end

fish_add_path ~/.local/bin
fish_add_path ~/.local/share/fnm

function fish_prompt
    set -l exit_code $status
    set -l modules "venv,cwd,git"
    powerline-go -error $exit_code -shell bare -newline -modules $modules -git-disable-stats stash
end

set -U fish_user_paths (string match -v '/opt/Homebrew/*' $fish_user_paths)
set -x VIRTUAL_ENV_DISABLE_PROMPT 1
set -gx HOMEBREW_PREFIX /opt/homebrew
set -gx HOMEBREW_CELLAR /opt/homebrew/Cellar
set -gx HOMEBREW_REPOSITORY /opt/homebrew
set -gx EDITOR nvim
set -gx SUDO_EDITOR nvim

if type -q zoxide
    zoxide init fish | source
end

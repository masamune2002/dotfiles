# Completions for tmuxp

# Helper function to list config names
function __tmuxp_configs
    set -l dir (realpath ~/.tmuxp 2>/dev/null; or echo ~/.tmuxp)
    for f in $dir/*.yaml $dir/*.yml $dir/*.json
        if test -f "$f"
            basename $f | string replace -r '\.(yaml|yml|json)$' ''
        end
    end
end

# Subcommands
complete -c tmuxp -f -n __fish_use_subcommand -a load -d 'Load tmux session from config'
complete -c tmuxp -f -n __fish_use_subcommand -a freeze -d 'Snapshot current session to config'
complete -c tmuxp -f -n __fish_use_subcommand -a ls -d 'List configs in ~/.tmuxp'
complete -c tmuxp -f -n __fish_use_subcommand -a convert -d 'Convert between YAML and JSON'
complete -c tmuxp -f -n __fish_use_subcommand -a edit -d 'Edit config in $EDITOR'
complete -c tmuxp -f -n __fish_use_subcommand -a debug-info -d 'Print debug info'
complete -c tmuxp -f -n __fish_use_subcommand -a shell -d 'Launch tmuxp shell'

# 'load' completions
complete -c tmuxp -f -n '__fish_seen_subcommand_from load' -a '(__tmuxp_configs)'
complete -c tmuxp -f -n '__fish_seen_subcommand_from load' -s d -d 'Detach session after loading'
complete -c tmuxp -f -n '__fish_seen_subcommand_from load' -s y -l yes -d 'Yes to all prompts'

# 'freeze' completions — list running sessions
complete -c tmuxp -f -n '__fish_seen_subcommand_from freeze' -a '(tmux list-sessions -F "#{session_name}" 2>/dev/null)'

# 'edit' completions
complete -c tmuxp -f -n '__fish_seen_subcommand_from edit' -a '(__tmuxp_configs)'

# 'convert' completions
complete -c tmuxp -n '__fish_seen_subcommand_from convert' -F


# Plugins are managed by fisher (https://github.com/jorgebucaran/fisher).
#
# Only the plugin list (../fish_plugins) is version controlled. The plugins
# themselves are installed outside this directory, so they never mix with the
# files in this repo. Run `setup_plugins` to install them on a new machine.

if set -q XDG_DATA_HOME
    set -g fisher_path $XDG_DATA_HOME/fisher
else
    set -g fisher_path $HOME/.local/share/fisher
end

contains -- $fisher_path/functions $fish_function_path
or set fish_function_path $fish_function_path[1] $fisher_path/functions $fish_function_path[2..]
contains -- $fisher_path/completions $fish_complete_path
or set fish_complete_path $fish_complete_path[1] $fisher_path/completions $fish_complete_path[2..]

for file in $fisher_path/conf.d/*.fish
    source $file
end

if status is-interactive; and not functions -q fisher
    set_color yellow
    echo "fish plugins are not installed. Run `setup_plugins` to install them."
    set_color normal
end

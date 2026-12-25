function setup_plugins --description 'Install or update the plugins in fish_plugins with fisher'
    set -l fish (status fish-path)

    # Run fisher in a non-interactive child shell, so that tide's install hook
    # doesn't start its interactive configuration wizard.
    if functions -q fisher
        $fish -c 'fisher update'
        or return
    else
        set -l tmp (mktemp -d)
        curl -fsSL https://raw.githubusercontent.com/jorgebucaran/fisher/main/functions/fisher.fish -o $tmp/fisher.fish
        and $fish -c "source $tmp/fisher.fish && fisher update"
        set -l result $status
        rm -r $tmp
        test $result -eq 0
        or return $result
    end

    if contains ilancosman/tide (string split @ <$__fish_config_dir/fish_plugins)
        $fish -c setup_tide
        or return
    end

    echo
    echo "Plugins installed. Run `exec fish` to load them."
end

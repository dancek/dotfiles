function setup_tide --description 'Apply the version controlled tide prompt configuration'
    # tide stores its configuration in universal variables, which are not
    # version controlled. This reproduces it; it is what `tide configure`
    # prints at the end when choosing "Exit and print the config".
    tide configure --auto \
        --style=Classic \
        --prompt_colors='True color' \
        --classic_prompt_color=Dark \
        --show_time=No \
        --classic_prompt_separators=Angled \
        --powerline_prompt_heads=Sharp \
        --powerline_prompt_tails=Flat \
        --powerline_prompt_style='Two lines, character' \
        --prompt_connection=Solid \
        --powerline_right_prompt_frame=No \
        --prompt_connection_andor_frame_color=Dark \
        --prompt_spacing=Compact \
        --icons='Few icons' \
        --transient=No >/dev/null # it would clear the screen
end

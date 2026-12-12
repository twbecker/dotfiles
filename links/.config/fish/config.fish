fish_add_path ~/bin
command -q direnv && direnv hook fish | source
test -x ~/.config/op/pluigns.sh && source ~/.config/op/plugins.sh
if status is-interactive
    set -g fish_greeting ""
    set -g fish_key_bindings fish_hybrid_key_bindings
    oh-my-posh init fish --config ~/.config/fish/oh-my-posh.toml | source
    
    # Ensure we repaint the prompt when navigating directory history
    bind alt-b prevd-or-backward-word omp_repaint_prompt
    bind -M insert alt-b prevd-or-backward-word omp_repaint_prompt
    bind alt-f nextd-or-forward-word omp_repaint_prompt
    bind -M insert alt-f nextd-or-forward-word omp_repaint_prompt
    bind alt-left prevd-or-backward-word omp_repaint_prompt
    bind -M insert alt-left prevd-or-backward-word omp_repaint_prompt
    bind alt-right nextd-or-forward-word omp_repaint_prompt
    bind -M insert alt-right nextd-or-forward-word omp_repaint_prompt

    # Re-load Ghostty integration after `exec fish` (only auto-injected into the first shell)
    if set -q GHOSTTY_RESOURCES_DIR; and not functions -q __ghostty_setup __ghostty_mark_prompt_start
        source "$GHOSTTY_RESOURCES_DIR/shell-integration/fish/vendor_conf.d/ghostty-shell-integration.fish"
    end
end

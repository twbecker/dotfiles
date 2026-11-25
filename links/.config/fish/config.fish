fish_add_path ~/bin
direnv hook fish | source
source ~/.config/op/plugins.sh
if status is-interactive
    # Commands to run in interactive sessions can go here
    set -g fish_key_bindings fish_hybrid_key_bindings
    oh-my-posh init fish --config ~/.config/fish/oh-my-posh.toml | source
    bind alt-b prevd-or-backward-word omp_repaint_prompt
    bind -M insert alt-b prevd-or-backward-word omp_repaint_prompt
    bind alt-f nextd-or-forward-word omp_repaint_prompt
    bind -M insert alt-f nextd-or-forward-word omp_repaint_prompt
    # Oh My Posh shows tooltips from its own space binding, which this overrides
    # (its handler always inserts a space, breaking --set-cursor abbrs), so
    # request the tooltip ourselves after expanding/inserting
    function _omp_tooltip_only
        set -l cmd (commandline --current-buffer | string trim -l | string split --allow-empty -f1 ' ' | string collect)
        if test -z "$cmd"; or test "$cmd" = "$_omp_tooltip_command"
            return
        end
        set -g _omp_tooltip_command $cmd
        set -l tip (_omp_get_prompt tooltip --command=$cmd | string join '')
        test -n "$tip"; or return
        set -g _omp_current_rprompt $tip
        commandline -f repaint
    end
    #bind -M insert " " expand-abbr or self-insert _omp_tooltip_only
    set -g CDPATH . ~/projects
    # Re-load Ghostty integration after `exec fish` (only auto-injected into the first shell)
    if set -q GHOSTTY_RESOURCES_DIR; and not functions -q __ghostty_setup __ghostty_mark_prompt_start
        source "$GHOSTTY_RESOURCES_DIR/shell-integration/fish/vendor_conf.d/ghostty-shell-integration.fish"
    end
end

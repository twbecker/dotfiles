# Work around Oh My Posh vimode re-rendering on every repaint, which wipes tooltips
 #function fish_mode_prompt
 #    set -l previous_mode $POSH_VI_MODE
 #    _omp_set_vimode
 #    if test "$previous_mode" != "$POSH_VI_MODE"
 #        set -g _omp_new_prompt 1
 #    end
 #end

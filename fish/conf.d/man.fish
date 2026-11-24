# Colorized man pages via less
set -gx LESS_TERMCAP_md (set_color --bold red)          # bold: headings, options
set -gx LESS_TERMCAP_me (set_color normal)
set -gx LESS_TERMCAP_us (set_color --underline green)   # underline: arguments, paths
set -gx LESS_TERMCAP_ue (set_color normal)
set -gx LESS_TERMCAP_so (set_color --reverse yellow)    # standout: status line, search hits
set -gx LESS_TERMCAP_se (set_color normal)
set -gx LESS_TERMCAP_mb (set_color --bold cyan)         # blink

# Newer groff (Linux) emits SGR codes that bypass the variables above
set -gx GROFF_NO_SGR 1

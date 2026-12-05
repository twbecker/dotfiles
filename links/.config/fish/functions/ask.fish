function ask --description 'Ask Claude a question and get a one-shot response'
    set -l model "haiku"
    argparse "m/model=" -- $argv
    if set -q _flag_model
        set model $_q_flag_model
    end
    claude -p --model $model  --strict-mcp-config --no-session-persistence --disable-slash-commands \
        --append-system-prompt \
        "You are being run in a \"one shot\" mode from a terminal. Keep your
        response brief, use markdown lightly and keep code in fenced blocks." \
        "$argv" | glow
end

# Update WezTerm tab title with current directory
function set_tab_title() {
    printf '\033]0;%s\007' "${PWD##*/}"
}

# Update title whenever the prompt is displayed
PROMPT_COMMAND="set_tab_title${PROMPT_COMMAND:+;$PROMPT_COMMAND}"

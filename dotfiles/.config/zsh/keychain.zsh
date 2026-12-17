# Keychain / ssh-agent
if (( $+commands[keychain] )); then
    eval "$(keychain --eval --quiet --absolute --dir "$XDG_STATE_HOME/keychain")"
fi

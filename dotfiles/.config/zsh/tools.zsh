# mise
if (( $+commands[mise] )); then
    eval "$(mise activate zsh)"
fi

# Starship
if (( $+commands[starship] )); then
    eval "$(starship init zsh)"
fi

# Keychain / ssh-agent management
if (( $+commands[keychain] )); then
    eval "$(keychain --eval --quiet --absolute --dir "$XDG_STATE_HOME/keychain")"
fi

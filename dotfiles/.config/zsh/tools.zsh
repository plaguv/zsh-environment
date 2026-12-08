# mise
if (( $+commands[mise] )); then
    eval "$(mise activate zsh)"
fi

# Starship
if (( $+commands[starship] )); then
    eval "$(starship init zsh)"
fi

# fzf
if (( $+commands[fzf] )); then
    eval "$(fzf --zsh)"
fi

# Keychain / ssh-agent
if (( $+commands[keychain] )); then
    eval "$(keychain --eval --quiet --absolute --dir "$XDG_STATE_HOME/keychain")"
fi

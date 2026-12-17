# Start or reconnect to the SSH agent after interactive tools are ready.
if [[ -o interactive ]]; then
    source "$ZDOTDIR/keychain.zsh"
fi

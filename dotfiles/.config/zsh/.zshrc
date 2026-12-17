# Interactive configuration only; keep non-interactive shells lightweight.
[[ -o interactive ]] || return

source "$ZDOTDIR/tools.zsh"
source "$ZDOTDIR/completion.zsh"
source "$ZDOTDIR/history.zsh"
source "$ZDOTDIR/keybind.zsh"

# Terminals that start non-login shells skip .zlogin.
if [[ ! -o login ]]; then
    source "$ZDOTDIR/keychain.zsh"
fi

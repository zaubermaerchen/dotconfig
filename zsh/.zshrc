path=(
    $HOME/.local/bin
    $path
)
typeset -gU path

# macOS /etc/zshrc sets history defaults before this file is loaded.
HISTFILE="$XDG_STATE_HOME/zsh/history"
HISTSIZE=100000
SAVEHIST=100000

# Migrate existing history without overwriting a new history file.
if mkdir -p -- "${HISTFILE:h}"; then
    if [[ "$HISTFILE" == "$XDG_STATE_HOME/zsh/history" && ! -e "$HISTFILE" && -f "$XDG_CONFIG_HOME/zsh/.zsh_history" ]]; then
        (umask 077; cp -n -- "$XDG_CONFIG_HOME/zsh/.zsh_history" "$HISTFILE")
    fi
else
    export HISTFILE="$XDG_CONFIG_HOME/zsh/.zsh_history"
fi

setopt hist_ignore_all_dups  # 重複するコマンド行は古い方を削除
setopt hist_ignore_dups      # 直前と同じコマンドラインはヒストリに追加しない
setopt share_history         # コマンド履歴ファイルを共有する
# Initialize Homebrew before loading completion paths.
if [[ -n "$HOMEBREW_PREFIX" && -x "$HOMEBREW_PREFIX/bin/brew" ]]; then
    eval "$("$HOMEBREW_PREFIX/bin/brew" shellenv)"
elif (( $+commands[brew] )); then
    eval "$(brew shellenv)"
elif [[ -x /opt/homebrew/bin/brew ]]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
elif [[ -x /usr/local/bin/brew ]]; then
    eval "$(/usr/local/bin/brew shellenv)"
fi

autoload -Uz compinit
function dotconfig-compinit() {
    if mkdir -p -- "$XDG_CACHE_HOME/zsh"; then
        compinit -d "$XDG_CACHE_HOME/zsh/zcompdump-$ZSH_VERSION"
    else
        compinit -D
    fi
}
if (( $+commands[sheldon] )); then
    eval "$(sheldon source)"
fi
# Fall back when Sheldon is unavailable or did not initialize completion.
(( $+functions[compdef] )) || dotconfig-compinit
type starship &> /dev/null && eval "$(starship init zsh)"
type zoxide &> /dev/null && eval "$(zoxide init zsh)"
# Keep mise-managed executables ahead of shared global package binaries.
path+=("$XDG_DATA_HOME/npm/bin" "${GOBIN:-$GOPATH/bin}" "$CARGO_HOME/bin")
type mise &> /dev/null && eval "$(mise activate zsh)"

[ -f "$XDG_CONFIG_HOME/zsh/.zshrc.local" ] && source "$XDG_CONFIG_HOME/zsh/.zshrc.local"

path=(
    $HOME/.local/bin
    $path
)
typeset -gU path

setopt hist_ignore_all_dups  # 重複するコマンド行は古い方を削除
setopt hist_ignore_dups      # 直前と同じコマンドラインはヒストリに追加しない
setopt share_history         # コマンド履歴ファイルを共有する
autoload -Uz compinit
compinit

[ -f "$HOMEBREW_PREFIX/bin/brew" ] && eval "$($HOMEBREW_PREFIX/bin/brew shellenv)"
type sheldon &> /dev/null && eval "$(sheldon source)"
type starship &> /dev/null && eval "$(starship init zsh)"
type zoxide &> /dev/null && eval "$(zoxide init zsh)"
type mise &> /dev/null && eval "$(mise activate zsh)"

[ -f "$XDG_CONFIG_HOME/zsh/.zshrc.local" ] && source "$XDG_CONFIG_HOME/zsh/.zshrc.local"

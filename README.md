# dotconfig

## Ghostty

Install [Moralerspace](https://github.com/yuru7/moralerspace) and ensure the `Moralerspace Argon HW` font family is available before using `ghostty/config`. The configured font size is 14.

## Neovim

Persistent undo is enabled. Backup and swap files remain disabled; persistent undo does not recover unsaved edits after a crash. Undo history is stored in Neovim's state directory and may contain previous file contents.

## Zsh

XDG environment variables use defaults only when unset or empty. History lives in `$XDG_STATE_HOME/zsh/history`; the old `.zsh_history` is copied on first use if the new file does not exist. Close other shells before migrating to avoid missing concurrent history entries. The original file is retained for recovery. Completion dumps live in `$XDG_CACHE_HOME/zsh` and are separated by Zsh version.

## Sheldon and mise

Sheldon plugins follow upstream defaults; use `sheldon lock --update` deliberately to refresh the local lock and review changes before updating. The lock is local, not shared across machines. Global mise tools intentionally use latest; pin versions in individual projects where reproducibility matters.

## Git and global tools

Project-specific IDE settings should be ignored by each repository rather than globally. Existing global npm packages remain under the shared XDG prefix, which is independent of Node versions; reinstall packages with native dependencies when switching incompatible Node versions. npm cache is configured in npmrc. npm, Go and Cargo binary directories are appended to the interactive PATH before mise activation.

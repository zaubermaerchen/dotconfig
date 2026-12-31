# dotconfig

## Setup on macOS

1. Install the Xcode Command Line Tools (`xcode-select --install`) and [Homebrew](https://brew.sh/). Follow Homebrew's instructions to initialize its PATH in the current shell.
2. Clone this repository into `~/.config`:

   ```sh
   git clone https://github.com/zaubermaerchen/dotconfig.git "$HOME/.config"
   ```

   If that directory already contains files, back them up and reconcile them with the repository first; do not overwrite or delete existing configuration.
3. Install the packages:

   ```sh
   brew bundle --file="$HOME/.config/Brewfile"
   ```

   The Brewfile includes personal CLI tools and applications as well as configuration dependencies. Review third-party taps and trust declarations before running it. Do not use bundle cleanup to remove unrelated packages.
4. Create `~/.zshenv` with the following contents, or integrate them into the existing file without overwriting unrelated settings:

   ```zsh
   export ZDOTDIR="$HOME/.config/zsh"
   source "$ZDOTDIR/.zshenv"
   ```
5. Initialize the managed tools from a new Zsh session:

   ```sh
   mise install
   sheldon lock
   ```

   Review the mise configuration before trusting it if prompted. Restart the shell after installation.
6. Verify that the Ghostty font installed by Homebrew is available, and configure authentication, SSH keys and machine-local overrides separately.

The Brewfile is the source of truth for Homebrew package and trust declarations; generated Homebrew state is not tracked. Language runtimes are managed by mise, not Homebrew Bundle. No bootstrap script is required.

## Ghostty

The Brewfile installs [Moralerspace](https://github.com/yuru7/moralerspace) and Moralerspace HW. Ensure the `Moralerspace Argon HW` font family is available before using `ghostty/config`. The configured font size is 14.

## Neovim

Persistent undo is enabled. Backup and swap files remain disabled; persistent undo does not recover unsaved edits after a crash. Undo history is stored in Neovim's state directory and may contain previous file contents.

## Zsh

XDG environment variables use defaults only when unset or empty. History lives in `$XDG_STATE_HOME/zsh/history`; the old `.zsh_history` is copied on first use if the new file does not exist. Close other shells before migrating to avoid missing concurrent history entries. The original file is retained for recovery. Completion dumps live in `$XDG_CACHE_HOME/zsh` and are separated by Zsh version.

## Sheldon and mise

Sheldon plugins follow upstream defaults; use `sheldon lock --update` deliberately to refresh the local lock and review changes before updating. The lock is local, not shared across machines. Global mise tools intentionally use latest; pin versions in individual projects where reproducibility matters.

## Git and global tools

Project-specific IDE settings should be ignored by each repository rather than globally. Existing global npm packages remain under the shared XDG prefix, which is independent of Node versions; reinstall packages with native dependencies when switching incompatible Node versions. npm cache is configured in npmrc. npm, Go and Cargo binary directories are appended to the interactive PATH before mise activation.

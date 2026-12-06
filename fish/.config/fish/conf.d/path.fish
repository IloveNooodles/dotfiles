# Single owner of PATH. conf.d is loaded before config.fish; keep path lines here.
# mise shims first so mise-managed tools (e.g. ruby) win over macOS system ones.
set -gx PATH $HOME/.local/share/mise/shims $PATH

# Homebrew is only used on macOS.
if test (uname) = Darwin; and test -x /opt/homebrew/bin/brew
    /opt/homebrew/bin/brew shellenv fish | source
end

fish_add_path --global $HOME/.cargo/bin
fish_add_path --global $HOME/.local/bin
fish_add_path --global $HOME/.tmuxifier/bin
fish_add_path --global $HOME/.nix-profile/bin
fish_add_path --global /nix/var/nix/profiles/default/bin
if test -d /run/current-system/sw/bin
    fish_add_path --global /run/current-system/sw/bin
end
fish_add_path --global $HOME/.krew/bin
fish_add_path --global $HOME/.opencode/bin
fish_add_path --global $HOME/.kiri/bin

# pnpm
if test (uname) = Darwin
    set -gx PNPM_HOME "$HOME/Library/pnpm"
else
    set -l data_home "$HOME/.local/share"
    if set -q XDG_DATA_HOME; and test -n "$XDG_DATA_HOME"
        set data_home "$XDG_DATA_HOME"
    end
    set -gx PNPM_HOME "$data_home/pnpm"
end
fish_add_path --global $PNPM_HOME

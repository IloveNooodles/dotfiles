## Plugins
starship init fish | source
zoxide init fish | source
direnv hook fish | source
if command -q workmux
    workmux completions fish | source
end
jj util completion fish | source

fzf --fish | source

# Clear inherited __MISE_ORIG_PATH so mise captures a fresh one each shell start
# (prevents tmux from inheriting a stale path that excludes mise shims)
set -e __MISE_ORIG_PATH
mise activate fish | source
eval (tmuxifier init - fish)

# OrbStack integration on macOS.
if test (uname) = Darwin; and test -f ~/.orbstack/shell/init2.fish
    source ~/.orbstack/shell/init2.fish
end

# Pi agent model configuration (auto-load Qwen 3.5-9B)
set -gx PI_MODEL "qwen3.5-9b-the-defiant-fable-uncensored-heretic-neo-imatrix-max-mtp"
set -gx PI_PROVIDER lmstudio

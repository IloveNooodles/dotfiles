set -x ZSH "$HOME/.oh-my-zsh"

# tmuxifier
set -x TMUXIFIER_NO_COMPLETE 1
set -x EDITOR nvim

# FZF
set -Ux FZF_DEFAULT_COMMAND "fd --type f"
set -Ux FZF_CTRL_T_COMMAND "fd --type f"
set -Ux FZF_ALT_C_COMMAND "fd --type d"

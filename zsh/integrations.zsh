if (( $+commands[atuin] )); then
  eval "$(atuin init zsh)"
fi
[[ ! -r "$HOME/.bun/_bun" ]] || source "$HOME/.bun/_bun"

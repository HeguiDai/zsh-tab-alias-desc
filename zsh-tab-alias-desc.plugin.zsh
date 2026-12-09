autoload -Uz is-at-least
if ! is-at-least 5.10; then
  # Replace any cached definition before another compinit can resolve the system copy.
  (( $+functions[_command_names] )) && unfunction _command_names
  autoload -Uz +X "${${(%):-%x}:A:h}/functions/_command_names"
  return $?
fi

[[ -o interactive ]] || return 0

() {
  local marker="${XDG_CACHE_HOME:-$HOME/.cache}/zsh-tab-alias-desc-notified"
  [[ -d $marker ]] && return 0

  # Only the first shell to create the marker prints the reminder.
  if command mkdir -p -- "${marker:h}" 2>/dev/null &&
    command mkdir -- "$marker" 2>/dev/null; then
    print -ru2 -- "[zsh-tab-alias-desc] Zsh $ZSH_VERSION includes alias descriptions. You can remove zsh-tab-alias-desc plugin from your shell configuration."
  fi
}

# --- dotfiles: show cwd and git branch in prompt ---
parse_git_branch() {
  local ref dirty
  ref=$(git symbolic-ref --quiet --short HEAD 2>/dev/null || git rev-parse --short HEAD 2>/dev/null) || return
  if [[ -n "$(git status --porcelain 2>/dev/null)" ]]; then
    dirty="*"
  fi
  echo "($ref$dirty)"
}
setopt PROMPT_SUBST
PROMPT=%F{cyan}%n@%m%f

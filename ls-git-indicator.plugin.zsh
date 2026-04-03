# ls-git-indicator plugin
# Overrides ls to append an orange [git] marker to directories that are git repos
# when using long format (-l)

# Standard plugin directory detection for compatibility with all plugin managers
0="${ZERO:-${${0:#$ZSH_ARGZERO}:-${(%):-%N}}}"
0="${${(M)0:#/*}:-$PWD/$0}"

unalias ls 2>/dev/null

ls() {
  emulate -L zsh
  if [[ "$*" == *-l* ]]; then
    local dir
    for arg in "$@"; do
      [[ "$arg" != -* ]] && dir="$arg"
    done
    dir="${dir:-.}"
    local lines=() plain=() maxlen=0
    while IFS= read -r line; do
      lines+=("$line")
      local stripped=$(printf '%s' "$line" | sed $'s/\e\\[[0-9;]*m//g')
      plain+=("$stripped")
      (( ${#stripped} > maxlen )) && maxlen=${#stripped}
    done < <(CLICOLOR_FORCE=1 command ls -G "$@")
    local i
    for (( i=1; i<=${#lines[@]}; i++ )); do
      local line="${lines[$i]}"
      local stripped="${plain[$i]}"
      local name="${stripped##* }"
      if [[ "$stripped" == d* ]] && [[ "$name" != "." ]] && [[ "$name" != ".." ]] && [[ -d "$dir/$name/.git" ]]; then
        local pad=$(( maxlen - ${#stripped} ))
        printf '%s%*s  \e[38;5;214m[git]\e[0m\n' "$line" "$pad" ""
      else
        printf '%s\n' "$line"
      fi
    done
  else
    command ls -G "$@"
  fi
}

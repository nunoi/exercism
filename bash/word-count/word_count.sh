#!/usr/bin/env bash

main () {
  declare -A words
  args="${*,,}"
  args=${args//[![:alnum:]\']/ }
  for a in $args; do
    w=${a/#\'/}
    w=${w/%\'/}
    [ -z "$w" ] && continue
    declare -i cnt=${words[$w]}
    cnt+=1
    words[$w]=$cnt
  done
  for w in "${!words[@]}"; do
    printf "%s: %s\n" "$w" "${words[$w]}"
  done
}

main "$@"


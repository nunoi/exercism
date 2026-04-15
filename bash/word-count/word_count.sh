#!/usr/bin/env bash

main () {
  declare -A words
  args=${@,,}
  args=${args//[![:alnum:]\']/ }
  args=${args//^\'/}
  args=${args//\'$/}
  if [[ args =~ \'\w*\' ]]; then
    echo "Match!!!"
    echo ${BASH_REMATCH[0]}
  fi
  echo $args
  exit
  for i in $args; do
    declare -i cnt=${words[$i]}
    cnt+=1
    words[$i]=$cnt
  done
  for w in ${!words[@]}; do
    printf "%s: %s\n" $w ${words[$w]}
  done
}

main "$@"


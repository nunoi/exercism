#!/usr/bin/env bash

main () {
  s=$1
  declare -i offset=$2
  printf "%s - %d\n" "$1" "'$1"
  for c in $s; do
    declare -i chr="'$c"
    newchr=$(( chr + offset ))
    printf "%s %d - %s %d\n" "$c" "'$c" "meh" "$newchr"
  done
}

main "$@"


#!/usr/bin/env bash

main () {
  proverb="For want of a IT1 the IT2 was lost."

  [ $# -eq 0 ] && exit
  args=( "$@" )

  for (( i = 0; i < $# - 1; i++ )); do
    it1="${args[$i]}"
    it2="${args[$i+1]}"
    s=${proverb/IT1/"$it1"}
    s=${s/IT2/"$it2"}
    printf "%s\n" "$s"
  done
  printf "And all for the want of a %s.\n" "${args[0]}"
}

main "$@"

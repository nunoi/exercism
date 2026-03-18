#!/usr/bin/env bash

# inspired (copied?) from glennj's solution
main () {
  for (( i = 1, j = 2; i < $#; i++, j++ )); do
    printf "For want of a %s the %s was lost.\n" "${!i}" "${!j}"
  done
  [[ -n $1 ]] && printf "And all for the want of a %s.\n" "$1" || :
}

main "$@"

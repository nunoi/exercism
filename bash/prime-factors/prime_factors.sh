#!/usr/bin/env bash

main () {
  pf=()
  num=$1
  declare -i i=2
  while (( i <= num )); do
    (( num % i == 0 )) && num=$(( num/i )) && pf+=( "$i" ) && continue
    i+=1
  done
  echo "${pf[@]}"
}

main "$@"


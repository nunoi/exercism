#!/usr/bin/env bash

main () {
  [ $# -ne 1 ] && printf "wrong number of arguments" && exit 1
  [ $1 -lt 1 ] && printf "Error: Only positive numbers are allowed" && exit 1

  declare -i num=$1

  cnt=0

  while [ $num -ne 1 ]; do
    if (( num % 2 == 0 )); then
      num=$num/2
    else
      num=$(( num * 3 + 1 ))
    fi
    cnt=$(( cnt + 1 ))
  done
  printf "%s\n" $cnt
}

main "$@"

#!/usr/bin/env bash

main () {
  declare -A num=()
  str=$1

  for k in A C G T; do
    len=${#str}
    str=${str//$k/}
    num[$k]=$(( len - ${#str} ))
  done

  [ ${#str} -gt 0 ] && printf "Invalid nucleotide in strand" && exit 1
  for k in A C G T; do
    printf "%s: %s\n" $k "${num[$k]}"
  done
}

main "$@"


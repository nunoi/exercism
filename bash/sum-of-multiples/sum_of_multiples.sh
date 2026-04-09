#!/usr/bin/env bash

main () {
  level=$1
  shift
  read -r -a bases <<< "$@"
  declare -A mults
  for b in "${bases[@]}"; do
    (( b == 0 )) && continue
    declare -i bb=$b
    while (( bb < level )); do
      mults["$bb"]="$bb"
      bb+="$b"
    done
  done
  declare -i sum=0
  for m in "${mults[@]}"; do
    sum+=$m
  done
  echo $sum
}

main "$@"

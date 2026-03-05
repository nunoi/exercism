#!/usr/bin/env bash

main () {
  declare -A chars
  str_orig="${1//[^[:alnum:]]}"
  str=${str_orig,,}  
  len=${#str}
  for (( i = 0; i < len; i++ )); do
    c=${str:i:1}
    chars[$c]="1"
  done
  [ $len -eq ${#chars[@]} ] && echo "true" && exit 0
  echo "false"
}

main "$@"

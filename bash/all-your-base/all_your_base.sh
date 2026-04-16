#!/usr/bin/env bash

main () {
  [ $# -ne 3 ] && echo "no arguments given" && exit 1
  b1="$1"
  b2="$3"
  num="$2"
  (( b1 < 2 )) && echo "starting base must be greater or equal to 2" && exit 2
  (( b2 < 2 )) && echo "output base must be greater or equal to 2" && exit 2
  (( b1 == b2 )) && echo "bases cannot be the same" && exit 3
  [[ -z $num ]] && echo "invalid number to convert" && exit 4
  # read -r -a inum <<< $num
  # check if number to convert is valid
  for n in ${num[@]}; do
    (( n < 0 )) || (( n > b1 - 1 )) && echo "invalid number to convert" && exit 4
  done
  printf "input base: %s - output base: %s - number to convert: %s\n" $b1 $b2 "$num"
}

main "$@"

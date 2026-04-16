#!/usr/bin/env bash

main () {
  [ $# -ne 3 ] && echo "no arguments given" && exit 1
  inb="$1"
  outb="$3"
  num="$2"
  (( inb < 2 )) && echo "starting base must be greater or equal to 2" && exit 2
  (( outb < 2 )) && echo "output base must be greater or equal to 2" && exit 2
  (( inb == outb )) && echo "bases cannot be the same" && exit 3
  [[ -z $num ]] && echo "invalid number to convert" && exit 4
  read -r -a inum <<< $num
  # check if number to convert is valid
  for n in ${num[@]}; do
    (( n < 0 )) || (( n > inb - 1 )) && echo "invalid number to convert" && exit 4
  done
  printf "input base: %s - output base: %s - number to convert: %s\n" $inb $outb "$num"
}

main "$@"

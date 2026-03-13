#!/usr/bin/env bash

fail () {
  printf "Invalid number.  [1]NXX-NXX-XXXX N=2-9, X=0-9" && exit 1
}

main () {
  pn=${1//[^0-9]/}
  pn=${pn/#1/}
  [ "${pn:0:1}" -lt 2 ] || [ "${pn:3:1}" -lt 2 ] || [ ${#pn} -ne 10 ] && fail
  printf "%s\n" "$pn"
}

main "$@"

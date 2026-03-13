#!/usr/bin/env bash

main () {
  pn=$1
  pn=${pn//[\(\).-]/}
  pn=${pn/#+1/}
  pn=${pn/#1/}
  pn=${pn// /}
  if [[ "$pn" =~ ^([2-9]{1}[0-9]{2})([2-9]{1}[0-9]{2})([[:digit:]]{4})$ ]]; then
    BASH_REMATCH[0]=''; IFS=''; echo "${BASH_REMATCH[*]}"
  else
    printf "Invalid number.  [1]NXX-NXX-XXXX N=2-9, X=0-9"
    exit 1
  fi
}

main "$@"

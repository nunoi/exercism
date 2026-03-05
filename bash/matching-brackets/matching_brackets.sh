#!/usr/bin/env bash

main () {
  oldlen=${#1}
  str=${1//[\{\}]/}
  newlen=${#str}
  diff=$(( oldlen - newlen ))
  [ $(( diff % 2 )) -ne 0 ] && echo "false" && exit
  str=${1//[\[\]]/}
  newlen=${#str}
  diff=$(( oldlen - newlen ))
  [ $(( diff % 2 )) -ne 0 ] && echo "false" && exit
  str=${1//[\(\)]/}
  newlen=${#str}
  diff=$(( oldlen - newlen ))
  [ $(( diff % 2 )) -ne 0 ] && echo "false" && exit
  echo "true"
}

main "$@"

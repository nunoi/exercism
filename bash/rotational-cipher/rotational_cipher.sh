#!/usr/bin/env bash

declare -i offset=0

chr () {
  printf -v val %o "$1"; printf "\\$val\n"
}

ord () {
  printf "%d" "'$1"
}

rot () {
  declare -i umin=65
  declare -i umax=90
  declare -i lmin=97
  declare -i lmax=122
  ord=$( ord $1 )
  neword=$(( ord + offset ))
  [ $ord -le $umax ] && [ $neword -gt $umax ] && neword=$(( $neword - 26 ))
  [ $ord -ge $lmin ] && [ $neword -gt $lmax ] && neword=$(( $neword - 26 ))
  chr $neword
}

main () {
  s=$1
  offset=$2
  for (( i = 0; i < ${#s}; i++ )); do
    c=${s:i:1}
    if [[ $c =~ [A-Za-z] ]]; then
      printf "%s" "$( rot ${s:i:1} )"
    else
      printf "%s" "$c"
    fi
  done
  # echo
}

main "$@"


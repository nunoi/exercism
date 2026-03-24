#!/usr/bin/env bash

chr () {
  printf -v val %o "$1"; printf "\\$val\n"
}

ord () {
  printf "%d" "'$c"
}

cipher () {
  res=$(( $1 + $2 ))
  limu=90
  liml=122
  [ $res -gt $liml ] && res=$(( res-26 )) && echo $res && exit
  [ $1 -lt $limu ] && [ $res -gt $limu ] && res=$(( res-26 )) && echo $res && exit
  echo $res
}

main () {
  s=$1
  declare -i offset=$2
  # printf "%s - %d\n" "$1" "'$1"
  # set -x
  for c in $s; do
    ordc=$( ord $c )
    neword=$( cipher $ordc $offset )
    newchr=$( chr $neword )
    # printf "%s %d - %s %d\n" "$c" "'$c" "$newchr" "$neword"
    printf "%s" $newchr
  done
}

main "$@"


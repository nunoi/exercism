#!/usr/bin/env bash

main () {
  oldlen=${#1}
  echo $oldlen
  declare -i sql
  declare -i sqr
  declare -i cl
  declare -i cr
  declare -i pl
  declare -i pr
  s=$1
  set -x
  for (( i = 0; i < oldlen; i++)); do
    printf "%s\n" ${s:i:1}
    c=${s:i:1}
    [ $c == '[' ] && sql+=1
    [ $c == ']' ] && sqr+=1
    [ $c == '{' ] && cl+=1
    [ $c == '}' ] && cr+=1
    [ $c == '(' ] && pl+=1
    [ $c == ')' ] && pr+=1
  done
  echo "sql" $sql
  echo "sqr" $sqr
  echo "cl" $cl
  echo "cr" $cr
  echo "pl" $pl
  echo "pr" $pr
  (( sql != sqr )) && echo "error" && exit 1
}

main "$@"

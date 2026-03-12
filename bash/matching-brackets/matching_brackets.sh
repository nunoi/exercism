#!/usr/bin/env bash

main () {
  declare -A brackets=(
    ['{']='}'
    ['[']=']'
    ['(']=')'
  )

  # for k in ${!brackets[@]}; do
  #   printf "k: %s v: %s\n" $k ${brackets[$k]}
  # done
  # exit
  
  str=$1
  echo $str
  oldlen=${#str}
  echo $oldlen
  for (( i = 0; i < oldlen; i++ )); do
    c=${str:i:1}
    if [[ $c =~ (\{)|(\[)|(\() ]]; then
      o=${BASH_REMATCH[0]}
      printf "%s -> %s\n" $o ${brackets[$o]}
      new=${str:i+1}
      newlen=${#new}
      newstart=$i
      for (( k = newlen; k > i; k-- )); do
        cc=${str:newstart+k:1}
        echo "cc: $cc"
        if [[ $cc =~ (\})|(\])|(\)) ]]; then
          printf "MATCH: %s\n" $cc
        fi
      done
    fi
  done
}

main "$@"

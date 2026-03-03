#!/usr/bin/env bash

main () {
  n=$1
  declare -i pc=0
  while [ $n -gt 0 ]; do
    pc=$(( pc + (n & 1) ))
    n=$(( n>>1 ))
  done
  printf "%s\n" $pc
}

main "$@"

#!/usr/bin/env bash

main () {
  declare -i res=1
  while (( res * res < $1 )); do
    res+=1
  done
  echo $res
}

main "$@"

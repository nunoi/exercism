#!/usr/bin/env bash

main () {
  pf=()
  num=$1
  declare -A primes
  for (( i = 2; i <= num; i++ )); do
    primes[$i]=0
  done
  for (( i = 2; i < num; i++ )); do
    if (( primes[$i] == 0 )); then
      for (( k = i + i; k <= num; k += i )); do
        primes[$k]=1
        # printf "i=%s k=%s\n" $i $k
      done
    fi
  done
  for (( i = 2; i <= num; i++ )); do
    # echo ${primes[$i]}
    if [ ${primes[$i]} -eq 0 ]; then
      # echo $i
      list+=( $i )
    fi
  done
  IFS='' echo ${list[@]}
}

main "$@"


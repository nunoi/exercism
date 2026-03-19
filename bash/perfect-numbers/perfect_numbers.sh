#!/usr/bin/env bash

# get divisors up to sqrt of the number as well as their multiples
# e.g. if 2 is divisor then n/2 is also.
# Associative array is used to avoid repetitions
get_divisors () {
  declare -A div=( [1]=0 )
  for (( i = 2; i*i <= $1; i++ )); do
    if (( $1 % i == 0 )); then
      div[$i]=0
      facs=$(( $1/i ))
      div[$facs]=0
    fi
  done
  echo "${!div[@]}"
}

main () {
  [[ -z $1 ]] && printf "Usage: perfect_numbers.sh <number>" && exit 1
  [[ $1 -le 0 ]] && printf "Classification is only possible for natural numbers." && exit 1
  res=$( get_divisors $1 )
  declare -i sum=0
  for i in $res; do
    sum+=$i
  done
  (( $1 == 1 )) && echo "deficient" && exit 0
  (( sum == $1 )) && echo "perfect" && exit 0
  (( sum < $1 )) && echo "deficient" && exit 0
  (( sum > $1 )) && echo "abundant" && exit 0
}

main "$@"
   

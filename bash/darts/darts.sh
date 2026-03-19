#!/usr/bin/env bash

main () {
  [ $# -lt 2 ] && echo "Usage: darts.sh <x> <y>" && exit 1
  [[ ! $1 =~ ^[+-]?[0-9]+([.][0-9]+)?$ ]] && echo "$1 is not a number" && exit 2
  [[ ! $2 =~ ^[+-]?[0-9]+([.][0-9]+)?$ ]] && echo "$2 is not a number" && exit 2
  x=$1
  y=$2
  d=$( echo "sqrt(($x^2) + ($y^2))" | bc -l )
  [ $(echo "$d > 10" | bc -l) -eq 1 ] && echo 0 && exit
  [ $(echo "$d > 5" | bc -l) -eq 1 ] && echo 1 && exit
  [ $(echo "$d > 1" | bc -l) -eq 1 ] && echo 5 && exit
  [ $(echo "$d >= 0" | bc -l) -eq 1 ] && echo 10 && exit
  
}

main "$@"

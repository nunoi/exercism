#!/usr/bin/env bash

main () {
  type=$1
  # I remove '0.' from floats - works only if all sides are floats
  a=${2/0./}
  b=${3/0./}
  c=${4/0./}
  (( a==0 || b==0 || c==0 )) && echo "false" && exit
  (( a+b<c || b+c<a || a+c<b )) && echo "false" && exit
  case $type in
    "equilateral")
      (( a==b && a==c )) && echo "true" && exit
      echo "false"
      ;;
    "isosceles")
      (( a==b || a==c || b==c )) && echo "true" && exit
      echo "false"
      ;;
    "scalene")
      (( a!=b && a!=c && b!=c)) && echo "true" && exit
      echo "false"
      ;;
  esac
}

main "$@"


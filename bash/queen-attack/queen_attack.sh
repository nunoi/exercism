#!/usr/bin/env bash

fail () {
  echo "$1"
  exit 1
}

main () {
  local IFS=","
  read -r wx wy <<< "$2"
  read -r bx by <<< "$4"
  (( wx == bx && wy == by )) && fail "same position"
  (( wx < 0 || bx < 0 )) && fail "row not positive"
  (( wy < 0 || by < 0 )) && fail "column not positive"
  (( wx > 7 || bx > 7 )) && fail "row not on board"
  (( wy > 7 || by > 7 )) && fail "column not on board"
  attack="false"
  (( wx == bx || wy == by )) && attack="true"
  d_x=$(( wx - bx )) && d_y=$(( wy - by )) && d_x=${d_x/-/} && d_y=${d_y/-/}
  (( d_x == d_y )) && attack="true"
  echo $attack
}

main "$@"


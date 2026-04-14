#!/usr/bin/env bash

declare -a song1=(
  first
  second
  third
  fourth
  fifth
  sixth
  seventh
  eighth
  ninth
  tenth
  eleventh
  twelfth
)

declare -a song2=(
  "a Partridge in a Pear Tree."
  "two Turtle Doves, and "
  "three French Hens, "
  "four Calling Birds, "
  "five Gold Rings, "
  "six Geese-a-Laying, "
  "seven Swans-a-Swimming, "
  "eight Maids-a-Milking, "
  "nine Ladies Dancing, "
  "ten Lords-a-Leaping, "
  "eleven Pipers Piping, "
  "twelve Drummers Drumming, " 
)

main () {
  start=$(($1 - 1))
  end=$(($2 - 1))

  for (( i = start; i <= end; i++ )); do
    printf "On the %s day of Christmas my true love gave to me: " "${song1[$i]}"
    for (( k = i; k >= 0; k-- )); do
      printf "%s" "${song2[$k]}"
    done
    printf "\n"
  done
}

main "$@"

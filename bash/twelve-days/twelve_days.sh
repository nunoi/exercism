#!/usr/bin/env bash

text="On the %TXT1% day of Christmas my true love gave to me: y%TXT2%."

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
  "a Partridge in a Pear Tree".
  "two Turtle Doves, and a Partridge in a Pear Tree".
  "three French Hens, two Turtle Doves, and a Partridge in a Pear Tree".
  "four Calling Birds, three French Hens, two Turtle Doves, and a Partridge in a Pear Tree".
  "five Gold Rings, four Calling Birds, three French Hens, two Turtle Doves, and a Partridge in a Pear Tree".
  "six Geese-a-Laying, five Gold Rings, four Calling Birds, three French Hens, two Turtle Doves, and a Partridge in a Pear Tree".
  "seven Swans-a-Swimming, six Geese-a-Laying, five Gold Rings, four Calling Birds, three French Hens, two Turtle Doves, and a Partridge in a Pear Tree".
  "eight Maids-a-Milking, seven Swans-a-Swimming, six Geese-a-Laying, five Gold Rings, four Calling Birds, three French Hens, two Turtle Doves, and a Partridge in a Pear Tree".
  "nine Ladies Dancing, eight Maids-a-Milking, seven Swans-a-Swimming, six Geese-a-Laying, five Gold Rings, four Calling Birds, three French Hens, two Turtle Doves, and a Partridge in a Pear Tree".
  "ten Lords-a-Leaping, nine Ladies Dancing, eight Maids-a-Milking, seven Swans-a-Swimming, six Geese-a-Laying, five Gold Rings, four Calling Birds, three French Hens, two Turtle Doves, and a Partridge in a Pear Tree".
  "eleven Pipers Piping, ten Lords-a-Leaping, nine Ladies Dancing, eight Maids-a-Milking, seven Swans-a-Swimming, six Geese-a-Laying, five Gold Rings, four Calling Birds, three French Hens, two Turtle Doves, and a Partridge in a Pear Tree".
  "twelve Drummers Drumming, eleven Pipers Piping, ten Lords-a-Leaping, nine Ladies Dancing, eight Maids-a-Milking, seven Swans-a-Swimming, six Geese-a-Laying, five Gold Rings, four Calling Birds, three French Hens, two Turtle Doves, and a Partridge in a Pear Tree." 
)

main () {
  start=$(($1 - 1))
  end=$(($2 - 1))

  # echo $start - $end

  for (( i = start; i <= end; i++ )); do
    printf "On the %s day of Christmas my true love gave to me: " "${song1[$i]}"
    printf "%s\n" "${song2[$i]}"
  done
}

main "$@"

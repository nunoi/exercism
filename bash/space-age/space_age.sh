#!/usr/bin/env bash

declare -A periods=(
  [Mercury]=0.2408467
  [Venus]=0.61519726
  [Earth]=1.0
  [Mars]=1.8808158
  [Jupiter]=11.862615
  [Saturn]=29.447498
  [Uranus]=84.016846
  [Neptune]=164.79132
)

main () {
  [[ $# != 2 ]] && exit 1
  planet=$1
  age=$2
  year=31557600
  period=${periods[$planet]}
  [[ -z $period ]] && echo "not a planet" && exit 2
  spage=$( echo "scale=3; $age / ($period * $year)" | bc -l )
  printf "%.2f\n" "$spage"
}

main "$@"

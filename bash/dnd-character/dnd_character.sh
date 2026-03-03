#!/usr/bin/env bash

get_score () {
  declare -i sc=0
  declare -i low=6
  for (( i = 0; i < 4; i++)); do
    roll=$(( RANDOM % 6 + 1 ))
    if (( roll < low )); then
      low=$roll
    fi
    sc+=$roll
  done
  sc=$(( sc - low ))
  echo $sc
}

get_mod () {
    round=0
    mod=$(( $1 - 10 ))
    [ $mod -lt 0 ] && round=-1
    mod=$(( (mod + round) / 2 ))
    echo $mod
}

main () {
  declare -A abilities=(
    [strength]=0
    [dexterity]=0
    [constitution]=0
    [intelligence]=0
    [wisdom]=0
    [charisma]=0
  )


  if [ "$1" == "modifier" ]; then
    mod=$( get_mod $2 )
    echo $mod
    exit 0
  fi

  for ab in ${!abilities[@]}; do
    abilities[$ab]=$( get_score )
  done

  modifier=$( get_mod abilities["constitution"] )
  hitpoints=$(( 10 + modifier ))

  if [ "$1" == "generate" ]; then
    for ab in ${!abilities[@]}; do
      printf "%s %s\n" $ab ${abilities[$ab]}
    done
    printf "hitpoints %s\n" $hitpoints
  fi

}

main "$@"


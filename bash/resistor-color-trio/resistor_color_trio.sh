#!/usr/bin/env bash

colors=(
    black
    brown
    red
    orange
    yellow
    green
    blue
    violet
    grey
    white
)

get_color () {
    len=${#colors[@]}
    for (( i=0; i<len; i++)); do
        if [ $1 == ${colors[$i]} ]; then
            echo $i
        fi
    done
}

main () {
    unit="ohms"
    declare -i res=0
    for (( i = 1; i <= 2; i++ )); do
      c=$(get_color ${!i})
      if [ -z $c ]; then
          printf "invalid color\n"
          exit 1
      fi
      res+=$(( $c * 10**(2-i) ))
    done
    tmp=$(get_color $3)
    [ -z $tmp ] && printf "invalid color" && exit 1
    res=$(( res * 10**tmp ))
    (( res / 1000000000 > 1 )) && unit="gigaohms" && res=res/1000000000
    (( res / 1000000 > 1 )) && unit="megaohms" && res=res/1000000
    (( res / 1000 > 1 )) && unit="kiloohms" && res=res/1000
    printf "%s %s\n" $res $unit
}

main "$@"

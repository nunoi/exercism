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
    n=${#@}
    for (( i = 1; i <= 2; i++ )); do
      c=$(get_color ${!i})
      if [ -z $c ]; then
          printf "invalid color\n"
          exit 1
      fi
      res+=$c
    done
    len=${#res}
    if [ ${res:0:1} -eq 0 ]; then
        res=${res:1:len}
    fi
    printf "%s\n" $res
}

main "$@"

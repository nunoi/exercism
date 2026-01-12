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
    if [ $1 == "colors" ]; then
        for c in "${colors[@]}"; do
            printf "%s\n" $c
        done
    fi
    if [ $1 == "code" ]; then
        res=$(get_color $2)
        printf "%s\n" $res
    fi
}

main "$@"

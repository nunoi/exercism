#!/usr/bin/env bash

usage () {
    echo "Usage: leap.sh <year>"
    exit 1
}

main () {
    [ -z $1 ] && usage
    [ $# -ne 1 ] && usage
    y=$1
    if ! [[ $y =~ ^[0-9]+$ ]];
       then usage
    fi
    [ $(( y % 100 )) -eq 0 ] && [ $(( y % 400 )) -ne 0 ] && printf "false" && exit
    [ $(( y % 4 )) -eq 0 ] && printf "true" && exit
    [ $(( y % 400 )) -eq 0 ] && printf "true" && exit
    printf "false"
}

main "$@"

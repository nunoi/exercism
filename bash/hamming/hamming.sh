#!/usr/bin/env bash

main () {
    #set -x
    len=${#1}
    [ ${#@} -lt 2 ] && echo "Usage: hamming.sh <string1> <string2>" && exit 1
    [ ! -n $1 ] && [ ! -n $2 ] && echo "Usage: hamming.sh <string1> <string2>" && exit 1
    [ ${#2} -ne $len ] && echo "strands must be of equal length" && exit 2

    declare -i ham=0
    for ((i=0; i<len; i++)); do
        [ "${1:i:1}" != "${2:i:1}" ] && ham+=1
    done
    printf "%s\n" $ham
}

main "$@"

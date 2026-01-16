#!/usr/bin/env bash

main () {
    input=$1
    span=$2
    size=${#input}
    declare -a out
    [ -z $1 ] && echo "series cannot be empty" && exit 1
    [ $span -gt $size ] && echo "slice length cannot be greater than series length" && exit 1
    [ $span -lt 0 ] && echo "slice length cannot be negative" && exit 1
    [ $span -eq 0 ] && echo "slice length cannot be zero" && exit 1
    for (( i=0; i<=size-span; i++ )); do
        out+=( "${input:i:span}" )
    done
    printf "${out[*]}"
}

main "$@"

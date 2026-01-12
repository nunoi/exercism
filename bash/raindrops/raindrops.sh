#!/usr/bin/env bash

main () {
    [ $(( $1 % 3 )) -eq 0 ] && s+="Pling"
    [ $(( $1 % 5 )) -eq 0 ] && s+="Plang"
    [ $(( $1 % 7 )) -eq 0 ] && s+="Plong"
    printf "%s\n" ${s:-$1}
}

main "$@"

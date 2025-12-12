#!/usr/bin/env bash

main () {
    [[ "$1" = "total" ]] && echo "2^64 - 1" | bc && exit 0
    (( $1 <= 0 || $1 > 64 )) && echo "Error: invalid input" && exit 1

    grains=$(( 2 ** ($1 - 1) ))
    echo ${grains#-}
}

main "$@"

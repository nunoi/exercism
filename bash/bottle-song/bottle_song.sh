#!/usr/bin/env bash

main () {
    declare -a song=(
        "Ten green bottles hanging on the wall,"
        "Ten green bottles hanging on the wall,"
        "And if one green bottle should accidentally fall,"
        "There'll be nine green bottles hanging on the wall."
    )

    declare -a num=(
        "Ten"
        "Nine"
        "Eight"
        "Seven"
        "Six"
        "Five"
        "Four"
        "Three"
        "Two"
        "One"
    )

    # for (( i = 0; i < ${#num[@]}; i++ )); do
    for (( i = 0; i < 2; i++ )); do
        for (( k = 0; k <= ${#song[@]}; k++ )); do
            orig=${num[0]}
            new=${num[i+1]}
            printf "orig: %s    new: %s\n" $orig $new
            s="${song[k]}"
            printf "%s\n" "${s/$orig/$new}"
            #printf "%s\n" "${s}"
        done
    done
}

main "$@"


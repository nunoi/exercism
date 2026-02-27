#!/usr/bin/env bash

main () {
    declare -a song=(
        "sub1 green bottles hanging on the wall,"
        "sub1 green bottles hanging on the wall,"
        "And if one green bottle should accidentally fall,"
        "There'll be sub2 green bottles hanging on the wall."
    )

    declare -a num=(
        "One no"
        "Two one"
        "Three two"
        "Four three"
        "Five four"
        "Six five"
        "Seven six"
        "Eight seven"
        "Nine eight"
        "Ten nine"
    )

    start=9 # 10 - 1
    stop=0
    
    [ $# -ne 2 ] && printf "2 arguments expected" && exit 1
    [ $2 -gt $1 ] && printf "cannot generate more verses than bottles" && exit 1
    [ $# -eq 2 ] && start=$(( $1 - 1 )) && count=$2 && stop=$(( start - count + 1 ))

    for (( i = start; i >= stop; i-- )); do
        item=${num[i]}
        set -- $item
        for (( k = 0; k <= ${#song}; k++ )); do
            s="${song[k]}"
            [ $i -eq 1 ] && [ $k -eq 3 ] && s=${s/bottles/bottle}
            [ $i -eq 0 ] && [ $k -lt 2 ] && s=${s/bottles/bottle}
            [ $k -lt 2 ] && printf "%s\n" "${s/sub1/$1}" && continue
            [ $k -eq 3 ] && printf "%s\n" "${s/sub2/$2}" && continue
            [ $k -eq 2 ] && printf "%s\n" "${s}"
        done
        printf "\n"
    done
}

main "$@"


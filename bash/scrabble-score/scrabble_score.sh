#!/usr/bin/env bash

score_letter () {
    letter=${1^^}
    case $letter in
        A|E|I|O|U|L|N|R|S|T)
            echo 1
            exit;;
        D|G)
            echo 2
            exit;;
        B|C|M|P)
            echo 3
            exit;;
        F|H|V|W|Y)
            echo 4
            exit;;
        K)
            echo 5
            exit;;
        J|X)
            echo 8
            exit;;
        Q|Z)
            echo 10
            exit;;
    esac
}

main () {
    input="$1"
    len=${#input}
    declare -i score=0
    for (( i = 0; i < len; i++ )); do
        #printf "%s\n" ${input:i:1}
        score+=$( score_letter ${input:i:1} )
    done
    printf "%s\n" "$score"
}

main "$@"

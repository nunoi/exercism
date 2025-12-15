#!/usr/bin/env bash

declare -a this=(
    "This is the house that Jack built."
    "This is the malt"
    "This is the rat"
    "This is the cat"
    "This is the dog"
    "This is the cow with the crumpled horn"
    "This is the maiden all forlorn"
    "This is the man all tattered and torn"
    "This is the priest all shaven and shorn"
    "This is the rooster that crowed in the morn"
    "This is the farmer sowing his corn"
    "This is the horse and the hound and the horn"
)

declare -a that=(
    "that belonged to the farmer sowing his corn"
    "that kept the rooster that crowed in the morn"
    "that woke the priest all shaven and shorn"
    "that married the man all tattered and torn"
    "that kissed the maiden all forlorn"
    "that milked the cow with the crumpled horn"
    "that tossed the dog"
    "that worried the cat"
    "that killed the rat"
    "that ate the malt"
    "that lay in the house that Jack built." #len_that
)
main () {
    [ $# -ne 2 ] && printf "invalid" && exit 1
    [ $1 -lt 1 ] && printf "invalid" && exit 1
    [ $2 -gt 12 ] && printf "invalid" && exit 1
    [ $1 -gt $2 ] && printf "invalid" && exit 1

    len_that=${#that[@]}
    nr_verses=$(($2-$1+1))
    for ((k=$1; k<=$2; k++)); do
        printf "%s\n" "${this[$k-1]}"
        if [ $k -gt 1 ]; then
            for ((i=len_that-$k+1; i<len_that; i++)); do
                printf "%s\n" "${that[$i]}"
            done
        fi
        printf "\n"
    done
}

main "$@"

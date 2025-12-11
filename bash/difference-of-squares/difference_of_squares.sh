#!/usr/bin/env bash

square_of_sum () {
    declare -i res=0
    for ((i=1; i<=$1; i++)); do
        res+=i
    done
    echo $(( res**2 ))
}

sum_of_squares () {
    declare -i res=0
    for ((i=1; i<=$1; i++)); do
        res+=$(( i**2 ))
    done
    echo $res
}

main () {
    op=$1
    num=$2

    case $op in
        "square_of_sum")
            result=$(square_of_sum $num)
            printf "%s\n" $result
            ;;
        "sum_of_squares")
            result=$(sum_of_squares $num)
            printf "%s\n" $result
            ;;
        "difference")
            sqsum=$(square_of_sum $num)
            sumsq=$(sum_of_squares $num)
            diff=$(( sqsum-sumsq ))
            printf "%s\n" $diff
            ;;
    esac
}

main "$@"

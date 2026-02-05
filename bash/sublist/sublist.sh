#!/usr/bin/env bash

decode_list() {
    a=$1
    a=${a/[/}
    a=${a/]/}
    IFS=',' read -r -a numbers <<< "$a"
    echo ${numbers[@]}
}

main () {
    list1=($(decode_list "$1"))
    list2=($(decode_list "$2"))
    #printf "%q\n" "$IFS"
    n1=${#list1[@]}
    n2=${#list2[@]}
    if (( n1 == 0 )); then
        (( n2 == 0 )) && { echo "equal"; exit; } || { echo "sublist"; exit; }
    fi
    (( n2 == 0 )) && { echo "superlist"; exit; }

    if (( n1 <= n2 )); then
        smaller=(${list1[@]})
        bigger=(${list2[@]})
        reversed=false
    else
        smaller=(${list2[@]})
        bigger=(${list1[@]})
        reversed=true
    fi
    for (( k = 0; k <= ${#bigger[@]} - ${#smaller[@]}; k++)); do
        match=true
        for (( i = 0; i < ${#smaller[@]}; i++)); do
            if (( bigger[i + k] != smaller[i] )); then
                match=false
                break
            fi
        done
        if $match; then
            break
        fi
    done
    if ! $match; then
        echo "unequal"
        exit
    fi
    if $match && ! $reversed; then
        if (( n1 == n2 )); then
            echo "equal"
            exit
        fi
        echo "sublist"
        exit
    fi
    if $match && $reversed; then
        echo "superlist"
        exit
    fi
}

main "$@"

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
    ## find first match
    for k in ${!bigger[@]}; do
        if (( ${smaller[0]} == bigger[k] )); then
            firstmatch=$k
            break
        fi
    done
    for (( i = 0; i < n1; i++ )); do
        contained=true
        printf "small[%s]: %s ------ big[%s]: %s\n" $i ${smaller[$i]} $firstmatch ${bigger[i+firstmatch]}
        if (( ${#smaller[@]} <= i )); then
            break
        fi
        if (( ${smaller[i]} != ${bigger[i+firstmatch]} )); then
            contained=false
            #break
        fi
    done
        ## cycle remaining items one by one
        # for k in ${bigger[@]}; do
        #     if (( i == k )); then
        #         contained=true
        #         break
        #     fi
        # done
        # # echo "contained: $contained"
        # if $contained; then
        #     continue
        # fi
        # if ! $contained; then
        #     break
        # fi
    if ! $contained; then
        echo "unequal"
        exit
    fi
    if $contained && ! $reversed; then
        if (( n1 == n2 )); then
            echo "equal"
            exit
        fi
        echo "sublist"
        exit
    fi
    if $contained && $reversed; then
        echo "superlist"
        exit
    fi
}

main "$@"

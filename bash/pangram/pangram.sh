#!/usr/bin/env bash

main () {
    s=${*,,}
    len=${#s}
    #printf "%s\n" "$s"
    # re='([a-z])(?!.*\1)'
    # if [[ "$s" =~ $re ]]; then
    #     printf "%s\n" $BASH_REMATCH
    # fi

    declare -A letters
    for (( i=0; i<len; i++ )); do
        c=${s:i:1}
        if ! [[ $c =~ ^[a-zA-Z]+$ ]];
           then continue
        fi
        if [ ! -v letters[$c] ]; then
            letters[$c]=1
        fi
    done
    if [ ${#letters[@]} -eq 26 ]; then
        printf "true\n"
    else
        printf "false\n"
    fi
    exit 0
}

 main "$@"

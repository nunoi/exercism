#!/usr/bin/env bash

main () {
    len=${#1}
    declare -i res=0
    for (( i=0; i<len; i++)); do
        k=${1:i:1}
        res+=$(( k**len ))
    done
    # printf "%s\n" $res
    if [ $1 -eq $res ]; then
        printf "%s\n" "true"
    else
        printf "%s\n" "false"
    fi
}

main "$@"

#!/usr/bin/env bash

main () {
    IFS=' -'
    read -r -a words <<< "$1"
    local acr
    for w in "${words[@]}"; do
        ww="${w//[[:punct:]]}"
        acr+="${ww:0:1}"
    done
    printf "%s\n" "${acr^^}"
}

main "$@"

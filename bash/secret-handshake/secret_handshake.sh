#!/usr/bin/env bash

main () {
    actions=('wink' 'double blink' 'close your eyes' 'jump')
    local -a out
    (( $# == 1 )) || exit 1
    for (( i = 0; i < ${#actions[@]}; i++ )); do
        if (( 1 << i & $1 )); then
            (( 1 << 4 & $1 )) && out=( "${actions[i]}" "${out[@]}" ) || out+=( "${actions[i]}" )
        fi
    done
    local IFS=,; echo "${out[*]}"
}

main "$@"

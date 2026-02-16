#!/usr/bin/env bash

str_sort () {
    echo $1 | grep -o . | sort | tr -d "\n"
}

main () {
    word=$1
    shift
    args="$@"
    local -a res
    shopt -s nocasematch
    for candidate in $args; do
        is_anagram=true
        [ ${#word} != ${#candidate} ] && continue
        s1=$(str_sort "${word,,}")
        s2=$(str_sort "${candidate,,}")
        [ $s1 != $s2 ] && continue
        if [[ "$word" != "$candidate" ]]; then
            len=${#word}
            for (( i = 0; i <= len; i++ )); do
                char=${word:i:1}
                if [[ ! "$candidate" =~ $char ]]; then
                    is_anagram=false
                    break
                fi
            done
            if $is_anagram; then
                res+=( $candidate )
            fi
        fi
    done
    local IFS=' '; echo "${res[*]}"
}

main "$@"

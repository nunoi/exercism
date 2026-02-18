#!/usr/bin/env bash

str_sort () {
    echo "$1" | grep -o . | sort | tr -d "\n"
}

main () {
    word=$1
    shift
    args="$*"
    local -a res
    shopt -s nocasematch
    for candidate in $args; do
        # if lengths are different then it's not an anagram
        [ ${#word} != ${#candidate} ] && continue
        # if words are equal then it's not an anagram
        [ "${word,,}" == "${candidate,,}" ] && continue
        # check if all letters appear the same number of times
        s1=$(str_sort "${word,,}")
        s2=$(str_sort "${candidate,,}")
        [ "$s1" != "$s2" ] && continue
        res+=( "$candidate" )
    done
    local IFS=' '; echo "${res[*]}"
}

main "$@"

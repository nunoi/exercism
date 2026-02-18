#!/usr/bin/env bash

main () {
    s="$*"
    str=${s//[[:blank:]]/}
    [ -z "$str" ] && printf "Fine. Be that way!" && exit
    [[ $str =~ ^[[:space:]]+$ ]] && printf "Fine. Be that way!" && exit
    if [[ ! "$str" =~ [[:alpha:]] ]]; then
        [ ! "${str: -1}" == '?' ] && printf "Whatever.\n" && exit
        printf "Sure.\n"
        exit
    fi
    [ "${str^^}" == "$str" ] && [ "${str: -1}" == '?' ] && printf "Calm down, I know what I'm doing!" && exit
    [ "${str^^}" == "$str" ] && printf "Whoa, chill out!" && exit
    [ "${str: -1}" == '?' ] && printf "Sure." && exit
    printf "Whatever.\n"
}

main "$@"


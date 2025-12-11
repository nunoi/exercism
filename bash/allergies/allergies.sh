#!/usr/bin/env bash

eggs=1
peanuts=2
shellfish=4
strawberries=8
tomatoes=16
chocolate=32
pollen=64
cats=128

main () {
    in=$1
    res=""

    if [ $(( in & eggs ))  -ne 0 ]; then
        res+="eggs "
    fi
    if [ $(( in & peanuts ))  -ne 0 ]; then
        res+="peanuts "
    fi
    if [ $(( in & shellfish ))  -ne 0 ]; then
        res+="shellfish "
    fi
    if [ $(( in & strawberries ))  -ne 0 ]; then
        res+="strawberries "
    fi
    if [ $(( in & tomatoes ))  -ne 0 ]; then
        res+="tomatoes "
    fi
    if [ $(( in & chocolate ))  -ne 0 ]; then
        res+="chocolate "
    fi
    if [ $(( in & pollen ))  -ne 0 ]; then
        res+="pollen "
    fi
    if [ $(( in & cats )) -ne 0 ]; then
        res+="cats "
    fi

    trimmed_variable="${res#"${res%%[![:space:]]*}"}"
    trimmed_variable="${trimmed_variable%"${trimmed_variable##*[![:space:]]}"}"

    if [ "$2" = "list" ]; then
        printf "%s\n" "$trimmed_variable"
    fi

    if [ "$2" = "allergic_to" ]; then
        if [ "$trimmed_variable" = "" ]; then
            printf "false\n"
            exit
        fi
        if [[ $trimmed_variable == *"$3"* ]]; then
            isallergic="true"
        else
            isallergic="false"
        fi
        printf "%s\n" $isallergic
    fi
}


main "$@"

#!/usr/bin/env bash

series_product () {
    in=$1
    len=${#in}
    declare -i t=1
    for (( i=0; i<len; i++ )); do
        n=${in:i:1}
        t=$(( t * n ))
    done
    echo $t
}

main () {
    input=$1
    span=$2
    size=${#input}
    [ $span -gt $size ] && echo "span must not exceed string length" && exit 1
    [ $span -lt 0 ] && echo "span must not be negative" && exit 1
    if ! [[ $input =~ ^[0-9]+$ ]];
       then echo "input must only contain digits"; exit 1
    fi
    max=0
    for (( i=0; i<=size-span; i++ )); do
        tmp=$( series_product ${input:i:span} )
        if [ $tmp -gt $max ]; then
            max=$tmp
        fi
    done
    printf "%s\n" $max
}

main "$@"

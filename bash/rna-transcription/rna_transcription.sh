#!/usr/bin/env bash

main () {
    input="$1"
    len=${#input}
    for (( i = 0; i < len; i++ )); do
        case ${input:i:1} in
            "G") res+="C";;
            "C") res+="G";;
            "T") res+="A";;
            "A") res+="U";;
            *)
                printf "Invalid nucleotide detected."
                exit 1;;
        esac
    done
    printf "%s\n" "$res"
}

main "$@"

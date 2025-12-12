#!/usr/bin/env bash

main () {
    if [ ${#@} -ne 1 ]; then
        printf "%s\n" "Usage: error_handling.sh <person>"
        exit 1
    fi
    printf "%s%s\n" "Hello, " "$@"
}

main "$@"

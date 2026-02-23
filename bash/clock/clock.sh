#!/usr/bin/env bash

die () {
    printf "%s\n" "$1"
    exit 1
}

main () {
    nargs=$#

    [ $nargs -eq 0 ] && die "invalid arguments"
    [ $nargs -eq 3 ] && die "invalid arguments"
    [ $nargs -gt 4 ] && die "invalid arguments"
    
    [[ ! "$1" =~ [[:digit:]] ]] && die "invalid arguments"
    [[ ! "$2" =~ [[:digit:]] ]] && die "invalid arguments"
    
    declare -i h=$1
    declare -i m=$2
    op=$3
    declare -i added=$4

    [ $# -eq 4 ] && [ $op != '+' ] && [ $op != '-' ] && die "invalid arguments"
    [ $# -eq 4 ] && [ $op = '+' ] && m=$(( m + added )) || m=$(( m - added ))

     [ $h == 24 ] && hf=0
   
     # handle rollover minutes
     addhours=$(( m / 60 ))
     h=$(( h + addhours ))
     mf=$(( m % 60 ))
     [ $mf -lt 0 ] && mf=$(( 60 + mf )) && hf=$(( hf - 1 ))

     # handle rollover hours
     hf=$(( hf + h % 24 ))
     [ $hf -lt 0 ] && hf=$(( 24 + hf ))

    printf "%02d:%02d\n" $hf $mf
}

main "$@"

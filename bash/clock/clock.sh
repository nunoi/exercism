#!/usr/bin/env bash

main () {
    declare -i h=$1
    declare -i m=$2

    # [ $h -gt 24 ] && hf=$(( h - 24 ))
    # [ $h -lt 0 ] && hf=$(( 24 + h )) && h=0
    [ $h == 24 ] && hf=0
   
    # handle rollover minutes
    addhours=$(( m / 60 ))
    h=$(( h + addhours ))

    #handle rollover hours
    hf=$(( hf + h % 24 ))
    [ $hf -lt 0 ] && hf=$(( 24 + hf ))

    mf=$(( m % 60 ))
    [ $mf -lt 0 ] && mf=$(( 60 + mf )) && hf=$(( hf -1 ))
    printf "%02d:%02d\n" $hf $mf
}

main "$@"

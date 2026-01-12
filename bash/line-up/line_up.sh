#!/usr/bin/env bash


main () {
    name=$1
    number=$2
    suffix="th"
    len=${#number}
    last=${number:len-1:1}
    case $last in
        1) suffix="st";;
        2) suffix="nd";;
        3) suffix="rd";;
    esac
    lasttwo=${number:len-2:2}
    if [ $lasttwo == "11" ] || [ $lasttwo == "12" ] || [ $lasttwo == "13" ]; then
        suffix="th"
    fi
    printf "%s, you are the %s%s customer we serve today. Thank you!\n" $name $number $suffix
}

main "$@"

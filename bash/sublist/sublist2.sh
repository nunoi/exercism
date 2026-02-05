#!/usr/bin/env bash

left=$(echo $1 | tr -d '[]')
right=$(echo $2 | tr -d '[]')

if [[ $left == $right ]]; then
    echo equal
elif [[ $left == "" ]]; then
    echo sublist
elif [[ $right ==  "" ]]; then
    echo superlist
elif [[ $left =~ "$right," || $left =~ ${right}$ ]]; then
    echo superlist
elif [[ $right =~ "$left," || $right =~ ${left}$  ]]; then
    echo sublist
else
    echo unequal
fi

exit 0

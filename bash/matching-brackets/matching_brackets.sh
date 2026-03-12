#!/usr/bin/env bash

val_pop=''
stack=()

push () {
  stack+=("$@")
}

peek () {
  printf "%s\n" "${stack[-1]}"
}

pop () {
  # peek
  [ ${#stack[@]} -gt 0 ] && val_pop=${stack[-1]} && unset 'stack[-1]'
}

main () {
  declare -A brackets=(
    ['}']='{'
    [']']='['
    [')']='('
  )

  str=$1
  len=${#str}

  for (( i = 0; i < len; i++ )) {
    c=${str:i:1}
    if [[ $c =~ (\{)|(\[)|(\() ]]; then
      push $c
    fi
    if [[ $c =~ (\})|(\])|(\)) ]]; then
      pop
      res=$val_pop
      val_pop=''
      if [ -z $res ] || [ $res != ${brackets[$c]} ]; then
        printf "false"
        exit
      fi
      unset res
    fi
  }
  [ ${#stack[@]} -eq 0 ] && printf "true" || printf "false"
}

main "$@"

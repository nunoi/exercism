#!/usr/bin/env bash

main () {
  declare -A codons=(
    [AUG]=Methionine
    [UUU]=Phenylalanine
    [UUC]=Phenylalanine
    [UUA]=Leucine
    [UUG]=Leucine
    [UCU]=Serine
    [UCC]=Serine
    [UCA]=Serine
    [UCG]=Serine
    [UAU]=Tyrosine
    [UAC]=Tyrosine
    [UGU]=Cysteine
    [UGC]=Cysteine
    [UGG]=Tryptophan
    [UAA]=STOP
    [UAG]=STOP
    [UGA]=STOP
  )

  s=''
  for (( i = 0; i < ${#1}; i = i + 3 )); do
    codon=${1:i:3}
    [ $codon == "" ] && break
    [[ -z ${codons[$codon]} ]] && printf "Invalid codon" && exit 1
    [ ${codons[$codon]} == "STOP" ] && break
    s+=( ${codons[$codon]} )
  done
  echo ${s[@]}
}

main "$@"


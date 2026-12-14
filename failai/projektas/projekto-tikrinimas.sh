#!/usr/bin/env bash

if [[ -d $@ || -f $@ ]]; then
  echo "Projektas paruoštas"
  exit 0
else
  echo "Trūksta projekto aplankalo arba failų"
  exit 1
fi

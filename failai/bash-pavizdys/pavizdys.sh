#!/bin/bash

if [[ -f $1 ]]; then
  echo "aplankalas yra"
  exit 0
else
  echo "aplank nera"
  exit 1
fi

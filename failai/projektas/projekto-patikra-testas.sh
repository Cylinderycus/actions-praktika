#!/bin/bash

for file in $@; do

  if [[ -f $1 ]]; then

    if [[ $? -eq 0 ]]; then
      echo "FAIL $?"
      shift
      exit 0

    else
      echo "PASS $#"
      shift
      exit 1
    fi
  fi
done

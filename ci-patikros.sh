#!/bin/bash

if [[ -f $1 ]]; then
  source $1

  if [[ $? -eq 0 ]]; then
    echo "pavizdys PASSED"
    exit 0
  else
    echo " test failed"
    exit 1
  fi
else
  echo "not file"
  exit 1
fi

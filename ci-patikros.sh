#!/bin/bash

if [[ -f $1 ]]; then
  source $1

else
  "not file"
fi

if [[ $? -eq 0 ]]; then
  echo "pavizdys PASSED"
  exit 0
else
  echo " test failed"
  exit 1
fi

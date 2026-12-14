#!/bin/bash

if [[ $1 == "200" ]]; then
  echo "yes"
  exit 0
else
  echo "no"
  exit 1
fi

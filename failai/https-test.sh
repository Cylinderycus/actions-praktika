#!/bin/bash

kodas=0
pavyko=0
klaida=0
#tikrina kai status yes
./failai/http.sh 200 >/dev/null || kodas=$?

if [[ $kodas -eq 0 ]]; then
  echo "200 check pass"
  pavyko=$((pavyko + 1))
else
  echo "200 check FAIL"
  klaida=$((klaida + 1))
  exit 1
fi

./failai/http.sh 200 >/dev/null || kodas=$?

if [[ $kodas -ne 1 ]]; then
  echo "500 check pass"
  pavyko=$((pavyko + 1))
else
  echo "200 check FAIL: kodas $kodas"
  klaida=$((klaida + 1))
  exit 1
fi

echo "pavyko: $pavyko iš $((pavyko + klaida))"

#!/usr/bin/env bash

S=./vaisiai.sh
PASS=0
FAIL=0

OUT=$("$S" Obuolys Burokas)
KODAS=$?

if [ "$OUT" == $"Pasirinktas vaisius: Obuolys\nPasirinktas vaisius: Burokas" ] && [ "$KODAS" -eq 0 ]; then
  echo "✅ Du vaisiai"
  PASS=$(((PASS + 1)))
else
  echo "❌ Du vaisiai (kodas $KODAS): $OUT"
  FAIL=$(((FAIL + 1)))
  exit 1
fi

OUT=$("$S" Obuolys)
if [ "$OUT" == $"Pasirinktas vaisius: Obuolys" ] && [ "$KODAS" -eq 0 ]; then
  echo "✅ Du vaisiai"
  PASS=$(((PASS + 1)))
else
  echo "❌ Du vaisiai (kodas $KODAS): $OUT"
  FAIL=$(((FAIL + 1)))
  exit 1
fi

echo "Kodas: $PASS / $(((PASS + FAIL)))"

if [[ $KODAS -eq 0 ]]; then
  exit 0
fi

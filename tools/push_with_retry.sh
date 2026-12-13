#!/bin/sh
set -eu
if [ "$#" -eq 0 ]; then
  set -- origin main
fi
attempt=1
while :; do
  if git push "$@"; then
    exit 0
  fi
  if [ "$attempt" -ge 3 ]; then
    echo "push falhou após $attempt tentativas" >&2
    exit 1
  fi
  delay=$((attempt * 2))
  echo "push falhou; nova tentativa em ${delay}s ($((attempt + 1))/3)" >&2
  sleep "$delay"
  attempt=$((attempt + 1))
done

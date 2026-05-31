#!/bin/bash

PLIK_LICZNIKA="numer.txt"
PLIK_WYNIKOWY="mojjenkins.txt"

if [ ! -f "$PLIK_LICZNIKA" ]; then
  echo "0" > "$PLIK_LICZNIKA"
fi

NR=$(cat "$PLIK_LICZNIKA")
NR=$((NR + 1))

echo "$NR" > "$PLIK_LICZNIKA"

NR_FORMATOWANY=$(printf "%05d" "$NR")

{
  echo "# start nr $NR_FORMATOWANY"
  echo "data start: $(date '+%Y-%m-%d %H:%M:%S')"
  echo "Moje pierwsze zadanie"
  echo "data koniec: $(date '+%Y-%m-%d %H:%M:%S')"
  echo "# koniec nr $NR_FORMATOWANY"
  echo
} >> "$PLIK_WYNIKOWY"

echo "Hostname: $(hostname)"
echo "PWD: $(pwd)"

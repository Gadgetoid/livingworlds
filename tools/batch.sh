#!/bin/sh
P=../.venv/bin/python
for a in "$@"; do
  echo "; ================= $a ================="
  $P nedis.py "${a%%,*}" "${a##*,}"
done

#!/usr/bin/env bash

set -euo pipefail

NAME="${1:-world}"

if [ "$NAME" = "teacher" ]; then
  echo "Hey teacher 👋"
else
  echo "Hello, $NAME"
fi

for page in index about projects; do
  echo "checking $page"
done
#!/bin/bash

EXPECTED_OUTPUT=$1
OUTPUT_FILE=$2

mkdir -p student_repos

while read KEY
do
  cd student_repos
  rm -rf "$KEY"
  git clone "https://github.com/CSE2307SP26/$KEY.git"
  cd "$KEY"
  git checkout cipher
  COMMIT=$(git rev-list -n 1 --before="2026-02-12 10:00:00 -0600" cipher)
  if [ -z "$COMMIT" ]; then
    echo "$KEY 0"
  else
    git checkout "$COMMIT"

    rm -f "$OUTPUT_FILE"
    javac Cipher.java
    java Cipher > "$OUTPUT_FILE"
    if [ -f "$OUTPUT_FILE" ]; then
      if diff -q "../../$EXPECTED_OUTPUT" "$OUTPUT_FILE" >/dev/null; then
        echo "$KEY 1"
      else
        echo "$KEY 0"
      fi
    else
      echo "$KEY 0"
    fi
  fi

  cd ../..
done

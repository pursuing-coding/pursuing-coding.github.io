#!/bin/sh
set -eu

portal=$(CDPATH='' cd -- "$(dirname -- "$0")" && pwd)
course="$portal/../javascript-studio"
sql_course="$portal/../sql-learn"

# Match the Pages URLs while serving the sibling courses from one origin.
preview=$(mktemp -d)
trap 'rm -rf "$preview"' EXIT
ln -s "$portal/index.html" "$preview/"
if [ -f "$portal/favicon.svg" ]; then
  ln -s "$portal/favicon.svg" "$preview/"
fi
if [ -f "$sql_course/index.html" ]; then
  mkdir "$preview/sql-learn"
  for asset in "$sql_course/index.html" "$sql_course/favicon.svg" "$sql_course"/*.js "$sql_course"/*.css "$sql_course/vendor"; do
    ln -s "$asset" "$preview/sql-learn/"
  done
  ln -s sql-learn "$preview/sql"
fi
if [ -f "$course/studio.js" ]; then
  mkdir "$preview/javascript-studio"
  ln -s javascript-studio "$preview/javascript"
  ln -s javascript-studio "$preview/javascript-learn"
  for asset in "$course"/*.html "$course"/*.js "$course"/*.css "$course"/*.jpg; do
    ln -s "$asset" "$preview/javascript-studio/"
  done
fi
python3 -m http.server "${1:-49381}" --bind 127.0.0.1 --directory "$preview"

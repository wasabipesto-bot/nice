#!/bin/sh
# XII-9 kill test: ./kt_run.sh LIST OUT NUM DEN   runs  ./ends ends NUM DEN b  for every base b of LIST (appending
# to OUT; bases already present in OUT as a "B b " line are skipped, so the script is resumable), then ALLDONE n.
cd "$(dirname "$0")" || exit 1
n=0
touch "$2"
while read -r b; do
  if ! grep -q "^B $b " "$2"; then
    ./ends ends "$3" "$4" "$b" > "$2.tmp" || { echo "FAIL $b" >> "$2"; exit 1; }
    cat "$2.tmp" >> "$2"
  fi
  n=$((n + 1))
done < "$1"
rm -f "$2.tmp"
echo "ALLDONE $n" >> "$2"

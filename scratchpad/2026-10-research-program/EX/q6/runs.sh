#!/bin/sh
# Q6 kill-test runs (M4, ~/claude/exq-q6). One process at a time; every run under a 280 s timeout.
# usage: sh runs.sh A|B|C   (three batches, each well under five minutes)
cd "$HOME/claude/exq-q6" || exit 1
# before every run: count busy niced processes of the account (coordinator's rule); stop the batch at 5 or more
gate() { n=$(ps -axo ni,pcpu,user,command | awk '$1>=19 && $2>50 && $3==ENVIRON["USER"]' | wc -l); if [ "$n" -ge 5 ]; then echo "STOP: $n busy niced processes"; exit 0; fi; }
T="gate_run"
gate_run() { gate; nice -n 19 timeout 280 ./tbox "$@"; }
case "$1" in
A)  # b = 5, L = 8, mu = 6, linear zone [6,12), band L+i ~ [8,16); R = S = 19
    for m in box ctrl; do
      $T $m 5 8 19 19 4 4 3 101 8
      $T $m 5 8 19 19 4 4 3 101 8 9
      $T $m 5 8 19 19 4 4 3 101 8 9 10
      $T $m 5 8 19 19 4 4 3 101 8 9 10 11
    done ;;
B)  # b = 7, L = 6, mu = 4, linear zone [4,8), band [6,12); R = S = 13
    for m in box ctrl; do
      $T $m 7 6 13 13 4 4 3 202 6
      $T $m 7 6 13 13 4 4 3 202 6 7
    done ;;
C)  # b = 13, L = 4, mu = 2, linear zone [2,4), band [4,8); R = S = 13
    for m in box ctrl; do
      $T $m 13 4 13 13 2 4 3 303 2
      $T $m 13 4 13 13 2 4 3 303 2 3
      $T $m 13 4 13 13 2 4 3 303 4
      $T $m 13 4 13 13 2 4 3 303 4 5
    done ;;
D)  # b = 5, L = 8: single flat position at increasing height above mu (window positions 3, 4, 5), and six flat positions 8..13
    for m in box ctrl; do
      $T $m 5 8 19 19 4 4 2 404 9
      $T $m 5 8 19 19 4 4 2 404 10
      $T $m 5 8 19 19 4 4 2 404 11
      $T $m 5 8 19 19 4 4 2 404 8 9 10 11 12 13
      $T $m 5 8 9 9 4 4 2 404 8
      $T $m 5 8 5 5 4 4 2 404 8
    done ;;
esac
echo "batch $1 done"

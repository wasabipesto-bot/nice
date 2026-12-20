#!/bin/sh
# run2 small-base tests of c12x: sieve soundness (every digit, sieve vs exact end), words vs c12_128 search,
# J lines vs bridge E..J lines.  Prints one line per test.
cd ~/claude/c12-run2
date -u
./c12x stest 101 3000 1 10; ./c12x stest 101 3000 1 16; ./c12x stest 101 3000 1 30; ./c12x stest 101 3000 3 40
./c12x stest 3001 6000 1 10; ./c12x stest 99532 99536 1 10; ./c12x stest 100125 100125 1 10; ./c12x stest 100665 100665 1 16
./c12x fast 101 4000 > x_101_4000.out
grep "^W" x_101_4000.out | cut -d" " -f1-6 | sort > w_x.txt
cmp w_ref.txt w_x.txt && echo "words 101-4000 vs c12_128 search: IDENTICAL ($(wc -l < w_x.txt) words)"
grep "^J " x_101_4000.out | sort > ej_x.txt
cmp ej_br.txt ej_x.txt && echo "J lines 101-4000 vs bridge E-J lines: IDENTICAL ($(wc -l < ej_x.txt) lines)"
echo "fast nice total: $(awk '/^S/{for(i=1;i<=NF;i++) if($i ~ /^nice=/) n+=substr($i,6)} END{print n+0}' x_101_4000.out) (69 is in base 10, outside the range)"
date -u

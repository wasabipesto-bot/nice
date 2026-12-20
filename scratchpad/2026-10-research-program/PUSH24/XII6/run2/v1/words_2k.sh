#!/bin/sh
# run2 v1: c12x (v1, mode run) against c12_128 search (no sieve) on every base 100000..101999:
# words through the digit sum identical, and per-base surv/dsok/nice identical.
cd ~/claude/c12-run2
date -u > words_2k.log
C12_WORDS=1 ./c12_128 search 100000 101999 > w2k_s128.out
./c12x_f run 100000 101999 > w2k_x.out; echo "c12x run exit $?" >> words_2k.log
grep "^W" w2k_s128.out | sort > w2k_a.txt; grep "^W" w2k_x.out | cut -d" " -f1-6 | sort > w2k_b.txt
echo "words: c12_128 $(wc -l < w2k_a.txt), c12x $(wc -l < w2k_b.txt)" >> words_2k.log
cmp w2k_a.txt w2k_b.txt && echo "words IDENTICAL" >> words_2k.log
grep "^W" w2k_x.out >> words_2k.log
awk '/^b / && $4 != "-" {print $2, $18, $20, $22}' w2k_s128.out | sort > w2k_c.txt
awk '/^S /{b=$2; for(i=1;i<=NF;i++){split($i,kv,"="); v[kv[1]]=kv[2]}; print b, v["surv"], v["dsok"], v["nice"]}' w2k_x.out | sort > w2k_d.txt
echo "bases with a length class: $(wc -l < w2k_c.txt) / $(wc -l < w2k_d.txt); with survivors: $(awk '$2>0' w2k_d.txt | wc -l); nice total $(awk '{n+=$4} END{print n+0}' w2k_d.txt)" >> words_2k.log
cmp w2k_c.txt w2k_d.txt && echo "per-base surv, dsok, nice IDENTICAL" >> words_2k.log
tail -1 w2k_x.out >> words_2k.log
date -u >> words_2k.log; echo "all done" >> words_2k.log

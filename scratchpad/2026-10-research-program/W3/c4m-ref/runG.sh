for a in "9 1 0" "27 1 0" "49 1 0" "64 1 0" "81 1 0" "120 1 0" "216 1 0" "243 1 0" "6 2 0" "9 2 0" "12 2 0" "3 3 0" "4 3 0" "6 3 0" "9 1 1" "27 1 1" "7 2 1" "9 2 1"; do ./stmts2 $a; done
for b in 3 4 5 6 7 8 9 10 11 12 13 14 15 16; do ./block2 $b 3; done
for b in 3 4 5 6 7 8; do ./block2 $b 4; done
echo done > runG.done

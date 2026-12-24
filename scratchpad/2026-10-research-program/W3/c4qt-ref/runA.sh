for b in $(seq 7 26); do L=$(( (b+3)/5 )); ./cong $b $((L/2)) $((L%2)) rect; done
for args in "18 1 1" "54 1 1" "35 1 1" "35 2 1" "91 1 1" "98 1 1" "63 1 1" "63 2 1" "182 1 1" "91 2 1" "98 2 1" "1729 1 1"; do ./cong $args rect; done
./cong 4802 1 1

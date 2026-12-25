for a in "6 1" "6 2" "6 3" "6 4" "10 1" "10 2" "10 3" "12 1" "12 2" "12 3" "15 1" "15 2" "15 3" "30 1" "30 2" "42 1" "42 2" "60 1" "210 1"; do timeout 150 ./z1rect $a 0 || echo "TIMEOUT or error: $a"; done
echo done > runR.done

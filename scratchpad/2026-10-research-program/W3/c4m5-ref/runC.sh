for a in "11 2 10 40" "31 2 10 70" "101 2 8 210" "211 2 6 220" "503 2 4 510" "11 3 8 40" "512 2 6 32" "1024 2 6 32" "2187 2 6 30" "210 2 10 12" "420 2 10 10" "2310 2 8 6"; do timeout 300 ./kcs $a || echo "TIMEOUT or error: kcs $a"; done
echo done > runC.done

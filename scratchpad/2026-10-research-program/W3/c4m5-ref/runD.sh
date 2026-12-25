for a in "3 3 20" "6 2 20" "9 2 20" "12 2 20" "7 2 20"; do timeout 200 ./kct2 $a || echo "TIMEOUT or error: kct2 $a"; done
echo done > runD.done

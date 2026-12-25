for bs in "2 8" "2 10" "3 5" "3 6" "5 3" "5 4" "7 2" "7 3" "11 2" "13 2" "6 3" "10 2" "12 2"; do ./pc $bs >> pc.out; done
python3 -I -B pc0.py 1 1500 > pc0.out
touch runA.done

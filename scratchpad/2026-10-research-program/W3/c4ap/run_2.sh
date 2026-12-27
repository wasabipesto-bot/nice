#!/bin/sh
# driver 2: TZ3 checks, then the (Y0) scan for P = 3, then three two-part families (Lemma 2P); one process at a time
cd "$(dirname "$0")"
for args in "1410 3 47 10" "1830 3 61 10" "3354 3 86 13" "7872 3 64 41"; do
  timeout 900 nice -n 19 python3 -I tz3.py check $args 30000 >> run_2_tz3.out 2>&1
done
for b in 102 300 498 597 894 993 1002 1065 1452 1668 2184 2334 3000 3054 3333 4332 4593 4665 4998 5664 5997; do
  timeout 120 nice -n 19 python3 -I tz_check.py y0 $b 3 1000000 >> run_2_y0.out 2>&1
done
for args in "1065 3 63" "2184 3 129" "4593 3 270"; do
  timeout 300 nice -n 19 python3 -I tz_check.py full $args 3000 >> run_2_twopart.out 2>&1
done
echo done >> run_2_twopart.out

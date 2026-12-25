#!/bin/sh
# job A: rectangles (rect) and triples (tri); one child at a time, nice 19, 300 s per set
cd "$(dirname "$0")"
echo "jobA driver $$" >> pids.txt
for a in "rect 2 5" "rect 2 6" "rect 2 7" "rect 2 8" "rect 2 9" "rect 2 10" "rect 3 3" "rect 3 4" "rect 3 5" "rect 4 3" "rect 4 4" \
         "rect 5 2" "rect 5 3" "rect 6 2" "rect 6 3" "rect 7 1" "rect 7 2" "rect 7 3" "rect 8 1" "rect 8 2" "rect 8 3" "rect 9 1" "rect 9 2" "rect 10 1" "rect 10 2" \
         "rect 11 1" "rect 11 2" "rect 12 1" "rect 12 2" "rect 14 2" "rect 15 2" "rect 17 2" "rect 18 2" "rect 19 2" "rect 20 2" "rect 21 2" \
         "rect 30 1" "rect 30 2" "rect 6 4" "rect 10 3" \
         "tri 2 6" "tri 2 8" "tri 2 10" "tri 3 4" "tri 3 6" "tri 4 4" "tri 4 5" "tri 5 3" "tri 6 2" "tri 6 3" "tri 6 4" "tri 7 3" "tri 8 3" "tri 9 3" \
         "tri 10 2" "tri 10 3" "tri 12 2" "tri 14 2" "tri 15 2" "tri 17 2" "tri 18 2" "tri 19 2" "tri 20 2" "tri 21 2" "tri 30 2" "tri 12 3" "tri 42 2"; do
  nice -n 19 timeout 300 ./aud $a >> jobA.out 2>&1 &
  echo "jobA child $! $a" >> pids.txt
  wait $! || echo "EXIT $? : $a" >> jobA.out
done
touch jobA.done

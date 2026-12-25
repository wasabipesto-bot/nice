for b in 256 288 324 432 512 648 729 864 1000; do ./blocks $b 1 0 $((b/6+1)) 1; done
for b in 16 18 20 24 27 30 32 36 40; do ./blocks $b 2 0 $((b*b/6+1)) 1; done
for b in 8 9 10; do ./blocks $b 3 0 $((b*b*b/6+1)) 1; done
echo done > runC.done

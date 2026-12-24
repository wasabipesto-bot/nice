# virtual s = 1: e = 0 for b = 5..300, e = 1 for b = 5..120
for b in $(seq 5 300); do ./rectw $b 1 0 1 40; ./rectw $b 1 0 0 40; done
for b in $(seq 5 120); do ./rectw $b 1 1 1 40; ./rectw $b 1 1 0 40; done

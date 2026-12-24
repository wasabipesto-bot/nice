# virtual s = 2: e = 0 for b = 5..40, e = 1 for b = 5..21
for b in $(seq 5 40); do ./rectw $b 2 0 1 40; ./rectw $b 2 0 0 40; done
for b in $(seq 5 21); do ./rectw $b 2 1 1 40; ./rectw $b 2 1 0 40; done

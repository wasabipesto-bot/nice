#!/bin/bash
for b in 1000008 1000010 1000009 1000123 1000013; do nice -n 10 timeout 280 ./diag worst $b > worst_$b.out; done
echo done > worst.done

#!/bin/sh
# referee B, PR 316: exact recomputation of the search cases quoted in the report
cd "$(dirname "$0")"
echo $$ > run2.pid
nice -n 19 python3 -I -B shift.py h0 > verify.out 2> err2.txt
nice -n 19 python3 -I -B shift.py verify 0 "[(1,5000,'-34/9',2,1,1,(1,1),'end term dropped'),(1,3000,'-18/7',2,1,1,(-1,-1),'end term dropped'),(80,5000,'15/4',4,1,1,(0,-1),'strip term dropped'),(80,5000,'-11',2,1,1,(-1,-1),'strip term dropped'),(1,5000,'-41/3',6,4,100,(4,4),'finer multiplier x100'),(1,5000,'-41/3',6,4,10,(4,4),'finer multiplier x10'),(1,3000,'16/3',6,4,10,(4,4),'finer multiplier x10'),('3/4',5000,'40/11',150,8,1,(8,-6),'largest V/(end+4p), Taylor term'),(1,5000,'-38/5',20,3,1,(-2,-3),'largest V/loss')]" >> verify.out 2>> err2.txt
date -u > run2.done

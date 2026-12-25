b=4; while [ $b -le 48 ]; do ./block2 $b 2; b=$((b+1)); done
echo done > runE.done

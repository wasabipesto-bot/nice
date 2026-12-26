cd ~/claude/contrib-check-pr180-b
/usr/bin/cc -O2 -o twocol twocol.c || exit 1
for a in "12 1 0" "30 1 0" "151 1 0" "157 1 2" "211 1 2" "11 2 0" "29 2 1" "31 2 1" "37 2 1" "8 3 1" "6 2 0" "9 2 0"; do
  timeout 120 ./twocol $a
done

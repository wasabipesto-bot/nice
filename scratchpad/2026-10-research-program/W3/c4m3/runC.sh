# composite bases: largest kub/D (all shapes with g >= P) and among hard shapes
for a in "6 4 30" "6 6 20" "10 4 30" "12 4 20" "30 2 40" "30 3 40" "42 2 40" "42 3 30" "60 2 40" "60 3 20" "210 2 40" "210 3 12" "36 3 20" "72 3 12"; do sh -c "./kc $a" & echo $! >> runC.pids; wait; done

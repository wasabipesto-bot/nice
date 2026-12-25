# pinned e = 1 bases with s = 2 (b = 22 .. 26)
for b in 22 23 24 25 26; do sh -c "./en5 $b 2 1 6 4" & echo $! >> runP.pids; wait; done

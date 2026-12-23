for m in $(cat /home/claude/projects/nice/scratchpad/2026-10-research-program/F12S/audit11-work/closure_R6M3.txt); do
  f=src/$m.lean; [ -f $f ] || f=$(ls gen/*/$m.lean 2>/dev/null | head -1); echo $f; done

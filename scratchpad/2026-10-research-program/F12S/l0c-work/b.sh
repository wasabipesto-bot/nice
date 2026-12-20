#!/bin/bash
# usage: b.sh Module...  sync package C43 sources to eventeo ~/research/f12s-l0c and compile with build-c43.sh
cd /home/claude/projects/nice/scratchpad/2026-10-research-program/F12S/conj12s
tar cf - F12S/C43/*.lean | ssh claude@eventeo 'cd ~/research/f12s-l0c && tar xf -'
ssh claude@eventeo "cd ~/research/f12s-l0c && C43DIR=\$HOME/research/f12s-l0c ./build-c43.sh $*" 2>&1 | grep -v "push_neg\|^If you\|^\`\`\`\|^open Lean\|^macro\|^  \`(tactic\|^$\|if_pos\|^Hint\|i̵f̵\|unusedVar\|^Note: This linter\|\[apply\]"

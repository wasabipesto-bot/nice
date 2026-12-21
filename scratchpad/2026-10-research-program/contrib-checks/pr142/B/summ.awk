# fields: m x Z H tag od m x bar J K ratio
{ if ($1!=$7 || $2!=$8) { print "JOIN ERROR", $0; exit 1 }
  a = ($3<0?-$3:$3); H=$4; r=$12;
  inr = (H>=65 && ((a==1 && H<=231) || (a==2 && H<=159)));
  gen = ($6!="-");  # some odd divisor in the no_long range
  if (inr) { n1++; if (r>mx1) {mx1=r; w1=$0}; if (r>=1) {print "FAIL wide", $0} ; if(H<=70||H>=150) edge[a" "H]++ }
  else if (gen) { n2++; if (r>mx2) {mx2=r; w2=$0}; if (r>=1) print "FAIL no_long-general", $0 }
  if (H<65) { n3++; if (r>mx3){mx3=r; w3=$0}; if (r>=1) print "LONG below 65", $0; bh[H]=(bh[H]>r?bh[H]:r) }
  if (H>231 || (a==2 && H>159)) { n4++; if (r>mx4){mx4=r; w4=$0} }
}
END { print "in range (wide):", n1, "max ratio", mx1; print "  argmax:", w1;
      print "outside HZ range but odd divisor in range (no_long):", n2, "max", mx2; print "  argmax:", w2;
      print "H<65:", n3, "max", mx3; print "  argmax:", w3;
      print "above ranges:", n4, "max", mx4;
      s=""; for (h in bh) s = s " " h ":" bh[h]; print "per-H max below 65:" s
      s=""; for (e in edge) s = s " [" e "]x" edge[e]; print "edge H counts:" s }

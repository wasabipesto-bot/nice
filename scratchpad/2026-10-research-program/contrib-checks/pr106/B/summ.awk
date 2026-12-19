# summary of big.c output: per family
/^BASE/ { split($2,a,"="); G=a[2]; split($3,a,"="); P=a[2]; split($4,a,"="); r=a[2]; split($7,a,"="); h=a[2]; split($8,a,"="); d=a[2]; split($9,a,"="); o=a[2];
  nb[G]++; nr[G,r]++; nd[G]+=d; no[G]+=o; if (h!=d) bad[G]++;
  if (r==2 && d!=2) bad2[G]++; if (r==1 && d!=0 && d!=6) bad2[G]++;
  if (!(G in pmin) || P<pmin[G]) pmin[G]=P; if (P>pmax[G]) pmax[G]=P; }
/^DIGIT/ { split($2,a,"="); G=a[2]; split($4,a,"="); m=a[2]; split($5,a,"="); x=a[2]; split($9,a,"="); jf=a[2]; split($10,a,"="); kf=a[2]; split($11,a,"="); lg=a[2];
  nl[G]+=lg; dd[G]++; if (jf>mj[G]) {mj[G]=jf; wj[G]="m=" m " x=" x}; if (kf>mk[G]) {mk[G]=kf; wk[G]="m=" m " x=" x} }
END { for (G in nb) printf "G=%s bases=%d (P=1 mod 3: %d, P=2 mod 3: %d) Pmin=%s Pmax=%s digits=%d (lines %d) other_gcd=%d count_mismatch=%d residue_pattern_mismatch=%d LONG=%d maxJ/m=%s [%s] maxK/m=%s [%s]\n", G, nb[G], nr[G,1], nr[G,2], pmin[G], pmax[G], nd[G], dd[G], no[G], bad[G]+0, bad2[G]+0, nl[G]+0, mj[G], wj[G], mk[G], wk[G] }

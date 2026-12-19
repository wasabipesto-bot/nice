/* PR 98 referee B: exact ends from the [C12] definitions, branch classification, and the true
   alias contributions on candidate lines against the Sec. 2-4 allowances.  Own code.
   Modes:
     attack m [maxdig]   : all digits of m; for (ii)env & not(i): exact ends + line analysis
     elines m            : exact ends of every digit, print lines with an end >= ceil(m/10)  (control)
     one m x             : exact ends of one digit
*/
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <stdint.h>
typedef __int128 i128;
typedef long long ll;
typedef unsigned int u32;

static const double MBIG = 16000000.0;
static u32 *seen; static u32 stamp = 0; static ll seen_n = 0;

static void ensure_seen(ll b){ if (b+1 > seen_n){ free(seen); seen = calloc(b+1, sizeof(u32)); seen_n = b+1; stamp = 0; } }
static void newstamp(void){ stamp++; if(stamp==0){ memset(seen,0,seen_n*sizeof(u32)); stamp=1; } }
static int add(ll v){ if(seen[v]==stamp) return 1; seen[v]=stamp; return 0; }

/* J: low b-adic digits of x^2/m^2 and -x^3/m^3. inv(m)=-1 mod b. cap: stop at cap */
static ll endJ(ll m, ll x, ll cap){
  ll b = m+1; i128 m2=(i128)m*m, m3=m2*m;
  i128 N2=(i128)x*x, N3=-((i128)x*x*x);
  newstamp();
  for (ll v=1; v<=cap; v++){
    /* digit v-1 of each */
    i128 t = N2 % b; if (t<0) t+=b;  /* N2*inv(m^2)=N2*1 */
    ll d2 = (ll)t;
    t = (-N3) % b; if (t<0) t+=b;     /* N3*inv(m^3)=N3*(-1) */
    ll d3 = (ll)t;
    N2 = (N2 - (i128)d2*m2)/b;
    N3 = (N3 - (i128)d3*m3)/b;
    if (add(d2)) return v-1;
    if (add(d3)) return v-1;
  }
  return cap;
}
/* K: forced high digits of (x/m)^2 positions z2+1..u-3 and (x/m)^3 positions z3+1..u-4 */
static ll endK(ll m, ll x, ll cap){
  ll b=m+1; i128 m2=(i128)m*m, m3=m2*m;
  /* leading zeros */
  i128 r2=(i128)x*x, r3=(i128)x*x*x;
  /* digits generated lazily: keep position counters */
  ll pos2=0,pos3=0; ll z2=-1,z3=-1;
  /* compute z2,z3 by generating the first digits */
  /* we generate digits sequentially; store first few to find z */
  ll buf2[8], buf3[8];
  for(int k=0;k<8;k++){ i128 t=r2*b; buf2[k]=(ll)(t/m2); r2=t%m2; }
  for(int k=0;k<8;k++){ i128 t=r3*b; buf3[k]=(ll)(t/m3); r3=t%m3; }
  z2=0; while(z2<8 && buf2[z2]==0) z2++;
  z3=0; while(z3<8 && buf3[z3]==0) z3++;
  if (z2>1 || z3>2) { fprintf(stderr,"z anomaly m=%lld x=%lld z2=%lld z3=%lld\n",m,x,z2,z3); }
  pos2=8; pos3=8; /* next digit to generate from r is position 9 */
  newstamp();
  ll u;
  for (u=1; u<=cap; u++){
    ll p = u-3;
    if (p>=z2+1){ ll dg; if (p<=8) dg=buf2[p-1]; else { i128 t=r2*b; dg=(ll)(t/m2); r2=t%m2; pos2++; if(pos2!=p){fprintf(stderr,"pos2\n");exit(1);} }
      if (add(dg)) return (u-1<7)?7:u-1; }
    p = u-4;
    if (p>=z3+1){ ll dg; if (p<=8) dg=buf3[p-1]; else { i128 t=r3*b; dg=(ll)(t/m3); r3=t%m3; pos3++; if(pos3!=p){fprintf(stderr,"pos3\n");exit(1);} }
      if (add(dg)) return (u-1<7)?7:u-1; }
  }
  return cap;
}
static ll gcdl(ll a, ll b){ if(a<0)a=-a; if(b<0)b=-b; while(b){ ll t=a%b; a=b; b=t;} return a; }
static ll inv_mod(ll a, ll n){ ll t=0,nt=1,r=n,nr=((a%n)+n)%n; while(nr){ ll q=r/nr, tmp=t-q*nt; t=nt; nt=tmp; tmp=r-q*nr; r=nr; nr=tmp; } if(r!=1) return -1; if(t<0)t+=n; return t; }

/* ---------- Fourier side ---------- */
static double A_, Yc, Cc=.203, PI=3.14159265358979323846;
static double sincf(double t){ if (t==0) return 1.0; return sin(PI*t)/(PI*t); }
static double Hf(double t){ double s=sincf(A_*t); return A_*s*s; }
static double xj(double w, double h, ll j){ if(j==0) return w; double jj=(double)j; return fabs(sin(PI*w*jj)*sin(PI*h*jj))/(PI*PI*h*jj*jj); }
static double Ofn(double i, double t, double g){ double q=Cc/(g*t*t)+Cc/t; if(q>1)q=1; return Cc/((i+t)*(i+t))*q; }

/* Sec. 4 allowance (my reading of line.py's estimates), for row (g,d), triple (L,N,r) */
static double line_bound(int g,int d,int L,int N,int r, double w, double h){
  double e=(double)d/g, Mv=MBIG, tot=0;
  for(int k=1;k<=64;k++){
    double i=(double)k*L; int D=r/(int)gcdl(k,r); int sig=(D%2==0)?2:1;
    double f0=pow(6.68*D*sig*e/300.0,2);
    double Yi=Yc/(i*i);
    double p = (k*L==1)?.165:((k*L==2)?.042:2*Cc/(i*i));
    double p0 = ((k*L)%2==1)? Cc/(2*(i-i/Mv)*(i-i/Mv)) : 1e-9;
    double best=Yi;
    int Js[4]={16,12,8,5};
    for(int q=0;q<4;q++){ double J=Js[q]; double t=J/g-i/2-i/Mv; if(t>0){ double B=e*D*(J+g*i/2); double fB=pow(6.68*fmax(1/75.0,4*B*D/Mv),2);
        double o=p/g+fB*Yi+2*Ofn(i,t,g); if(o<best)best=o; } }
    double h1=(64.0/sig+1)/((double)d*D)-i/Mv;
    if(h1>i){ double o=f0*Yi+Ofn(i,h1,g)+Ofn(i,h1-i,g)+(D==1?(((k*L)%2==1)?p0/g:p0):0); if(o<best)best=o; }
    if(k*L<=2 && D<=8){ double t=16.0/g-i/2-i/Mv; if(t>0){ double B=e*D*(48+g*i/2); double fB=pow(6.68*fmax(1/75.0,4*B*D/Mv),2);
        double pp=p; if(h1>=i){ double c2=Cc/(2*h1*h1); if(c2<pp)pp=c2; } if(D==1 && pp<p0) pp=p0;
        double o=fmax(f0,fB)*Yi+2*Ofn(i,t+32.0/g,g)+(pp+2*Cc*Cc/pow(t*(i+t),2))/g; if(o<best)best=o; } }
    tot += 2*xj(w,h,(ll)k*N)/sqrt((double)D)*best;
  }
  tot += Yc/(PI*N*(double)L*L*64*64);
  return tot;
}

/* true Lemma-C-level size of one alias: (1/sqrt D) sum_t D_T((t+eta+P gamma)/D) */
static double Aalias(double theta, int D, ll T){
  ll q=T/D, rm=T%D; double s=sin(PI*theta); double F1,F0;
  if (fabs(s)<1e-300){ F1=(double)(q+1)*(q+1); F0=(double)q*q; }
  else { double a1=sin(PI*(q+1)*theta), a0=sin(PI*q*theta); F1=a1*a1/(s*s); F0=a0*a0/(s*s); }
  double sum=(double)D/((double)T*T)*(rm*F1+(D-rm)*F0);
  return sum/sqrt((double)D);
}

typedef struct { double true_line, bound, maxratio_k; int maxlarge, maxsmall; double topA; } LineRes;

/* analyse line (l,n) for digit: R = inverse of x^2/g mod m/g */
static LineRes analyse_line(ll m, ll x, int g, int d, ll R, int l, int n, int r, ll T, double w, double h, int verbose){
  LineRes res={0,0,0,0,0,0};
  ll Z=m/d; int e=d/g; int N=abs(n);
  i128 X=(i128)x*x*x; i128 dm=(i128)d*m;
  /* L+nR exact (R in [0,m/g)) */
  i128 LnR=(i128)l+(i128)n*R; i128 Zr=Z/r; if (LnR % Zr != 0){ fprintf(stderr,"Zr does not divide\n"); exit(1);}
  double tot=0;
  for(int k=1;k<=64;k++){
    int D=r/(int)gcdl(k,r); ll v=k/gcdl(k,r); double eta=(D%2==0)?0.5:0.0;
    i128 P0=(i128)v*(LnR/Zr);  /* P for j'=0 */
    double i=(double)k*l;
    /* zeta = P/(dD); aliases P = P0 + j' e D ; we want zeta in [i/2-W, i/2+W] */
    double W=i/2+20.0; double dD=(double)d*D;
    /* reduce P0 near zeta ~ 0 */
    i128 step=(i128)e*D;
    i128 Pc = P0 % step; if(Pc<0) Pc+=step;  /* zeta in [0,1/g) */
    ll jlo=(ll)floor((i/2-W)*dD/(double)step)-1, jhi=(ll)ceil((i/2+W)*dD/(double)step)+1;
    double ksum=0; int nsmall=0,nlarge=0; double ldel[4],lA[4],lP[4];
    double Bblk=(double)e*D*(16+g*i/2); double lam=fmin(75.0*D/(double)m, 1/(4*Bblk));
    for(ll jj=jlo;jj<=jhi;jj++){
      i128 P=Pc+(i128)jj*step;
      double zeta=(double)P/dD; double xi=zeta-i/(double)m;
      double wt=Hf(xi)*Hf(i-xi)/g;
      /* theta = P*gamma + eta mod 1, gamma = X/(d m) */
      i128 Pm=P% (dm); if(Pm<0)Pm+=dm;
      i128 PX=(Pm*(X%dm))%dm;  /* fits: dm<2^40, product < 2^80 */
      double theta=(double)PX/(double)dm+eta; theta-=floor(theta);
      double del=theta>0.5?1-theta:theta;
      double Av=Aalias(theta,D,T);
      ksum+=wt*Av;
      if(Av*wt>res.topA) res.topA=Av*wt;
      if (fabs(zeta-i/2)<=16.0/g){ if(del<lam) nsmall++; if(Av*sqrt((double)D)>0.5){ nlarge++; if(nlarge<=4){ ldel[nlarge-1]=del; lA[nlarge-1]=Av*sqrt((double)D); lP[nlarge-1]=(double)P; } } }
    }
    /* far tail beyond W: bound with full cost 1 per unit weight */
    ksum += 2*Ofn(i,W-i/2,g);
    if(nlarge>=2){ double fB=pow(6.68*fmax(1/75.0,4*Bblk*D/MBIG),2); printf("TWO-LARGE m=%lld x=%lld g=%d d=%d line(%d,%d) r=%d k=%d i=%g D=%d B=%g lambda=%.3g f(B)=%.3g |",m,x,g,d,l,n,r,k,i,D,Bblk,lam,fB); for(int q=0;q<nlarge&&q<4;q++) printf(" P=%.0f del=%.3g A*sqrtD=%.3f;",lP[q],ldel[q],lA[q]); printf("\n"); }
    if(nsmall>res.maxsmall)res.maxsmall=nsmall; if(nlarge>res.maxlarge)res.maxlarge=nlarge;
    tot+=2*xj(w,h,(ll)k*N)*ksum;
  }
  tot+=Yc/(PI*N*(double)l*l*64*64);
  res.true_line=tot; res.bound=line_bound(g,d,l,N,r,w,h);
  return res;
}

static int row_ok(int g,int d){ return (g==3&&d==3)||(g==4&&(d==4||d==8))||(g==7&&d==7)||(g==8&&d==8)||(g==9&&(d==9||d==27)); }

int main(int argc,char**argv){
  if(argc<3){ fprintf(stderr,"usage\n"); return 1; }
  A_=0.5-1.0/MBIG; Yc=1/(2*PI*PI*A_*A_);
  const char*mode=argv[1]; ll m=atoll(argv[2]); ll b=m+1; ll E=(m+9)/10; ll Lc=(b+4)/5;
  ensure_seen(b);
  if(!strcmp(mode,"one")){ ll x=atoll(argv[3]); ll J=endJ(m,x,Lc-1), K=endK(m,x,Lc-1); printf("m=%lld x=%lld J=%lld K=%lld E=%lld\n",m,x,J,K,E); return 0; }
  if(!strcmp(mode,"elines")){
    for(ll x=1;x<m;x++){ ll J=endJ(m,x,Lc-1); if(J>=E) printf("E %lld %lld J %lld\n",b,x,J); ll K=endK(m,x,Lc-1); if(K>=E) printf("E %lld %lld K %lld\n",b,x,K); }
    return 0; }
  int ctrl=!strcmp(mode,"ctrl");
  if(!strcmp(mode,"attack")||ctrl){
    ll T=(E-5)/2; ll maxdig=(argc>3)?atoll(argv[3]):-1; ll stride=(argc>4)?atoll(argv[4]):1; ll cnt=0; ll nline=0;
    long nrow[10][28]; memset(nrow,0,sizeof nrow); long ni[10][28], nii[10][28]; memset(ni,0,sizeof ni); memset(nii,0,sizeof nii);
    ll longest=0; ll longx=0; double worst_ratio=0; int worst_large=0, worst_small=0; double worst_true=0; ll worstx=0; int wl=0,wn=0,wr=0;
    int nlong=0; double maxtrue=0,maxtrue_b=0,wr2=0,wr2t=0,smallr_ratio=0; ll nends=0,mtx=0,wr2x=0,nlines_done=0,nsmallr=0; int mtl=0,mtn=0,mtr=0,wr2l=0,wr2n=0,wr2r=0;
    for(ll x=1;x<m;x++){
      ll g=gcdl(m,(ll)((i128)x*x%m)); if(g==1) continue;
      i128 X=(i128)x*x*x; ll d=gcdl(m,(ll)(X%m));
      if(!row_ok((int)g,(int)d)) continue;
      nrow[g][d]++;
      /* (i): q in 1..64 with |qX mod+- gm| <= 300 g */
      i128 gm=(i128)g*m; i128 Xm=X%gm; i128 acc=0; int isi=0;
      for(int q=1;q<=64;q++){ acc+=Xm; if(acc>=gm)acc-=gm; i128 dd=acc< gm-acc?acc:gm-acc; if(dd<=300*(i128)g){ isi=1; break; } }
      if(isi){ ni[g][d]++; if(!ctrl) continue; } else if(ctrl) continue;
      ll Z=m/d; ll y=(ll)(((i128)x*x/g)%Z);
      int env=0;
      for(int l=1;l<=7;l++) for(int n=-8;n<=8;n++){ if(!n||gcdl(l,n)!=1) continue; ll v=(ll)(((i128)l*y+n)%Z); if(v<0)v+=Z; ll G=gcdl(Z,v); if(G==0)G=Z; ll r=Z/G; if(r<=340) env=1; }
      if(!env) continue;
      nii[g][d]++;
      cnt++;
      if((cnt-1)%maxdig==0){ nends++;
      ll J=endJ(m,x,Lc-1), K=endK(m,x,Lc-1); ll mx=J>K?J:K;
      if(mx>longest){longest=mx;longx=x;}
      if(J>=E||K>=E){ nlong++; printf("LONG m=%lld x=%lld g=%lld d=%lld J=%lld K=%lld E=%lld\n",m,x,g,d,J,K,E); fflush(stdout);} }
      /* line analysis for every envelope direction (sampled) */
      int sampled=((cnt-1)%stride==0); if(sampled) nline++;
      ll Mg=m/g; ll R=inv_mod((ll)(((i128)x*x/g)%Mg),Mg);
      double w=.076*g, h=.023999*g;
      for(int l=1;l<=7;l++) for(int n=-8;n<=8;n++){ if(!n||gcdl(l,n)!=1) continue; ll v=(ll)(((i128)l*y+n)%Z); if(v<0)v+=Z; ll G=gcdl(Z,v); if(G==0)G=Z; ll r=Z/G; if(r>340) continue; if(!sampled && r>8) continue; nlines_done++;
        LineRes lr=analyse_line(m,x,(int)g,(int)d,R,l,n,(int)r,T,w,h,0);
        double ratio=lr.true_line/lr.bound;
        if(ratio>worst_ratio){worst_ratio=ratio; worst_true=lr.true_line; worstx=x; wl=l; wn=n; wr=(int)r;}
        if(lr.true_line>maxtrue){maxtrue=lr.true_line; maxtrue_b=lr.bound; mtx=x; mtl=l; mtn=n; mtr=(int)r;}
        if(lr.true_line>1e-3 && ratio>wr2){wr2=ratio; wr2t=lr.true_line; wr2x=x; wr2l=l; wr2n=n; wr2r=(int)r;}
        if(r<=8){ if(ratio>smallr_ratio)smallr_ratio=ratio; nsmallr++; }
        if(lr.maxlarge>worst_large)worst_large=lr.maxlarge; if(lr.maxsmall>worst_small)worst_small=lr.maxsmall;
      }
    }
    printf("SUMMARY m=%lld E=%lld T=%lld\n",m,E,T);
    for(int g=0;g<10;g++)for(int d=0;d<28;d++) if(nrow[g][d]) printf("row (%d,%d): digits %ld  (i) %ld  (ii)env&~(i) %ld\n",g,d,nrow[g][d],ni[g][d],nii[g][d]);
    printf("line-analysed digits %lld\n",nline); printf("(ii)&~(i) digits %lld; ends computed %lld; long %d; longest end %lld at x=%lld = %.6f m\n",cnt,nends,nlong,longest,longx,(double)longest/m);
    printf("worst true/bound ratio %.5f (true %.6f) at x=%lld line (%d,%d) r=%d\n",worst_ratio,worst_true,worstx,wl,wn,wr);
    printf("lines analysed %lld (r<=8: %lld, worst ratio among them %.5f)\n",nlines_done,nsmallr,smallr_ratio);
    printf("largest true line %.6f (bound %.6f) at x=%lld line (%d,%d) r=%d\n",maxtrue,maxtrue_b,mtx,mtl,mtn,mtr);
    printf("worst ratio among true>1e-3: %.5f (true %.6f) at x=%lld (%d,%d) r=%d\n",wr2,wr2t,wr2x,wr2l,wr2n,wr2r);
    printf("max #aliases with delta<lambda in a 32/g block: %d ; max #large (A*sqrtD>.5) in a block: %d\n",worst_small,worst_large);
    return 0; }
  return 1;
}

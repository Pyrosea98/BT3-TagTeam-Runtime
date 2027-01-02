/* Round 169: the CPU of team fights (ideas by Neon, fitted to this game). Included by mod_cpu_tactics_native.inc.
   Veto: no technique of its own while a loose rival can punish it. Rescue: leave my fight for the one who is beating an
   ally. Split: a healthy rival an ally already has is left to him while another goes free; whoever charges is cut.
   From Normal on; each decision with its human delay. Settings: cpu_x_team (1), cpu_x_veto, cpu_x_rescue, cpu_x_split;
   cpu_r169t_side 1/2: only that team has them, 3 by turns (to measure them). */
extern int gPortTarget[];static int ct_alive_enemy(int,int),ct_hp_pct_of(int);
static struct {int now,hurtAt[CT_N],vetoAt[CT_N],vetoOn[CT_N],helpAt[CT_N],helpWho[CT_N];} sTm;static int sTmVetoes[CT_N],sTmHelps[CT_N],sTmSplits[CT_N]; /* (the counts outlive the fight clock, which is reset before the report) */
static int sTmWhy[12]; /* (the tests: what stopped a rescue or a veto) */
static int ct_tm_on(int i,const char *rule){
 int v=Port_Setting("cpu_r169t_side",0),ph;
 if(!ct_x_on(i)||!Port_Setting("cpu_x_team",1)||!Port_Setting(rule,1))return 0;
 if(!v)return 1;
 if(v<3)return Port_Team(i)==v-1;
 ph=Port_AutoBattlePairPhase();return !ph||(Port_Team(i)&1)==(ph==1);}
static void ct_tm_tick(void){ /* since when each one has been taking blows */
 int k,n=BtlChar_GetCount(),now=ct_now();
 if(now==sTm.now)return;
 if(now<sTm.now)memset(&sTm,0,sizeof(sTm));
 sTm.now=now;
 for(k=0;k<n&&k<CT_N;k++){BtlActJChr *c=BtlChar_Get(k);
  if(!c||BtlChar_IsDead(c)||!ct_in_hitstun(BtlAct_GetCurrent(c)))sTm.hurtAt[k]=0;else if(!sTm.hurtAt[k])sTm.hurtAt[k]=now?now:1;}}
static int ct_tm_loose(int i,int k,float near){ /* rival k: up, near, and no ally of mine on him */
 int j,n=BtlChar_GetCount(),a;BtlActJChr *e;float d;
 if(!ct_alive_enemy(i,k))return 0;
 e=BtlChar_Get(k);a=BtlAct_GetCurrent(e);d=ct_dist_ab(i,k);
 if(ct_in_hitstun(a)||ct_is_down(a)||BtlChar_IsFrozen(e)||d>(gPortTarget[k]==i?near:near*0.5f))return 0;
 for(j=0;j<n&&j<CT_N;j++)if(j!=i&&!Port_IsEnemy(i,j)){BtlActJChr *f=BtlChar_Get(j);if(f&&!BtlChar_IsDead(f)&&gPortTarget[k]!=i&&ct_dist_ab(j,k)<=18.0f)return 0;}
 return 1;}
static int ct_tm_veto(int i){ /* 1: no technique now */
 static const unsigned char pct[3]={55,80,95},rad[3]={35,55,75};int k,n=BtlChar_GetCount(),b,now=ct_now();CtBrain *s;
 if(n<3||i<0||i>=CT_N||!ct_tm_on(i,"cpu_x_veto"))return 0;
 s=&sCtB[i];b=ct_band(i)-2;if(b<0||!s->sensed||s->tgt<0)return 0;
 sTmWhy[0]++;
 if(s->hpPct<=15||(s->eHpPct<=20&&ct_in_hitstun(s->eAct)))return 0;
 if(sTm.vetoAt[i]&&now-sTm.vetoAt[i]>=0&&now-sTm.vetoAt[i]<20)return sTm.vetoOn[i];
 for(k=0;k<n&&k<CT_N;k++)if(k!=s->tgt&&ct_tm_loose(i,k,(float)rad[b])){
  sTm.vetoAt[i]=now?now:1;sTm.vetoOn[i]=ct_chance(i,0x169F1u,pct[b]);sTmVetoes[i]+=sTm.vetoOn[i];return sTm.vetoOn[i];}
 return 0;}
static int ct_tm_rescue(int i,int cur){ /* the rival to go for, or -1 */
 static const unsigned char pct[3]={45,75,92},hp[3]={45,65,75},late[3]={27,21,18};static const short far[3]={120,200,280}; /* (pairs fight 70 to 300 apart: measured) */
 int a,k,j,n=BtlChar_GetCount(),b,now=ct_now(),who=-1;BtlActJChr *c=BtlChar_Get(i);float best=1e9f;
 if(n<4||!ct_tm_on(i,"cpu_x_rescue"))return -1;
 ct_tm_tick();b=ct_band(i)-2;if(b<0||!c)return -1;
 if(ct_in_hitstun(BtlAct_GetCurrent(c))||ct_is_down(BtlAct_GetCurrent(c))){if(sTm.helpWho[i]>=0)sTm.helpWho[i]=-1;return -1;} /* busy with whoever hits it */
 if(sTm.helpAt[i]&&now-sTm.helpAt[i]>=0&&now-sTm.helpAt[i]<210){ /* 120 ticks on him, then 90 without another */
  k=sTm.helpWho[i];return k>=0&&now-sTm.helpAt[i]<120&&ct_alive_enemy(i,k)&&!ct_is_down(BtlAct_GetCurrent(BtlChar_Get(k)))?k:-1;}
 if(ct_hp_pct_of(i)<=20||(ct_hp_pct_of(i)<=35&&ct_r173_on(i)&&ct_r173_pincer(i)))return -1; /* (round 173: caught between two and low: himself first) */
 if(cur>=0&&cur<n&&cur<CT_N&&ct_alive_enemy(i,cur)&&ct_in_hitstun(BtlAct_GetCurrent(BtlChar_Get(cur)))&&(gPortTarget[i]==cur&&ct_dist_ab(i,cur)<=20.0f))return -1; /* its own combo is landing */
 for(a=0;a<n&&a<CT_N;a++){int hurt;BtlActJChr *f;
  if(a==i||Port_IsEnemy(i,a)||!sTm.hurtAt[a])continue;
  f=BtlChar_Get(a);if(!f||BtlChar_IsDead(f))continue;
  hurt=now-sTm.hurtAt[a];sTmWhy[1]++;if(hurt>=late[b])sTmWhy[2]++;
  if(hurt<late[b]||(ct_hp_pct_of(a)>hp[b]&&!(Port_TargetHuman(a)&&hurt>=late[b]+13)))continue;
  for(k=0;k<n&&k<CT_N;k++){int ea,taken=0;float d;
   if(!ct_alive_enemy(i,k))continue;
   sTmWhy[3]++;if(gPortTarget[k]!=a)continue;
   sTmWhy[4]++;if(ct_dist_ab(a,k)>60.0f)continue;
   sTmWhy[5]++;
   ea=BtlAct_GetCurrent(BtlChar_Get(k));if(!ct_melee_act(ea)&&!BtlAct_IsTechniqueId(ea)&&ct_dist_ab(a,k)>30.0f)continue;
   sTmWhy[6]++;
   for(j=0;j<n&&j<CT_N;j++)if(j!=i&&j!=a&&!Port_IsEnemy(i,j)&&gPortTarget[j]==k&&ct_dist_ab(j,k)<=18.0f)taken=1;
   d=ct_dist_ab(i,k);if(d>(float)far[b])sTmWhy[7]++;if(taken||d>(float)far[b]||d>=best)continue;
   best=d;who=k;}}
 if(who<0)return -1;
 sTm.helpAt[i]=now?now:1;sTm.helpWho[i]=ct_chance(i,0x169F2u,pct[b])?who:-1;
 if(sTm.helpWho[i]>=0&&++sTmHelps[i]<=6)fprintf(stderr,"bt3: cpu team: actor%d leaves actor%d and goes for actor%d, who is beating an ally (d=%d)\n",i,cur,who,(int)best);
 return sTm.helpWho[i];}
static int ct_tm_score(int i,int k,int hp,float d,int act){ /* added to the score of a target */
 static const unsigned char split[3]={12,22,28},cut[3]={10,18,24};int j,m,n=BtlChar_GetCount(),b,on=0,open=0;
 if(n<4||!ct_tm_on(i,"cpu_x_split"))return 0;
 b=ct_band(i)-2;if(b<0)return 0;
 for(m=0;m<n&&m<CT_N;m++){int t=0;if(!ct_alive_enemy(i,m))continue;
  for(j=0;j<n&&j<CT_N;j++)if(j!=i&&!Port_IsEnemy(i,j)&&gPortTarget[j]==m){BtlActJChr *f=BtlChar_Get(j);if(f&&!BtlChar_IsDead(f))t++;}
  if(m==k)on=t;else if(!t)open=1;}
 if(on>=1&&hp>35&&open)sTmSplits[i]++;
 return (act==0x37&&d<=45.0f?cut[b]:0)-(on>=1&&hp>35&&open?split[b]:0);}
extern char *getenv(const char *);static void ct_r173_report(int i,int n);
static void ct_tm_report(void){int i,n=BtlChar_GetCount();
 for(i=0;i<n&&i<CT_N;i++){
  if(n>2&&ct_tm_on(i,"cpu_x_team"))fprintf(stderr,"bt3: cpu team: a%d side%d vetoes %d rescues %d left to an ally %d\n",i,Port_Team(i),sTmVetoes[i],sTmHelps[i],sTmSplits[i]);
  if(!i&&n>2&&getenv("BT3_MOVES_LOG"))fprintf(stderr,"bt3: cpu team why: asked %d | hurt %d long %d | rivals %d on him %d near %d hitting %d far %d\n",sTmWhy[0],sTmWhy[1],sTmWhy[2],sTmWhy[3],sTmWhy[4],sTmWhy[5],sTmWhy[6],sTmWhy[7]);
  if(ct_r170_on(i))fprintf(stderr,"bt3: cpu forms: a%d side%d nearly won %d breath %d step held %d mate has him %d hands over %d presses %d rests with ki %d keeps healing %d\n",i,Port_Team(i),sR170Why[i][0],sR170Why[i][1],sR170Why[i][2],sR170Why[i][3],sR170Why[i][4],sR170Why[i][5],sR170Why[i][6],sR170Why[i][7]);
  ct_r173_report(i,n);
  memset(sR170Why[i],0,sizeof(sR170Why[i]));sTmVetoes[i]=sTmHelps[i]=sTmSplits[i]=0;}}

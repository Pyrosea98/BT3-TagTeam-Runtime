/* Round 173: what the team rules of rounds 27, 29 and 169 left out. Included by mod_cpu_tactics_native.inc before ct_group.
   Settings: cpu_team_r173 (1); cpu_r172_side 1/2: only that team has rounds 172 and 173, 3 by turns (to measure them). */
static int sR173Cd[CT_N][3],sR173Why[CT_N][5]; /* pincer, charge, support; pincers left, charges, volleys, let go, combos cut */
static int ct_r173_ready(int i,int k){int now=ct_now();if(now<sR173Cd[i][k]-900)sR173Cd[i][k]=0;return now>=sR173Cd[i][k];}
static int ct_r173_pincer(int i){ /* two who can hit me, one at each side */
 int k,j,m=0,n=BtlChar_GetCount(),x[4],z[4];float *p=(float*)BtlChar_GetPos(BtlChar_Get(i)),*q;
 if(!p||n<3)return 0;
 for(k=0;k<n&&k<CT_N&&m<4;k++){int a;BtlActJChr *e;
  if(!ct_alive_enemy(i,k)||gPortTarget[k]!=i||ct_dist_ab(i,k)>20.0f)continue;
  e=BtlChar_Get(k);a=BtlAct_GetCurrent(e);if(ct_in_hitstun(a)||ct_is_down(a)||BtlChar_IsFrozen(e)||!(q=(float*)BtlChar_GetPos(e)))continue;
  x[m]=(int)((q[0]-p[0])*16.0f);z[m]=(int)((q[2]-p[2])*16.0f);m++;}
 for(k=0;k<m;k++)for(j=k+1;j<m;j++)if(ai_r173_pincer(x[k],z[k],x[j],z[j]))return 1;
 return 0;}
static int ct_r173_ki(BtlActJChr *c){BtlActJGauge *g=BtlMember_GetActiveGauge(c);int mx=g?ct_read(g,16):0;return mx>0?(int)((long long)ct_read(g,12)*100/mx):100;}
/* a mate has been hitting this one too long: let him breathe */
static int ct_r173_let_go(int i,int t){ct_tm_tick();
 if(!ct_r173_on(i)||t<0||t>=CT_N||!sTm.hurtAt[t]||!ai_r173_let_go(ct_now()-sTm.hurtAt[t],Port_TargetHuman(t)))return 0;
 sR173Why[i][3]++;return 1;}
static void ct_r173_team(int i,BtlActJChr *c,BtlActJGauge *g){
 CtBrain *s=&sCtB[i];int n=BtlChar_GetCount(),lv=ct_band(i)-2,now=ct_now(),j,k,busy=0,first=0,melee=0,mine;float loose=1e9f;
 if(n<3||lv<0||!s->sensed||s->tgt<0||s->reactKind||!ct_r173_on(i))return;
 /* outnumbered, another one comes upon me in the middle of a combo: it is left short */
 if(s->cbN>s->cbStep&&s->cbStep>=ai_r173_steps(lv)&&ct_outnumbered(i))for(k=0;k<n&&k<CT_N;k++)if(k!=s->tgt&&ct_tm_loose(i,k,15.0f)){
  s->cbN=s->cbStep=0;s->cbAt=0;sR173Why[i][4]++;break;}
 if(!ct_free(c,i)||s->cbStep<s->cbN||now<s->flankUntil)return;
 /* one at each side: up (or down) out of the line, and the weaker one is chosen again */
 if(ct_r173_ready(i,0)&&ct_r173_pincer(i)){extern float BtlAct_GetHeight(void*);
  sR173Cd[i][0]=now+ct_jit(i,0x173A1u,120);
  if(ct_chance(i,0x173A2u,ai_r173_pincer_pct(lv))&&ct_hold(i,BtlAct_GetHeight(c)>25.0f?0x1000u:0x800u,16,24,CT_HOLD_CANCEL_ON_HIT)){
   s->lockTgt=0;if(++sR173Why[i][0]<=4)fprintf(stderr,"bt3: cpu team: actor%d leaves a pincer (health %d%%)\n",i,s->hpPct);return;}}
 if(n<4)return;
 mine=ct_r173_ki(c);
 for(j=0;j<n&&j<CT_N;j++){BtlActJChr *f;int t;
  if(j==i)continue;
  f=BtlChar_Get(j);if(!f||BtlChar_IsDead(f))continue;
  if(Port_IsEnemy(i,j)){float d;if(!ct_alive_enemy(i,j)||ct_in_hitstun(BtlAct_GetCurrent(f)))continue;d=ct_dist_ab(i,j);if(d<loose)loose=d;continue;}
  t=gPortTarget[j];
  if(t>=0&&t<n&&t<CT_N&&Port_IsEnemy(j,t)&&ct_dist_ab(j,t)<=25.0f){busy=1;if(t==s->tgt&&ct_dist_ab(j,t)<=14.0f)melee=1;}
  else if(BtlAct_GetCurrent(f)==0x37||(!Port_TargetHuman(j)&&ct_r173_ki(f)<mine))first=1;}
 if(ct_r173_ready(i,1)&&ai_r173_charge(mine,ct_read(g,20)>=100000,busy,loose>999.0f?999:(int)loose,first)){
  sR173Cd[i][1]=now+ct_jit(i,0x173B1u,150);
  if(ct_chance(i,0x173B2u,ai_r173_role_pct(lv))&&ct_charge(c,i,40,90,CT_HOLD_UNTIL_KI_FULL|CT_HOLD_CANCEL_ON_HIT|CT_HOLD_CANCEL_ON_THREAT,0)){sR173Why[i][1]++;return;}}
 /* a mate trades blows with my rival: from half way, a volley when he is not reeling */
 if(melee&&mine>=35&&s->d>=18.0f&&s->d<=32.0f&&!ct_in_hitstun(s->eAct)&&!ct_is_down(s->eAct)&&ct_r173_ready(i,2)){
  sR173Cd[i][2]=now+ct_jit(i,0x173C1u,150);
  if(ct_chance(i,0x173C2u,ai_r173_role_pct(lv)/2)&&ct_hold(i,CT_BTN_BLAST,14,24,CT_HOLD_EXCLUSIVE|CT_HOLD_CANCEL_ON_HIT|CT_HOLD_CANCEL_ON_THREAT))sR173Why[i][2]++;}}
static void ct_r173_report(int i,int n){int *w=sR173Why[i];
 if(n>2&&ct_r173_on(i))fprintf(stderr,"bt3: cpu team plus: a%d side%d pincers left %d charges covered %d volleys %d lets him go %d combos cut %d\n",i,Port_Team(i),w[0],w[1],w[2],w[3],w[4]);
 memset(w,0,5*sizeof(int));sR172Rest[i]=sR172Go[i]=0;}

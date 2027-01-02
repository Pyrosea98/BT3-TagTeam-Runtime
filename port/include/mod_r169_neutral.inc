/* ---- Round 169: the neutral game, as expert players play it ----
   Read out of ranked replays of the European game (only totals: how often, how long, from how far, what comes next).
   Between blows an expert is hardly ever still: 22 % of his time goes in short bursts of movement, some 0.2 s each,
   half of them closing in and four in ten drawing back, almost always at an angle; from 20 to 110 units he drops single
   ki blasts between two of them (6.4 a minute, 73 % followed by more movement), and comes in behind one. This CPU spent
   3.5 % moving, fired 1.6 and stood charging 10 times as long. So here, for a fighter that has nothing else to do:
   legs of movement, a blast between two, a dash behind it, and no charging with ki to spare and the rival near.
   It lives in the input layer and only fills an empty stick and an empty pad: every other decision goes first, for any
   number of fighters; one that waits its turn on a crowded target weaves round it instead of standing by.
   Settings: cpu_expert_neutral (1); cpu_r169_side as cpu_r168_side, to measure it; cpu_x_* its numbers. */
typedef struct CtX169{int legEnd,rest,shotAt,dashAt,comeAt,hot,chargeCut;float sx,sy;int legs,shots,dashes,cuts,reels;
 int act,actAt,seen,hp,tgt,on,loops,plan,at,dir,stunAt,stunG,reelAt,reelShots,eBlast,supers,guards,strings,steps,ends,long4,stun0,stunHp,esc,escAt,escBar,b1,blk,blkDo,blocked,wait,waitDo,waits,opAct,kind,pend,chases,runs,tapAct,tapDo,taps,l1At,l1Do,l1s;} CtX169;
static CtX169 sX169[CT_N];
static int Port_CpuEscapeSlotOk(int who,int slot);static int ct_b1_class(BtlActJChr *c,int slot);
static int ct_r169_on(int i){int v=Port_Setting("cpu_r169_side",0),ph;if(!v)return 1;if(v<3)return Port_Team(i)==v-1;ph=Port_AutoBattlePairPhase();return !ph||(Port_Team(i)&1)==(ph==1);}
static int ct_x_on(int i){return i>=0&&i<CT_N&&Port_Setting("cpu_expert_neutral",1)&&ct_band(i)>=2&&ct_r169_on(i);}
/* The numbers of all this, one set for each side, so that the trainer can put "the experts' numbers" against "the same with
   some changed" in the same fight. The start is what the experts' replays say. bt3_cpu_expert_r169.txt (name and value, a line
   each) is what the training has kept. Those of 100 are per cent of the table of levels beside each use, so the levels stay in
   order whatever the training says.
   bt3_cpu_expert_try.txt is only looked at in a copy of the trainer. Its cpu_x_mode says what each fight is for:
     1  every number a step up on one side and down on the other, each by its own toss: one fight says something of them all;
     2  the numbers of that file on one side, those kept on the other;
   With cpu_x_review 1, besides, what the CPU has learnt (its champion) on one side and nothing learnt on the other: does it
   still help? That is one more toss, so the same fights answer both questions. */
enum{XN_STRING,XN_LOOPS,XN_DASHSTR,XN_HUNT,XN_BLOCKED,XN_HOLD,XN_B1,XN_B1HURT,XN_L1,XN_TAP,XN_PATIENCE,XN_TECH,XN_OPTECH,XN_SHOT,XN_REELSHOT,XN_DASH,XN_REST,XN_CHARGE,XN_GUARD,XN_REEL,XN_RUN,XN_BACK,XN_ORBS,XN_JUMP,XN_N};
static const struct{const char *name;short v,step,lo,hi;}kXn[XN_N]={ /* port/tools/expertos.py has the same table */
 {"cpu_x_n_string",100,15,0,106},{"cpu_x_n_loops",5,2,1,8},{"cpu_x_dashstr",42,18,0,100},{"cpu_x_n_hunt",100,30,0,106},
 {"cpu_x_n_blocked",100,30,0,106},{"cpu_x_n_hold",100,40,0,170},{"cpu_x_n_b1",100,30,0,130},{"cpu_x_b1_pct",5,2,1,20},
 {"cpu_x_l1",25,20,0,80},{"cpu_x_n_tap",100,35,0,120},{"cpu_x_n_patience",100,30,0,115},{"cpu_x_n_tech",100,25,0,130},
 {"cpu_x_n_optech",100,35,0,165},{"cpu_x_shot",42,15,15,200},{"cpu_x_n_reelshot",4,2,0,6},{"cpu_x_dash",35,20,0,90},
 {"cpu_x_rest",20,15,0,90},{"cpu_x_n_charge",50,15,30,200},{"cpu_x_guard",15,10,0,40},{"cpu_x_reel",12,3,6,30},
 {"cpu_x_n_run",100,40,0,160},{"cpu_x_n_back",100,35,30,200},{"cpu_x_n_orbs",100,60,0,250},{"cpu_x_n_jump",34,18,0,70}};
/* One set for a fight of two, another for a fight of more (its lines begin with m_; without them, the same as the first):
   what helps alone against one can harm with a second rival at one's back. */
static short sXn[2][2][XN_N];static int sXnRead,sXnMode[2],sXnSeq[2],sXnSide,sXnSign,sXnReview;static unsigned sXnFight;
static int ct_xn_same(const char *a,const char *b){while(*a&&*a==*b){a++;b++;}return !*a&&!*b;}
static short ct_xn_clamp(int k,int v){return (short)(v<kXn[k].lo?kXn[k].lo:v>kXn[k].hi?kXn[k].hi:v);}
static void ct_xn_file(const char *path,short *one,short *more,int trial){FILE *f=fopen(path,"r");char nm[40];int v,k,m,own[XN_N];if(!f)return;
 for(k=0;k<XN_N;k++)own[k]=trial;
 while(fscanf(f,"%39s %d",nm,&v)==2){const char *q=nm;m=nm[0]=='m'&&nm[1]=='_';if(m)q=nm+2;
  if(trial&&ct_xn_same(q,"cpu_x_mode"))sXnMode[m]=v;else if(trial&&ct_xn_same(q,"cpu_x_seq"))sXnSeq[m]=v;else if(trial&&ct_xn_same(q,"cpu_x_review"))sXnReview=v;
  for(k=0;k<XN_N;k++)if(ct_xn_same(q,kXn[k].name)){if(m){more[k]=ct_xn_clamp(k,v);own[k]=1;}else{one[k]=ct_xn_clamp(k,v);if(!own[k])more[k]=one[k];}}}
 fclose(f);}
static void ct_xn_read(void){int j,m;unsigned h;short base[2][XN_N];sXnRead=1;sXnMode[0]=sXnMode[1]=sXnSeq[0]=sXnSeq[1]=sXnReview=0;
 for(j=0;j<XN_N;j++)base[0][j]=base[1][j]=(short)Port_Setting(kXn[j].name,kXn[j].v);
 ct_xn_file("bt3_cpu_expert_r169.txt",base[0],base[1],0);for(m=0;m<2;m++)for(j=0;j<XN_N;j++)sXn[m][0][j]=sXn[m][1][j]=base[m][j];
 if(!Port_Setting("train_worker",0))return;
 h=(unsigned)Port_Setting("auto_battles_runs",1)*2654435761u^(++sXnFight*2246822519u);for(j=0;j<4;j++){h^=h<<13;h^=h>>17;h^=h<<5;h+=0x169u;}
 sXnSign=(int)(h&0xFFFFFFu);sXnSide=(int)(h>>27)&1;ct_xn_file("bt3_cpu_expert_try.txt",sXn[0][sXnSide],sXn[1][sXnSide],1);
 for(m=0;m<2;m++){
  if(sXnMode[m]==1)for(j=0;j<XN_N;j++){int d=(sXnSign>>j)&1?kXn[j].step:-kXn[j].step;sXn[m][1][j]=ct_xn_clamp(j,base[m][j]+d);sXn[m][0][j]=ct_xn_clamp(j,base[m][j]-d);}
  else if(sXnMode[m]!=2)for(j=0;j<XN_N;j++)sXn[m][0][j]=sXn[m][1][j]=base[m][j];}}
static int ct_xn(int i,int k){int m;if(!sXnRead)ct_xn_read();m=BtlChar_GetCount()>2;return sXn[m][sXnMode[m]&&i>=0&&i<CT_N?Port_Team(i)&1:0][k];}
/* the review: 1 the side with what was learnt, 0 the one without; -1: no such thing */
static int ct_xn_review(int i){if(!sXnRead)ct_xn_read();return !sXnReview?-1:(Port_Team(i)&1)==sXnSide;}
/* The end of a fight, for the trainer: x, orders, mode, the tosses, the side tried (and the one with what was learnt),
   the share of the damage of side 1 (per mille), fighters, whether it was a review */
static void ct_xn_result(void){int i,n=0,d[2]={0,0};FILE *f;if(!sXnRead||!sXnMode[BtlChar_GetCount()>2])return;
 for(i=0;i<BtlChar_GetCount()&&i<CT_N;i++){if(Port_TargetHuman(i)||ct_band(i)<2)return;d[Port_Team(i)&1]+=sCtB[i].stDealt;n++;}
 if(n<2||d[0]+d[1]<200)return;
 f=fopen("bt3_train_diary.txt","a");if(!f)return;
 fprintf(f,"x %d %d %d %d %d %d %d\n",sXnSeq[n>2],sXnMode[n>2],sXnSign,sXnSide,(int)(1000LL*d[1]/(d[0]+d[1])),n,sXnReview);fclose(f);}
static int ct_xp(int i,int k,int pct){pct=pct*ct_xn(i,k)/100;return pct>98?98:pct;}
static int ct_x_walk(int a){return a>=0xD&&a<=0x18;}
/* walking on its own legs is as free as standing: whatever the brain decides starts from there */
static int ct_x_free(int i,int act){return i>=0&&i<CT_N&&sX169[i].hot&&ct_now()-sX169[i].hot<=2&&act>=0xE&&act<=0x13;}
/* 0x44 rush; 0x1F the short dash out of it; 0x5E..0x66 its finishers; 0x8D..0x8F the blows out of the dash */
static int ct_x_str(int a){return a==0x44||a==0x1F||(a>=0x5E&&a<=0x66)||(a>=0x8D&&a<=0x8F);}
/* the blows that send him away; the flight after him (0x19) and the blow at its end (0x53..0x57) */
static int ct_x_send(int a){return a==0x5E||(a>=0x89&&a<=0x8C)||a==0x47||a==0x49||a==0x4A;}
static int ct_x_hunt(int a){return a==0x19||(a>=0x53&&a<=0x57);}
static int ct_x_want(int i,unsigned buttons){CtBrain *s=&sCtB[i];BtlActJChr *c;int a;
 if(!s->sensed||s->tgt<0||!ct_x_on(i))return 0;
 c=BtlChar_Get(i);a=c?BtlAct_GetCurrent(c):0;
 if(ct_x_str(a)||ct_x_send(a)||ct_x_hunt(a)||ct_in_hitstun(a)||ct_now()-sX169[i].stunAt<14)return 1;
 if(s->reactKind)return 0;
 if((buttons&CT_BTN_CHARGE)||(s->eAct==0x44&&s->d<=13.0f)||ct_now()-sX169[i].wait<14)return 1;
 return s->d>9.0f&&s->d<900.0f;}
/* ---- strings ---- What the experts press while the rival reels, and when (their 25 ticks a second made 30):
     rush, 1 more tap, blast at 13 -> 0x62, rush again at 16..23          rush, 2 taps, blast at 22 -> 0x61, rush again
     rush, 3 taps, blast at 26 -> 0x60, rush again                        rush, blast at 8 -> 0x63, which throws him away
     rush to its end (5 taps), dash at 39 -> 0x1F, 5 later up / down / no direction + rush -> 0x8D / 0x8E / 0x8F, and
     rush again at 10. That one, twice round, takes 15 to 20 % of a bar, the most of all they do.
   And the hunt: a blow that sends him away, dash 20 later -> 0x19 straight at him, rush 2 later (with a direction or none)
   -> 0x53..0x57, and rush at 19 -> the rush again, which closes the circle.
   Only on a blow that took health; how often, and how many times round, is the level. */
static int ct_x_string(int i,CtBrain *s,BtlActJChr *c,unsigned *buttons,float *sx,float *sy,int now,int act){
 static const int pct[5]={0,0,45,78,94},cap[5]={0,0,1,3,5};CtX169 *x=&sX169[i];int band=ct_band(i),t,w,r;BtlActJChr *en;BtlActJGauge *eg;
 if(act!=x->act||now-x->seen>3){int was=x->act;x->act=act;x->actAt=now;x->plan=0;
  if(!(ct_x_str(act)||ct_x_send(act)||ct_x_hunt(act))||now-x->seen>3||!(ct_x_str(was)||ct_x_send(was)||ct_x_hunt(was))){x->loops=0;x->on=0;}
  else if(x->on)x->steps++;}
 x->seen=now;
 if(!Port_Setting("cpu_x_string",1)||s->tgt<0||s->tgt>=BtlChar_GetCount()||s->holdButtons)return 0;
 en=BtlChar_Get(s->tgt);eg=en?BtlMember_GetActiveGauge(en):0;if(!en||!eg||BtlChar_IsDead(en))return 0;
 t=now-x->actAt;
 if((ct_x_send(act)||ct_x_hunt(act))&&Port_Setting("cpu_x_hunt",1)){int reel=ct_in_hitstun(BtlAct_GetCurrent(en))&&!ct_is_down(BtlAct_GetCurrent(en));
  if(!reel||ct_read(BtlMember_GetActiveGauge(c),12)<8000)return 0;
  if(ct_x_send(act)){
   if(x->at!=x->actAt){x->at=x->actAt;x->dir=ct_rand(i,0x169C7u,100);x->on=ct_r28_may_melee(i)&&ct_chance(i,0x169C8u,ct_xp(i,XN_HUNT,pct[band]));if(x->on)x->chases++;}
   if(!x->on||t>34)return 0;
   if(s->cbStep<s->cbN){s->cbN=s->cbStep=0;s->cbAt=0;}s->press=0;*buttons&=~(CT_BTN_FACE|CT_BTN_UP|CT_BTN_DOWN);if(sx)*sx=0.0f;if(sy)*sy=0.0f;
   if(t>=18&&(t&3)<2)*buttons|=0x2u;
   return 1;}
  if(!x->on)return 0;
  *buttons&=~(CT_BTN_FACE|CT_BTN_UP|CT_BTN_DOWN);if(sx)*sx=0.0f;if(sy)*sy=0.0f;
  if(act==0x19){if(t>=2){if((t&3)<2)*buttons|=CT_BTN_RUSH; /* none 60 %, up 19, left 12, right 5, down 4 */
    if(x->dir>=60&&x->dir<79){*buttons|=CT_BTN_UP;if(sy)*sy=-1.0f;}else if(x->dir>=79&&x->dir<96){if(sx)*sx=x->dir<91?-1.0f:1.0f;}else if(x->dir>=96){*buttons|=CT_BTN_DOWN;if(sy)*sy=1.0f;}}
   return 1;}
  if(s->d>60.0f){if(t>=38&&(t&3)<2)*buttons|=0x2u;}else if(t>=17&&t%5<2)*buttons|=CT_BTN_RUSH;
  if(t>60){x->on=0;return 0;}
  return 1;}
 if(!ct_x_str(act))return 0;
 if(!x->on){ /* the first rush: it has to hurt */
  if(act!=0x44)return 0;
  if(t==0||x->tgt!=s->tgt){x->hp=eg->health;x->tgt=s->tgt;return 0;}
  /* blocked: the experts do not stay in front of a guard: a finisher (31 %), a vanish (27 %) or away (23 %) */
  if(eg->health>=x->hp&&t>=13&&ct_is_guard_act((uint16_t)BtlAct_GetCurrent(en))&&Port_Setting("cpu_x_blocked",1)){
   if(x->blk!=x->actAt){x->blk=x->actAt;r=ct_rand(i,0x169C5u,100);x->blkDo=!ct_chance(i,0x169C6u,ct_xp(i,XN_BLOCKED,pct[band]))?0:r<38?1:r<72&&ct_read(BtlMember_GetActiveGauge(c),12)>=CT_KI_RESERVE?2:3;if(x->blkDo)x->blocked++;}
   if(!x->blkDo||t>34)return 0;
   if(s->cbStep<s->cbN){s->cbN=s->cbStep=0;s->cbAt=0;}s->press=0;*buttons&=~(CT_BTN_FACE|CT_BTN_UP|CT_BTN_DOWN);if(sy)*sy=0.0f;
   if(sx)*sx=x->blkDo==1?0.0f:(x->actAt&1)?1.0f:-1.0f;
   if(t%4<2)*buttons|=x->blkDo==1?CT_BTN_BLAST:x->blkDo==2?CT_BTN_GUARD:0x2u;
   return 1;}
  if(eg->health>=x->hp||!ct_in_hitstun(BtlAct_GetCurrent(en)))return 0;
  if(x->at==x->actAt)return 0; /* asked already for this one */
  x->at=x->actAt;if(!ct_chance(i,0x169C1u,ct_xp(i,XN_STRING,pct[band])))return 0;
  x->on=1;x->strings++;x->loops=0;
  if(s->cbStep<s->cbN){if(s->cbOk[s->cbRoute&7]<60000)s->cbOk[s->cbRoute&7]++;s->cbN=s->cbStep=0;s->cbAt=0;}s->press=0;
 }
 if(act==0x44&&!x->plan){ /* 1: 0x62, 2: 0x61, 3: 0x60, 4: the dash, 5: the end */
  x->loops++;if(x->loops==4)x->long4++;
  if(x->loops>(cap[band]*ct_xn(i,XN_LOOPS)+2)/5||(x->loops>1&&!ct_chance(i,0x169C2u+(unsigned)x->loops,ct_xp(i,XN_STRING,pct[band]))))x->plan=5;
  else{r=ct_rand(i,0x169C3u+(unsigned)x->loops,100);w=ct_xn(i,XN_DASHSTR);x->plan=r<w?4:r<w+22?1:r<w+42?2:r<w+52?3:5;}
  if(x->plan==5)x->ends++;
  x->dir=ct_rand(i,0x169C4u+(unsigned)x->steps,100);}
 *buttons&=~(CT_BTN_FACE|CT_BTN_UP|CT_BTN_DOWN);if(sx)*sx=0.0f;if(sy)*sy=0.0f;
 if(act==0x44){extern s32 BtlParam_GetUnk84(BtlActJChr*,u32); /* Which finisher the blast button gives now: the fighter's own table, by the
  blows of the rush so far. 0..2 (0x60, 0x61, 0x62) let the rush go on, 3 and up send him away. So nobody presses by the clock: each
  fighter of the roster waits for the blow of his that keeps his string alive. */
  int f=x->plan==4?39:x->plan==2?15:6,k=BtlParam_GetUnk84(c,(u32)(ct_read(c,0xD60)+4)%5u),go;
  if(t>70)return 0;
  if(x->plan<4&&t>32)x->plan=4; /* his table has none: the dash */
  go=t<f?0:x->plan==4?1:x->plan==5?(k>=3||t>=26):x->plan==3?k<=2:(k==1||k==2);
  if(go){if((t&3)<2)*buttons|=x->plan==4?0x2u:CT_BTN_BLAST;}
  else if(t%8<2)*buttons|=CT_BTN_RUSH;
  return 1;}
 if(act==0x1F){if(t>=4&&((t-4)&3)<2){if(x->dir>=88)*buttons|=CT_BTN_BLAST;else{*buttons|=CT_BTN_RUSH;
   if(x->dir<33){*buttons|=CT_BTN_UP;if(sy)*sy=-1.0f;}else if(x->dir<66){*buttons|=CT_BTN_DOWN;if(sy)*sy=1.0f;}}}
  return 1;}
 if(act>=0x8D){if(t>=4&&t%4<2)*buttons|=CT_BTN_RUSH;return 1;}
 /* a finisher: 0x63 sends him away (what follows is a chase or a technique), the others let the rush go on */
 if(act==0x63&&x->dir>=30){x->on=0;if(Port_Setting("cpu_route_chase",1))sR86ChaseAt[i]=now?now:1;return 0;}
 if(t>=7&&t%5<2)*buttons|=CT_BTN_RUSH;
 return 1;}
/* Struck: three things the experts do while they reel, all of them with the buttons, as a player would.
   - Their Blast 1: nine of every ten are spent here, to get out of a string (this CPU spent them from afar).
   - Against the blow that comes out of the dash (0x70..0xAD) they tap guard: 38 % appear behind, 20 % vanish.
   - Against the rush they hold guard, so that the first gap finds them blocking (27 to 38 %).
   - The double tap of lock-on (0x42), which costs 5000 of health: 14 to 16 % of the times a string has hurt them, 0.7 to
     2 s into it, nearly always against the rush. Only with health to pay for it, and once a string.
   Health lost in the string opens the first: a stock is not spent on two blows. */
static void ct_x_reel(int i,CtBrain *s,BtlActJChr *c,BtlActJGauge *g,unsigned *buttons,float *sx,float *sy,int now,int act){
 static const int gp[5]={0,0,15,35,55},bp[5]={0,0,20,45,75};CtX169 *x=&sX169[i];int st=ct_in_hitstun(act),mx=ct_read(g,4),k,tech;
 if(!Port_Setting("cpu_x_def",1))return;
 if(st){
  if(now-x->stunAt>14){x->stun0=now;x->stunHp=g->health;x->esc=0;x->stunG=ct_chance(i,0x169D1u,ct_xp(i,XN_HOLD,gp[ct_band(i)]));if(x->stunG)x->guards++;}
  x->stunAt=now;}
 if(now-x->stunAt>=7||s->holdButtons||s->press)return;
 if(st&&!x->esc&&s->d<=18.0f&&!ct_is_down(act)&&mx>0&&x->stunHp-g->health>=mx/100*ct_xn(i,XN_B1HURT)){
  x->esc=-1;
  if(Port_Setting("cpu_x_b1",1)&&ct_chance(i,0x169D2u,ct_xp(i,XN_B1,bp[ct_band(i)]))){BtlActJMember *m=BtlMember_GetActive(c);
   for(k=0;k<2;k++){int cl;if(BtlSkill_GetId(c,k)<=0||ct_read(g,20)<100000||!Port_CpuEscapeSlotOk(i,k))continue;cl=ct_b1_class(c,k);
    if(cl==2||(cl==3&&s->hpPct>70))continue;
    if(m&&ct_r127_save_stock(i,m->chara,m->costume,ct_read(g,20)))continue;
    x->esc=k+1;x->escAt=now;x->escBar=ct_read(g,20);break;}}}
 if(x->esc>0){
  if(ct_read(g,20)<x->escBar-50000){x->b1++;x->esc=-1;return;}
  if(now-x->escAt<75){*buttons&=~(CT_BTN_FACE|CT_BTN_DOWN|CT_BTN_UP);*buttons|=CT_BTN_CHARGE;if(now>x->escAt&&(now-x->escAt)%5<2)*buttons|=CT_BTN_GUARD; /* charge held, guard pressed anew */if(sx)*sx=0.0f;
   if(x->esc==2){*buttons|=CT_BTN_UP;if(sy)*sy=-1.0f;}else if(sy)*sy=0.0f;return;}
  x->esc=-1;}
 /* the double tap: two presses with a gap, then hands off */
 if(st&&x->l1Do!=x->stun0&&s->eAct==0x44&&s->d<=18.0f&&!ct_is_down(act)&&now-x->stun0>=20&&g->health>15000&&mx>0&&x->stunHp-g->health>=mx/100*4){static const int lp[5]={0,0,25,60,100};
  x->l1Do=x->stun0;x->l1At=ct_chance(i,0x169D3u,ct_xn(i,XN_L1)*lp[ct_band(i)]/100)?now:0;if(x->l1At)x->l1s++;}
 if(x->l1At&&now>=x->l1At&&now-x->l1At<8){k=now-x->l1At;*buttons&=~(CT_BTN_FACE|0x4000u);if(k<2||(k>=4&&k<6))*buttons|=0x4000u;return;}
 tech=(s->eAct>=0x70&&s->eAct<=0xAD)||s->eAct==0x46||(s->eAct>=0x53&&s->eAct<=0x57);
 /* a blow that arrives flying: the tap is for that blow, whatever the hands do against the rush, and from further away */
 if(tech&&s->d<=45.0f&&Port_Setting("cpu_x_tap",1)){static const int tp[5]={0,0,25,55,80};
  if(x->tapAct!=s->eAct){x->tapAct=s->eAct;x->tapDo=ct_chance(i,0x169D4u+(unsigned)s->eAct,ct_xp(i,XN_TAP,tp[ct_band(i)]));if(x->tapDo)x->taps++;}
  if(x->tapDo){*buttons&=~CT_BTN_FACE;if(now%5<2)*buttons|=CT_BTN_GUARD;return;}}
 else if(!tech)x->tapAct=0;
 if(!x->stunG||s->d>16.0f)return;
 if(st||tech||ct_melee_act(s->eAct)||s->eAct==0x44){*buttons&=~CT_BTN_FACE;if(!tech||now%6<2)*buttons|=CT_BTN_GUARD;}
}
/* A rush thrown into the rival's own rush lands one time in twenty (the experts do it a quarter as often, and better):
   block his and strike when it ends. */
static void ct_x_patience(int i,CtBrain *s,BtlActJChr *c,unsigned *buttons,int now,int act){static const int pct[5]={0,0,30,60,85};CtX169 *x=&sX169[i];
 int his=s->eAct==0x44&&s->d<=13.0f&&Port_CamTarget(s->tgt)==i;
 if(!Port_Setting("cpu_x_patience",1)||s->reactKind||s->holdButtons||!(ct_idle_act(act)||ct_x_walk(act)||act==0x38))return;
 if(!his){if(x->wait&&now-x->wait<14&&x->waitDo&&s->d<=11.0f&&(s->eAct==0xB||(s->eAct>=0x5E&&s->eAct<=0x66))){*buttons&=~CT_BTN_FACE;if(now%4<2)*buttons|=CT_BTN_RUSH;}return;} /* his string is over: now */
 if(!x->wait||now-x->wait>20){x->waitDo=ct_chance(i,0x169F1u,ct_xp(i,XN_PATIENCE,pct[ct_band(i)]));if(x->waitDo)x->waits++;}
 x->wait=now;
 if(!x->waitDo)return;
 if(s->cbStep<s->cbN){s->cbN=s->cbStep=0;s->cbAt=0;}s->press=0;*buttons&=~CT_BTN_FACE;*buttons|=CT_BTN_GUARD;}
static void ct_x_leg(int i,CtBrain *s,CtX169 *x,int now,int ki){
 int r=ct_rand(i,0x169A1u+(unsigned)x->legs,100),far=s->d>120.0f,mid=s->d>25.0f,side=ct_rand(i,0x169A2u+(unsigned)x->legs,2)?1:-1,wait=!ct_r28_may_melee(i);
 int back=wait?45:s->hpPct<35?45:s->plan==2?50:s->plan==3||s->plan==1?20:35;
 back=ct_xp(i,XN_BACK,back);
 x->legs++;
 if(far){x->sx=0.35f*side;x->sy=-0.95f;}
 else if(mid){if(r<back){x->sx=0.75f*side;x->sy=0.6f;}else if(r<back+15){x->sx=0.95f*side;x->sy=0.0f;}else{x->sx=0.6f*side;x->sy=-0.75f;}}
 else{if(r<back){x->sx=0.7f*side;x->sy=0.65f;}else{x->sx=0.95f*side;x->sy=-0.15f;}}
 /* How they cover ground: taps of the dash, a sixth of a second each (13 a minute, from 80 to 200 away), not a long run */
 x->kind=s->d>50.0f?ct_chance(i,0x169A6u+(unsigned)x->legs,ct_xp(i,XN_RUN,60)):s->d>25.0f?ct_chance(i,0x169A7u+(unsigned)x->legs,ct_xp(i,XN_RUN,22)):0;if(x->kind)x->runs++;
 if(x->kind){x->legEnd=now+5+ct_rand(i,0x169A8u,5);x->rest=x->legEnd+2+ct_rand(i,0x169A5u,4);return;}
 x->legEnd=now+(far?12:5)+ct_rand(i,0x169A3u+(unsigned)x->legs,far?14:9);
 x->rest=x->legEnd+(ct_chance(i,0x169A4u+(unsigned)x->legs,ct_xn(i,XN_REST)+(ct_band(i)==2?35:0))?2+ct_rand(i,0x169A5u,6):0);
 (void)ki;
}
/* From the input layer, when no hold, press, route or flank is under way. */
static void ct_x_overlay(int i,CtBrain *s,BtlActJChr *c,BtlActJGauge *g,unsigned *buttons,float *sx,float *sy,int now,int act){
 CtX169 *x=&sX169[i];int ki=ct_read(g,12),keep=ct_xn(i,XN_CHARGE)*1000,shot=ct_xn(i,XN_SHOT),dash=ct_xn(i,XN_DASH);
 int k,cost=0,band=ct_band(i),reel=ct_in_hitstun(s->eAct)&&!ct_is_down(s->eAct);
 if(!ct_x_want(i,*buttons)||s->reactKind||!sx||!sy||s->d<=9.0f)return;
 if(!Port_Setting("cpu_x_move",1))return;
 for(k=2;k<4;k++){int q=BtlSuper_GetKiCost(c,k);if(q>cost)cost=q;}
 /* a technique at a rival who reels lands 86 % of the time (59 % at one who walks), from 50 to 150 away */
 if(!reel)x->reelAt=0;
 else if(!x->reelAt&&ct_free(c,i)){static const int tp[5]={0,0,25,50,75};x->reelAt=now?now:1;x->reelShots=0;
  if(Port_Setting("cpu_x_tech",1)&&ct_free(c,i)&&s->d>=14.0f&&s->d<=170.0f&&ki>=30000&&ct_chance(i,0x169E1u,ct_xp(i,XN_TECH,tp[band]))&&ct_super(c,i,BtlChar_TestFlag(c,6)?1:0)){x->supers++;return;}}
 /* a rival busy with something he cannot drop (a charge, his blasts, a blow at the air, a technique at another): 75 to
    89 % land there, against 59 % on one who walks */
 {int ea=s->eAct,busy=ea==0x37||(ea>=0xAF&&ea<=0xB3)||(ea>=0x47&&ea<=0x52)||(ea>=0x70&&ea<=0xAD)||BtlAct_IsTechniqueId(ea);static const int op[5]={0,0,18,38,58};
  if(busy&&ea!=x->opAct&&s->d>=22.0f&&s->d<=170.0f&&cost>0&&ki>=cost&&ct_free(c,i)){x->opAct=ea;
   if(Port_Setting("cpu_x_tech",1)&&!(BtlAct_IsTechniqueId(ea)&&Port_CamTarget(s->tgt)==i)&&ct_chance(i,0x169E3u,ct_xp(i,XN_OPTECH,op[band]))&&ct_super(c,i,BtlChar_TestFlag(c,6)?1:0)){x->supers++;return;}}
  if(!busy)x->opAct=0;}
 /* a rival's ki blasts: the experts take one in four on their guard */
 {int eb=s->eAct>=0xAE&&s->eAct<=0xB3;static const int gp[5]={0,0,12,24,36};
  if(eb&&!x->eBlast&&Port_Setting("cpu_x_def",1)&&ct_free(c,i)&&s->d>=14.0f&&s->d<=150.0f&&Port_CamTarget(s->tgt)==i&&ct_chance(i,0x169E2u,ct_xp(i,XN_ORBS,gp[band]))&&ct_hold(i,CT_BTN_GUARD,10,18,CT_HOLD_EXCLUSIVE))x->guards++;
  x->eBlast=eb;if(s->holdButtons)return;}
 /* a charge with ki to spare and the rival in reach only gives him the opening; to spare is what his dearest Blast 2
    asks and most of a bar more */
 if(keep>0&&keep<cost+15000)keep=cost+15000;
 if((*buttons&CT_BTN_CHARGE)&&keep>0&&ki>=keep&&s->d<140.0f&&!ct_is_down(s->eAct)&&!BtlChar_TestFlag(c,6)&&!(BtlMember_IsKiFull(c)&&ct_read(g,20)>=100000)){
  *buttons&=~CT_BTN_CHARGE;if(now-x->chargeCut>30)x->cuts++;x->chargeCut=now;}
 if(*buttons||*sx>0.2f||*sx<-0.2f||*sy>0.2f||*sy<-0.2f)return; /* the game's own AI is doing something */
 if(!(ct_idle_act(act)||ct_x_walk(act))||ct_threat(i)||BtlAct_IsTechniqueId(s->eAct)||s->supAt&&now-s->supAt<20)return;
 if(x->dashAt&&now>=x->dashAt){int late=now-x->dashAt;x->dashAt=0;
  if(late<20&&s->d>12.0f&&s->d<=90.0f&&!ct_melee_act(s->eAct)&&!ct_is_down(s->eAct)&&ct_r28_may_melee(i)&&ct_queue(c,i,0x34)){x->dashes++;x->comeAt=now+45;return;}}
 /* Four ways to fire, as they do: standing 58 %, out of the dash (from 55 on) 17 %, held, and up with a jump and the shot
    down at him (30 to 80 away: 68 % land and take twice as much) */
 if(now>=x->shotAt&&s->d>=15.0f&&s->d<=230.0f&&ki>=(reel?22000:28000)&&shot>0&&!ct_is_down(s->eAct)&&ct_r29_armor(i,s->tgt)<2){
  int q=ct_rand(i,0x169B1u+(unsigned)x->shots,100),side=ct_rand(i,0x169B6u+(unsigned)x->shots,3)-1;
  x->shotAt=now+shot*(60+ct_rand(i,0x169B2u+(unsigned)x->shots,81))/100*(band==2?2:1);
  if(reel&&band>=3&&x->reelShots<(ct_xn(i,XN_REELSHOT)+(band==4?0:1))/(band==4?1:2)){x->reelShots++;x->shotAt=now+12+ct_rand(i,0x169B5u,8);} /* blast, a step, blast: he reels from one to the next */
  x->shots++;
  if(s->d>=28.0f&&s->d<=90.0f&&q<ct_xn(i,XN_JUMP)){x->kind=2;x->sx=0.7f*side;x->sy=-0.6f;x->legEnd=now+9;x->rest=now+18;x->pend=now+5;}
  else if(s->d>=55.0f&&q<36+ct_xn(i,XN_JUMP)){x->kind=1;x->sx=0.6f*side;x->sy=-0.8f;x->legEnd=now+9;x->rest=now+18;x->pend=now+4;}
  else if(s->d<=130.0f){x->pend=now;x->legEnd=now;x->rest=now+3;}
  if(now>=x->comeAt&&ct_chance(i,0x169B3u+(unsigned)x->shots,dash))x->dashAt=now+10+ct_rand(i,0x169B4u,7);
 }
 if(now>=x->rest&&!x->pend)ct_x_leg(i,s,x,now,ki);
 if(now<x->legEnd){*sx=x->sx;*sy=x->sy;x->hot=now;*buttons|=x->kind==1?0x2u:x->kind==2?0x800u:0u;}
 if(x->pend&&now>=x->pend){if(now<x->pend+2)*buttons|=CT_BTN_BLAST;else x->pend=0;}
}
static void ct_x_report(void){int i;for(i=0;i<BtlChar_GetCount()&&i<CT_N;i++){CtX169 *x=&sX169[i];
  if(x->legs||x->cuts||x->strings)fprintf(stderr,"bt3: cpu neutral: a%d side%d legs %d shots %d dashes %d charge cuts %d reels %d | strings %d steps %d ends %d long %d supers %d guards %d b1 %d blocked %d waits %d chases %d runs %d taps %d l1 %d\n",i,ct_r169_on(i),x->legs,x->shots,x->dashes,x->cuts,x->reels,x->strings,x->steps,x->ends,x->long4,x->supers,x->guards,x->b1,x->blocked,x->waits,x->chases,x->runs,x->taps,x->l1s);}
 ct_xn_result();memset(sX169,0,sizeof(sX169));sXnRead=0;}

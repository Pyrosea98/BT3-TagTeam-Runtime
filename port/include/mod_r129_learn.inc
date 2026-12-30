/* Round 129: the CPU learns fight by fight (rules by Neon, reviewed by Gemini: ai_learn_r129.h, ai_r129.h).
   Up close (ct_combo_pick) and at mid range one arbiter picks among eight options: probe, short route, long route,
   smash, grab, ki, Blast 2, evade / dash in. Its odds are multiplied by what this rival has been answering in this
   fight, by what is known of the person at that pad, and by what each option has given before in that situation
   (kind of fighter x rival state x distance, and the character's own difference). Every choice is scored 2.5 s later
   by the health it took less the health it cost.
   In the auto battles the table that is learning (the challenger) fights the champion's frozen one in the paired
   repeats: when the sequential test says it is better it becomes the champion; when it is worse the champion comes
   back. The first champion is the CPU of round 128, without arbiter.
   Round 130: pairs go in threes, two measured and one to train (both sides learn and try what is barely tried); a miss
   costs; a lost test keeps part; at least 80 pairs and the same proof to win as to lose.
   Files: bt3_cpu_learn_r129.txt, bt3_cpu_champion_r129.txt. Off online and in replays. Option cpu_learn_r129. */
#define CT_L129_WINDOW 75
typedef struct{int at,arch,chara,st,dist,opt,dealt,taken,ki,hp,ehp,d;}CtL129Try;
static AiL129Table sL129A,sL129C; /* the one that learns, the champion */
/* Round 132: the challenger is a frozen copy (X): until now it went on learning while it was measured. The training
   fights have a league of rivals (six styles, the champion, old champions). A copy of the game started by the trainer
   (setting train_worker, port/tools/entrenar.py) writes nothing but its diary: a line for each choice and each pair;
   the trainer puts the diaries of all the copies together, judges, and hands the new tables out. */
#define CT_L132_BUF 4096
static AiL129Table sL132X,sL132Old[AI_R132_OLD];static int sL132HaveX,sL132XDirty,sL132OldN,sL132Seq=-1,sL132ExamOn=1,sL132BufN;
static AiR132Rivals sL132Train,sL132Panel;static int sL132Rival,sL132RivalFor;static short sL132Buf[CT_L132_BUF][11];
extern int Port_TrainRand(int);
static int ct_l132_worker(void){return Port_Setting("train_worker",0)!=0;}
static AiL129Intra sL129In[CT_N][CT_N];static AiL129Human sL129H[4];static CtL129Try sL129T[CT_N][4];
static AiR130Miss sL130Miss[CT_N];static int sL130MissT[CT_N],sL130Train,sL130New,sL130Fights;
#define CT_L130_SPRT(p) ai_r126_sprt_init(p,30,40,80,600,768,-768)
static AiR126Sprt sL129Ab;static AiR129Solo sL129Solo;
static int sL129Loaded,sL129Dirty,sL129CDirty,sL129Gen,sL129Distrust,sL129Wins,sL129Losses,sL129Pairs,sL129PairSeq,sL129Seen;
static int sL129Mode[CT_N],sL129Meas[CT_N],sL129Have[CT_N],sL129PMode[CT_N],sL129PSc[CT_N],sL129POk[CT_N]; /* mode: 0 as round 128, 1 the one that learns, 2 the champion */
static int sL129PrevAct[CT_N],sL129PrevTgt[CT_N],sL129HPrev[4],sL129Use[AI_L129_OPTS][2]; /* this session: chosen, took more than it cost */
static int ct_l129_allowed(void){return Port_Setting("cpu_learn_r129",1)&&!Port_NetActive()&&!BattleReplay_IsActive();}

static int sL167New; /* round 167: the short stagger is seen */
static void ct_l129_cells(FILE *f,const AiL129Table *t){int a,b,d,o,r[8];
 for(a=0;a<AI_L129_ARCHS;a++)for(b=0;b<AI_L129_STATES;b++)for(d=0;d<AI_L129_DISTS;d++)for(o=0;o<AI_L129_OPTS;o++)if(t->arch[a][b][d][o].n){
  ai_l129_pack(r,0,a,b,d,o,t->arch[a][b][d][o]);fprintf(f,"c %d %d %d %d %d %d %d %d\n",r[0],r[1],r[2],r[3],r[4],r[5],r[6],r[7]);}
 for(a=0;a<AI_L129_CHARAS;a++)for(d=0;d<AI_L129_DISTS;d++)for(o=0;o<AI_L129_OPTS;o++)if(t->chara[a][d][o].n){
  ai_l129_pack(r,1,a,0,d,o,t->chara[a][d][o]);fprintf(f,"c %d %d %d %d %d %d %d %d\n",r[0],r[1],r[2],r[3],r[4],r[5],r[6],r[7]);}}
static void ct_l129_read(const char *path,AiL129Table *t,int main_file){FILE *f=fopen(path,"r");char tag[16];int ver=0,k,v[8],bad=0;
 if(!f)return;
 if(fscanf(f," BT3_L129 v%d",&ver)==1&&ver==1)while((ai_skip_hash_lines(f),fscanf(f," %15s",tag))==1){
  if(!strcmp(tag,"c")){for(k=0;k<8;k++)if(fscanf(f,"%d",&v[k])!=1)break;if(k<8)break;if(!ai_l129_unpack(t,v))bad++;}
  else if(!main_file)break;
  else if(!strcmp(tag,"ab")){int n;long long sd,sq;if(fscanf(f,"%d %lld %lld %d %d %d %d %d",&n,&sd,&sq,&v[0],&v[1],&v[2],&v[3],&v[4])!=8)break;
   if(n>=0&&n<=100000&&sq>=0){sL129Ab.n=n;sL129Ab.sum_d=sd;sL129Ab.sum_d2=sq;}sL129Gen=v[0]>0?v[0]:0;sL129Distrust=v[1]!=0;sL129Wins=v[2];sL129Losses=v[3];sL129Pairs=v[4];}
  else if(!strcmp(tag,"r130")){if(fscanf(f,"%d",&k)!=1)break;sL130New=1;}
  else if(!strcmp(tag,"r167")){if(fscanf(f,"%d",&k)!=1)break;sL167New=1;}
  else if(!strcmp(tag,"solo")){if(fscanf(f,"%d %d %d",&k,&v[0],&v[1])!=3)break;if(k>=2&&k<=5&&v[0]>=0&&v[0]<=1000000&&v[1]>=0&&v[1]<=v[0]){sL129Solo.n[k]=v[0];sL129Solo.won[k]=v[1];}}
  else if(!strcmp(tag,"act")){if(fscanf(f,"%d %d %d",&k,&v[0],&v[1])!=3)break;if(k>=0&&k<8&&v[0]>=0&&v[0]<=200&&v[1]>=0&&v[1]<=v[0]){sLrTry[k]=v[0];sLrOk[k]=v[1];}}
  else if(!strcmp(tag,"seat")){int q,x;uint16_t *h;if(fscanf(f,"%d",&k)!=1)break;h=k>=0&&k<4?(uint16_t*)&sL129H[k]:0;
   for(q=0;q<AI_L129_HUMAN_N;q++){if(fscanf(f,"%d",&x)!=1)break;if(h)h[q]=(uint16_t)ai_l129_clamp(x,0,60000);}if(q<AI_L129_HUMAN_N)break;}
  else break;}
 fclose(f);if(bad)fprintf(stderr,"bt3: cpu learn: %d damaged lines left out of %s\n",bad,path);}
static int ct_l132_champ(void){return sL129Gen>0?2:0;}
/* The trainer's orders: a number, whether there is an exam, who to train and be measured against. 1: something new. */
static int ct_l132_orders(void){FILE *f=fopen("bt3_train_sync.txt","r");char tag[16];int ver=0,seq=-1,ex=0,old=0,m,w;AiR132Rivals t,p;
 if(!f)return 0;
 t.n=p.n=0;
 if(fscanf(f," BT3_SYNC v%d %d",&ver,&seq)!=2||ver!=1||seq==sL132Seq){fclose(f);return 0;}
 while(fscanf(f," %15s",tag)==1){
  if(!strcmp(tag,"exam")){if(fscanf(f,"%d",&ex)!=1)break;}
  else if(!strcmp(tag,"olds")){if(fscanf(f,"%d",&old)!=1)break;}
  else if(!strcmp(tag,"train")||!strcmp(tag,"panel")){if(fscanf(f,"%d %d",&m,&w)!=2)break;if(m<AI_R132_M_OLD||m-AI_R132_M_OLD<old)ai_r132_rival_add(tag[0]=='t'?&t:&p,m,w);}
  else break;}
 fclose(f);sL132Seq=seq;sL132ExamOn=ex!=0;sL132OldN=ai_l129_clamp(old,0,AI_R132_OLD);sL132Train=t;sL132Panel=p;return 1;}
static void ct_l132_challenger(void){sL132X=sL129A;sL132HaveX=1;sL132XDirty=1;CT_L130_SPRT(&sL129Ab);}
static void ct_l129_load(void){int k;char nm[40];if(sL129Loaded)return;sL129Loaded=1;sL130New=sL167New=0;CT_L130_SPRT(&sL129Ab);
 ct_l129_read("bt3_cpu_learn_r129.txt",&sL129A,1);
 if(!sL130New){if(sL129Pairs)fprintf(stderr,"bt3: cpu learn: record of round 129: kept at half weight, the test starts again\n");
  ai_r130_back(&sL129A,0,2);CT_L130_SPRT(&sL129Ab);ai_l129_zero(&sL129Solo,(int)sizeof(sL129Solo));sL130New=1;sL167New=1;} /* a miss was free and random draws counted */
 if(!sL167New&&!ct_l132_worker())ai_r130_back(&sL129A,0,2); /* learnt with the commonest stagger unseen: half weight, once (a worker reads the trainer's tables again and again) */
 if(sL129Gen>0)ct_l129_read("bt3_cpu_champion_r129.txt",&sL129C,0);
 if(ct_l132_worker()){ct_l132_orders();for(k=0;k<sL132OldN;k++){snprintf(nm,sizeof(nm),"bt3_cpu_old_%d.txt",k);ct_l129_read(nm,&sL132Old[k],0);}}
 else{sL132OldN=0;sL132ExamOn=1;sL132Panel.n=sL132Train.n=0; /* on its own: a third of the training with each */
  for(k=0;k<AI_R132_STYLES;k++)ai_r132_rival_add(&sL132Train,AI_R132_M_STYLE+k,1);ai_r132_rival_add(&sL132Train,ct_l132_champ(),6);}
 {FILE *f=fopen("bt3_cpu_challenger_r132.txt","r");if(f){fclose(f);ct_l129_read("bt3_cpu_challenger_r132.txt",&sL132X,0);sL132HaveX=1;}
  else if(!ct_l132_worker()){if(sL129Ab.n)fprintf(stderr,"bt3: cpu learn: %d pairs were against a challenger that kept changing: the test starts again with a frozen one\n",sL129Ab.n);ct_l132_challenger();sL129Dirty=1;}}}
/* The diary of a worker: t = a choice (kind of fighter, character, state, distance, option, reward, ki in thousands,
   own and rival's health %, distance, who chose), p = a measured pair (orders, rival, difference), w = a training fight. */
static void ct_l132_flush(void){FILE *f;int i,k;
 if(!sL132BufN)return;
 f=fopen("bt3_train_diary.txt","a");
 if(f){for(i=0;i<sL132BufN;i++){fputs("t",f);for(k=0;k<11;k++)fprintf(f," %d",(int)sL132Buf[i][k]);fputs("\n",f);}fclose(f);}
 sL132BufN=0;}
static void ct_l132_note(const char *tag,int a,int b,int c){FILE *f=fopen("bt3_train_diary.txt","a");if(!f)return;fprintf(f,"%s %d %d %d\n",tag,a,b,c);fclose(f);}
/* Between two pairs, never inside one: new tables from the trainer. */
static void ct_l132_refresh(void){int s=sL132Seq;AiR132Rivals a=sL132Train,b=sL132Panel;
 if(!ct_l132_worker()||!ct_l132_orders())return;
 fprintf(stderr,"bt3: train: orders %d -> %d\n",s,sL132Seq);(void)a;(void)b;
 ai_l129_zero(&sL129A,(int)sizeof(sL129A));ai_l129_zero(&sL129C,(int)sizeof(sL129C));ai_l129_zero(&sL132X,(int)sizeof(sL132X));ai_l129_zero(sL132Old,(int)sizeof(sL132Old));
 sL129Loaded=0;sL132HaveX=0;sL132Seq=-1;ct_l129_load();}
static void ct_l129_save(void){FILE *f;int k,q;
 if(ct_l132_worker()){ct_l132_flush();sL129Dirty=sL129CDirty=sL132XDirty=0;return;}
 if(sL132XDirty){sL132XDirty=0;f=fopen("bt3_cpu_challenger_r132.txt.tmp","w");
  if(f){fprintf(f,"BT3_L129 v1\n# Round 132: the frozen challenger, the one being measured\n");ct_l129_cells(f,&sL132X);
   if(fclose(f)==0){remove("bt3_cpu_challenger_r132.txt");rename("bt3_cpu_challenger_r132.txt.tmp","bt3_cpu_challenger_r132.txt");}}}
 if(sL129Dirty){sL129Dirty=0;f=fopen("bt3_cpu_learn_r129.txt.tmp","w");
  if(f){fprintf(f,"BT3_L129 v1\n# Round 129. ab: pairs of the running test, sum and squares (learning - champion), champion's generation, not trusted yet, tests won, lost, pairs in all\n# solo: rivals, fights, won. act: rival's action, tries, landed. seat: what the person at that pad does. c: a cell (0 kind of fighter, 1 character), mean x16, tries, check\n");
   fprintf(f,"ab %d %lld %lld %d %d %d %d %d\n",sL129Ab.n,sL129Ab.sum_d,sL129Ab.sum_d2,sL129Gen,sL129Distrust,sL129Wins,sL129Losses,sL129Pairs);
   fprintf(f,"r130 1\nr167 1\n");
   for(k=2;k<=5;k++)if(sL129Solo.n[k])fprintf(f,"solo %d %d %d\n",k,sL129Solo.n[k],sL129Solo.won[k]);
   for(k=0;k<8;k++)fprintf(f,"act %d %d %d\n",k,sLrTry[k],sLrOk[k]<sLrTry[k]?sLrOk[k]:sLrTry[k]);
   for(k=0;k<4;k++){const uint16_t *h=(const uint16_t*)&sL129H[k];fprintf(f,"seat %d",k);for(q=0;q<AI_L129_HUMAN_N;q++)fprintf(f," %d",(int)h[q]);fprintf(f,"\n");}
   ct_l129_cells(f,&sL129A);
   if(fclose(f)==0){remove("bt3_cpu_learn_r129.txt");rename("bt3_cpu_learn_r129.txt.tmp","bt3_cpu_learn_r129.txt");}}}
 if(sL129CDirty){sL129CDirty=0;f=fopen("bt3_cpu_champion_r129.txt.tmp","w");
  if(f){fprintf(f,"BT3_L129 v1\n# Round 129: the champion, generation %d\n",sL129Gen);ct_l129_cells(f,&sL129C);
   if(fclose(f)==0){remove("bt3_cpu_champion_r129.txt");rename("bt3_cpu_champion_r129.txt.tmp","bt3_cpu_champion_r129.txt");}}}}

/* ---- the situation ---- */
static int ct_l129_arch(int i){CtBrain *s=&sCtB[i];return Port_ActorIsGiant(i)?3:(s->trait&CT_TR_ZONER)?2:(s->trait&CT_TR_RELENTLESS)?0:1;}
static int ct_l129_dist(int d){return d<=14?0:d<=45?1:2;}
static int ct_l129_state(int who){CtBrain *s=&sCtB[who];int a=s->eAct;
 if(ct_in_hitstun(a))return 0;
 if(s->backSeen)return 1; /* turned away: open, whatever he is doing */
 if(a==0x34)return 3;
 if(ct_melee_act(a)||a==0x44||a==0x12E||BtlAct_IsTechniqueId(a))return gPortTarget[s->tgt]==who?2:1; /* busy with someone else: free */
 if(a==0x37)return 4;
 return ct_is_guard_act((uint16_t)a)?5:1;}
static int ct_l129_ctx(int prev,int d,int hp){ /* what he was doing, before his answer */
 return hp<25?5:ct_is_down(prev)?6:prev==0x37?7:ct_is_guard_act((uint16_t)prev)?1:ct_melee_act(prev)||prev==0x44?3:d<=14?0:d<=45?2:4;}
static int ct_l129_resp(int a){return ct_is_guard_act((uint16_t)a)?0:a==0xB5||BtlAct_IsTechniqueId(a)?5:a>=0x20&&a<=0x24?3:a==0x34||(a>=0x1B&&a<=0x1D)||a==0x33?2:a>=0xAD&&a<=0xB1?4:ct_melee_act(a)||a==0x44?1:-1;}
static int ct_l129_foes(int i,int *mates,int *near16){int k,n=0;*mates=*near16=0;
 for(k=0;k<BtlChar_GetCount()&&k<CT_N;k++){if(k==i)continue;
  if(ct_alive_enemy(i,k)){n++;if(ct_dist_ab(i,k)<=16.0f)(*near16)++;}
  else if(!Port_IsEnemy(i,k)){BtlActJChr *a=BtlChar_Get(k);if(a&&!BtlChar_IsDead(a))(*mates)++;}}
 return n;}
static int ct_l129_alone(int i){int m,q;return ct_l129_allowed()&&ct_l129_foes(i,&m,&q)>=2&&m==0;}

/* ---- the choice ---- */
static int ct_l129_testing(void);
/* Round 141: what the training showed, for the CPU that learns, the champion and the challenger; not for the CPU of round 128 nor the styles. */
static int ct_r141_on(int who){return who>=0&&who<CT_N&&ct_l129_allowed()&&sL129Mode[who]&&(sL129Mode[who]<AI_R132_M_STYLE||sL129Mode[who]>=AI_R132_M_OLD);}
static int ct_l129_on(int who){return who>=0&&who<CT_N&&sL129Mode[who]&&ct_l129_allowed()&&ct_band(who)>=2;}
static void ct_l129_begin(int who,int st,int dist,int opt){int k,old=0;CtL129Try *t;BtlActJChr *c=BtlChar_Get(who);BtlActJMember *m=c?BtlMember_GetActive(c):0;BtlActJGauge *g=c?BtlMember_GetActiveGauge(c):0;
 if(!m||!ct_l129_allowed())return;
 for(k=0;k<4;k++){if(!sL129T[who][k].at){old=k;break;}if(sL129T[who][k].at<sL129T[who][old].at)old=k;}
 t=&sL129T[who][old];t->at=ct_now()>0?ct_now():1;t->arch=ct_l129_arch(who);t->chara=m->chara;t->st=st;t->dist=dist;t->opt=opt;
 if(g){k=ct_read(g,4);t->ki=ct_read(g,12)/1000;t->hp=k>0?(int)((long long)g->health*100/k):0;t->ehp=sCtB[who].eHpPct;t->d=(int)sCtB[who].d;}
 t->dealt=sCtB[who].stDealt;t->taken=sCtTakenK[who][0]+sCtTakenK[who][1]+sCtTakenK[who][2];}
static void ct_l129_end(int i,CtL129Try *t){int d=sCtB[i].stDealt-t->dealt,k=sCtTakenK[i][0]+sCtTakenK[i][1]+sCtTakenK[i][2]-t->taken;
 t->at=0;if(d<0||k<0)return;ct_l129_load();
 if(ct_l132_worker()){short *b;if(sL132BufN>=CT_L132_BUF)ct_l132_flush();b=sL132Buf[sL132BufN++];b[0]=(short)t->arch;b[1]=(short)t->chara;b[2]=(short)t->st;b[3]=(short)t->dist;b[4]=(short)t->opt;b[5]=(short)ai_r130_reward(t->opt,d,k);b[6]=(short)t->ki;b[7]=(short)t->hp;b[8]=(short)t->ehp;b[9]=(short)ai_l129_clamp(t->d,0,999);b[10]=(short)sL129Mode[i];}
 ai_l129_learn(&sL129A,t->arch,t->chara,t->st,t->dist,t->opt,ai_r130_reward(t->opt,d,k));if(!t->dist)ai_r130_miss_add(&sL130Miss[i],t->opt,d);sL129Dirty=1;sL129Seen++;sL129Use[t->opt][0]++;sL129Use[t->opt][1]+=d>k;}
static int ct_l129_draw(BtlActJChr *c,int who,int ki,int st,int dist){
 CtBrain *s=&sCtB[who];AiL129Ask q;AiR129In in;int b[AI_L129_OPTS],w[AI_L129_OPTS],m,near,md=sL129Mode[who];BtlActJMember *me=BtlMember_GetActive(c);
 ct_l129_load();ct_l129_foes(who,&m,&near);
 in.state=st;in.super_ready=!s->supAt&&!BtlChar_TestFlag(c,6)&&(BtlAct_CanUseTechnique(c,2)||BtlAct_CanUseTechnique(c,3))&&ct_r29_super_ok(who,0);
 in.ki_ok=ki>=30000&&!BtlChar_TestFlag(c,6);in.giant_rival=Port_ActorIsGiant(s->tgt)||ct_r29_armor(who,s->tgt)>=2;in.flanked=near>=2;in.charged_rival=0;
 if(md>=AI_R132_M_STYLE&&md<AI_R132_M_OLD){ai_r132_style(md-AI_R132_M_STYLE,&in,dist,!s->cbForce&&s->d>9.0f,s->backSeen,w);return ai_r129_draw(w,ct_rand(who,0x12901u,1<<20));}
 if(dist)ai_r129_mid(&in,b);else ai_r129_close(&in,b);
 if(!dist&&s->backSeen)b[7]=0;
 if(!dist&&!s->cbForce&&s->d>9.0f)b[2]=b[3]=0; /* from there only the fast route reaches */
 q.band=ct_band(who);q.arch=ct_l129_arch(who);q.chara=me?me->chara:-1;q.state=st;q.dist=dist;q.low_hp=s->eHpPct<30;q.explore=md==1&&ct_r97_tuning()&&(sL130Train||!ct_l129_testing());
 if(sL130MissT[who]!=s->tgt+1){sL130MissT[who]=s->tgt+1;ai_l129_zero(&sL130Miss[who],(int)sizeof(sL130Miss[who]));}
 if(!dist)ai_r130_miss_odds(&sL130Miss[who],in.ki_ok,in.super_ready,in.giant_rival,b);
 q.ctx=ct_l129_ctx(s->eAct,(int)s->d,s->eHpPct);
 ai_l129_weights(&q,b,&sL129In[who][s->tgt],md==2?&sL129C:md==3?&sL132X:md>=AI_R132_M_OLD?&sL132Old[(md-AI_R132_M_OLD)&7]:&sL129A,s->tgt<4&&ct_r98_human(s->tgt)?&sL129H[s->tgt]:0,w);
 if(q.explore){m=ai_r130_train(&sL129A,q.arch,st,dist,w,ct_rand(who,0x13001u,1000));if(m>=0)return m;}
 return ai_r129_draw(w,ct_rand(who,0x12901u,1<<20));}
/* Up close. -1: a route (sL129Opt says which kind), 1: done, something else was started. */
static int ct_l129_close(BtlActJChr *c,int who,int ki){CtBrain *s=&sCtB[who];int st,o,r=0;
 sL129Opt[who]=-1;if(!ct_l129_on(who)||!s->sensed||s->tgt<0||s->tgt>=CT_N)return -1;
 st=ct_l129_state(who);o=ct_l129_draw(c,who,ki,st,0);
 if(o==4)r=ct_queue(c,who,0xB5);
 else if(o==5)r=ct_press(who,CT_BTN_BLAST,2);
 else if(o==6)r=ct_super(c,who,0);
 else if(o==7){s->sideStep^=1;r=(st==2||st==3)&&ct_queue(c,who,s->sideStep?0x1D:0x1C);if(!r){ct_stance_set(s,ST_DEFEND,20,ct_now());r=1;}}
 if(r){ct_l129_begin(who,st,0,o);s->cbForce=0;return 1;}
 sL129Opt[who]=o>=0&&o<=3?o:1;return -1;}
/* Mid range. 1: ki or a Blast 2 was started; 0: dash in, as always. */
static int ct_l129_mid(BtlActJChr *c,int who,int ki){CtBrain *s=&sCtB[who];int st,o=7,r=0;
 if(!ct_l129_allowed()||ct_band(who)<2||!s->sensed||s->tgt<0||s->tgt>=CT_N)return 0;
 st=ct_l129_state(who);
 if(ct_l129_on(who)){o=ct_l129_draw(c,who,ki,st,1);
  if(o==5){r=ct_press(who,CT_BTN_BLAST,2+ct_rand(who,0x12902u,2));if(r)ct_note(who,0x2B);}else if(o==6)r=ct_super(c,who,0);}
 ct_l129_begin(who,st,1,r?o:7);return r;}
static const unsigned char kL129Of[8]={1,2,2,2,3,1,2,3}; /* the kind of each route */
static void ct_l129_mask(int who,int *w){int k,sum=0,o=sL129Opt[who];
 if(o<0)return;
 for(k=0;k<8;k++)if(o?kL129Of[k]==o:k==0)sum+=w[k];
 if(sum>0)for(k=0;k<8;k++)if(!(o?kL129Of[k]==o:k==0))w[k]=0;}
static int ct_l129_route(int who,int k){int o=kL129Of[k&7]; /* 1: as a probe. The CPU without arbiter teaches too */
 if(!sCtB[who].sensed||sCtB[who].tgt<0||ct_band(who)<2)return 0;
 if(!k&&sL129Opt[who]==0)o=0;
 ct_l129_begin(who,ct_l129_state(who),0,o);return o==0;}

/* ---- each tick ---- */
static void ct_l129_track(void){int i,k,now=ct_now();
 if(!ct_l129_allowed())return;
 for(i=0;i<CT_N&&i<BtlChar_GetCount();i++){BtlActJChr *c=BtlChar_Get(i);BtlActJGauge *g=c?BtlMember_GetActiveGauge(c):0;int dead=!g||g->health<=0;
  for(k=0;k<4;k++)if(sL129T[i][k].at&&(dead||now-sL129T[i][k].at>=CT_L129_WINDOW||now<sL129T[i][k].at))ct_l129_end(i,&sL129T[i][k]);}}
static void ct_l129_watch(int i,BtlActJChr *c){CtBrain *s=&sCtB[i];int t=s->tgt,a,p,r,d;
 if(!ct_l129_allowed()||!s->sensed||t<0||t>=CT_N){if(i>=0&&i<CT_N)sL129PrevTgt[i]=-1;return;}
 a=s->eAct;p=sL129PrevAct[i];r=sL129PrevTgt[i]==t&&a!=p?ct_l129_resp(a):-1;sL129PrevAct[i]=a;sL129PrevTgt[i]=t;
 if(r<0||gPortTarget[t]!=i)return; /* what he does against me */
 d=(int)s->d;ai_l129_l1_observe(&sL129In[i][t],ct_l129_ctx(p,d,s->eHpPct),r);
 if(t<4&&ct_r98_human(t)&&ct_melee_act(BtlAct_GetCurrent(c))){ai_l129_l3_guard(&sL129H[t],ct_l129_dist(d),r==0);sL129Dirty=1;}}
/* A person's fighter changes action (from ct_r98_watch). */
static void ct_l129_human(int i,BtlActJChr *c,int p,int a){AiL129Human *h;BtlActJGauge *g=BtlMember_GetActiveGauge(c);int k=-1,r,mx;
 if(i<0||i>=4||!g||!ct_l129_allowed())return;
 ct_l129_load();h=&sL129H[i];r=ct_l129_resp(a);mx=ct_read(g,4);
 if(ct_is_guard_act((uint16_t)p)){k=r==1?0:a==0xB5?2:r==2?3:r==3||r==5?4:-1;if(k>=0)ai_l129_push(h->post,AI_L129_H_POST,k);}
 else if(ct_in_hitstun(p)&&!ct_in_hitstun(a)){k=r==3?0:r==0?1:r==2?2:r==1?3:-1;if(k>=0)ai_l129_push(h->esc,AI_L129_H_ESC,k);}
 else if(ct_idle_act(p)){k=a==0xB5?4:r==1?0:r==2?1:r==4?2:r==5?3:-1;if(k>=0)ai_l129_push(h->open,AI_L129_H_OPEN,k);}
 if(mx>0&&(long long)g->health*100<30LL*mx){k=a==0x37?3:r==0?4:r==1?0:r==4?1:r==5?2:-1;if(k>=0)ai_l129_push(h->low,AI_L129_H_LOW,k);}
 sL129Dirty=1;}

/* ---- the fight ---- */
static void ct_l129_reset(void){int i,k;for(i=0;i<CT_N;i++){sL129PrevTgt[i]=-1;sL129PrevAct[i]=0;sL129Opt[i]=-1;sL130MissT[i]=0;for(k=0;k<4;k++)sL129T[i][k].at=0;}ai_l129_zero(sL129In,(int)sizeof(sL129In));}
static int ct_l129_testing(void){return !Port_Setting("cpu_r133_exam",0)&&ct_l129_allowed()&&ct_r97_tuning()&&Port_Setting("cpu_paired_ab",1);}
static void ct_l129_assign(int i){extern int Port_AutoBattlePairPhase(void);int ph,old;if(i<0||i>=CT_N)return;
 sL129Mode[i]=sL129Meas[i]=0;if(!ct_l129_allowed()||Port_TargetHuman(i))return;
 ct_l129_load();old=ct_l132_champ();sL129Mode[i]=sL129Gen>0&&!ct_r97_tuning()?2:sL129Distrust&&!ct_r97_tuning()?old:1;
 if(ct_xn_review(i)>=0){sL129Mode[i]=ct_xn_review(i)?old:0;sL130Train=0;sL129Have[i]=sL129POk[i]=0;return;} /* Round 169: does it still help? */
 if(!ct_l129_testing())return; /* Round 132: outside the training, the proven one */
 ph=ct_pair_phase();sL130Train=ph&&(ai_r130_is_training(sL129PairSeq)||!sL132ExamOn||!sL132HaveX);
 if(ph==1&&sL132RivalFor!=sL129PairSeq+1){sL132RivalFor=sL129PairSeq+1;sL132Rival=ai_r132_rival_pick(sL130Train?&sL132Train:&sL132Panel,Port_TrainRand(1<<24),old);
  fprintf(stderr,"bt3: cpu learn: pair %d: %s against %d (0 round 128, 2 champion, 10+ a style, 20+ an old champion)\n",sL129PairSeq,sL130Train?"training":"measured",sL132Rival);}
 if(sL130Train){sL129Mode[i]=ai_r132_side_mode(ph,(Port_Team(i)^sL129PairSeq)&1,1,sL132Rival,old);sL129Have[i]=sL129POk[i]=0;return;}
 /* the sides switch every two pairs: independent of round 126's own test, so both run at once */
 if(ph==1){int mine=(Port_Team(i)^(sL129PairSeq>>1))&1;sL129Mode[i]=ai_r132_side_mode(1,mine,0,sL132Rival,old);sL129PMode[i]=sL129Mode[i];sL129POk[i]=0;sL129Have[i]=sL129Meas[i]=sL132Rival==old||mine;}
 else if(ph==2&&sL129Have[i]){sL129Mode[i]=sL129PMode[i]==3?old:3;sL129Meas[i]=1;}
 else if(ph==2&&sL132Rival!=old)sL129Mode[i]=sL132Rival; /* the rival stays */
 else sL129Have[i]=0;}
static int ct_l129_score(int i,BtlActJGauge *g){int j,m=0,sc;long long own=Port_ActorEffectivePower(i),ps=0;
 sc=ai_r97_score(sCtB[i].stDealt,sCtTakenK[i][0]+sCtTakenK[i][1]+sCtTakenK[i][2],g->health>0&&!BtlChar_TestFlag(BtlChar_Get(i),7)); /* (7: out of the ring) */
 for(j=0;j<BtlChar_GetCount()&&j<CT_N;j++)if(j!=i){long long p=Port_ActorEffectivePower(j);if(p>0){ps+=p;m++;}}
 return m?ai_l129_clamp(sc-ai_r100_power_adj(own,ps/m),0,1000):sc;}
/* One against several in an even draw: did he win? The draw makes the next lone ones stronger or weaker. */
static void ct_l129_solo(void){extern int Port_AutoBattleRunning(void);extern int Port_AutoBattleFair(void) __attribute__((weak));int k,n=BtlChar_GetCount(),t0=-1,t1=-1,n0=0,n1=0,a0=0,a1=0;
 if(!Port_AutoBattleRunning()||!Port_Setting("auto_battles_even",1)||n<3||n>CT_N)return;
 if(Port_AutoBattleFair&&!Port_AutoBattleFair())return; /* Round 130: a random draw says nothing about the advantage */
 for(k=0;k<n;k++){int t=Port_Team(k);BtlActJChr *c=BtlChar_Get(k);BtlActJGauge *g=c?BtlMember_GetActiveGauge(c):0;int up=g&&g->health>0&&!BtlChar_IsDead(c);
  if(t0<0||t==t0){t0=t;n0++;a0+=up;}else if(t1<0||t==t1){t1=t;n1++;a1+=up;}else return;}
 if((n0!=1&&n1!=1)||!!a0==!!a1)return;
 ct_l129_load();ai_r129_solo_add(&sL129Solo,n0==1?n1:n0,n0==1?a0>0:a1>0);sL129Dirty=1;}
int Port_R129SoloQ8(int foes){ct_l129_load();return ai_r130_solo_q8(&sL129Solo,foes);}
static void ct_l129_finish(int quit){extern int Port_AutoBattlePairPhase(void);int i,k,ph=ct_pair_phase(),n=0,v;long long sum=0;
 if(!ct_l129_allowed())return;
 ct_l129_load();
 for(i=0;i<CT_N&&i<BtlChar_GetCount();i++)for(k=0;k<4;k++)if(sL129T[i][k].at)ct_l129_end(i,&sL129T[i][k]);
 if(!quit){ct_l129_solo();if(sL130Train)sL130Fights++;
  if(sL130Train&&ct_l132_worker()){int me=0,he=0;for(i=0;i<CT_N&&i<BtlChar_GetCount();i++){BtlActJChr *c=BtlChar_Get(i);BtlActJGauge *g=c?BtlMember_GetActiveGauge(c):0;if(g&&g->health>0&&!BtlChar_IsDead(c)){if(sL129Mode[i]==1)me=1;else he=1;}}
   ct_l132_note("w",sL132Seq,sL132Rival,me==he?-1:me);}
  if(ct_l129_testing()){
   for(i=0;i<CT_N&&i<BtlChar_GetCount();i++){BtlActJChr *c=BtlChar_Get(i);BtlActJGauge *g=c?BtlMember_GetActiveGauge(c):0;int sc;
    if(!sL129Meas[i]||!sCtB[i].r28At||!g||ct_band(i)<2)continue;
    sL129Meas[i]=0;sc=ct_l129_score(i,g);
    if(ph==1){sL129PSc[i]=sc;sL129POk[i]=1;}
    else if(ph==2&&sL129Have[i]&&sL129POk[i]){sum+=sL129Mode[i]==3?sc-sL129PSc[i]:sL129PSc[i]-sc;n++;}}
   if(ph==2){
    if(n&&ct_l132_worker())ct_l132_note("p",sL132Seq,sL132Rival,(int)(sum/n));
    else if(n){ai_r126_sprt_add(&sL129Ab,(int)(sum/n));sL129Pairs++;sL129Dirty=1;v=(int)ai_r126_sprt_verdict(&sL129Ab);
     if(v<0&&sL129Ab.sum_d>-10LL*sL129Ab.n)v=2;
     if(v){fprintf(stderr,"bt3: cpu learn: after %d pairs what it learnt is %s than generation %d (mean %lld per mille)\n",sL129Ab.n,v==1?"BETTER: the new champion":v<0?"WORSE: back to the champion":"no different: it goes on learning",sL129Gen,sL129Ab.sum_d/sL129Ab.n);
      if(v==1){sL129C=sL132X;sL129Gen++;sL129Wins++;sL129Distrust=0;sL129CDirty=1;}
      else if(v<0){sL129Losses++;if(sL129Gen<=0)sL129Distrust=1;ai_r130_back(&sL129A,sL129Gen>0?&sL129C:0,4);}
      ct_l132_challenger();}}
    sL129PairSeq++;for(i=0;i<CT_N;i++)sL129Have[i]=sL129POk[i]=0;}}}
 ct_l129_save();if(ph!=1)ct_l132_refresh();}
static void ct_l129_report(FILE *f){
 static const char *const ar[4]={"Agresivo","Equilibrado","De distancia","Gigante"},*const st[6]={"tocado","libre","atacando","en dash","cargando ki","en guardia"},*const op[8]={"tanteo corto","combo corto","combo largo","golpe cargado","agarre","rafaga de ki","tecnica","esquivar"};
 int a,b,d,o,k,n=0,ch=0;if(!f)return;ct_l129_load();
 for(a=0;a<4;a++)for(b=0;b<6;b++)for(d=0;d<3;d++)for(o=0;o<8;o++)n+=sL129A.arch[a][b][d][o].n;
 for(a=0;a<AI_L129_CHARAS;a++){int any=0;for(d=0;d<3;d++)for(o=0;o<8;o++)any|=sL129A.chara[a][d][o].n;ch+=any!=0;}
 fprintf(f,"\nAPRENDIZAJE PELEA A PELEA (ronda 129): %d decisiones aprendidas, %d personajes con datos propios (en esta sesion, %d)\n",n,ch,sL129Seen);
 fprintf(f,"  Campeon: generacion %d%s | aspirante contra campeon: %d parejas, diferencia media %lld por mil | pruebas ganadas %d, perdidas %d, parejas en total %d\n",sL129Gen,sL129Gen?"":" (la CPU de la ronda 128)",sL129Ab.n,sL129Ab.n?sL129Ab.sum_d/sL129Ab.n:0LL,sL129Wins,sL129Losses,sL129Pairs);
 if(sL129Ab.n>1){int se=ai_l129_isqrt((int)(ai_r126_sprt_var(&sL129Ab)/sL129Ab.n));
  fprintf(f,"  Margen de esa diferencia: +-%d por mil (hace falta que la supere con holgura; lo normal son de 150 a 400 parejas). Peleas de entrenamiento en esta sesion: %d\n",se,sL130Fights);}
 if(sL129Distrust)fprintf(f,"  En las peleas normales manda la CPU de la ronda 128 hasta que lo aprendido gane una prueba.\n");
 fprintf(f,"  Lo que mejor y peor le sale de cerca (por mil de vida ganada menos perdida, con 40 intentos o mas):\n");
 for(a=0;a<4;a++)for(b=0;b<6;b++){int hi=-1,lo=-1;const AiL129Cell *c=sL129A.arch[a][b][0];
  for(o=0;o<8;o++)if(c[o].n>=40){if(hi<0||c[o].m16>c[hi].m16)hi=o;if(lo<0||c[o].m16<c[lo].m16)lo=o;}
  if(hi>=0&&hi!=lo)fprintf(f,"    %s, rival %s: mejor %s (%d, %d veces), peor %s (%d, %d veces)\n",ar[a],st[b],op[hi],c[hi].m16/32,c[hi].n,op[lo],c[lo].m16/32,c[lo].n);}
 fprintf(f,"  Esta sesion:");for(o=0;o<8;o++)if(sL129Use[o][0])fprintf(f," %s %d (sale a cuenta %d%%)",op[o],sL129Use[o][0],sL129Use[o][1]*100/sL129Use[o][0]);fprintf(f,"\n");
 for(k=2;k<=5;k++)if(sL129Solo.n[k])fprintf(f,"  Uno contra %d: gana %d de %d (ventaja del sorteo %d, 256 = el doble de fuerte)\n",k,sL129Solo.won[k],sL129Solo.n[k],ai_r130_solo_q8(&sL129Solo,k));}
/* ---- MAX POWER ---- */
/* Every Blast 2 the native AI asks for goes through here (BtlAct_CheckTechniqueInput): the brain's own rule. */
static int Port_CpuMpTechGate(BtlActJChr *c,int slot){int i=c?c->player:-1;
 if((slot!=2&&slot!=3)||i<0||i>=CT_N||Port_NetActive()||BattleReplay_IsActive()||Port_TargetHuman(i)||ct_read(c,0x1278)!=1||!ct_gate())return 0;
 return ct_r128_mp(c,i)!=0;}
static void ct_l129_forgive(BtlActJChr *c,BtlActJGauge *g){int *ki=(int*)((unsigned char*)g+12);
 if(ct_l129_allowed()&&BtlChar_TestFlag(c,6)&&BtlAct_GetTechniqueAction(c,4)>0)*ki=ai_r129_forgive(*ki,BtlSuper_GetKiCost(c,4));}

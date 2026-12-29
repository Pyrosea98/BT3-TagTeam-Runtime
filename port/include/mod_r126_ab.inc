/* Round 126: what the punishes learnt, kept between fights, and their paired test (see mod_r126_punish.inc). */
static void ct_r126_load(void){FILE *f;char tag[16];int a,k,q,v[12],ver=0,r167=0;if(sR126Loaded)return;sR126Loaded=1;
 for(a=0;a<4;a++)ai_r126_learn_reset(&sR126Ln[a]);ai_r126_sprt_init(&sR126Ab,30,40,40,400,768,-399);
 ct_r97_load();for(a=0;a<AI_R97_ARCH;a++)ai_r126_sprt_init(&sR126Tn[a],30,40,40,250,768,-399);
 f=fopen("bt3_cpu_r126.txt","r");if(!f)return;
 if(fscanf(f," BT3_R126 v%d",&ver)==1&&ver==1)while((ai_skip_hash_lines(f),fscanf(f," %15s",tag))==1){
  if(!strcmp(tag,"ab")){int n,vd;long long sd,sq;if(fscanf(f,"%d %lld %lld %d",&n,&sd,&sq,&vd)!=4)break;if(n>=0&&n<=100000&&sq>=0){sR126Ab.n=n;sR126Ab.sum_d=sd;sR126Ab.sum_d2=sq;sR126Verdict=vd>=-1&&vd<=2?vd:0;}}
  else if(!strcmp(tag,"learn")){if(fscanf(f,"%d %d %d %d %d",&a,&k,&q,&v[0],&v[1])!=5)break;
   if(a>=0&&a<4&&k>=0&&k<AI_R126_WIN_SLOTS&&q>0&&q<AI_R126_LEARN_ACTS){sR126Ln[a].weight_q8[k][q]=(uint16_t)ai_r126_clamp(v[0],AI_R126_W_MIN_Q8,AI_R126_W_MAX_Q8);sR126Ln[a].samples[k][q]=(uint16_t)ai_r126_clamp(v[1],0,60000);}}
  else if(!strcmp(tag,"tally")){if(fscanf(f,"%d %d %d %d %d %d %d %d %d %d",&k,&q,&v[0],&v[1],&v[2],&v[3],&v[4],&v[5],&v[6],&v[7])!=10)break;
   if(k>=0&&k<AI_R126_WIN_SLOTS&&q>0&&q<AI_R126_LEARN_ACTS)for(a=0;a<8;a++)sR126Tal[k][q][a]=v[a]<0?0:v[a];}
  else if(!strcmp(tag,"miss")){if(fscanf(f,"%d %d %d %d",&k,&q,&v[0],&v[1])!=4)break; /* round 128 */
   if(k>=0&&k<AI_R126_WIN_SLOTS&&q>0&&q<AI_R126_LEARN_ACTS){sR126Tal[k][q][8]=v[0]<0?0:v[0];sR126Tal[k][q][9]=v[1]<0?0:v[1];}}
  else if(!strcmp(tag,"ticks")){if(fscanf(f,"%d",&q)!=1)break;for(a=0;a<12;a++)if(fscanf(f,"%d",&v[a])!=1)break;if(a<12)break;if(q>0&&q<AI_R126_LEARN_ACTS)for(a=0;a<12;a++)sR126Hist[q][a]=v[a]<0?0:v[a];}
  else if(!strcmp(tag,"tune")){int n;long long sd,sq;if(fscanf(f,"%d %d %lld %lld",&a,&n,&sd,&sq)!=4)break;if(a>=0&&a<AI_R97_ARCH&&n>=0&&n<=100000&&sq>=0){sR126Tn[a].n=n;sR126Tn[a].sum_d=sd;sR126Tn[a].sum_d2=sq;}}
  else if(!strcmp(tag,"r167")){if(fscanf(f,"%d",&r167)!=1)break;}
  else break;}
 fclose(f);
 /* Round 167: until now the commonest short stagger was not seen as one, so blows that landed on this fighter passed for
    punishes of its own that failed: what was learnt keeps half its weight. Once. */
 if(!r167)for(a=0;a<4;a++)for(k=0;k<AI_R126_WIN_SLOTS;k++)for(q=1;q<AI_R126_LEARN_ACTS;q++){
  sR126Ln[a].weight_q8[k][q]=(uint16_t)(((int)sR126Ln[a].weight_q8[k][q]+AI_R126_Q8_ONE)/2);sR126Ln[a].samples[k][q]/=2;}}
static void ct_r126_save(void){FILE *f=fopen("bt3_cpu_r126.txt.tmp","w");int a,k,q,z;if(!f)return;
 fprintf(f,"BT3_R126 v1\n# Round 126: ab = pairs, sum and squares of (new - old punishes), verdict (0 testing, 1 better, -1 worse, 2 no clear difference)\n# tune: fighter type, pairs, sum and squares of the tuner's candidate\n# learn: fighter type, window, action, weight (256 = 1), tries. tally: window, action, tries, own hit, ally, blocked, evaded, far, late, interrupted\n# ticks: action, hits by time to land (4 ticks a column)\n");
 fprintf(f,"ab %d %lld %lld %d\n",sR126Ab.n,sR126Ab.sum_d,sR126Ab.sum_d2,sR126Verdict);
 for(a=0;a<AI_R97_ARCH;a++)if(sR126Tn[a].n)fprintf(f,"tune %d %d %lld %lld\n",a,sR126Tn[a].n,sR126Tn[a].sum_d,sR126Tn[a].sum_d2);
 for(a=0;a<4;a++)for(k=0;k<AI_R126_WIN_SLOTS;k++)for(q=1;q<AI_R126_LEARN_ACTS;q++)if(sR126Ln[a].samples[k][q])fprintf(f,"learn %d %d %d %d %d\n",a,k,q,(int)sR126Ln[a].weight_q8[k][q],(int)sR126Ln[a].samples[k][q]);
 for(k=0;k<AI_R126_WIN_SLOTS;k++)for(q=1;q<AI_R126_LEARN_ACTS;q++)if(sR126Tal[k][q][0]){fprintf(f,"tally %d %d",k,q);for(z=0;z<8;z++)fprintf(f," %d",sR126Tal[k][q][z]);fprintf(f,"\n");}
 for(q=1;q<AI_R126_LEARN_ACTS;q++){fprintf(f,"ticks %d",q);for(z=0;z<12;z++)fprintf(f," %d",sR126Hist[q][z]);fprintf(f,"\n");}
 for(k=0;k<AI_R126_WIN_SLOTS;k++)for(q=1;q<AI_R126_LEARN_ACTS;q++)if(sR126Tal[k][q][8]+sR126Tal[k][q][9])fprintf(f,"miss %d %d %d %d\n",k,q,sR126Tal[k][q][8],sR126Tal[k][q][9]); /* round 128: never began, touched nobody */
 fprintf(f,"r167 1\n");
 if(fclose(f)==0){remove("bt3_cpu_r126.txt");rename("bt3_cpu_r126.txt.tmp","bt3_cpu_r126.txt");}}
/* One thing is tested at a time: while this runs, the tuner and the round 101 test wait. */
static int ct_r126_testing(void){ct_r126_load();return !Port_Setting("cpu_r133_exam",0)&&!Port_Setting("train_worker",0)&&ct_r97_tuning()&&Port_Setting("cpu_punish_r126",1)&&Port_Setting("cpu_paired_ab",1)&&Port_Setting("cpu_ladder",7)>0&&Port_Setting("cpu_ladder_auto_battles",1)>1&&sR126Verdict==0;}
static void ct_r126_assign(int i){extern int Port_AutoBattlePairPhase(void);int ph;if(i<0||i>=CT_N)return;
 sR126On[i]=sR126Meas[i]=0;ct_r126_fighter_reset(i);if(!Port_Setting("cpu_punish_r126",1)||Port_NetActive()||BattleReplay_IsActive()||Port_TargetHuman(i))return;
 ct_r126_load();sR126On[i]=sR126Verdict>=0;if(!ct_r126_testing())return;
 ph=ct_pair_phase();
 if(ph==1){sR126On[i]=((Port_Team(i)^sR126Flip)&1);sR126PairOn[i]=sR126On[i];sR126PairHave[i]=1;sR126PairOk[i]=0;sR126Meas[i]=1;}
 else if(ph==2&&sR126PairHave[i]){sR126On[i]=!sR126PairOn[i];sR126Meas[i]=1;}
 else sR126PairHave[i]=0;}
static void ct_r126_finish(int quit){extern int Port_AutoBattlePairPhase(void);int i,j,ph=ct_pair_phase(),n=0,v;long long sum=0;
 if(Port_NetActive()||BattleReplay_IsActive())return;
 ct_r126_load();
 if(!quit&&ct_r126_testing()){
  for(i=0;i<CT_N&&i<BtlChar_GetCount();i++){CtBrain *s=&sCtB[i];BtlActJChr *c=BtlChar_Get(i);BtlActJGauge *g=c?BtlMember_GetActiveGauge(c):0;int tk,sc,m=0;long long own,ps=0;
   if(!sR126Meas[i]||!s->r28At||!g||ct_r110_lv(i)<2)continue;sR126Meas[i]=0;
   tk=sCtTakenK[i][0]+sCtTakenK[i][1]+sCtTakenK[i][2];sc=ai_r97_score(s->stDealt,tk,g->health>0);own=Port_ActorEffectivePower(i);
   for(j=0;j<BtlChar_GetCount()&&j<CT_N;j++)if(j!=i){long long p=Port_ActorEffectivePower(j);if(p>0){ps+=p;m++;}}
   if(m){sc-=ai_r100_power_adj(own,ps/m);sc=ai_r126_clamp(sc,0,1000);}
   if(ph==1){sR126PairSc[i]=sc;sR126PairOk[i]=1;}
   else if(ph==2&&sR126PairHave[i]&&sR126PairOk[i]){sum+=sR126On[i]?sc-sR126PairSc[i]:sR126PairSc[i]-sc;n++;}}
  if(ph==2){if(n){ai_r126_sprt_add(&sR126Ab,(int)(sum/n));v=(int)ai_r126_sprt_verdict(&sR126Ab);
    if(v<0&&sR126Ab.sum_d>-10LL*sR126Ab.n)v=2; /* not better, but not worse either: they stay (they arrive in time against a person) */
    if(v){sR126Verdict=v;fprintf(stderr,"bt3: cpu punish_r126: after %d pairs the new punishes are %s (mean %lld per mille)\n",sR126Ab.n,v>0?(v==1?"BETTER":"no different, kept"):"WORSE: switched off",sR126Ab.sum_d/sR126Ab.n);}}
   sR126Flip^=1;for(i=0;i<CT_N;i++)sR126PairHave[i]=sR126PairOk[i]=0;}}
 ct_r126_save();}
static void ct_r126_report(FILE *f){static const char *const k[10]={"","aciertos propios","golpe de un companero","bloqueados","esquivados","fuera de alcance","tarde (antes de la r128, tambien los que no tocaron)","interrumpidos","no llegaron a empezar","al aire"};int w,q,z,t[10];
 if(!f)return;for(z=0;z<10;z++)t[z]=0;for(w=0;w<AI_R126_WIN_SLOTS;w++)for(q=1;q<AI_R126_LEARN_ACTS;q++)for(z=0;z<10;z++)t[z]+=sR126Tal[w][q][z];
 fprintf(f,"\nCASTIGOS CON TIEMPO (ronda 126, historial completo): %d intentos\n",t[0]);if(t[0])for(z=1;z<10;z++)fprintf(f,"  %s: %d (%d%%)\n",k[z],t[z],t[z]*100/t[0]);
 fprintf(f,"  prueba con y sin ellos: %d parejas, diferencia media %lld por mil -> %s\n",sR126Ab.n,sR126Ab.n?sR126Ab.sum_d/sR126Ab.n:0LL,sR126Verdict==1?"MEJORAN":sR126Verdict<0?"empeoran: apagados":sR126Verdict==2?"sin diferencia clara (se quedan)":"todavia midiendo");}

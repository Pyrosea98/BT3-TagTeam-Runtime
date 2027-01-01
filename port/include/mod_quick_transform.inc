/* Round 31: quick transformation (Settings > Battle > "Quick transformation", transform_quick: 0 off, 1 automatic
   (default), 2 always). A quick transformation is the act of changing form inside the fight: no camera cut, nobody
   frozen (no hit-stop on the opponent, no form-freeze of the fighters around), a short powering-up pose with the
   transformation's aura, light and sound while the new model loads, then the reveal shout and the fight goes on
   (btl_act_h_b.c, BtlAct_QuickPresent). It is decided when the transformation is queued (btl_act_j.c) and is
   never used online or in replays.
   Automatic: dropping a form (back to base, a lower tier, the CPU's power save or the exhaustion collapse), the
   Kaioken as a form (on and off like a shout), the muscle power-ups (100 %, Full Power, Golden Freezer), the
   veterans' Super Saiyajin and Super Saiyajin 2 (and the mastered pairs: Trunks U.12, Android Yamcha U.9), and any
   form this fighter has already shown in this fight (the first time keeps its animation).
   Always: every transformation, except the ones that are an event of their own: giants and Great Apes, fusions,
   absorptions, Hildegarn and the Dragon Ball wish (Gas). Those always keep their animation. */
#ifdef PORT
extern const char *Port_CharaName(int chara);
extern int Port_CharaMechanicFlags(int chara) __attribute__((weak)); /* (absent from the planner tests) */
extern int Port_Beta8SizeClass(int chara,int costume);
extern int Port_NetActive(void),BattleReplay_IsActive(void);
extern long long Port_CharaPowerValue(int chara,int costume);
#define QT_N 16
static unsigned char sQtSeen[QT_N][256];
static int sQtPend[QT_N],sQtActive[QT_N],sQtSaid;
static int sQtReq[QT_N],sQtReqChara[QT_N],sQtOrphanFrames[QT_N];
static void qt_reset(void){int i,j;for(i=0;i<QT_N;i++){sQtPend[i]=sQtActive[i]=0;sQtReq[i]=sQtOrphanFrames[i]=0;for(j=0;j<256;j++)sQtSeen[i][j]=0;}sQtSaid=0;}
static void qt_mark(int p,int ch){if(p>=0&&p<QT_N&&ch>=0&&ch<2048)sQtSeen[p][ch>>3]|=(unsigned char)(1u<<(ch&7));}
static int qt_seen(int p,int ch){return p>=0&&p<QT_N&&ch>=0&&ch<2048&&(sQtSeen[p][ch>>3]&(1u<<(ch&7)))!=0;}
static int qt_has(int ch,const char *key){
 const char *n=Port_CharaName(ch);int i,j;if(!n||!key||!*key)return 0;
 for(i=0;n[i];i++){for(j=0;key[j]&&n[i+j]==key[j];j++);if(!key[j])return 1;}
 return 0;}
static int qt_has_any(int ch,const char *const *keys){for(;*keys;keys++)if(qt_has(ch,*keys))return 1;return 0;}
/* Forms that stay an event of their own: never quick. */
static int qt_exception(int src,int dst,int costume){
 static const char *const big[]={"Ozaru","Gran Mono","Great Ape","Gigante","Giant","Hildegarn","Dragon Balls","Abs.","Absorb",0};
 static const char *const fused[]={"Vegetto","Vegito","Gogeta","Gogetto","Gotenks","Kefla","Vegehan","Gohanks","Fusion","Fusi\xC3\xB3n",0};
 static const short absorb[]={106,107,114,115,116,498,520,766,0};
 int k;
 if(Port_CharaMechanicFlags&&((Port_CharaMechanicFlags(dst)&2)||(Port_CharaMechanicFlags(src)&2)))return 1;
 if(Port_Beta8SizeClass(dst,costume)==4||Port_Beta8SizeClass(src,costume)==4)return 1;
 if(qt_has_any(dst,big)||qt_has_any(src,big))return 1;
 for(k=0;absorb[k];k++)if(dst==absorb[k])return 1;
 for(k=0;fused[k];k++)if(qt_has(dst,fused[k])&&!qt_has(src,fused[k]))return 1; /* becoming a fusion; a fusion's own forms are not */
 return 0;}
/* A drop: a lower tier of the same family (or, where the tier is unknown, a weaker form). */
static int qt_down(int src,int dst,int costume){
 int sf,st,df,dt;ct_tier(src,&sf,&st);ct_tier(dst,&df,&dt);
 if(sf>0&&sf==df&&st>=0&&dt>=0)return dt<st;
 if(sf<=0&&df<=0){long long a=Port_CharaPowerValue(src,costume),b=Port_CharaPowerValue(dst,costume);return a>0&&b>0&&b<a;}
 return 0;}
static int qt_kaioken(int src,int dst){static const char *const kk[]={"Kaioken","Kaio-Ken","Kaio-ken","KAIOKEN",0};return qt_has_any(src,kk)||qt_has_any(dst,kk);}
static int qt_muscle(int src,int dst){
 static const char *const mu[]={"100%","Full Power","F.P","Potencia M","50% de Poder",0};
 if(dst==350||src==350)return 1; /* Golden Freezer: in a blink, as in Super */
 return qt_has_any(dst,mu)||qt_has_any(src,mu);}
/* Veterans who switch between base, Super Saiyajin and Super Saiyajin 2 at will (and the mastered pairs). */
static int qt_veteran(int ch){
 ch=r135_twin(ch); /* round 135 */
 static const short v[]={3,4,5, 7,8, 17,18,19, 31,32,33,589, 34,35,36, 39,40,41,42,43, 44,45,46,47,48,49, 159,160,
  418,419,420, 445,446, 447,448,449,450,
  451,452,453, 457,458,459, 465,466,467,468, 470,471,472, 474,475,476, 478,479,480, 482,483,562, 484,485,563, 486,487,759,
  490,558, 492,493,494, 499,500,501, 506,507,508, 510,511,813, 529,530,531, 549,556, 551,552,553, 571,572, 585,
  586,587, 590,591, 615, 616,617, 618,619, 0};
 int k;for(k=0;v[k];k++)if(v[k]==ch)return 1;return 0;}
/* 1: this transformation is presented the quick way. why: what decided it (for the log). */
static int qt_wants(int player,int src,int dst,int costume,int seq,const char **why){
 int mode=Port_Setting("transform_quick",1);*why="";
 if(mode<=0||seq==3||player<0||player>=QT_N||src<0||dst<0||src==dst)return 0; /* seq 3: a transformation with an object */
 if(Port_NetActive()||BattleReplay_IsActive())return 0;
 if(qt_exception(src,dst,costume))return 0;
 if(mode>=2){*why="always";return 1;}
 if(qt_down(src,dst,costume)){*why="drop";return 1;}
 if(qt_kaioken(src,dst)){*why="kaioken";return 1;}
 if(qt_muscle(src,dst)){*why="power-up";return 1;}
 if(qt_veteran(src)&&qt_veteran(dst)){*why="mastered";return 1;}
 if(qt_seen(player,dst)){*why="already shown";return 1;}
 return 0;}
/* btl_act_j.c (BtlAct_QueueTransform): 1 = present this one the quick way (it is queued as 0xEC). */
int Port_QuickTransformQueue(void *actor,int src,int dst,int costume,int seq){
 BtlActJChr *c=(BtlActJChr*)actor;int p=c?c->player:-1,q;const char *why;
 if(p<0||p>=QT_N)return 0;
 qt_mark(p,src); /* the form being left has been shown */
 q=qt_wants(p,src,dst,costume,seq,&why);sQtPend[p]=q;
 if(q&&sQtSaid<120){sQtSaid++;fprintf(stderr,"bt3: quick transform: actor%d %d->%d (%s)\n",p,src,dst,why);}
 return q;}
/* btl_act_h_b.c (BtlAct_TransformA): decided on entry, kept until the action's exit. */
int Port_QuickTransformStyle(void *actor,int phase){
 BtlActJChr *c=(BtlActJChr*)actor;int p=c?c->player:-1;
 if(p<0||p>=QT_N)return 0;
 if(phase==0){sQtActive[p]=sQtPend[p];sQtPend[p]=0;}
 return sQtActive[p];}
void Port_QuickTransformEnd(void *actor){BtlActJChr *c=(BtlActJChr*)actor;int p=c?c->player:-1;
 if(p>=0&&p<QT_N){sQtActive[p]=0;if(c)qt_mark(p,BtlMember_GetActive(c)?BtlMember_GetActive(c)->chara:-1);}}
/* Round 209: an action a blow cuts short never reaches its end: the mark stayed on and that fighter (and, in the Royal Rumble,
   everybody who came in after him) could not change form for the rest of the fight. On only while the action is. */
static int qt_running(int p){BtlActJChr *c;int act;
 if(p<0||p>=QT_N||!sQtActive[p])return 0;
 c=(BtlActJChr*)BtlChar_Get(p);act=c?BtlAct_GetCurrent(c):-1;if(act>=0xEC&&act<=0xF8)return 1;
 sQtActive[p]=0;fprintf(stderr,"bt3: quick transform: actor%d's was cut short (action 0x%X): free to change again\n",p,act);return 0;}
/* btl_char_mgr.c (Port_FormPresentationOwner): a quick transformation presents nothing, so nobody waits for it. */
int Port_QuickTransformActive(int player){return player>=0&&player<QT_N&&(qt_running(player)||sQtPend[player]);}
/* Round 31c: a quick transformation in progress (its model may still be loading): nothing may queue over it. The
   CPU's pending retry re-queued and restarted Vegeta's 35->36 every 15 frames while the model loaded, seven times,
   and left him in the T pose. */
int Port_QuickTransformRunning(int player){return qt_running(player);}
int Port_QuickTransformPending(int player){return player>=0&&player<QT_N&&sQtPend[player];}
/* Round 31c: the model request of a quick transformation, until its reveal retires it. A restarted action had left
   extra requests in the change queue that nobody acknowledged: the queue waited on them forever, with the battle
   time stopped (the fight frozen, Goku in the T pose behind Vegeta's). Now one request per quick transformation, and
   one left behind by an action that ended before its reveal is retired by the queue (btl_char_ctl_b.c). */
/* btl_act_h_b.c: 1 = request the model now (none of this fighter's is still in the queue) */
int Port_QuickTransformRequest(int player,int chara){
 if(player<0||player>=QT_N)return 1;
 if(sQtReq[player]&&sQtReqChara[player]==chara)return 0; /* the earlier one is still queued: wait for it */
 sQtReq[player]=1;sQtReqChara[player]=chara;sQtOrphanFrames[player]=0;return 1;}
void Port_QuickTransformRevealed(int player){if(player>=0&&player<QT_N)sQtReq[player]=0;}
/* btl_char_ctl_b.c (BtlChange_Update), once per frame with the request being served: 1 = it is a quick
   transformation's request whose action is gone (10 frames loaded with no quick transformation running): retire it. */
int Port_QuickTransformOrphan(int player,int chara,int loaded){
 if(player<0||player>=QT_N||!sQtReq[player]||sQtReqChara[player]!=chara)return 0;
 if(qt_running(player)||!loaded){sQtOrphanFrames[player]=0;return 0;}
 if(++sQtOrphanFrames[player]<10)return 0;
 sQtReq[player]=0;sQtOrphanFrames[player]=0;
 fprintf(stderr,"bt3: quick transform: actor%d's model request %d had no action left: retired\n",player,chara);
 return 1;}
#endif

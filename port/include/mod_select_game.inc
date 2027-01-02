#include "tag_tournament_port.h"
#include <stdlib.h>
#include "tag_tournament_theme.h"
static MsPick *sMsTourOutput;static int sMsTourSize;
extern void Port_ChrViewTournament(int);
#include "mod_scenarios.h"
extern int Port_StoryActive(void);
static TsCell sMsCatalog[MS_ROSTER];
#include "roster_era_order.h"
static int ms_roster_key(int cid){if(cid==291)return 13999; /* Super Buu (Multiverse): the last of his block */ int k=RosterEraKey(cid==285?255:cid);return k>=3000&&k<4000?k+10000:k;} /* the Multiverse block goes last, after the guests and the unlisted */
static void ms_sort_catalog(MsView *v){
 int i,j;for(i=1;i<v->roster_count;i++){
  int cid=v->roster[i],key=ms_roster_key(cid);TsCell cell=sMsCatalog[i];
  for(j=i;j>0&&ms_roster_key(v->roster[j-1])>key;j--){v->roster[j]=v->roster[j-1];sMsCatalog[j]=sMsCatalog[j-1];}
  v->roster[j]=cid;sMsCatalog[j]=cell;
 }
}
/* Dedicated game-thread draft. The existing native stage/music screen follows it. */
extern void ChrView_Init(void),ChrView_Update(void),ChrView_Term(void);
extern s32 ChrView_Show(s32,s32,s32),ChrView_Hide(void),ChrView_IsLoading(void);
extern void Port_MenuScene3D(int),OrbitCam_SetPadLocked(s32);
extern int PortInput_PlayerAvailable(int);
extern void PortInput_KeyboardContext(u32);
extern int Port_Setting(const char*,int);
extern void Port_SettingSave(const char*,int),Port_SettingsWrite(void);
extern s32 Job_Run(void);
extern void Port_ModSelectTrace(int,int,int);
extern int Port_ModSelectTakeMouse(void);
extern int Port_Beta8FormList(int,int*,int);
extern int Port_Beta8IsAnyTransform(int);
extern int Port_HasBeta25DLC(void),Port_IsBeta25(void);
extern int Port_RosterPotaraRead(int),Port_RosterPotaraWrite(int,int);
static int ms_next_costume(int c,int current,int delta){int n=ChrTbl_WrapCostume(c,NULL),next=current,k;if(n<1||n>8)return current;for(k=0;k<n;k++){next=(next+(delta<0?-1:1)+n)%n;if(Port_Beta8CostumeSelectable(c,next)&&Port_ModSelectCostumeOk(c,next))return next;}return current;}
/* The outfit that goes with another form of the same fighter. Round 213, after Pyrosea98's hotfix 3: Ultra Ego (425) reached from
   Vegeta (Super) Traje 7 keeps its place 6, the one its changes ask for; counted as its own outfits it came back as 0. */
static int ms_form_costume(int prev,int c,int to){extern int Port_Beta8SelectFormOwner(int);
 const int ego=to==425&&c==6&&(prev==423||Port_Beta8SelectFormOwner(prev)==423);
 c=Port_Beta8TransformCostume(prev,c,to);if(ego&&c==6&&Port_Beta8CostumeSelectable(425,0))return c;
 ChrTbl_WrapCostume(to,&c);return Port_Beta8CostumeSelectable(to,c)?c:ms_next_costume(to,c,1);}
static int ms_first_empty(MsView *v){int i;for(i=0;i<v->total;i++)if(v->pick[i].chara<0)return i;return -1;}
/* The roster root outfit that yields `form` wearing `formOutfit` (-1: none). The form reel is gated by the
   root and its outfit (Port_Beta8FormAllowed rules are keyed on the base), never by the hovered form. */
static int ms_root_outfit(int root,int form,int formOutfit){
 int n=ChrTbl_WrapCostume(root,NULL),k;if(form==root)return formOutfit;if(root<0||n<1)return -1;if(n>8)n=8;
 if(formOutfit>=0&&formOutfit<n&&Port_ModSelectCostumeOk(root,formOutfit)&&Port_Beta8FormAllowed(root,formOutfit,form)&&Port_Beta8TransformCostume(root,formOutfit,form)==formOutfit)return formOutfit;
 for(k=0;k<n;k++)if(Port_ModSelectCostumeOk(root,k)&&Port_Beta8FormAllowed(root,k,form)&&Port_Beta8TransformCostume(root,k,form)==formOutfit)return k;
 return -1;
}
extern int Port_WishCharaOpen(int);
static void ms_refresh_forms(MsView*v,int source,int outfit,int keep){
 int all[MS_FORMS],n=Port_Beta8FormList(v->roster[v->cursor],all,MS_FORMS),i,count=0,base=v->roster[v->cursor],bo=ms_root_outfit(base,source,outfit);
 if(!n){n=sMsCatalog[v->cursor].formCount;if(n>(int)(sizeof(sMsCatalog[0].form)/sizeof(sMsCatalog[0].form[0])))n=(int)(sizeof(sMsCatalog[0].form)/sizeof(sMsCatalog[0].form[0]));for(i=0;i<n;i++)all[i]=sMsCatalog[v->cursor].form[i];}
 for(i=0;i<n;i++){int tc,ok,selectStandalone=(base==291&&all[i]>=291&&all[i]<=294);
  if(bo>=0){tc=all[i]==source?outfit:all[i]==base?bo:Port_Beta8TransformCostume(base,bo,all[i]);ok=all[i]==source||Port_Beta8FormAllowed(base,bo,all[i]);}
  else{tc=all[i]==source?outfit:Port_Beta8TransformCostume(source,outfit,all[i]);ok=all[i]==base||Port_Beta8FormAllowed(source,outfit,all[i]);}
  if(Port_WishCharaOpen(all[i])&&(selectStandalone||ok)&&Port_ModSelectCostumeOk(all[i],tc))v->forms[count++]=all[i];}
 v->form_count=count;v->form_cursor=0;for(i=0;i<count;i++)if(v->forms[i]==keep)v->form_cursor=i;
}
static int ms_favorite(int chara, int toggle) {
 char key[40];
 if(chara<0)return 0;
 snprintf(key,sizeof(key),"mod_favorite_%d",chara);
 int marked=Port_Setting(key,0);
 if(toggle){Port_SettingSave(key,!marked);Port_SettingsWrite();}
 return marked;
}
static int ms_view_chara(const MsView *v){return v->find_open&&v->find_count>0?v->find_chara[v->find_pick]:v->phase==0?-1:v->phase==3?v->pick[0].chara:v->phase==2?v->forms[v->form_cursor]:v->roster[v->cursor];}
static void ms_potara_status(MsView *view) {
 int chara = ms_view_chara(view);
 view->potara_available = (view->phase == 1 || view->phase == 2) &&
     view->mode >= 1 && view->mode <= 3 && !Port_ScenarioActive() &&
     chara >= 0 && chara < MS_CHARACTERS; /* fighters without a save cell use the roster-potara sidecar */
 if (view->potara_available) {
  view->potara_red = Port_PotaraRedEnabled(chara);
  view->potara_bars = Port_PotaraHealthBars(chara);
 }
}

/* Own the input while editing so confirming a value does not lock in a fighter. */
static int ms_potara_input(MsView *view, const Pad *pad) {
 const unsigned red = PAD_L3 | PAD_R3, life = PAD_L2 | PAD_R2;
 int chara = ms_view_chara(view);
 ms_potara_status(view);
 if (!view->potara_available) return 0;
 if (view->potara_draft) {
  if (pad->pressed & (PAD_TRIANGLE | PAD_CIRCLE)) {
   view->potara_draft = 0;
   Snd_PlaySe(1, 2);
  } else if (pad->pressed & PAD_CROSS) {
   Port_PotaraSetOptions(chara, view->potara_red, view->potara_draft);
   view->potara_draft = 0;
   Snd_PlaySe(1, 1);
  } else if ((pad->repeat & (PAD_LEFT | PAD_LSTICK_LEFT)) && view->potara_draft > 1) {
   view->potara_draft--;
  } else if ((pad->repeat & (PAD_RIGHT | PAD_LSTICK_RIGHT)) && view->potara_draft < 100) {
   view->potara_draft++;
  }
  return 1;
 }
 if ((pad->held & red) == red && (pad->pressed & red)) {
  Port_PotaraSetOptions(chara, !view->potara_red, view->potara_bars);
  Snd_PlaySe(1, 1);
  return 1;
 }
 if ((pad->held & life) == life && (pad->pressed & life)) {
  view->potara_draft = view->potara_bars ? view->potara_bars : 100;
  Snd_PlaySe(1, 1);
  return 1;
 }
 return 0;
}
static void ms_review(MsView*v){v->phase=3;v->slot=-1;v->cursor=0;v->form_count=0;v->error=0;}
/* Save slots are keyed by the original authored cell, never the sorted roster index. */
static int ms_save_cell(int chara){
 int i,j,host=Port_Beta8StockAlias(chara);if(host<0)host=chara;
 for(i=0;i<97&&i<(int)(sizeof(sMsAuthored)/sizeof(sMsAuthored[0]));i++){
  if(sMsAuthored[i].id==chara||sMsAuthored[i].id==host)return i;
  for(j=0;j<sMsAuthored[i].formCount;j++)if(sMsAuthored[i].form[j]==chara||sMsAuthored[i].form[j]==host)return i;
 }return -1;
}
int Port_ModSelectSaveCell(int chara){return ms_save_cell(chara);}
static int ms_potara_identity(int chara){
 int owner=Port_Beta8SelectFormOwner(chara),i,j;
 if(owner>=0)return owner;
 for(i=0;i<(int)(sizeof(sMsAuthored)/sizeof(sMsAuthored[0]));++i)
  if(sMsAuthored[i].id==chara)return chara;
 for(i=0;i<(int)(sizeof(sMsAuthored)/sizeof(sMsAuthored[0]));++i)
  for(j=0;j<sMsAuthored[i].formCount;++j)
   if(sMsAuthored[i].form[j]==chara)return sMsAuthored[i].id;
 return chara;
}
static int ms_potara_cell(int chara){
 int owner=ms_potara_identity(chara),i;
 if(owner<161){
  int cell=ms_save_cell(owner);
  return cell>=0?cell:ms_save_cell(chara);
 }
 /* A separately selectable alias must not edit its model donor's options. */
 for(i=0;i<97&&i<(int)(sizeof(sMsAuthored)/sizeof(sMsAuthored[0]));++i)
  if(sMsAuthored[i].id==owner)return i;
 return -1;
}
static unsigned ms_potara_value(int chara){
 if(chara<0||chara>=MS_CHARACTERS)return 0;
 int cell=ms_potara_cell(chara);
 if(cell>=0)return gSaveData->custom[cell].unk36;
 unsigned saved=(unsigned)Port_RosterPotaraRead(ms_potara_identity(chara));
 if(saved&MS_POTARA_ROSTER_SET)return saved&SAVE_CUSTOM_POTARA_RESERVED_MASK;
 /* Preserve old alias settings as a read-only fallback until this character is edited. */
 cell=ms_save_cell(ms_potara_identity(chara));
 return cell>=0?gSaveData->custom[cell].unk36&SAVE_CUSTOM_POTARA_RESERVED_MASK:0;
}
int Port_PotaraRedEnabled(int chara){
 return (ms_potara_value(chara)&SAVE_CUSTOM_POTARA_RED)!=0;
}
int Port_PotaraHealthBars(int chara){
 int bars=ms_potara_value(chara)&SAVE_CUSTOM_POTARA_HP_MASK;
 return bars>=1&&bars<=100?bars:0;
}
void Port_PotaraSetOptions(int chara,int red,int healthBars){
 if(chara<0||chara>=MS_CHARACTERS)return;
 int cell=ms_potara_cell(chara);u16 value=ms_potara_value(chara)&~SAVE_CUSTOM_POTARA_RESERVED_MASK;
 if(red)value|=SAVE_CUSTOM_POTARA_RED;
 if(healthBars>=1&&healthBars<=100)value|=(u16)healthBars;
 if(cell>=0){
  gSaveData->custom[cell].unk36=value;
  gProgress->flags|=1;
 }else Port_RosterPotaraWrite(ms_potara_identity(chara),MS_POTARA_ROSTER_SET|value);
}
static void rb_read(int,int,u16*);
static void ms_items(MsView*v,int chara,int*out){int j;u16 custom[8];const u16*items=NULL;if(v->preset>=1&&v->preset<=3){rb_read(chara,v->preset-1,custom);items=custom;}if(v->preset>=4&&v->preset<18&&gSaveData->rec[v->preset-4].chara==chara)items=TS_SAVE->rec[v->preset-4].items.id;for(j=0;j<8;j++)out[j]=items?items[j]:0;}
static void ms_cycle_preset(MsView*v,int chara){int i;for(i=0;i<18;i++){v->preset=(v->preset+1)%18;if(v->preset<=3)return;if(gSaveData->rec[v->preset-4].chara==chara)return;}v->preset=0;}
static int ms_family(int cid){
 int i,j,owner=Port_Beta8SelectFormOwner(cid);if(owner>=0)cid=owner;
 for(i=0;i<(int)(sizeof(sMsAuthored)/sizeof(sMsAuthored[0]));i++){
  if(sMsAuthored[i].id==cid)return cid;
  for(j=0;j<sMsAuthored[i].formCount;j++)if(sMsAuthored[i].form[j]==cid)return sMsAuthored[i].id;
 }return cid;
}
/* Session-only hover history, indexed by mode, team and ordinal in that team. */
typedef struct {int valid,chara,costume;} MsLastPick;
static MsLastPick sMsLastPick[3][MS_MAX][MS_UI_MAX];
static MsLastPick *ms_last_pick(const MsView *v,int slot){
 if(v->mode<1||v->mode>3||slot<0||slot>=v->total||Port_ScenarioActive())return NULL;
 int team=MS_Side(v,slot),ordinal=0,i;
 if(team<0||team>=MS_MAX)return NULL;
 for(i=0;i<slot;++i)if(MS_Side(v,i)==team)++ordinal;
 return ordinal<MS_UI_MAX?&sMsLastPick[v->mode-1][team][ordinal]:NULL;
}
static void ms_focus_last(MsView *v){
 MsLastPick *last=ms_last_pick(v,v->slot);
 if(!last||!last->valid)return;
 int i,root=ms_family(last->chara),pass;
 for(pass=0;pass<2;++pass)for(i=0;i<v->roster_count;++i)
  if(v->roster[i]==(pass?root:last->chara)){
  v->cursor=i;
  {int c=pass&&v->roster[i]!=last->chara?ms_root_outfit(v->roster[i],last->chara,last->costume):last->costume;
  v->costume=c>=0&&Port_ModSelectCostumeOk(v->roster[i],c)?c:0;}
  return;
 }
}
/* Juan: duplicates are allowed again, including multiple forms of one family. */
#include "mod_saga_input.inc"
static int ms_taken(const MsView*v,int cid){(void)v;(void)cid;return 0;}
static int ms_random(MsView *v){
 int choices[MS_ROSTER],n=0,i;for(i=0;i<v->roster_count;i++)if(v->roster[i]>=0&&!ms_taken(v,v->roster[i]))choices[n++]=v->roster[i];
 return n?choices[Rand_Range(n)]:-1;
}
static void ms_disabled(MsView *v){int i;for(i=0;i<v->roster_count;i++)v->disabled[i]=ms_taken(v,v->roster[i]);for(i=0;i<v->form_count;i++)v->formDisabled[i]=ms_taken(v,v->forms[i]);}
static void ms_accept(MsView *v,int chara,int costume){
 if(ms_taken(v,chara)){v->error=2;return;}v->error=0;if(v->slot>=0)v->dummy[v->slot]=v->autofill[v->slot]=0;
 v->pick[v->slot].chara=chara;v->pick[v->slot].costume=costume;ms_items(v,chara,v->pick[v->slot].items);
 v->preset=0;v->slot=ms_first_empty(v);
}
static int ms_owner(MsView *v){
 int p=v->pick[v->slot].pad,side=MS_Side(v,v->slot);
 if(p<0){int j;p=0;for(j=0;j<v->total;j++)if(MS_Side(v,j)==side&&v->pick[j].pad>=0){p=v->pick[j].pad;break;}}
 if(p<0)p=0;
 return PortInput_PlayerAvailable(p)?p:0;
}
static int ms_owners(MsView *v){
 int i,p,n=Port_ModSelectPlayerCount(),used[MS_MAX]={0};
 for(i=0;i<v->total;i++){v->pick[i].team=MS_Side(v,i);v->pick[i].pad=-1;}
 for(p=0;p<n;p++){
  int team=v->mode==2?p:v->human_team[p],slot;
  for(slot=0;slot<v->total;slot++)if(MS_Side(v,slot)==team&&!used[slot])break;
  if(slot>=v->total)return 0;v->pick[slot].pad=p;used[slot]=1;
 }

 return 1;
}
static int ms_slot_for_pad(MsView *v,int p){
 int i,j,side,leader,ready;
 for(i=0;i<v->total;i++)if(v->pick[i].chara<0&&v->pick[i].pad==p)return i;
 for(i=0;i<v->total;i++)if(v->pick[i].chara<0&&v->pick[i].pad<0){
  side=MS_Side(v,i);leader=-1;ready=1;
  for(j=0;j<v->total;j++)if(MS_Side(v,j)==side&&v->pick[j].pad>=0){if(leader<0)leader=v->pick[j].pad;if(v->pick[j].chara<0)ready=0;}
  if(leader==p&&ready)return i;
  if(leader<0&&p==0){for(j=0;j<v->total;j++)if(MS_Side(v,j)<side&&v->pick[j].chara<0)ready=0;if(ready)return i;}
 }
 return -1;
}
/* Round 209: every mode keeps its own numbers. A free-for-all (its ten fighters were written as ten teams of one) and Spectate
   used to change the teams of Team Battle, and the other way round. Not stored yet: what was there before. */
static const char *ms_team_key(const MsView *v,const char *name,int t){static char k[48];
 if(t<0)snprintf(k,sizeof(k),"%s%s",v->player_count==0?"watch_":"",name);else snprintf(k,sizeof(k),"%s%s_%d",v->player_count==0?"watch_":"",name,t);return k;}
static int ms_team_get(const MsView *v,const char *name,int t,int def){char k[48]; /* Spectate starts from the numbers of the played mode until it has its own */
 if(t<0)snprintf(k,sizeof(k),"%s",name);else snprintf(k,sizeof(k),"%s_%d",name,t);
 {int shared=Port_Setting(k,def);return v->player_count==0?Port_Setting(ms_team_key(v,name,t),shared):shared;}}
static void ms_team_put(const MsView *v,const char *name,int t,int value){Port_SettingSave(ms_team_key(v,name,t),value);}
static void ms_layout(MsView *v,int a,int b){
 int i;v->team_count=2;v->a=MS_Size(a);b=MS_Size(b);if(v->a+b>MS_UI_MAX)b=MS_UI_MAX-v->a;v->total=v->a+b;v->slot=0;v->error=0;
 for(i=0;i<MS_MAX;i++){v->autofill[i]=0;v->pick[i].chara=-1;v->pick[i].costume=0;memset(v->pick[i].items,0,sizeof(v->pick[i].items));}
 if(!ms_owners(v))v->error=1;
}
static int ms_fill(MsView *v){int i,saved=v->slot;if(v->roster_count<1)return 0;for(i=0;i<v->total;i++)if(v->pick[i].chara<0){int c;v->slot=i;c=ms_random(v);if(c<0){v->slot=saved;return 0;}v->dummy[i]=0;v->pick[i].chara=c;v->pick[i].costume=0;memset(v->pick[i].items,0,sizeof(v->pick[i].items));}v->slot=saved;return v->mode==4?MS_TournamentValid(v):MS_Valid(v);}

static int ms_tour_init(MsView *v){
 struct TTTeam team;int i,t=Port_TagTourDraftTeam();
 if(!Port_TagTourActive()||t<0||!Port_TagTourTeam(t,&team)||(!Port_Setting("tour_rivals",0)&&team.count!=sMsTourSize))return 0;
 v->mode=4;v->phase=1;v->a=v->total=sMsTourSize;v->team_count=0;v->stage=t;
 v->slot=0;v->cursor=0;v->player_count=Port_TagTourConfig(0);
 for(i=0;i<MS_MAX;i++){memset(&v->pick[i],0,sizeof(v->pick[i]));v->pick[i].chara=-1;v->pick[i].pad=i<team.count?team.owner[i]:-1;}
 return 1;
}
static int ms_yamcha_catalog(MsView*v){
 static struct TTRandomChoice pool[TT_RANDOM_MAX];int n=0,i,k,j,q;
 for(i=0;i<v->roster_count;i++)if(v->roster[i]>=0){
  int root=v->roster[i],nc=ChrTbl_WrapCostume(v->roster[i],NULL),forms[MS_FORMS],nf=Port_Beta8FormList(root,forms,MS_FORMS);if(nf<1){forms[0]=root;nf=1;}
  for(k=0;k<nc&&k<8;k++)if(Port_ModSelectCostumeOk(root,k))for(j=0;j<nf;j++){
   int c=forms[j],co;if(!Port_Beta8FormAllowed(root,k,c))continue;co=c==root?k:Port_Beta8TransformCostume(root,k,c);
   if(co<0||co>=ChrTbl_WrapCostume(c,NULL)||!Port_ModSelectCostumeOk(c,co))continue;
   for(q=0;q<n;q++)if(pool[q].family==root&&pool[q].character==c&&pool[q].costume==co)break;
   if(q==n){if(n>=TT_RANDOM_MAX)return 0;pool[n].family=root;pool[n].character=c;pool[n++].costume=co;}
  }
 }
 return Port_TagTourRandomCatalog(pool,n,0x59414d43u+(unsigned)Rand_Range(65536));
}
static int ms_yamcha_draw(MsView*v){
 int i,used[5];for(i=0;i<v->total;i++){struct TTFighter f;int j;for(j=0;j<i;j++)used[j]=v->pick[j].chara;if(!Port_TagTourRandomFighter(used,i,&f))return 0;v->pick[i].chara=f.character;v->pick[i].costume=f.costume;memset(v->pick[i].items,0,sizeof(v->pick[i].items));}
 ms_review(v);return 1;
}
static int ms_commit_draft(MsView *v){
 int i;
 if(!sMsTourOutput){
  if(!Port_ModSelectCommit(v))return 0;
  for(i=0;i<v->total;++i){
   MsLastPick *last=ms_last_pick(v,i);
   if(last){last->valid=1;last->chara=v->pick[i].chara;last->costume=v->pick[i].costume;}
  }
  return 1;
 }
 if(!MS_TournamentValid(v))return 0;
 for(i=0;i<v->total;i++)if(!Port_ModSelectCostumeOk(v->pick[i].chara,v->pick[i].costume))return 0;
 memcpy(sMsTourOutput,v->pick,v->total*sizeof(MsPick));return 1;
}

/* Story casts are immutable. Commit them before publishing ANY active selector
   snapshot or initializing its viewer; auto-confirming inside phase3 is too late
   because the render thread can already have drawn the review for one frame. */
static int ms_story_fixed(MsView *v){
 int fixed;
 if(!Port_StoryActive())return -1;
 fixed=Port_ScenarioDraft(v);v->active=0;
 if(fixed!=2||!Port_ModSelectCommit(v)){
  Port_ModSelectClear();Port_ModSelectPublish(v);
  Port_ModSelectTrace(4,v->a,v->total-v->a);return 0;
 }
 Port_ModSelectPublish(v);
 Port_ModSelectTrace(3,v->a,v->total-v->a);return 1;
}

static int ms_catalog(MsView *v,int random){int i;
 {static TsCell cells[MS_ROSTER],custom[14];int count=0,customCount=0,n=sizeof(sMsAuthored)/sizeof(sMsAuthored[0]);
  ChrGrid_Build(&count,cells,&n,sMsAuthored,&customCount,custom);
  for(i=0;i<count&&v->roster_count<MS_ROSTER;i++){
   int cid=cells[i].id;if(cid==20&&Port_HasBeta25DLC())continue; /* round 38: 408 stands for him */
   if(cid<0||cid>=MS_CHARACTERS||(cid>=161&&cid<=164)||Port_Beta8SelectFormOwner(cid)>=0||!Port_ModSelectCostumeOk(cid,0))continue;
   sMsCatalog[v->roster_count]=cells[i];v->roster[v->roster_count++]=cid;
  }
 }
 /* Verified fighters share IDs with stock menu markers: insert only after marker filtering. */
 {static const int ids[]={115,60,116,265,285,161,163,164,291,300,301,319,320,321,322,185,271,278,323,324,325,263,620};int k,j,have;for(k=0;k<(int)(sizeof(ids)/sizeof(ids[0]));k++){ /* 301: Yajirobe (Juan approved, power 970) */have=0;for(j=0;j<v->roster_count;j++)if(v->roster[j]==ids[k])have=1;if(ids[k]==60&&Port_IsBeta25())continue; /* round 217: Beerus always has his cell */ if(!have&&Port_Beta8SelectFormOwner(ids[k])<0&&v->roster_count<MS_ROSTER&&Port_ModSelectCostumeOk(ids[k],0)){int at=v->roster_count++;v->roster[at]=ids[k];memset(&sMsCatalog[at],0,sizeof(sMsCatalog[at]));sMsCatalog[at].id=ids[k];sMsCatalog[at].formCount=Port_Beta8FormList(ids[k],sMsCatalog[at].form,(int)(sizeof(sMsCatalog[at].form)/sizeof(sMsCatalog[at].form[0])));}}}
 /* Separate Beta 2.5 Latino roster blocks (never mixed into Beta 8 cells) */
 /* Round 38: 408 Goku (Medio Peliculas Z) is back (round 32 left it out): base -> Kaioken x20 al Limite (397) -> SSJ Falso (330),
    with the Estado Kaioken x2..x10; the Beta 8 cell 20 is left out instead, so there is only one. */
 if(Port_HasBeta25DLC()&&!Port_IsBeta25()){
  static const int b25_cells[]={
#include "r26_cells.inc"
#include "r135_cells.inc"
356,333,345,393,376,409,408,338,434,383,335,375,392,412,337,418,422,423,429,435,445,428,426,359,447,449,351,367,369,371,373,427,379,440,444,410,547,548,385,415,395,389,394,523,524,525,526,527,528,529,533,535,540,541,542,543,544,545,546,571,576,578,579,580,586,599,600,601,602,605,607,610,612,616,618}; /* 364/425/404 live only in 418/423/435 reels; 599..618: new bases (forms via Port_Beta8FormList) */
  int k,j,have;
  for(k=0;k<(int)(sizeof(b25_cells)/sizeof(b25_cells[0]));k++){
   int cid=b25_cells[k];have=0;
   for(j=0;j<v->roster_count;j++)if(v->roster[j]==cid){have=1;break;}
   if(!have&&v->roster_count>=MS_ROSTER)fprintf(stderr,"bt3: modern select: fighter %d left out: the roster is full (%d)\n",cid,MS_ROSTER); /* round 153 */
   if(!have&&v->roster_count<MS_ROSTER&&Port_Beta8SelectFormOwner(cid)<0&&Port_ModSelectCostumeOk(cid,0)){
    int at=v->roster_count++;v->roster[at]=cid;
    memset(&sMsCatalog[at],0,sizeof(sMsCatalog[at]));
    sMsCatalog[at].id=cid;
    sMsCatalog[at].formCount=Port_Beta8FormList(cid,sMsCatalog[at].form,(int)(sizeof(sMsCatalog[at].form)/sizeof(sMsCatalog[at].form[0])));
   }
  }
 }
 /* Dragon Ball Multiverse Tribute v1 independent roster block (451..522) */
 if(!Port_IsBeta25()){
  static const int mt_cells[]={451,457,462,463,465,467,469,470,474,478,481,482,484,486,489,490,491,492,495,497,499,503,504,506,510,512,513,516,519,522};
  int k,j,have;
  for(k=0;k<(int)(sizeof(mt_cells)/sizeof(mt_cells[0]));k++){
   int cid=mt_cells[k];have=0;
   for(j=0;j<v->roster_count;j++)if(v->roster[j]==cid){have=1;break;}
   /* Round 30g: say why a Multiverse fighter stays out of the grid (the roster is full, he is a form, or no model) */
   if(!have&&(v->roster_count>=MS_ROSTER||Port_Beta8SelectFormOwner(cid)>=0||!Port_ModSelectCostumeOk(cid,0)))
    fprintf(stderr,"bt3: modern select: Multiverse fighter %d left out (roster %d/%d, form of %d, model ok %d)\n",cid,v->roster_count,MS_ROSTER,Port_Beta8SelectFormOwner(cid),Port_ModSelectCostumeOk(cid,0));
   if(!have&&v->roster_count<MS_ROSTER&&Port_Beta8SelectFormOwner(cid)<0&&Port_ModSelectCostumeOk(cid,0)){
    int at=v->roster_count++;v->roster[at]=cid;
    memset(&sMsCatalog[at],0,sizeof(sMsCatalog[at]));
    sMsCatalog[at].id=cid;
    sMsCatalog[at].formCount=Port_Beta8FormList(cid,sMsCatalog[at].form,(int)(sizeof(sMsCatalog[at].form)/sizeof(sMsCatalog[at].form[0])));
   }
  }
 }
 for(int j=0,n=0;j<v->roster_count;){
  int keep=Port_WishCharaOpen(v->roster[j]);
  if(keep){sMsCatalog[n]=sMsCatalog[j];v->roster[n++]=v->roster[j];}
  if(++j==v->roster_count){v->roster_count=n;break;}
 }
 ms_sort_catalog(v);
 {int j,a=-1,b=-1;for(j=0;j<v->roster_count;j++){if(v->roster[j]==60)a=j;if(v->roster[j]==429)b=j;}fprintf(stderr,"bt3: modern select: %d fighters, Beerus at %d and %d",v->roster_count,a,b);
  for(a=0;a<(int)(sizeof(sMsAuthored)/sizeof(sMsAuthored[0]));a++){int id=sMsAuthored[a].id;if(id<0||id>160)continue;for(j=0;j<v->roster_count&&v->roster[j]!=id;j++){}
   if(j==v->roster_count)fprintf(stderr,", %d not there",id);}fprintf(stderr,"\n");} /* round 217: who the save keeps locked */
 if(!v->roster_count)return 0;
 if(random&&v->roster_count<MS_ROSTER){memmove(v->roster+1,v->roster,v->roster_count*sizeof(int));memmove(sMsCatalog+1,sMsCatalog,v->roster_count*sizeof(TsCell));v->roster[0]=-1;memset(sMsCatalog,0,sizeof(TsCell));v->roster_count++;}
return v->roster_count;
}
/* Round 56: auto battles do not repeat. The last 60 fighters drawn (kept in bt3_autobattle_recent.txt across runs)
   are skipped while other draws are possible, so no line-up comes back soon and the whole grid gets its turn. */
#define MS_AB_RECENT 60
static int sMsAbRecent[MS_AB_RECENT],sMsAbRecentN,sMsAbRecentLoaded;
static void ms_ab_recent_load(void){FILE *f;int c;
 if(sMsAbRecentLoaded)return;sMsAbRecentLoaded=1;f=fopen("bt3_autobattle_recent.txt","r");if(!f)return;
 while(sMsAbRecentN<MS_AB_RECENT&&fscanf(f,"%d",&c)==1)if(c>=0&&c<100000)sMsAbRecent[sMsAbRecentN++]=c;
 fclose(f);}
static int ms_ab_recent(int c){int i;ms_ab_recent_load();for(i=0;i<sMsAbRecentN;i++)if(sMsAbRecent[i]==c)return 1;return 0;}
static void ms_ab_recent_add(const MsView *v){FILE *f;int i,j;
 ms_ab_recent_load();
 for(i=0;i<v->total;i++){int c=v->pick[i].chara;if(c<0||ms_ab_recent(c))continue;
  if(sMsAbRecentN==MS_AB_RECENT){memmove(sMsAbRecent,sMsAbRecent+1,(MS_AB_RECENT-1)*sizeof(int));sMsAbRecentN--;}
  sMsAbRecent[sMsAbRecentN++]=c;}
 f=fopen("bt3_autobattle_recent.txt","w");if(!f)return;
 for(j=0;j<sMsAbRecentN;j++)fprintf(f,"%d\n",sMsAbRecent[j]);
 fclose(f);}
/* Round 33: auto battles (headless.c). A random fighter of the grid: a random cell, a random costume with a model,
   one time in three one of its forms on the select. */
static int sMsAbList;
static int sMsAbDuel; /* round 169 (the tests): BT3_AB_DUEL; from two against two on, the list names everybody */
static int ms_auto_pick(MsView *v,int slot){
 int tries,c,cost,n;
 /* Round 132 (the tests): BT3_AB_FIRST=<character>: the first fighter of every draw, to try one without a window */
 /* Round 135: a list, BT3_AB_FIRST=872:0,873:1,...: each fight takes the next two */
 if(slot<=1||sMsAbDuel>1){extern char *getenv(const char *);static int at;int k,c,cost;const char *e=getenv("BT3_AB_FIRST"),*q;
  for(q=e;q!=NULL&&*q!=0&&*q!=',';q++){}
  if(q!=NULL&&*q==','){for(k=0,q=e;k<at&&*q!=0;q++)if(*q==',')k++;
   if(k==at&&*q>='0'&&*q<='9'){for(c=0;*q>='0'&&*q<='9'&&c<2048;q++)c=c*10+(*q-'0');cost=*q==':'&&q[1]>='0'&&q[1]<='7'?q[1]-'0':0;at++;
    fprintf(stderr,"bt3: ab list: %d:%d %s\n",c,cost,Port_ModSelectCostumeOk(c,cost)?"ok":"NO MODEL");
    if(Port_ModSelectCostumeOk(c,cost)){sMsAbList=1;v->slot=slot;v->preset=0;v->pick[slot].chara=c;v->pick[slot].costume=cost;ms_items(v,c,v->pick[slot].items);return 1;}}}}
 if(slot==0){extern char *getenv(const char *);const char *e=getenv("BT3_AB_FIRST");
  if(e!=NULL&&*e>='0'&&*e<='9'){c=0;while(*e>='0'&&*e<='9'&&c<2048)c=c*10+(*e++-'0');cost=0;if(*e==':'&&e[1]>='0'&&e[1]<='7')cost=e[1]-'0'; /* 485:5 = with its Traje 6 */
   if(Port_ModSelectCostumeOk(c,cost)){v->slot=0;v->preset=0;v->pick[0].chara=c;v->pick[0].costume=cost;ms_items(v,c,v->pick[0].items);return 1;}}}
 for(tries=0;tries<40;tries++){
  v->cursor=Rand_Range(v->roster_count);c=v->roster[v->cursor];if(c<0)continue;
  n=ChrTbl_WrapCostume(c,NULL);if(n>8)n=8;cost=n>1?Rand_Range(n):0;
  if(!Port_ModSelectCostumeOk(c,cost))cost=0;
  if(!Port_ModSelectCostumeOk(c,cost))continue;
  {extern int Port_ModelBroken(int,int);if(Port_ModelBroken(c,cost))continue;} /* round 64: a refused model is not drawn again */
  if(Rand_Range(3)==0){ms_refresh_forms(v,c,cost,c);if(v->form_count>1){int f=v->forms[Rand_Range(v->form_count)],tc;if(f!=c){tc=Port_Beta8TransformCostume(c,cost,f);ChrTbl_WrapCostume(f,&tc);if(Port_ModSelectCostumeOk(f,tc)&&!Port_ModelBroken(f,tc)){c=f;cost=tc;}}}v->form_count=0;}
  {int j,dup=0;for(j=0;j<v->total||j<slot;j++)if(j!=slot&&v->pick[j].chara==c)dup=1;if(dup)continue;} /* round 40: no fighter twice in one fight */
  if(tries<30&&v->roster_count>MS_AB_RECENT*2&&ms_ab_recent(c))continue; /* round 56: not one of the last 60 */
  v->slot=slot;v->preset=0;v->pick[slot].chara=c;v->pick[slot].costume=cost;ms_items(v,c,v->pick[slot].items);return 1;
 }
 return 0;
}
/* Round 34: balanced draws. A fighter whose power is close to `ref` (the first one drawn): of up to 25 draws the one
   with the smallest ratio, at once when within 3 times. */
static int ms_auto_pick_near(MsView *v,int slot,long long ref){
 extern long long Port_CharaPowerValue(int,int);
 int k,bc=-1,bk=0,bi[8];long long best=-1; /* (integers only: no __floatdidf in this port) */
 for(k=0;k<25;k++){long long p,r,big,small;
  sMsAbList=0;if(!ms_auto_pick(v,slot))break;if(sMsAbList)return 1;
  p=Port_CharaPowerValue(v->pick[slot].chara,v->pick[slot].costume);if(p<=0||ref<=0)return 1;
  big=p>ref?p:ref;small=p>ref?ref:p;r=big/(small/100>0?small/100:1); /* ratio x100 */
  if(best<0||r<best){best=r;bc=v->pick[slot].chara;bk=v->pick[slot].costume;memcpy(bi,v->pick[slot].items,sizeof(bi));}
  if(big<=small*3)return 1;
 }
 if(bc<0)return 0;
 v->pick[slot].chara=bc;v->pick[slot].costume=bk;memcpy(v->pick[slot].items,bi,sizeof(bi));return 1;
}
/* Round 128 (after Neon, ai_r128.h): even draws by strength, not by power alone (logged: 144000 of health against 48000
   drawn as even; the same side won 16 of 17 repeats). Health and power as the fight will load them, the best form the
   fighter can take, and its mechanic. */
#include "ai_r128.h"
static int ms_strength_one(int c,int cost){extern int Port_R128Health(int,int),Port_R128MechTier(int,int);extern long long Port_CharaPowerValue(int,int);
 long long p=Port_CharaPowerValue(c,cost);return ai_r128_fighter_strength(Port_R128Health(c,cost),p,p,Port_R128MechTier(c,cost));}
/* Round 208: worked out once per fighter and outfit while the screen is open: a rumble of fifty asked for the same ones
   thousands of times, and the screen stood still for a quarter of a minute. */
static int sMsStrength[24576],sMsStrengthN;static unsigned long long sMsStrengthNs;
static int ms_strength_calc(int root,int c,int cost);
static int ms_strength_root(int root,int c,int cost){int k=c*16+cost;
 if(c<0||cost<0||cost>15||k>=24576)return ms_strength_calc(root,c,cost);
 if(!sMsStrength[k]){extern unsigned long long Port_NowNs(void);unsigned long long t0=Port_NowNs();sMsStrength[k]=ms_strength_calc(root,c,cost)+0x40000000;sMsStrengthNs+=Port_NowNs()-t0;sMsStrengthN++;}
 return sMsStrength[k]-0x40000000;}
static int ms_strength_calc(int root,int c,int cost){
 int all[MS_FORMS],n=Port_Beta8FormList(root,all,MS_FORMS),i,now=ms_strength_one(c,cost),best=now;
 for(i=0;i<n;i++)if(all[i]!=c&&all[i]>=0&&Port_Beta8FormAllowed(c,cost,all[i])){int s=ms_strength_one(all[i],Port_Beta8TransformCostume(c,cost,all[i]));if(s>best)best=s;}
 return ai_r128_blend_strength(now,best);
}
static int ms_strength(MsView*v,int c,int cost){return ms_strength_root(v->roster[v->cursor],c,cost);}
/* The first of up to 200 draws within `tol` of the target, or the nearest. Its strength in *got. */
static int ms_auto_pick_even(MsView *v,int slot,int target,int tol,int *got){
 int k,s,d,best=-1,bc=-1,bk=0,bs=0,bi[8];
 for(k=0;k<200;k++){
  sMsAbList=0;if(!ms_auto_pick(v,slot))break;if(sMsAbList){*got=target;return 1;}
  s=ms_strength(v,v->pick[slot].chara,v->pick[slot].costume);d=s>target?s-target:target-s;
  if(best<0||d<best){best=d;bs=s;bc=v->pick[slot].chara;bk=v->pick[slot].costume;memcpy(bi,v->pick[slot].items,sizeof(bi));}
  if(d<=tol)break;
 }
 if(bc<0)return 0;
 v->pick[slot].chara=bc;v->pick[slot].costume=bk;memcpy(v->pick[slot].items,bi,sizeof(bi));*got=bs;return 1;
}
/* Half the fights 1 vs 1, a quarter two teams of 1 to 3 (3 fighters or more), a quarter 3 or 4 each on his own. */
/* Round 103: the paired A/B of the CPU tactics: a draw is fought twice in a row (cpu_paired_ab, on by default). */
static MsView sMsPairV;static int sMsPairWant,sMsPairTeams,sMsPairSizes[4],sMsPairFair;
int Port_AutoBattleFair(void){return sMsPairFair;} /* Round 130: the last draw was an even one */
static int ms_pairs(void){return Port_Setting("cpu_paired_ab",1)&&(Port_Setting("cpu_r101_use",0)||Port_Setting("cpu_punish_r126",1)||Port_Setting("cpu_learn_r129",1));}
/* What a team of `mine` gives away to one of `other`. One against several: from what the lone ones have won (round 129). */
static int ms_size_q8(int mine,int other,int teams){extern int Port_R129SoloQ8(int);
 if(teams==2&&Port_Setting("cpu_learn_r129",1)){if(mine==1&&other>1)return -Port_R129SoloQ8(other);if(other==1&&mine>1)return Port_R129SoloQ8(mine);}
 return ai_r128_size_q8(mine)-ai_r128_size_q8(other);}
static int ms_auto_draft(MsView *v){
 extern void Port_AutoBattleBegin(const char*);extern const char *Port_CharaName(int);extern void Port_AutoBattlePairSet(int);
 int kind=Rand_Range(100),sizes[4],teams,t,i,k,total=0,at,repeat=0;char line[480];
 if(sMsPairWant&&ms_pairs()){
  sMsPairWant=0;teams=sMsPairTeams;for(t=0;t<4;t++)sizes[t]=sMsPairSizes[t];kind=sMsPairFair;
  for(t=0;t<teams;t++)total+=sizes[t];
  v->mode=1;v->team_count=teams>2?teams:2;v->a=sizes[0];v->total=total;v->slot=0;v->error=0;v->phase=3;
  memcpy(v->pick,sMsPairV.pick,sizeof(v->pick));repeat=1;
  if(ms_commit_draft(v)){Port_AutoBattlePairSet(2);goto drawn;}
  total=0;repeat=0;kind=Rand_Range(100);}
 sMsPairWant=0;
 if(kind<50){teams=2;sizes[0]=sizes[1]=1;}
 else if(kind<75){teams=2;do{sizes[0]=1+Rand_Range(3);sizes[1]=1+Rand_Range(3);}while(sizes[0]+sizes[1]<3);}
 else{teams=3+Rand_Range(2);for(t=0;t<teams;t++)sizes[t]=1;}
 {extern char *getenv(const char *);if(getenv("BT3_AB_PAIR")!=NULL){teams=2;sizes[0]=2;sizes[1]=1;}} /* round 135 (the tests): the two of the list in one team, for the fusions */
 {extern char *getenv(const char *);const char *e=getenv("BT3_AB_DUEL");if(e&&*e>='1'&&*e<='5'){teams=2;sizes[0]=sizes[1]=sMsAbDuel=*e-'0';if(e[1]=='v'&&e[2]>='1'&&e[2]<='5'){sizes[1]=e[2]-'0';if(sizes[1]>sMsAbDuel)sMsAbDuel=sizes[1];}}} /* round 169 (the tests): always one against one, two against two... */
 for(t=0;t<teams;t++)total+=sizes[t];
 v->mode=1;v->team_count=teams>2?teams:2;v->a=sizes[0];v->total=total;v->slot=0;v->error=0;v->phase=3;
 for(i=0,t=0,k=0;i<total;i++){
  memset(&v->pick[i],0,sizeof(v->pick[i]));v->pick[i].team=t;v->pick[i].pad=-1;v->pick[i].chara=-1;
  if(++k>=sizes[t]){t++;k=0;}
 }
 {extern long long Port_CharaPowerValue(int,int);int fair=Rand_Range(100)<80;long long ref;
  if(!ms_auto_pick(v,0))return 0;
  ref=Port_CharaPowerValue(v->pick[0].chara,v->pick[0].costume);
  if(fair&&Port_Setting("auto_battles_even",1)){int s0=ms_strength(v,v->pick[0].chara,v->pick[0].costume),got=0,diff=0,tol=teams>2?AI_R128_FFA_FAIR_DIFF_Q8/2:AI_R128_FAIR_DIFF_Q8;
   fprintf(stderr,"bt3: auto battle draw: %d (outfit %d) strength %d.%02d\n",v->pick[0].chara,v->pick[0].costume+1,s0/256,(s0%256)*100/256);
   for(i=1;i<total;i++){int want=s0+ms_size_q8(sizes[0],sizes[v->pick[i].team],teams);
    if(i<sizes[0])want=s0;
    want-=v->pick[i].team==v->pick[i-1].team?diff:0; /* a mate makes up for what the last one was off by */
    if(!ms_auto_pick_even(v,i,want,tol,&got))return 0;diff=got-want;
    fprintf(stderr,"bt3: auto battle draw: %d (outfit %d) strength %d.%02d for %d.%02d\n",v->pick[i].chara,v->pick[i].costume+1,got/256,(got%256)*100/256,want/256,(want%256)*100/256);}}
  else for(i=1;i<total;i++)if(!(fair?ms_auto_pick_near(v,i,ref):ms_auto_pick(v,i)))return 0;
  kind=sMsPairFair=fair;}
 if(!ms_commit_draft(v))return 0;
 ms_ab_recent_add(v); /* round 56 */
 if(ms_pairs()){ /* Round 103: kept for its repeat */
  memcpy(sMsPairV.pick,v->pick,sizeof(v->pick));sMsPairTeams=teams;for(t=0;t<4;t++)sMsPairSizes[t]=t<teams?sizes[t]:0;sMsPairFair=kind;sMsPairWant=1;Port_AutoBattlePairSet(1);}
 else Port_AutoBattlePairSet(0);
 drawn:
 if(teams>2)at=snprintf(line,sizeof(line),"todos contra todos (%d)",teams);
 else at=snprintf(line,sizeof(line),"%d vs %d",sizes[0],sizes[1]);
 if(at<(int)sizeof(line)-1)at+=snprintf(line+at,sizeof(line)-at,"%s%s",kind?" (igualada)":" (al azar)",repeat?" (repetida: tacticas al reves)":"");
 for(t=0;t<teams&&at<(int)sizeof(line)-1;t++){
  at+=snprintf(line+at,sizeof(line)-at," | equipo %d:",t+1);
  for(i=0;i<total&&at<(int)sizeof(line)-1;i++)if(v->pick[i].team==t){
   const char *name=Port_CharaName(v->pick[i].chara);
   at+=snprintf(line+at,sizeof(line)-at," %s (%d, traje %d)",name&&name[0]?name:"?",v->pick[i].chara,v->pick[i].costume+1);
  }
 }
 Port_AutoBattleBegin(line);
 return 1;
}
#include "mod_tower.inc" /* round 180 */
/* Round 209: the empty places, drawn by strength (health, power, the best form, the mechanic: ai_r128.h) instead of from
   the whole grid: 0 anybody, 1 even, 2 nearly even. Even by default when nobody plays, as the automatic fights; with a
   player it stays as it was until he changes it in the review (L2 / R2). */
static const char *ms_fill_key(void){return tw_cpu()?"fill_level_cpu":"fill_level";}
static int ms_fill_level(void){int n=Port_Setting(ms_fill_key(),tw_cpu()?1:0);return n<0||n>2?0:n;}
static int ms_team_adj(const MsView *v,int t){int n=MS_Teams(v);return v->mode==2||t==0?0:ms_size_q8(MS_Count(v,0),MS_Count(v,t),n);}
static int ms_can_fill(const MsView *v){return !sMsTourOutput&&v->mode>=1&&v->mode<=3&&!Port_ScenarioActive()&&!Port_StoryActive();}
/* how even the teams are: 1 even, 2 nearly, 3 not at all */
static void ms_balance(MsView *v){int i,t,lo=0,hi=0,n=MS_Teams(v),c=v->cursor;
 v->balance=0;if(!ms_can_fill(v))return;
 for(t=0;t<n;t++){int s=0,k=0;for(i=0;i<v->total;i++)if(MS_Side(v,i)==t&&v->pick[i].chara>=0){s+=ms_slot_strength(v,i);k++;}
  if(!k){v->cursor=c;return;}s=s/k-ms_team_adj(v,t);if(!t||s<lo)lo=s;if(!t||s>hi)hi=s;}
 v->cursor=c;v->balance=hi-lo<=AI_R128_FAIR_DIFF_Q8?1:hi-lo<=AI_R128_FAIR_DIFF_Q8*5/2?2:3;}
static int ms_fill_even(MsView *v,int level){extern void Port_TowerSeed(void);int i,t,n=MS_Teams(v),k=0,base=0,off[MS_MAX]={0},c=v->cursor,cost=v->costume,anchor=-1;
 Port_TowerSeed();
 for(i=0;i<v->total;i++)if(v->pick[i].chara>=0){int s=ms_slot_strength(v,i);t=MS_Side(v,i);base+=s-ms_team_adj(v,t);k++;}
 if(!k){int pad;for(i=0;i<v->total&&v->pick[i].chara>=0;i++);pad=v->pick[i].pad;t=v->pick[i].team;if(!ms_auto_pick(v,i))return 0;v->pick[i].pad=pad;v->pick[i].team=t;v->dummy[i]=0;v->autofill[i]=1;anchor=i;base=ms_slot_strength(v,i)-ms_team_adj(v,MS_Side(v,i));k=1;}
 base/=k;
 for(t=0;t<n;t++)if(level==2&&t)off[t]=(Rand_Range(2)?1:-1)*(AI_R128_FAIR_DIFF_Q8+Rand_Range(AI_R128_FAIR_DIFF_Q8));
 for(t=0;t<n;t++)for(i=0;i<v->total;i++)if(MS_Side(v,i)==t&&i!=anchor&&v->pick[i].chara<0){
  /* what this team still lacks, among those it has to find */
  int j,sum=0,open=0,all=0,got,pad=v->pick[i].pad,team=v->pick[i].team,want=base+ms_team_adj(v,t)+off[t];
  for(j=0;j<v->total;j++)if(MS_Side(v,j)==t){all++;if(v->pick[j].chara<0)open++;else sum+=ms_slot_strength(v,j);}
  want=(want*all-sum)/open;{int mid=base+ms_team_adj(v,t)+off[t];if(want>mid+512)want=mid+512;if(want<mid-512)want=mid-512;}
  if(!ms_auto_pick_even(v,i,want,level==2?AI_R128_FAIR_DIFF_Q8:AI_R128_FAIR_DIFF_Q8/2,&got)){v->cursor=c;return 0;}
  v->pick[i].pad=pad;v->pick[i].team=team;v->dummy[i]=0;v->autofill[i]=1;}
 v->cursor=c<v->roster_count?c:0;v->costume=cost;v->form_count=0;v->slot=-1;
 return MS_Valid(v);}
static int sMsFillSaga; /* Square with a saga open fills from that saga, and so does drawing again */
static int ms_complete(MsView *v){int level,i,before[MS_MAX];
 if(v->mode==4)return ms_fill(v);
 level=ms_fill_level();for(i=0;i<v->total;i++)before[i]=v->pick[i].chara;
 if(level&&v->roster_count>1&&ms_can_fill(v)&&ms_fill_even(v,level))return 1;
 if(!ms_fill(v))return 0;
 for(i=0;i<v->total;i++)if(before[i]<0)v->autofill[i]=1;
 return 1;}
/* The review opens: how even it is, and nobody in particular to draw again. */
static void ms_review_even(MsView *v){int i,n=0;ms_review(v);v->focus=-1;v->tower=tw_allowed(v)?tw_mode():0;v->fillLevel=ms_fill_level();
 for(i=0;i<v->total;i++)n+=v->autofill[i];v->canFill=ms_can_fill(v)&&(v->tower||n>0);ms_balance(v);}
/* The review's own buttons: Square draws again (everybody who was drawn, or the one under the cursor), up and down choose
   him, L2 and R2 how even. In the tower, the waves and the rumble it draws the rivals again. 1: taken. */
static int ms_review_input(MsView *v,unsigned pressed,unsigned repeat){int i,k,step;
 if(!v->canFill)return 0;
 if(v->tower){if(!(pressed&PAD_SQUARE))return 0;
  if(v->tower==3){for(i=0;i<v->total;i++)if(!rr_mine(v,i))v->pick[i].chara=-1;if(!rr_fill(v)){v->error=1;return 1;}}
  else if(!sTw.on||!tw_fill(v)){v->error=1;return 1;}
  ms_review_even(v);return 1;}
 step=(repeat&(PAD_UP|PAD_LSTICK_UP))?-1:(repeat&(PAD_DOWN|PAD_LSTICK_DOWN))?1:0;
 if(step){for(k=v->focus,i=0;i<=v->total;i++){k+=step;if(k<-1)k=v->total-1;if(k>=v->total)k=-1;if(k<0||v->autofill[k])break;}v->focus=k;Snd_PlaySe(1,0);return 1;}
 if(pressed&(PAD_L2|PAD_R2)){Port_SettingSave(ms_fill_key(),(v->fillLevel+(pressed&PAD_R2?1:2))%3);Port_SettingsWrite();v->focus=-1;pressed|=PAD_SQUARE;}
 if(pressed&PAD_SQUARE){int who=v->focus;
  for(i=0;i<v->total;i++)if(v->autofill[i]&&(who<0||who==i)){v->pick[i].chara=-1;v->pick[i].costume=0;}
  {int ok,saga=sMsFillSaga;if(saga)sg_open(v,saga,NULL,NULL);ok=ms_complete(v);sg_all(v,NULL,NULL);sMsFillSaga=saga;if(!ok){v->error=1;return 1;}}
  ms_review_even(v);v->focus=who;return 1;}
 return 0;}
/* Round 135: START on a fighter: who he can fuse with (mod_fusion_book.inc). It owns the input while it is open. */
#define MS_FUS_PAGE 7
extern int Port_FusionBook(const int *roster,int count,int root,MsFusion *out,int max);
static void ms_fusions(MsView *v){static int rosterCopy[MS_ROSTER];memcpy(rosterCopy,v->roster,sizeof(rosterCopy));
 v->fus_chara=v->roster[v->cursor];v->fus_top=0;v->fus_count=Port_FusionBook(rosterCopy,v->roster_count,v->fus_chara,v->fus,MS_FUSIONS);}
static int ms_fusions_input(MsView *v,const Pad *pad){
 static int seek,left;static unsigned char none[MS_CHARACTERS];int step=0;
 if(!v->fus_open){
  if((v->phase!=1&&v->phase!=2)||v->mode<1||v->mode>3||!(pad->pressed&PAD_START)||v->roster[v->cursor]<0)return 0;
  ms_fusions(v);v->fus_open=1;seek=0;Snd_PlaySe(1,1);return 1;
 }
 if(pad->pressed&(PAD_START|PAD_TRIANGLE|PAD_CIRCLE)){v->fus_open=0;seek=0;Snd_PlaySe(1,2);return 1;}
 if((pad->repeat&(PAD_DOWN|PAD_LSTICK_DOWN))&&v->fus_top+MS_FUS_PAGE<v->fus_count){v->fus_top++;Snd_PlaySe(1,0);}
 else if((pad->repeat&(PAD_UP|PAD_LSTICK_UP))&&v->fus_top>0){v->fus_top--;Snd_PlaySe(1,0);}
 if(seek){int c; /* looking for the next one who has any: a few per frame, so that the screen never stops */
  do{v->cursor=MS_Move(v->cursor,seek,v->roster_count);c=v->roster[v->cursor];left--;}while(left>0&&(c<0||none[c]));
  if(c>=0){ms_fusions(v);if(v->fus_count<1)none[c]=1;}
  if(v->fus_count>0||left<=0){seek=0;v->costume=0;Snd_PlaySe(1,0);}
  return 1;
 }
 if(v->phase==1&&(pad->pressed&(PAD_R1|PAD_L1)))step=pad->pressed&PAD_R1?1:-1; /* the next one who has any */
 if(step){seek=step;left=v->roster_count;}
 return 1;
}
#include "mod_select_finder.inc"
/* Round 163 (the tests): BT3_SELECT_LIST=<file> with "character costume damaged" lines: every one of them in the viewer
   of the select, in its own stance, photographed from the sides of Port_ProbeView (BT3_GS=1 BT3_SHOT=1
   BT3_SHOT_BORROW=1). The log names each picture. */
static int ms_probe_list(int *shown){
 extern int Port_ProbeView(int);extern int gPortShotLeft;extern unsigned gGsFrame;extern void exit(int);
 static int on=-1,n,at,view,wait,c[1024],t[1024],d[1024];
 if(on<0){const char *p=getenv("BT3_SELECT_LIST");FILE *f=p?fopen(p,"r"):NULL;on=f!=NULL;
  if(f){while(n<1024&&fscanf(f,"%d %d %d",&c[n],&t[n],&d[n])==3)n++;fclose(f);}view=-1;}
 if(!on)return 0;
 if(ChrView_IsLoading()){wait=0;return 1;}
 wait++;
 if(view<0){if(at>=n){fprintf(stderr,"bt3: probe done %d\n",n);exit(0);}
  if(wait<3)return 1;
  ChrView_Show(c[at],t[at],d[at]);*shown=c[at];view=0;wait=0;return 1;}
 if(view==0&&wait<40)return 1;
 if(wait>400&&!Port_ProbeView(0)){fprintf(stderr,"bt3: probe FAIL %d %d %d\n",c[at],t[at],d[at]);view=-1;at++;wait=0;return 1;}
 if(!Port_ProbeView(view))return 1;
 {static int step;if(step==2){gPortShotLeft=2;fprintf(stderr,"bt3: probe shot %d %d %d view %d frame %u\n",c[at],t[at],d[at],view,gGsFrame);}
  if(++step>5){step=0;if(++view>6){view=-1;at++;wait=0;}}}
 return 1;
}
/* Round 209: "fill" in the tower, the waves and the rumble: only who has to be chosen; the rest is the mode's own. */
static int ms_tower_fill(MsView *v,int *cursors,int *costumes){int i,done;MsPick rest[MS_MAX];memcpy(rest,v->pick,sizeof(rest));
 for(i=0;i<v->total;i++){int mine=v->tower==3?rr_mine(v,i):v->pick[i].team==0;if(!mine)continue;
  if(v->pick[i].chara<0){int pad=v->pick[i].pad,team=v->pick[i].team,got,j,ref=-1;for(j=0;j<i;j++)if(v->pick[j].chara>=0&&(v->tower==3||v->pick[j].team==0)){ref=j;break;}
   if(!(ref>=0&&ms_fill_level()?ms_auto_pick_even(v,i,ms_slot_strength(v,ref),AI_R128_FAIR_DIFF_Q8/2,&got):ms_auto_pick(v,i)))return 0;
   v->pick[i].pad=pad;v->pick[i].team=team;}}
 sg_all(v,cursors,costumes);{extern unsigned long long Port_NowNs(void);unsigned long long t0=Port_NowNs();done=v->tower==3?rr_fill(v):tw_start(v);fprintf(stderr,"bt3: tower: rivals drawn in %d ms\n",(int)((Port_NowNs()-t0)/1000000ull));if(getenv("BT3_TOWER_CPU"))fprintf(stderr,"bt3: tower: of them %d ms for %d strengths\n",(int)(sMsStrengthNs/1000000ull),sMsStrengthN);}if(!done){memcpy(v->pick,rest,sizeof(rest));v->slot=ms_first_empty(v);v->error=1;return 0;}
 ms_review_even(v);return 1;}
static int ms_run_open(MsPick *tourOutput,int tourSize);
static int ms_run(MsPick *tourOutput,int tourSize){extern void Port_ModSelectLookKeep(int);int r;Port_ModSelectLookKeep(1);r=ms_run_open(tourOutput,tourSize);Port_ModSelectLookKeep(0);return r;}
static int ms_run_open(MsPick *tourOutput,int tourSize){
 memset(sMsStrength,0,sizeof(sMsStrength)); /* (a setting may have changed) */
 sMsTourOutput=tourOutput;sMsTourSize=tourSize;
 MsView v;int i,ret=0,viewer=0,last=-1,lastCost=-1,settle=0,old=-1,oldCost=-1,quitting=0;
 int frameCursor,framePhase,frameCost,frameSlot;
 unsigned pressed,repeat;Pad *pad;int cursors[4]={0},costumes[4]={0};
 Port_ModSelectClear();memset(&v,0,sizeof(v));v.active=1;v.mode=Port_ModesFight();v.player_count=Port_ModSelectPlayerCount();
 /* TeamSel can arrive here with the menu's loader freeze bit still set. That bit is a gate for the
    stock menu update, not for this self-contained loop: holding it would draw the new select while
    ignoring every button until the screen is abandoned. The draft owns its loader (Job_Run below). */
 gProgress->flags&=~MPROG_FREEZE;
 {int fixed=sMsTourOutput?-1:ms_story_fixed(&v);if(fixed>=0)return fixed;}
 v.a=MS_Size(ms_team_get(&v,"mod_team_a",-1,5));if(sMsTourOutput)v.mode=4;
 if(!ms_catalog(&v,1))return 0;
 sg_begin(&v);
 if(getenv("BT3_FUSION_DUMP")){int d,r;extern const char *Port_CharaName(int);
  for(d=0;d<v.roster_count;d++)if(v.roster[d]>=0){v.cursor=d;ms_fusions(&v);for(r=0;r<v.fus_count;r++){const MsFusion *f=&v.fus[r];
   fprintf(stderr,"bt3: fusion book: %d %s [%s, 0x%x] + %d %s [0x%x] seq %d -> %d %s T%d\n",v.fus_chara,Port_CharaName(v.fus_chara),Port_CharaName(f->from),f->mine,f->with,Port_CharaName(f->with),f->his,f->seq,f->result,Port_CharaName(f->result),f->outfit+1);}}
  v.cursor=0;fprintf(stderr,"bt3: fusion book: end\n");}
 {extern int Port_AutoBattleOn(void);
  if(!sMsTourOutput&&Port_AutoBattleOn()&&!Port_ScenarioActive()&&Port_ModesFight()!=3){
   if(getenv("BT3_TOWER_TEST")){ /* round 180 (the tests): the climb by itself, both sides the CPU's */
    extern void Port_AutoBattleBegin(const char*);char l[80];
    if(tw_mode()==3){extern int Port_ModesChoosePlayers(int,int);int t;
     v.mode=2;v.total=4;v.a=1;v.team_count=2;for(t=0;t<4;t++){memset(&v.pick[t],0,sizeof(v.pick[t]));v.pick[t].team=t;v.pick[t].pad=-1;v.pick[t].chara=-1;}
     if(!ms_auto_pick(&v,0)||!rr_fill(&v)||!ms_commit_draft(&v))return 0;Port_AutoBattleBegin("royal rumble");return 1;}
    if(!sTw.on){memset(&v.pick[0],0,sizeof(v.pick[0]));v.mode=1;v.total=v.a=1;v.team_count=2;v.pick[0].pad=-1;if(!ms_auto_pick(&v,0)||!tw_start(&v))return 0;}
    else if(!tw_fill(&v))return 0;
    if(!ms_commit_draft(&v))return 0;
    snprintf(l,sizeof(l),"torre, piso %d, %d contra %d",sTw.floor,sTw.mine,v.total-sTw.mine);tw_announce();Port_AutoBattleBegin(l);return 1;
   }
   int k;for(k=0;k<5;k++)if(ms_auto_draft(&v))return 1;
   fprintf(stderr,"bt3: auto battle: no valid draft\n");return 0;
  }}
 Port_ModSelectTrace(0,v.mode,v.roster_count);
 {int p;for(p=0;p<4;p++){int team=p&1;if(Port_CoopActive()){int t,m;for(t=0;t<2;t++)for(m=0;m<10;m++)if(Port_CoopMemberPad(t,m)==p)team=t;}v.human_team[p]=team;}}
 if(sMsTourOutput){if(!ms_tour_init(&v))return 0;if(Port_TagTourConfig(2)==4&&(!ms_yamcha_catalog(&v)||!ms_yamcha_draw(&v)))return 0;Port_ModSelectPublish(&v);}
 else{
 {int n=ms_team_get(&v,"ffa_fighters",-1,10);n=n<2?2:n>10?10:n;ms_layout(&v,v.mode==2?(n+1)/2:v.a,v.mode==2?n/2:ms_team_get(&v,"mod_team_b",-1,5));}Port_ModSelectPublish(&v);
 v.tower=tw_allowed(&v)||(tw_mode()&&!Port_ScenarioActive()&&!Port_StoryActive())?tw_mode():0;
 if(v.tower==3){int n=tw_opt(3,MO_STAGE);ms_layout(&v,n/2,n/2);} /* round 209: how many at once */
 else if(v.tower){int z[2];z[0]=Port_Setting("tower_team",Port_Setting("mod_team_a",3));z[0]=z[0]<1?1:z[0]>5?5:z[0];z[1]=1;MS_Layout(&v,z,2);{int p;for(p=0;p<4;p++)v.human_team[p]=0;}if(!ms_owners(&v))v.error=1;} /* his team; the rivals are the tower's business */
 else if(v.mode!=2&&!Port_ScenarioActive()){int n=ms_team_get(&v,"mod_team_count",-1,2),sizes[10],p;if(n>=2&&n<=10){for(p=0;p<n;p++)sizes[p]=ms_team_get(&v,"mod_team_size",p,p==0?v.a:p==1?v.total-v.a:1);if(MS_Layout(&v,sizes,n)){for(p=0;p<4;p++){int t=ms_team_get(&v,"mod_human_team",p,v.human_team[p]);v.human_team[p]=t>=0&&t<n?t:0;}if(!ms_owners(&v))v.error=1;}}}

 if(Port_ScenarioActive()){int fixed=Port_ScenarioDraft(&v);if(fixed==2)ms_review(&v);Port_ModSelectPublish(&v);}
 }
 if(sTw.on){if(tw_allowed(&v)&&tw_fill(&v)){ms_review_even(&v);if(tw_cpu())v.countdown=120;Port_ModSelectPublish(&v);}else sTw.on=0;} /* round 180: the next floor */
 if(!sTw.on&&v.tower&&getenv("BT3_TOWER_CPU")){v.phase=1;if(ms_tower_fill(&v,NULL,NULL))v.countdown=90;} /* (the tests) */
 /* Private acceptance probe: locate an existing catalog slot and use the real
    form filter. Never add a missing fighter or override portraits/power here. */
 {const char *probe=getenv("BT3_SELECT_PROBE");if(probe){
  int wanted=atoi(probe),root=Port_Beta8SelectFormOwner(wanted),found=-1,j;
  if(root<0)root=wanted;
  for(j=0;j<v.roster_count;j++)if(v.roster[j]==root){found=j;break;}
  if(found<0){fprintf(stderr,"bt3: select probe missing catalog id%d owner%d\n",wanted,root);return 0;}
  v.cursor=cursors[0]=found;v.slot=0;v.phase=1;
  if(wanted!=root){
   {const char *o=getenv("BT3_SELECT_PROBE_OUTFIT");v.costume=o?atoi(o):0;}ms_refresh_forms(&v,root,v.costume,wanted);
   if(!v.form_count||v.forms[v.form_cursor]!=wanted){fprintf(stderr,"bt3: select probe missing form%d owner%d\n",wanted,root);return 0;}
   v.phase=2;
  }
  if(getenv("BT3_SELECT_FUSIONS")){ms_fusions(&v);v.fus_open=1;}
  {const char *q=getenv("BT3_SELECT_FIND");if(q){Pad none;memset(&none,0,sizeof(none));ms_finder_input(&v,&none,1);snprintf(v.find_text,sizeof(v.find_text),"%s",q);fd_search(&v);v.find_list=1;fprintf(stderr,"bt3: finder: %d indexed, %d for %s, first %d\n",sFdCount,v.find_count,q,v.find_count?v.find_chara[0]:-1);}}
  if(getenv("BT3_SELECT_TEAMS")){Pad none;memset(&none,0,sizeof(none));v.phase=1;ms_finder_input(&v,&none,2);fprintf(stderr,"bt3: saved teams: %d\n",v.team_saved);}
  fprintf(stderr,"bt3: select probe existing catalog id%d owner%d index%d forms%d\n",wanted,root,found,v.form_count);
 }}
 {const char *q=getenv("BT3_SAGA_PROBE");if(q){int g=atoi(q);v.phase=1;v.slot=0;v.form_count=0;if(g<0)v.sagaMenu=1;else sg_open(&v,g,cursors,costumes);cursors[0]=v.cursor; /* (the tests) */
  for(g=0;g<SG_COUNT;g++)fprintf(stderr,"bt3: saga %d: %d\n",g,v.sagaCount[g]);}}
 /* Init owns the viewer's jobs/resources only until the draft ends. No battle is running. */
 Port_ChrViewTournament(v.mode==4?Port_TagTourConfig(2)+1:0);ChrView_Init();if(!File_IsPartitionLoaded(2)){File_LoadPartitionNw(2);File_WaitPartition(2);}Bgm_Play(v.mode==4?TT_ThemeMusic(Port_TagTourConfig(2)):PORT_BGM_FILE(Port_ModSelectMusic()));viewer=1;Port_ModSelectTrace(1,0,0);OrbitCam_SetPadLocked(1);Port_MenuScene3D(1);
 ColorFade_StartIn(0,0,0,0x14);
 for(;;){
  i=(v.potara_draft||v.fus_open||v.find_open||v.team_open||v.sagaMenu)?v.pad:(v.phase==1||v.phase==2)?ms_owner(&v):0;
  if(i!=v.pad){cursors[v.pad]=v.cursor;costumes[v.pad]=v.costume;v.cursor=cursors[i];v.costume=costumes[i];}
  v.pad=i;PortInput_KeyboardContext(1u<<v.pad);
  Gfx_BeginFrame();Pad_Update();Snd_Update();ColorFade_Update();
  if(v.phase==1&&!v.potara_draft&&!v.fus_open&&!v.find_open&&!v.team_open&&!v.sagaMenu){
   int p;for(p=0;p<v.player_count;p++)if(p!=v.pad&&PortInput_PlayerAvailable(p)){
    Pad *other=Port_Pad(p);int slot=ms_slot_for_pad(&v,p);
    if(slot>=0&&(other->pressed||other->repeat)){
     cursors[v.pad]=v.cursor;costumes[v.pad]=v.costume;
     v.pad=p;v.slot=slot;v.cursor=cursors[p];v.costume=costumes[p];ms_focus_last(&v);break;
    }
   }
  }
  frameCursor=v.cursor;framePhase=v.phase;frameCost=v.costume;frameSlot=v.slot;
  pad=Port_Pad(v.pad);
  pressed=pad->pressed;repeat=pad->repeat;
 if(v.phase!=1)v.sagaMenu=0;
  else if(v.saga&&!v.sagaMenu&&(((pad->held&PAD_L3)&&(pressed&(PAD_SQUARE|PAD_TRIANGLE)))||(pressed&PAD_START)))sg_all(&v,cursors,costumes); /* round 199: the finder, the saved teams and the fusions see everybody */
  if(!v.sagaMenu&&(ms_finder_input(&v,pad,0)||ms_fusions_input(&v,pad)||(!(v.phase==1&&(pad->held&PAD_L3)&&(pressed&PAD_L2))&&ms_potara_input(&v,pad)))){
   pressed=repeat=0;
   Port_ModSelectTakeMouse();
   goto ms_publish;
  }
  if((pressed&PAD_SELECT)&&!Port_ScenarioActive()){extern void Port_ModSelectBattleConfig(void);Port_ModSelectBattleConfig();pressed=repeat=0;}
  if(v.phase!=1&&v.phase!=3)Port_ModSelectTakeMouse(); /* keep review-button clicks */
  /* Do not inherit the stock menu's freeze gate: input and the draft state machine must continue
     while the model viewer or the native menu resources are loading. */
  {
   if(pressed&PAD_CIRCLE){Snd_PlaySe(1,2);quitting=1;goto ms_end_frame;}
   if(v.phase==0){
    if(v.mode!=2){int rows=1+MS_Teams(&v)+Port_ModSelectPlayerCount();
     if(repeat&(PAD_UP|PAD_LSTICK_UP))v.cursor=MS_Move(v.cursor,-1,rows);
     else if(repeat&(PAD_DOWN|PAD_LSTICK_DOWN))v.cursor=MS_Move(v.cursor,1,rows);
     if(repeat&(PAD_LEFT|PAD_LSTICK_LEFT|PAD_RIGHT|PAD_LSTICK_RIGHT)){
      int delta=repeat&(PAD_RIGHT|PAD_LSTICK_RIGHT)?1:-1,n=MS_Teams(&v);
      if(v.cursor>n){int p=v.cursor-n-1;v.human_team[p]=MS_Move(v.human_team[p],delta,n);}
      else if(v.tower){int z[2];z[0]=MS_Count(&v,0)+delta;z[1]=1;if(v.cursor!=1||z[0]<1||z[0]>5)Snd_PlaySe(1,7);else MS_Layout(&v,z,2);}
      else MS_Edit(&v,v.cursor,delta);
      if(!ms_owners(&v))v.error=1;else v.error=0;
     }
    }
    if(pressed&PAD_CROSS){if(ms_owners(&v)){int at;for(at=0;at<v.total;at++){v.pick[at].chara=-1;v.pick[at].costume=0;memset(v.pick[at].items,0,sizeof(v.pick[at].items));}v.slot=0;v.phase=1;v.cursor=0;v.error=0;memset(v.autofill,0,sizeof(v.autofill));if(v.tower){if(v.tower!=3)Port_SettingSave("tower_team",v.a);}else if(v.mode==2)ms_team_put(&v,"ffa_fighters",-1,v.total);else{int t;ms_team_put(&v,"mod_team_a",-1,v.a);ms_team_put(&v,"mod_team_b",-1,MS_Count(&v,1));ms_team_put(&v,"mod_team_count",-1,MS_Teams(&v));for(t=0;t<MS_Teams(&v);t++)ms_team_put(&v,"mod_team_size",t,MS_Count(&v,t));for(t=0;t<4;t++)ms_team_put(&v,"mod_human_team",t,v.human_team[t]);}Port_SettingsWrite();}else v.error=1;}
    if(pressed&PAD_TRIANGLE){quitting=1;goto ms_end_frame;}
  }else if(v.phase==3){
   int click=Port_ModSelectTakeMouse();
   if(v.mode==4&&Port_TagTourConfig(2)==4){if(pressed&PAD_SQUARE){if(!ms_yamcha_draw(&v))v.error=1;goto ms_publish;}if((pressed&PAD_TRIANGLE)||click==-2){quitting=1;goto ms_end_frame;}}
   if(v.countdown>0&&pressed)v.countdown=(pressed&(PAD_CROSS|PAD_TRIANGLE))?v.countdown:0; /* (any other button: he wants to look) */
   if(v.countdown>0&&--v.countdown==0)pressed|=PAD_CROSS; /* round 210: nobody plays: on by itself */
   if(ms_review_input(&v,pressed,repeat))goto ms_publish;
   if((pressed&PAD_TRIANGLE)||click==-2){
    if(sTw.on){quitting=1;goto ms_end_frame;}
    if(v.tower==3){int t;for(t=0;t<v.total;t++)v.pick[t].chara=-1;v.slot=0;v.phase=1;v.cursor=0;v.costume=0;goto ms_publish;}
    if(Port_ScenarioActive()){quitting=1;goto ms_end_frame;}
    if(v.mode==4&&v.total<sMsTourSize){v.slot=v.total;v.total=v.a=sMsTourSize;}
    else{v.slot=v.total-1;v.pick[v.slot].chara=-1;}
    v.phase=1;v.cursor=0;v.costume=0;
   }else if((pressed&PAD_CROSS)||click==-1){if(ms_commit_draft(&v)){ret=1;quitting=1;goto ms_end_frame;}v.error=1;}
  }else if(v.phase==2){
   int delta=0;
   if(repeat&(PAD_LEFT|PAD_LSTICK_LEFT))delta=-1;
   else if(repeat&(PAD_RIGHT|PAD_LSTICK_RIGHT))delta=1;
   else if(repeat&(PAD_UP|PAD_LSTICK_UP))delta=-MS_FORM_COLS(v.form_count);
   else if(repeat&(PAD_DOWN|PAD_LSTICK_DOWN))delta=MS_FORM_COLS(v.form_count);
   if(delta){int prev=v.forms[v.form_cursor],c=v.costume;v.form_cursor=MS_Move(v.form_cursor,delta,v.form_count);c=ms_form_costume(prev,c,v.forms[v.form_cursor]);v.costume=c;}
   if(pressed&(PAD_L2|PAD_R2)){
    int root=v.forms[v.form_cursor],c=ms_next_costume(root,v.costume,pressed&PAD_R2?1:-1);if(c>=0&&Port_ModSelectCostumeOk(root,c)){v.costume=c;ms_refresh_forms(&v,root,c,root);}
   }
   if(pressed&PAD_TRIANGLE){v.phase=1;v.form_count=0;v.costume=0;}
   else if(pressed&PAD_CROSS){
    if(ms_taken(&v,v.forms[v.form_cursor])){v.error=2;goto ms_publish;}
    ms_accept(&v,v.forms[v.form_cursor],v.costume);
    if(v.slot<0)ms_review_even(&v);
    else v.phase=1;
   }
  }else{
    int delta=0,mouse=Port_ModSelectTakeMouse();
    if(mouse==-10||mouse==-11)sg_all(&v,cursors,costumes);
    else if(sg_input(&v,pressed,repeat,pad->held,mouse,cursors,costumes))goto ms_publish;
    if(mouse==-10||mouse==-11){if(ms_finder_input(&v,pad,mouse==-10?1:2))pressed=repeat=0;goto ms_publish;}
    if(mouse>0&&mouse<=v.roster_count){v.cursor=mouse-1;v.costume=0;}
    if(repeat&(PAD_LEFT|PAD_LSTICK_LEFT))delta=-1;
    else if(repeat&(PAD_RIGHT|PAD_LSTICK_RIGHT))delta=1;
    else if(repeat&(PAD_UP|PAD_LSTICK_UP))delta=-MS_COLS;
    else if(repeat&(PAD_DOWN|PAD_LSTICK_DOWN))delta=MS_COLS;
    if(delta){v.cursor=MS_Move(v.cursor,delta,v.roster_count);v.costume=0;v.error=0;}
    if(mouse==-3||((pad->held&PAD_L3)&&(pressed&PAD_CROSS))){
     ms_favorite(v.roster[v.cursor],1);
     pressed&=~PAD_CROSS;
    }
    if(mouse==-12||((pad->held&PAD_L3)&&(pressed&PAD_L2))){ /* round 199: the one under the cursor, as a dummy to practise on */
     int slot=v.slot,id=v.roster[v.cursor];
     if(slot<0||v.mode<1||v.mode>3||Port_ScenarioActive()||tw_allowed(&v)||v.pick[slot].pad>=0){v.error=1;goto ms_publish;}
     if(id<0)id=ms_random(&v);
     if(id<0){v.error=2;goto ms_publish;}
     ms_accept(&v,id,v.roster[v.cursor]<0?0:v.costume);if(!v.error)v.dummy[slot]=1;
     if(v.slot<0)ms_review_even(&v);
     goto ms_publish;
    }
    if(mouse==-4||((pad->held&PAD_L3)&&(pressed&(PAD_L1|PAD_R1)))){
     const int dir=(pressed&PAD_L1)?-1:1;
     for(int i=1;i<v.roster_count;i++){
      int next=MS_Move(v.cursor,dir*i,v.roster_count);
      if(ms_favorite(v.roster[next],0)){v.cursor=next;v.costume=0;break;}
     }
    }else if(pressed&(PAD_L1|PAD_R1)){
     v.cursor=MS_Move(v.cursor,pressed&PAD_R1?MS_PAGE:-MS_PAGE,v.roster_count);v.costume=0;
    }
    if(v.roster[v.cursor]>=0&&(pressed&(PAD_L2|PAD_R2))){
     int count=1,c=ms_next_costume(v.roster[v.cursor],v.costume,pressed&PAD_R2?1:-1);
     if(count>0&&Port_ModSelectCostumeOk(v.roster[v.cursor],c))v.costume=c;
    }
    if(pressed&PAD_TRIANGLE){if(v.slot>0){v.slot--;v.pick[v.slot].chara=-1;}else {if(v.mode==4||Port_ScenarioActive()){quitting=1;goto ms_end_frame;}v.phase=0;v.cursor=0;}}
    else if(v.mode==4&&v.slot>=1&&(pressed&PAD_START)){v.total=v.slot;v.a=v.slot;ms_review(&v);}
    else if(pressed&PAD_SQUARE){if(v.tower)ms_tower_fill(&v,cursors,costumes);else if(sMsFillSaga=v.saga,ms_complete(&v)){sg_all(&v,cursors,costumes);ms_review_even(&v);}else v.error=1;}
    else if(pressed&PAD_CROSS){
     if(ms_taken(&v,v.roster[v.cursor])){v.error=2;goto ms_publish;}
     if(v.roster[v.cursor]<0){int random=ms_random(&v);if(random<0){v.error=2;goto ms_publish;}ms_accept(&v,random,0);if(v.slot<0)ms_review_even(&v);goto ms_publish;}
     /* Never offer a form whose model is missing. Same filter as the costume refresh (incl. 291 reel). */
     ms_refresh_forms(&v,v.roster[v.cursor],v.costume,v.roster[v.cursor]);
     if(v.form_count>0){
      MsLastPick *last=ms_last_pick(&v,v.slot);
      v.form_cursor=0;v.phase=2;
      if(last&&last->valid)for(i=0;i<v.form_count;++i)if(v.forms[i]==last->chara){v.form_cursor=i;break;}
     }
     else{
      ms_accept(&v,v.roster[v.cursor],v.costume);
      if(v.slot<0)ms_review_even(&v);
     }
    }
   }
  }
 ms_publish:
  if(v.phase==1&&v.slot>=0&&!sTw.on&&v.mode==1&&tw_allowed(&v)&&v.pick[v.slot].team!=0){ /* round 180: his team is complete: the rivals are drawn */
   int t,open=0;for(t=0;t<v.total;t++)if(v.pick[t].team==0&&v.pick[t].chara<0)open=1;
   if(!open){sg_all(&v,cursors,costumes);if(tw_mode()!=3&&tw_start(&v))ms_review_even(&v);else v.error=1;}
  }
  if(v.phase==1&&v.slot>=0&&tw_allowed(&v)&&v.mode==2){int t,open=0;for(t=0;t<v.total;t++)if(rr_mine(&v,t)&&v.pick[t].chara<0)open=1; /* round 183 */
   if(!open){sg_all(&v,cursors,costumes);if(rr_fill(&v))ms_review_even(&v);else v.error=1;}}
  if(v.phase==1&&framePhase==0&&Port_Setting("saga_menu",1)){v.sagaMenu=1;v.sagaFocus=v.saga;} /* round 199 */
  if(v.phase==1&&(frameSlot!=v.slot||framePhase==0||framePhase==3)){
   ms_focus_last(&v);
   i=ms_owner(&v);
   cursors[i]=v.cursor;costumes[i]=v.costume;
  }
  ms_disabled(&v);
  if(v.phase==1&&v.sagaMenu)pressed=0;
  if(pressed&PAD_TRIANGLE)Snd_PlaySe(1,2);
  else if(pressed&(PAD_CROSS|PAD_SQUARE))Snd_PlaySe(1,v.error?7:1);
  else if(frameCursor!=v.cursor||frameCost!=v.costume||framePhase!=v.phase||(repeat&&(v.phase==2)))Snd_PlaySe(1,0);
  if(v.phase&&ms_view_chara(&v)>=0&&(pressed&PAD_R3)){ms_cycle_preset(&v,ms_view_chara(&v));Snd_PlaySe(1,0);}
  if(old>=0&&ms_view_chara(&v)!=old)v.preset=0;
  /* Hover debounce and one job at a time: rapid paging cannot churn model loads. */
  i=ms_view_chara(&v);
  if(old!=i||oldCost!=v.costume){old=i;oldCost=v.costume;settle=0;}else settle++;
  Job_Run();v.loading=ChrView_IsLoading();if(ms_probe_list(&last))i=-1;
  if(i>=0&&settle>=8&&!v.loading&&(last!=i||lastCost!=v.costume)){
   Port_ModSelectTrace(2,i,v.costume);ChrView_Show(i,v.costume,0);last=i;lastCost=v.costume;v.loading=1;
  }
  ms_potara_status(&v);
  OrbitCam_SetPadLocked(1);ChrView_Update();Port_ModSelectPublish(&v);
 ms_end_frame:
  if(quitting&&ret)Snd_PlaySe(1,1);
  ColorFade_Draw();Gfx_EndFrame(1);Dma_Flush();File_Stub264D90();
  if(quitting)break;
 }
 if(sTw.on){if(ret)tw_announce();else sTw.on=0;}{extern void Port_RumbleClear(void);if(!ret||v.mode!=2||!tw_allowed(&v))Port_RumbleClear();}
 fd_close(&v);
 if(viewer){ChrView_Hide();ChrView_Term();}
 Port_ChrViewTournament(0);Port_MenuScene3D(0);PortInput_KeyboardContext(0);v.active=0;Port_ModSelectPublish(&v);
 Port_ModSelectTrace(ret?3:4,v.a,v.total-v.a);
 if(!ret)Port_ModSelectClear();
 return ret?(v.mode==4?v.total:ret):0;
}

int Port_ModSelectRun(void){return ms_run(NULL,0);}

int Port_ModSelectTournamentRun(MsPick *out,int count){
 int ret;if(!out||count<1||count>5||!Port_TagTourActive())return 0;
 Port_TagTourDraftStop();
 ret=ms_run(out,count);sMsTourOutput=NULL;sMsTourSize=0;return ret;
}

#include "mod_roster_browser.inc"

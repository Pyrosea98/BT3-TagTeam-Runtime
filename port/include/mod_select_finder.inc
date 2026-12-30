/* Round 169: the finder of the select (L3 + square) and the saved teams (L3 + triangle). Both ideas come from
   PRODIGYBT3's Tenkaichi3-PAL-Online (AGPL-3.0: roster_search.c, roster_teams.c); written anew for this select,
   its forms, its costumes and its teams of any size. Included by mod_select_game.inc. No floats, no string.h. */
extern void PortTbo_TextMode(int);extern int PortTbo_TextRead(void);
extern const char *Port_CharaName(int);
extern const char *Port_Beta8CostumeLabel(int,int,int);
#define FD_INDEX 3072
#define FD_KEYS "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789 <" /* MS_KEYS_X across; < rubs out */
static struct {short cell,chara,costume;char name[52];} sFd[FD_INDEX];
static int sFdCount,sFdRoster;
/* Capitals without accents: A-Z, 0-9 and single spaces. */
static void fd_fold(const char *s,char *out,int max){
 int n=0,gap=0;const unsigned char *p=(const unsigned char*)s;
 for(;p&&*p&&n<max-1;p++){
  int c=*p;
  if(c==0xC3&&p[1]){c=*++p;c|=0x20; /* U+00C0..U+00FF: the small one of the pair */
   c=c>=0xA0&&c<=0xA5?'A':c==0xA7?'C':c>=0xA8&&c<=0xAB?'E':c>=0xAC&&c<=0xAF?'I':c==0xB1?'N':c>=0xB2&&c<=0xB6?'O':c>=0xB9&&c<=0xBC?'U':' ';}
  else if(c>=0x80)c=' ';
  else if(c>='a'&&c<='z')c-=32;
  if((c>='A'&&c<='Z')||(c>='0'&&c<='9')){if(gap&&n&&n<max-2)out[n++]=' ';gap=0;out[n++]=(char)c;}
  else if(c!='\''&&c!='.')gap=1;
 }
 out[n]=0;
}
/* 0 no; else the lower the better: the start of the name, the start of a word, inside a word. */
static int fd_word(const char *name,const char *w,int len){
 int at,i,ok,best=0;
 for(at=0;name[at];at++){
  for(ok=1,i=0;i<len;i++)if(name[at+i]!=w[i]){ok=0;break;}
  if(ok){int r=at==0?1:name[at-1]==' '?2:3;if(!best||r<best)best=r;}
 }
 return best;
}
/* What goes by several names: this roster mixes the English, the Spanish and the Japanese ones. A word typed finds
   whatever answers to any name of its group, from three letters on. */
static const char *const kFdAlias[][6]={{"ANDROID","ANDROIDE","NUMERO"},{"KRILLIN","KRILIN","KURIRIN"},{"FREEZER","FRIEZA","FREEZA"},{"BUU","BOO"},{"CELL","CELULA"},
 {"TENSHINHAN","TIEN","TEN SHIN HAN"},{"ROSHI","MUTENROSHI","MUTEN","KAMESENNIN","DUENDE TORTUGA"},{"CHAOZ","CHIAOTZU","CHAOS"},{"DABURA","DABRA"},{"SATAN","HERCULE"},{"PICCOLO","PICOLO"},
 {"SSJ2","SUPER SAIYAN 2","SUPER SAIYAJIN 2"},{"SSJ3","SUPER SAIYAN 3","SUPER SAIYAJIN 3"},{"SSJ4","SUPER SAIYAN 4","SUPER SAIYAJIN 4"},{"SSJ","SUPER SAIYAN","SUPER SAIYAJIN"},{"SAIYAN","SAIYAJIN"},
 {"BLUE","SSGSS","SSB","AZUL"},{"GOLDEN","DORADO","DORADA"},{"BLACK","NEGRO"},{"KID","PEQUENO","NINO","JOVEN"},{"OZARU","OOZARU","GREAT APE"},{"GOD","DIOS"},
 {"ULTRA INSTINCT","ULTRA INSTINTO","ULTRAINSTINTO","MIGATTE"},{"FUTURE","FUTURO"},{"LEGENDARY","LEGENDARIO"},{"FUSION","FUSIONADO"}};
/* Every word typed must be there, as it is or by another of its names. */
static int fd_match(const char *name,const char *want){
 int worst=1,k,i,q;
 while(*want){
  int len=0,best;
  while(want[len]&&want[len]!=' ')len++;
  best=fd_word(name,want,len);
  for(k=0;!best&&len>=3&&k<(int)(sizeof(kFdAlias)/sizeof(kFdAlias[0]));k++){
   int mine=0;
   for(q=0;q<6&&kFdAlias[k][q]&&!mine;q++){for(i=0;i<len&&kFdAlias[k][q][i]==want[i];i++){}mine=i==len;}
   for(q=0;mine&&!best&&q<6&&kFdAlias[k][q];q++){int n=0;while(kFdAlias[k][q][n])n++;best=fd_word(name,kFdAlias[k][q],n);}
  }
  if(!best&&len==3&&(want[0]=='C'||want[0]=='A'||want[0]=='N')&&want[1]=='1'&&want[2]>='0'&&want[2]<='9')best=fd_word(name,want+1,2); /* C18, A17 */
  if(!best)return 0;
  if(best>worst)worst=best;
  want+=len;while(*want==' ')want++;
 }
 return worst;
}
static void fd_add(int cell,int chara,int costume,const char *name){
 if(sFdCount>=FD_INDEX||!name||!*name)return;
 sFd[sFdCount].cell=(short)cell;sFd[sFdCount].chara=(short)chara;sFd[sFdCount].costume=(short)costume;
 fd_fold(name,sFd[sFdCount].name,sizeof(sFd[0].name));
 if(sFd[sFdCount].name[0])sFdCount++;
}
static void fd_index(MsView *v){
 static unsigned char seen[MS_CHARACTERS];int i,j,c,n,all[MS_FORMS];
 if(sFdCount&&sFdRoster==v->roster_count)return;
 sFdCount=0;sFdRoster=v->roster_count;memset(seen,0,sizeof(seen));
 for(i=0;i<v->roster_count;i++){c=v->roster[i];if(c<0||c>=MS_CHARACTERS)continue;seen[c]=1;fd_add(i,c,0,Port_CharaName(c));
  /* a costume that goes by another name */
  for(j=1;j<8;j++){const char *label=Port_Beta8CostumeLabel(c,j,1);if(label&&*label&&Port_Beta8CostumeSelectable(c,j))fd_add(i,c,j,label);}}
 for(i=0;i<v->roster_count;i++){if(v->roster[i]<0)continue;
  n=Port_Beta8FormList(v->roster[i],all,MS_FORMS);
  if(!n){n=sMsCatalog[i].formCount;if(n>(int)(sizeof(sMsCatalog[0].form)/sizeof(sMsCatalog[0].form[0])))n=(int)(sizeof(sMsCatalog[0].form)/sizeof(sMsCatalog[0].form[0]));for(j=0;j<n;j++)all[j]=sMsCatalog[i].form[j];}
  for(j=0;j<n;j++){c=all[j];if(c<0||c>=MS_CHARACTERS||seen[c]||!Port_WishCharaOpen(c))continue;seen[c]=1;fd_add(i,c,0,Port_CharaName(c));}
 }
}
static void fd_search(MsView *v){
 char want[MS_TEXT];int i,rank,n=0;
 fd_fold(v->find_text,want,sizeof(want));
 for(rank=1;rank<=3&&n<MS_FOUND;rank++)for(i=0;i<sFdCount&&n<MS_FOUND;i++)
  if((want[0]?fd_match(sFd[i].name,want):1)==rank){v->find_code[n]=i;v->find_chara[n]=sFd[i].chara;v->find_costume[n]=sFd[i].costume;n++;}
 v->find_count=n;v->find_pick=0;
}
/* What the keyboard or the keypad writes. 1: a letter came in. */
static int fd_type(char *text,int max,int c){
 int n=0;while(text[n])n++;
 if(c=='<'||c==8){if(n)text[n-1]=0;return n>0;}
 if(c<32||c>126||n>=max-1||(c==' '&&!n))return 0;
 text[n]=(char)c;text[n+1]=0;return 1;
}
static int fd_keypad(MsView *v,const Pad *pad,char *text,int max,int down){ /* the letters on the screen; 2: left them downwards */
 int rows=((int)sizeof(FD_KEYS)-1+MS_KEYS_X-1)/MS_KEYS_X,last=(int)sizeof(FD_KEYS)-2,at;
 if(pad->repeat&(PAD_LEFT|PAD_LSTICK_LEFT))v->key_x=(v->key_x+MS_KEYS_X-1)%MS_KEYS_X;
 else if(pad->repeat&(PAD_RIGHT|PAD_LSTICK_RIGHT))v->key_x=(v->key_x+1)%MS_KEYS_X;
 else if((pad->repeat&(PAD_UP|PAD_LSTICK_UP))&&v->key_y>0)v->key_y--;
 else if(pad->repeat&(PAD_DOWN|PAD_LSTICK_DOWN)){if(v->key_y<rows-1)v->key_y++;else if(down)return 2;}
 at=v->key_y*MS_KEYS_X+v->key_x;if(at>last){at=last;v->key_x=last%MS_KEYS_X;}
 if(pad->pressed&PAD_CROSS)return fd_type(text,max,FD_KEYS[at]);
 if(pad->repeat&PAD_SQUARE)return fd_type(text,max,8);
 return 0;
}
static void fd_close(MsView *v){v->find_open=v->team_open=v->team_naming=0;PortTbo_TextMode(0);}
static void fd_take(MsView *v){ /* to the cell, and to the form if it is one */
 int e,c,k,found=0;
 if(v->find_pick>=v->find_count){v->error=3;return;}
 e=v->find_code[v->find_pick];c=sFd[e].chara;fd_close(v);
 v->cursor=sFd[e].cell;v->costume=0;v->form_count=0;v->phase=1;v->error=0;
 if(c==v->roster[v->cursor]){v->costume=Port_ModSelectCostumeOk(c,sFd[e].costume)?sFd[e].costume:0;return;}
 for(k=0;k<8&&!found;k++)if(Port_ModSelectCostumeOk(c,k)){
  ms_refresh_forms(v,c,k,c);
  if(v->form_count&&v->forms[v->form_cursor]==c){v->costume=k;v->phase=2;found=1;}
 }
 if(!found)v->form_count=0; /* (its base stays under the cursor) */
}

/* ---- the saved teams: bt3_teams.txt, next to the game; one line each: name|fighter costume 8 items|... */
static void tm_load(MsView *v){
 static char line[1024];FILE *f=fopen("bt3_teams.txt","r");int k,n;
 v->team_saved=0;if(!f)return;
 while(v->team_saved<MS_TEAMS&&fgets(line,sizeof(line),f)){
  MsTeam *t=&v->teams[v->team_saved];char *p=line;
  memset(t,0,sizeof(*t));
  for(n=0;*p&&*p!='|'&&*p!='\n';p++)if(n<MS_TEXT-1&&(unsigned char)*p>=32)t->name[n++]=*p;
  while(*p=='|'&&t->n<MS_UI_MAX){
   int x[10];char *end;
   for(p++,k=0;k<10;k++){x[k]=(int)strtol(p,&end,10);if(end==p)break;p=end;}
   if(k<10||x[0]<0||x[0]>=MS_CHARACTERS||x[1]<0||x[1]>7)break;
   t->chara[t->n]=x[0];t->costume[t->n]=x[1];for(k=0;k<8;k++)t->items[t->n][k]=x[k+2]&0xFFFF;t->n++;
  }
  if(t->n)v->team_saved++;
 }
 fclose(f);
}
static int tm_store(const MsView *v){ /* whole, beside, and then in its place: a cut never leaves half a file */
 FILE *f=fopen("bt3_teams.new","w");int i,j,k,bad;
 if(!f)return 0;
 for(i=0;i<v->team_saved;i++){const MsTeam *t=&v->teams[i];
  fprintf(f,"%s",t->name);
  for(j=0;j<t->n;j++){fprintf(f,"|%d %d",t->chara[j],t->costume[j]);for(k=0;k<8;k++)fprintf(f," %d",t->items[j][k]);}
  fprintf(f,"\n");}
 bad=ferror(f);if(fclose(f)||bad)return 0;
 remove("bt3_teams.old");rename("bt3_teams.txt","bt3_teams.old");
 if(rename("bt3_teams.new","bt3_teams.txt")){rename("bt3_teams.old","bt3_teams.txt");return 0;}
 return 1;
}
static int tm_filled(const MsView *v,int side){int i,n=0;for(i=0;i<v->total;i++)if(MS_Side(v,i)==side&&v->pick[i].chara>=0)n++;return n;}
static void tm_name(MsTeam *t){ /* "GOKU VEGETA GOHAN": the first word of each, while they fit */
 int i,n=0;char one[52];
 for(i=0;i<t->n;i++){int k=0,len=0;fd_fold(Port_CharaName(t->chara[i]),one,sizeof(one));
  while(one[len]&&one[len]!=' ')len++;
  if(!len||n+len+1>=MS_TEXT)break;
  if(n)t->name[n++]=' ';
  while(k<len)t->name[n++]=one[k++];
 }
 t->name[n]=0;if(!n)snprintf(t->name,sizeof(t->name),"EQUIPO");
}
static int tm_save(MsView *v){
 MsTeam *t;int i,k;
 if(v->team_saved>=MS_TEAMS||!tm_filled(v,v->team_side))return 0;
 t=&v->teams[v->team_saved];memset(t,0,sizeof(*t));
 for(i=0;i<v->total&&t->n<MS_UI_MAX;i++)if(MS_Side(v,i)==v->team_side&&v->pick[i].chara>=0){
  t->chara[t->n]=v->pick[i].chara;t->costume[t->n]=v->pick[i].costume;for(k=0;k<8;k++)t->items[t->n][k]=v->pick[i].items[k];t->n++;}
 tm_name(t);v->team_saved++;
 if(!tm_store(v)){v->team_saved--;return 0;}
 return 1;
}
/* Into the side's places, in order; what does not fit is left out, what is missing is left to choose. */
static int tm_use(MsView *v,const MsTeam *t){
 int i,k,at=0,put=0,first=-1;
 for(i=0;i<v->total;i++)if(MS_Side(v,i)==v->team_side){
  while(at<t->n&&(!Port_WishCharaOpen(t->chara[at])||!Port_ModSelectCostumeOk(t->chara[at],t->costume[at])))at++;
  if(at>=t->n)break;
  if(first<0)first=i;
  v->pick[i].chara=t->chara[at];v->pick[i].costume=t->costume[at];for(k=0;k<8;k++)v->pick[i].items[k]=t->items[at][k];
  at++;put++;
 }
 if(!put)return 0;
 v->error=0;v->costume=0;v->form_count=0;v->preset=0;v->slot=ms_first_empty(v);
 if(v->slot<0)ms_review(v);else{if(v->phase!=1)v->cursor=0;v->phase=1;}
 return 1;
}
static int tm_input(MsView *v,const Pad *pad,int key,int mouse){
 int rows=v->team_saved+1,sides=v->mode==4?1:MS_Teams(v),i;
 if(v->team_naming){
  char *name=v->teams[v->team_cursor-1].name;
  if(key==13||(pad->pressed&PAD_START)){if(!name[0])tm_name(&v->teams[v->team_cursor-1]);if(!tm_store(v))v->error=4;v->team_naming=0;PortTbo_TextMode(0);Snd_PlaySe(1,1);}
  else if(key==27||(pad->pressed&(PAD_TRIANGLE|PAD_CIRCLE))){int c=v->team_cursor;tm_load(v);v->team_cursor=c>v->team_saved?v->team_saved:c;v->team_naming=0;PortTbo_TextMode(0);Snd_PlaySe(1,2);}
  else if(key)fd_type(name,MS_TEXT,key=='|'?' ':key);
  else if(fd_keypad(v,pad,name,MS_TEXT,0)||pad->repeat)Snd_PlaySe(1,0);
  return 1;
 }
 if(pad->pressed&(PAD_TRIANGLE|PAD_CIRCLE)){if(v->team_sure){v->team_sure=0;}else fd_close(v);Snd_PlaySe(1,2);return 1;}
 if(mouse>=MS_CLICK_ROW&&mouse<MS_CLICK_ROW+rows){i=mouse-MS_CLICK_ROW;if(i!=v->team_cursor){v->team_cursor=i;v->team_sure=0;Snd_PlaySe(1,0);return 1;}}
 else mouse=0;
 if(pad->repeat&(PAD_UP|PAD_LSTICK_UP)){v->team_cursor=MS_Move(v->team_cursor,-1,rows);v->team_sure=0;Snd_PlaySe(1,0);}
 else if(pad->repeat&(PAD_DOWN|PAD_LSTICK_DOWN)){v->team_cursor=MS_Move(v->team_cursor,1,rows);v->team_sure=0;Snd_PlaySe(1,0);}
 else if((pad->pressed&(PAD_L1|PAD_R1))&&sides>1){v->team_side=(v->team_side+(pad->pressed&PAD_R1?1:sides-1))%sides;v->team_filled=tm_filled(v,v->team_side);v->error=0;Snd_PlaySe(1,0);}
 else if(v->team_cursor>0&&(pad->pressed&PAD_SQUARE)){v->team_naming=1;v->key_x=v->key_y=0;PortTbo_TextMode(1);Snd_PlaySe(1,1);}
 else if(v->team_cursor>0&&(pad->pressed&PAD_SELECT)){
  if(!v->team_sure)v->team_sure=1;
  else{for(i=v->team_cursor-1;i<v->team_saved-1;i++)v->teams[i]=v->teams[i+1];v->team_saved--;v->team_cursor--;v->team_sure=0;if(!tm_store(v))v->error=4;}
  Snd_PlaySe(1,1);}
 else if((pad->pressed&PAD_CROSS)||mouse){
  v->error=0;
  if(v->team_cursor==0){if(tm_save(v)){v->team_cursor=v->team_saved;Snd_PlaySe(1,1);}else{v->error=v->team_saved>=MS_TEAMS?5:v->team_filled?4:6;Snd_PlaySe(1,7);}}
  else if(tm_use(v,&v->teams[v->team_cursor-1])){fd_close(v);Snd_PlaySe(1,1);}
  else{v->error=7;Snd_PlaySe(1,7);}
 }
 return 1;
}
static int ms_finder_input(MsView *v,const Pad *pad,int ask){ /* ask: what a click asked for outside, 1 the finder, 2 the teams */
 int key,mouse,r,open=v->find_open||v->team_open;
 if(!open){
  if(v->fus_open||v->potara_draft||Port_ScenarioActive()||v->mode<1||v->mode>4||(v->mode==4&&Port_TagTourConfig(2)==4))return 0;
  if((pad->held&PAD_L3)&&(pad->pressed&PAD_SQUARE))ask=1;
  else if((pad->held&PAD_L3)&&(pad->pressed&PAD_TRIANGLE))ask=2;
  if(ask==1&&(v->phase==1||v->phase==2)){
   if(v->phase==2){v->phase=1;v->form_count=0;}
   v->costume=0;v->error=0;v->find_open=1;v->find_list=v->key_x=v->key_y=0;v->find_text[0]=0;fd_index(v);fd_search(v);PortTbo_TextMode(1);Snd_PlaySe(1,1);return 1;}
  if(ask==2&&(v->phase==1||v->phase==3)){
   v->error=0;v->team_open=1;v->team_naming=v->team_sure=0;v->team_side=v->phase==1&&v->mode!=4?MS_Side(v,v->slot):0;v->team_filled=tm_filled(v,v->team_side);tm_load(v);v->team_cursor=v->team_saved&&!v->team_filled?1:0;Snd_PlaySe(1,1);return 1;}
  return 0;
 }
 mouse=Port_ModSelectTakeMouse();key=v->find_open||v->team_naming?PortTbo_TextRead():0;
 if(v->team_open)return tm_input(v,pad,key,mouse);
 if(key==27||(pad->pressed&(PAD_TRIANGLE|PAD_CIRCLE))){fd_close(v);Snd_PlaySe(1,2);return 1;}
 if(mouse>=MS_CLICK_ROW&&mouse<MS_CLICK_ROW+v->find_count){v->find_pick=mouse-MS_CLICK_ROW;fd_take(v);Snd_PlaySe(1,1);return 1;}
 if(mouse>=MS_CLICK_KEY&&mouse<MS_CLICK_KEY+(int)sizeof(FD_KEYS)-1)key=FD_KEYS[mouse-MS_CLICK_KEY];
 if(key==13||(pad->pressed&PAD_START)){fd_take(v);Snd_PlaySe(1,v->error?7:1);return 1;}
 if(key){do{if(fd_type(v->find_text,MS_TEXT,key))fd_search(v);}while((key=PortTbo_TextRead())!=0&&key!=13&&key!=27);v->error=0;Snd_PlaySe(1,0);return 1;}
 if(pad->pressed&(PAD_L1|PAD_R1)){r=v->find_pick+(pad->pressed&PAD_R1?MS_FOUND_ROWS:-MS_FOUND_ROWS);v->find_pick=r<0?0:r>=v->find_count?(v->find_count?v->find_count-1:0):r;v->find_list=1;Snd_PlaySe(1,0);return 1;}
 if(v->find_list){
  if(pad->pressed&PAD_CROSS){fd_take(v);Snd_PlaySe(1,v->error?7:1);}
  else if(pad->pressed&PAD_SQUARE){v->find_list=0;Snd_PlaySe(1,0);}
  else if(pad->repeat&(PAD_UP|PAD_LSTICK_UP)){if(v->find_pick>0)v->find_pick--;else v->find_list=0;Snd_PlaySe(1,0);}
  else if((pad->repeat&(PAD_DOWN|PAD_LSTICK_DOWN))&&v->find_pick<v->find_count-1){v->find_pick++;Snd_PlaySe(1,0);}
  return 1;
 }
 r=fd_keypad(v,pad,v->find_text,MS_TEXT,v->find_count>0);
 if(r==2)v->find_list=1;else if(r)fd_search(v);
 if(r||pad->repeat)Snd_PlaySe(1,0);
 return 1;
}

# 1 "/src/src/battle/btl_cam.c"
# 1 "<built-in>" 1
# 1 "<built-in>" 3
# 395 "<built-in>" 3
# 1 "<command line>" 1
# 1 "<built-in>" 2
# 1 "port/include/port_libm.h" 1




float Port_sinf(float);
float Port_cosf(float);
float Port_tanf(float);
float Port_asinf(float);
float Port_acosf(float);
float Port_atanf(float);
float Port_sqrtf(float);
float Port_floorf(float);
float Port_ceilf(float);
float Port_fabsf(float);
float Port_expf(float);
float Port_logf(float);
float Port_atan2f(float, float);
float Port_powf(float, float);
float Port_fmodf(float, float);
double Port_pow(double, double);
# 2 "<built-in>" 2
# 1 "port/include/port_compat.h" 1
# 13 "port/include/port_compat.h"
typedef signed char s8;
typedef unsigned char u8;
typedef short s16;
typedef unsigned short u16;
typedef int s32;
typedef unsigned int u32;
typedef long long s64;
typedef unsigned long long u64;
typedef float f32;
# 3 "<built-in>" 2
# 1 "/src/src/battle/btl_cam.c" 2

# 1 "port/include/coop_selection.h" 1


struct CoopSetup {int players,team[4],cursor;};
static void CS_Init(struct CoopSetup *s,int n){int i;s->players=n<2?2:n>4?4:n;s->cursor=0;for(i=0;i<4;i++)s->team[i]=i<2?0:1;}
static int CS_Leader(const struct CoopSetup *s,int side){int i;for(i=0;i<s->players;i++)if(s->team[i]==side)return i;return -1;}
static int CS_Member(const struct CoopSetup *s,int side,int member){int i,k=0;for(i=0;i<s->players;i++)if(s->team[i]==side){if(k++==member)return i;}return -1;}
static int CS_Step(struct CoopSetup *s,unsigned p,unsigned repeat){
 if(p&(0x400|0x100))return -1;
 if(repeat&8)s->cursor=(s->cursor+s->players)%(s->players+1);
 else if(repeat&4)s->cursor=(s->cursor+1)%(s->players+1);
 else if((repeat&3)&&s->cursor<s->players)s->team[s->cursor]^=1;
 if((p&0x200)&&s->cursor==s->players)return 1;
 return 0;
}



int Port_CoopActive(void);
void Port_CoopConfigure(int players,int t0,int t1,int t2,int t3,int training);
void Port_CoopReset(void);
int Port_CoopLeader(int side);
int Port_CoopMemberPad(int side,int member);
int Port_CoopSelectionPad(int side,int member,int selecting);
int Port_CoopTraining(void);
int Port_CoopPlayerViews(void);
# 3 "/src/src/battle/btl_cam.c" 2


# 1 "port/include/tag_tournament_port.h" 1


# 1 "port/include/tag_tournament_core.h" 1


# 1 "/usr/lib/llvm-22/lib/clang/22/include/stdint.h" 1 3
# 56 "/usr/lib/llvm-22/lib/clang/22/include/stdint.h" 3
# 1 "/usr/x86_64-w64-mingw32/include/stdint.h" 1 3
# 28 "/usr/x86_64-w64-mingw32/include/stdint.h" 3
# 1 "/usr/x86_64-w64-mingw32/include/crtdefs.h" 1 3
# 10 "/usr/x86_64-w64-mingw32/include/crtdefs.h" 3
# 1 "/usr/x86_64-w64-mingw32/include/corecrt.h" 1 3
# 10 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
# 1 "/usr/x86_64-w64-mingw32/include/_mingw.h" 1 3
# 10 "/usr/x86_64-w64-mingw32/include/_mingw.h" 3
# 1 "/usr/x86_64-w64-mingw32/include/_mingw_mac.h" 1 3
# 11 "/usr/x86_64-w64-mingw32/include/_mingw.h" 2 3
# 1 "/usr/x86_64-w64-mingw32/include/_mingw_secapi.h" 1 3
# 12 "/usr/x86_64-w64-mingw32/include/_mingw.h" 2 3
# 283 "/usr/x86_64-w64-mingw32/include/_mingw.h" 3
# 1 "/usr/lib/llvm-22/lib/clang/22/include/vadefs.h" 1 3
# 12 "/usr/lib/llvm-22/lib/clang/22/include/vadefs.h" 3
# 1 "/usr/x86_64-w64-mingw32/include/vadefs.h" 1 3








# 1 "/usr/x86_64-w64-mingw32/include/_mingw.h" 1 3
# 609 "/usr/x86_64-w64-mingw32/include/_mingw.h" 3
# 1 "/usr/x86_64-w64-mingw32/include/sdks/_mingw_ddk.h" 1 3
# 610 "/usr/x86_64-w64-mingw32/include/_mingw.h" 2 3
# 10 "/usr/x86_64-w64-mingw32/include/vadefs.h" 2 3




#pragma pack(push,8)
# 24 "/usr/x86_64-w64-mingw32/include/vadefs.h" 3
  typedef __builtin_va_list __gnuc_va_list;






  typedef __gnuc_va_list va_list;
# 103 "/usr/x86_64-w64-mingw32/include/vadefs.h" 3
#pragma pack(pop)
# 13 "/usr/lib/llvm-22/lib/clang/22/include/vadefs.h" 2 3
# 284 "/usr/x86_64-w64-mingw32/include/_mingw.h" 2 3
# 589 "/usr/x86_64-w64-mingw32/include/_mingw.h" 3
const char *__mingw_get_crt_info (void);
# 11 "/usr/x86_64-w64-mingw32/include/corecrt.h" 2 3




#pragma pack(push,8)
# 40 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
__extension__ typedef unsigned long long size_t;
# 50 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
__extension__ typedef long long ssize_t;






typedef size_t rsize_t;
# 67 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
__extension__ typedef long long intptr_t;
# 80 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
__extension__ typedef unsigned long long uintptr_t;
# 93 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
__extension__ typedef long long ptrdiff_t;
# 103 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
typedef unsigned short wchar_t;







typedef unsigned short wint_t;
typedef unsigned short wctype_t;





typedef int errno_t;




typedef long __time32_t;




__extension__ typedef long long __time64_t;
# 143 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
typedef __time64_t time_t;
# 435 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
struct threadlocaleinfostruct;
struct threadmbcinfostruct;
typedef struct threadlocaleinfostruct *pthreadlocinfo;
typedef struct threadmbcinfostruct *pthreadmbcinfo;
struct __lc_time_data;

typedef struct localeinfo_struct {
  pthreadlocinfo locinfo;
  pthreadmbcinfo mbcinfo;
} _locale_tstruct,*_locale_t;



typedef struct tagLC_ID {
  unsigned short wLanguage;
  unsigned short wCountry;
  unsigned short wCodePage;
} LC_ID,*LPLC_ID;




typedef struct threadlocaleinfostruct {





  int refcount;
  unsigned int lc_codepage;
  unsigned int lc_collate_cp;
  unsigned long lc_handle[6];
  LC_ID lc_id[6];
  struct {
    char *locale;
    wchar_t *wlocale;
    int *refcount;
    int *wrefcount;
  } lc_category[6];
  int lc_clike;
  int mb_cur_max;
  int *lconv_intl_refcount;
  int *lconv_num_refcount;
  int *lconv_mon_refcount;
  struct lconv *lconv;
  int *ctype1_refcount;
  unsigned short *ctype1;
  const unsigned short *pctype;
  const unsigned char *pclmap;
  const unsigned char *pcumap;
  struct __lc_time_data *lc_time_curr;

} threadlocinfo;
# 506 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
#pragma pack(pop)
# 11 "/usr/x86_64-w64-mingw32/include/crtdefs.h" 2 3
# 29 "/usr/x86_64-w64-mingw32/include/stdint.h" 2 3



# 1 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 1 3
# 103 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 3
# 1 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_wchar_t.h" 1 3
# 24 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_wchar_t.h" 3
typedef unsigned short wchar_t;
# 104 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 2 3
# 135 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 3
# 1 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_wint_t.h" 1 3
# 136 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 2 3
# 33 "/usr/x86_64-w64-mingw32/include/stdint.h" 2 3


typedef signed char int8_t;
typedef unsigned char uint8_t;
typedef short int16_t;
typedef unsigned short uint16_t;
typedef int int32_t;
typedef unsigned uint32_t;
__extension__ typedef long long int64_t;
__extension__ typedef unsigned long long uint64_t;


typedef signed char int_least8_t;
typedef unsigned char uint_least8_t;
typedef short int_least16_t;
typedef unsigned short uint_least16_t;
typedef int int_least32_t;
typedef unsigned uint_least32_t;
__extension__ typedef long long int_least64_t;
__extension__ typedef unsigned long long uint_least64_t;





typedef signed char int_fast8_t;
typedef unsigned char uint_fast8_t;
typedef short int_fast16_t;
typedef unsigned short uint_fast16_t;
typedef int int_fast32_t;
typedef unsigned int uint_fast32_t;
__extension__ typedef long long int_fast64_t;
__extension__ typedef unsigned long long uint_fast64_t;


__extension__ typedef long long intmax_t;
__extension__ typedef unsigned long long uintmax_t;
# 57 "/usr/lib/llvm-22/lib/clang/22/include/stdint.h" 2 3
# 4 "port/include/tag_tournament_core.h" 2





struct TTConfig {int players,team_size,type,difficulty,player_team[4];};
struct TTFighter {int character,costume;uint16_t items[8];};
struct TTTeam {int count,owner[5],human,eliminated;struct TTFighter fighter[5];};
struct TTState {
 int active,draft[4],draft_count,draft_pos,ready,match_armed,side_team[2],pad_route[4],member_pad[2][5],watch_pending,watch_answer;
 struct TTConfig config;struct TTTeam team[17];
};
int TT_Begin(struct TTState*,const struct TTConfig*);
void TT_Cancel(struct TTState*);
int TT_DraftTeam(const struct TTState*);
int TT_DraftOwner(const struct TTState*,int member);
int TT_SetMember(struct TTState*,int team,int member,const struct TTFighter*);
int TT_CommitDraft(struct TTState*);
int TT_FillCpuTeams(struct TTState*,const struct TTFighter *valid_roster,int count,uint32_t seed);
int TT_PrepareMatch(struct TTState*,int native_left_team,int native_right_team,int native_swaps_sides);
int TT_RecordResult(struct TTState*,int native_winner_side);
int TT_AnswerWatch(struct TTState*,int watch);
# 4 "port/include/tag_tournament_port.h" 2
# 1 "port/include/tag_tournament_random.h" 1




struct TTRandomChoice {int family,character,costume;};
static __inline__ unsigned TT_DrawNext(unsigned*seed){unsigned x=*seed?*seed:1;x^=x<<13;x^=x>>17;x^=x<<5;return *seed=x;}


static __inline__ int TT_DrawFighter(const struct TTRandomChoice*p,int n,const int*exclude,int ne,unsigned*seed,struct TTFighter*out){
 int families[330],forms[330],nf=0,nt=0,i,j,family,form,cost[8],nc=0;
 if(!p||!out||!seed||n<1||n>(330*8)||ne<0||ne>5||(!exclude&&ne))return 0;
 for(i=0;i<n;i++){
  int reject=0;for(j=0;j<ne;j++)if(p[i].family==exclude[j])reject=1;
  if(reject)continue;
  for(j=0;j<nf;j++)if(families[j]==p[i].family)break;
  if(j==nf&&nf<330)families[nf++]=p[i].family;
 }
 if(!nf)return 0;
 family=families[TT_DrawNext(seed)%(unsigned)nf];
 for(i=0;i<n;i++)if(p[i].family==family){for(j=0;j<nt;j++)if(forms[j]==p[i].character)break;if(j==nt&&nt<330)forms[nt++]=p[i].character;}
 if(!nt)return 0;
 form=forms[TT_DrawNext(seed)%(unsigned)nt];
 for(i=0;i<n;i++)if(p[i].family==family&&p[i].character==form){for(j=0;j<nc;j++)if(cost[j]==p[i].costume)break;if(j==nc&&nc<8)cost[nc++]=p[i].costume;}
 if(!nc)return 0;
 out->character=form;out->costume=cost[TT_DrawNext(seed)%(unsigned)nc];for(i=0;i<8;i++)out->items[i]=0;return 1;
}
# 5 "port/include/tag_tournament_port.h" 2






int Port_TagTourBegin(const struct TTConfig *config);
void Port_TagTourCancel(void);
int Port_TagTourActive(void);
int Port_TagTourConfig(int field);
int Port_TagTourDraftTeam(void);
void Port_TagTourDraftCursor(int member);
void Port_TagTourDraftStop(void);
int Port_TagTourDraftMember(int member,int character,int costume,const unsigned short *items);
int Port_TagTourCommit(void);
int Port_TagTourRandomCatalog(const struct TTRandomChoice*,int,unsigned);
int Port_TagTourRandomFighter(const int*,int,struct TTFighter*);
int Port_TagTourSeed(const struct TTFighter *roster,int count,unsigned seed);
int Port_TagTourTeam(int team,struct TTTeam *out);
int Port_TagTourMatch(int left,int right,int swap);
int Port_TagTourMemberPad(int side,int member);
int Port_TagTourPadRoute(int socket);
int Port_TagTourResult(int side);
int Port_TagTourViews(void);
void Port_TagTourHudState(int team,int member,int owner,int cpu_match);
void Port_ModMenuReturnFromTournament(void);
# 6 "/src/src/battle/btl_cam.c" 2

# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 8 "/src/src/battle/btl_cam.c" 2
# 1 "include/main.h" 1



# 1 "include/types.h" 1
# 5 "include/main.h" 2


typedef struct OverlayEntry {
               char * __ptr32 __uptr label;
               char * __ptr32 __uptr path;
} OverlayEntry;


typedef struct ViewScissor {
                u8 unk0[0x200];
                s32 scissorX0;
                s32 scissorX1;
                s32 scissorY0;
                s32 scissorY1;
} ViewScissor;

s32 main(void);
s32 Overlay_Load(s32 idx);
void Sys_RebootIop(void);
void Sys_LoadIopModules(void);
void Game_Main(void);
void View_ApplyScissor(ViewScissor *view);
# 9 "/src/src/battle/btl_cam.c" 2
# 1 "include/battle/battle.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/battle.h" 2
# 76 "include/battle/battle.h"
enum {
    BTL_MODE_VERSUS = 0,
    BTL_MODE_SCRIPT = 1,
    BTL_MODE_2 = 2,
    BTL_MODE_POOL = 3,
    BTL_MODE_4 = 4,
    BTL_MODE_5 = 5,
    BTL_MODE_TRAINING = 6,
    BTL_MODE_DEMO = 7,
    BTL_MODE_8 = 8,
    BTL_MODE_9 = 9
};
# 116 "include/battle/battle.h"
typedef struct BtlClock {
               u32 ticks;
               s16 hours;
               s16 minutes;
               s16 seconds;
               s16 ms;
               s16 timeLeft;
               s16 unkE;
} BtlClock;


typedef struct BattleItemSet {
               u16 id[8];
} BattleItemSet;


typedef struct BattleMember {
               s32 chara;
               s32 costume;
               s32 variant;
               s32 cpuLevel;
               f32 health;
               BattleItemSet items;
               s32 bonus[8];

               s32 aiType;

               s32 ability[4];
               void * __ptr32 __uptr data;

               void * __ptr32 __uptr buf[2];
} BattleMember;


typedef struct BattleForm {
               s32 chara;
               s32 costume;
               s32 variant;
} BattleForm;


typedef struct BattleCharaBits {
               u64 bits[8];
} BattleCharaBits;


typedef struct BattleSide {
                s32 memberCount;
                BattleMember members[5];
                s32 lead;
                s32 unk1FC;
                s32 unk200;
                s32 pad;
                s32 control;
                s32 unk20C;
                BattleCharaBits charaBits;
                BattleForm startForm;
                BattleForm form;
                s32 objId;
                s32 modelSlot;
} BattleSide;


typedef struct BattleRule {
               s32 mode;
               s32 bgm;
               s32 timeLimit;
               s32 announcer;
               s32 unk10;
               s32 stage;
               s32 unk18;
               s32 screenMode;
               s32 curStage;
} BattleRule;


typedef struct BattleOption {
               s32 isSet;
               s32 optA[2];
               s32 optB[2];
               s32 unk14;
               u8 unk18[0x78];
} BattleOption;


typedef struct BattleSetup {
                u8 magic[4];
                s32 version;
                BattleRule rule;
                BattleOption option;
                s32 script;
                BattleSide sides[2];
                s32 unk5A0;
                s32 unk5A4;
} BattleSetup;


typedef struct BattleMemberPool {
               s32 cur;
               s32 count;
               BattleMember members[50];
} BattleMemberPool;



typedef struct BattleResult {
               s32 winner;
               s32 reason;
               s32 unk8;
               s32 unkC;
               u64 eventSummary;
               s32 frames;
               s32 unk1C[2];
               s32 unk24[2];
               f32 health[2];
               BtlClock clock;
               s32 unk44;
} BattleResult;


typedef struct BattleEventSet {
               u64 now[2];
               u64 prev[2];
               u64 held[2];
} BattleEventSet;


typedef struct BattleEvents {
               s32 script;
               s32 unk4;
               BattleEventSet set[2];
               s32 interrupt;
               s32 waitFlag;
} BattleEvents;


typedef struct BattleWork {
                 BattleSetup setup;
                 BattleMemberPool pool;
                 BattleResult result;
                 BattleEvents events;
                 u64 flags;
                 s32 running;
                 s32 unk19FC;
} BattleWork;


BattleWork *Battle_GetWork(void);
BattleSetup *Battle_GetSetup(void);
BattleResult *Battle_GetResult(void);
BattleEvents *Battle_GetEventWork(void);
BattleMemberPool *Battle_GetWork5A8(void);

s32 Battle_IsSplitScreen(void);
s32 Battle_GetMode(void);

s32 Battle_Restart(void);
s32 Battle_Init(void);
s32 Battle_Term(void);
s32 Battle_Update(void);
s32 Battle_Draw(void);
s32 Battle_DrawSplit(void);
void Battle_Loop(void);
s32 Battle_Main(void);
# 10 "/src/src/battle/btl_cam.c" 2
# 1 "include/battle/btl_cam.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_cam.h" 2
# 1 "include/sys/math3d.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/math3d.h" 2



typedef struct Vec4 {
               float x;
               float y;
               float z;
               float w;
} Vec4;


typedef struct Quat {
               float x;
               float y;
               float z;
               float w;
} Quat;



typedef struct Mtx44 {
               float m[4][4];
} Mtx44;

void Vec3_Hermite(Vec4 *out, Vec4 *p0, Vec4 *p1, Vec4 *t0, Vec4 *t1, float t);
void Quat_SetIdentity(Quat *q);
void Quat_FromAxisAngle(Quat *out, float x, float y, float z, float angle);
void Quat_FromVectors(Quat *out, Vec4 *from, Vec4 *to, float t);
float Quat_LengthSq(Quat *q);
float Quat_Length(Quat *q);
void Quat_SlerpIdentity(Quat *out, Quat *q, float t);
float Quat_GetAngle(Quat *q);
void Quat_Conjugate(Quat *out, Quat *q);
void Quat_Inverse(Quat *out, Quat *q);
void Quat_Mul(Quat *out, Quat *a, Quat *b);
void Quat_Slerp(Quat *out, Quat *a, Quat *b, float t);
void Quat_ConjugateBy(Quat *out, Quat *q, Quat *r);
void Quat_LimitAngle(Quat *out, Quat *q, float maxAngle);
void Quat_Normalize(Quat *out, Quat *q);
u64 Quat_Pack(Quat *q);
void Quat_Unpack(Quat *out, u64 packed);
void Quat_ToMtx(Mtx44 *out, Quat *q);
void Quat_FromEuler(Quat *out, Vec4 *angles);
void Mtx_ToEuler(Vec4 *out, Mtx44 *m);
void Quat_ToEuler(Vec4 *out, Quat *q);
void Quat_FromMtx(Quat *out, Mtx44 *m);
# 6 "include/battle/btl_cam.h" 2
# 65 "include/battle/btl_cam.h"
typedef struct View {
                Mtx44 world2view;
                Mtx44 world2view2;
                Mtx44 view2screen;
                Mtx44 view2clip;
                Mtx44 unk100;
                Mtx44 world2screen;
                Mtx44 world2clip;
                Mtx44 unk1C0;
                s32 scissorX0;
                s32 scissorX1;
                s32 scissorY0;
                s32 scissorY1;
                Vec4 screenSize;
                Vec4 pos;
                f32 aspect;
                f32 screenDist;
                f32 aspectX;
                f32 aspectY;
                f32 centerX;
                f32 centerY;
                f32 zMin;
                f32 zMax;
                f32 nearZ;
                f32 farZ;
                f32 unk258;
                f32 unk25C;
} __attribute__((aligned(16))) View;







typedef struct BtlCamView {
                View view;
                Vec4 pos;
                Vec4 rot;
                s32 split;
                s32 index;
                s32 priority;
                s32 unk28C;
} BtlCamView;


typedef struct BtlCam {
                View layouts[3];
                BtlCamView views[2];
                BtlCamView * __ptr32 __uptr cur;
                u8 unkC44[0xC];
} BtlCam;


typedef struct CamShake {
               f32 time[4];
               f32 strength[4];
} CamShake;

extern BtlCam * __ptr32 __uptr gBtlCam;
extern View * __ptr32 __uptr gBtlCamView;

void View_BuildProjection(View *view);
void View_SetProjection(View *view, Vec4 *screenSize, f32 screenDist, f32 aspectX, f32 aspectY, f32 centerX,
                        f32 centerY, f32 zMin, f32 zMax, f32 nearZ, f32 farZ, f32 unk258);
void View_UpdateMatrices(View *view, Vec4 *pos);
void View_SetTransform(Mtx44 *dst0, Mtx44 *dst1, Vec4 *pos, Vec4 *rot);
void View_Apply(View *view, s32 scissor);
f32 View_GetDistXZ(Vec4 *pos);
void View_InitLayout(View *view, s32 layout);

void BtlCam_SetViewLayout(BtlCamView *view, s32 layout);
void BtlCam_InitViews(void);
void BtlCam_BuildView(BtlCamView *view, s32 apply);
void BtlCam_Reset(void);
void BtlCam_Init(void);
void BtlCam_Term(void);
void BtlCam_UpdateView(s32 side);
s32 BtlCam_TraceStage(Vec4 *out, Vec4 *from, Vec4 *to, f32 *frac, s32 *hitObj);
s32 BtlCam_GetDefaultView(void);
void BtlCam_SetLayout(s32 split, s32 apply);
s32 BtlCam_GetPriorityView(void);
void BtlCam_SelectView(s32 idx);
void BtlCam_ApplyView(s32 scissor);
s32 BtlCam_UpdateOverride(void);

void DbgCam_Init(void);
void DbgCam_Update(View *view, Vec4 *pos, Vec4 *rot, s32 pad, f32 speed);
void DbgCam_SetLocked(s32 locked);

void CamShake_Add(CamShake *shake, f32 strength, f32 time);
void CamShake_Tick(CamShake *shake);
void CamShake_Calc(CamShake *shake, Vec4 *posOfs, Vec4 *rotOfs);
f32 CamShake_GetTime(CamShake *shake);
# 11 "/src/src/battle/btl_cam.c" 2
# 1 "include/battle/btl_demo_cam.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_demo_cam.h" 2
# 25 "include/battle/btl_demo_cam.h"
typedef struct DemoCamKey {
               u32 flags;
               f32 time;
               f32 value;
               u8 unkC[0x14];
} DemoCamKey;


typedef struct DemoCamChannel {
               s32 index;
               DemoCamKey * __ptr32 __uptr keys;
               s32 keyCount;
               s32 unkC;
} DemoCamChannel;


typedef union DemoCamPose {
    f32 v[8];
    struct {
                   f32 pos[3];
                   f32 rot[3];
                   s32 frame;
                   f32 unk1C;
    } f;
} DemoCamPose;


typedef struct DemoCamAnim {
               s32 unk0;
               s32 needsFixup;
               DemoCamChannel * __ptr32 __uptr channels;
               s32 channelCount;
               s32 unk10;
               f32 length;
               DemoCamPose * __ptr32 __uptr defaults;
               u8 * __ptr32 __uptr unk1C;
               s32 version;
} DemoCamAnim;
# 71 "include/battle/btl_demo_cam.h"
typedef struct DemoCam {
                View view;
                Mtx44 base;
                DemoCamPose pose;
                DemoCamAnim * __ptr32 __uptr anim;
                u8 unk2C4[0xC];
                Vec4 fixedPos;
                Vec4 fixedRot;
                f32 time;
                f32 prevTime;
                s32 unk2F8;
                s32 unk2FC;
                void * __ptr32 __uptr obj;
                void * __ptr32 __uptr chr;
                s32 flags;
                CamShake shake;
                s32 fixed;
                s32 scaleHeight;
                u8 unk334[0xC];
} DemoCam;

extern DemoCam * __ptr32 __uptr gDemoCam;

void DemoCam_FixupAnim(DemoCamAnim *anim);
void DemoCam_EvalAnim(DemoCamPose *out, f32 time);
DemoCam *DemoCam_Get(void);
void DemoCam_Reset(void);
void DemoCam_Init(void);
void DemoCam_Term(void);
void DemoCam_SetAnim(DemoCamAnim *anim);
s32 DemoCam_Update(void);
void DemoCam_SetBase(Mtx44 *base);
f32 DemoCam_GetLength(void);
f32 DemoCam_GetTime(void);
void DemoCam_SetTime(f32 time);
s32 DemoCam_IsActive(void);
s32 DemoCam_IsInUse(void);
void DemoCam_Start(void);
void DemoCam_StartAuto(void);
void DemoCam_StartAutoOnce(void);
void DemoCam_Stop(void);
void DemoCam_SetObj(void *obj);
void DemoCam_SetChr(void *chr);
void DemoCam_AddShake(f32 time);
f32 DemoCam_GetShakeTime(void);
void DemoCam_SetFixedPose(Vec4 *pos, Vec4 *rot);
void DemoCam_GetFixedPose(Vec4 *pos, Vec4 *rot);
void DemoCam_SetScaleHeight(s32 on);
void DemoCam_ClearFixed(void);
s32 DemoCam_IsFixed(void);
void DemoCam_PlayObjAnim(s32 objId, s32 idx);
void DemoCam_PlayCharAnim0(s32 objId);
void DemoCam_PlayCharAnim1(s32 objId);
void DemoCam_PlayCharAnim2(s32 objId);
s32 DemoCam_PlayStageAnim(s32 idx);
# 12 "/src/src/battle/btl_cam.c" 2
# 1 "include/sys/heap.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/heap.h" 2






typedef struct HeapBlock {
               u32 magic;
               s32 used;
               s32 fromTail;
               u32 align;
               s32 size;
               u32 data;
               s32 dataSize;
               s32 unk1C;
} HeapBlock;

void Heap_Init(void);
void *Heap_Alloc(s32 size, u32 align, s32 fromTail, s32 heap);
void Heap_Free(void *ptr);
# 13 "/src/src/battle/btl_cam.c" 2
# 1 "include/sys/pad.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/pad.h" 2
# 84 "include/sys/pad.h"
typedef struct Pad2SocketParam {
               u32 option;
               s32 port;
               s32 slot;
               s32 number;
               u8 name[16];
} Pad2SocketParam;


typedef struct Pad {
                u8 work[0x100];
                s32 socket;
                s32 state;
                s32 phase;
                u8 profile[4];
                s32 profileSize;
                u8 data[18];
                s32 dataSize;
                u16 vibData;
                u8 vibProfile[2];
                f32 left[2];
                f32 right[2];
                s32 unk140;
                s32 unk144;
                u32 held;
                u32 prev;
                u32 pressed;
                u32 repeat;
                s32 repeatTimer;
                u32 repeatLast;
                f32 vibPower;
                s32 vibSmall;
                u8 unk168[0x18];
                s32 status;
                s32 lastStatus;
                u32 gameHeld;
                u32 gamePressed;
                u32 gameRepeat;
                s32 gameRepeatTimer;
                u32 gameRepeatLast;
                s32 repeatDelay;
                s32 repeatInterval;
                f32 gameLeft[2];
                f32 gameRight[2];
                u8 unk1B4[0xC];
} __attribute__((aligned(16))) Pad;

extern Pad gPad[2];




extern Pad gPortPad[2];
Pad *Port_Pad(s32 pad);


void Pad_Init(void);
void Pad_Stub0(void);
void Pad_Stub1(void);
void Pad_Stub2(void);
void Pad_Stub3(void);
void Pad_Update(void);
s32 Pad_IsHeld(s32 pad, u32 mask);
s32 Pad_IsPressed(s32 pad, u32 mask);
s32 Pad_IsRepeat(s32 pad, u32 mask);
void Pad_GetSticks(s32 pad, f32 *left, f32 *right);
void Pad_AddVibration(s32 pad, s32 small, f32 power);
s32 Pad_GetVibProfile(s32 pad);
void Pad_SendActuator(s32 pad);
void Pad_Reset(s32 pad);
s32 Pad_IsDigitalOnly(s32 pad);
s32 Pad_TestMask(s32 pad, u32 bits, u32 mask);
f32 Pad_StickToFloat(u8 raw, s32 deadzone);
# 14 "/src/src/battle/btl_cam.c" 2



extern void *memset(void *dst, s32 c, u32 n);
extern s32 Port_Rand(void);


extern void Vec4_Set(Vec4 *dst, f32 x, f32 y, f32 z, f32 w);
extern void Vec4_Copy(Vec4 *dst, Vec4 *src);
extern void Vec4_Add(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec4_Scale(Vec4 *dst, Vec4 *src, f32 scale);
extern void Vec4_SetZeroW1(Vec4 *dst);
extern void Vec4_SetZero(Vec4 *dst);
extern f32 Vec3_DistSq(Vec4 *a, Vec4 *b);
extern void Mtx_StoreIdentity(Mtx44 *dst);
extern void Mtx_Mul(Mtx44 *a, Mtx44 *b, Mtx44 *dst);
extern void Mtx_Copy(Mtx44 *dst, Mtx44 *src);
extern void Mtx_InverseRT(Mtx44 *dst, Mtx44 *src);
extern void Vu0Screen_SetMulMtx(Mtx44 *a, Mtx44 *b);
extern void Vu0Screen_StoreMtx(Mtx44 *dst);
extern void Vu0Clip_SetMulMtx(Mtx44 *a, Mtx44 *b);
extern void Vu0Clip_StoreMtx(Mtx44 *dst);
extern void Vu0Screen_LoadMtx(Mtx44 *src);
extern void Vu0Clip_LoadMtx(Mtx44 *src);
extern void Vu0View_SetRotTrans(Vec4 *rot, Vec4 *trans);
extern void Vu0View_StoreMtx(Mtx44 *dst);


extern s32 BattleSide_GetObjId(s32 side);
extern s32 BattleReplay_IsActive(void);
extern s32 BattleSide_GetControl(s32 side);
extern void BtlCharApi_GetCamPose(s32 objId, Vec4 *pos, Vec4 *rot);
extern s32 BtlCharApi_HasCamPriority(s32 objId);
extern s32 BtlCharApi_GetMgrUnk134(void);
extern s32 StgCol_TraceSphere(s32 obj, void *seg, Vec4 *hitPos, f32 *frac, void *unk);
extern s32 BtlStage_FindZoneNear(s32 arg0, Vec4 *pos);
extern s32 D_002FF280[2];

extern View gDbgCamView;
extern s32 gDbgCamLocked;


void View_BuildProjection(View *view) {
    Mtx44 tmp;
    f32 zScale;
    f32 zOfs;
    f32 hw;
    f32 hh;
    f32 ox;
    f32 oy;
    f32 l;
    f32 r;
    f32 t;
    f32 b;
    f32 s;

    zOfs = (-view->zMax * view->nearZ + view->zMin * view->farZ) / (view->farZ - view->nearZ);
    hw = view->nearZ * view->screenSize.x / view->screenDist;
    hh = view->nearZ * view->screenSize.y / view->screenDist;
    zScale = view->farZ * view->nearZ * (view->zMax - view->zMin) / (view->farZ - view->nearZ);
    ox = (view->centerX - 0x800000p-12f) / (view->screenSize.x * view->aspectX);
    oy = (view->centerY - 0x800000p-12f) / (view->screenSize.y * view->aspectY);

    Mtx_StoreIdentity(&view->view2screen);
    view->view2screen.m[0][0] = view->screenDist * view->unk258;
    view->view2screen.m[1][1] = view->screenDist * view->unk258;
    view->view2screen.m[2][2] = 0x0p0f;
    view->view2screen.m[3][2] = 0x800000p-23f;
    view->view2screen.m[2][3] = 0x800000p-23f;
    view->view2screen.m[3][3] = 0x0p0f;
    Mtx_StoreIdentity(&tmp);
    tmp.m[0][0] = view->aspectX;
    tmp.m[1][1] = view->aspectY;
    tmp.m[2][2] = zScale;
    tmp.m[3][0] = view->centerX;
    tmp.m[3][1] = view->centerY;
    tmp.m[3][2] = zOfs;
    Mtx_Mul(&view->view2screen, &tmp, &view->view2screen);

    s = view->nearZ / view->screenDist;
    l = ((-0x800000p-15f) - (view->centerX - 0x800000p-12f)) / view->aspectX * s;
    r = (0x800000p-15f - (view->centerX - 0x800000p-12f)) / view->aspectX * s;
    b = ((-0xe00000p-16f) - (view->centerY - 0x800000p-12f)) / view->aspectY * -s;
    t = (0xe00000p-16f - (view->centerY - 0x800000p-12f)) / view->aspectY * -s;
    s = 0x800000p-23f / (r - l);
    view->unk1C0.m[0][0] = 0x800000p-22f * view->nearZ * s;
    view->unk1C0.m[0][1] = 0x0p0f;
    view->unk1C0.m[0][2] = (r + l) * s;
    view->unk1C0.m[0][3] = 0x0p0f;
    s = 0x800000p-23f / (b - t);
    view->unk1C0.m[1][0] = 0x0p0f;
    view->unk1C0.m[1][1] = 0x800000p-22f * view->nearZ * s;
    view->unk1C0.m[1][2] = (b + t) * s;
    view->unk1C0.m[1][3] = 0x0p0f;
    s = 0x800000p-23f / (view->farZ - view->nearZ);
    view->unk1C0.m[2][0] = 0x0p0f;
    view->unk1C0.m[2][1] = 0x0p0f;
    view->unk1C0.m[2][2] = -view->nearZ * s;
    view->unk1C0.m[2][3] = -(view->farZ * view->nearZ) * s;
    view->unk1C0.m[3][0] = 0x0p0f;
    view->unk1C0.m[3][1] = 0x0p0f;
    view->unk1C0.m[3][2] = (-0x800000p-23f);
    view->unk1C0.m[3][3] = 0x0p0f;

    Mtx_StoreIdentity(&view->view2clip);
    view->view2clip.m[0][0] = 0x800000p-22f * view->nearZ / (0x800000p-22f * hw) * view->unk258;
    view->view2clip.m[1][1] = 0x800000p-22f * view->nearZ / (0x800000p-22f * hh) * view->unk258;
    view->view2clip.m[2][2] = (view->farZ + view->nearZ) / (view->farZ - view->nearZ);
    view->view2clip.m[2][3] = 0x800000p-23f;
    view->view2clip.m[3][2] = view->farZ * view->nearZ * -0x800000p-22f / (view->farZ - view->nearZ);
    view->view2clip.m[3][3] = 0x0p0f;
    Mtx_StoreIdentity(&tmp);
    tmp.m[3][0] = ox;
    tmp.m[3][1] = oy;
    Mtx_Mul(&view->view2clip, &tmp, &view->view2clip);

    Mtx_StoreIdentity(&view->unk100);
    view->unk100.m[0][0] = view->screenDist * view->aspectX * hw / view->nearZ;
    view->unk100.m[1][1] = view->screenDist * view->aspectY * hh / view->nearZ;
    view->unk100.m[2][2] = (view->zMin - view->zMax) * 0x800000p-24f;
    view->unk100.m[3][0] = 0x800000p-12f;
    view->unk100.m[3][1] = 0x800000p-12f;
    view->unk100.m[3][2] = (view->zMax + view->zMin) * 0x800000p-24f;
    view->unk100.m[3][3] = 0x800000p-23f;
}


extern f32 Port_WideFactor(void);



void View_SetProjection(View *view, Vec4 *screenSize, f32 screenDist, f32 aspectX, f32 aspectY, f32 centerX,
                        f32 centerY, f32 zMin, f32 zMax, f32 nearZ, f32 farZ, f32 unk258) {

    aspectY *= Port_WideFactor();

    Vec4_Copy(&view->screenSize, screenSize);
    view->screenDist = screenDist;
    view->centerX = centerX;
    view->centerY = centerY;
    view->zMin = zMin;
    view->zMax = zMax;
    view->nearZ = nearZ;
    view->farZ = farZ;
    view->unk258 = unk258;
    view->aspectX = aspectX;
    view->aspectY = aspectY;
    if (aspectX > 0x800000p-23f) {
        view->aspectX = 0x800000p-23f;
        view->aspectY = aspectY / aspectX;
    }
    if (view->aspectY > 0x800000p-23f) {
        f32 y = view->aspectY;
        f32 x = view->aspectX;
        view->aspectY = 0x800000p-23f;
        view->aspectX = x / y;
    }
    View_BuildProjection(view);
}


void View_UpdateMatrices(View *view, Vec4 *pos) {

    {






        f32 y = view->aspect * Port_WideFactor();
        f32 x = 0x800000p-23f;
        f32 dx, dy;
        if (view->aspect > 0x0p0f) {
            if (y > 0x800000p-23f) {
                x = 0x800000p-23f / y;
                y = 0x800000p-23f;
            }
            dx = view->aspectX - x;
            dy = view->aspectY - y;
            if (dx > 0x83126ep-34f || dx < (-0x83126ep-34f) || dy > 0x83126ep-34f || dy < (-0x83126ep-34f)) {
                view->aspectX = x;
                view->aspectY = y;
                View_BuildProjection(view);
            }
        }
    }

    Vu0Screen_SetMulMtx(&view->view2screen, &view->world2view2);
    Vu0Screen_StoreMtx(&view->world2screen);
    Vu0Clip_SetMulMtx(&view->view2clip, &view->world2view2);
    Vu0Clip_StoreMtx(&view->world2clip);
    Vec4_Copy(&view->pos, pos);
    gBtlCamView = view;
}


void View_SetTransform(Mtx44 *dst0, Mtx44 *dst1, Vec4 *pos, Vec4 *rot) {
    Vec4 trans;
    Mtx44 m;

    trans.x = -pos->x;
    trans.y = -pos->y;
    trans.z = -pos->z;
    trans.w = 0x800000p-23f;
    rot->w = 0x800000p-23f;
    Vu0View_SetRotTrans(rot, &trans);
    Vu0View_StoreMtx(&m);
    Mtx_Copy(dst0, &m);
    Mtx_Copy(dst1, &m);
}


void View_Apply(View *view, s32 scissor) {
    Vu0Screen_LoadMtx(&view->world2screen);
    Vu0Clip_LoadMtx(&view->world2clip);
    if (scissor != 0) {
        View_ApplyScissor((ViewScissor * __ptr32 __uptr )view);
    }
    gBtlCamView = view;
}


f32 View_GetDistXZ(Vec4 *pos) {
    Vec4 a;
    Vec4 b;

    Vec4_Set(&a, pos->x, 0x0p0f, pos->z, 0x800000p-23f);
    Vec4_Set(&b, gBtlCamView->pos.x, 0x0p0f, gBtlCamView->pos.z, 0x800000p-23f);
    return Vec3_DistSq(&a, &b);
}


void View_InitLayout(View *view, s32 layout) {
    Vec4 size;
    s32 split;
    s32 left;

    view->aspect = 0x955555p-23f;
    switch (layout) {
        case 0:
            split = 0;
            left = 0;
            break;
        case 1:
            split = 1;
            left = 1;
            break;
        case 2:
            split = 1;
            left = 0;
            break;
        default:
            return;
    }
    if (split == 0) {
        Vec4_Set(&size, 0xffe000p-13f, 0xffe000p-13f, 0xccccccp-27f, 0xffffffp0f);
        View_SetProjection(view, &size, 0xd88000p-15f, 0x800000p-23f, view->aspect, 0x800000p-12f, 0x800000p-12f, 0x800000p-23f, 0xa5f848p0f, 0x999999p-25f,
                           0x800000p-7f, 0x800000p-23f);
        view->scissorX0 = 0;
        view->scissorX1 = 511;
        view->scissorY0 = 0;
        view->scissorY1 = 447;
    } else {
        size.x = 0xefe000p-13f;
        size.y = 0xffe000p-13f;
        size.z = 0xccccccp-27f;
        size.w = 0xffffffp0f;
        if (left == 1) {
            View_SetProjection(view, &size, 0xd88000p-15f, 0x800000p-23f, view->aspect, 0xf00000p-13f, 0x800000p-12f, 0x800000p-23f, 0xa5f848p0f, 0x999999p-25f,
                               0x800000p-7f, 0x800000p-23f);
            view->scissorX0 = 0;
            view->scissorX1 = 254;
            view->scissorY0 = 0;
            view->scissorY1 = 447;
        } else {
            View_SetProjection(view, &size, 0xd88000p-15f, 0x800000p-23f, view->aspect, 0x880000p-12f, 0x800000p-12f, 0x800000p-23f, 0xa5f848p0f, 0x999999p-25f,
                               0x800000p-7f, 0x800000p-23f);
            view->scissorX0 = 257;
            view->scissorX1 = 511;
            view->scissorY0 = 0;
            view->scissorY1 = 447;
        }
    }
}


void BtlCam_SetViewLayout(BtlCamView *view, s32 layout) {
    if (layout != 0) {
        if (layout < 0) {
            return;
        }
        if (layout >= 3) {
            return;
        }
        view->split = 1;
    } else {
        view->split = 0;
    }
    view->view = *(layout + gBtlCam->layouts);
}


void BtlCam_InitViews(void) {
    s32 i;

    View_InitLayout(&gBtlCam->layouts[0], 0);
    View_InitLayout(&gBtlCam->layouts[1], 1);
    View_InitLayout(&gBtlCam->layouts[2], 2);
    if (Battle_IsSplitScreen()) {
        for (i = 0; i < 2; i++) {
            gBtlCam->views[i].index = i;
            BtlCam_SetViewLayout(&gBtlCam->views[i], i == 0 ? 1 : 2);
        }
    } else {
        for (i = 0; i < 2; i++) {
            gBtlCam->views[i].index = i;
            BtlCam_SetViewLayout(&gBtlCam->views[i], 0);
        }
    }
}


void BtlCam_BuildView(BtlCamView *view, s32 apply) {
    View_SetTransform(&view->view.world2view, &view->view.world2view2, &view->pos, &view->rot);
    View_UpdateMatrices(&view->view, &view->pos);
    if (apply != 0) {
        View_Apply(&view->view, 1);
    }
}


static int afterSpecial;
void BtlCam_Reset(void) {
    afterSpecial=0;
    memset(gBtlCam, 0, sizeof(BtlCam));
    BtlCam_InitViews();
    gBtlCam->cur = &gBtlCam->views[0];
    DemoCam_Reset();
}


void BtlCam_Init(void) {
    gBtlCam = Heap_Alloc(sizeof(BtlCam), 0x20, 0, 2);
    DemoCam_Init();
    BtlCam_Reset();
}


void BtlCam_Term(void) {
    Heap_Free(gBtlCam);
    gBtlCam = 0;
    DemoCam_Term();
}







s32 gPortViewPass;
static View sPortQuad[5];
static s32 sPortQuadAspect = -1;

static View *Port_QuadLayout(s32 q) {
    s32 aspect = (s32)(Port_WideFactor() * 0xfa0000p-14f);

    if (sPortQuadAspect != aspect) {
        s32 n;
        Vec4 size;

        sPortQuadAspect = aspect;
        for (n = 0; n < 5; n++) {
            View * __ptr32 __uptr v = &sPortQuad[n];
            memset(v, 0, sizeof(View));
            v->aspect = 0x955555p-23f;


            Vec4_Set(&size, n == 4 ? 0xffe000p-13f : 0xefe000p-13f, 0xf1e000p-13f, 0xccccccp-27f, 0xffffffp0f);
            View_SetProjection(v, &size, 0xd88000p-16f, 0x800000p-23f, v->aspect, n == 4 ? 0x800000p-12f : (n & 1) ? 0x880000p-12f : 0xf00000p-13f,
                               n < 2 ? 0xf20000p-13f : 0x870000p-12f, 0x800000p-23f, 0xa5f848p0f, 0x999999p-25f, 0x800000p-7f, 0x800000p-23f);
            v->scissorX0 = n != 4 && (n & 1) ? 257 : 0;
            v->scissorX1 = n == 4 || (n & 1) ? 511 : 254;
            v->scissorY0 = n < 2 ? 0 : 226;
            v->scissorY1 = n < 2 ? 221 : 447;
        }
    }
    return &sPortQuad[q];
}


static s32 Port_QuadSlot(s32 q) {
    extern s32 Port_QuadThree(void);
    return q == 2 && Port_QuadThree() ? 4 : q;
}


s32 Port_QuadPassViews(s32 pass) {
    extern s32 Port_QuadThree(void);
    return pass == 1 && Port_QuadThree() ? 1 : 2;
}



s32 Port_QuarterProject(s32 q, Vec4 *pos, s32 *x, s32 *y) {
    extern s32 Port_QuarterFighter(s32 q);
    extern s32 Port_Spectated(s32 p);
    extern s32 Port_FighterObjId(s32 i);
    extern s32 Port_ProjectPoint(Vec4 *pos, s32 *x, s32 *y);
    static BtlCamView tmp;
    View * __ptr32 __uptr was = gBtlCamView;
    s32 r;

    tmp.view = *Port_QuadLayout(Port_QuadSlot(q & 3));
    ({ __auto_type __r2l1 = (&tmp.rot); __auto_type __r2l2 = (&tmp.pos); __auto_type __r2l3 = (Port_FighterObjId(Port_Spectated(Port_QuarterFighter(q & 3)))); BtlCharApi_GetCamPose(__r2l3, __r2l2, __r2l1); });
    BtlCam_BuildView(&tmp, 0);
    gBtlCamView = &tmp.view;
    r = Port_ProjectPoint(pos, x, y);
    gBtlCamView = was;
    return r;
}


void Port_QuadCams(s32 pass) {
    s32 i;

    gPortViewPass = pass;
    for (i = 0; i < 2; i++) {
        BtlCam_SelectView(i);
        BtlCam_UpdateView(i);
    }
}



void Port_QuadViews(s32 pass) {
    extern void BtlObj_UpdateVisibility(s32 view);
    extern void BtlObj_FinishVisibility(s32 split);
    u32 paused = Battle_GetWork()->flags & 0x100;
    s32 i, n = Port_QuadPassViews(pass);

    Port_QuadCams(pass);
    Battle_GetWork()->flags &= ~0x100;
    for (i = 0; i < n; i++) {
        BtlCam_SelectView(i);
        BtlCam_ApplyView(0);
        BtlObj_UpdateVisibility(i);
    }
    BtlObj_FinishVisibility(n == 2);
    if (n == 1) {

        BtlCam_SelectView(0);
        BtlCam_ApplyView(1);
    }
    Battle_GetWork()->flags |= paused;
}





static s32 sPortViewObj[2] = { -1, -1 };
s32 Port_ViewOwnObj(s32 view) {
    return (u32)view < 2 && sPortViewObj[view] >= 0 ? sPortViewObj[view] : view;
}



static int furyView17(BtlCamView*v,int id){
 extern int FuryPose17(int,float*);
 static int start[12],last[12];
 float p[5];
 if((unsigned)id>=12||!v->priority||!FuryPose17(id,p))return 0;
 float dx=v->pos.x-p[0],dz=v->pos.z-p[2];
 if(dx*dx+dz*dz>36)return 0;
 int tick=(int)p[4];
 if(tick<last[id]||tick-last[id]>1)start[id]=tick;
 last[id]=tick;
 float t=(tick-start[id])/145.f;
 if(t>1)t=1;
 t=t*t*(3-2*t);
 float angle=p[3]+1.14f-.83f*t,r=24-5*t;
 v->pos.x=p[0]+r*Port_sinf(angle);
 v->pos.z=p[2]+r*Port_cosf(angle);
 v->pos.y=p[1]-11.5f-2.2f*t;
 v->rot.x=v->rot.z=0;v->rot.y=angle+3.14159265f;
 return 1;
}

static float focusWrap17(float a){
 while(a>3.141593f)a-=6.2831853f;
 while(a< -3.141593f)a+=6.2831853f;
 return a;
}
static void focusView17(BtlCamView*v,int id){
 extern int UiGetFocus17(int,float*);
 float o[6];
 if(furyView17(v,id)||!UiGetFocus17(id,o))return;
 float w=o[0],x=o[1]-v->pos.x,z=o[3]-v->pos.z;
 float d=Port_sqrtf(o[4]*o[4]+o[5]*o[5]);
 float sign=x*o[5]-z*o[4]>0?1:-1;
 float yaw=Port_atan2f(x,z);
 float end=Port_atan2f(sign*o[5]-.25f*o[4],-sign*o[4]-.25f*o[5]);
 float turn=focusWrap17(end-yaw)*w;
 float radius=Port_sqrtf(x*x+z*z)*(1-w)+w*(15+.65f*d);
 v->pos.x=o[1]-Port_sinf(yaw+turn)*radius;
 v->pos.z=o[3]-Port_cosf(yaw+turn)*radius;
 v->pos.y+=w*(o[2]-v->pos.y);
 v->rot.y+=w*focusWrap17(yaw-v->rot.y)+turn;
 v->rot.x*=1-w;
}


void BtlCam_UpdateView(s32 side) {
    BtlCamView * __ptr32 __uptr view = gBtlCam->cur;
    s32 objId = BattleSide_GetObjId(side);

    {
        extern s32 Port_QuadMode(void);
        extern s32 Port_QuarterFighter(s32 q);
        extern s32 Port_Spectated(s32 p);
        extern s32 Port_FighterObjId(s32 i);
        if (Port_QuadMode() && (side == 0 || side == 1)) {
            s32 q = gPortViewPass * 2 + side;
            s32 f = Port_Spectated(Port_QuarterFighter(q));

            view->split = 1;
            view->view = *Port_QuadLayout(Port_QuadSlot(q));
            objId = Port_FighterObjId(f);
            sPortViewObj[side] = objId;
            BtlCharApi_GetCamPose(objId, &view->pos, &view->rot);
            view->priority = BtlCharApi_HasCamPriority(objId);
            focusView17(view, objId); {extern int GiantShotView(int,Vec4*,Vec4*);GiantShotView(objId,&view->pos,&view->rot);} BtlCam_BuildView(view, 1);
            return;
        }
    }



    {extern int Port_FusionViews(int);int n=Port_FusionViews(-1);
     if(n==1||n==2)BtlCam_SetViewLayout(view,n==1?0:(side==0?1:2));
     else if(Battle_IsSplitScreen())BtlCam_SetLayout(1,0);}




    {




        extern s32 gPortExtraObjs;
        s32 k;


        for (k = 2; side == 1 && k < 2 + gPortExtraObjs; k++) {
            if (BtlCharApi_HasCamPriority(k) > BtlCharApi_HasCamPriority(objId)) {
                objId = k;
                break;
            }
        }
    }
    {

        extern s32 Port_Spectated(s32 p);
        extern s32 Port_FighterObjId(s32 i);
        s32 w = Port_Spectated(side);
        {extern int Port_FusionViews(int);if(Port_FusionViews(-1)>0)w=Port_Spectated(Port_FusionViews(side));}
        if(((Port_TagTourActive()&&Port_TagTourViews()==2)||Port_CoopPlayerViews()==2)){extern s32 Port_QuarterFighter(s32 q);w=Port_Spectated(Port_QuarterFighter(side));}
        /* Single-view tournament battles also follow the human socket.
           Skip spectator and fusion layouts. */
        if(side==0 && Port_TagTourActive() && Port_TagTourViews()==1){
            extern s32 Port_QuarterFighter(s32);
            extern int Port_FusionViews(int);
            int socket=0;while(socket<4 && Port_TagTourPadRoute(socket)<0)socket++;
            if(socket<4 && Port_FusionViews(-1)<=0)w=Port_Spectated(Port_QuarterFighter(socket));
        }
        extern int FreeViewActor(int);
        int actor=FreeViewActor(side);
        if(actor>=0){
            static int last[2]={-1,-1};
            extern void Port_GroundTrace(const char*,int,int,int,int);
            w=Port_Spectated(actor);
            objId=Port_FighterObjId(w);
            if(last[side]!=actor){
                last[side]=actor;
                Port_GroundTrace("free view/actor/subject/object",side,actor,w,objId);
            }
        }else if (w != side) {
            objId = w >= 2 ? Port_FighterObjId(w) : BattleSide_GetObjId(w);
        }
    }


    if (side == 0 || side == 1) {


        extern int Port_StoryCameraActor(void);
        extern s32 Port_FighterObjId(s32);
        int actor=Port_StoryCameraActor();
        if(actor>=0&&side==0)objId=Port_FighterObjId(actor);
        if(Port_TagTourActive() && side<Port_TagTourViews()){
            static int reports, last[2]={-1,-1},owner[2]={-2,-2};
            extern void Port_GroundTrace(const char*,int,int,int,int);
            int pad0=Port_TagTourPadRoute(0),pad1=Port_TagTourPadRoute(1);
            if(reports<160 && (last[side]!=objId||owner[0]!=pad0||owner[1]!=pad1)){reports++;
                Port_GroundTrace("tour camera view/object/pad0/pad1",side,objId,pad0,pad1);
                last[side]=objId;owner[0]=pad0;owner[1]=pad1;
            }
        }
        sPortViewObj[side] = objId;
    }

    BtlCharApi_GetCamPose(objId, &view->pos, &view->rot);
    view->priority = BtlCharApi_HasCamPriority(objId);

    {static s32 trace=-1,ticks[2];extern char*getenv(const char*);extern s32 Port_StoryActive(void);
     if(trace<0)trace=getenv("BT3_STORY_CAMERA_LOG")!=0;
     if(trace&&Port_StoryActive()&&(u32)side<2&&!(ticks[side]++%30)){
      extern void Port_Dbg3(const char*,s32,s32,s32,s32);
      Port_Dbg3("story view subject",side,objId,view->priority,(s32)view->pos.x);
      Port_Dbg3("story view position",side,(s32)view->pos.x,(s32)view->pos.y,(s32)view->pos.z);
     }}

    focusView17(view, objId); {extern int GiantShotView(int,Vec4*,Vec4*);GiantShotView(objId,&view->pos,&view->rot);} BtlCam_BuildView(view, 1);
}


s32 BtlCam_TraceStage(Vec4 *out, Vec4 *from, Vec4 *to, f32 *frac, s32 *hitObj) {
    Vec4 a;
    Vec4 b;
    struct {
        Vec4 a;
        Vec4 b;
        f32 radius;
    } seg;
    Vec4 hitPos;
    u8 unk[0x40];
    f32 t;
    s32 objA;
    s32 objB;
    s32 obj;
    s32 ret;
    f32 f;

    Vec4_Copy(out, from);
    if (Battle_GetWork()->flags & 0x2000) {
        if (frac != 0) {
            *frac = 0x800000p-23f;
        }
        return 0;
    }
    Vec4_Copy(&a, to);
    Vec4_Copy(&b, from);
    objA = BtlStage_FindZoneNear(-1, &a);
    objB = BtlStage_FindZoneNear(-1, &b);
    Vec4_Copy(&seg.a, &a);
    Vec4_Copy(&seg.b, &b);
    seg.radius = 0x800000p-22f;

    /* A zone boundary need not be the nearest occluder. Trace both
       endpoint zones from the same focus and retain the closest contact. */
    obj = objA;
    ret = 0;
    f = 1.f;
    for(int pass=0;pass<2;pass++){
        int zone=pass?objB:objA;
        if(zone<0 || (pass && objB==objA))continue;
        if(StgCol_TraceSphere(zone,&seg,&hitPos,&t,unk) && (!ret || t<f)){
            Vec4_Copy(out,&hitPos);
            ret=1; f=t; obj=zone;
        }
    }
    if (frac != 0) {
        *frac = f;
    }
    if (hitObj != 0) {
        *hitObj = obj;
    }
    return ret;
}


s32 BtlCam_GetDefaultView(void) {
    if (Battle_GetMode() == 8) {
        if (BattleSide_GetControl(0) != 0) {
            return BattleSide_GetControl(1) == 0 ? 1 : D_002FF280[0];
        }
        return 0;
    }
    if (BattleReplay_IsActive() != 0) {
        return BtlCharApi_GetMgrUnk134();
    }
    return 0;
}


void BtlCam_SetLayout(s32 split, s32 apply) {
    if (Battle_IsSplitScreen()) {
        BtlCamView * __ptr32 __uptr view = gBtlCam->cur;

        if (split != view->split) {
            if (split == 1) {
                BtlCam_SetViewLayout(view, view->index == 0 ? 1 : 2);
            } else {
                BtlCam_SetViewLayout(view, 0);
            }
            BtlCam_BuildView(gBtlCam->cur, apply);
        }
    }
}



/* Use the existing reverse angle only if both bodies are well outside
   the priority shot and the other camera actually sees a fighter. */
static int duelVisible(View*v,Vec4*p,int margin){
 extern s32 Mtx_ProjectPoint(s32*,Mtx44*,Vec4*);
 s32 scr[4] __attribute__((aligned(16)));
 for(int i=0;i<2;i++)for(int h=0;h<3;h++){
    Vec4 at=p[i];at.y-=9.f*h;
    Mtx_ProjectPoint(scr,&v->world2screen,&at);
    if(scr[3]>0 && scr[0]>=0x7000-margin && scr[0]<0x9000+margin &&
       scr[1]>=0x7200-margin && scr[1]<0x8e00+margin)return 1;
 }
 return 0;
}
static int duelPriority(int idx){
 extern int DuelSubjects(Vec4*);
 Vec4 p[2] __attribute__((aligned(16)));
 if((unsigned)idx>1||Battle_IsSplitScreen()||!DuelSubjects(p))return idx;
 if(!duelVisible(&gBtlCam->views[idx].view,p,512)&&duelVisible(&gBtlCam->views[1-idx].view,p,-160)){
    static int reports;
    extern void Port_GroundTrace(const char*,int,int,int,int);
    if(reports<8){reports++;Port_GroundTrace("duel recovery from/to/priority/alt",idx,1-idx,gBtlCam->views[idx].priority,gBtlCam->views[1-idx].priority);}
    return 1-idx;
 }
 return idx;
}
s32 BtlCam_GetPriorityView(void) {
    s32 best = -1;
    s32 bestPri = -9999;
    s32 count = 0;
    s32 i;

    for (i = 0; i < 2; i++) {
        s32 pri = gBtlCam->views[i].priority;

        if (bestPri < pri) {
            bestPri = pri;
            best = i;
            count = 1;
        } else if (pri == bestPri) {
            count++;
        }
    }
    if (count >= 2) {
        if (bestPri > 0) {
            return duelPriority(BtlCam_GetDefaultView());
        }
        return -1;
    }
    return bestPri>0?duelPriority(best):best;
}


void BtlCam_SelectView(s32 idx) {
    gBtlCam->cur = &gBtlCam->views[idx];
    gBtlCamView = &gBtlCam->cur->view;
}


void BtlCam_ApplyView(s32 scissor) {



    {extern int Port_StoryPiercingCamera(void*,void*);static View impact;Vec4 eye,rot;
     extern int DFView(Vec4*,Vec4*);extern int Port_FlightCam(Vec4*,Vec4*);if(gDemoCam&&(DFView(&eye,&rot)||Port_FlightCam(&eye,&rot)||Port_StoryPiercingCamera(&eye,&rot))){impact=gDemoCam->view;View_SetTransform(&impact.world2view,&impact.world2view2,&eye,&rot);View_UpdateMatrices(&impact,&eye);gDemoCam->view=impact;View_Apply(&gDemoCam->view,scissor);gBtlCamView=&gDemoCam->view;return;}}




    {extern int Port_StoryApplyFixedCamera(void);if(Port_StoryApplyFixedCamera()){DemoCam_Update();gBtlCamView=&gDemoCam->view;return;}}

    View_Apply(&gBtlCam->cur->view, scissor);
}


extern int Port_NetView(void);




extern s32 Mtx_ProjectPoint(s32 *out, Mtx44 *m, Vec4 *pos);
s32 Port_ProjectPoint(Vec4 *pos, s32 *x, s32 *y) {
    s32 scr[4] __attribute__((aligned(16)));

    if (gBtlCamView == 0) {
        return 0;
    }
    Mtx_ProjectPoint(scr, &gBtlCamView->world2screen, pos);
    *x = scr[0];
    *y = scr[1];
    return scr[3] > 0;
}


s32 BtlCam_UpdateOverride(void) {
    s32 ret = 0;
    s32 idx;

    if(afterSpecial>0)afterSpecial--;
    if (!Battle_IsSplitScreen() || BattleReplay_IsActive() != 0) {
        idx = BtlCam_GetPriorityView();
        if (idx < 0) {
            idx = BtlCam_GetDefaultView();
            if(afterSpecial>0)idx=duelPriority(idx);
        }
        BtlCam_SelectView(idx);
        ret = 1;
        BtlCam_ApplyView(1);
        BtlCam_SetLayout(0, 1);
    } else {
        idx = BtlCam_GetPriorityView();

        {

            extern s32 Port_QuadMode(void);
            if (Port_QuadMode()) {
                idx = -1;
            }
        }



        if (idx < 0) {
            idx = Port_NetView();
        }

        if (idx >= 0) {
            BtlCam_SelectView(idx);
            ret = 1;
            BtlCam_SetLayout(0, 1);
        }
    }



    {extern int Port_StoryApplyFixedCamera(void);Port_StoryApplyFixedCamera();}

    if (DemoCam_IsActive() != 0) {
        afterSpecial=25;
        DemoCam_Update();
        ret = 1;
    }
    return ret;
}


void DbgCam_Init(void) {
    memset(&gDbgCamView, 0, sizeof(View));
    View_InitLayout(&gDbgCamView, 0);
}


void DbgCam_Update(View *view, Vec4 *pos, Vec4 *rot, s32 pad, f32 speed) {
    Mtx44 axes;
    Vec4 move;
    Vec4 tmp;
    Pad * __ptr32 __uptr p = &gPad[pad];
    f32 x = 0x0p0f;
    f32 y = 0x0p0f;
    f32 z = 0x0p0f;
    s32 pan;

    if (view == 0) {
        view = &gDbgCamView;
    }
    pan = 0;
    if (p->gameHeld & 0x00004000) {
        pan = 1;
    }
    if (p->gameLeft[0] > 0xccccccp-27f || p->gameLeft[0] < (-0xccccccp-27f)) {
        x = p->gameLeft[0] * 0x800000p-24f + x;
    }
    if (p->gameLeft[1] > 0xccccccp-27f || p->gameLeft[1] < (-0xccccccp-27f)) {
        y += p->gameLeft[1] * 0x800000p-24f;
    }
    if (p->gameRight[1] > 0xccccccp-27f || p->gameRight[1] < (-0xccccccp-27f)) {
        z += p->gameRight[1] * 0x800000p-24f;
    }
    if (gDbgCamLocked != 0) {
        x = 0x0p0f;
        pan = 0;
        y = 0x0p0f;
        z = 0x0p0f;
    }
    memset(&move, 0, sizeof(Vec4));
    memset(&tmp, 0, sizeof(Vec4));
    Mtx_InverseRT(&axes, &view->world2view2);
    if (pan) {
        Vec4_Scale(&tmp, (Vec4 * __ptr32 __uptr )axes.m[0], x * speed);
        Vec4_Add(&move, &move, &tmp);
        Vec4_Scale(&tmp, (Vec4 * __ptr32 __uptr )axes.m[1], y * speed);
        Vec4_Add(&move, &move, &tmp);
    }
    Vec4_Scale(&tmp, (Vec4 * __ptr32 __uptr )axes.m[2], -z * speed);
    Vec4_Add(&move, &move, &tmp);
    Vec4_Add(pos, pos, &move);
    if (!pan) {
        rot->x -= y * 0xa3d70ap-28f;
        rot->y += x * 0xa3d70ap-28f;
        if (rot->x < (-0xc8f5c2p-23f)) {
            rot->x = (-0xc8f5c2p-23f);
        }
        if (rot->x > 0xc8f5c2p-23f) {
            rot->x = 0xc8f5c2p-23f;
        }
        if (rot->y < (-0xc90fdap-22f)) {
            rot->y += 0xc90fdap-21f;
        }
        if (rot->y > 0xc90fdap-22f) {
            rot->y -= 0xc90fdap-21f;
        }
    }
    View_SetTransform(&view->world2view, &view->world2view2, pos, rot);
    View_UpdateMatrices(view, pos);
    View_Apply(view, 1);
}


void DbgCam_SetLocked(s32 locked) {
    gDbgCamLocked = locked;
}


void CamShake_Add(CamShake *shake, f32 strength, f32 time) {
    s32 i;

    for (i = 0; i < 4; i++) {
        if (shake->time[i] <= time && shake->strength[i] <= strength) {
            shake->time[i] = time;
            shake->strength[i] = strength;
            return;
        }
        if (time <= shake->time[i] && strength <= shake->strength[i]) {
            break;
        }
    }
}


void CamShake_Tick(CamShake *shake) {
    s32 i;

    for (i = 0; i < 4; i++) {
        shake->time[i] -= 0x888888p-28f;
        if (shake->time[i] < 0x0p0f) {
            shake->time[i] = 0x0p0f;
            shake->strength[i] = 0x0p0f;
        }
    }
}


void CamShake_Calc(CamShake *shake, Vec4 *posOfs, Vec4 *rotOfs) {
    f32 strength = 0x0p0f;
    f32 time = 0x0p0f;
    f32 amp;
    s32 i;

    for (i = 0; i < 4; i++) {
        if (strength < shake->strength[i]) {
            time = shake->time[i];
            strength = shake->strength[i];
        }
    }
    Vec4_SetZeroW1(posOfs);
    Vec4_SetZero(rotOfs);
    if (strength > 0x0p0f) {
        amp = time * 0xccccccp-28f * strength;
        if (amp > 0xccccccp-27f) {
            amp = 0xccccccp-27f;
        }
        rotOfs->x = ((Port_Rand() & 0xFF) - 0x7F) * 0x800000p-30f * amp;
        rotOfs->y = ((Port_Rand() & 0xFF) - 0x7F) * 0x800000p-30f * amp;
        posOfs->x = ((Port_Rand() & 0xFF) - 0x7F) * 0x800000p-24f * amp;
        posOfs->y = ((Port_Rand() & 0xFF) - 0x7F) * 0x800000p-24f * amp;
        posOfs->z = ((Port_Rand() & 0xFF) - 0x7F) * 0x800000p-24f * amp;
    }
}


f32 CamShake_GetTime(CamShake *shake) {
    f32 time = 0x0p0f;
    f32 strength = 0x0p0f;
    s32 i;

    for (i = 0; i < 4; i++) {
        if (strength < shake->strength[i]) {
            time = shake->time[i];
            strength = shake->strength[i];
        }
    }
    return time;
}





static Mtx44 sModHudMatrices[4];
static s32 sModHudCameraCount, sModHudCameraMask;
void Port_ModHudResetViews(void){sModHudCameraCount=sModHudCameraMask=0;}
void Port_ModHudCaptureView(s32 q,s32 count){
 if(q<0||q>=4||count<1||count>4||!gBtlCamView)return;
 if(q==0){sModHudCameraMask=0;sModHudCameraCount=count;}
 sModHudMatrices[q]=gBtlCamView->world2screen;sModHudCameraMask|=1<<q;
}
static View *Port_ModHudDemoView(void){

 if(gDemoCam&&(gDemoCam->fixed||(gDemoCam->anim&&(gDemoCam->flags&1)&&!(gDemoCam->flags&2))))return &gDemoCam->view;
 return 0;
}
s32 Port_ModHudViewCount(void){
 extern s32 Port_QuadMode(void),Port_HudPartCount(void);
 if(sModHudCameraCount>0&&sModHudCameraMask==((1<<sModHudCameraCount)-1))return sModHudCameraCount;
 if(Port_ModHudDemoView())return 1;
 if(Port_QuadMode())return Port_HudPartCount();
 return Battle_IsSplitScreen()&&BtlCam_GetPriorityView()<0?2:1;
}
s32 Port_ModHudProject(s32 q,Vec4 *pos,s32 *x,s32 *y){
 extern s32 Port_QuadMode(void);s32 scr[4] __attribute__((aligned(16)));s32 idx;View * __ptr32 __uptr demo=Port_ModHudDemoView();
 if(!gBtlCam||q<0||q>=Port_ModHudViewCount())return 0;
 if(sModHudCameraMask&(1<<q)){
  Mtx_ProjectPoint(scr,&sModHudMatrices[q],pos);if(scr[3]<=0)return 0;*x=scr[0];*y=scr[1];
 }else if(demo){
  Mtx_ProjectPoint(scr,&demo->world2screen,pos);if(scr[3]<=0)return 0;*x=scr[0];*y=scr[1];
 }else if(Port_QuadMode()){
  if(!Port_QuarterProject(q,pos,x,y))return 0;
 }else{
  idx=Port_ModHudViewCount()==1?BtlCam_GetPriorityView():q;if(idx<0)idx=BtlCam_GetDefaultView();if(idx<0||idx>1)idx=0;
  Mtx_ProjectPoint(scr,&gBtlCam->views[idx].view.world2screen,pos);if(scr[3]<=0)return 0;*x=scr[0];*y=scr[1];
 }
 *x=(*x-0x7000)/16;*y=(*y-0x7200)/16;return 1;
}



s32 Port_ModHudProjectFine(s32 q,Vec4 *pos,s32 *x,s32 *y){
 extern s32 Port_QuadMode(void);s32 scr[4] __attribute__((aligned(16)));s32 idx;View * __ptr32 __uptr demo=Port_ModHudDemoView();
 if(!gBtlCam||q<0||q>=Port_ModHudViewCount())return 0;
 if(sModHudCameraMask&(1<<q)){
  Mtx_ProjectPoint(scr,&sModHudMatrices[q],pos);if(scr[3]<=0)return 0;*x=scr[0];*y=scr[1];
 }else if(demo){
  Mtx_ProjectPoint(scr,&demo->world2screen,pos);if(scr[3]<=0)return 0;*x=scr[0];*y=scr[1];
 }else if(Port_QuadMode()){
  if(!Port_QuarterProject(q,pos,x,y))return 0;
 }else{
  idx=Port_ModHudViewCount()==1?BtlCam_GetPriorityView():q;if(idx<0)idx=BtlCam_GetDefaultView();if(idx<0||idx>1)idx=0;
  Mtx_ProjectPoint(scr,&gBtlCam->views[idx].view.world2screen,pos);if(scr[3]<=0)return 0;*x=scr[0];*y=scr[1];
 }
 *x-=0x7000;*y-=0x7200;return 1;
}

/* Correct only the rendered position. Preserve the native chase eye for the next tick. */
void CameraClearWall(Vec4 *eye,Vec4 *target,Vec4 *rot,int actor){
    extern int Port_NetActive(void),BtlSeq_GetState(void);
    extern float CameraWallFraction(Vec4*,Vec4*);
    extern char *getenv(const char*);
    extern void Port_Dbg3(const char*,int,int,int,int);
    int phase=BtlSeq_GetState();
    if((Battle_GetWork()->flags&0x2000)||(phase!=3 && phase!=4)||Port_NetActive()||BattleReplay_IsActive())return;
    extern float CameraRimLift(Vec4*,Vec4*);
    float lift=CameraRimLift(eye,target);
    if(lift>.01f){
        Vec4 trial=*eye,clear;
        trial.y-=lift;
        BtlCam_TraceStage(&clear,&trial,target,0,0);
        float dx=target->x-clear.x,dz=target->z-clear.z;
        float span=Port_sqrtf(dx*dx+dz*dz);
        if(clear.y<eye->y && span>1.f && CameraWallFraction(target,&clear)>=1.f){
            *eye=clear;
            rot->x=Port_atan2f(eye->y-target->y,span);
            rot->y=Port_atan2f(dx,dz);
            if(getenv("BT3_HEAPCHK"))Port_Dbg3("rim camera actor lift100",actor,(int)(100*lift),0,0);
            return;
        }
    }
    if(phase!=3)return; /* KO hold: only lift out of dynamic terrain. */
    float f=CameraWallFraction(target,eye);
    if(!(f<1.f))return;
    float x=eye->x-target->x,y=eye->y-target->y,z=eye->z-target->z;
    float len=Port_sqrtf(x*x+y*y+z*z);
    if(!(len>1.f))return;
    float k=f-2.f/len;
    if(k<0.f)k=0.f;
    Vec4 best=*target;
    best.x+=k*x;best.y+=k*y;best.z+=k*z;
    float distance=k*len;
    int choice=0;
    /* Tight corners need room for the fighter. Prefer a small turn, test both
       shoulders and keep the normal swept sphere test for floor and props. */
    for(int i=1;i<=4 && distance<len*.62f;i++){
        float angle=(i<=2?.94f:1.75f)*(i&1?1.f:-1.f);
        float sn=Port_sinf(angle),cs=Port_cosf(angle);
        Vec4 trial=*eye,hit;
        trial.x=target->x+x*cs-z*sn;trial.z=target->z+z*cs+x*sn;
        BtlCam_TraceStage(&hit,&trial,target,0,0);
        float dx=hit.x-target->x,dy=hit.y-target->y,dz=hit.z-target->z;
        float room=Port_sqrtf(dx*dx+dy*dy+dz*dz);
        if(room>distance+1.f && room<=len+.1f && CameraWallFraction(target,&hit)>=1.f){
            best=hit;distance=room;choice=i;
        }
    }
    if(distance<.1f)return;
    *eye=best;
    x=target->x-eye->x;z=target->z-eye->z;
    rot->y=Port_atan2f(x,z);
    rot->x=Port_atan2f(eye->y-target->y,Port_sqrtf(x*x+z*z));
    if(getenv("BT3_HEAPCHK"))Port_Dbg3("wall camera actor fraction1000 angle distance",actor,(int)(1000*f),choice,(int)distance);
}

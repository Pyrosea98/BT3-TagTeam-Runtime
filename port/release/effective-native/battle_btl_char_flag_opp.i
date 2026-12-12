# 1 "/src/src/battle/btl_char_flag_opp.c"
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
# 1 "/src/src/battle/btl_char_flag_opp.c" 2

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
# 3 "/src/src/battle/btl_char_flag_opp.c" 2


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
# 6 "/src/src/battle/btl_char_flag_opp.c" 2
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
# 7 "/src/src/battle/btl_char_flag_opp.c" 2

# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 9 "/src/src/battle/btl_char_flag_opp.c" 2
# 1 "include/battle/btl_char_flag.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_char_flag.h" 2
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
# 6 "include/battle/btl_char_flag.h" 2
# 45 "include/battle/btl_char_flag.h"
typedef struct BtlFlagSound {
              s32 handle;
              s32 id;
              u8 kind;
} BtlFlagSound;

typedef struct BtlFlagSoundSet {
               BtlFlagSound slot[4];
               s32 next;
} BtlFlagSoundSet;


typedef struct BtlFlagSndParam {
                      f32 near;
                      f32 far;
                      s32 id;
                      s8 owner;
                      u8 kind;
} BtlFlagSndParam;


typedef struct BtlFlagSndReq {
               Vec4 pos;
               BtlFlagSndParam p;
} BtlFlagSndReq;

typedef struct BtlFlagSndReqList {
               BtlFlagSndReq req[4];
               s32 count;
} BtlFlagSndReqList;


typedef struct BtlClashA {
               s32 timer;
               s32 winner;
               s32 lead;
               f32 bias;
               Vec4 mid;
} BtlClashA;


typedef struct BtlClashB {
              s32 timer;
              s32 winner;
} BtlClashB;


typedef struct BtlClashC {
                      s32 level;
                      s32 count;
                      s32 path;
                      s32 point;
                      s32 hold;
                      s32 pick;
                      s32 prevPick;
} BtlClashC;


typedef struct BtlClashPath {
              s32 end;
              f32 * __ptr32 __uptr points;
              s32 first;
} BtlClashPath;


typedef struct BtlFlagBits {
                       u64 frame;
                       u8 once[8];
} BtlFlagBits;


typedef struct BtlFlagPose {
                      Vec4 pos;
                      Vec4 rot;
                      Vec4 unk20;
                      Vec4 unk30;
                      Vec4 vel;
                      u8 unk50[0x64 - 0x50];
                      f32 unk64;
                      u8 unk68[0x94 - 0x68];
                      f32 yaw;
} BtlFlagPose;


typedef struct BtlFlagChr {
                 s32 player;
                 s32 pad;
                 s32 side;
                 s32 objId;
                 u8 unk10[0x950 - 0x10];
                 s32 prevAction;
                 u8 unk954[0x964 - 0x954];
                 s32 unk964;
                 s32 unk968;
                 u8 unk96C[0xD88 - 0x96C];
                 s32 unkD88;
                 u8 unkD8C[0xE4C - 0xD8C];
                 s32 clashCountA;
                 s32 clashCountB;
                 u8 unkE54[0xE58 - 0xE54];
                 s32 unkE58;
                 u8 unkE5C[0xFB0 - 0xE5C];
                 s32 unkFB0;
                 u8 unkFB4[0x1084 - 0xFB4];
                 u8 stage;
                 u8 held[0x28];
                 u8 pulse[0x28];
                 u8 prevHeld[0x28];
                 u8 prevPulse[0x28];
                 u8 stamp[0x13D];
                 u8 unk1262[0x1538 - 0x1262];
                 BtlFlagBits bits;
                 u8 unk1548[0x15A0 - 0x1548];
                 Vec4 unk15A0;
                 u8 unk15B0[0x1600 - 0x15B0];
} BtlFlagChr;


typedef struct BtlFlagRoster {
               s32 count;
               BtlFlagChr * __ptr32 __uptr chars;
               BtlFlagSoundSet * __ptr32 __uptr sounds;
               BtlFlagSoundSet * __ptr32 __uptr loopSounds;
               u8 unk10[0x40 - 0x10];
               s32 clashState;
               u8 unk44[0x50 - 0x44];
               BtlClashA clashA;
               BtlClashB clashB;
               u8 unk78[0x7C - 0x78];
               BtlClashC clashC;
               u8 unk98[0xA0 - 0x98];
               BtlFlagSndReqList snd;
} BtlFlagRoster;


s32 BtlClash_BothInClashA(void);
void BtlClash_HoldClashA(s32 player);
s32 BtlClash_BothInActionFA(void);
void BtlClash_EndActionFA(s32 player);
s32 BtlClash_BothInActionFB(void);
s32 BtlClash_BothInActionFC(void);
void BtlClash_EndActionFC(s32 player);
void BtlClash_SetOrbitCut(s32 player, s32 type);
void BtlClash_SetMidCut(Vec4 *mid, f32 bias);
void BtlClash_SetPathCut(s32 n);
f32 BtlClash_CalcBias(s32 lead);
s32 BtlClash_UpdateA(s32 state);
s32 BtlClash_UpdateB(s32 state);
s32 BtlClash_UpdateC(s32 state);
void BtlClash_Update(void);


BtlFlagSoundSet *BtlCharSnd_GetSet(BtlFlagChr *chr);
BtlFlagSoundSet *BtlCharSnd_GetLoopSet(BtlFlagChr *chr);
s32 BtlCharSnd_IsLoopPlaying(s32 player, s32 kind, s32 id);
s32 BtlCharSnd_IsRequested(s32 owner, s32 kind, s32 id);
void BtlCharSnd_Request(Vec4 *pos, s32 owner, s32 kind, f32 near, f32 far, s32 id);
void BtlCharSnd_StoreHandle(BtlFlagSoundSet *set, s32 handle, s32 player, s32 kind, s32 id, s32 force);
void BtlCharSnd_StopUnrequestedLoops(BtlFlagChr *chr);
void BtlCharSnd_CalcVolPan(Vec4 *pos, s32 *vol, s32 *pan, f32 near, f32 far);
void BtlCharSnd_Init(void);
void BtlCharSnd_ClearRequests(void);
void BtlCharSnd_PlayRequests(void);
void BtlCharSnd_RequestAt(Vec4 *pos, s32 kind, s32 id, f32 near, f32 far);
void BtlCharSnd_PlayCommon(BtlFlagChr *chr, s32 id);
void BtlCharSnd_PlayCommonFar(BtlFlagChr *chr, s32 id);
void BtlCharSnd_PlayBank8(BtlFlagChr *chr, s32 id);
void BtlCharSnd_PlayOwn(BtlFlagChr *chr, s32 id);
void BtlCharSnd_PlayStream(BtlFlagChr *chr, s32 id);
void BtlCharSnd_PlayVoice(BtlFlagChr *chr, s32 line);
void BtlCharSnd_PlayTechSounds(BtlFlagChr *chr);
void BtlCharSnd_Stop(BtlFlagChr *chr, s32 kind, s32 id);
void BtlCharSnd_StopCommon(BtlFlagChr *chr, s32 id);
void BtlCharSnd_StopOwn(BtlFlagChr *chr, s32 id);
s32 BtlCharSnd_GetBankMask(s32 kind);


void BtlChar_PromoteFlags(BtlFlagChr *chr, u8 stage);
void BtlChar_SetStage(BtlFlagChr *chr, u8 stage);
u32 BtlChar_GetStage(BtlFlagChr *chr);
void BtlChar_SetHeldFlag(BtlFlagChr *chr, u32 n);
void BtlChar_ClearFlag(BtlFlagChr *chr, u32 n);
void BtlChar_ClearFlagRange(BtlFlagChr *chr, u32 a, u32 b);
void BtlChar_ToggleHeldFlag(BtlFlagChr *chr, u32 n);
void BtlChar_SetFlag(BtlFlagChr *chr, u32 n);
s32 BtlChar_TestFlag(BtlFlagChr *chr, u32 n);
s32 BtlChar_TestPrevFlag(BtlFlagChr *chr, u32 n);
s32 BtlChar_IsFlagRaised(BtlFlagChr *chr, u32 n);
s32 BtlChar_IsFlagDropped(BtlFlagChr *chr, u32 n);
void BtlChar_UpdateLockOn(BtlFlagChr *chr);
void BtlChars_UpdateSightFlag(void);
void BtlChar_SetOnceBit(BtlFlagChr *chr, s32 n);
s32 BtlChar_TestOnceBit(BtlFlagChr *chr, s32 n);
void BtlChar_SetFrameBits(BtlFlagChr *chr, u64 bits);
void BtlChar_RaiseFirstClash(BtlFlagChr *chr);


void BtlOpp_GetTargetPos(BtlFlagChr *chr, Vec4 *out);
void BtlOpp_GetSnapPos(BtlFlagChr *chr, Vec4 *out, s32 slot);
void BtlOpp_GetTargetRot(BtlFlagChr *chr, Vec4 *out);
void BtlOpp_GetSnapRot(BtlFlagChr *chr, Vec4 *out, s32 slot);
f32 BtlOpp_GetTargetYaw(BtlFlagChr *chr);
void BtlOpp_GetDelta(BtlFlagChr *chr, Vec4 *out);
void BtlOpp_GetPoseVec30(BtlFlagChr *chr, Vec4 *out);
void BtlOpp_GetVelocity(BtlFlagChr *chr, Vec4 *out);
f32 BtlOpp_GetDistance(BtlFlagChr *chr);
f32 BtlOpp_GetDistanceXZ(BtlFlagChr *chr);
f32 BtlOpp_GetGapXZ(BtlFlagChr *chr);
f32 BtlOpp_GetYaw(BtlFlagChr *chr);
f32 BtlOpp_GetYawFromFacing(BtlFlagChr *chr);
f32 BtlOpp_GetYawFromItsFacing(BtlFlagChr *chr);
f32 BtlOpp_GetPitch(BtlFlagChr *chr);
f32 BtlOpp_GetPitchAdjusted(BtlFlagChr *chr);
f32 BtlOpp_GetHalfHeightDiff(BtlFlagChr *chr);
f32 BtlOpp_GetRadius(BtlFlagChr *chr);
s32 BtlOpp_GetParamByte2(BtlFlagChr *chr);
f32 BtlOpp_GetHeight(BtlFlagChr *chr);
f32 BtlOpp_GetObjUnkFFC(BtlFlagChr *chr);
s32 BtlOpp_GetParamWord0(BtlFlagChr *chr);
s32 BtlOpp_GetPlayer(BtlFlagChr *chr);
s32 BtlOpp_GetObjId(BtlFlagChr *chr);
void *BtlOpp_GetObj(BtlFlagChr *chr);
s32 BtlOpp_GetSeenAction(BtlFlagChr *chr);
s32 BtlOpp_GetSeenUnk964(BtlFlagChr *chr);
f32 BtlOpp_GetObjUnkFF8(BtlFlagChr *chr);
void BtlOpp_GetUnk15A0(BtlFlagChr *chr, Vec4 *out);
void BtlOpp_GetNodePos(BtlFlagChr *chr, s32 node, Vec4 *out);
void BtlOpp_GetObjVecFA0(BtlFlagChr *chr, Vec4 *out);
s32 BtlOpp_GetUnkD88(BtlFlagChr *chr);
f32 BtlOpp_GetClosingTime(BtlFlagChr *chr);
s32 BtlOpp_HasAbility(BtlFlagChr *chr, s32 arg);
f32 BtlOpp_GetUnk20F318(BtlFlagChr *chr);
s32 BtlOpp_GetClashCountB(BtlFlagChr *chr);
void BtlOpp_MirrorFlags(BtlFlagChr *chr);
# 10 "/src/src/battle/btl_char_flag_opp.c" 2






extern f32 Port_atan2f(f32 y, f32 x);
extern f32 Mathf_Asin(f32 x);
extern void Vec4_Copy(Vec4 *dst, Vec4 *src);
extern void Vec4_Sub(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec4_Scale(Vec4 *dst, Vec4 *src, f32 scale);
extern f32 Vec3_Dot(Vec4 *a, Vec4 *b);
extern f32 Vec3_Length(Vec4 *v);
extern f32 BtlUtil_WrapAngle(f32 a);
extern f32 BtlUtil_LengthXZ(Vec4 *v);
extern f32 BtlUtil_MaxF(f32 a, f32 b);
extern BtlFlagChr *BtlChar_Get(s32 i);
extern BtlFlagPose *BtlChar_GetPos(BtlFlagChr *chr);
extern void *BtlChar_GetObj(BtlFlagChr *chr);
extern s32 BtlChar_IsDead(BtlFlagChr *chr);
extern void *BtlObj_Get(s32 id);
extern void ChrCam_EndCut(BtlFlagChr *chr);
extern void BtlChar_GetSnapPos(BtlFlagChr *chr, Vec4 *out, s32 slot);
extern void BtlChar_GetSnapRot(BtlFlagChr *chr, Vec4 *out, s32 slot);
extern s32 BtlMember_HasAbility(BtlFlagChr *chr, s32 arg);
extern s32 BtlAct_GetCurrent(BtlFlagChr *chr);
extern s32 BtlAct_IsTechniqueId(s32 action);
extern f32 BtlCharApi_GetHeight(s32 objId);
extern f32 BtlCharApi_GetBodyUnkFF8(s32 objId);
extern f32 BtlCharApi_GetCenterHeight(s32 objId);
extern void BtlCharApi_GetNodePos(s32 objId, s32 node, Vec4 *out);
extern f32 BtlCharApi_GetRadius(s32 objId);
extern s32 BtlCharApi_IsInSkill(s32 objId);
extern s32 BtlParam_GetUnk0(BtlFlagChr *chr);
extern s32 BtlParam_GetUnk2(BtlFlagChr *chr);
extern f32 BtlParam_GetUnkC7Scale(BtlFlagChr *chr);
# 65 "/src/src/battle/btl_char_flag_opp.c"
extern s32 BtlChar_GetCount(void);
extern int Port_FightTeam(int k);

s32 gPortTarget[16] = { 1, 0 };
static s32 sPortTargetHold[16];
extern s32 Port_ClashPartner(s32 i);
s32 Port_Team(s32 i) {
    extern s32 Port_StoryTeam(s32 actor, s32 team);
    return ({ __auto_type __r2l1 = (i < 2 ? i : Port_FightTeam(i - 2)); __auto_type __r2l2 = (i); Port_StoryTeam(__r2l2, __r2l1); });
}
s32 Port_IsEnemy(s32 a, s32 b) {
    extern int BulmaGuest(int),BulmaGuestOpponent(int,int); if(BulmaGuest(a)||BulmaGuest(b))return BulmaGuestOpponent(a,b); return a != b && Port_Team(a) != Port_Team(b);
}
# 87 "/src/src/battle/btl_char_flag_opp.c"
extern s32 Port_SequencePartner(s32 i);
static s32 Port_InSequence(s32 i) {
    s32 action = BtlAct_GetCurrent(BtlChar_Get(i));
    s32 cur = gPortTarget[i];

    if (Port_SequencePartner(i) >= 0) {
        return 1;
    }
    if (!((action >= 0x12D && action <= 0x12F) || action >= 0x133)) {
        return 0;
    }
    return (u32)cur < (u32)BtlChar_GetCount() && cur != i;
}
void Port_TargetHit(s32 attacker, s32 victim) {



    if ((u32)attacker < (u32)BtlChar_GetCount() && (u32)victim < (u32)BtlChar_GetCount() &&
        Port_IsEnemy(attacker, victim)) {

        if ((Port_ClashPartner(attacker) >= 0 && Port_ClashPartner(attacker) != victim) ||
            (Port_ClashPartner(victim) >= 0 && Port_ClashPartner(victim) != attacker)) {
            return;
        }
        if (!Port_InSequence(attacker)) {
            gPortTarget[attacker] = victim;
            sPortTargetHold[attacker] = 120;
        }
        if (Port_InSequence(victim)) {
            return;
        }



        gPortTarget[victim] = attacker;
        sPortTargetHold[victim] = 60;
    }
}
# 137 "/src/src/battle/btl_char_flag_opp.c"
static s32 sPortLock[16];
static s32 sPortLockAuto[16];

static s32 sPortLockNew[16];
static s32 sPortWatch[16] = { -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1 };

static s32 sPortWatchWait[16];
extern s32 BattleSide_IsCpu(s32 side);
extern s32 BtlInput_IsPressed(BtlFlagChr *chr, u32 mask);
extern s32 Port_ProjectPoint(Vec4 *pos, s32 *x, s32 *y);
extern int Port_TargetTestFlick(int i);
extern void Port_TargetLog(int i, int target, int x, int locked);
static int sControlOwner[16],sControlTarget[16],sControlNotice[16];
void Port_TakeoverReset(void){int i;for(i=0;i<16;i++)sControlOwner[i]=sControlTarget[i]=sControlNotice[i]=0;}


int Port_StoryHumanActor(void){int i;for(i=0;i<BtlChar_GetCount()&&i<16;i++)if(Port_TargetHuman(i))return i;return -1;}
void Port_StoryHandControl(int to){int from,i;s32 pad;void Port_TakeoverApply(void*);extern void Port_SpectateLog(int p,int fighter,int why);
 if((u32)to>=16||to>=BtlChar_GetCount())return;from=-1;
 for(i=0;i<BtlChar_GetCount()&&i<16;i++)if(i!=to&&Port_TargetHuman(i)&&Port_Team(i)==Port_Team(to)){from=i;break;}
 if(from<0)return;pad=BtlChar_Get(from)->pad;if((u32)pad>=4)return;
 sControlOwner[from]=1;sControlOwner[to]=pad+2;
 for(i=0;i<16;i++)if(sControlTarget[i]==from+1)sControlTarget[i]=to+1;
 sControlTarget[from]=to+1;sControlTarget[to]=0;sPortWatch[to]=-1;sPortWatchWait[to]=0;sControlNotice[to]=3*30;
 Port_TakeoverApply(BtlChar_Get(from));Port_TakeoverApply(BtlChar_Get(to));
 {extern void BtlInput_Init(void*),BtlAct_ClearQueue(void*);BtlInput_Init(BtlChar_Get(to));BtlAct_ClearQueue(BtlChar_Get(to));}
 {int j;
  for(j=0;j<2;j++){BtlFlagChr* __ptr32 __uptr c=BtlChar_Get(j?to:from);ChrCam_EndCut(c);BtlChar_ClearFlag(c,0xCC);BtlChar_ClearFlag(c,0xDC);BtlChar_ClearFlag(c,0xD3);}
 }
 Port_SpectateLog(from,to,3);}

s32 Port_StoryR3Pressed(void){int i;extern u32 Port_PadPressed(s32);
 for(i=0;i<BtlChar_GetCount()&&i<16;i++)if(Port_TargetHuman(i)){
  int p=BtlChar_Get(i)->pad;if((u32)p<4&&(Port_PadPressed(p)&0x00000004))return 1;
 }return 0;
}
void Port_TakeoverApply(void*actor){int i=*(int* __ptr32 __uptr )actor;if((u32)i>=16)return;
 if(sControlOwner[i]){*(int* __ptr32 __uptr )((u8* __ptr32 __uptr )actor+0x1278)=sControlOwner[i]==1;if(sControlOwner[i]>=2)*(int* __ptr32 __uptr )((u8* __ptr32 __uptr )actor+4)=sControlOwner[i]-2;}
}
s32 Port_TargetHuman(s32 i) {
    if((u32)i<16&&sControlOwner[i])return sControlOwner[i]>=2;
    extern int Port_FightPad(int k);
    if (i == 0 || i == 1) {
        return !BattleSide_IsCpu(i) || (i == 0 && Port_TargetTestFlick(-1));
    }
    return i >= 2 && i < BtlChar_GetCount() && Port_FightPad(i - 2) >= 0;
}

s32 Port_ModClashActionForPad(s32 pad) {
    extern BtlFlagRoster * __ptr32 __uptr gBtlChars;s32 i;
    if(gBtlChars==0||(u32)pad>=4)return -1;
    for(i=0;i<BtlChar_GetCount();i++){
        BtlFlagChr* __ptr32 __uptr chr=BtlChar_Get(i);int move,attack,act;
        if(!chr||!Port_TargetHuman(i))continue;act=BtlAct_GetCurrent(chr);
        if(!(act==0xFA||(act>=0x130&&act<=0x132)))continue;
        if(Port_FusionControlPads(i,&move,&attack)){if(attack==pad)return act;}
        else if(chr->pad==pad)return act;
    }
    return -1;
}

s32 Port_TargetLocked(s32 i) {
    return (u32)i < 16 && sPortLock[i] != 0;
}
static s32 Port_LockValid(s32 i) {
    s32 l = sPortLock[i] - 1;

    return l >= 0 && l < BtlChar_GetCount() && Port_IsEnemy(i, l) && !BtlChar_IsDead(BtlChar_Get(l));
}

static s32 Port_NextOnScreen(s32 i, s32 dir) {
    s32 count = BtlChar_GetCount(), k, best = -1, wrap = -1, cx = 0x8000, cy, x, y;
    s32 cur = Port_LockValid(i) ? sPortLock[i] - 1 : gPortTarget[i];
    s32 bestD = 0, wrapD = 0, d;
    Vec4 pos;

    if ((u32)cur < (u32)count) {
        ({ __auto_type __r2l3 = (&pos); __auto_type __r2l4 = (BtlChar_Get(cur)); BtlChar_GetSnapPos(__r2l4, __r2l3, 6); });
        if (!Port_ProjectPoint(&pos, &cx, &cy)) {
            cx = 0x8000;
        }
    }
    for (k = 0; k < count; k++) {
        if (k == cur || !Port_IsEnemy(i, k) || BtlChar_IsDead(BtlChar_Get(k))) {
            continue;
        }
        ({ __auto_type __r2l5 = (&pos); __auto_type __r2l6 = (BtlChar_Get(k)); BtlChar_GetSnapPos(__r2l6, __r2l5, 6); });
        if (!Port_ProjectPoint(&pos, &x, &y)) {
            x = cx + dir * 0x100000;
        }
        d = (x - cx) * dir;
        if (d >= 0 && (best < 0 || d < bestD)) {
            best = k;
            bestD = d;
        }
        if (wrap < 0 || d < wrapD) {
            wrap = k;
            wrapD = d;
        }
    }
    return best >= 0 ? best : wrap;
}
static void Port_TargetChoose(s32 i) {
    BtlFlagChr * __ptr32 __uptr me = BtlChar_Get(i);
    s32 dir, n, x = 0, y;
    Vec4 pos;

    if (!Port_TargetHuman(i)) {
        return;
    }
    dir = BtlInput_IsPressed(me, 0x400) ? 1 : BtlInput_IsPressed(me, 0x100) ? -1 : Port_TargetTestFlick(i);
    if (dir != 0) {
        n = Port_NextOnScreen(i, dir);
        if (n >= 0) {
            sPortLock[i] = n + 1;
            sPortLockNew[i] = 1;
            sPortLockAuto[i] = 0;
            ({ __auto_type __r2l7 = (&pos); __auto_type __r2l8 = (BtlChar_Get(n)); BtlChar_GetSnapPos(__r2l8, __r2l7, 6); });
            Port_ProjectPoint(&pos, &x, &y);
            Port_TargetLog(i, n, x, 1);
        }
    }
    if (sPortLock[i] != 0 && !Port_LockValid(i)) {
        Port_TargetLog(i, sPortLock[i] - 1, 0, 0);
        sPortLock[i] = 0;
        sPortLockNew[i] = 0;
    }


    if (sPortLock[i] == 0) {
        s32 count = BtlChar_GetCount(), k, best = -1;
        f32 bestDist = 0x0p0f, dist;
        Vec4 d;

        for (k = 0; k < count; k++) {
            if (!Port_IsEnemy(i, k) || BtlChar_IsDead(BtlChar_Get(k))) {
                continue;
            }
            ({ __auto_type __r2l9 = (&BtlChar_GetPos(me)->pos); __auto_type __r2l10 = (&BtlChar_GetPos(BtlChar_Get(k))->pos); __auto_type __r2l11 = (&d); Vec4_Sub(__r2l11, __r2l10, __r2l9); });
            dist = Vec3_Length(&d);
            if (best < 0 || dist < bestDist) {
                best = k;
                bestDist = dist;
            }
        }
        if (best >= 0) {
            sPortLock[i] = best + 1;
            sPortLockNew[i] = 1;
            sPortLockAuto[i] = 1;
        }
    }
}




static s32 Port_InSequence(s32 i);
s32 Port_CamTarget(s32 i) {
    if (BtlChar_GetCount() < 3 || !Port_TargetHuman(i) || !Port_LockValid(i) || Port_InSequence(i) ||
        Port_ClashPartner(i) >= 0 || BtlAct_IsTechniqueId(BtlAct_GetCurrent(BtlChar_Get(i)))) {
        return gPortTarget[i];
    }
    return sPortLock[i] - 1;
}

s32 gPortCamOf = -1;

static void Port_CamTargetLog(s32 i) {
    static s32 lastCam[2] = { -1, -1 }, lastGame[2] = { -1, -1 };
    extern void Port_CamFollowLog(int i, int cam, int game, int action);

    if (i < 2 && Port_TargetHuman(i) && (Port_CamTarget(i) != lastCam[i] || gPortTarget[i] != lastGame[i])) {
        lastCam[i] = Port_CamTarget(i);
        lastGame[i] = gPortTarget[i];
        ({ __auto_type __r2l12 = (BtlAct_GetCurrent(BtlChar_Get(i))); __auto_type __r2l13 = (lastGame[i]); __auto_type __r2l14 = (lastCam[i]); __auto_type __r2l15 = (i); Port_CamFollowLog(__r2l15, __r2l14, __r2l13, __r2l12); });
    }
}



extern void BtlCharApi_GetNodePos(s32 objId, s32 node, Vec4 *out);
s32 Port_TargetMark(s32 p, Vec4 *head, Vec4 *feet, s32 *locked) {
    s32 t = Port_CamTarget(p);

    if (BtlChar_GetCount() < 3 || !Port_TargetHuman(p) || (u32)t >= (u32)BtlChar_GetCount() ||
        !Port_IsEnemy(p, t) || BtlChar_IsDead(BtlChar_Get(t))) {
        return 0;
    }
    ({ __auto_type __r2l16 = (head); __auto_type __r2l17 = (BtlChar_Get(t)->objId); BtlCharApi_GetNodePos(__r2l17, 0x30, __r2l16); });
    *feet = BtlChar_GetPos(BtlChar_Get(t))->pos;
    *locked = sPortLock[p] == t + 1 && !sPortLockAuto[p];
    return 1;
}

void Port_TargetReset(void) {
    s32 i;

    for (i = 0; i < 16; i++) {
        gPortTarget[i] = i == 0 ? 1 : 0;
        sPortWatch[i] = -1;
        sPortWatchWait[i] = 0;
        sPortTargetHold[i] = 0;
        sPortLock[i] = 0;
        sPortLockNew[i] = 0;
        sPortLockAuto[i] = 0;
    }
    gPortCamOf = -1;
}







extern s32 Pad_IsPressed(s32 pad, u32 mask);
extern s32 BattleSide_GetPad(s32 side);

static s32 Port_WatchOk(s32 p, s32 k) {
    return k != p && (u32)k < (u32)BtlChar_GetCount() && !BtlChar_IsDead(BtlChar_Get(k));
}

static s32 Port_WatchNext(s32 p, s32 cur) {
    s32 count = BtlChar_GetCount(), order[16], n = 0, k, at = -1;

    for (k = 0; k < count && n < 16; k++) {
        if (k != p && !Port_IsEnemy(p, k)) {
            order[n++] = k;
        }
    }
    for (k = 0; k < count && n < 16; k++) {
        if (k != p && Port_IsEnemy(p, k)) {
            order[n++] = k;
        }
    }
    for (k = 0; k < n; k++) {
        if (order[k] == cur) {
            at = k;
        }
    }
    for (k = 1; k <= n; k++) {
        s32 c = order[(at + k + n) % n];
        if (Port_WatchOk(p, c)) {
            return c;
        }
    }
    return -1;
}
extern void Port_SpectateLog(int p, int fighter, int why);
extern int Port_NetActive(void),BattleReplay_IsActive(void),BtlSeq_GetState(void),Port_Setting(const char*,int);
extern Pad *Port_Pad(s32);
static int Port_TakeoverCandidate(int p){int t;BtlFlagChr* __ptr32 __uptr c;


 if(Port_NetActive()||BattleReplay_IsActive()||BtlSeq_GetState()!=3||!Port_Setting("spectator_takeover_enabled",1)||(u32)p>=16||!Port_TargetHuman(p)||!BtlChar_IsDead(BtlChar_Get(p)))return -1;
 t=sPortWatch[p];if(t<0||t>=BtlChar_GetCount()||Port_TargetHuman(t)||Port_IsEnemy(p,t)||BtlChar_IsDead(BtlChar_Get(t)))return -1;
 c=BtlChar_Get(t);{extern int Port_StoryActive(void),Port_StorySceneParked(int);if(Port_StoryActive()&&Port_StorySceneParked(t))return -1;}{extern int BtlChar_IsFrozen(void*),ChrCam_IsCutActive(void*);if(BtlChar_IsFrozen(c)||ChrCam_IsCutActive(c))return -1;}
 return t;
}
int Port_TakeoverHud(int who){int p;if(Port_NetActive()||BattleReplay_IsActive())return 0;
 if((u32)who<16&&sControlNotice[who]>0&&Port_Setting("show_takeover_confirmation",1))return 2;
 if(!Port_Setting("show_takeover_hints",1))return 0;
 for(p=0;p<BtlChar_GetCount()&&p<16;p++)if(sPortWatch[p]==who&&Port_TakeoverCandidate(p)==who)return 1;
 return 0;
}
static void Port_UpdateSpectate(void) {
    extern u32 Port_PadPressed(s32 pad);
    s32 p;

    for (p = 0; p < BtlChar_GetCount() && p < 16; p++) {
        s32 was = sPortWatch[p];
        if(sControlNotice[p]>0)sControlNotice[p]--;
        if(!Port_Setting("spectate_fallen_fighters",1)){sPortWatch[p]=-1;sPortWatchWait[p]=0;continue;}
        if (BtlChar_GetCount() < 3 || !Port_TargetHuman(p) || !BtlChar_IsDead(BtlChar_Get(p))) {
            sPortWatch[p] = -1;
            sPortWatchWait[p] = 0;
            continue;
        }
        if (sPortWatchWait[p] < 60) {
            sPortWatchWait[p]++;
            continue;
        }
        if (sPortWatch[p] < 0 || !Port_WatchOk(p, sPortWatch[p])) {
            sPortWatch[p] = Port_WatchNext(p, sPortWatch[p]);
            if (sPortWatch[p] != was) {
                Port_SpectateLog(p, sPortWatch[p], was < 0 ? 0 : 1);
            }
        } else {
            s32 pad = BtlChar_Get(p)->pad;
            int t=Port_TakeoverCandidate(p);
            {extern int Port_StoryActive(void);if(t>=0&&Port_StoryActive()){Port_StoryHandControl(t);continue;}}
            if(t>=0&&(u32)pad<4&&(Port_Pad(pad)->held&0x00000100)&&(Port_PadPressed(pad)&0x00008000)){
             int seconds=Port_Setting("takeover_confirmation_seconds",3);if(seconds<1)seconds=1;if(seconds>10)seconds=10;
             sControlOwner[p]=1;sControlOwner[t]=pad+2;
             {int q;for(q=0;q<16;q++)if(sControlTarget[q]==p+1)sControlTarget[q]=t+1;}
             sControlTarget[p]=t+1;sControlTarget[t]=0;sPortWatch[t]=-1;sPortWatchWait[t]=0;sControlNotice[p]=0;sControlNotice[t]=seconds*30;
             Port_TakeoverApply(BtlChar_Get(p));Port_TakeoverApply(BtlChar_Get(t));
             {extern void BtlInput_Init(void*),BtlAct_ClearQueue(void*);BtlInput_Init(BtlChar_Get(t));BtlAct_ClearQueue(BtlChar_Get(t));}
             Port_SpectateLog(p,t,3);continue;
            }
            if ((u32)pad < 4 && (Port_PadPressed(pad) & 0x0004)) {
                sPortWatch[p] = Port_WatchNext(p, sPortWatch[p]);
                Port_SpectateLog(p, sPortWatch[p], 2);
            }
        }
    }
}

s32 Port_Spectated(s32 p) {
    {extern int Port_FusionViewOwner(int);p=Port_FusionViewOwner(p);}

    extern int Port_AssistView(int);s32 subject=p,assist;
    if((u32)p<16&&sControlTarget[p]>0&&sControlTarget[p]<=BtlChar_GetCount())subject=sControlTarget[p]-1;
    if((u32)subject<16&&sPortWatch[subject]>=0&&sPortWatch[subject]<BtlChar_GetCount())subject=sPortWatch[subject];
    assist=Port_AssistView(subject);return assist>=0?assist:subject;
}







s32 Port_HudFighter(s32 side) {
    {extern int Port_FusionViews(int);int n=Port_FusionViews(-1);if(n>0){int who=Port_FusionViews(side);return n==1&&side==1?Port_CamTarget(who):who;}}
    s32 me, w, t;

    if(((Port_TagTourActive()&&Port_TagTourViews()==2)||Port_CoopPlayerViews()==2)){extern s32 Port_QuarterFighter(s32 q);return Port_Spectated(Port_QuarterFighter(side));}
    if (BtlChar_GetCount() < 3 || (side != 0 && side != 1)) {
        return side;
    }
    {

        extern s32 Port_QuadMode(void);
        if (Port_QuadMode()) {
            return Port_Spectated(Port_QuarterFighter(side));
        }
    }
    if (Port_TargetHuman(0) && Port_TargetHuman(1)) {
        return Port_Spectated(side);
    }
    me = !Port_TargetHuman(0) && Port_TargetHuman(1) ? 1 : 0;
    w = Port_Spectated(me);
    if (side == me) {
        return w;
    }
    t = w == me ? Port_CamTarget(me) : gPortTarget[w];
    return (u32)t < (u32)BtlChar_GetCount() && t != w ? t : side;
}





s32 Port_QuadMode(void) {
    {extern int Port_FusionViews(int);int n=Port_FusionViews(-1);if(n>0)return n>2;}
    extern s32 Battle_IsSplitScreen(void);
    extern int Port_FightPad(int k);
    s32 k;

    if (BtlChar_GetCount() < 3 || !Battle_IsSplitScreen() || Port_CoopPlayerViews()==2 || (Port_TagTourActive()&&Port_TagTourViews()<3)) {
        return 0;
    }
    for (k = 2; k < BtlChar_GetCount(); k++) {
        if (Port_FightPad(k - 2) >= 0) {
            return 1;
        }
    }
    return 0;
}


s32 Port_QuadThree(void) {
    {extern int Port_FusionViews(int);int n=Port_FusionViews(-1);if(n>0)return n==3;}
    s32 k;

    if (!Port_QuadMode()) {
        return 0;
    }
    for (k = 0; k < BtlChar_GetCount(); k++) {
        if (Port_TargetHuman(k) && BtlChar_Get(k)->pad == 3) {
            return 0;
        }
    }
    return 1;
}
s32 Port_QuarterFighter(s32 q) {
    {extern int Port_FusionViews(int);if(Port_FusionViews(-1)>0)return Port_FusionViews(q);}
    s32 slot[4] = { -1, -1, -1, -1 }, k, n;

    for (k = 0; k < BtlChar_GetCount(); k++) {
        s32 pad = BtlChar_Get(k)->pad;
        if (Port_TargetHuman(k) && (u32)pad < 4 && slot[pad] < 0) {
            slot[pad] = k;
        }
    }
    for (n = 0; n < 4; n++) {
        if (slot[n] >= 0) {
            continue;
        }
        if (n < 2 && slot[0] != n && slot[1] != n && slot[2] != n && slot[3] != n) {
            slot[n] = n;
            continue;
        }
        for (k = 0; k < BtlChar_GetCount() && slot[n] < 0; k++) {
            if (slot[0] != k && slot[1] != k && slot[2] != k && slot[3] != k) {
                slot[n] = k;
            }
        }
    }
    return (u32)q < 4 && slot[q] >= 0 ? slot[q] : 0;
}


s32 Port_SpectateOf(s32 i) {
    s32 p;

    for (p = 0; i >= 0 && p < BtlChar_GetCount() && p < 16; p++) {
        if (sPortWatch[p] == i) {
            return 1;
        }
    }
    return 0;
}

void Port_UpdateTarget(void) {
    s32 count = BtlChar_GetCount();
    s32 i, k;

    Port_UpdateSpectate();
    if (count < 3) {
        gPortTarget[0] = 1;
        gPortTarget[1] = 0;
        return;
    }
    for (i = 0; i < count && i < 16; i++) {
        BtlFlagChr * __ptr32 __uptr me = BtlChar_Get(i);
        s32 cur = gPortTarget[i];
        s32 best = -1;
        f32 bestDist = 0x0p0f, curDist = (-0x800000p-23f);
        Vec4 d;

        if (cur >= count || !Port_IsEnemy(i, cur) || (cur >= 0 && BtlChar_IsDead(BtlChar_Get(cur)))) {
            cur = -1;
        }
        Port_TargetChoose(i);


        if (Port_SequencePartner(i) >= 0) {
            gPortTarget[i] = Port_SequencePartner(i);
            sPortTargetHold[i] = 120;
            continue;
        }


        if (Port_ClashPartner(i) >= 0) {
            gPortTarget[i] = Port_ClashPartner(i);
            sPortTargetHold[i] = 120;
            continue;
        }






        if (cur >= 0 && (BtlAct_IsTechniqueId(BtlAct_GetCurrent(me)) ||
                         BtlAct_GetCurrent(me) >= 0x133)) {
            sPortTargetHold[i] = 120;
            continue;
        }
        if (Port_LockValid(i)) {
            gPortTarget[i] = sPortLock[i] - 1;
            sPortTargetHold[i] = 0;
            sPortLockNew[i] = 0;
            continue;
        }


        if (cur >= 0 && sPortTargetHold[i] > 0) {
            sPortTargetHold[i]--;
            continue;
        }
        for (k = 0; k < count; k++) {
            f32 dist;

            if (!Port_IsEnemy(i, k) || BtlChar_IsDead(BtlChar_Get(k))) {
                continue;
            }
            ({ __auto_type __r2l18 = (&BtlChar_GetPos(me)->pos); __auto_type __r2l19 = (&BtlChar_GetPos(BtlChar_Get(k))->pos); __auto_type __r2l20 = (&d); Vec4_Sub(__r2l20, __r2l19, __r2l18); });
            dist = Vec3_Length(&d);
            if (k == cur) {
                curDist = dist;
            }
            if (best < 0 || dist < bestDist) {
                best = k;
                bestDist = dist;
            }
        }
        if (best < 0) {

            if (cur < 0) {
                for (k = 0; k < count; k++) {
                    if (Port_IsEnemy(i, k)) {
                        cur = k;
                        break;
                    }
                }
                gPortTarget[i] = cur >= 0 ? cur : (i == 0 ? 1 : 0);
            }
            continue;
        }
        if (curDist < 0x0p0f || bestDist < curDist * 0xc00000p-24f) {
            gPortTarget[i] = best;
        }
    }
    for (i = 0; i < 2 && i < count; i++) {
        Port_CamTargetLog(i);
    }
}






void BtlOpp_GetTargetPos(BtlFlagChr *chr, Vec4 *out) {
    ({ __auto_type __r2l21 = (out); __auto_type __r2l22 = (BtlChar_Get((chr)->player == gPortCamOf ? Port_CamTarget((chr)->player) : gPortTarget[(chr)->player])); BtlChar_GetSnapPos(__r2l22, __r2l21, 6); });
}


void BtlOpp_GetSnapPos(BtlFlagChr *chr, Vec4 *out, s32 slot) {
    ({ __auto_type __r2l23 = (slot); __auto_type __r2l24 = (out); __auto_type __r2l25 = (BtlChar_Get((chr)->player == gPortCamOf ? Port_CamTarget((chr)->player) : gPortTarget[(chr)->player])); BtlChar_GetSnapPos(__r2l25, __r2l24, __r2l23); });
}


void BtlOpp_GetTargetRot(BtlFlagChr *chr, Vec4 *out) {
    ({ __auto_type __r2l26 = (out); __auto_type __r2l27 = (BtlChar_Get((chr)->player == gPortCamOf ? Port_CamTarget((chr)->player) : gPortTarget[(chr)->player])); BtlChar_GetSnapRot(__r2l27, __r2l26, 6); });
}


void BtlOpp_GetSnapRot(BtlFlagChr *chr, Vec4 *out, s32 slot) {
    ({ __auto_type __r2l28 = (slot); __auto_type __r2l29 = (out); __auto_type __r2l30 = (BtlChar_Get((chr)->player == gPortCamOf ? Port_CamTarget((chr)->player) : gPortTarget[(chr)->player])); BtlChar_GetSnapRot(__r2l30, __r2l29, __r2l28); });
}


f32 BtlOpp_GetTargetYaw(BtlFlagChr *chr) {
    Vec4 rot;

    ({ __auto_type __r2l31 = (&rot); __auto_type __r2l32 = (BtlChar_Get((chr)->player == gPortCamOf ? Port_CamTarget((chr)->player) : gPortTarget[(chr)->player])); BtlChar_GetSnapRot(__r2l32, __r2l31, 6); });
    return rot.y;
}


void BtlOpp_GetDelta(BtlFlagChr *chr, Vec4 *out) {
    Vec4 pos;

    BtlOpp_GetTargetPos(chr, &pos);
    ({ __auto_type __r2l33 = (&BtlChar_GetPos(chr)->pos); __auto_type __r2l34 = (&pos); __auto_type __r2l35 = (out); Vec4_Sub(__r2l35, __r2l34, __r2l33); });
}


void BtlOpp_GetPoseVec30(BtlFlagChr *chr, Vec4 *out) {
    ({ __auto_type __r2l36 = (&BtlChar_GetPos(BtlChar_Get((chr)->player == gPortCamOf ? Port_CamTarget((chr)->player) : gPortTarget[(chr)->player]))->unk30); __auto_type __r2l37 = (out); Vec4_Copy(__r2l37, __r2l36); });
}


void BtlOpp_GetVelocity(BtlFlagChr *chr, Vec4 *out) {
    ({ __auto_type __r2l38 = (&BtlChar_GetPos(BtlChar_Get((chr)->player == gPortCamOf ? Port_CamTarget((chr)->player) : gPortTarget[(chr)->player]))->vel); __auto_type __r2l39 = (out); Vec4_Copy(__r2l39, __r2l38); });
}


f32 BtlOpp_GetDistance(BtlFlagChr *chr) {
    Vec4 d;

    BtlOpp_GetDelta(chr, &d);
    return Vec3_Length(&d);
}


f32 BtlOpp_GetDistanceXZ(BtlFlagChr *chr) {
    Vec4 d;

    BtlOpp_GetDelta(chr, &d);
    return BtlUtil_LengthXZ(&d);
}


f32 BtlOpp_GetGapXZ(BtlFlagChr *chr) {
    f32 d = BtlOpp_GetDistanceXZ(chr);

    d -= BtlCharApi_GetRadius(chr->objId);
    d -= BtlOpp_GetRadius(chr);
    return BtlUtil_MaxF(d, 0x0p0f);
}


f32 BtlOpp_GetYaw(BtlFlagChr *chr) {
    Vec4 d;

    BtlOpp_GetDelta(chr, &d);
    if (__builtin_fabsf(d.x) < 0xd1b717p-37f && __builtin_fabsf(d.z) < 0xd1b717p-37f) {
        return 0x0p0f;
    }
    return Port_atan2f(d.x, d.z);
}


f32 BtlOpp_GetYawFromFacing(BtlFlagChr *chr) {
    f32 yaw = BtlOpp_GetYaw(chr);
    BtlFlagPose * __ptr32 __uptr pose = BtlChar_GetPos(chr);

    return BtlUtil_WrapAngle(yaw - BtlUtil_WrapAngle(pose->rot.y + BtlChar_GetPos(chr)->unk64));
}


f32 BtlOpp_GetYawFromItsFacing(BtlFlagChr *chr) {
    f32 yaw = BtlOpp_GetYaw(chr);

    return BtlUtil_WrapAngle(yaw - BtlOpp_GetTargetYaw(chr));
}


f32 BtlOpp_GetPitch(BtlFlagChr *chr) {
    Vec4 d;
    f32 len;
    f32 pitch;

    BtlOpp_GetDelta(chr, &d);
    len = Vec3_Length(&d);
    pitch = 0x0p0f;
    if (0x83126ep-33f < len) {
        Vec4_Scale(&d, &d, 0x800000p-23f / len);
        pitch = -Mathf_Asin(d.y);
    }
    return pitch;
}


f32 BtlOpp_GetPitchAdjusted(BtlFlagChr *chr) {
    Vec4 d;
    f32 len;
    f32 pitch;

    BtlOpp_GetDelta(chr, &d);
    d.y += BtlOpp_GetHalfHeightDiff(chr);
    len = Vec3_Length(&d);
    pitch = 0x0p0f;
    if (0x83126ep-33f < len) {
        Vec4_Scale(&d, &d, 0x800000p-23f / len);
        pitch = -Mathf_Asin(d.y);
    }
    return pitch;
}


f32 BtlOpp_GetHalfHeightDiff(BtlFlagChr *chr) {
    BtlFlagChr * __ptr32 __uptr opp = BtlChar_Get((chr)->player == gPortCamOf ? Port_CamTarget((chr)->player) : gPortTarget[(chr)->player]);
    f32 own = BtlCharApi_GetHeight(chr->objId);

    return own * 0x800000p-24f - BtlCharApi_GetHeight(opp->objId) * 0x800000p-24f;
}


f32 BtlOpp_GetRadius(BtlFlagChr *chr) {
    return BtlCharApi_GetRadius(BtlChar_Get((chr)->player == gPortCamOf ? Port_CamTarget((chr)->player) : gPortTarget[(chr)->player])->objId);
}


s32 BtlOpp_GetParamByte2(BtlFlagChr *chr) {
    return BtlParam_GetUnk2(BtlChar_Get((chr)->player == gPortCamOf ? Port_CamTarget((chr)->player) : gPortTarget[(chr)->player]));
}


f32 BtlOpp_GetHeight(BtlFlagChr *chr) {
    return BtlCharApi_GetHeight(BtlChar_Get((chr)->player == gPortCamOf ? Port_CamTarget((chr)->player) : gPortTarget[(chr)->player])->objId);
}


f32 BtlOpp_GetObjUnkFFC(BtlFlagChr *chr) {
    return BtlCharApi_GetCenterHeight(BtlChar_Get((chr)->player == gPortCamOf ? Port_CamTarget((chr)->player) : gPortTarget[(chr)->player])->objId);
}


s32 BtlOpp_GetParamWord0(BtlFlagChr *chr) {
    return BtlParam_GetUnk0(BtlChar_Get((chr)->player == gPortCamOf ? Port_CamTarget((chr)->player) : gPortTarget[(chr)->player]));
}


s32 BtlOpp_GetPlayer(BtlFlagChr *chr) {
    return BtlChar_Get((chr)->player == gPortCamOf ? Port_CamTarget((chr)->player) : gPortTarget[(chr)->player])->player;
}


s32 BtlOpp_GetObjId(BtlFlagChr *chr) {
    return BtlChar_Get((chr)->player == gPortCamOf ? Port_CamTarget((chr)->player) : gPortTarget[(chr)->player])->objId;
}


void *BtlOpp_GetObj(BtlFlagChr *chr) {
    return BtlChar_GetObj(BtlChar_Get((chr)->player == gPortCamOf ? Port_CamTarget((chr)->player) : gPortTarget[(chr)->player]));
}


s32 BtlOpp_GetSeenAction(BtlFlagChr *chr) {
    BtlFlagChr * __ptr32 __uptr opp = BtlChar_Get((chr)->player == gPortCamOf ? Port_CamTarget((chr)->player) : gPortTarget[(chr)->player]);

    if (BtlChar_GetStage(chr) < 6 || BtlChar_GetStage(opp) < 6) {
        return opp->prevAction;
    }
    return BtlAct_GetCurrent(opp);
}


s32 BtlOpp_GetSeenUnk964(BtlFlagChr *chr) {
    BtlFlagChr * __ptr32 __uptr opp = BtlChar_Get((chr)->player == gPortCamOf ? Port_CamTarget((chr)->player) : gPortTarget[(chr)->player]);

    if (BtlChar_GetStage(chr) < 6 || BtlChar_GetStage(opp) < 6) {
        return opp->unk968;
    }
    return opp->unk964;
}


f32 BtlOpp_GetObjUnkFF8(BtlFlagChr *chr) {
    return BtlCharApi_GetBodyUnkFF8(BtlChar_Get((chr)->player == gPortCamOf ? Port_CamTarget((chr)->player) : gPortTarget[(chr)->player])->objId);
}


void BtlOpp_GetUnk15A0(BtlFlagChr *chr, Vec4 *out) {
    BtlFlagChr * __ptr32 __uptr opp = BtlChar_Get((chr)->player == gPortCamOf ? Port_CamTarget((chr)->player) : gPortTarget[(chr)->player]);

    Vec4_Copy(out, &opp->unk15A0);
}


void BtlOpp_GetNodePos(BtlFlagChr *chr, s32 node, Vec4 *out) {
    ({ __auto_type __r2l40 = (out); __auto_type __r2l41 = (node); __auto_type __r2l42 = (BtlChar_Get((chr)->player == gPortCamOf ? Port_CamTarget((chr)->player) : gPortTarget[(chr)->player])->objId); BtlCharApi_GetNodePos(__r2l42, __r2l41, __r2l40); });
}


void BtlOpp_GetObjVecFA0(BtlFlagChr *chr, Vec4 *out) {
    ({ __auto_type __r2l43 = (*(Vec4 * __ptr32 __uptr * __ptr32 __uptr )((u8 * __ptr32 __uptr )BtlObj_Get(BtlChar_Get((chr)->player == gPortCamOf ? Port_CamTarget((chr)->player) : gPortTarget[(chr)->player])->objId) + 0xFA0)); __auto_type __r2l44 = (out); Vec4_Copy(__r2l44, __r2l43); });
}


s32 BtlOpp_GetUnkD88(BtlFlagChr *chr) {
    return BtlChar_Get((chr)->player == gPortCamOf ? Port_CamTarget((chr)->player) : gPortTarget[(chr)->player])->unkD88;
}


f32 BtlOpp_GetClosingTime(BtlFlagChr *chr) {
    Vec4 pos;
    Vec4 vel;
    Vec4 oppPos;
    Vec4 oppVel;
    Vec4 d;
    Vec4 dir;
    f32 dist;
    f32 speed;
    f32 rel;
    f32 eps;

    ({ __auto_type __r2l45 = (&BtlChar_GetPos(chr)->pos); __auto_type __r2l46 = (&pos); Vec4_Copy(__r2l46, __r2l45); });
    eps = 0x83126ep-33f;
    BtlOpp_GetTargetPos(chr, &oppPos);
    Vec4_Sub(&d, &oppPos, &pos);
    dist = Vec3_Length(&d);
    if (dist < eps) {
        return 0x0p0f;
    }
    Vec4_Scale(&dir, &d, 0x800000p-23f / dist);
    ({ __auto_type __r2l47 = (&BtlChar_GetPos(chr)->vel); __auto_type __r2l48 = (&vel); Vec4_Copy(__r2l48, __r2l47); });
    BtlOpp_GetVelocity(chr, &oppVel);
    speed = Vec3_Dot(&vel, &dir);
    if (speed < 0x0p0f) {
        return 0x989680p0f;
    }
    rel = speed - Vec3_Dot(&oppVel, &dir);
    if (rel < eps) {
        return 0x989680p0f;
    }
    return dist / rel;
}


s32 BtlOpp_HasAbility(BtlFlagChr *chr, s32 arg) {
    return ({ __auto_type __r2l49 = (arg); __auto_type __r2l50 = (BtlChar_Get((chr)->player == gPortCamOf ? Port_CamTarget((chr)->player) : gPortTarget[(chr)->player])); BtlMember_HasAbility(__r2l50, __r2l49); });
}


f32 BtlOpp_GetUnk20F318(BtlFlagChr *chr) {
    return BtlParam_GetUnkC7Scale(BtlChar_Get((chr)->player == gPortCamOf ? Port_CamTarget((chr)->player) : gPortTarget[(chr)->player]));
}


s32 BtlOpp_GetClashCountB(BtlFlagChr *chr) {
    return BtlChar_Get((chr)->player == gPortCamOf ? Port_CamTarget((chr)->player) : gPortTarget[(chr)->player])->clashCountB;
}



static s32 Port_AnyEnemyStands(s32 i) {
    s32 k;
    for (k = 0; k < BtlChar_GetCount(); k++) {
        if (Port_IsEnemy(i, k) && !BtlChar_IsDead(BtlChar_Get(k))) {
            return 1;
        }
    }
    return 0;
}



void BtlOpp_MirrorFlags(BtlFlagChr *chr) {
    BtlFlagChr * __ptr32 __uptr opp;
# 959 "/src/src/battle/btl_char_flag_opp.c"
    if (BtlChar_GetCount() > 2) {
        s32 t = gPortTarget[chr->player];
        opp = BtlChar_Get((u32)t < (u32)BtlChar_GetCount() && t != chr->player ? t : chr->player == 0 ? 1 : 0);
    } else

    if (chr->player == 0) {
        opp = BtlChar_Get(1);
    } else {
        opp = BtlChar_Get(0);
    }
    BtlChar_ClearFlagRange(chr, 0xAC, 0xB9);
    if (BtlChar_TestFlag(opp, 0xB)) {
        BtlChar_SetHeldFlag(chr, 0xAC);
    }
    if (BtlChar_TestFlag(opp, 0x1A)) {
        BtlChar_SetHeldFlag(chr, 0xAD);
    }
    if (BtlChar_TestFlag(opp, 0x3F)) {
        BtlChar_SetHeldFlag(chr, 0xAE);
    }
    if (BtlChar_TestFlag(opp, 0x85)) {
        BtlChar_SetHeldFlag(chr, 0xB3);
    }
    if (BtlAct_IsTechniqueId(BtlAct_GetCurrent(opp))) {
        BtlChar_SetHeldFlag(chr, 0xAF);
    }
    if (BtlCharApi_IsInSkill(opp->objId)) {
        BtlChar_SetHeldFlag(chr, 0xB0);
    }

    if (BtlChar_GetCount() > 2 ? !Port_AnyEnemyStands(chr->player) : BtlChar_IsDead(opp)) {



        BtlChar_SetHeldFlag(chr, 0xB1);
    }
    if (BtlChar_TestFlag(opp, 0xCC)) {
        BtlChar_SetHeldFlag(chr, 0xB4);
    }
    if (BtlChar_TestFlag(opp, 0x26)) {
        BtlChar_SetHeldFlag(chr, 0xB2);
    }
    if (BtlChar_TestFlag(opp, 0x27)) {
        ChrCam_EndCut(chr);
    }
    if (BtlChar_TestFlag(opp, 0x90)) {
        BtlChar_SetFlag(chr, 0xB5);
    }
    if (BtlChar_TestFlag(opp, 0x16)) {
        BtlChar_SetFlag(chr, 0xB6);
    }
    if (BtlChar_TestFlag(opp, 0x17)) {
        BtlChar_SetFlag(chr, 0xB7);
    }
    if (BtlChar_TestFlag(opp, 0x28)) {
        BtlChar_SetFlag(chr, 0xD6);
    }
    if (BtlChar_TestFlag(opp, 0xDC)) {
        BtlChar_SetFlag(chr, 0xB8);
    }
    if (BtlChar_TestFlag(opp, 0x92)) {
        BtlChar_SetFlag(chr, 0xB9);
    }
}


void Port_ReviveSpectator(s32 who){
 if((u32)who<16){sPortWatch[who]=-1;sPortWatchWait[who]=0;sPortTargetHold[who]=0;}
}

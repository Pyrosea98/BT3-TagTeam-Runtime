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
static int dt,dk,dead,koTick,koKind,hit[16],until[16],cd[16],req[16],lastAct[16],testStep;
void Port_TakeoverReset(void){extern void DFReset(void);DFReset();dt=testStep=0;dk=dead=-1;for(int j=0;j<16;j++){hit[j]=-1;until[j]=cd[j]=req[j]=lastAct[j]=0;}int i;for(i=0;i<16;i++)sControlOwner[i]=sControlTarget[i]=sControlNotice[i]=0;}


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
extern int BulmaGuest(int);
static int PlayerRosterCount(void){
 int n=BtlChar_GetCount();
 return n>2&&BulmaGuest(n-1)?n-1:n;
}
s32 Port_TargetHuman(s32 i) {
    if(BulmaGuest(i))return 0;
    if((u32)i<16&&sControlOwner[i])return sControlOwner[i]>=2;
    extern int Port_FightPad(int k);
    if (i == 0 || i == 1) {
        return !BattleSide_IsCpu(i) || (i == 0 && Port_TargetTestFlick(-1));
    }
    return i >= 2 && i < PlayerRosterCount() && Port_FightPad(i - 2) >= 0;
}

s32 Port_ModClashActionForPad(s32 pad) {
    extern BtlFlagRoster * __ptr32 __uptr gBtlChars;s32 i;
    if(gBtlChars==0||(u32)pad>=4)return -1;
    for(i=0;i<PlayerRosterCount();i++){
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

    return l >= 0 && l < PlayerRosterCount() && Port_IsEnemy(i, l) && !BtlChar_IsDead(BtlChar_Get(l));
}

static s32 Port_NextOnScreen(s32 i, s32 dir) {
    s32 count = PlayerRosterCount(), k, best = -1, wrap = -1, cx = 0x8000, cy, x, y;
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
        s32 count = PlayerRosterCount(), k, best = -1;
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
    if (PlayerRosterCount() < 3 || !Port_TargetHuman(i) || !Port_LockValid(i) || Port_InSequence(i) ||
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

    if (PlayerRosterCount() < 3 || !Port_TargetHuman(p) || (u32)t >= (u32)PlayerRosterCount() ||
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
    return k != p && (u32)k < (u32)PlayerRosterCount() && !BtlChar_IsDead(BtlChar_Get(k));
}

static s32 Port_WatchNext(s32 p, s32 cur) {
    s32 count = PlayerRosterCount(), order[16], n = 0, k, at = -1;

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
 t=sPortWatch[p];if(t<0||t>=PlayerRosterCount()||Port_TargetHuman(t)||Port_IsEnemy(p,t)||BtlChar_IsDead(BtlChar_Get(t)))return -1;
 c=BtlChar_Get(t);{extern int Port_StoryActive(void),Port_StorySceneParked(int);if(Port_StoryActive()&&Port_StorySceneParked(t))return -1;}{extern int BtlChar_IsFrozen(void*),ChrCam_IsCutActive(void*);if(BtlChar_IsFrozen(c)||ChrCam_IsCutActive(c))return -1;}
 return t;
}
int Port_TakeoverHud(int who){int p;if(Port_NetActive()||BattleReplay_IsActive())return 0;
 if((u32)who<16&&sControlNotice[who]>0&&Port_Setting("show_takeover_confirmation",1))return 2;
 if(!Port_Setting("show_takeover_hints",1))return 0;
 for(p=0;p<PlayerRosterCount()&&p<16;p++)if(sPortWatch[p]==who&&Port_TakeoverCandidate(p)==who)return 1;
 return 0;
}
/* Test the completed chord, not the order in which the keys arrived.
   Require a new press so held attacks never grant the next teammate. */
static int TakeoverChord(unsigned held,unsigned pressed){
    return (held&0x8100u)==0x8100u && (pressed&0x8100u)!=0;
}
static void Port_UpdateSpectate(void) {
    extern u32 Port_PadPressed(s32 pad);
    s32 p;

    // CPU-only viewers have no pad to take over a fighter. Only move their camera.
    extern int Port_StoryActive(void),Port_ScenarioActive(void);
    int observe=PlayerRosterCount()>2 && !Port_NetActive() && !BattleReplay_IsActive() &&
                !Port_StoryActive() && !Port_ScenarioActive() && BtlSeq_GetState()==3;
    if(observe)for(int i=0;i<PlayerRosterCount();i++)if(Port_TargetHuman(i)){observe=0;break;}
    for (p = 0; p < PlayerRosterCount() && p < 16; p++) {
        s32 was = sPortWatch[p];
        if(sControlNotice[p]>0)sControlNotice[p]--;
        if(!Port_Setting("spectate_fallen_fighters",1)){sPortWatch[p]=-1;sPortWatchWait[p]=0;continue;}
        if(observe&&p<2&&BtlChar_IsDead(BtlChar_Get(p))){
            if(sPortWatchWait[p]<30){sPortWatchWait[p]++;continue;}
            if(!Port_WatchOk(p,was)){
                sPortWatch[p]=Port_WatchNext(p,was);
                if(sPortWatch[p]!=was){
                    extern void Port_Dbg3(const char*,int,int,int,int);
                    Port_Dbg3("CPU spectator side subject previous count",p,sPortWatch[p],was,PlayerRosterCount());
                }
            }
            continue;
        }
        if (PlayerRosterCount() < 3 || !Port_TargetHuman(p) || !BtlChar_IsDead(BtlChar_Get(p))) {
            sPortWatch[p] = -1;
            sPortWatchWait[p] = 0;
            continue;
        }
        /* Keep the impact, then leave the fallen camera promptly in local team fights. */
        if (sPortWatchWait[p] < ((Port_TagTourActive() && !Port_NetActive() && !BattleReplay_IsActive()) ? 12 : 60)) {
            sPortWatchWait[p]++;
            continue;
        }
        if (sPortWatch[p] < 0 || !Port_WatchOk(p, sPortWatch[p])) {
            sPortWatch[p] = Port_WatchNext(p, sPortWatch[p]);
            if (sPortWatch[p] != was) {
                Port_SpectateLog(p, sPortWatch[p], was < 0 ? 0 : 1);
            }
            /* Preserve automatic story handoff timing and never transfer a
               request meant for an ally who just died to another fighter. */
            if(was>=0 || sPortWatch[p]<0 || Port_StoryActive())continue;
        }
        {
            s32 pad = BtlChar_Get(p)->pad;
            int t=Port_TakeoverCandidate(p);
            {extern int Port_StoryActive(void);if(t>=0&&Port_StoryActive()){Port_StoryHandControl(t);continue;}}
            if((u32)pad>=4)continue;
            unsigned held=Port_Pad(pad)->held, fresh=Port_PadPressed(pad);
            if((fresh&0x8100u) && !Port_NetActive() && !BattleReplay_IsActive()){
                extern char *getenv(const char*);
                extern void Port_Dbg3(const char*,int,int,int,int);
                if(getenv("BT3_HEAPCHK"))Port_Dbg3("takeover socket held fresh eligible",pad,held&0x8100u,fresh&0x8100u,t);
            }
            if(t>=0 && TakeoverChord(held,fresh)){
             int seconds=Port_Setting("takeover_confirmation_seconds",3);if(seconds<1)seconds=1;if(seconds>10)seconds=10;
             sControlOwner[p]=1;sControlOwner[t]=pad+2;
             {int q;for(q=0;q<16;q++)if(sControlTarget[q]==p+1)sControlTarget[q]=t+1;}
             sControlTarget[p]=t+1;sControlTarget[t]=0;sPortWatch[t]=-1;sPortWatchWait[t]=0;sControlNotice[p]=0;sControlNotice[t]=seconds*30;
             Port_TakeoverApply(BtlChar_Get(p));Port_TakeoverApply(BtlChar_Get(t));
             {extern void BtlInput_Init(void*),BtlAct_ClearQueue(void*);BtlInput_Init(BtlChar_Get(t));BtlAct_ClearQueue(BtlChar_Get(t));}
             {extern char *getenv(const char*);
              extern void Port_Dbg3(const char*,int,int,int,int);
              if(getenv("BT3_HEAPCHK"))Port_Dbg3("takeover from to socket assigned",p,t,pad,BtlChar_Get(t)->pad);}
             Port_SpectateLog(p,t,3);continue;
            }
            if (was>=0 && (fresh & 0x0004)) {
                sPortWatch[p] = Port_WatchNext(p, sPortWatch[p]);
                Port_SpectateLog(p, sPortWatch[p], 2);
            }
        }
    }
}

int LocalTourWatch(int who){
    if(!Port_TagTourActive() || Port_NetActive() || BattleReplay_IsActive() || BtlSeq_GetState()!=3)return 0;
    int count=PlayerRosterCount();
    if((unsigned)who>=(unsigned)count)return 0;
    for(int i=0;i<count && i<16;i++)
        if(sPortWatch[i]==who && Port_TargetHuman(i) && BtlChar_IsDead(BtlChar_Get(i)) && Port_WatchOk(i,who))return 1;
    return 0;
}
s32 Port_Spectated(s32 p) {
    {extern int Port_FusionViewOwner(int);p=Port_FusionViewOwner(p);}

    extern int Port_AssistView(int);s32 subject=p,assist;
    if((u32)p<16&&sControlTarget[p]>0&&sControlTarget[p]<=PlayerRosterCount())subject=sControlTarget[p]-1;
    if((u32)subject<16&&sPortWatch[subject]>=0&&sPortWatch[subject]<PlayerRosterCount())subject=sPortWatch[subject];
    assist=Port_AssistView(subject);return assist>=0?assist:subject;
}








/* Free play keeps team order in battle data. Resolve viewport ownership
   separately, using the same pad as BtlChar_SampleInput. */
int FreeViewActor(int view){
 extern int Port_ModSelectPlanCount(void),Port_StoryActive(void),Port_FusionViews(int),Port_ScenarioActive(void);
 if((unsigned)view>1 || Port_TagTourActive() || Port_CoopPlayerViews() || Port_NetActive() ||
    BattleReplay_IsActive() || !Port_ModSelectPlanCount() || Port_StoryActive() ||
    Port_ScenarioActive() || Port_FusionViews(-1)>0)return -1;
 int count=PlayerRosterCount(),p[2]={-1,-1};
 for(int i=0;i<count;i++)if(Port_TargetHuman(i)){
    int k=BtlChar_Get(i)->pad;
    if((unsigned)k>1 || p[k]!=-1)return -1;
    p[k]=i;
 }
 if(p[0]<0)return -1;
 if(view==0)return p[0];
 if(p[1]>=0)return p[1];
 if(count==2)return 1-p[0];
 int target=Port_CamTarget(p[0]);
 return (unsigned)target<(unsigned)count && target!=p[0]?target:-1;
}
/* Only test the ordinary local duel cameras during active combat. */
int DuelSubjects(Vec4 *out){
 extern int Port_StoryActive(void);
 if(Port_NetActive()||BattleReplay_IsActive()||BtlSeq_GetState()!=3||PlayerRosterCount()<2||Port_StoryActive())return 0;
 extern int Port_ModSelectPlanCount(void),Port_ScenarioActive(void);
 if(Port_ScenarioActive())return 0;
 extern s32 Port_HudFighter(s32);
 int ids[2]={0,1};
 if(PlayerRosterCount()>2){
    ids[0]=Port_HudFighter(0);ids[1]=Port_HudFighter(1);
    if((unsigned)ids[0]>=(unsigned)PlayerRosterCount()||(unsigned)ids[1]>=(unsigned)PlayerRosterCount()||
       !Port_IsEnemy(ids[0],ids[1]))return 0;
 }
 for(int i=0;i<2;i++){
    BtlFlagChr*c=BtlChar_Get(ids[i]);
    if(!c||BtlChar_IsDead(c))return 0;
    BtlFlagPose*p=BtlChar_GetPos(c);
    if(!p)return 0;
    out[i]=p->pos;out[i].w=1.f;
 }
 return 1;
}
s32 Port_HudFighter(s32 side) {
    {int actor=FreeViewActor(side);if(actor>=0)return Port_Spectated(actor);}
    {extern int Port_FusionViews(int);int n=Port_FusionViews(-1);if(n>0){int who=Port_FusionViews(side);return n==1&&side==1?Port_CamTarget(who):who;}}
    s32 me, w, t;

    if(((Port_TagTourActive()&&Port_TagTourViews()==2)||Port_CoopPlayerViews()==2)){extern s32 Port_QuarterFighter(s32 q);return Port_Spectated(Port_QuarterFighter(side));}
    if (PlayerRosterCount() < 3 || (side != 0 && side != 1)) {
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
    return (u32)t < (u32)PlayerRosterCount() && t != w ? t : side;
}





s32 Port_QuadMode(void) {
    {extern int Port_FusionViews(int);int n=Port_FusionViews(-1);if(n>0)return n>2;}
    extern s32 Battle_IsSplitScreen(void);
    extern int Port_FightPad(int k);
    s32 k;

    if (PlayerRosterCount() < 3 || !Battle_IsSplitScreen() || Port_CoopPlayerViews()==2 || (Port_TagTourActive()&&Port_TagTourViews()<3)) {
        return 0;
    }
    for (k = 2; k < PlayerRosterCount(); k++) {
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
    for (k = 0; k < PlayerRosterCount(); k++) {
        if (Port_TargetHuman(k) && BtlChar_Get(k)->pad == 3) {
            return 0;
        }
    }
    return 1;
}
s32 Port_QuarterFighter(s32 q) {
    {extern int Port_FusionViews(int);if(Port_FusionViews(-1)>0)return Port_FusionViews(q);}
    s32 slot[4] = { -1, -1, -1, -1 }, k, n;

    for (k = 0; k < PlayerRosterCount(); k++) {
        s32 pad = BtlChar_Get(k)->pad;
        if (Port_TargetHuman(k) && (u32)pad < 4 && slot[pad] < 0) {
            slot[pad] = k;
        }
    }
    /* The input layer already routes battle sockets to the original players.
       Keep split views in participating player order even in a reversed draw. */
    if (Port_TagTourActive() && Port_TagTourViews() > 1) {
        int order[4], count = 0;
        for (int player = 0; player < 4; ++player)
            for (int socket = 0; socket < 4; ++socket)
                if (Port_TagTourPadRoute(socket) == player && count < 4)
                    order[count++] = socket;
        if (count == Port_TagTourViews() && (u32)q < (u32)count)
            q = order[q];
    }
    for (n = 0; n < 4; n++) {
        if (slot[n] >= 0) {
            continue;
        }
        if (n < 2 && slot[0] != n && slot[1] != n && slot[2] != n && slot[3] != n) {
            slot[n] = n;
            continue;
        }
        for (k = 0; k < PlayerRosterCount() && slot[n] < 0; k++) {
            if (slot[0] != k && slot[1] != k && slot[2] != k && slot[3] != k) {
                slot[n] = k;
            }
        }
    }
    return (u32)q < 4 && slot[q] >= 0 ? slot[q] : 0;
}


s32 Port_SpectateOf(s32 i) {
    s32 p;

    for (p = 0; i >= 0 && p < PlayerRosterCount() && p < 16; p++) {
        if (sPortWatch[p] == i) {
            return 1;
        }
    }
    return 0;
}

static void DFTick(void);
void Port_UpdateTarget(void) {
    s32 count = PlayerRosterCount();
    s32 i, k;

    Port_UpdateSpectate(); DFTick();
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
extern char *getenv(const char*);
static int dfPercent[16],dfTap[4],dfDown[4];static int quickTag[16],entryTick[16];static int dfLeaveUntil[16],arrive[16];static Vec4 dest[16];static float heading[16];static int dfEntry[16],dfLeave[16];extern int Port_AssistCommitPosition(int,const float*,float);
extern void Port_Dbg3(const char*,int,int,int,int);
extern int Port_StoryActive(void),Port_FusionConsumedActor(int),Port_ReviveProtected(int),Port_AssistHolding(int);
extern int BtlChar_IsFrozen(void*),ChrCam_IsCutActive(void*),BtlCharApi_GetHp(int);
extern void BtlAct_Request(BtlFlagChr*,int),BtlChar_SetFxBit(BtlFlagChr*,unsigned),BtlInput_Init(void*),BtlAct_ClearQueue(void*);
extern unsigned Port_PadPressed(int);
extern int BtlCtrl_SetMaxPower(int,int),BtlAct_GetTechniqueAction(void*,int),DFGauge(void*);
extern void BtlMember_SubMaxPower(void*,int);
static int localDF(void){return !Port_NetActive()&&!BattleReplay_IsActive()&&!Port_StoryActive()&&!Port_TagTourActive();}
static int aliveDF(int i){return (unsigned)i<16&&i<PlayerRosterCount()&&!Port_FusionConsumedActor(i)&&BtlCharApi_GetHp(BtlChar_Get(i)->objId)>0;}
static int dfLeader[4],dfOriginal[4];static int pulse[16],sourceDF[16];static void DFTrack(int,int,int);static void chainHit(int,int,int,int);void DFContact(int a,int v,int hits,int hp,int flags){
 if(!localDF()||BtlSeq_GetState()!=3)return;
 if(hp<=0)dk=-1;
 // Damage has already been resolved. The scripted attack cannot own a finisher,
 // freeze a victim, or open an assist chain when Beerus returns offstage.
 if(BulmaGuest(a)||BulmaGuest(v)){
   Port_Dbg3("guest contact excluded from finish actor victim hp tick",a,v,hp,dt);
   return;
 }
 if((unsigned)a>=16||a>=BtlChar_GetCount()||!Port_IsEnemy(a,v))return;
 int act=BtlAct_GetCurrent(BtlChar_Get(a));
 Port_Dbg3("DF hit attacker victim action count",a,v,act,hits);
 Port_Dbg3("DF timing tick hp flags human",dt,hp,flags,Port_TargetHuman(a));
 if(hp<=0){dk=a;dead=v;koTick=dt;koKind=act;
 return;}
 DFTrack(a,v,act);chainHit(a,v,hits,act);if(act>=94&&act<=102&&!(flags&8)){hit[a]=v;until[a]=dt+6;quickTag[a]=0;}
 else if(act==68&&entryTick[a]&&dt-entryTick[a]<=20&&!(flags&(8|0x400))&&hits>1&&Port_TargetHuman(a)){
   int k=BtlChar_Get(a)->pad;
   if((unsigned)k<4&&dfLeader[k]==a&&dfOriginal[k]!=a&&aliveDF(dfOriginal[k])&&BtlChar_TestFlag(BtlChar_Get(dfOriginal[k]),6)){
    hit[a]=v;until[a]=dt+8;quickTag[a]=1;
   }
 }
}
extern int Battle_GetMode(void);
static int DFClass(void){return koKind<0x106||koKind>0x12f?0:koKind>=0x11b?2:1;}
static int DFRecent(void){return dt>=koTick&&dt-koTick<=(DFClass()==2?600:150);}
int DFGuide(void){if((Battle_GetMode()!=0&&Battle_GetMode()!=6)||!localDF())return 0;for(int i=0;i<BtlChar_GetCount();i++)for(int j=i+1;j<BtlChar_GetCount();j++)if(!Port_IsEnemy(i,j))return 1;return 0;}
static int dfBoth,dfDuel,dfChargeReady;static int dragonStart,dragonCut,dragonSeen; static int storyScene;static float storyY;static int storyDF,storyAt,storyActor,storyEnemy,storyFired,storyAid;
static int frieza702;static int reverse37;static int impact31,finish30,veg30,base30,storyVegeta=-1;
static int storyMatchDF(int a,int b){
 Port_Dbg3("706 matchup",a,b,dt,0);if(((a==0||a==231)&&b==29)||(a==29&&(b==0||b==231)))return 706; if(a==6&&b==139)return 701;
 if((a==2&&(b==94||b==95))||(b==2&&(a==94||a==95)))return 702;
 if(a==16&&(b==107||b==108))return 703; if((a==107||a==108)&&b==16)return 704;
 return 0;
}
int DFCurrent(int);int DFEnd(void){
 if(dk>=0)Port_Dbg3("DF end actor action ko delay",dk,DFCurrent(dk),koKind,dt-koTick);if(!localDF()||!aliveDF(dk)||aliveDF(dead)||!DFRecent())return -1;
 for(int i=0;i<BtlChar_GetCount();i++)if(aliveDF(i)&&Port_IsEnemy(dk,i))return -1;
 extern int BtlCharApi_GetChara(int);
 if(dead<0||dead>=BtlChar_GetCount()||!Port_IsEnemy(dk,dead))return -1;
 storyDF=storyAt&&storyScene==703?(reverse37?704:703):storyMatchDF(BtlCharApi_GetChara(BtlChar_Get(dk)->objId),BtlCharApi_GetChara(BtlChar_Get(dead)->objId));
 Port_Dbg3("DF KO attacker victim attack wait",dk,dead,koKind,dt-koTick);
 return dk;
}
static int freeDF(int i){
 BtlFlagChr *c=BtlChar_Get(i);int a=BtlAct_GetCurrent(c);
 return aliveDF(i)&&!Port_TargetHuman(i)&&((a>=11&&a<=26)||a==0x37||a==0x3e||a==0x3f)&&!BtlChar_IsFrozen(c)&&!ChrCam_IsCutActive(c)&&!Port_ReviveProtected(i)&&!Port_AssistHolding(i)&&Port_ClashPartner(i)<0&&!Port_InSequence(i);
}
static Vec4 groupEye,groupRot;static int groupUntil,groupLead;static int preserved=-1;static int tri[4],dfVictim[4],dfExpiry[4],dfCount[4],dfContrib[4],dfShot[16],dfTarget[16],dfPrimary[16],dfFire[16],dfFocus[16];
extern int BtlSuper_GetId(void*,int);
void DFReset(void){reverse37=0;dfChargeReady=dfBoth=dfDuel=storyScene=storyDF=storyAt=storyFired=0;storyAid=-1;extern void DFClearPose(void);DFClearPose();{extern void DFBridge(int);DFBridge(-1);}groupUntil=0;preserved=-1;
 for(int i=0;i<16;i++){
 dfPercent[i]=quickTag[i]=entryTick[i]=dfLeaveUntil[i]=pulse[i]=arrive[i]=dfEntry[i]=dfLeave[i]=dfShot[i]=dfFocus[i]=dfFire[i]=0;
 if(i<4)dfTap[i]=dfDown[i]=tri[i]=dfCount[i]=dfExpiry[i]=dfContrib[i]=0;
 }
}
static int beamOK(int i){
 int id=BtlSuper_GetId(BtlChar_Get(i),2);
 return ((id==471||id==467)&&BtlAct_GetTechniqueAction(BtlChar_Get(i),2)==0x106)||id==300||id==301||id==308||id==519||id==374||id==311||id==466;
}
static void chainHit(int a,int v,int hits,int act){
 if(!Port_TargetHuman(a))return;
 int k=BtlChar_Get(a)->pad;
 if((unsigned)k>=4)return;
 if(hits==1||dfExpiry[k]<dt||dfVictim[k]!=v||dfLeader[k]!=a){
  dfOriginal[k]=a;dfVictim[k]=v;dfLeader[k]=a;dfContrib[k]=0;
 }
 if(act<0x44||act>0xad)return;
 dfExpiry[k]=dt+24;dfCount[k]=hits;dfContrib[k]|=1<<a;
}
int DFShotPercent(int i){
 if((unsigned)i>=16||!dfPercent[i]||dfFire[i]<dt||!localDF()||BtlSeq_GetState()!=3||DFCurrent(i)!=0x115)return 30;
 if(0)Port_Dbg3("DF scaled tick actor percent action",dt,i,dfPercent[i],DFCurrent(i));
 return dfPercent[i];
}
static int beamStart(int a,int k,int test){
 int v=dfVictim[k],mask=dfContrib[k],lead=dfOriginal[k];
 if(test){Port_Dbg3("DF check mask count lead victim",mask,dfCount[k],lead,v);Port_Dbg3("DF ids lead current target stun",BtlSuper_GetId(BtlChar_Get(lead),2),BtlSuper_GetId(BtlChar_Get(a),2),gPortTarget[a],BtlChar_TestFlag(BtlChar_Get(v),0x95));}
 if(dfExpiry[k]<dt||dfLeader[k]!=a||dfCount[k]<3||!(mask&(1<<a))||!(mask&~(1<<a))||!aliveDF(v)||!aliveDF(lead)||!beamOK(a))return 0;
 if(test)Port_Dbg3("DF ready free frozen allyact lead",freeDF(lead),BtlChar_IsFrozen(BtlChar_Get(a)),BtlAct_GetCurrent(BtlChar_Get(lead)),lead);BtlFlagChr *origin=BtlChar_Get(lead);
 int power=DFGauge(origin),on=BtlChar_TestFlag(origin,6);
 Port_Dbg3("DF MAX tick origin flag gauge",dt,lead,on,power);
 if(!on||power<3000||dfCount[k]<8)return 0;
 if(!BtlChar_TestFlag(BtlChar_Get(v),0x95)||gPortTarget[a]!=v||BtlChar_IsFrozen(BtlChar_Get(a)))return 0;
 BtlFlagPose *p=BtlChar_GetPos(BtlChar_Get(a)),*q=BtlChar_GetPos(BtlChar_Get(v));
 float dx=q->pos.x-p->pos.x,dz=q->pos.z-p->pos.z;
 float sq=dx*dx+dz*dz,len=16.f;for(int t=0;t<8;t++)len=(len+sq/len)*0.5f;if(test)Port_Dbg3("DF len", (int)len,Port_Team(a),Port_Team(lead),beamOK(lead));
 if(!(len>2&&len<160))return 0;
 dx/=len;dz/=len;
 int n=0,group=1<<a;
 for(int b=0;b<BtlChar_GetCount()&&n<8;b++){
  if(b==a||!(mask&(1<<b))||!freeDF(b)||Port_Team(a)!=Port_Team(b)||!beamOK(b))continue;
  /* Space the shooters around the target at the same travel distance. */
  extern float Port_sinf(float),Port_cosf(float);
  Vec4 pos=p->pos;
  float ang=(n%2?-1.f:1.f)*(1+n/2)*.60f,cs=Port_cosf(ang),sn=Port_sinf(ang),radius=len+4.f;
  float yaw=p->yaw-ang;
  pos.x=q->pos.x+radius*(dz*sn-dx*cs);
  pos.z=q->pos.z+radius*(-dx*sn-dz*cs);
  if(!Port_AssistCommitPosition(b,&pos.x,yaw))continue;
  dest[b]=pos;heading[b]=yaw;arrive[b]=1;
  BtlChar_SetFxBit(BtlChar_Get(b),13);
  group|=1<<b;n++;
 }
 if(!n)return 0;
 {extern float Port_atan2f(float,float);
  groupEye=p->pos;groupEye.x+=8*dz-47*dx;groupEye.z-=8*dx+47*dz;groupEye.y-=30;
  groupRot.x=Port_atan2f(-20,47);groupRot.y=Port_atan2f(47*dx-8*dz,47*dz+8*dx);groupRot.z=0;groupRot.w=1;
  groupUntil=dt+21;groupLead=a;
 }
 for(b=0;b<16;b++)if(group&(1<<b)){
  dfPercent[b]=n>=7?70:30+5*n;
  BtlAct_ClearQueue(BtlChar_Get(b));dfShot[b]=dt;dfTarget[b]=v;dfPrimary[b]=a;dfFire[b]=dt+90;
  gPortTarget[b]=v;dfFocus[b]=dt+25;
  Port_Dbg3("DF beam actor id target leader",b,BtlSuper_GetId(BtlChar_Get(b),2),v,a);
 }
 pulse[v]=dt+8;sourceDF[v]=a;
 BtlMember_SubMaxPower(origin,3000);
 Port_Dbg3("DF spent tick before after hits",dt,power,DFGauge(origin),dfCount[k]);
 dfExpiry[k]=0;dfContrib[k]=0;return 1;
}
int DFSupport(int b,int v){
 return (unsigned)b<16&&dt>0&&dfFire[b]>=dt&&dfTarget[b]==v&&dfPrimary[b]!=b&&BtlAct_GetCurrent(BtlChar_Get(b))==0x115&&aliveDF(dfPrimary[b])&&BtlAct_GetCurrent(BtlChar_Get(dfPrimary[b]))==0x115;
}

static void dfTransfer(int a,int b,int pad){
   BtlFlagChr *c=BtlChar_Get(a),*to=BtlChar_Get(b);
   sControlOwner[a]=1;sControlOwner[b]=pad+2;
   for(int j=0;j<16;j++)if(sControlTarget[j]==a+1)sControlTarget[j]=b+1;
   sControlTarget[a]=b+1;sControlTarget[b]=0;sPortWatch[b]=-1;sPortWatchWait[b]=0;sControlNotice[b]=90;
   Port_TakeoverApply(c);Port_TakeoverApply(to);
   dfTap[pad]=dfDown[pad]=0;
}
/* Two isolated L3 clicks. Decide on release so native L3+R3 retains priority. */
static int dfCycle(int a,int pad,int act,int n){
 unsigned buttons=Port_Pad(pad)->held&65535u;
 if((Battle_GetMode()!=0&&Battle_GetMode()!=6)||buttons&~2u||act<11||act>26||
    dfExpiry[pad]>=dt||cd[pad]>dt||BtlChar_IsFrozen(BtlChar_Get(a))||Port_InSequence(a)||
    Port_AssistHolding(a)||Port_ClashPartner(a)>=0||Port_ReviveProtected(a)||ChrCam_IsCutActive(BtlChar_Get(a))){
    dfTap[pad]=dfDown[pad]=0;return 0;
 }
 if(buttons&2){
   if(Port_PadPressed(pad)&2)dfDown[pad]=dt;
   return 0;
 }
 if(!dfDown[pad])return 0;
 int held=dt-dfDown[pad];dfDown[pad]=0;
 if(held>8){dfTap[pad]=0;return 0;}
 if(!dfTap[pad]||dt-dfTap[pad]>14){dfTap[pad]=dt;return 0;}
 dfTap[pad]=0;
 for(int k=1;k<n;k++){
   int b=(a+k)%n;
   if(Port_Team(b)!=Port_Team(a)||!freeDF(b)||DFCurrent(b)>26)continue;
   dfTransfer(a,b,pad);
   BtlInput_Init(BtlChar_Get(a));BtlInput_Init(BtlChar_Get(b));
   req[a]=req[b]=until[a]=until[b]=tri[pad]=dfExpiry[pad]=dfCount[pad]=dfContrib[pad]=0;
   quickTag[a]=quickTag[b]=entryTick[a]=entryTick[b]=0;
   cd[pad]=dt+12;
   if(0)Port_Dbg3("DF cycle tick from to pad",dt,a,b,pad);
   return 1;
 }
 return 0;
}
int DFStoryDamage(int a,int v,int hp,int amount){
 if(!localDF()||Battle_GetMode()!=0||BtlSeq_GetState()!=3||hp<=0||amount<=0)return amount;
 if(storyAt&&storyFired==2)return v==(reverse37?storyActor:storyEnemy)&&a==(reverse37?storyEnemy:storyActor)?hp:0; if(storyAt&&(reverse37||v!=storyEnemy))return 0; if(storyAt&&v==storyEnemy){
  Port_Dbg3("DF31 damage tick owner amount hp",dt,a,amount,hp);
  if(storyScene==703&&storyFired==2&&a==storyActor&&finish30&&dt-finish30==270)return hp;
  
  if(storyScene==703&&finish30&&a==storyActor&&dt==finish30&&hp>1)return amount<hp?amount:hp-1;
  if(storyScene==703&&storyFired!=2&&dt-storyAt<1200)return 0;
  if(storyFired==2||dt-storyAt>900)return amount;
  if(storyScene==702||storyScene==706)return 0;if(storyFired&&dfDuel&&a==storyActor)return hp;
  return 0;
 }
 if(storyAt||amount<hp||hp<1||!aliveDF(a)||!Port_IsEnemy(a,v))return amount;
 extern int BtlCharApi_GetChara(int);
 int kind=storyMatchDF(BtlCharApi_GetChara(BtlChar_Get(a)->objId),BtlCharApi_GetChara(BtlChar_Get(v)->objId));
 if(kind!=701&&kind!=702&&kind!=703&&kind!=704&&kind!=706)return amount;
 if(kind==701&&(BtlSuper_GetId(BtlChar_Get(a),4)!=710||BtlAct_GetCurrent(BtlChar_Get(a))>=0x106))return amount;frieza702=kind==702&&BtlCharApi_GetChara(BtlChar_Get(a)->objId)!=2;reverse37=kind==704||(kind==706&&BtlCharApi_GetChara(BtlChar_Get(a)->objId)==29);
 impact31=finish30=veg30=0;base30=storyAid=storyVegeta=-1;
 for(int j=0;j<BtlChar_GetCount();j++){
  if(j==a||j==v||Port_FusionConsumedActor(j))continue;
  if(Port_IsEnemy(a,j)){if(aliveDF(j))return amount;continue;}
  if(kind!=703||Port_Team(j)!=Port_Team(a))continue;
  int c=BtlCharApi_GetChara(BtlChar_Get(j)->objId);
   if(c>=1&&c<=6&&(storyAid<0||(!aliveDF(storyAid)&&aliveDF(j))))storyAid=j;
  if(((c>=31&&c<=38)||c==29)&&(storyVegeta<0||(!aliveDF(storyVegeta)&&aliveDF(j))))storyVegeta=j;
 }
 Port_Dbg3("DF cast kind goku vegeta team",kind,storyAid,storyVegeta,Port_Team(a));
 if(reverse37){int swap=a;a=v;v=swap;if(kind==704)kind=703;}dragonStart=dragonCut=dragonSeen=0;storyScene=kind;storyY=BtlChar_GetPos(BtlChar_Get(a))->pos.y-(kind>=703?190:75);storyAt=dt+(kind==701?14:54)+(BtlAct_GetCurrent(BtlChar_Get(reverse37?v:a))==0x12f?36:0);storyActor=a;storyEnemy=v;
 {extern int File_IsPartitionLoaded(int),File_LoadPartitionNw(int);
  int was=File_IsPartitionLoaded(2);if(!was)File_LoadPartitionNw(2);
  Port_Dbg3("DF audio partition",kind,was,File_IsPartitionLoaded(2),0);}
  Port_Dbg3("DF story kind tick support hp",kind,dt,storyAid,storyAid<0?-1:BtlCharApi_GetHp(BtlChar_Get(storyAid)->objId));
 return hp-1;
}
int DFChargeLock(int i){
 if(storyAt&&storyScene==703&&dfDuel&&i==storyVegeta&&veg30)return dt-dfDuel<199?1:2;
 if(!storyAt||storyScene<702||!storyFired||dt-storyAt>300||BtlSeq_GetState()!=3||(i!=storyActor&&i!=storyEnemy))return 0;
 int bit=i==storyActor?1:2;
 if(!(dfChargeReady&bit))Port_Dbg3("DF charge ready tick actor action flag",dt,i,BtlAct_GetCurrent(BtlChar_Get(i)),BtlChar_TestFlag(BtlChar_Get(i),0xA7));
 dfChargeReady|=bit;
 return dfChargeReady==3&&dt-storyAt>=(storyScene==702?(frieza702?(i==storyEnemy?217:219):(i==storyEnemy?181:223)):(i==storyEnemy?191:189))?2:1;
}
int DFClashResult(int a,int b,int current,int phase){
 if(storyAt&&storyScene>=702&&storyFired&&((a==storyActor&&b==storyEnemy)||(b==storyActor&&a==storyEnemy))){
  if(!dfDuel)dfDuel=dt;Port_Dbg3("DF native clash phase tick left right",phase,dt,a,b);
  return (a==storyActor)!=reverse37?6:-6;
 }
 return current;
}
static int noOrbit706(void){
   extern int Battle_GetStage(void);
   switch(Battle_GetStage()){
    case 8:case 16:case 18:case 33:case 35:case 36:case 37:case 38:case 39:case 44:case 49:return 1;
    default:return 0;
   }
  }
  float lane706(void){
   extern int Battle_GetStage(void);
   return storyAt&&storyScene>=701&&storyScene<=706&&Battle_GetStage()==8?-2100.f:0.f;
  }
  int DFShortLift(int);static void DFStageActor(int i,float x,float z,float yaw,int motion){
  BtlFlagPose *p=BtlChar_GetPos(BtlChar_Get(i));
  p->pos.x=x;p->pos.y=storyY;p->pos.z=z+lane706();p->rot.y=p->yaw=yaw*.01745329252f;
  extern void DFActScene(int,int);
  if(motion>0)DFActScene(i,motion);
}
int DFSceneOn(void){return storyAt&&storyScene&&dt>=storyAt&&dt-storyAt<(storyScene==701?650:storyScene>=703?5000:1200)&&BtlSeq_GetState()==3;}
int DFSequenceTick(void){if(!storyAt||!storyScene||dt<storyAt||!DFSceneOn())return -1;return dt-storyAt;}
static const float timeline[][8]={{0,0,6.0005884,-4.1207399,42.330227,-0.18849556,-0.75398225,-1.9037565e-17},
{0,2,6.0005884,-4.1207399,42.330227,-0.18849556,-0.75398225,-1.9037565e-17},
{0,4,6.0005884,-4.1207399,42.330227,-0.18849556,-0.75398225,-1.9037565e-17},
{0,6,6.0005884,-4.1207399,42.330227,-0.18849556,-0.75398225,-1.9037565e-17},
{0,8,6.0005884,-4.1207399,42.330227,-0.18849556,-0.75398225,-1.9037565e-17},
{0,10,6.0005884,-4.1207399,42.330227,-0.18849556,-0.75398225,-1.9037565e-17},
{0,12,6.0005884,-4.1207399,42.330227,-0.18849556,-0.75398225,-1.9037565e-17},
{0,14,6.0005884,-4.1207399,42.330227,-0.18849556,-0.75398225,-1.9037565e-17},
{0,16,6.0005884,-4.1207399,42.330227,-0.18849556,-0.75398225,-1.9037565e-17},
{0,18,6.0005884,-4.1207399,42.330227,-0.18849556,-0.75398225,-1.9037565e-17},
{0,20,6.0005884,-4.1207399,42.330227,-0.18849556,-0.75398225,-1.9037565e-17},
{0,22,6.0005884,-4.1207399,42.330227,-0.18849556,-0.75398225,-1.9037565e-17},
{0,24,6.0005884,-4.1207399,42.330227,-0.18849556,-0.75398225,-1.9037565e-17},
{0,26,6.0005884,-4.1207399,42.330227,-0.18849556,-0.75398225,-1.9037565e-17},
{0,28,6.0005884,-4.1207399,42.330227,-0.18849556,-0.75398225,-1.9037565e-17},
{0,30,6.0005884,-4.1207399,42.330227,-0.18849556,-0.75398225,-1.9037565e-17},
{0,32,6.0005884,-4.1207399,42.330227,-0.18849556,-0.75398225,-1.9037565e-17},
{0,34,6.0005884,-4.1207399,42.330227,-0.18849556,-0.75398225,-1.9037565e-17},
{0,36,6.0005884,-4.1207399,42.330227,-0.18849556,-0.75398225,-1.9037565e-17},
{0,38,6.0005884,-4.1207399,42.330227,-0.18849556,-0.75398225,-1.9037565e-17},
{0,40,6.0005884,-4.1207399,42.330227,-0.18849556,-0.75398225,-1.9037565e-17},
{0,42,6.0005884,-4.1207399,42.330227,-0.18849556,-0.75398225,-1.9037565e-17},
{0,44,6.0005884,-4.1207399,42.330227,-0.18849556,-0.75398225,-1.9037565e-17},
{0,46,6.0005884,-4.1207399,42.330227,-0.18849556,-0.75398225,-1.9037565e-17},
{0,48,6.0005884,-4.1207399,42.330227,-0.18849556,-0.75398225,-1.9037565e-17},
{0,50,6.0005884,-4.1207399,42.330227,-0.18849556,-0.75398225,-1.9037565e-17},
{0,52,6.0005884,-4.1207399,42.330227,-0.18849556,-0.75398225,-1.9037565e-17},
{0,54,6.0005884,-4.1207399,42.330227,-0.18849556,-0.75398225,-1.9037565e-17},
{0,56,6.0005884,-4.1207399,42.330227,-0.18849556,-0.75398225,-1.9037565e-17},
{0,58,6.0005884,-4.1207399,42.330227,-0.18849556,-0.75398225,-1.9037565e-17},
{0,60,5.9814554,-4.1482848,42.322,-0.18622663,-0.75111215,-1.891197e-17},
{0,62,5.9431893,-4.2033745,42.305547,-0.18168878,-0.74537195,-1.866078e-17},
{0,64,5.9049232,-4.2584642,42.289093,-0.17715092,-0.73963176,-1.840959e-17},
{0,66,5.8666571,-4.3135538,42.272639,-0.17261307,-0.73389157,-1.81584e-17},
{0,68,5.828391,-4.3686435,42.256186,-0.16807521,-0.72815137,-1.790721e-17},
{0,70,5.7901249,-4.4237332,42.239732,-0.16353735,-0.72241118,-1.765602e-17},
{0,72,5.7518588,-4.4788229,42.223279,-0.1589995,-0.71667098,-1.740483e-17},
{0,74,5.7135927,-4.5339126,42.206825,-0.15446164,-0.71093079,-1.715364e-17},
{0,76,5.6753266,-4.5890023,42.190371,-0.14992378,-0.7051906,-1.690245e-17},
{0,78,5.6370605,-4.644092,42.173918,-0.14538593,-0.6994504,-1.665126e-17},
{0,80,5.5987944,-4.6991816,42.157464,-0.14084807,-0.69371021,-1.640007e-17},
{0,82,5.5605283,-4.7542713,42.141011,-0.13631022,-0.68797001,-1.614888e-17},
{0,84,5.5222622,-4.809361,42.124557,-0.13177236,-0.68222982,-1.589769e-17},
{0,86,5.4839961,-4.8644507,42.108103,-0.1272345,-0.67648963,-1.56465e-17},
{0,88,5.44573,-4.9195404,42.09165,-0.12269665,-0.67074943,-1.539531e-17},
{0,90,5.4074639,-4.9746301,42.075196,-0.11815879,-0.66500924,-1.514412e-17},
{0,92,5.3691978,-5.0297198,42.058743,-0.11362094,-0.65926904,-1.489293e-17},
{0,94,5.3309317,-5.0848094,42.042289,-0.10908308,-0.65352885,-1.464174e-17},
{0,96,5.2926656,-5.1398991,42.025835,-0.10454522,-0.64778866,-1.4390551e-17},
{0,98,5.2543995,-5.1949888,42.009382,-0.10000737,-0.64204846,-1.4139361e-17},
{0,100,5.2161334,-5.2500785,41.992928,-0.095469512,-0.63630827,-1.3888171e-17},
{0,102,5.1778673,-5.3051682,41.976475,-0.090931656,-0.63056807,-1.3636981e-17},
{0,104,5.1396012,-5.3602579,41.960021,-0.0863938,-0.62482788,-1.3385791e-17},
{0,106,5.1013351,-5.4153475,41.943567,-0.081855944,-0.61908769,-1.3134601e-17},
{0,108,5.063069,-5.4704372,41.927114,-0.077318087,-0.61334749,-1.2883411e-17},
{0,110,5.0248029,-5.5255269,41.91066,-0.072780231,-0.6076073,-1.2632221e-17},
{0,112,4.9865368,-5.5806166,41.894207,-0.068242375,-0.6018671,-1.2381031e-17},
{0,114,4.9482707,-5.6357063,41.877753,-0.063704519,-0.59612691,-1.2129841e-17},
{0,116,4.9100046,-5.690796,41.861299,-0.059166663,-0.59038672,-1.1878651e-17},
{0,118,4.8717385,-5.7458857,41.844846,-0.054628807,-0.58464652,-1.1627461e-17},
{0,120,4.8334724,-5.8009753,41.828392,-0.050090951,-0.57890633,-1.1376271e-17},
{0,122,4.7952063,-5.856065,41.811939,-0.045553095,-0.57316613,-1.1125081e-17},
{0,124,4.7569402,-5.9111547,41.795485,-0.041015239,-0.56742594,-1.0873891e-17},
{0,126,4.7186741,-5.9662444,41.779031,-0.036477383,-0.56168575,-1.0622701e-17},
{0,128,4.680408,-6.0213341,41.762578,-0.031939527,-0.55594555,-1.0371511e-17},
{0,130,4.6421419,-6.0764238,41.746124,-0.027401671,-0.55020536,-1.0120321e-17},
{0,132,4.6038758,-6.1315135,41.729671,-0.022863814,-0.54446516,-9.8691309e-18},
{0,134,4.5656097,-6.1866031,41.713217,-0.018325958,-0.53872497,-9.6179409e-18},
{0,136,4.5273436,-6.2416928,41.696764,-0.013788102,-0.53298478,-9.366751e-18},
{0,138,4.4890775,-6.2967825,41.68031,-0.0092502462,-0.52724458,-9.115561e-18},
{0,140,4.4508114,-6.3518722,41.663856,-0.0047123902,-0.52150439,-8.864371e-18},
{0,142,4.4125453,-6.4069619,41.647403,-0.00017453407,-0.51576419,-8.613181e-18},
{0,144,4.3742792,-6.4620516,41.630949,0.004363322,-0.510024,-8.361991e-18},
{0,146,4.3360131,-6.5171413,41.614496,0.0089011781,-0.50428381,-8.1108011e-18},
{0,148,4.297747,-6.5722309,41.598042,0.013439034,-0.49854361,-7.8596111e-18},
{0,150,4.2594809,-6.6273206,41.581588,0.01797689,-0.49280342,-7.6084211e-18},
{0,152,4.2212148,-6.6824103,41.565135,0.022514746,-0.48706322,-7.3572311e-18},
{0,154,4.1829487,-6.7375,41.548681,0.027052602,-0.48132303,-7.1060412e-18},
{0,156,4.1446826,-6.7925897,41.532228,0.031590459,-0.47558284,-6.8548512e-18},
{0,158,4.1064165,-6.8476794,41.515774,0.036128315,-0.46984264,-6.6036612e-18},
{0,160,4.0681504,-6.9027691,41.49932,0.040666171,-0.46410245,-6.3524712e-18},
{0,162,4.0298843,-6.9578587,41.482867,0.045204027,-0.45836225,-6.1012812e-18},
{0,164,3.9916182,-7.0129484,41.466413,0.049741883,-0.45262206,-5.8500913e-18},
{0,166,3.9533521,-7.0680381,41.44996,0.054279739,-0.44688187,-5.5989013e-18},
{0,168,3.915086,-7.1231278,41.433506,0.058817595,-0.44114167,-5.3477113e-18},
{0,170,3.8768199,-7.1782175,41.417052,0.063355451,-0.43540148,-5.0965213e-18},
{0,172,3.8385538,-7.2333072,41.400599,0.067893307,-0.42966128,-4.8453314e-18},
{0,174,3.8002877,-7.2883969,41.384145,0.072431163,-0.42392109,-4.5941414e-18},
{0,176,3.7620216,-7.3434865,41.367692,0.076969019,-0.4181809,-4.3429514e-18},
{0,178,3.7237555,-7.3985762,41.351238,0.081506875,-0.4124407,-4.0917614e-18},
{0,180,3.6854894,-7.4536659,41.334784,0.086044731,-0.40670051,-3.8405714e-18},
{0,182,3.6472233,-7.5087556,41.318331,0.090582588,-0.40096031,-3.5893815e-18},
{0,184,3.6089572,-7.5638453,41.301877,0.095120444,-0.39522012,-3.3381915e-18},
{0,186,3.5706911,-7.618935,41.285424,0.0996583,-0.38947993,-3.0870015e-18},
{0,188,3.532425,-7.6740247,41.26897,0.10419616,-0.38373973,-2.8358115e-18},
{0,190,3.4941589,-7.7291143,41.252516,0.10873401,-0.37799954,-2.5846215e-18},
{0,192,3.4558928,-7.784204,41.236063,0.11327187,-0.37225934,-2.3334316e-18},
{0,194,3.4176267,-7.8392937,41.219609,0.11780972,-0.36651915,-2.0822416e-18},
{0,196,3.3793606,-7.8943834,41.203156,0.12234758,-0.36077896,-1.8310516e-18},
{0,198,3.3410945,-7.9494731,41.186702,0.12688544,-0.35503876,-1.5798616e-18},
{0,200,3.3028284,-8.0045628,41.170248,0.13142329,-0.34929857,-1.3286717e-18},
{0,202,3.2645623,-8.0596525,41.153795,0.13596115,-0.34355837,-1.0774817e-18},
{0,204,3.2262962,-8.1147421,41.137341,0.140499,-0.33781818,-8.262917e-19},
{0,206,3.1880301,-8.1698318,41.120888,0.14503686,-0.33207799,-5.7510173e-19},
{0,208,3.149764,-8.2249215,41.104434,0.14957472,-0.32633779,-3.2391175e-19},
{0,210,3.1114979,-8.2800112,41.087981,0.15411257,-0.3205976,-7.272177e-20},
{0,212,3.0732318,-8.3351009,41.071527,0.15865043,-0.3148574,1.7846821e-19},
{0,214,3.0349657,-8.3901906,41.055073,0.16318828,-0.30911721,4.2965819e-19},
{0,216,2.9966996,-8.4452803,41.03862,0.16772614,-0.30337702,6.8084816e-19},
{0,218,2.9584335,-8.5003699,41.022166,0.172264,-0.29763682,9.3203814e-19},
{0,220,2.9201674,-8.5554596,41.005713,0.17680185,-0.29189663,1.1832281e-18},
{0,222,2.8819013,-8.6105493,40.989259,0.18133971,-0.28615643,1.4344181e-18},
{0,224,2.8436352,-8.665639,40.972805,0.18587757,-0.28041624,1.6856081e-18},
{0,226,2.8053691,-8.7207287,40.956352,0.19041542,-0.27467605,1.9367981e-18},
{0,228,2.767103,-8.7758184,40.939898,0.19495328,-0.26893585,2.187988e-18},
{0,230,2.7288369,-8.8309081,40.923445,0.19949113,-0.26319566,2.439178e-18},
{0,232,2.6905708,-8.8859977,40.906991,0.20402899,-0.25745546,2.690368e-18},
{0,234,2.6523047,-8.9410874,40.890537,0.20856685,-0.25171527,2.941558e-18},
{0,236,2.6140386,-8.9961771,40.874084,0.2131047,-0.24597507,3.1927479e-18},
{0,238,2.5757725,-9.0512668,40.85763,0.21764256,-0.24023488,3.4439379e-18},
{0,240,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,242,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,244,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,246,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,248,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,250,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,252,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,254,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,256,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,258,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,260,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,262,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,264,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,266,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,268,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,270,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,272,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,274,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,276,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,278,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,280,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,282,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,284,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,286,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,288,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,290,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,292,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,294,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,296,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,298,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,300,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,302,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,304,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,306,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,308,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,310,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,312,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,314,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,316,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,318,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,320,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,322,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,324,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,326,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,328,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,330,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,332,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,334,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,336,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,338,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,340,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,342,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,344,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,346,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,348,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,350,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,352,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,354,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,356,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,358,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,360,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,362,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,364,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,366,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,368,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,370,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,372,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,374,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,376,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,378,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,380,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,382,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,384,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,386,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,388,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,390,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,392,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,394,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,396,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,398,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,400,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,402,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,404,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,406,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,408,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,410,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,412,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,414,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,416,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,418,2.5566394,-9.0788116,40.849403,0.21991149,-0.23736478,3.5695329e-18},
{0,420,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,-0},
{0,422,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,-0},
{0,424,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,-0},
{0,426,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,-0},
{0,428,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,-0},
{0,430,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,-0},
{0,432,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,-0},
{0,434,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,-0},
{0,436,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,-0},
{0,438,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,-0},
{0,440,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,-0},
{0,442,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,-0},
{0,444,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,-0},
{0,446,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,-0},
{0,448,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,-0},
{0,450,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,-0},
{0,452,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,-0},
{0,454,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,-0},
{0,456,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,-0},
{0,458,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,-0},
{0,460,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,-0},
{0,462,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,-0},
{0,464,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,-0},
{0,466,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,-0},
{0,468,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,-0},
{0,470,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,-0},
{0,472,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,-0},
{0,474,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,-0},
{0,476,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,-0},
{0,478,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,-0},
{0,480,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,-0},
{0,482,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,-0},
{0,484,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,-0},
{0,486,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,-0},
{0,488,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,-0},
{0,490,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,-0},
{0,492,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,-0},
{0,494,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,-0},
{0,496,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,-0},
{0,498,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,-0},
{0,500,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,0},
{0,502,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,0},
{0,504,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,0},
{0,506,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,0},
{0,508,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,0},
{0,510,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,0},
{0,512,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,0},
{0,514,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,0},
{0,516,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,0},
{0,518,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,0},
{0,520,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,0},
{0,522,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,0},
{0,524,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,0},
{0,526,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,0},
{0,528,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,0},
{0,530,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,0},
{0,532,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,0},
{0,534,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,0},
{0,536,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,0},
{0,538,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,0},
{0,540,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,0},
{0,542,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,0},
{0,544,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,0},
{0,546,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,0},
{0,548,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,0},
{0,550,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,0},
{0,552,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,0},
{0,554,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,0},
{0,556,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,0},
{0,558,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,0},
{0,560,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,0},
{0,562,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,0},
{0,564,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,0},
{0,566,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,0},
{0,568,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,0},
{0,570,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,0},
{0,572,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,0},
{0,574,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,0},
{0,576,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,0},
{0,578,11.867148,-5.33319,-80.899925,0.14660765,-0.27227136,0},
{0,580,11.113285,-6.2287908,-30.513477,0.39793506,-2.6319566,0},
{0,582,11.088139,-6.2550522,-30.557306,0.39793506,-2.6319566,0},
{0,584,11.062992,-6.2813136,-30.601135,0.39793506,-2.6319566,0},
{0,586,11.037846,-6.307575,-30.644964,0.39793506,-2.6319566,0},
{0,588,11.012699,-6.3338364,-30.688793,0.39793506,-2.6319566,0},
{0,590,10.987553,-6.3600978,-30.732622,0.39793506,-2.6319566,0},
{0,592,10.962406,-6.3863592,-30.776452,0.39793506,-2.6319566,0},
{0,594,10.93726,-6.4126207,-30.820281,0.39793506,-2.6319566,0},
{0,596,10.912113,-6.4388821,-30.86411,0.39793506,-2.6319566,0},
{0,598,10.886967,-6.4651435,-30.907939,0.39793506,-2.6319566,0},
{0,600,10.86182,-6.4914049,-30.951768,0.39793506,-2.6319566,0},
{0,602,10.836674,-6.5176663,-30.995597,0.39793506,-2.6319566,0},
{0,604,10.811527,-6.5439277,-31.039426,0.39793506,-2.6319566,0},
{0,606,10.786381,-6.5701891,-31.083255,0.39793506,-2.6319566,0},
{0,608,10.761234,-6.5964505,-31.127084,0.39793506,-2.6319566,0},
{0,610,10.736088,-6.622712,-31.170913,0.39793506,-2.6319566,0},
{0,612,10.710941,-6.6489734,-31.214742,0.39793506,-2.6319566,0},
{0,614,10.685795,-6.6752348,-31.258571,0.39793506,-2.6319566,0},
{0,616,10.660648,-6.7014962,-31.3024,0.39793506,-2.6319566,0},
{0,618,10.635502,-6.7277576,-31.346229,0.39793506,-2.6319566,0},
{0,620,10.610355,-6.754019,-31.390058,0.39793506,-2.6319566,0},
{0,622,10.585209,-6.7802804,-31.433887,0.39793506,-2.6319566,0},
{0,624,10.560062,-6.8065419,-31.477716,0.39793506,-2.6319566,0},
{0,626,10.534916,-6.8328033,-31.521545,0.39793506,-2.6319566,0},
{0,628,10.509769,-6.8590647,-31.565374,0.39793506,-2.6319566,0},
{0,630,10.484623,-6.8853261,-31.609203,0.39793506,-2.6319566,0},
{0,632,10.459476,-6.9115875,-31.653032,0.39793506,-2.6319566,0},
{0,634,10.43433,-6.9378489,-31.696861,0.39793506,-2.6319566,0},
{0,636,10.409183,-6.9641103,-31.74069,0.39793506,-2.6319566,0},
{0,638,10.384037,-6.9903717,-31.784519,0.39793506,-2.6319566,0},
{0,640,10.35889,-7.0166332,-31.828348,0.39793506,-2.6319566,0},
{0,642,10.333744,-7.0428946,-31.872177,0.39793506,-2.6319566,0},
{0,644,10.308597,-7.069156,-31.916006,0.39793506,-2.6319566,0},
{0,646,10.283451,-7.0954174,-31.959835,0.39793506,-2.6319566,0},
{0,648,10.258304,-7.1216788,-32.003664,0.39793506,-2.6319566,0},
{0,650,10.233158,-7.1479402,-32.047493,0.39793506,-2.6319566,0},
{0,652,10.208011,-7.1742016,-32.091322,0.39793506,-2.6319566,0},
{0,654,10.182865,-7.2004631,-32.135151,0.39793506,-2.6319566,0},
{0,656,10.157718,-7.2267245,-32.17898,0.39793506,-2.6319566,0},
{0,658,10.132572,-7.2529859,-32.222809,0.39793506,-2.6319566,0},
{0,660,10.107425,-7.2792473,-32.266639,0.39793506,-2.6319566,0},
{0,662,10.082279,-7.3055087,-32.310468,0.39793506,-2.6319566,0},
{0,664,10.057132,-7.3317701,-32.354297,0.39793506,-2.6319566,0},
{0,666,10.031986,-7.3580315,-32.398126,0.39793506,-2.6319566,0},
{0,668,10.006839,-7.3842929,-32.441955,0.39793506,-2.6319566,0},
{0,670,9.9816929,-7.4105544,-32.485784,0.39793506,-2.6319566,0},
{0,672,9.9565464,-7.4368158,-32.529613,0.39793506,-2.6319566,0},
{0,674,9.9313999,-7.4630772,-32.573442,0.39793506,-2.6319566,0},
{0,676,9.9062534,-7.4893386,-32.617271,0.39793506,-2.6319566,0},
{0,678,9.8811069,-7.5156,-32.6611,0.39793506,-2.6319566,0},
{0,680,9.8559604,-7.5418614,-32.704929,0.39793506,-2.6319566,0},
{0,682,9.8308139,-7.5681228,-32.748758,0.39793506,-2.6319566,0},
{0,684,9.8056674,-7.5943843,-32.792587,0.39793506,-2.6319566,0},
{0,686,9.7805209,-7.6206457,-32.836416,0.39793506,-2.6319566,0},
{0,688,9.7553744,-7.6469071,-32.880245,0.39793506,-2.6319566,0},
{0,690,9.7302279,-7.6731685,-32.924074,0.39793506,-2.6319566,0},
{0,692,9.7050814,-7.6994299,-32.967903,0.39793506,-2.6319566,0},
{0,694,9.6799349,-7.7256913,-33.011732,0.39793506,-2.6319566,0},
{0,696,9.6547885,-7.7519527,-33.055561,0.39793506,-2.6319566,0},
{0,698,9.629642,-7.7782141,-33.09939,0.39793506,-2.6319566,0},
{0,700,9.6044955,-7.8044756,-33.143219,0.39793506,-2.6319566,0},
{0,702,9.579349,-7.830737,-33.187048,0.39793506,-2.6319566,0},
{0,704,9.5542025,-7.8569984,-33.230877,0.39793506,-2.6319566,0},
{0,706,9.529056,-7.8832598,-33.274706,0.39793506,-2.6319566,0},
{0,708,9.5039095,-7.9095212,-33.318535,0.39793506,-2.6319566,0},
{0,710,9.478763,-7.9357826,-33.362364,0.39793506,-2.6319566,0},
{0,712,9.4536165,-7.962044,-33.406193,0.39793506,-2.6319566,0},
{0,714,9.42847,-7.9883055,-33.450022,0.39793506,-2.6319566,0},
{0,716,9.4033235,-8.0145669,-33.493851,0.39793506,-2.6319566,0},
{0,718,9.378177,-8.0408283,-33.53768,0.39793506,-2.6319566,0},
{0,720,9.3530305,-8.0670897,-33.581509,0.39793506,-2.6319566,0},
{0,722,9.327884,-8.0933511,-33.625338,0.39793506,-2.6319566,0},
{0,724,9.3027375,-8.1196125,-33.669167,0.39793506,-2.6319566,0},
{0,726,9.2775911,-8.1458739,-33.712997,0.39793506,-2.6319566,0},
{0,728,9.2524446,-8.1721353,-33.756826,0.39793506,-2.6319566,0},
{0,730,9.2272981,-8.1983968,-33.800655,0.39793506,-2.6319566,0},
{0,732,9.2021516,-8.2246582,-33.844484,0.39793506,-2.6319566,0},
{0,734,9.1770051,-8.2509196,-33.888313,0.39793506,-2.6319566,0},
{0,736,9.1518586,-8.277181,-33.932142,0.39793506,-2.6319566,0},
{0,738,9.1267121,-8.3034424,-33.975971,0.39793506,-2.6319566,0},
{0,740,9.1015656,-8.3297038,-34.0198,0.39793506,-2.6319566,0},
{0,742,9.0764191,-8.3559652,-34.063629,0.39793506,-2.6319566,0},
{0,744,9.0512726,-8.3822267,-34.107458,0.39793506,-2.6319566,0},
{0,746,9.0261261,-8.4084881,-34.151287,0.39793506,-2.6319566,0},
{0,748,9.0009796,-8.4347495,-34.195116,0.39793506,-2.6319566,0},
{0,750,8.9758331,-8.4610109,-34.238945,0.39793506,-2.6319566,0},
{0,752,8.9506866,-8.4872723,-34.282774,0.39793506,-2.6319566,0},
{0,754,8.9255401,-8.5135337,-34.326603,0.39793506,-2.6319566,0},
{0,756,8.9003937,-8.5397951,-34.370432,0.39793506,-2.6319566,0},
{0,758,8.8752472,-8.5660565,-34.414261,0.39793506,-2.6319566,0},
{0,760,8.8501007,-8.592318,-34.45809,0.39793506,-2.6319566,0},
{0,762,8.8249542,-8.6185794,-34.501919,0.39793506,-2.6319566,0},
{0,764,8.7998077,-8.6448408,-34.545748,0.39793506,-2.6319566,0},
{0,766,8.7746612,-8.6711022,-34.589577,0.39793506,-2.6319566,0},
{0,768,8.7495147,-8.6973636,-34.633406,0.39793506,-2.6319566,0},
{0,770,8.7243682,-8.723625,-34.677235,0.39793506,-2.6319566,0},
{0,772,8.6992217,-8.7498864,-34.721064,0.39793506,-2.6319566,0},
{0,774,8.6740752,-8.7761479,-34.764893,0.39793506,-2.6319566,0},
{0,776,8.6489287,-8.8024093,-34.808722,0.39793506,-2.6319566,0},
{0,778,8.6237822,-8.8286707,-34.852551,0.39793506,-2.6319566,0},
{0,780,8.5986357,-8.8549321,-34.89638,0.39793506,-2.6319566,0},
{0,782,8.5734892,-8.8811935,-34.940209,0.39793506,-2.6319566,0},
{0,784,8.5483427,-8.9074549,-34.984038,0.39793506,-2.6319566,0},
{0,786,8.5231963,-8.9337163,-35.027867,0.39793506,-2.6319566,0},
{0,788,8.4980498,-8.9599777,-35.071696,0.39793506,-2.6319566,0},
{0,790,8.4729033,-8.9862392,-35.115525,0.39793506,-2.6319566,0},
{0,792,8.4477568,-9.0125006,-35.159355,0.39793506,-2.6319566,0},
{0,794,8.4226103,-9.038762,-35.203184,0.39793506,-2.6319566,0},
{0,796,8.3974638,-9.0650234,-35.247013,0.39793506,-2.6319566,0},
{0,798,8.3723173,-9.0912848,-35.290842,0.39793506,-2.6319566,0},
{0,800,8.3471708,-9.1175462,-35.334671,0.39793506,-2.6319566,0},
{0,802,8.3220243,-9.1438076,-35.3785,0.39793506,-2.6319566,0},
{0,804,8.2968778,-9.1700691,-35.422329,0.39793506,-2.6319566,0},
{0,806,8.2717313,-9.1963305,-35.466158,0.39793506,-2.6319566,0},
{0,808,8.2465848,-9.2225919,-35.509987,0.39793506,-2.6319566,0},
{0,810,8.2214383,-9.2488533,-35.553816,0.39793506,-2.6319566,0},
{0,812,8.1962918,-9.2751147,-35.597645,0.39793506,-2.6319566,0},
{0,814,8.1711453,-9.3013761,-35.641474,0.39793506,-2.6319566,0},
{0,816,8.1459989,-9.3276375,-35.685303,0.39793506,-2.6319566,0},
{0,818,8.1208524,-9.3538989,-35.729132,0.39793506,-2.6319566,0},
{0,820,8.0957059,-9.3801604,-35.772961,0.39793506,-2.6319566,0},
{0,822,8.0705594,-9.4064218,-35.81679,0.39793506,-2.6319566,0},
{0,824,8.0454129,-9.4326832,-35.860619,0.39793506,-2.6319566,0},
{0,826,8.0202664,-9.4589446,-35.904448,0.39793506,-2.6319566,0},
{0,828,7.9951199,-9.485206,-35.948277,0.39793506,-2.6319566,0},
{0,830,7.9699734,-9.5114674,-35.992106,0.39793506,-2.6319566,0},
{0,832,7.9448269,-9.5377288,-36.035935,0.39793506,-2.6319566,0},
{0,834,7.9196804,-9.5639903,-36.079764,0.39793506,-2.6319566,0},
{0,836,7.8945339,-9.5902517,-36.123593,0.39793506,-2.6319566,0},
{0,838,7.8693874,-9.6165131,-36.167422,0.39793506,-2.6319566,0},
{0,840,7.8442409,-9.6427745,-36.211251,0.39793506,-2.6319566,0},
{0,842,7.8190944,-9.6690359,-36.25508,0.39793506,-2.6319566,0},
{0,844,7.7939479,-9.6952973,-36.298909,0.39793506,-2.6319566,0},
{0,846,7.7688014,-9.7215587,-36.342738,0.39793506,-2.6319566,0},
{0,848,7.743655,-9.7478202,-36.386567,0.39793506,-2.6319566,0},
{0,850,7.7185085,-9.7740816,-36.430396,0.39793506,-2.6319566,0},
{0,852,7.693362,-9.800343,-36.474225,0.39793506,-2.6319566,0},
{0,854,7.6682155,-9.8266044,-36.518054,0.39793506,-2.6319566,0},
{0,856,7.643069,-9.8528658,-36.561883,0.39793506,-2.6319566,0},
{0,858,7.6179225,-9.8791272,-36.605712,0.39793506,-2.6319566,0},
{0,860,7.592776,-9.9053886,-36.649542,0.39793506,-2.6319566,0},
{0,862,7.5676295,-9.93165,-36.693371,0.39793506,-2.6319566,0},
{0,864,7.542483,-9.9579115,-36.7372,0.39793506,-2.6319566,0},
{0,866,7.5173365,-9.9841729,-36.781029,0.39793506,-2.6319566,0},
{0,868,7.49219,-10.010434,-36.824858,0.39793506,-2.6319566,0},
{0,870,7.4670435,-10.036696,-36.868687,0.39793506,-2.6319566,0},
{0,872,7.441897,-10.062957,-36.912516,0.39793506,-2.6319566,0},
{0,874,7.4167505,-10.089219,-36.956345,0.39793506,-2.6319566,0},
{0,876,7.391604,-10.11548,-37.000174,0.39793506,-2.6319566,0},
{0,878,7.3664576,-10.141741,-37.044003,0.39793506,-2.6319566,0},
{0,880,7.3413111,-10.168003,-37.087832,0.39793506,-2.6319566,0},
{0,882,7.3161646,-10.194264,-37.131661,0.39793506,-2.6319566,0},
{0,884,7.2910181,-10.220526,-37.17549,0.39793506,-2.6319566,0},
{0,886,7.2658716,-10.246787,-37.219319,0.39793506,-2.6319566,0},
{0,888,7.2407251,-10.273048,-37.263148,0.39793506,-2.6319566,0},
{0,890,7.2155786,-10.29931,-37.306977,0.39793506,-2.6319566,0},
{0,892,7.1904321,-10.325571,-37.350806,0.39793506,-2.6319566,0},
{0,894,7.1652856,-10.351833,-37.394635,0.39793506,-2.6319566,0},
{0,896,7.1401391,-10.378094,-37.438464,0.39793506,-2.6319566,0},
{0,898,7.1149926,-10.404355,-37.482293,0.39793506,-2.6319566,0},
{0,900,-0.0014793649,-8.6539803,39.50174,0.083775803,0.090757124,0},
{0,902,-0.00081368425,-8.6565127,39.511221,0.084187276,0.090757124,0},
{0,904,-0.00014800356,-8.6590451,39.520702,0.084598749,0.090757124,0},
{0,906,0.00051767713,-8.6615776,39.530184,0.085010221,0.090757124,0},
{0,908,0.0011833578,-8.66411,39.539665,0.085421694,0.090757124,0},
{0,910,0.0018490385,-8.6666424,39.549146,0.085833166,0.090757124,0},
{0,912,0.0025147192,-8.6691749,39.558628,0.086244639,0.090757124,0},
{0,914,0.0031803999,-8.6717073,39.568109,0.086656111,0.090757124,0},
{0,916,0.0038460806,-8.6742397,39.57759,0.087067584,0.090757124,0},
{0,918,0.0045117612,-8.6767722,39.587072,0.087479056,0.090757124,0},
{0,920,0.0051774419,-8.6793046,39.596553,0.087890529,0.090757124,0},
{0,922,0.0058431226,-8.681837,39.606034,0.088302001,0.090757124,0},
{0,924,0.0065088033,-8.6843695,39.615516,0.088713474,0.090757124,0},
{0,926,0.007174484,-8.6869019,39.624997,0.089124946,0.090757124,0},
{0,928,0.0078401647,-8.6894343,39.634478,0.089536419,0.090757124,0},
{0,930,0.0085058454,-8.6919668,39.64396,0.089947891,0.090757124,0},
{0,932,0.0091715261,-8.6944992,39.653441,0.090359364,0.090757124,0},
{0,934,0.0098372067,-8.6970316,39.662922,0.090770836,0.090757124,0},
{0,936,0.010502887,-8.6995641,39.672404,0.091182309,0.090757124,0},
{0,938,0.011168568,-8.7020965,39.681885,0.091593781,0.090757124,0},
{0,940,0.011834249,-8.7046289,39.691366,0.092005254,0.090757124,0},
{0,942,0.012499929,-8.7071614,39.700848,0.092416727,0.090757124,0},
{0,944,0.01316561,-8.7096938,39.710329,0.092828199,0.090757124,0},
{0,946,0.013831291,-8.7122262,39.71981,0.093239672,0.090757124,0},
{0,948,0.014496972,-8.7147587,39.729292,0.093651144,0.090757124,0},
{0,950,0.015162652,-8.7172911,39.738773,0.094062617,0.090757124,0},
{0,952,0.015828333,-8.7198235,39.748254,0.094474089,0.090757124,0},
{0,954,0.016494014,-8.722356,39.757736,0.094885562,0.090757124,0},
{0,956,0.017159694,-8.7248884,39.767217,0.095297034,0.090757124,0},
{0,958,0.017825375,-8.7274209,39.776698,0.095708507,0.090757124,0},
{0,960,0.018491056,-8.7299533,39.78618,0.096119979,0.090757124,0},
{0,962,0.019156736,-8.7324857,39.795661,0.096531452,0.090757124,0},
{0,964,0.019822417,-8.7350182,39.805143,0.096942924,0.090757124,0},
{0,966,0.020488098,-8.7375506,39.814624,0.097354397,0.090757124,0},
{0,968,0.021153778,-8.740083,39.824105,0.097765869,0.090757124,0},
{0,970,0.021819459,-8.7426155,39.833587,0.098177342,0.090757124,0},
{0,972,0.02248514,-8.7451479,39.843068,0.098588814,0.090757124,0},
{0,974,0.02315082,-8.7476803,39.852549,0.099000287,0.090757124,0},
{0,976,0.023816501,-8.7502128,39.862031,0.099411759,0.090757124,0},
{0,978,0.024482182,-8.7527452,39.871512,0.099823232,0.090757124,0},
{0,980,0.025147863,-8.7552776,39.880993,0.1002347,0.090757124,0},
{0,982,0.025813543,-8.7578101,39.890475,0.10064618,0.090757124,0},
{0,984,0.026479224,-8.7603425,39.899956,0.10105765,0.090757124,0},
{0,986,0.027144905,-8.7628749,39.909437,0.10146912,0.090757124,0},
{0,988,0.027810585,-8.7654074,39.918919,0.10188059,0.090757124,0},
{0,990,0.028476266,-8.7679398,39.9284,0.10229207,0.090757124,0},
{0,992,0.029141947,-8.7704722,39.937881,0.10270354,0.090757124,0},
{0,994,0.029807627,-8.7730047,39.947363,0.10311501,0.090757124,0},
{0,996,0.030473308,-8.7755371,39.956844,0.10352648,0.090757124,0},
{0,998,0.031138989,-8.7780695,39.966325,0.10393796,0.090757124,0},
{0,1000,0.031804669,-8.780602,39.975807,0.10434943,0.090757124,0},
{0,1002,0.03247035,-8.7831344,39.985288,0.1047609,0.090757124,0},
{0,1004,0.033136031,-8.7856668,39.994769,0.10517237,0.090757124,0},
{0,1006,0.033801711,-8.7881993,40.004251,0.10558385,0.090757124,0},
{0,1008,0.034467392,-8.7907317,40.013732,0.10599532,0.090757124,0},
{0,1010,0.035133073,-8.7932641,40.023213,0.10640679,0.090757124,0},
{0,1012,0.035798754,-8.7957966,40.032695,0.10681826,0.090757124,0},
{0,1014,0.036464434,-8.798329,40.042176,0.10722974,0.090757124,0},
{0,1016,0.037130115,-8.8008614,40.051657,0.10764121,0.090757124,0},
{0,1018,0.037795796,-8.8033939,40.061139,0.10805268,0.090757124,0},
{0,1020,0.038461476,-8.8059263,40.07062,0.10846416,0.090757124,0},
{0,1022,0.039127157,-8.8084588,40.080101,0.10887563,0.090757124,0},
{0,1024,0.039792838,-8.8109912,40.089583,0.1092871,0.090757124,0},
{0,1026,0.040458518,-8.8135236,40.099064,0.10969857,0.090757124,0},
{0,1028,0.041124199,-8.8160561,40.108546,0.11011005,0.090757124,0},
{0,1030,0.04178988,-8.8185885,40.118027,0.11052152,0.090757124,0},
{0,1032,0.04245556,-8.8211209,40.127508,0.11093299,0.090757124,0},
{0,1034,0.043121241,-8.8236534,40.13699,0.11134446,0.090757124,0},
{0,1036,0.043786922,-8.8261858,40.146471,0.11175594,0.090757124,0},
{0,1038,0.044452602,-8.8287182,40.155952,0.11216741,0.090757124,0},
{0,1040,0.045118283,-8.8312507,40.165434,0.11257888,0.090757124,0},
{0,1042,0.045783964,-8.8337831,40.174915,0.11299035,0.090757124,0},
{0,1044,0.046449644,-8.8363155,40.184396,0.11340183,0.090757124,0},
{0,1046,0.047115325,-8.838848,40.193878,0.1138133,0.090757124,0},
{0,1048,0.047781006,-8.8413804,40.203359,0.11422477,0.090757124,0},
{0,1050,0.048446687,-8.8439128,40.21284,0.11463624,0.090757124,0},
{0,1052,0.049112367,-8.8464453,40.222322,0.11504772,0.090757124,0},
{0,1054,0.049778048,-8.8489777,40.231803,0.11545919,0.090757124,0},
{0,1056,0.050443729,-8.8515101,40.241284,0.11587066,0.090757124,0},
{0,1058,0.051109409,-8.8540426,40.250766,0.11628213,0.090757124,0},
{0,1060,0.05177509,-8.856575,40.260247,0.11669361,0.090757124,0},
{0,1062,0.052440771,-8.8591074,40.269728,0.11710508,0.090757124,0},
{0,1064,0.053106451,-8.8616399,40.27921,0.11751655,0.090757124,0},
{0,1066,0.053772132,-8.8641723,40.288691,0.11792802,0.090757124,0},
{0,1068,0.054437813,-8.8667047,40.298172,0.1183395,0.090757124,0},
{0,1070,0.055103493,-8.8692372,40.307654,0.11875097,0.090757124,0},
{0,1072,0.055769174,-8.8717696,40.317135,0.11916244,0.090757124,0},
{0,1074,0.056434855,-8.874302,40.326616,0.11957391,0.090757124,0},
{0,1076,0.057100535,-8.8768345,40.336098,0.11998539,0.090757124,0},
{0,1078,0.057766216,-8.8793669,40.345579,0.12039686,0.090757124,0},
{0,1080,0.058431897,-8.8818993,40.35506,0.12080833,0.090757124,0},
{0,1082,0.059097578,-8.8844318,40.364542,0.1212198,0.090757124,0},
{0,1084,0.059763258,-8.8869642,40.374023,0.12163128,0.090757124,0},
{0,1086,0.060428939,-8.8894967,40.383504,0.12204275,0.090757124,0},
{0,1088,0.06109462,-8.8920291,40.392986,0.12245422,0.090757124,0},
{0,1090,0.0617603,-8.8945615,40.402467,0.12286569,0.090757124,0},
{0,1092,0.062425981,-8.897094,40.411949,0.12327717,0.090757124,0},
{0,1094,0.063091662,-8.8996264,40.42143,0.12368864,0.090757124,0},
{0,1096,0.063757342,-8.9021588,40.430911,0.12410011,0.090757124,0},
{0,1098,0.064423023,-8.9046913,40.440393,0.12451158,0.090757124,0},
{0,1100,0.065088704,-8.9072237,40.449874,0.12492306,0.090757124,0},
{0,1102,0.065754384,-8.9097561,40.459355,0.12533453,0.090757124,0},
{0,1104,0.066420065,-8.9122886,40.468837,0.125746,0.090757124,0},
{0,1106,0.067085746,-8.914821,40.478318,0.12615747,0.090757124,0},
{0,1108,0.067751426,-8.9173534,40.487799,0.12656895,0.090757124,0},
{0,1110,0.068417107,-8.9198859,40.497281,0.12698042,0.090757124,0},
{0,1112,0.069082788,-8.9224183,40.506762,0.12739189,0.090757124,0},
{0,1114,0.069748469,-8.9249507,40.516243,0.12780336,0.090757124,0},
{0,1116,0.070414149,-8.9274832,40.525725,0.12821484,0.090757124,0},
{0,1118,0.07107983,-8.9300156,40.535206,0.12862631,0.090757124,0},
{0,1120,0.071745511,-8.932548,40.544687,0.12903778,0.090757124,0},
{0,1122,0.072411191,-8.9350805,40.554169,0.12944925,0.090757124,0},
{0,1124,0.073076872,-8.9376129,40.56365,0.12986073,0.090757124,0},
{0,1126,0.073742553,-8.9401453,40.573131,0.1302722,0.090757124,0},
{0,1128,0.074408233,-8.9426778,40.582613,0.13068367,0.090757124,0},
{0,1130,0.075073914,-8.9452102,40.592094,0.13109514,0.090757124,0},
{0,1132,0.075739595,-8.9477426,40.601575,0.13150662,0.090757124,0},
{0,1134,0.076405275,-8.9502751,40.611057,0.13191809,0.090757124,0},
{0,1136,0.077070956,-8.9528075,40.620538,0.13232956,0.090757124,0},
{0,1138,0.077736637,-8.9553399,40.630019,0.13274103,0.090757124,0},
{0,1140,0.078402317,-8.9578724,40.639501,0.13315251,0.090757124,0},
{0,1142,0.079067998,-8.9604048,40.648982,0.13356398,0.090757124,0},
{0,1144,0.079733679,-8.9629372,40.658463,0.13397545,0.090757124,0},
{0,1146,0.08039936,-8.9654697,40.667945,0.13438692,0.090757124,0},
{0,1148,0.08106504,-8.9680021,40.677426,0.1347984,0.090757124,0},
{0,1150,0.081730721,-8.9705346,40.686907,0.13520987,0.090757124,0},
{0,1152,0.082396402,-8.973067,40.696389,0.13562134,0.090757124,0},
{0,1154,0.083062082,-8.9755994,40.70587,0.13603281,0.090757124,0},
{0,1156,0.083727763,-8.9781319,40.715352,0.13644429,0.090757124,0},
{0,1158,0.084393444,-8.9806643,40.724833,0.13685576,0.090757124,0},
{0,1160,0.085059124,-8.9831967,40.734314,0.13726723,0.090757124,0},
{0,1162,0.085724805,-8.9857292,40.743796,0.1376787,0.090757124,0},
{0,1164,0.086390486,-8.9882616,40.753277,0.13809018,0.090757124,0},
{0,1166,0.087056166,-8.990794,40.762758,0.13850165,0.090757124,0},
{0,1168,0.087721847,-8.9933265,40.77224,0.13891312,0.090757124,0},
{0,1170,0.088387528,-8.9958589,40.781721,0.13932459,0.090757124,0},
{0,1172,0.089053208,-8.9983913,40.791202,0.13973607,0.090757124,0},
{0,1174,0.089718889,-9.0009238,40.800684,0.14014754,0.090757124,0},
{0,1176,0.09038457,-9.0034562,40.810165,0.14055901,0.090757124,0},
{0,1178,0.09105025,-9.0059886,40.819646,0.14097048,0.090757124,0},
{0,1180,0.091715931,-9.0085211,40.829128,0.14138196,0.090757124,0},
{0,1182,0.092381612,-9.0110535,40.838609,0.14179343,0.090757124,0},
{0,1184,0.093047293,-9.0135859,40.84809,0.1422049,0.090757124,0},
{0,1186,0.093712973,-9.0161184,40.857572,0.14261637,0.090757124,0},
{0,1188,0.094378654,-9.0186508,40.867053,0.14302785,0.090757124,0},
{0,1190,0.095044335,-9.0211832,40.876534,0.14343932,0.090757124,0},
{0,1192,0.095710015,-9.0237157,40.886016,0.14385079,0.090757124,0},
{0,1194,0.096375696,-9.0262481,40.895497,0.14426226,0.090757124,0},
{0,1196,0.097041377,-9.0287805,40.904978,0.14467374,0.090757124,0},
{0,1198,0.097707057,-9.031313,40.91446,0.14508521,0.090757124,0},
{0,1200,0.098372738,-9.0338454,40.923941,0.14549668,0.090757124,0},
{0,1202,0.099038419,-9.0363778,40.933422,0.14590815,0.090757124,0},
{0,1204,0.099704099,-9.0389103,40.942904,0.14631963,0.090757124,0},
{0,1206,0.10036978,-9.0414427,40.952385,0.1467311,0.090757124,0},
{0,1208,0.10103546,-9.0439751,40.961866,0.14714257,0.090757124,0},
{0,1210,0.10170114,-9.0465076,40.971348,0.14755405,0.090757124,0},
{0,1212,0.10236682,-9.04904,40.980829,0.14796552,0.090757124,0},
{0,1214,0.1030325,-9.0515725,40.99031,0.14837699,0.090757124,0},
{0,1216,0.10369818,-9.0541049,40.999792,0.14878846,0.090757124,0},
{0,1218,0.10436386,-9.0566373,41.009273,0.14919994,0.090757124,0},
{0,1220,0.10502954,-9.0591698,41.018755,0.14961141,0.090757124,0},
{0,1222,0.10569523,-9.0617022,41.028236,0.15002288,0.090757124,0},
{0,1224,0.10636091,-9.0642346,41.037717,0.15043435,0.090757124,0},
{0,1226,0.10702659,-9.0667671,41.047199,0.15084583,0.090757124,0},
{0,1228,0.10769227,-9.0692995,41.05668,0.1512573,0.090757124,0},
{0,1230,0.10835795,-9.0718319,41.066161,0.15166877,0.090757124,0},
{0,1232,0.10902363,-9.0743644,41.075643,0.15208024,0.090757124,0},
{0,1234,0.10968931,-9.0768968,41.085124,0.15249172,0.090757124,0},
{0,1236,0.11035499,-9.0794292,41.094605,0.15290319,0.090757124,0},
{0,1238,0.11102067,-9.0819617,41.104087,0.15331466,0.090757124,0},
{0,1240,0.11168635,-9.0844941,41.113568,0.15372613,0.090757124,0},
{0,1242,0.11235203,-9.0870265,41.123049,0.15413761,0.090757124,0},
{0,1244,0.11301771,-9.089559,41.132531,0.15454908,0.090757124,0},
{0,1246,0.11368339,-9.0920914,41.142012,0.15496055,0.090757124,0},
{0,1248,0.11434907,-9.0946238,41.151493,0.15537202,0.090757124,0},
{0,1250,0.11501476,-9.0971563,41.160975,0.1557835,0.090757124,0},
{0,1252,0.11568044,-9.0996887,41.170456,0.15619497,0.090757124,0},
{0,1254,0.11634612,-9.1022211,41.179937,0.15660644,0.090757124,0},
{0,1256,0.1170118,-9.1047536,41.189419,0.15701791,0.090757124,0},
{0,1258,0.11767748,-9.107286,41.1989,0.15742939,0.090757124,0},
{0,1260,0.11834316,-9.1098184,41.208381,0.15784086,0.090757124,0},
{0,1262,0.11900884,-9.1123509,41.217863,0.15825233,0.090757124,0},
{0,1264,0.11967452,-9.1148833,41.227344,0.1586638,0.090757124,0},
{0,1266,0.1203402,-9.1174157,41.236825,0.15907528,0.090757124,0},
{0,1268,0.12100588,-9.1199482,41.246307,0.15948675,0.090757124,0},
{0,1270,0.12167156,-9.1224806,41.255788,0.15989822,0.090757124,0},
{0,1272,0.12233724,-9.125013,41.265269,0.16030969,0.090757124,0},
{0,1274,0.12300292,-9.1275455,41.274751,0.16072117,0.090757124,0},
{0,1276,0.1236686,-9.1300779,41.284232,0.16113264,0.090757124,0},
{0,1278,0.12433428,-9.1326104,41.293713,0.16154411,0.090757124,0},
{0,1280,0.12499997,-9.1351428,41.303195,0.16195558,0.090757124,0},
{0,1282,0.12566565,-9.1376752,41.312676,0.16236706,0.090757124,0},
{0,1284,0.12633133,-9.1402077,41.322158,0.16277853,0.090757124,0},
{0,1286,0.12699701,-9.1427401,41.331639,0.16319,0.090757124,0},
{0,1288,0.12766269,-9.1452725,41.34112,0.16360147,0.090757124,0},
{0,1290,0.12832837,-9.147805,41.350602,0.16401295,0.090757124,0},
{0,1292,0.12899405,-9.1503374,41.360083,0.16442442,0.090757124,0},
{0,1294,0.12965973,-9.1528698,41.369564,0.16483589,0.090757124,0},
{0,1296,0.13032541,-9.1554023,41.379046,0.16524736,0.090757124,0},
{0,1298,0.13099109,-9.1579347,41.388527,0.16565884,0.090757124,0},
{0,1300,0.13165677,-9.1604671,41.398008,0.16607031,0.090757124,0},
{0,1302,0.13232245,-9.1629996,41.40749,0.16648178,0.090757124,0},
{0,1304,0.13298813,-9.165532,41.416971,0.16689325,0.090757124,0},
{0,1306,0.13365381,-9.1680644,41.426452,0.16730473,0.090757124,0},
{0,1308,0.1343195,-9.1705969,41.435934,0.1677162,0.090757124,0},
{0,1310,0.13498518,-9.1731293,41.445415,0.16812767,0.090757124,0},
{0,1312,0.13565086,-9.1756617,41.454896,0.16853914,0.090757124,0},
{0,1314,0.13631654,-9.1781942,41.464378,0.16895062,0.090757124,0},
{0,1316,0.13698222,-9.1807266,41.473859,0.16936209,0.090757124,0},
{0,1318,0.1376479,-9.183259,41.48334,0.16977356,0.090757124,0},
{0,1320,0.13831358,-9.1857915,41.492822,0.17018503,0.090757124,0},
{0,1322,0.13897926,-9.1883239,41.502303,0.17059651,0.090757124,0},
{0,1324,0.13964494,-9.1908563,41.511784,0.17100798,0.090757124,0},
{0,1326,0.14031062,-9.1933888,41.521266,0.17141945,0.090757124,0},
{0,1328,0.1409763,-9.1959212,41.530747,0.17183092,0.090757124,0},
{0,1330,0.14164198,-9.1984536,41.540228,0.1722424,0.090757124,0},
{0,1332,0.14230766,-9.2009861,41.54971,0.17265387,0.090757124,0},
{0,1334,0.14297334,-9.2035185,41.559191,0.17306534,0.090757124,0},
{0,1336,0.14363902,-9.2060509,41.568672,0.17347681,0.090757124,0},
{0,1338,0.14430471,-9.2085834,41.578154,0.17388829,0.090757124,0},
{0,1340,0.14497039,-9.2111158,41.587635,0.17429976,0.090757124,0},
{0,1342,0.14563607,-9.2136483,41.597116,0.17471123,0.090757124,0},
{0,1344,0.14630175,-9.2161807,41.606598,0.1751227,0.090757124,0},
{0,1346,0.14696743,-9.2187131,41.616079,0.17553418,0.090757124,0},
{0,1348,0.14763311,-9.2212456,41.625561,0.17594565,0.090757124,0},
{0,1350,0.14829879,-9.223778,41.635042,0.17635712,0.090757124,0},
{0,1352,0.14896447,-9.2263104,41.644523,0.17676859,0.090757124,0},
{0,1354,0.14963015,-9.2288429,41.654005,0.17718007,0.090757124,0},
{0,1356,0.15029583,-9.2313753,41.663486,0.17759154,0.090757124,0},
{0,1358,0.15096151,-9.2339077,41.672967,0.17800301,0.090757124,0},
{0,1360,0.15162719,-9.2364402,41.682449,0.17841448,0.090757124,0},
{0,1362,0.15229287,-9.2389726,41.69193,0.17882596,0.090757124,0},
{0,1364,0.15295855,-9.241505,41.701411,0.17923743,0.090757124,0},
{0,1366,0.15362424,-9.2440375,41.710893,0.1796489,0.090757124,0},
{0,1368,0.15428992,-9.2465699,41.720374,0.18006037,0.090757124,0},
{0,1370,0.1549556,-9.2491023,41.729855,0.18047185,0.090757124,0},
{0,1372,0.15562128,-9.2516348,41.739337,0.18088332,0.090757124,0},
{0,1374,0.15628696,-9.2541672,41.748818,0.18129479,0.090757124,0},
{0,1376,0.15695264,-9.2566996,41.758299,0.18170626,0.090757124,0},
{0,1378,0.15761832,-9.2592321,41.767781,0.18211774,0.090757124,0},
{0,1380,0.158284,-9.2617645,41.777262,0.18252921,0.090757124,0},
{0,1382,0.15894968,-9.2642969,41.786743,0.18294068,0.090757124,0},
{0,1384,0.15961536,-9.2668294,41.796225,0.18335215,0.090757124,0},
{0,1386,0.16028104,-9.2693618,41.805706,0.18376363,0.090757124,0},
{0,1388,0.16094672,-9.2718942,41.815187,0.1841751,0.090757124,0},
{0,1390,0.1616124,-9.2744267,41.824669,0.18458657,0.090757124,0},
{0,1392,0.16227808,-9.2769591,41.83415,0.18499805,0.090757124,0},
{0,1394,0.16294376,-9.2794915,41.843631,0.18540952,0.090757124,0},
{0,1396,0.16360945,-9.282024,41.853113,0.18582099,0.090757124,0},
{0,1398,0.16427513,-9.2845564,41.862594,0.18623246,0.090757124,0},
{0,1400,0.16494081,-9.2870888,41.872075,0.18664394,0.090757124,0},
{0,1402,0.16560649,-9.2896213,41.881557,0.18705541,0.090757124,0},
{0,1404,0.16627217,-9.2921537,41.891038,0.18746688,0.090757124,0},
{0,1406,0.16693785,-9.2946862,41.90052,0.18787835,0.090757124,0},
{0,1408,0.16760353,-9.2972186,41.910001,0.18828983,0.090757124,0},
{1,0,-0.93594569,-16.908064,-35.859772,0.083775803,-3.169518,0},
{1,2,-0.93433167,-16.902488,-35.892568,0.083775803,-3.169518,0},
{1,4,-0.93271764,-16.896912,-35.925364,0.083775803,-3.169518,0},
{1,6,-0.93110362,-16.891335,-35.95816,0.083775803,-3.169518,0},
{1,8,-0.9294896,-16.885759,-35.990956,0.083775803,-3.169518,0},
{1,10,-0.92787557,-16.880183,-36.023752,0.083775803,-3.169518,0},
{1,12,-0.92626155,-16.874607,-36.056548,0.083775803,-3.169518,0},
{1,14,-0.92464753,-16.869031,-36.089344,0.083775803,-3.169518,0},
{1,16,-0.9230335,-16.863455,-36.12214,0.083775803,-3.169518,0},
{1,18,-0.92141948,-16.857879,-36.154936,0.083775803,-3.169518,0},
{1,20,-0.91980546,-16.852302,-36.187732,0.083775803,-3.169518,0},
{1,22,-0.91819143,-16.846726,-36.220528,0.083775803,-3.169518,0},
{1,24,-0.91657741,-16.84115,-36.253324,0.083775803,-3.169518,0},
{1,26,-0.91496338,-16.835574,-36.28612,0.083775803,-3.169518,0},
{1,28,-0.91334936,-16.829998,-36.318917,0.083775803,-3.169518,0},
{1,30,-0.91173534,-16.824422,-36.351713,0.083775803,-3.169518,0},
{1,32,-0.91012131,-16.818845,-36.384509,0.083775803,-3.169518,0},
{1,34,-0.90850729,-16.813269,-36.417305,0.083775803,-3.169518,0},
{1,36,-0.90689327,-16.807693,-36.450101,0.083775803,-3.169518,0},
{1,38,-0.90527924,-16.802117,-36.482897,0.083775803,-3.169518,0},
{1,40,-0.90366522,-16.796541,-36.515693,0.083775803,-3.169518,0},
{1,42,-0.9020512,-16.790965,-36.548489,0.083775803,-3.169518,0},
{1,44,-0.90043717,-16.785389,-36.581285,0.083775803,-3.169518,0},
{1,46,-0.89882315,-16.779812,-36.614081,0.083775803,-3.169518,0},
{1,48,-0.89720913,-16.774236,-36.646877,0.083775803,-3.169518,0},
{1,50,-0.8955951,-16.76866,-36.679673,0.083775803,-3.169518,0},
{1,52,-0.89398108,-16.763084,-36.712469,0.083775803,-3.169518,0},
{1,54,-0.89236706,-16.757508,-36.745265,0.083775803,-3.169518,0},
{1,56,-0.89075303,-16.751932,-36.778061,0.083775803,-3.169518,0},
{1,58,-0.88913901,-16.746355,-36.810857,0.083775803,-3.169518,0},
{1,60,-0.88752499,-16.740779,-36.843653,0.083775803,-3.169518,0},
{1,62,-0.88591096,-16.735203,-36.87645,0.083775803,-3.169518,0},
{1,64,-0.88429694,-16.729627,-36.909246,0.083775803,-3.169518,0},
{1,66,-0.88268292,-16.724051,-36.942042,0.083775803,-3.169518,0},
{1,68,-0.88106889,-16.718475,-36.974838,0.083775803,-3.169518,0},
{1,70,-0.87945487,-16.712899,-37.007634,0.083775803,-3.169518,0},
{1,72,-0.87784085,-16.707322,-37.04043,0.083775803,-3.169518,0},
{1,74,-0.87622682,-16.701746,-37.073226,0.083775803,-3.169518,0},
{1,76,-0.8746128,-16.69617,-37.106022,0.083775803,-3.169518,0},
{1,78,-0.87299878,-16.690594,-37.138818,0.083775803,-3.169518,0},
{1,80,-0.87138475,-16.685018,-37.171614,0.083775803,-3.169518,0},
{1,82,-0.86977073,-16.679442,-37.20441,0.083775803,-3.169518,0},
{1,84,-0.8681567,-16.673865,-37.237206,0.083775803,-3.169518,0},
{1,86,-0.86654268,-16.668289,-37.270002,0.083775803,-3.169518,0},
{1,88,-0.86492866,-16.662713,-37.302798,0.083775803,-3.169518,0},
{1,90,-0.86331463,-16.657137,-37.335594,0.083775803,-3.169518,0},
{1,92,-0.86170061,-16.651561,-37.36839,0.083775803,-3.169518,0},
{1,94,-0.86008659,-16.645985,-37.401186,0.083775803,-3.169518,0},
{1,96,-0.85847256,-16.640409,-37.433983,0.083775803,-3.169518,0},
{1,98,-0.85685854,-16.634832,-37.466779,0.083775803,-3.169518,0},
{1,100,-0.85524452,-16.629256,-37.499575,0.083775803,-3.169518,0},
{1,102,-0.85363049,-16.62368,-37.532371,0.083775803,-3.169518,0},
{1,104,-0.85201647,-16.618104,-37.565167,0.083775803,-3.169518,0},
{1,106,-0.85040245,-16.612528,-37.597963,0.083775803,-3.169518,0},
{1,108,-0.84878842,-16.606952,-37.630759,0.083775803,-3.169518,0},
{1,110,-0.8471744,-16.601375,-37.663555,0.083775803,-3.169518,0},
{1,112,-0.84556038,-16.595799,-37.696351,0.083775803,-3.169518,0},
{1,114,-0.84394635,-16.590223,-37.729147,0.083775803,-3.169518,0},
{1,116,-0.84233233,-16.584647,-37.761943,0.083775803,-3.169518,0},
{1,118,-0.84071831,-16.579071,-37.794739,0.083775803,-3.169518,0},
{1,120,-0.83910428,-16.573495,-37.827535,0.083775803,-3.169518,0},
{1,122,-0.83749026,-16.567919,-37.860331,0.083775803,-3.169518,0},
{1,124,-0.83587624,-16.562342,-37.893127,0.083775803,-3.169518,0},
{1,126,-0.83426221,-16.556766,-37.925923,0.083775803,-3.169518,0},
{1,128,-0.83264819,-16.55119,-37.958719,0.083775803,-3.169518,0},
{1,130,-0.83103417,-16.545614,-37.991516,0.083775803,-3.169518,0},
{1,132,-0.82942014,-16.540038,-38.024312,0.083775803,-3.169518,0},
{1,134,-0.82780612,-16.534462,-38.057108,0.083775803,-3.169518,0},
{1,136,-0.8261921,-16.528885,-38.089904,0.083775803,-3.169518,0},
{1,138,-0.82457807,-16.523309,-38.1227,0.083775803,-3.169518,0},
{1,140,-0.82296405,-16.517733,-38.155496,0.083775803,-3.169518,0},
{1,142,-0.82135002,-16.512157,-38.188292,0.083775803,-3.169518,0},
{1,144,-0.819736,-16.506581,-38.221088,0.083775803,-3.169518,0},
{1,146,-0.81812198,-16.501005,-38.253884,0.083775803,-3.169518,0},
{1,148,-0.81650795,-16.495429,-38.28668,0.083775803,-3.169518,0},
{1,150,-0.81489393,-16.489852,-38.319476,0.083775803,-3.169518,0},
{1,152,-0.81327991,-16.484276,-38.352272,0.083775803,-3.169518,0},
{1,154,-0.81166588,-16.4787,-38.385068,0.083775803,-3.169518,0},
{1,156,-0.81005186,-16.473124,-38.417864,0.083775803,-3.169518,0},
{1,158,-0.80843784,-16.467548,-38.45066,0.083775803,-3.169518,0},
{1,160,-0.80682381,-16.461972,-38.483456,0.083775803,-3.169518,0},
{1,162,-0.80520979,-16.456396,-38.516252,0.083775803,-3.169518,0},
{1,164,-0.80359577,-16.450819,-38.549049,0.083775803,-3.169518,0},
{1,166,-0.80198174,-16.445243,-38.581845,0.083775803,-3.169518,0},
{1,168,-0.80036772,-16.439667,-38.614641,0.083775803,-3.169518,0},
{1,170,-0.7987537,-16.434091,-38.647437,0.083775803,-3.169518,0},
{1,172,-0.79713967,-16.428515,-38.680233,0.083775803,-3.169518,0},
{1,174,-0.79552565,-16.422939,-38.713029,0.083775803,-3.169518,0},
{1,176,-0.79391163,-16.417362,-38.745825,0.083775803,-3.169518,0},
{1,178,-0.7922976,-16.411786,-38.778621,0.083775803,-3.169518,0},
{1,180,-0.79068358,-16.40621,-38.811417,0.083775803,-3.169518,0},
{1,182,-0.78906956,-16.400634,-38.844213,0.083775803,-3.169518,0},
{1,184,-0.78745553,-16.395058,-38.877009,0.083775803,-3.169518,0},
{1,186,-0.78584151,-16.389482,-38.909805,0.083775803,-3.169518,0},
{1,188,-0.78422749,-16.383906,-38.942601,0.083775803,-3.169518,0},
{1,190,-0.78261346,-16.378329,-38.975397,0.083775803,-3.169518,0},
{1,192,-0.78099944,-16.372753,-39.008193,0.083775803,-3.169518,0},
{1,194,-0.77938542,-16.367177,-39.040989,0.083775803,-3.169518,0},
{1,196,-0.77777139,-16.361601,-39.073785,0.083775803,-3.169518,0},
{1,198,-0.77615737,-16.356025,-39.106582,0.083775803,-3.169518,0},
{1,200,-0.77454334,-16.350449,-39.139378,0.083775803,-3.169518,0},
{1,202,-0.77454334,-16.350449,-39.139378,0.083775803,-3.169518,0},
{1,204,-0.77454334,-16.350449,-39.139378,0.083775803,-3.169518,0},
{1,206,-0.77454334,-16.350449,-39.139378,0.083775803,-3.169518,0},
{1,208,-0.77454334,-16.350449,-39.139378,0.083775803,-3.169518,0},
{1,210,-0.77454334,-16.350449,-39.139378,0.083775803,-3.169518,0},
{1,212,-0.77454334,-16.350449,-39.139378,0.083775803,-3.169518,0},
{1,214,-0.77454334,-16.350449,-39.139378,0.083775803,-3.169518,0},
{1,216,-0.77454334,-16.350449,-39.139378,0.083775803,-3.169518,0},
{1,218,-0.77454334,-16.350449,-39.139378,0.083775803,-3.169518,0},
{1,220,-0.77454334,-16.350449,-39.139378,0.083775803,-3.169518,0},
{1,222,-0.77454334,-16.350449,-39.139378,0.083775803,-3.169518,0},
{1,224,-0.77454334,-16.350449,-39.139378,0.083775803,-3.169518,0},
{1,226,-0.77454334,-16.350449,-39.139378,0.083775803,-3.169518,0},
{1,228,-0.77454334,-16.350449,-39.139378,0.083775803,-3.169518,0},
{1,230,-0.77454334,-16.350449,-39.139378,0.083775803,-3.169518,0},
{1,232,-0.77454334,-16.350449,-39.139378,0.083775803,-3.169518,0},
{1,234,-0.77454334,-16.350449,-39.139378,0.083775803,-3.169518,0},
{1,236,-0.77454334,-16.350449,-39.139378,0.083775803,-3.169518,0},
{1,238,-0.77454334,-16.350449,-39.139378,0.083775803,-3.169518,0},
{1,240,-0.77454334,-16.350449,-39.139378,0.083775803,-3.169518,0},
{1,242,-0.77454334,-16.350449,-39.139378,0.083775803,-3.169518,0},
{1,244,-0.78401635,-16.346214,-39.119576,0.083507291,-3.1701445,0},
{1,246,-0.80296236,-16.337744,-39.079972,0.082970267,-3.1713976,0},
{1,248,-0.82190837,-16.329274,-39.040367,0.082433242,-3.1726506,0},
{1,250,-0.84085438,-16.320804,-39.000763,0.081896218,-3.1739037,0},
{1,252,-0.85980039,-16.312335,-38.961159,0.081359194,-3.1751567,0},
{1,254,-0.87874641,-16.303865,-38.921555,0.080822169,-3.1764098,0},
{1,256,-0.89769242,-16.295395,-38.881951,0.080285145,-3.1776628,0},
{1,258,-0.91663843,-16.286925,-38.842347,0.079748121,-3.1789159,0},
{1,260,-0.93558444,-16.278456,-38.802743,0.079211096,-3.180169,0},
{1,262,-0.95453045,-16.269986,-38.763139,0.078674072,-3.181422,0},
{1,264,-0.97347646,-16.261516,-38.723535,0.078137047,-3.1826751,0},
{1,266,-0.99242247,-16.253046,-38.683931,0.077600023,-3.1839281,0},
{1,268,-1.0113685,-16.244577,-38.644327,0.077062999,-3.1851812,0},
{1,270,-1.0303145,-16.236107,-38.604723,0.076525974,-3.1864342,0},
{1,272,-1.0492605,-16.227637,-38.565119,0.07598895,-3.1876873,0},
{1,274,-1.0682065,-16.219167,-38.525515,0.075451926,-3.1889403,0},
{1,276,-1.0871525,-16.210697,-38.485911,0.074914901,-3.1901934,0},
{1,278,-1.1060985,-16.202228,-38.446307,0.074377877,-3.1914465,0},
{1,280,-1.1250446,-16.193758,-38.406703,0.073840852,-3.1926995,0},
{1,282,-1.1439906,-16.185288,-38.367099,0.073303828,-3.1939526,0},
{1,284,-1.1629366,-16.176818,-38.327495,0.072766804,-3.1952056,0},
{1,286,-1.1818826,-16.168349,-38.287891,0.072229779,-3.1964587,0},
{1,288,-1.2008286,-16.159879,-38.248287,0.071692755,-3.1977117,0},
{1,290,-1.2197746,-16.151409,-38.208683,0.07115573,-3.1989648,0},
{1,292,-1.2387206,-16.142939,-38.169079,0.070618706,-3.2002178,0},
{1,294,-1.2576666,-16.13447,-38.129475,0.070081682,-3.2014709,0},
{1,296,-1.2766126,-16.126,-38.089871,0.069544657,-3.2027239,0},
{1,298,-1.2955587,-16.11753,-38.050266,0.069007633,-3.203977,0},
{1,300,-1.3145047,-16.10906,-38.010662,0.068470609,-3.2052301,0},
{1,302,-1.3334507,-16.100591,-37.971058,0.067933584,-3.2064831,0},
{1,304,-1.3523967,-16.092121,-37.931454,0.06739656,-3.2077362,0},
{1,306,-1.3713427,-16.083651,-37.89185,0.066859535,-3.2089892,0},
{1,308,-1.3902887,-16.075181,-37.852246,0.066322511,-3.2102423,0},
{1,310,-1.4092347,-16.066711,-37.812642,0.065785487,-3.2114953,0},
{1,312,-1.4281807,-16.058242,-37.773038,0.065248462,-3.2127484,0},
{1,314,-1.4471267,-16.049772,-37.733434,0.064711438,-3.2140014,0},
{1,316,-1.4660728,-16.041302,-37.69383,0.064174414,-3.2152545,0},
{1,318,-1.4850188,-16.032832,-37.654226,0.063637389,-3.2165075,0},
{1,320,-1.5039648,-16.024363,-37.614622,0.063100365,-3.2177606,0},
{1,322,-1.5229108,-16.015893,-37.575018,0.06256334,-3.2190137,0},
{1,324,-1.5418568,-16.007423,-37.535414,0.062026316,-3.2202667,0},
{1,326,-1.5608028,-15.998953,-37.49581,0.061489292,-3.2215198,0},
{1,328,-1.5797488,-15.990484,-37.456206,0.060952267,-3.2227728,0},
{1,330,-1.5986948,-15.982014,-37.416602,0.060415243,-3.2240259,0},
{1,332,-1.6176408,-15.973544,-37.376998,0.059878218,-3.2252789,0},
{1,334,-1.6365868,-15.965074,-37.337394,0.059341194,-3.226532,0},
{1,336,-1.6555329,-15.956605,-37.29779,0.05880417,-3.227785,0},
{1,338,-1.6744789,-15.948135,-37.258186,0.058267145,-3.2290381,0},
{1,340,-1.6934249,-15.939665,-37.218582,0.057730121,-3.2302911,0},
{1,342,-1.7123709,-15.931195,-37.178978,0.057193097,-3.2315442,0},
{1,344,-1.7313169,-15.922725,-37.139374,0.056656072,-3.2327973,0},
{1,346,-1.7502629,-15.914256,-37.09977,0.056119048,-3.2340503,0},
{1,348,-1.7692089,-15.905786,-37.060165,0.055582023,-3.2353034,0},
{1,350,-1.7881549,-15.897316,-37.020561,0.055044999,-3.2365564,0},
{1,352,-1.8071009,-15.888846,-36.980957,0.054507975,-3.2378095,0},
{1,354,-1.826047,-15.880377,-36.941353,0.05397095,-3.2390625,0},
{1,356,-1.844993,-15.871907,-36.901749,0.053433926,-3.2403156,0},
{1,358,-1.863939,-15.863437,-36.862145,0.052896902,-3.2415686,0},
{1,360,-1.882885,-15.854967,-36.822541,0.052359877,-3.2428217,0},
{1,362,-1.901831,-15.846498,-36.782937,0.051822853,-3.2440747,0},
{1,364,-1.920777,-15.838028,-36.743333,0.051285828,-3.2453278,0},
{1,366,-1.939723,-15.829558,-36.703729,0.050748804,-3.2465809,0},
{1,368,-1.958669,-15.821088,-36.664125,0.05021178,-3.2478339,0},
{1,370,-1.977615,-15.812619,-36.624521,0.049674755,-3.249087,0},
{1,372,-1.9965611,-15.804149,-36.584917,0.049137731,-3.25034,0},
{1,374,-2.0155071,-15.795679,-36.545313,0.048600706,-3.2515931,0},
{1,376,-2.0344531,-15.787209,-36.505709,0.048063682,-3.2528461,0},
{1,378,-2.0533991,-15.778739,-36.466105,0.047526658,-3.2540992,0},
{1,380,-2.0723451,-15.77027,-36.426501,0.046989633,-3.2553522,0},
{1,382,-2.0912911,-15.7618,-36.386897,0.046452609,-3.2566053,0},
{1,384,-2.1102371,-15.75333,-36.347293,0.045915585,-3.2578583,0},
{1,386,-2.1291831,-15.74486,-36.307689,0.04537856,-3.2591114,0},
{1,388,-2.1481291,-15.736391,-36.268085,0.044841536,-3.2603645,0},
{1,390,-2.1670752,-15.727921,-36.228481,0.044304511,-3.2616175,0},
{1,392,-2.1860212,-15.719451,-36.188877,0.043767487,-3.2628706,0},
{1,394,-2.2049672,-15.710981,-36.149273,0.043230463,-3.2641236,0},
{1,396,-2.2239132,-15.702512,-36.109669,0.042693438,-3.2653767,0},
{1,398,-2.2428592,-15.694042,-36.070064,0.042156414,-3.2666297,0},
{1,400,-2.2545347,-15.688259,-36.038881,0.041887902,-3.2672563,0},
{1,402,-2.2589396,-15.685163,-36.016117,0.041887902,-3.2672563,0},
{1,404,-2.2633446,-15.682068,-35.993354,0.041887902,-3.2672563,0},
{1,406,-2.2677496,-15.678972,-35.970591,0.041887902,-3.2672563,0},
{1,408,-2.2721545,-15.675877,-35.947827,0.041887902,-3.2672563,0},
{1,410,-2.2765595,-15.672781,-35.925064,0.041887902,-3.2672563,0},
{1,412,-2.2809644,-15.669685,-35.902301,0.041887902,-3.2672563,0},
{1,414,-2.2853694,-15.66659,-35.879537,0.041887902,-3.2672563,0},
{1,416,-2.2897743,-15.663494,-35.856774,0.041887902,-3.2672563,0},
{1,418,-2.2941793,-15.660398,-35.83401,0.041887902,-3.2672563,0},
{1,420,-2.2985842,-15.657303,-35.811247,0.041887902,-3.2672563,0},
{1,422,-2.3029892,-15.654207,-35.788484,0.041887902,-3.2672563,0},
{1,424,-2.3073941,-15.651111,-35.76572,0.041887902,-3.2672563,0},
{1,426,-2.3117991,-15.648016,-35.742957,0.041887902,-3.2672563,0},
{1,428,-2.3162041,-15.64492,-35.720194,0.041887902,-3.2672563,0},
{1,430,-2.320609,-15.641824,-35.69743,0.041887902,-3.2672563,0},
{1,432,-2.325014,-15.638729,-35.674667,0.041887902,-3.2672563,0},
{1,434,-2.3294189,-15.635633,-35.651904,0.041887902,-3.2672563,0},
{1,436,-2.3338239,-15.632537,-35.62914,0.041887902,-3.2672563,0},
{1,438,-2.3382288,-15.629442,-35.606377,0.041887902,-3.2672563,0},
{1,440,-2.3426338,-15.626346,-35.583613,0.041887902,-3.2672563,0},
{1,442,-2.3470387,-15.623251,-35.56085,0.041887902,-3.2672563,0},
{1,444,-2.3514437,-15.620155,-35.538087,0.041887902,-3.2672563,0},
{1,446,-2.3558487,-15.617059,-35.515323,0.041887902,-3.2672563,0},
{1,448,-2.3602536,-15.613964,-35.49256,0.041887902,-3.2672563,0},
{1,450,-2.3646586,-15.610868,-35.469797,0.041887902,-3.2672563,0},
{1,452,-2.3690635,-15.607772,-35.447033,0.041887902,-3.2672563,0},
{1,454,-2.3734685,-15.604677,-35.42427,0.041887902,-3.2672563,0},
{1,456,-2.3778734,-15.601581,-35.401507,0.041887902,-3.2672563,0},
{1,458,-2.3822784,-15.598485,-35.378743,0.041887902,-3.2672563,0},
{1,460,-2.3866833,-15.59539,-35.35598,0.041887902,-3.2672563,0},
{1,462,-2.3910883,-15.592294,-35.333216,0.041887902,-3.2672563,0},
{1,464,-2.3954932,-15.589198,-35.310453,0.041887902,-3.2672563,0},
{1,466,-2.3998982,-15.586103,-35.28769,0.041887902,-3.2672563,0},
{1,468,-2.4043032,-15.583007,-35.264926,0.041887902,-3.2672563,0},
{1,470,-2.4087081,-15.579912,-35.242163,0.041887902,-3.2672563,0},
{1,472,-2.4131131,-15.576816,-35.2194,0.041887902,-3.2672563,0},
{1,474,-2.417518,-15.57372,-35.196636,0.041887902,-3.2672563,0},
{1,476,-2.421923,-15.570625,-35.173873,0.041887902,-3.2672563,0},
{1,478,-2.4263279,-15.567529,-35.151109,0.041887902,-3.2672563,0},
{1,480,-2.4307329,-15.564433,-35.128346,0.041887902,-3.2672563,0},
{1,482,-2.4351378,-15.561338,-35.105583,0.041887902,-3.2672563,0},
{1,484,-2.4395428,-15.558242,-35.082819,0.041887902,-3.2672563,0},
{1,486,-2.4439477,-15.555146,-35.060056,0.041887902,-3.2672563,0},
{1,488,-2.4483527,-15.552051,-35.037293,0.041887902,-3.2672563,0},
{1,490,-2.4527577,-15.548955,-35.014529,0.041887902,-3.2672563,0},
{1,492,-2.4571626,-15.545859,-34.991766,0.041887902,-3.2672563,0},
{1,494,-2.4615676,-15.542764,-34.969003,0.041887902,-3.2672563,0},
{1,496,-2.4659725,-15.539668,-34.946239,0.041887902,-3.2672563,0},
{1,498,-2.4703775,-15.536572,-34.923476,0.041887902,-3.2672563,0},
{1,500,-4.547565,-15.054613,-33.509171,-0.062831856,-3.4068828,0},
{1,502,-4.782921,-14.976047,-32.656591,-0.061595616,-3.406765,0},
{1,504,-5.3229325,-14.795781,-30.700392,-0.058759137,-3.4064948,0},
{1,506,-6.1675995,-14.513816,-27.640575,-0.054322419,-3.4060723,0},
{1,508,-7.0122666,-14.231851,-24.580757,-0.0498857,-3.4056497,0},
{1,510,-7.8569336,-13.949886,-21.52094,-0.045448982,-3.4052272,0},
{1,512,-8.7016006,-13.667921,-18.461122,-0.041012263,-3.4048047,0},
{1,514,-9.5462676,-13.385956,-15.401305,-0.036575545,-3.4043821,0},
{1,516,-10.390935,-13.103991,-12.341487,-0.032138827,-3.4039596,0},
{1,518,-11.235602,-12.822026,-9.2816696,-0.027702108,-3.403537,0},
{1,520,-12.080269,-12.540061,-6.2218521,-0.02326539,-3.4031145,0},
{1,522,-12.924936,-12.258096,-3.1620346,-0.018828671,-3.402692,0},
{1,524,-13.769603,-11.976131,-0.1022171,-0.014391953,-3.4022694,0},
{1,526,-14.61427,-11.694166,2.9576004,-0.0099552347,-3.4018469,0},
{1,528,-15.458937,-11.4122,6.0174179,-0.0055185163,-3.4014243,0},
{1,530,-16.303604,-11.130235,9.0772354,-0.0010817979,-3.4010018,0},
{1,532,-17.148271,-10.84827,12.137053,0.0033549205,-3.4005792,0},
{1,534,-17.719663,-10.657529,14.206929,0.00635623,-3.4002934,0},
{1,536,-18.017781,-10.558012,15.286865,0.0079221306,-3.4001442,0},
{1,538,-18.315899,-10.458495,16.3668,0.0094880313,-3.3999951,0},
{1,540,-18.319274,-10.457368,16.379027,0.00950576,-3.3999934,0},
{1,542,-18.322649,-10.456242,16.391254,0.0095234887,-3.3999917,0},
{1,544,-18.326025,-10.455115,16.403481,0.0095412174,-3.39999,0},
{1,546,-18.3294,-10.453988,16.415707,0.0095589462,-3.3999883,0},
{1,548,-18.332775,-10.452862,16.427934,0.0095766749,-3.3999866,0},
{1,550,-18.33615,-10.451735,16.440161,0.0095944036,-3.399985,0},
{1,552,-18.339525,-10.450608,16.452388,0.0096121323,-3.3999833,0},
{1,554,-18.342901,-10.449482,16.464614,0.0096298611,-3.3999816,0},
{1,556,-18.346276,-10.448355,16.476841,0.0096475898,-3.3999799,0},
{1,558,-18.349651,-10.447228,16.489068,0.0096653185,-3.3999782,0},
{1,560,-18.353026,-10.446102,16.501295,0.0096830472,-3.3999765,0},
{1,562,-18.356401,-10.444975,16.513521,0.009700776,-3.3999748,0},
{1,564,-18.359777,-10.443848,16.525748,0.0097185047,-3.3999731,0},
{1,566,-18.363152,-10.442721,16.537975,0.0097362334,-3.3999715,0},
{1,568,-18.366527,-10.441595,16.550202,0.0097539621,-3.3999698,0},
{1,570,-18.369902,-10.440468,16.562428,0.0097716908,-3.3999681,0},
{1,572,-18.373278,-10.439341,16.574655,0.0097894196,-3.3999664,0},
{1,574,-18.376653,-10.438215,16.586882,0.0098071483,-3.3999647,0},
{1,576,-18.380028,-10.437088,16.599109,0.009824877,-3.399963,0},
{1,578,-18.383403,-10.435961,16.611335,0.0098426057,-3.3999613,0},
{1,580,-18.386778,-10.434835,16.623562,0.0098603345,-3.3999596,0},
{1,582,-18.390154,-10.433708,16.635789,0.0098780632,-3.3999579,0},
{1,584,-18.393529,-10.432581,16.648016,0.0098957919,-3.3999563,0},
{1,586,-18.396904,-10.431455,16.660242,0.0099135206,-3.3999546,0},
{1,588,-18.400279,-10.430328,16.672469,0.0099312494,-3.3999529,0},
{1,590,-18.403655,-10.429201,16.684696,0.0099489781,-3.3999512,0},
{1,592,-18.40703,-10.428074,16.696923,0.0099667068,-3.3999495,0},
{1,594,-18.410405,-10.426948,16.70915,0.0099844355,-3.3999478,0},
{1,596,-18.41378,-10.425821,16.721376,0.010002164,-3.3999461,0},
{1,598,-18.417155,-10.424694,16.733603,0.010019893,-3.3999444,0},
{1,600,-18.420531,-10.423568,16.74583,0.010037622,-3.3999428,0},
{1,602,-18.423906,-10.422441,16.758057,0.01005535,-3.3999411,0},
{1,604,-18.427281,-10.421314,16.770283,0.010073079,-3.3999394,0},
{1,606,-18.430656,-10.420188,16.78251,0.010090808,-3.3999377,0},
{1,608,-18.434031,-10.419061,16.794737,0.010108537,-3.399936,0},
{1,610,-18.437407,-10.417934,16.806964,0.010126265,-3.3999343,0},
{1,612,-18.440782,-10.416807,16.81919,0.010143994,-3.3999326,0},
{1,614,-18.444157,-10.415681,16.831417,0.010161723,-3.3999309,0},
{1,616,-18.447532,-10.414554,16.843644,0.010179451,-3.3999292,0},
{1,618,-18.450908,-10.413427,16.855871,0.01019718,-3.3999276,0},
{1,620,-18.454283,-10.412301,16.868097,0.010214909,-3.3999259,0},
{1,622,-18.457658,-10.411174,16.880324,0.010232638,-3.3999242,0},
{1,624,-18.461033,-10.410047,16.892551,0.010250366,-3.3999225,0},
{1,626,-18.464408,-10.408921,16.904778,0.010268095,-3.3999208,0},
{1,628,-18.467784,-10.407794,16.917004,0.010285824,-3.3999191,0},
{1,630,-18.471159,-10.406667,16.929231,0.010303553,-3.3999174,0},
{1,632,-18.474534,-10.405541,16.941458,0.010321281,-3.3999157,0},
{1,634,-18.477909,-10.404414,16.953685,0.01033901,-3.3999141,0},
{1,636,-18.481285,-10.403287,16.965911,0.010356739,-3.3999124,0},
{1,638,-18.48466,-10.40216,16.978138,0.010374467,-3.3999107,0},
{1,640,-18.488035,-10.401034,16.990365,0.010392196,-3.399909,0},
{1,642,-18.49141,-10.399907,17.002592,0.010409925,-3.3999073,0},
{1,644,-18.494785,-10.39878,17.014818,0.010427654,-3.3999056,0},
{1,646,-18.498161,-10.397654,17.027045,0.010445382,-3.3999039,0},
{1,648,-18.501536,-10.396527,17.039272,0.010463111,-3.3999022,0},
{1,650,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,0},
{1,652,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.1372019e-20},
{1,654,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,2.2744039e-20},
{1,656,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,3.4116058e-20},
{1,658,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,4.5488077e-20},
{1,660,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,5.6860097e-20},
{1,662,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,6.8232116e-20},
{1,664,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,7.9604135e-20},
{1,666,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,9.0976155e-20},
{1,668,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.0234817e-19},
{1,670,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.1372019e-19},
{1,672,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.2509221e-19},
{1,674,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.3646423e-19},
{1,676,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.4783625e-19},
{1,678,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.5920827e-19},
{1,680,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.7058029e-19},
{1,682,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.8195231e-19},
{1,684,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.9332433e-19},
{1,686,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,2.0469635e-19},
{1,688,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,2.1606837e-19},
{1,690,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,2.2744039e-19},
{1,692,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,2.3881241e-19},
{1,694,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,2.5018443e-19},
{1,696,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,2.6155644e-19},
{1,698,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,2.7292846e-19},
{1,700,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,2.8430048e-19},
{1,702,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,2.956725e-19},
{1,704,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,3.0704452e-19},
{1,706,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,3.1841654e-19},
{1,708,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,3.2978856e-19},
{1,710,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,3.4116058e-19},
{1,712,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,3.525326e-19},
{1,714,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,3.6390462e-19},
{1,716,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,3.7527664e-19},
{1,718,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,3.8664866e-19},
{1,720,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,3.9802068e-19},
{1,722,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,4.093927e-19},
{1,724,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,4.2076471e-19},
{1,726,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,4.3213673e-19},
{1,728,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,4.4350875e-19},
{1,730,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,4.5488077e-19},
{1,732,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,4.6625279e-19},
{1,734,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,4.7762481e-19},
{1,736,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,4.8899683e-19},
{1,738,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,5.0036885e-19},
{1,740,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,5.1174087e-19},
{1,742,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,5.2311289e-19},
{1,744,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,5.3448491e-19},
{1,746,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,5.4585693e-19},
{1,748,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,5.5722895e-19},
{1,750,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,5.6860097e-19},
{1,752,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,5.7997299e-19},
{1,754,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,5.91345e-19},
{1,756,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,6.0271702e-19},
{1,758,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,6.1408904e-19},
{1,760,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,6.2546106e-19},
{1,762,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,6.3683308e-19},
{1,764,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,6.482051e-19},
{1,766,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,6.5957712e-19},
{1,768,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,6.7094914e-19},
{1,770,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,6.8232116e-19},
{1,772,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,6.9369318e-19},
{1,774,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,7.050652e-19},
{1,776,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,7.1643722e-19},
{1,778,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,7.2780924e-19},
{1,780,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,7.3918126e-19},
{1,782,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,7.5055328e-19},
{1,784,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,7.6192529e-19},
{1,786,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,7.7329731e-19},
{1,788,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,7.8466933e-19},
{1,790,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,7.9604135e-19},
{1,792,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,8.0741337e-19},
{1,794,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,8.1878539e-19},
{1,796,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,8.3015741e-19},
{1,798,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,8.4152943e-19},
{1,800,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,8.5290145e-19},
{1,802,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,8.6427347e-19},
{1,804,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,8.7564549e-19},
{1,806,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,8.8701751e-19},
{1,808,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,8.9838953e-19},
{1,810,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,9.0976155e-19},
{1,812,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,9.2113356e-19},
{1,814,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,9.3250558e-19},
{1,816,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,9.438776e-19},
{1,818,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,9.5524962e-19},
{1,820,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,9.6662164e-19},
{1,822,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,9.7799366e-19},
{1,824,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,9.8936568e-19},
{1,826,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.0007377e-18},
{1,828,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.0121097e-18},
{1,830,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.0234817e-18},
{1,832,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.0348538e-18},
{1,834,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.0462258e-18},
{1,836,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.0575978e-18},
{1,838,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.0689698e-18},
{1,840,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.0803418e-18},
{1,842,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.0917139e-18},
{1,844,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.1030859e-18},
{1,846,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.1144579e-18},
{1,848,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.1258299e-18},
{1,850,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.1372019e-18},
{1,852,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.148574e-18},
{1,854,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.159946e-18},
{1,856,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.171318e-18},
{1,858,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.18269e-18},
{1,860,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.194062e-18},
{1,862,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.205434e-18},
{1,864,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.2168061e-18},
{1,866,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.2281781e-18},
{1,868,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.2395501e-18},
{1,870,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.2509221e-18},
{1,872,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.2622941e-18},
{1,874,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.2736662e-18},
{1,876,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.2850382e-18},
{1,878,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.2964102e-18},
{1,880,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.3077822e-18},
{1,882,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.3191542e-18},
{1,884,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.3305263e-18},
{1,886,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.3418983e-18},
{1,888,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.3532703e-18},
{1,890,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.3646423e-18},
{1,892,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.3760143e-18},
{1,894,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.3873864e-18},
{1,896,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.3987584e-18},
{1,898,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.4101304e-18},
{1,900,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.4215024e-18},
{1,902,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.4328744e-18},
{1,904,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.4442465e-18},
{1,906,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.4556185e-18},
{1,908,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.4669905e-18},
{1,910,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.4783625e-18},
{1,912,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.4897345e-18},
{1,914,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.5011066e-18},
{1,916,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.5124786e-18},
{1,918,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.5238506e-18},
{1,920,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.5352226e-18},
{1,922,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.5465946e-18},
{1,924,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.5579666e-18},
{1,926,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.5693387e-18},
{1,928,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.5807107e-18},
{1,930,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.5920827e-18},
{1,932,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.6034547e-18},
{1,934,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.6148267e-18},
{1,936,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.6261988e-18},
{1,938,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.6375708e-18},
{1,940,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.6489428e-18},
{1,942,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.6603148e-18},
{1,944,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.6716868e-18},
{1,946,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.6830589e-18},
{1,948,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.6944309e-18},
{1,950,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.7058029e-18},
{1,952,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.7171749e-18},
{1,954,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.7285469e-18},
{1,956,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.739919e-18},
{1,958,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.751291e-18},
{1,960,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.762663e-18},
{1,962,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.774035e-18},
{1,964,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.785407e-18},
{1,966,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.7967791e-18},
{1,968,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.8081511e-18},
{1,970,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.8195231e-18},
{1,972,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.8308951e-18},
{1,974,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.8422671e-18},
{1,976,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.8536391e-18},
{1,978,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.8650112e-18},
{1,980,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.8763832e-18},
{1,982,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.8877552e-18},
{1,984,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.8991272e-18},
{1,986,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.9104992e-18},
{1,988,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.9218713e-18},
{1,990,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.9332433e-18},
{1,992,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.9446153e-18},
{1,994,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.9559873e-18},
{1,996,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.9673593e-18},
{1,998,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.9787314e-18},
{1,1000,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,1.9901034e-18},
{1,1002,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,2.0014754e-18},
{1,1004,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,2.0128474e-18},
{1,1006,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,2.0242194e-18},
{1,1008,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,2.0355915e-18},
{1,1010,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,2.0469635e-18},
{1,1012,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,2.0583355e-18},
{1,1014,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,2.0697075e-18},
{1,1016,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,2.0810795e-18},
{1,1018,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,2.0924516e-18},
{1,1020,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,2.1038236e-18},
{1,1022,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,2.1151956e-18},
{1,1024,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,2.1265676e-18},
{1,1026,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,2.1379396e-18},
{1,1028,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,2.1493117e-18},
{1,1030,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,2.1606837e-18},
{1,1032,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,2.1720557e-18},
{1,1034,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,2.1834277e-18},
{1,1036,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,2.1947997e-18},
{1,1038,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,2.2061717e-18},
{1,1040,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,2.2175438e-18},
{1,1042,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,2.2289158e-18},
{1,1044,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,2.2402878e-18},
{1,1046,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,2.2516598e-18},
{1,1048,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,2.2630318e-18},
{1,1050,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,2.2744039e-18},
{1,1052,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,2.2857759e-18},
{1,1054,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,2.2971479e-18},
{1,1056,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,2.3085199e-18},
{1,1058,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,2.3198919e-18},
{1,1060,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,2.331264e-18},
{1,1062,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,2.342636e-18},
{1,1064,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,2.354008e-18},
{1,1066,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,2.36538e-18},
{1,1068,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,2.376752e-18},
{1,1070,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,2.3881241e-18},
{1,1072,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,2.3994961e-18},
{1,1074,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,2.4108681e-18},
{1,1076,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,2.4222401e-18},
{1,1078,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,2.4336121e-18},
{1,1080,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,2.4449842e-18},
{1,1082,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,2.4563562e-18},
{1,1084,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,2.4677282e-18},
{1,1086,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,2.4791002e-18},
{1,1088,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,2.4904722e-18},
{1,1090,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,2.5018443e-18},
{1,1092,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,2.5132163e-18},
{1,1094,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,2.5245883e-18},
{1,1096,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,2.5359603e-18},
{1,1098,-3.8953674,-9.668788,39.614368,0.10471976,-5.7735491,2.5473323e-18},
{2,0,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,2,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,4,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,6,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,8,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,10,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,12,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,14,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,16,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,18,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,20,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,22,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,24,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,26,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,28,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,30,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,32,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,34,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,36,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,38,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,40,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,42,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,44,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,46,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,48,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,50,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,52,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,54,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,56,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,58,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,60,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,62,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,64,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,66,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,68,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,70,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,72,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,74,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,76,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,78,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,80,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,82,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,84,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,86,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,88,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,90,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,92,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,94,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,96,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,98,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,100,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,102,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,104,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,106,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,108,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,110,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,112,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,114,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,116,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,118,-8.6966219,-15.169525,-39.581486,0.010471975,2.3876104,0},
{2,120,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,122,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,124,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,126,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,128,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,130,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,132,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,134,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,136,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,138,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,140,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,142,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,144,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,146,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,148,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,150,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,152,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,154,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,156,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,158,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,160,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,162,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,164,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,166,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,168,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,170,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,172,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,174,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,176,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,178,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,180,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,182,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,184,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,186,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,188,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,190,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,192,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,194,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,196,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,198,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,200,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,202,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,204,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,206,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,208,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,210,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,212,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,214,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,216,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,218,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,220,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,222,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,224,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,226,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,228,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,230,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,232,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,234,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,236,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,238,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,240,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,242,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,244,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,246,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,248,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,250,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,252,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,254,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,256,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,258,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,260,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,262,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,264,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,266,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,268,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,270,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,272,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,274,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,276,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,278,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,280,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,282,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,284,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,286,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,288,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,290,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,292,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,294,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,296,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,298,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,300,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,302,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,304,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,306,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,308,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,310,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,312,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,314,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,316,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,318,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,320,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,322,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,324,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,326,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,328,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,330,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,332,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,334,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,336,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,338,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,340,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,342,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,344,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,346,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,348,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,350,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,352,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,354,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,356,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,358,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,360,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,362,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,364,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,366,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,368,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,370,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,372,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,374,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,376,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,378,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,380,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,382,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,384,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,386,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,388,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,390,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,392,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,394,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,396,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,398,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,400,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,402,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,404,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,406,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,408,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,410,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,412,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,414,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,416,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,418,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,420,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,422,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,424,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,426,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,428,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,430,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,432,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,434,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,436,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,438,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,440,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,442,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,444,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,446,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,448,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,450,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,452,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,454,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,456,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,458,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,460,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,462,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,464,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,466,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,468,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,470,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,472,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,474,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,476,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,478,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,480,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,482,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,484,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,486,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,488,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,490,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,492,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,494,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,496,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,498,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,500,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,502,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,504,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,506,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,508,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,510,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,512,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,514,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,516,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,518,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,520,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,522,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,524,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,526,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,528,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,530,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,532,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,534,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,536,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,538,0.064640887,-24.582109,26.948563,-0.67020643,0.013962634,4.3372314e-18},
{2,540,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,542,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,544,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,546,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,548,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,550,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,552,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,554,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,556,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,558,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,560,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,562,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,564,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,566,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,568,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,570,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,572,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,574,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,576,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,578,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,580,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,582,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,584,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,586,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,588,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,590,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,592,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,594,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,596,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,598,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,600,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,602,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,604,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,606,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,608,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,610,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,612,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,614,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,616,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,618,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,620,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,622,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,624,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,626,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,628,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,630,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,632,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,634,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,636,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,638,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,640,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,642,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,644,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,646,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,648,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,650,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,652,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,654,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,656,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,658,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,660,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,662,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,664,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,666,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,668,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,670,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,672,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,674,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,676,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,678,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,680,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,682,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,684,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,686,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,688,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,690,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,692,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,694,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,696,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,698,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,700,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,702,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,704,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,706,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,708,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,710,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,712,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,714,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,716,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,718,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,720,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,722,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,724,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,726,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,728,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,730,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,732,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,734,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,736,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,738,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,740,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,742,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,744,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,746,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,748,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,750,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,752,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,754,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,756,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,758,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,760,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,762,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,764,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,766,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,768,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,770,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,772,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,774,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,776,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,778,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,780,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,782,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,784,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,786,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,788,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,790,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,792,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,794,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,796,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,798,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,800,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,802,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,804,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,806,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,808,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,810,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,812,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,814,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,816,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,818,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,820,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,822,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,824,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,826,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,828,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,830,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,832,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,834,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,836,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{2,838,4.3496618,-8.353632,43.069153,0.43982297,-0.57246798,6.6040161e-17},
{3,0,4.2534819,83.997726,-6.6516337,-0.041887902,-0.71209431,2.2915916e-18},
{3,2,4.2520873,83.998408,-6.6527987,-0.041787931,-0.71182772,2.2754277e-18},
{3,4,4.2506928,83.999089,-6.6539637,-0.041687959,-0.71156113,2.2592637e-18},
{3,6,4.2492983,83.999771,-6.6551287,-0.041587988,-0.71129454,2.2430998e-18},
{3,8,4.2479037,84.000452,-6.6562937,-0.041488017,-0.71102795,2.2269358e-18},
{3,10,4.2465092,84.001134,-6.6574586,-0.041388046,-0.71076136,2.2107719e-18},
{3,12,4.2451147,84.001815,-6.6586236,-0.041288075,-0.71049477,2.194608e-18},
{3,14,4.2437201,84.002497,-6.6597886,-0.041188104,-0.71022818,2.178444e-18},
{3,16,4.2423256,84.003178,-6.6609536,-0.041088133,-0.70996159,2.1622801e-18},
{3,18,4.2409311,84.00386,-6.6621185,-0.040988162,-0.709695,2.1461162e-18},
{3,20,4.2395366,84.004541,-6.6632835,-0.04088819,-0.70942841,2.1299522e-18},
{3,22,4.238142,84.005223,-6.6644485,-0.040788219,-0.70916182,2.1137883e-18},
{3,24,4.2367475,84.005904,-6.6656135,-0.040688248,-0.70889523,2.0976243e-18},
{3,26,4.235353,84.006586,-6.6667785,-0.040588277,-0.70862864,2.0814604e-18},
{3,28,4.2339584,84.007267,-6.6679434,-0.040488306,-0.70836205,2.0652965e-18},
{3,30,4.2325639,84.007949,-6.6691084,-0.040388335,-0.70809546,2.0491325e-18},
{3,32,4.2311694,84.00863,-6.6702734,-0.040288364,-0.70782887,2.0329686e-18},
{3,34,4.2297748,84.009312,-6.6714384,-0.040188393,-0.70756228,2.0168047e-18},
{3,36,4.2283803,84.009993,-6.6726033,-0.040088421,-0.7072957,2.0006407e-18},
{3,38,4.2269858,84.010674,-6.6737683,-0.03998845,-0.70702911,1.9844768e-18},
{3,40,4.2255912,84.011356,-6.6749333,-0.039888479,-0.70676252,1.9683128e-18},
{3,42,4.2241967,84.012037,-6.6760983,-0.039788508,-0.70649593,1.9521489e-18},
{3,44,4.2228022,84.012719,-6.6772633,-0.039688537,-0.70622934,1.935985e-18},
{3,46,4.2214076,84.0134,-6.6784282,-0.039588566,-0.70596275,1.919821e-18},
{3,48,4.2200131,84.014082,-6.6795932,-0.039488595,-0.70569616,1.9036571e-18},
{3,50,4.2186186,84.014763,-6.6807582,-0.039388624,-0.70542957,1.8874932e-18},
{3,52,4.2172241,84.015445,-6.6819232,-0.039288652,-0.70516298,1.8713292e-18},
{3,54,4.2158295,84.016126,-6.6830881,-0.039188681,-0.70489639,1.8551653e-18},
{3,56,4.214435,84.016808,-6.6842531,-0.03908871,-0.7046298,1.8390013e-18},
{3,58,4.2130405,84.017489,-6.6854181,-0.038988739,-0.70436321,1.8228374e-18},
{3,60,4.2116459,84.018171,-6.6865831,-0.038888768,-0.70409662,1.8066735e-18},
{3,62,4.2102514,84.018852,-6.6877481,-0.038788797,-0.70383003,1.7905095e-18},
{3,64,4.2088569,84.019534,-6.688913,-0.038688826,-0.70356344,1.7743456e-18},
{3,66,4.2074623,84.020215,-6.690078,-0.038588855,-0.70329685,1.7581816e-18},
{3,68,4.2060678,84.020897,-6.691243,-0.038488883,-0.70303026,1.7420177e-18},
{3,70,4.2046733,84.021578,-6.692408,-0.038388912,-0.70276367,1.7258538e-18},
{3,72,4.2032787,84.02226,-6.6935729,-0.038288941,-0.70249708,1.7096898e-18},
{3,74,4.2018842,84.022941,-6.6947379,-0.03818897,-0.70223049,1.6935259e-18},
{3,76,4.2004897,84.023622,-6.6959029,-0.038088999,-0.7019639,1.677362e-18},
{3,78,4.1990951,84.024304,-6.6970679,-0.037989028,-0.70169732,1.661198e-18},
{3,80,4.1977006,84.024985,-6.6982329,-0.037889057,-0.70143073,1.6450341e-18},
{3,82,4.1963061,84.025667,-6.6993978,-0.037789086,-0.70116414,1.6288701e-18},
{3,84,4.1949115,84.026348,-6.7005628,-0.037689114,-0.70089755,1.6127062e-18},
{3,86,4.193517,84.02703,-6.7017278,-0.037589143,-0.70063096,1.5965423e-18},
{3,88,4.1921225,84.027711,-6.7028928,-0.037489172,-0.70036437,1.5803783e-18},
{3,90,4.190728,84.028393,-6.7040578,-0.037389201,-0.70009778,1.5642144e-18},
{3,92,4.1893334,84.029074,-6.7052227,-0.03728923,-0.69983119,1.5480505e-18},
{3,94,4.1879389,84.029756,-6.7063877,-0.037189259,-0.6995646,1.5318865e-18},
{3,96,4.1865444,84.030437,-6.7075527,-0.037089288,-0.69929801,1.5157226e-18},
{3,98,4.1851498,84.031119,-6.7087177,-0.036989317,-0.69903142,1.4995586e-18},
{3,100,4.1837553,84.0318,-6.7098826,-0.036889345,-0.69876483,1.4833947e-18},
{3,102,4.1823608,84.032482,-6.7110476,-0.036789374,-0.69849824,1.4672308e-18},
{3,104,4.1809662,84.033163,-6.7122126,-0.036689403,-0.69823165,1.4510668e-18},
{3,106,4.1795717,84.033845,-6.7133776,-0.036589432,-0.69796506,1.4349029e-18},
{3,108,4.1781772,84.034526,-6.7145426,-0.036489461,-0.69769847,1.418739e-18},
{3,110,4.1767826,84.035208,-6.7157075,-0.03638949,-0.69743188,1.402575e-18},
{3,112,4.1753881,84.035889,-6.7168725,-0.036289519,-0.69716529,1.3864111e-18},
{3,114,4.1739936,84.03657,-6.7180375,-0.036189548,-0.6968987,1.3702471e-18},
{3,116,4.172599,84.037252,-6.7192025,-0.036089576,-0.69663211,1.3540832e-18},
{3,118,4.1712045,84.037933,-6.7203674,-0.035989605,-0.69636552,1.3379193e-18},
{3,120,4.16981,84.038615,-6.7215324,-0.035889634,-0.69609894,1.3217553e-18},
{3,122,4.1684155,84.039296,-6.7226974,-0.035789663,-0.69583235,1.3055914e-18},
{3,124,4.1670209,84.039978,-6.7238624,-0.035689692,-0.69556576,1.2894275e-18},
{3,126,4.1656264,84.040659,-6.7250274,-0.035589721,-0.69529917,1.2732635e-18},
{3,128,4.1642319,84.041341,-6.7261923,-0.03548975,-0.69503258,1.2570996e-18},
{3,130,4.1628373,84.042022,-6.7273573,-0.035389779,-0.69476599,1.2409356e-18},
{3,132,4.1614428,84.042704,-6.7285223,-0.035289807,-0.6944994,1.2247717e-18},
{3,134,4.1600483,84.043385,-6.7296873,-0.035189836,-0.69423281,1.2086078e-18},
{3,136,4.1586537,84.044067,-6.7308522,-0.035089865,-0.69396622,1.1924438e-18},
{3,138,4.1572592,84.044748,-6.7320172,-0.034989894,-0.69369963,1.1762799e-18},
{3,140,4.1558647,84.04543,-6.7331822,-0.034889923,-0.69343304,1.1601159e-18},
{3,142,4.1544701,84.046111,-6.7343472,-0.034789952,-0.69316645,1.143952e-18},
{3,144,4.1530756,84.046793,-6.7355122,-0.034689981,-0.69289986,1.1277881e-18},
{3,146,4.1516811,84.047474,-6.7366771,-0.03459001,-0.69263327,1.1116241e-18},
{3,148,4.1502865,84.048156,-6.7378421,-0.034490038,-0.69236668,1.0954602e-18},
{3,150,4.148892,84.048837,-6.7390071,-0.034390067,-0.69210009,1.0792963e-18},
{3,152,4.1474975,84.049518,-6.7401721,-0.034290096,-0.6918335,1.0631323e-18},
{3,154,4.146103,84.0502,-6.741337,-0.034190125,-0.69156691,1.0469684e-18},
{3,156,4.1447084,84.050881,-6.742502,-0.034090154,-0.69130032,1.0308044e-18},
{3,158,4.1433139,84.051563,-6.743667,-0.033990183,-0.69103373,1.0146405e-18},
{3,160,4.1419194,84.052244,-6.744832,-0.033890212,-0.69076714,9.9847657e-19},
{3,162,4.1405248,84.052926,-6.745997,-0.033790241,-0.69050056,9.8231263e-19},
{3,164,4.1391303,84.053607,-6.7471619,-0.033690269,-0.69023397,9.661487e-19},
{3,166,4.1377358,84.054289,-6.7483269,-0.033590298,-0.68996738,9.4998476e-19},
{3,168,4.1363412,84.05497,-6.7494919,-0.033490327,-0.68970079,9.3382082e-19},
{3,170,4.1349467,84.055652,-6.7506569,-0.033390356,-0.6894342,9.1765688e-19},
{3,172,4.1335522,84.056333,-6.7518219,-0.033290385,-0.68916761,9.0149294e-19},
{3,174,4.1321576,84.057015,-6.7529868,-0.033190414,-0.68890102,8.8532901e-19},
{3,176,4.1307631,84.057696,-6.7541518,-0.033090443,-0.68863443,8.6916507e-19},
{3,178,4.1293686,84.058378,-6.7553168,-0.032990472,-0.68836784,8.5300113e-19},
{3,180,4.127974,84.059059,-6.7564818,-0.0328905,-0.68810125,8.3683719e-19},
{3,182,4.1265795,84.059741,-6.7576467,-0.032790529,-0.68783466,8.2067325e-19},
{3,184,4.125185,84.060422,-6.7588117,-0.032690558,-0.68756807,8.0450932e-19},
{3,186,4.1237905,84.061104,-6.7599767,-0.032590587,-0.68730148,7.8834538e-19},
{3,188,4.1223959,84.061785,-6.7611417,-0.032490616,-0.68703489,7.7218144e-19},
{3,190,4.1210014,84.062466,-6.7623067,-0.032390645,-0.6867683,7.560175e-19},
{3,192,4.1196069,84.063148,-6.7634716,-0.032290674,-0.68650171,7.3985357e-19},
{3,194,4.1182123,84.063829,-6.7646366,-0.032190703,-0.68623512,7.2368963e-19},
{3,196,4.1168178,84.064511,-6.7658016,-0.032090731,-0.68596853,7.0752569e-19},
{3,198,4.1154233,84.065192,-6.7669666,-0.03199076,-0.68570194,6.9136175e-19},
{3,200,4.1140287,84.065874,-6.7681315,-0.031890789,-0.68543535,6.7519781e-19},
{3,202,4.1126342,84.066555,-6.7692965,-0.031790818,-0.68516876,6.5903388e-19},
{3,204,4.1112397,84.067237,-6.7704615,-0.031690847,-0.68490218,6.4286994e-19},
{3,206,4.1098451,84.067918,-6.7716265,-0.031590876,-0.68463559,6.26706e-19},
{3,208,4.1084506,84.0686,-6.7727915,-0.031490905,-0.684369,6.1054206e-19},
{3,210,4.1070561,84.069281,-6.7739564,-0.031390934,-0.68410241,5.9437813e-19},
{3,212,4.1056615,84.069963,-6.7751214,-0.031290962,-0.68383582,5.7821419e-19},
{3,214,4.104267,84.070644,-6.7762864,-0.031190991,-0.68356923,5.6205025e-19},
{3,216,4.1028725,84.071326,-6.7774514,-0.03109102,-0.68330264,5.4588631e-19},
{3,218,4.101478,84.072007,-6.7786163,-0.030991049,-0.68303605,5.2972237e-19},
{3,220,4.1000834,84.072689,-6.7797813,-0.030891078,-0.68276946,5.1355844e-19},
{3,222,4.0986889,84.07337,-6.7809463,-0.030791107,-0.68250287,4.973945e-19},
{3,224,4.0972944,84.074052,-6.7821113,-0.030691136,-0.68223628,4.8123056e-19},
{3,226,4.0958998,84.074733,-6.7832763,-0.030591165,-0.68196969,4.6506662e-19},
{3,228,4.0945053,84.075415,-6.7844412,-0.030491193,-0.6817031,4.4890268e-19},
{3,230,4.0931108,84.076096,-6.7856062,-0.030391222,-0.68143651,4.3273875e-19},
{3,232,4.0917162,84.076777,-6.7867712,-0.030291251,-0.68116992,4.1657481e-19},
{3,234,4.0903217,84.077459,-6.7879362,-0.03019128,-0.68090333,4.0041087e-19},
{3,236,4.0889272,84.07814,-6.7891011,-0.030091309,-0.68063674,3.8424693e-19},
{3,238,4.0875326,84.078822,-6.7902661,-0.029991338,-0.68037015,3.68083e-19},
{3,240,4.0861381,84.079503,-6.7914311,-0.029891367,-0.68010356,3.5191906e-19},
{3,242,4.0847436,84.080185,-6.7925961,-0.029791395,-0.67983697,3.3575512e-19},
{3,244,4.083349,84.080866,-6.7937611,-0.029691424,-0.67957038,3.1959118e-19},
{3,246,4.0819545,84.081548,-6.794926,-0.029591453,-0.6793038,3.0342724e-19},
{3,248,4.08056,84.082229,-6.796091,-0.029491482,-0.67903721,2.8726331e-19},
{3,250,4.0791654,84.082911,-6.797256,-0.029391511,-0.67877062,2.7109937e-19},
{3,252,4.0777709,84.083592,-6.798421,-0.02929154,-0.67850403,2.5493543e-19},
{3,254,4.0763764,84.084274,-6.799586,-0.029191569,-0.67823744,2.3877149e-19},
{3,256,4.0749819,84.084955,-6.8007509,-0.029091598,-0.67797085,2.2260756e-19},
{3,258,4.0735873,84.085637,-6.8019159,-0.028991626,-0.67770426,2.0644362e-19},
{3,260,4.0721928,84.086318,-6.8030809,-0.028891655,-0.67743767,1.9027968e-19},
{3,262,4.0707983,84.087,-6.8042459,-0.028791684,-0.67717108,1.7411574e-19},
{3,264,4.0694037,84.087681,-6.8054108,-0.028691713,-0.67690449,1.579518e-19},
{3,266,4.0680092,84.088363,-6.8065758,-0.028591742,-0.6766379,1.4178787e-19},
{3,268,4.0666147,84.089044,-6.8077408,-0.028491771,-0.67637131,1.2562393e-19},
{3,270,4.0652201,84.089725,-6.8089058,-0.0283918,-0.67610472,1.0945999e-19},
{3,272,4.0638256,84.090407,-6.8100708,-0.028291829,-0.67583813,9.3296052e-20},
{3,274,4.0624311,84.091088,-6.8112357,-0.028191857,-0.67557154,7.7132115e-20},
{3,276,4.0610365,84.09177,-6.8124007,-0.028091886,-0.67530495,6.0968177e-20},
{3,278,4.059642,84.092451,-6.8135657,-0.027991915,-0.67503836,4.4804239e-20},
{3,280,4.0582475,84.093133,-6.8147307,-0.027891944,-0.67477177,2.8640301e-20},
{3,282,4.0568529,84.093814,-6.8158956,-0.027791973,-0.67450518,1.2476363e-20},
{3,284,4.0554584,84.094496,-6.8170606,-0.027692002,-0.67423859,-3.6875746e-21},
{3,286,4.0540639,84.095177,-6.8182256,-0.027592031,-0.673972,-1.9851512e-20},
{3,288,4.0526694,84.095859,-6.8193906,-0.02749206,-0.67370542,-3.601545e-20},
{3,290,4.0512748,84.09654,-6.8205556,-0.027392088,-0.67343883,-5.2179388e-20},
{3,292,4.0498803,84.097222,-6.8217205,-0.027292117,-0.67317224,-6.8343326e-20},
{3,294,4.0484858,84.097903,-6.8228855,-0.027192146,-0.67290565,-8.4507264e-20},
{3,296,4.0470912,84.098585,-6.8240505,-0.027092175,-0.67263906,-1.006712e-19},
{3,298,4.0456967,84.099266,-6.8252155,-0.026992204,-0.67237247,-1.1683514e-19},
{3,300,4.0443022,84.099948,-6.8263804,-0.026892233,-0.67210588,-1.3299908e-19},
{3,302,4.0429076,84.100629,-6.8275454,-0.026792262,-0.67183929,-1.4916302e-19},
{3,304,4.0415131,84.101311,-6.8287104,-0.026692291,-0.6715727,-1.6532695e-19},
{3,306,4.0401186,84.101992,-6.8298754,-0.026592319,-0.67130611,-1.8149089e-19},
{3,308,4.038724,84.102673,-6.8310404,-0.026492348,-0.67103952,-1.9765483e-19},
{3,310,4.0373295,84.103355,-6.8322053,-0.026392377,-0.67077293,-2.1381877e-19},
{3,312,4.035935,84.104036,-6.8333703,-0.026292406,-0.67050634,-2.299827e-19},
{3,314,4.0345404,84.104718,-6.8345353,-0.026192435,-0.67023975,-2.4614664e-19},
{3,316,4.0331459,84.105399,-6.8357003,-0.026092464,-0.66997316,-2.6231058e-19},
{3,318,4.0317514,84.106081,-6.8368652,-0.025992493,-0.66970657,-2.7847452e-19},
{3,320,4.0303569,84.106762,-6.8380302,-0.025892522,-0.66943998,-2.9463846e-19},
{3,322,4.0289623,84.107444,-6.8391952,-0.02579255,-0.66917339,-3.1080239e-19},
{3,324,4.0275678,84.108125,-6.8403602,-0.025692579,-0.6689068,-3.2696633e-19},
{3,326,4.0261733,84.108807,-6.8415252,-0.025592608,-0.66864021,-3.4313027e-19},
{3,328,4.0247787,84.109488,-6.8426901,-0.025492637,-0.66837362,-3.5929421e-19},
{3,330,4.0233842,84.11017,-6.8438551,-0.025392666,-0.66810704,-3.7545814e-19},
{3,332,4.0219897,84.110851,-6.8450201,-0.025292695,-0.66784045,-3.9162208e-19},
{3,334,4.0205951,84.111533,-6.8461851,-0.025192724,-0.66757386,-4.0778602e-19},
{3,336,4.0192006,84.112214,-6.8473501,-0.025092753,-0.66730727,-4.2394996e-19},
{3,338,4.0178061,84.112896,-6.848515,-0.024992781,-0.66704068,-4.401139e-19},
{3,340,4.0164115,84.113577,-6.84968,-0.02489281,-0.66677409,-4.5627783e-19},
{3,342,4.015017,84.114259,-6.850845,-0.024792839,-0.6665075,-4.7244177e-19},
{3,344,4.0136225,84.11494,-6.85201,-0.024692868,-0.66624091,-4.8860571e-19},
{3,346,4.0122279,84.115621,-6.8531749,-0.024592897,-0.66597432,-5.0476965e-19},
{3,348,4.0108334,84.116303,-6.8543399,-0.024492926,-0.66570773,-5.2093359e-19},
{3,350,4.0094389,84.116984,-6.8555049,-0.024392955,-0.66544114,-5.3709752e-19},
{3,352,4.0080444,84.117666,-6.8566699,-0.024292984,-0.66517455,-5.5326146e-19},
{3,354,4.0066498,84.118347,-6.8578349,-0.024193012,-0.66490796,-5.694254e-19},
{3,356,4.0052553,84.119029,-6.8589998,-0.024093041,-0.66464137,-5.8558934e-19},
{3,358,4.0038608,84.11971,-6.8601648,-0.02399307,-0.66437478,-6.0175327e-19},
{3,360,4.0024662,84.120392,-6.8613298,-0.023893099,-0.66410819,-6.1791721e-19},
{3,362,4.0010717,84.121073,-6.8624948,-0.023793128,-0.6638416,-6.3408115e-19},
{3,364,3.9996772,84.121755,-6.8636597,-0.023693157,-0.66357501,-6.5024509e-19},
{3,366,3.9982826,84.122436,-6.8648247,-0.023593186,-0.66330842,-6.6640903e-19},
{3,368,3.9968881,84.123118,-6.8659897,-0.023493215,-0.66304183,-6.8257296e-19},
{3,370,3.9954936,84.123799,-6.8671547,-0.023393243,-0.66277524,-6.987369e-19},
{3,372,3.994099,84.124481,-6.8683197,-0.023293272,-0.66250865,-7.1490084e-19},
{3,374,3.9927045,84.125162,-6.8694846,-0.023193301,-0.66224207,-7.3106478e-19},
{3,376,3.99131,84.125844,-6.8706496,-0.02309333,-0.66197548,-7.4722871e-19},
{3,378,3.9899154,84.126525,-6.8718146,-0.022993359,-0.66170889,-7.6339265e-19},
{3,380,3.9885209,84.127207,-6.8729796,-0.022893388,-0.6614423,-7.7955659e-19},
{3,382,3.9871264,84.127888,-6.8741445,-0.022793417,-0.66117571,-7.9572053e-19},
{3,384,3.9857319,84.12857,-6.8753095,-0.022693446,-0.66090912,-8.1188447e-19},
{3,386,3.9843373,84.129251,-6.8764745,-0.022593474,-0.66064253,-8.280484e-19},
{3,388,3.9829428,84.129932,-6.8776395,-0.022493503,-0.66037594,-8.4421234e-19},
{3,390,3.9815483,84.130614,-6.8788045,-0.022393532,-0.66010935,-8.6037628e-19},
{3,392,3.9801537,84.131295,-6.8799694,-0.022293561,-0.65984276,-8.7654022e-19},
{3,394,3.9787592,84.131977,-6.8811344,-0.02219359,-0.65957617,-8.9270416e-19},
{3,396,3.9773647,84.132658,-6.8822994,-0.022093619,-0.65930958,-9.0886809e-19},
{3,398,3.9759701,84.13334,-6.8834644,-0.021993648,-0.65904299,-9.2503203e-19},
{3,400,3.9745756,84.134021,-6.8846293,-0.021893677,-0.6587764,-9.4119597e-19},
{3,402,3.9731811,84.134703,-6.8857943,-0.021793705,-0.65850981,-9.5735991e-19},
{3,404,3.9717865,84.135384,-6.8869593,-0.021693734,-0.65824322,-9.7352384e-19},
{3,406,3.970392,84.136066,-6.8881243,-0.021593763,-0.65797663,-9.8968778e-19},
{3,408,3.9689975,84.136747,-6.8892893,-0.021493792,-0.65771004,-1.0058517e-18},
{3,410,3.9676029,84.137429,-6.8904542,-0.021393821,-0.65744345,-1.0220157e-18},
{3,412,3.9662084,84.13811,-6.8916192,-0.02129385,-0.65717686,-1.0381796e-18},
{3,414,3.9648139,84.138792,-6.8927842,-0.021193879,-0.65691027,-1.0543435e-18},
{3,416,3.9634193,84.139473,-6.8939492,-0.021093908,-0.65664369,-1.0705075e-18},
{3,418,3.9620248,84.140155,-6.8951142,-0.020993936,-0.6563771,-1.0866714e-18},
{3,420,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,422,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,424,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,426,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,428,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,430,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,432,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,434,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,436,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,438,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,440,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,442,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,444,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,446,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,448,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,450,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,452,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,454,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,456,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,458,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,460,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,462,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,464,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,466,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,468,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,470,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,472,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,474,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,476,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,478,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,480,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,482,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,484,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,486,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,488,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,490,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,492,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,494,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,496,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,498,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,500,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,502,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,504,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,506,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,508,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,510,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,512,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,514,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,516,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,518,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,520,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,522,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,524,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,526,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,528,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,530,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,532,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,534,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,536,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,538,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,540,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,542,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,544,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,546,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,548,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,550,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,552,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,554,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,556,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,558,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,560,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,562,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,564,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,566,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,568,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,570,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,572,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,574,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,576,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,578,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,580,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,582,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,584,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,586,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,588,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,590,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,592,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,594,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,596,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,598,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,600,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,602,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,604,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,606,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,608,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,610,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,612,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,614,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,616,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,618,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,620,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,622,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,624,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,626,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,628,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,630,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,632,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,634,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,636,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,638,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,640,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,642,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,644,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,646,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,648,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,650,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,652,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,654,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,656,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,658,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,660,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,662,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,664,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,666,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,668,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,670,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,672,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,674,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,676,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,678,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,680,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,682,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,684,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,686,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,688,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,690,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,692,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,694,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,696,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,698,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,700,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,702,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,704,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,706,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,708,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,710,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,712,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,714,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,716,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,718,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,720,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,722,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,724,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,726,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,728,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,730,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,732,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,734,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,736,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,738,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,740,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,742,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,744,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,746,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,748,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,750,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,752,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,754,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,756,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,758,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,760,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,762,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,764,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,766,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,768,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,770,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,772,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,774,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,776,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,778,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,780,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,782,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,784,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,786,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,788,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,790,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,792,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,794,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,796,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,798,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,800,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,802,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,804,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,806,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,808,0.67146116,-1.8241458,-45.630127,0.19714229,7.9674755e-05,0.087247275},
{3,810,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,812,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,814,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,816,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,818,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,820,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,822,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,824,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,826,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,828,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,830,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,832,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,834,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,836,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,838,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,840,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,842,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,844,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,846,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,848,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,850,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,852,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,854,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,856,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,858,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,860,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,862,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,864,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,866,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,868,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,870,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,872,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,874,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,876,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,878,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,880,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,882,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,884,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,886,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,888,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,890,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,892,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,894,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,896,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,898,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,900,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,902,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,904,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,906,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,908,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,910,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,912,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,914,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,916,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,918,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,920,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,922,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,924,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,926,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,928,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,930,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,932,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,934,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,936,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,938,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,940,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,942,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,944,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,946,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,948,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,950,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,952,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,954,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,956,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,958,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,960,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,962,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,964,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,966,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,968,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,970,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,972,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,974,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,976,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,978,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,980,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,982,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,984,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,986,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,988,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,990,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,992,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,994,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,996,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,998,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1000,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1002,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1004,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1006,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1008,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1010,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1012,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1014,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1016,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1018,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1020,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1022,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1024,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1026,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1028,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1030,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1032,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1034,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1036,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1038,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1040,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1042,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1044,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1046,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1048,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1050,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1052,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1054,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1056,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1058,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1060,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1062,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1064,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1066,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1068,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1070,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1072,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1074,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1076,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1078,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1080,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1082,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1084,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1086,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1088,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1090,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1092,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1094,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1096,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1098,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1100,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1102,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1104,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1106,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1108,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1110,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1112,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1114,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1116,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1118,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1120,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1122,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1124,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1126,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1128,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1130,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1132,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1134,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1136,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1138,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1140,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1142,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1144,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1146,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1148,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1150,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1152,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1154,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1156,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1158,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1160,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1162,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1164,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1166,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1168,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1170,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1172,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1174,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1176,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1178,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1180,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1182,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1184,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1186,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1188,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1190,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1192,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1194,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1196,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1198,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1200,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1202,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1204,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1206,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1208,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1210,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1212,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1214,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1216,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1218,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1220,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1222,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1224,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1226,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1228,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1230,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1232,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1234,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1236,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1238,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1240,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1242,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1244,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1246,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1248,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1250,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1252,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1254,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1256,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1258,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1260,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1262,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1264,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1266,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1268,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1270,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1272,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1274,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1276,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1278,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1280,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1282,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1284,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1286,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1288,6.2979865,85.238068,-1.9663,0.083775803,-1.3683381,-3.4508483e-17},
{3,1290,0.25214937,-11.052984,-10.733249,0.061006598,7.9100129e-05,7.2844833e-20},
{3,1292,0.25140045,-11.055678,-10.69867,0.06109105,-3.3505246e-05,6.6222576e-20},
{3,1294,0.25065153,-11.058372,-10.664092,0.061175501,-0.00014611062,5.9600318e-20},
{3,1296,0.24990261,-11.061066,-10.629513,0.061259953,-0.000258716,5.2978061e-20},
{3,1298,0.24915369,-11.06376,-10.594935,0.061344405,-0.00037132137,4.6355803e-20},
{3,1300,0.24840477,-11.066454,-10.560357,0.061428856,-0.00048392675,3.9733546e-20},
{3,1302,0.24765585,-11.069148,-10.525778,0.061513308,-0.00059653213,3.3111288e-20},
{3,1304,0.24690693,-11.071842,-10.4912,0.06159776,-0.0007091375,2.648903e-20},
{3,1306,0.24615801,-11.074536,-10.456621,0.061682211,-0.00082174288,1.9866773e-20},
{3,1308,0.24540909,-11.07723,-10.422043,0.061766663,-0.00093434825,1.3244515e-20},
{3,1310,0.24466017,-11.079924,-10.387465,0.061851115,-0.0010469536,6.6222576e-21},
{3,1312,0.24391125,-11.082618,-10.352886,0.061935566,-0.001159559,0},
{3,1314,0.241912,-11.089809,-10.260579,0.062161009,-0.0014601592,0},
{3,1316,0.23991276,-11.097001,-10.168272,0.062386453,-0.0017607595,0},
{3,1318,0.23791351,-11.104192,-10.075965,0.062611896,-0.0020613597,0},
{3,1320,0.23591426,-11.111384,-9.9836581,0.062837339,-0.0023619599,0},
{3,1322,0.23391502,-11.118575,-9.8913511,0.063062782,-0.0026625601,0},
{3,1324,0.23191577,-11.125767,-9.7990441,0.063288225,-0.0029631604,0},
{3,1326,0.22991652,-11.132958,-9.706737,0.063513668,-0.0032637606,0},
{3,1328,0.22791727,-11.140149,-9.61443,0.063739111,-0.0035643608,0},
{3,1330,0.22591803,-11.147341,-9.522123,0.063964554,-0.003864961,0},
{3,1332,0.22391878,-11.154532,-9.429816,0.064189997,-0.0041655613,0},
{3,1334,0.22191953,-11.161724,-9.337509,0.06441544,-0.0044661615,0},
{3,1336,0.21992029,-11.168915,-9.2452019,0.064640883,-0.0047667617,0},
{3,1338,0.21792104,-11.176107,-9.1528949,0.064866326,-0.005067362,0},
{3,1340,0.21592179,-11.183298,-9.0605879,0.065091769,-0.0053679622,0},
{3,1342,0.21392254,-11.19049,-8.9682809,0.065317213,-0.0056685624,0},
{3,1344,0.2119233,-11.197681,-8.8759739,0.065542656,-0.0059691626,0},
{3,1346,0.20992405,-11.204873,-8.7836668,0.065768099,-0.0062697629,0},
{3,1348,0.2079248,-11.212064,-8.6913598,0.065993542,-0.0065703631,0},
{3,1350,0.20592556,-11.219256,-8.5990528,0.066218985,-0.0068709633,0},
{3,1352,0.20392631,-11.226447,-8.5067458,0.066444428,-0.0071715635,0},
{3,1354,0.20192706,-11.233638,-8.4144387,0.066669871,-0.0074721638,0},
{3,1356,0.19992781,-11.24083,-8.3221317,0.066895314,-0.007772764,0},
{3,1358,0.19792857,-11.248021,-8.2298247,0.067120757,-0.0080733642,0},
{3,1360,0.19592932,-11.255213,-8.1375177,0.0673462,-0.0083739645,0},
{3,1362,0.19393007,-11.262404,-8.0452107,0.067571643,-0.0086745647,0},
{3,1364,0.19193083,-11.269596,-7.9529036,0.067797086,-0.0089751649,0},
{3,1366,0.18993158,-11.276787,-7.8605966,0.068022529,-0.0092757651,0},
{3,1368,0.18793233,-11.283979,-7.7682896,0.068247973,-0.0095763654,0},
{3,1370,0.18593308,-11.29117,-7.6759826,0.068473416,-0.0098769656,0},
{3,1372,0.18393384,-11.298362,-7.5836755,0.068698859,-0.010177566,0},
{3,1374,0.18193459,-11.305553,-7.4913685,0.068924302,-0.010478166,0},
{3,1376,0.17993534,-11.312745,-7.3990615,0.069149745,-0.010778766,0},
{3,1378,0.1779361,-11.319936,-7.3067545,0.069375188,-0.011079366,0},
{3,1380,0.17593685,-11.327127,-7.2144475,0.069600631,-0.011379967,0},
{3,1382,0.1739376,-11.334319,-7.1221404,0.069826074,-0.011680567,0},
{3,1384,0.17193835,-11.34151,-7.0298334,0.070051517,-0.011981167,0},
{3,1386,0.16993911,-11.348702,-6.9375264,0.07027696,-0.012281767,0},
{3,1388,0.16793986,-11.355893,-6.8452194,0.070502403,-0.012582368,0},
{3,1390,0.16594061,-11.363085,-6.7529123,0.070727846,-0.012882968,0},
{3,1392,0.16394137,-11.370276,-6.6606053,0.07095329,-0.013183568,0},
{3,1394,0.16194212,-11.377468,-6.5682983,0.071178733,-0.013484168,0},
{3,1396,0.16085516,-11.381378,-6.5181124,0.071301303,-0.0136476,-5.7068775e-21},
{3,1398,0.16068049,-11.382006,-6.5100477,0.071321,-0.013673863,-1.7120633e-20},
{3,1400,0.16050582,-11.382634,-6.501983,0.071340697,-0.013700126,-2.8534388e-20},
{3,1402,0.16033114,-11.383262,-6.4939183,0.071360394,-0.013726389,-3.9948143e-20},
{3,1404,0.16015647,-11.38389,-6.4858535,0.071380091,-0.013752651,-5.1361898e-20},
{3,1406,0.1599818,-11.384519,-6.4777888,0.071399788,-0.013778914,-6.2775653e-20},
{3,1408,0.15980713,-11.385147,-6.4697241,0.071419485,-0.013805177,-7.4189408e-20},
{3,1410,0.15963246,-11.385775,-6.4616594,0.071439182,-0.01383144,-8.5603163e-20},
{3,1412,0.15945779,-11.386403,-6.4535947,0.071458878,-0.013857703,-9.7016918e-20},
{3,1414,0.15928312,-11.387032,-6.4455299,0.071478575,-0.013883966,-1.0843067e-19},
{3,1416,0.15928312,-11.387032,-6.4455299,0.071478575,-0.013883966,-1.0843067e-19},
{3,1418,0.15928312,-11.387032,-6.4455299,0.071478575,-0.013883966,-1.0843067e-19},
{3,1420,0.15928312,-11.387032,-6.4455299,0.071478575,-0.013883966,-1.0843067e-19},
{3,1422,0.15928312,-11.387032,-6.4455299,0.071478575,-0.013883966,-1.0843067e-19},
{3,1424,0.15928312,-11.387032,-6.4455299,0.071478575,-0.013883966,-1.0843067e-19},
{3,1426,0.15928312,-11.387032,-6.4455299,0.071478575,-0.013883966,-1.0843067e-19},
{3,1428,0.15928312,-11.387032,-6.4455299,0.071478575,-0.013883966,-1.0843067e-19},
{3,1430,0.15928312,-11.387032,-6.4455299,0.071478575,-0.013883966,-1.0843067e-19},
{3,1432,0.15928312,-11.387032,-6.4455299,0.071478575,-0.013883966,-1.0843067e-19},
{3,1434,0.15928312,-11.387032,-6.4455299,0.071478575,-0.013883966,-1.0843067e-19},
{3,1436,0.15928312,-11.387032,-6.4455299,0.071478575,-0.013883966,-1.0843067e-19},
{3,1438,0.15928312,-11.387032,-6.4455299,0.071478575,-0.013883966,-1.0843067e-19},
{3,1440,0.15928312,-11.387032,-6.4455299,0.071478575,-0.013883966,-1.0843067e-19},
{3,1442,0.15928312,-11.387032,-6.4455299,0.071478575,-0.013883966,-1.0843067e-19},
{3,1444,0.15928312,-11.387032,-6.4455299,0.071478575,-0.013883966,-1.0843067e-19},
{3,1446,0.15928312,-11.387032,-6.4455299,0.071478575,-0.013883966,-1.0843067e-19},
{3,1448,0.15928312,-11.387032,-6.4455299,0.071478575,-0.013883966,-1.0843067e-19},
{3,1450,0.15928312,-11.387032,-6.4455299,0.071478575,-0.013883966,-1.0843067e-19},
{3,1452,0.15928312,-11.387032,-6.4455299,0.071478575,-0.013883966,-1.0843067e-19},
{3,1454,0.15928312,-11.387032,-6.4455299,0.071478575,-0.013883966,-1.0843067e-19},
{3,1456,0.15928312,-11.387032,-6.4455299,0.071478575,-0.013883966,-1.0843067e-19},
{3,1458,0.15928312,-11.387032,-6.4455299,0.071478575,-0.013883966,-1.0843067e-19},
{3,1460,0.15928312,-11.387032,-6.4455299,0.071478575,-0.013883966,-1.0843067e-19},
{3,1462,0.15928312,-11.387032,-6.4455299,0.071478575,-0.013883966,-1.0843067e-19},
{3,1464,0.15928312,-11.387032,-6.4455299,0.071478575,-0.013883966,-1.0843067e-19},
{3,1466,0.15928312,-11.387032,-6.4455299,0.071478575,-0.013883966,-1.0843067e-19},
{3,1468,0.15928312,-11.387032,-6.4455299,0.071478575,-0.013883966,-1.0843067e-19},
{3,1470,0.15928312,-11.387032,-6.4455299,0.071478575,-0.013883966,-1.0843067e-19},
{3,1472,0.15928312,-11.387032,-6.4455299,0.071478575,-0.013883966,-1.0843067e-19},
{3,1474,0.15928312,-11.387032,-6.4455299,0.071478575,-0.013883966,-1.0843067e-19},
{3,1476,0.15928312,-11.387032,-6.4455299,0.071478575,-0.013883966,-1.0843067e-19},
{3,1478,0.15928312,-11.387032,-6.4455299,0.071478575,-0.013883966,-1.0843067e-19},
{3,1480,0.15928312,-11.387032,-6.4455299,0.071478575,-0.013883966,-1.0843067e-19},
{3,1482,0.15928312,-11.387032,-6.4455299,0.071478575,-0.013883966,-1.0843067e-19},
{3,1484,0.15928312,-11.387032,-6.4455299,0.071478575,-0.013883966,-1.0843067e-19},
{3,1486,0.15928312,-11.387032,-6.4455299,0.071478575,-0.013883966,-1.0843067e-19},
{3,1488,0.15928312,-11.387032,-6.4455299,0.071478575,-0.013883966,-1.0843067e-19},
{3,1490,0.15928312,-11.387032,-6.4455299,0.071478575,-0.013883966,-1.0843067e-19},
{3,1492,0.15928312,-11.387032,-6.4455299,0.071478575,-0.013883966,-1.0843067e-19},
{3,1494,0.15928312,-11.387032,-6.4455299,0.071478575,-0.013883966,-1.0843067e-19},
{3,1496,0.15928312,-11.387032,-6.4455299,0.071478575,-0.013883966,-1.0843067e-19},
{3,1498,0.15928312,-11.387032,-6.4455299,0.071478575,-0.013883966,-1.0843067e-19},
{3,1500,0.15928312,-11.387032,-6.4455299,0.071478575,-0.013883966,-1.0843067e-19},
{3,1502,0.17172098,-11.340098,-6.4540275,0.071478575,-0.013883966,-1.0843067e-19},
{3,1504,0.18415885,-11.293163,-6.462525,0.071478575,-0.013883966,-1.0843067e-19},
{3,1506,0.19659672,-11.246229,-6.4710225,0.071478575,-0.013883966,-1.0843067e-19},
{3,1508,0.20903458,-11.199295,-6.47952,0.071478575,-0.013883966,-1.0843067e-19},
{3,1510,0.22147245,-11.152361,-6.4880176,0.071478575,-0.013883966,-1.0843067e-19},
{3,1512,0.23391032,-11.105427,-6.4965151,0.071478575,-0.013883966,-1.0843067e-19},
{3,1514,0.24634818,-11.058493,-6.5050126,0.071478575,-0.013883966,-1.0843067e-19},
{3,1516,0.25878605,-11.011559,-6.5135101,0.071478575,-0.013883966,-1.0843067e-19},
{3,1518,0.27122392,-10.964625,-6.5220077,0.071478575,-0.013883966,-1.0843067e-19},
{3,1520,0.28366178,-10.917691,-6.5305052,0.071478575,-0.013883966,-1.0843067e-19},
{3,1522,0.29305452,-10.521266,-7.7254061,0.076121151,-0.011673216,-1.0120196e-19},
{3,1524,0.30244726,-10.124841,-8.920307,0.080763727,-0.0094624659,-9.3973247e-20},
{3,1526,0.31441938,-9.6862413,-10.586974,0.085406303,-0.0072517156,-8.6744534e-20},
{3,1528,0.32897088,-9.2054677,-12.725408,0.090048879,-0.0050409651,-7.9515822e-20},
{3,1530,0.34352238,-8.7246941,-14.863842,0.094691455,-0.0028302146,-7.228711e-20},
{3,1532,0.35851575,-8.3298108,-16.160968,0.099334031,-0.00061946413,-6.5058399e-20},
{3,1534,0.37395099,-8.0208178,-16.616787,0.10397661,0.0015912863,-5.7829689e-20},
{3,1536,0.38285505,-7.471063,-19.319617,0.10861918,0.0038020368,-5.0600977e-20},
{3,1538,0.39778573,-7.0304461,-21.068439,0.11326176,0.0060127871,-4.3372267e-20},
{3,1540,0.41874304,-6.698967,-21.863255,0.11790434,0.0082235374,-3.6143557e-20},
{3,1542,0.43102918,-6.242585,-23.712482,0.12254691,0.010434288,-2.8914845e-20},
{3,1544,0.44331532,-5.786203,-25.561709,0.12718949,0.012645038,-2.1686134e-20},
{3,1546,0.45560146,-5.329821,-27.410936,0.13183206,0.014855789,-1.4457423e-20},
{3,1548,0.4678876,-4.873439,-29.260163,0.13647464,0.017066539,-7.2287113e-21},
{3,1550,0.48017374,-4.417057,-31.10939,0.14111722,0.01927729,0},
{3,1552,0.48203543,-4.3554721,-31.342242,0.14177695,0.019591449,0},
{3,1554,0.48389712,-4.2938871,-31.575095,0.14243668,0.019905608,0},
{3,1556,0.48575881,-4.2323022,-31.807947,0.14309642,0.020219767,0},
{3,1558,0.4876205,-4.1707172,-32.040799,0.14375615,0.020533927,0},
{3,1560,0.48948219,-4.1091323,-32.273651,0.14441589,0.020848086,0},
{3,1562,0.48908402,-4.105815,-32.294986,0.1444208,0.020850429,1.1645013e-20},
{3,1564,0.48868584,-4.1024977,-32.31632,0.14442572,0.020852772,2.3290025e-20},
{3,1566,0.48828766,-4.0991803,-32.337654,0.14443064,0.020855114,3.4935038e-20},
{3,1568,0.48788948,-4.095863,-32.358989,0.14443556,0.020857457,4.658005e-20},
{3,1570,0.4874913,-4.0925457,-32.380323,0.14444048,0.0208598,5.8225063e-20},
{3,1572,0.48709312,-4.0892284,-32.401658,0.1444454,0.020862142,6.9870075e-20},
{3,1574,0.48669494,-4.0859111,-32.422992,0.14445032,0.020864485,8.1515088e-20},
{3,1576,0.48629677,-4.0825938,-32.444326,0.14445524,0.020866828,9.3160101e-20},
{3,1578,0.48589859,-4.0792765,-32.465661,0.14446016,0.02086917,1.0480511e-19},
{3,1580,0.48550041,-4.0759591,-32.486995,0.14446508,0.020871513,1.1645013e-19},
{3,1582,0.48510223,-4.0726418,-32.50833,0.14447,0.020873856,1.2809514e-19},
{3,1584,0.48470405,-4.0693245,-32.529664,0.14447492,0.020876199,1.3974015e-19},
{3,1586,0.48430587,-4.0660072,-32.550998,0.14447984,0.020878541,1.5138516e-19},
{3,1588,0.48390769,-4.0626899,-32.572333,0.14448476,0.020880884,1.6303018e-19},
{3,1590,0.48350951,-4.0593726,-32.593667,0.14448968,0.020883227,1.7467519e-19},
{3,1592,0.48311134,-4.0560553,-32.615001,0.1444946,0.020885569,1.863202e-19},
{3,1594,0.48271316,-4.0527379,-32.636336,0.14449952,0.020887912,1.9796521e-19},
{3,1596,0.48231498,-4.0494206,-32.65767,0.14450444,0.020890255,2.0961023e-19},
{3,1598,0.4819168,-4.0461033,-32.679005,0.14450936,0.020892598,2.2125524e-19},
{3,1600,0.48151862,-4.042786,-32.700339,0.14451428,0.02089494,2.3290025e-19},
{3,1602,0.48112044,-4.0394687,-32.721673,0.1445192,0.020897283,2.4454526e-19},
{3,1604,0.48072226,-4.0361514,-32.743008,0.14452412,0.020899626,2.5619028e-19},
{3,1606,0.48032409,-4.0328341,-32.764342,0.14452904,0.020901968,2.6783529e-19},
{3,1608,0.47992591,-4.0295167,-32.785677,0.14453396,0.020904311,2.794803e-19},
{3,1610,0.47952773,-4.0261994,-32.807011,0.14453888,0.020906654,2.9112531e-19},
{3,1612,0.47912955,-4.0228821,-32.828345,0.1445438,0.020908997,3.0277033e-19},
{3,1614,0.47873137,-4.0195648,-32.84968,0.14454872,0.020911339,3.1441534e-19},
{3,1616,0.47833319,-4.0162475,-32.871014,0.14455364,0.020913682,3.2606035e-19},
{3,1618,0.47793501,-4.0129302,-32.892349,0.14455856,0.020916025,3.3770536e-19},
{3,1620,0.47753684,-4.0096129,-32.913683,0.14456348,0.020918367,3.4935038e-19},
{3,1622,0.47713866,-4.0062955,-32.935017,0.1445684,0.02092071,3.6099539e-19},
{3,1624,0.47674048,-4.0029782,-32.956352,0.14457332,0.020923053,3.726404e-19},
{3,1626,0.4763423,-3.9996609,-32.977686,0.14457824,0.020925395,3.8428542e-19},
{3,1628,0.47594412,-3.9963436,-32.999021,0.14458316,0.020927738,3.9593043e-19},
{3,1630,0.47554594,-3.9930263,-33.020355,0.14458808,0.020930081,4.0757544e-19},
{3,1632,0.47514776,-3.989709,-33.041689,0.144593,0.020932424,4.1922045e-19},
{3,1634,0.47474958,-3.9863917,-33.063024,0.14459792,0.020934766,4.3086547e-19},
{3,1636,0.47435141,-3.9830743,-33.084358,0.14460284,0.020937109,4.4251048e-19},
{3,1638,0.47395323,-3.979757,-33.105693,0.14460776,0.020939452,4.5415549e-19},
{3,1640,0.47355505,-3.9764397,-33.127027,0.14461268,0.020941794,4.658005e-19},
{3,1642,0.47315687,-3.9731224,-33.148361,0.1446176,0.020944137,4.7744552e-19},
{3,1644,0.47275869,-3.9698051,-33.169696,0.14462252,0.02094648,4.8909053e-19},
{3,1646,0.47236051,-3.9664878,-33.19103,0.14462744,0.020948823,5.0073554e-19},
{3,1648,0.47196233,-3.9631705,-33.212365,0.14463236,0.020951165,5.1238055e-19},
{3,1650,0.47156416,-3.9598531,-33.233699,0.14463728,0.020953508,5.2402557e-19},
{3,1652,0.47116598,-3.9565358,-33.255033,0.1446422,0.020955851,5.3567058e-19},
{3,1654,0.4707678,-3.9532185,-33.276368,0.14464712,0.020958193,5.4731559e-19},
{3,1656,0.47036962,-3.9499012,-33.297702,0.14465203,0.020960536,5.589606e-19},
{3,1658,0.46997144,-3.9465839,-33.319037,0.14465695,0.020962879,5.7060562e-19},
{3,1660,0.46957326,-3.9432666,-33.340371,0.14466187,0.020965221,5.8225063e-19},
{3,1662,0.46917508,-3.9399493,-33.361705,0.14466679,0.020967564,5.9389564e-19},
{3,1664,0.46877691,-3.9366319,-33.38304,0.14467171,0.020969907,6.0554065e-19},
{3,1666,0.46837873,-3.9333146,-33.404374,0.14467663,0.02097225,6.1718567e-19},
{3,1668,0.46798055,-3.9299973,-33.425709,0.14468155,0.020974592,6.2883068e-19},
{3,1670,0.46758237,-3.92668,-33.447043,0.14468647,0.020976935,6.4047569e-19},
{3,1672,0.46718419,-3.9233627,-33.468377,0.14469139,0.020979278,6.521207e-19},
{3,1674,0.46678601,-3.9200454,-33.489712,0.14469631,0.02098162,6.6376572e-19},
{3,1676,0.46638783,-3.916728,-33.511046,0.14470123,0.020983963,6.7541073e-19},
{3,1678,0.46598966,-3.9134107,-33.532381,0.14470615,0.020986306,6.8705574e-19},
{3,1680,0.46559148,-3.9100934,-33.553715,0.14471107,0.020988649,6.9870075e-19},
{3,1682,0.4651933,-3.9067761,-33.575049,0.14471599,0.020990991,7.1034577e-19},
{3,1684,0.46479512,-3.9034588,-33.596384,0.14472091,0.020993334,7.2199078e-19},
{3,1686,0.46439694,-3.9001415,-33.617718,0.14472583,0.020995677,7.3363579e-19},
{3,1688,0.46399876,-3.8968242,-33.639053,0.14473075,0.020998019,7.4528081e-19},
{3,1690,0.46360058,-3.8935068,-33.660387,0.14473567,0.021000362,7.5692582e-19},
{3,1692,0.4632024,-3.8901895,-33.681721,0.14474059,0.021002705,7.6857083e-19},
{3,1694,0.46280423,-3.8868722,-33.703056,0.14474551,0.021005048,7.8021584e-19},
{3,1696,0.46240605,-3.8835549,-33.72439,0.14475043,0.02100739,7.9186086e-19},
{3,1698,0.46200787,-3.8802376,-33.745725,0.14475535,0.021009733,8.0350587e-19},
{3,1700,0.46160969,-3.8769203,-33.767059,0.14476027,0.021012076,8.1515088e-19},
{3,1702,0.46121151,-3.873603,-33.788393,0.14476519,0.021014418,8.2679589e-19},
{3,1704,0.46081333,-3.8702856,-33.809728,0.14477011,0.021016761,8.3844091e-19},
{3,1706,0.46041515,-3.8669683,-33.831062,0.14477503,0.021019104,8.5008592e-19},
{3,1708,0.46001698,-3.863651,-33.852397,0.14477995,0.021021446,8.6173093e-19},
{4,0,1.3239172,-7.3736496,34.653496,0.15707964,-0.090757124,-9.5804083e-18},
{4,2,1.3051126,-7.4115244,34.761394,0.15707964,-0.089337195,-9.285086e-18},
{4,4,1.286308,-7.4493992,34.869292,0.15707964,-0.087917266,-8.9897636e-18},
{4,6,1.2675034,-7.487274,34.97719,0.15707964,-0.086497337,-8.6944412e-18},
{4,8,1.2486989,-7.5251488,35.085088,0.15707964,-0.085077408,-8.3991189e-18},
{4,10,1.2298943,-7.5630236,35.192986,0.15707964,-0.083657479,-8.1037965e-18},
{4,12,1.2110897,-7.6008984,35.300885,0.15707964,-0.08223755,-7.8084741e-18},
{4,14,1.1922852,-7.6387732,35.408783,0.15707964,-0.080817621,-7.5131518e-18},
{4,16,1.1734806,-7.676648,35.516681,0.15707964,-0.079397692,-7.2178294e-18},
{4,18,1.154676,-7.7145228,35.624579,0.15707964,-0.077977763,-6.922507e-18},
{4,20,1.1358715,-7.7523976,35.732477,0.15707964,-0.076557834,-6.6271847e-18},
{4,22,1.1170669,-7.7902724,35.840375,0.15707964,-0.075137905,-6.3318623e-18},
{4,24,1.0982623,-7.8281472,35.948273,0.15707964,-0.073717976,-6.0365399e-18},
{4,26,1.0794578,-7.866022,36.056171,0.15707964,-0.072298047,-5.7412176e-18},
{4,28,1.0606532,-7.9038968,36.16407,0.15707964,-0.070878118,-5.4458952e-18},
{4,30,1.0418486,-7.9417717,36.271968,0.15707964,-0.069458189,-5.1505728e-18},
{4,32,1.0230441,-7.9796465,36.379866,0.15707964,-0.06803826,-4.8552505e-18},
{4,34,1.0042395,-8.0175213,36.487764,0.15707964,-0.066618331,-4.5599281e-18},
{4,36,0.98543492,-8.0553961,36.595662,0.15707964,-0.065198402,-4.2646057e-18},
{4,38,0.96663035,-8.0932709,36.70356,0.15707964,-0.063778473,-3.9692834e-18},
{4,40,0.94782578,-8.1311457,36.811458,0.15707964,-0.062358544,-3.673961e-18},
{4,42,0.92902122,-8.1690205,36.919357,0.15707964,-0.060938615,-3.3786386e-18},
{4,44,0.91021665,-8.2068953,37.027255,0.15707964,-0.059518686,-3.0833163e-18},
{4,46,0.89141208,-8.2447701,37.135153,0.15707964,-0.058098757,-2.7879939e-18},
{4,48,0.87260751,-8.2826449,37.243051,0.15707964,-0.056678828,-2.4926715e-18},
{4,50,0.85380294,-8.3205197,37.350949,0.15707964,-0.055258899,-2.1973492e-18},
{4,52,0.83499837,-8.3583945,37.458847,0.15707964,-0.05383897,-1.9020268e-18},
{4,54,0.8161938,-8.3962693,37.566745,0.15707964,-0.052419041,-1.6067044e-18},
{4,56,0.79738924,-8.4341441,37.674643,0.15707964,-0.050999112,-1.3113821e-18},
{4,58,0.77858467,-8.4720189,37.782542,0.15707964,-0.049579183,-1.0160597e-18},
{4,60,0.76918238,-8.4909563,37.836491,0.15707964,-0.048869219,-8.5030687e-19},
{4,62,0.76918238,-8.4909563,37.836491,0.15707964,-0.048869219,-8.141236e-19},
{4,64,0.76918238,-8.4909563,37.836491,0.15707964,-0.048869219,-7.7794033e-19},
{4,66,0.76918238,-8.4909563,37.836491,0.15707964,-0.048869219,-7.4175706e-19},
{4,68,0.76918238,-8.4909563,37.836491,0.15707964,-0.048869219,-7.0557379e-19},
{4,70,0.76918238,-8.4909563,37.836491,0.15707964,-0.048869219,-6.6939051e-19},
{4,72,0.76918238,-8.4909563,37.836491,0.15707964,-0.048869219,-6.3320724e-19},
{4,74,0.76918238,-8.4909563,37.836491,0.15707964,-0.048869219,-5.9702397e-19},
{4,76,0.76918238,-8.4909563,37.836491,0.15707964,-0.048869219,-5.608407e-19},
{4,78,0.76918238,-8.4909563,37.836491,0.15707964,-0.048869219,-5.2465743e-19},
{4,80,0.76918238,-8.4909563,37.836491,0.15707964,-0.048869219,-4.8847416e-19},
{4,82,0.76918238,-8.4909563,37.836491,0.15707964,-0.048869219,-4.5229089e-19},
{4,84,0.76918238,-8.4909563,37.836491,0.15707964,-0.048869219,-4.1610762e-19},
{4,86,0.76918238,-8.4909563,37.836491,0.15707964,-0.048869219,-3.7992435e-19},
{4,88,0.76918238,-8.4909563,37.836491,0.15707964,-0.048869219,-3.4374108e-19},
{4,90,0.76918238,-8.4909563,37.836491,0.15707964,-0.048869219,-3.075578e-19},
{4,92,0.76918238,-8.4909563,37.836491,0.15707964,-0.048869219,-2.7137453e-19},
{4,94,0.76918238,-8.4909563,37.836491,0.15707964,-0.048869219,-2.3519126e-19},
{4,96,0.76918238,-8.4909563,37.836491,0.15707964,-0.048869219,-1.9900799e-19},
{4,98,0.76918238,-8.4909563,37.836491,0.15707964,-0.048869219,-1.6282472e-19},
{4,100,0.76918238,-8.4909563,37.836491,0.15707964,-0.048869219,-1.2664145e-19},
{4,102,0.76918238,-8.4909563,37.836491,0.15707964,-0.048869219,-9.0458178e-20},
{4,104,0.76918238,-8.4909563,37.836491,0.15707964,-0.048869219,-5.4274907e-20},
{4,106,0.76918238,-8.4909563,37.836491,0.15707964,-0.048869219,-1.8091636e-20},
{4,108,-5.5814056,-9.0848761,47.019428,0.018396715,0.858702,0},
{4,110,-5.5799497,-9.0728428,47.003691,0.020232561,0.85568305,2.6997109e-19},
{4,112,-5.5784938,-9.0608094,46.987953,0.022068408,0.8526641,5.3994219e-19},
{4,114,-5.5770379,-9.0487761,46.972216,0.023904255,0.84964516,8.0991328e-19},
{4,116,-5.575582,-9.0367428,46.956479,0.025740102,0.84662621,1.0798844e-18},
{4,118,-5.5741261,-9.0247095,46.940741,0.027575948,0.84360726,1.3498555e-18},
{4,120,-5.5726702,-9.0126762,46.925004,0.029411795,0.84058831,1.6198266e-18},
{4,122,-5.5712143,-9.0006429,46.909267,0.031247642,0.83756936,1.8897977e-18},
{4,124,-5.5697584,-8.9886096,46.893529,0.033083488,0.83455041,2.1597688e-18},
{4,126,-5.5683025,-8.9765763,46.877792,0.034919335,0.83153146,2.4297399e-18},
{4,128,-5.5668466,-8.964543,46.862054,0.036755182,0.82851251,2.6997109e-18},
{4,130,-5.5653907,-8.9525097,46.846317,0.038591029,0.82549356,2.969682e-18},
{4,132,-5.5639348,-8.9404764,46.83058,0.040426875,0.82247461,3.2396531e-18},
{4,134,-5.5624789,-8.9284431,46.814842,0.042262722,0.81945566,3.5096242e-18},
{4,136,-5.561023,-8.9164098,46.799105,0.044098569,0.81643671,3.7795953e-18},
{4,138,-5.5595671,-8.9043764,46.783368,0.045934415,0.81341776,4.0495664e-18},
{4,140,-5.5581112,-8.8923431,46.76763,0.047770262,0.81039881,4.3195375e-18},
{4,142,-5.5566553,-8.8803098,46.751893,0.049606109,0.80737986,4.5895086e-18},
{4,144,-5.5551994,-8.8682765,46.736155,0.051441956,0.80436091,4.8594797e-18},
{4,146,-5.6717539,-7.977128,49.839546,-0.073303826,0.7819075,4.889501e-18},
{4,148,-5.6561947,-7.9650244,49.857505,-0.070537644,0.77611169,4.7049915e-18},
{4,150,-5.6406355,-7.9529208,49.875465,-0.067771462,0.77031588,4.5204821e-18},
{4,152,-5.6250763,-7.9408172,49.893424,-0.06500528,0.76452007,4.3359726e-18},
{4,154,-5.6095171,-7.9287136,49.911383,-0.062239098,0.75872426,4.1514631e-18},
{4,156,-5.5939579,-7.91661,49.929342,-0.059472916,0.75292845,3.9669536e-18},
{4,158,-5.5783987,-7.9045064,49.947301,-0.056706733,0.74713264,3.7824442e-18},
{4,160,-5.5628395,-7.8924028,49.96526,-0.053940551,0.74133683,3.5979347e-18},
{4,162,-5.5472803,-7.8802992,49.98322,-0.051174369,0.73554102,3.4134252e-18},
{4,164,-5.5317211,-7.8681956,50.001179,-0.048408187,0.72974521,3.2289158e-18},
{4,166,-5.5161619,-7.856092,50.019138,-0.045642005,0.7239494,3.0444063e-18},
{4,168,-5.5006027,-7.8439884,50.037097,-0.042875823,0.71815359,2.8598968e-18},
{4,170,-5.4850435,-7.8318848,50.055056,-0.040109641,0.71235779,2.6753873e-18},
{4,172,-5.4694843,-7.8197812,50.073015,-0.037343459,0.70656198,2.4908779e-18},
{4,174,-5.4539251,-7.8076776,50.090974,-0.034577276,0.70076617,2.3063684e-18},
{4,176,-5.4383659,-7.795574,50.108934,-0.031811094,0.69497036,2.1218589e-18},
{4,178,-5.4228067,-7.7834704,50.126893,-0.029044912,0.68917455,1.9373495e-18},
{4,180,-5.4072475,-7.7713668,50.144852,-0.02627873,0.68337874,1.75284e-18},
{4,182,-5.3916883,-7.7592632,50.162811,-0.023512548,0.67758293,1.5683305e-18},
{4,184,-5.3761292,-7.7471596,50.18077,-0.020746366,0.67178712,1.383821e-18},
{4,186,-5.36057,-7.735056,50.198729,-0.017980184,0.66599131,1.1993116e-18},
{4,188,-5.3450108,-7.7229524,50.216689,-0.015214002,0.6601955,1.0148021e-18},
{4,190,-5.3294516,-7.7108488,50.234648,-0.01244782,0.65439969,8.3029262e-19},
{4,192,-5.3138924,-7.6987452,50.252607,-0.0096816374,0.64860388,6.4578315e-19},
{4,194,-5.2983332,-7.6866416,50.270566,-0.0069154553,0.64280807,4.6127368e-19},
{4,196,-5.282774,-7.674538,50.288525,-0.0041492732,0.63701226,2.7676421e-19},
{4,198,-5.2672148,-7.6624344,50.306484,-0.0013830911,0.63121645,9.2254736e-20},
{4,200,-1.8445895,-7.732625,36.863636,-0.062831856,0.090757124,0},
{4,202,-1.8062902,-7.7967233,36.065439,-0.064873891,0.08803441,0},
{4,204,-1.767991,-7.8608215,35.267243,-0.066915926,0.085311697,0},
{4,206,-1.7296917,-7.9249198,34.469046,-0.068957961,0.082588983,0},
{4,208,-1.6913924,-7.9890181,33.67085,-0.070999996,0.079866269,0},
{4,210,-1.6530932,-8.0531163,32.872653,-0.073042031,0.077143556,0},
{4,212,-1.6147939,-8.1172146,32.074456,-0.075084066,0.074420842,0},
{4,214,-1.5764947,-8.1813128,31.27626,-0.077126101,0.071698128,0},
{4,216,-1.5381954,-8.2454111,30.478063,-0.079168136,0.068975414,0},
{4,218,-1.4998962,-8.3095094,29.679867,-0.081210171,0.066252701,0},
{4,220,-1.4615969,-8.3736076,28.88167,-0.083252206,0.063529987,0},
{4,222,-1.4232976,-8.4377059,28.083473,-0.085294241,0.060807273,0},
{4,224,-1.3849984,-8.5018042,27.285277,-0.087336276,0.058084559,0},
{4,226,-1.3466991,-8.5659024,26.48708,-0.089378311,0.055361846,0},
{4,228,-1.3083999,-8.6300007,25.688884,-0.091420346,0.052639132,0},
{4,230,-1.2701006,-8.6940989,24.890687,-0.093462382,0.049916418,0},
{4,232,-1.2318014,-8.7581972,24.09249,-0.095504417,0.047193705,0},
{4,234,-1.1935021,-8.8222955,23.294294,-0.097546452,0.044470991,0},
{4,236,-1.1552029,-8.8863937,22.496097,-0.099588487,0.041748277,0},
{4,238,-1.1169036,-8.950492,21.697901,-0.10163052,0.039025563,0},
{4,240,-1.0786043,-9.0145903,20.899704,-0.10367256,0.03630285,0},
{4,242,-1.0779497,-9.015686,20.88606,-0.10370746,0.036256307,0},
{4,244,-1.077295,-9.0167817,20.872415,-0.10374237,0.036209765,0},
{4,246,-1.0766403,-9.0178774,20.858771,-0.10377728,0.036163223,0},
{4,248,-1.0759856,-9.0189731,20.845127,-0.10381218,0.036116681,0},
{4,250,-1.0753309,-9.0200688,20.831482,-0.10384709,0.036070139,0},
{4,252,-1.0746762,-9.0211645,20.817838,-0.103882,0.036023597,0},
{4,254,-1.0740215,-9.0222602,20.804194,-0.1039169,0.035977055,0},
{4,256,-1.0733668,-9.0233559,20.790549,-0.10395181,0.035930512,0},
{4,258,-1.0727121,-9.0244516,20.776905,-0.10398672,0.03588397,0},
{4,260,-1.0720574,-9.0255473,20.763261,-0.10402162,0.035837428,0},
{4,262,-1.0714028,-9.0266431,20.749616,-0.10405653,0.035790886,0},
{4,264,-1.0707481,-9.0277388,20.735972,-0.10409144,0.035744344,0},
{4,266,-1.0700934,-9.0288345,20.722327,-0.10412634,0.035697802,0},
{4,268,-1.0694387,-9.0299302,20.708683,-0.10416125,0.035651259,0},
{4,270,-1.068784,-9.0310259,20.695039,-0.10419616,0.035604717,0},
{4,272,-1.0681293,-9.0321216,20.681394,-0.10423106,0.035558175,0},
{4,274,-1.0674746,-9.0332173,20.66775,-0.10426597,0.035511633,0},
{4,276,-1.0668199,-9.034313,20.654106,-0.10430088,0.035465091,0},
{4,278,-1.0661652,-9.0354087,20.640461,-0.10433578,0.035418549,0},
{4,280,-1.0655106,-9.0365044,20.626817,-0.10437069,0.035372006,0},
{4,282,-1.0648559,-9.0376001,20.613173,-0.1044056,0.035325464,0},
{4,284,-1.0642012,-9.0386958,20.599528,-0.1044405,0.035278922,0},
{4,286,-1.0635465,-9.0397916,20.585884,-0.10447541,0.03523238,0},
{4,288,-1.0628918,-9.0408873,20.57224,-0.10451032,0.035185838,0},
{4,290,-1.0622371,-9.041983,20.558595,-0.10454522,0.035139296,0},
{4,292,-1.0615824,-9.0430787,20.544951,-0.10458013,0.035092753,0},
{4,294,-1.0609277,-9.0441744,20.531307,-0.10461504,0.035046211,0},
{4,296,-1.060273,-9.0452701,20.517662,-0.10464994,0.034999669,0},
{4,298,-1.0596183,-9.0463658,20.504018,-0.10468485,0.034953127,0},
{4,300,-1.0589637,-9.0474615,20.490374,-0.10471976,0.034906585,0},
{4,302,1.4653071,-10.642168,7.5692191,-0.11383092,-0.032241993,0},
{4,304,5.6106448,-12.846498,-5.2337608,-0.1229421,-0.099390686,0},
{4,306,12.226056,-15.355168,-17.696267,-0.13205328,-0.16653938,0},
{4,308,19.586628,-17.659674,-30.064558,-0.14116447,-0.23368806,0},
{4,310,30.037424,-20.552553,-41.449599,-0.15027566,-0.30083683,0},
{4,312,40.48822,-23.445433,-52.834641,-0.15938686,-0.36798561,0},
{4,314,54.1527,-27.398757,-62.911509,-0.16849801,-0.43513417,0},
{4,316,68.062012,-31.188247,-72.25899,-0.17760918,-0.5022828,0},
{4,318,82.216156,-34.813903,-80.877083,-0.18672036,-0.56943148,0},
{4,320,96.3703,-38.439558,-89.495176,-0.19583154,-0.63658017,0},
{4,322,110.52444,-42.065214,-98.113269,-0.20494273,-0.70372885,0},
{4,324,124.67859,-45.690869,-106.73136,-0.21405391,-0.77087754,0},
{4,326,138.83273,-49.316525,-115.34945,-0.22316509,-0.83802623,0},
{4,328,145.94571,-51.151696,-119.67337,-0.22774678,-0.87174789,0},
{4,330,146.01752,-51.196381,-119.70309,-0.22779899,-0.87204253,0},
{4,332,146.08933,-51.241067,-119.73282,-0.22785121,-0.87233717,0},
{4,334,146.16113,-51.285753,-119.76255,-0.22790342,-0.87263181,0},
{4,336,146.23294,-51.330439,-119.79228,-0.22795563,-0.87292645,0},
{4,338,146.30475,-51.375125,-119.82201,-0.22800784,-0.87322109,0},
{4,340,146.37656,-51.419811,-119.85174,-0.22806005,-0.87351573,0},
{4,342,146.44837,-51.464497,-119.88147,-0.22811226,-0.87381038,0},
{4,344,146.52018,-51.509183,-119.9112,-0.22816447,-0.87410502,0},
{4,346,146.59199,-51.553868,-119.94093,-0.22821669,-0.87439966,0},
{4,348,146.66379,-51.598554,-119.97066,-0.2282689,-0.8746943,0},
{4,350,146.7356,-51.64324,-120.00039,-0.22832111,-0.87498894,0},
{4,352,146.80741,-51.687926,-120.03012,-0.22837332,-0.87528358,0},
{4,354,146.87922,-51.732612,-120.05984,-0.22842553,-0.87557822,0},
{4,356,146.95103,-51.777298,-120.08957,-0.22847774,-0.87587286,0},
{4,358,147.02284,-51.821984,-120.1193,-0.22852995,-0.8761675,0},
{4,360,147.09464,-51.86667,-120.14903,-0.22858216,-0.87646214,0},
{4,362,147.16645,-51.911356,-120.17876,-0.22863438,-0.87675678,0},
{4,364,147.23826,-51.956041,-120.20849,-0.22868659,-0.87705143,0},
{4,366,147.31007,-52.000727,-120.23822,-0.2287388,-0.87734607,0},
{4,368,147.38188,-52.045413,-120.26795,-0.22879101,-0.87764071,0},
{4,370,147.45369,-52.090099,-120.29768,-0.22884322,-0.87793535,0},
{4,372,147.5255,-52.134785,-120.32741,-0.22889543,-0.87822999,0},
{4,374,147.5973,-52.179471,-120.35714,-0.22894764,-0.87852463,0},
{4,376,147.66911,-52.224157,-120.38687,-0.22899986,-0.87881927,0},
{4,378,147.74092,-52.268843,-120.4166,-0.22905207,-0.87911391,0},
{4,380,147.81273,-52.313529,-120.44632,-0.22910428,-0.87940855,0},
{4,382,147.88454,-52.358214,-120.47605,-0.22915649,-0.87970319,0},
{4,384,147.95635,-52.4029,-120.50578,-0.2292087,-0.87999784,0},
{4,386,148.02815,-52.447586,-120.53551,-0.22926091,-0.88029248,0},
{4,388,148.09996,-52.492272,-120.56524,-0.22931312,-0.88058712,0},
{4,390,148.17177,-52.536958,-120.59497,-0.22936533,-0.88088176,0},
{4,392,148.24358,-52.581644,-120.6247,-0.22941755,-0.8811764,0},
{4,394,148.31539,-52.62633,-120.65443,-0.22946976,-0.88147104,0},
{4,396,148.3872,-52.671016,-120.68416,-0.22952197,-0.88176568,0},
{4,398,148.45901,-52.715702,-120.71389,-0.22957418,-0.88206032,0},
{4,400,148.53081,-52.760387,-120.74362,-0.22962639,-0.88235496,0},
{4,402,148.60262,-52.805073,-120.77335,-0.2296786,-0.8826496,0},
{4,404,148.67443,-52.849759,-120.80308,-0.22973081,-0.88294424,0},
{4,406,148.74624,-52.894445,-120.8328,-0.22978303,-0.88323889,0},
{4,408,148.81805,-52.939131,-120.86253,-0.22983524,-0.88353353,0},
{4,410,148.88986,-52.983817,-120.89226,-0.22988745,-0.88382817,0},
{4,412,148.96166,-53.028503,-120.92199,-0.22993966,-0.88412281,0},
{4,414,149.03347,-53.073189,-120.95172,-0.22999187,-0.88441745,0},
{4,416,149.10528,-53.117875,-120.98145,-0.23004408,-0.88471209,0},
{4,418,149.17709,-53.16256,-121.01118,-0.23009629,-0.88500673,0},
{4,420,149.2489,-53.207246,-121.04091,-0.2301485,-0.88530137,0},
{4,422,149.32071,-53.251932,-121.07064,-0.23020072,-0.88559601,0},
{4,424,149.39252,-53.296618,-121.10037,-0.23025293,-0.88589065,0},
{4,426,149.46432,-53.341304,-121.1301,-0.23030514,-0.8861853,0},
{4,428,149.53613,-53.38599,-121.15983,-0.23035735,-0.88647994,0},
{4,430,2.4822795,-17.14389,-31.864782,-0.11519173,-3.0717795,0},
{4,432,2.5058779,-17.087666,-32.23706,-0.11414453,-3.0679398,0},
{4,434,2.5294763,-17.031442,-32.609339,-0.11309733,-3.0641001,0},
{4,436,2.5530747,-16.975217,-32.981617,-0.11205014,-3.0602603,0},
{4,438,2.576673,-16.918993,-33.353895,-0.11100294,-3.0564206,0},
{4,440,2.6002714,-16.862769,-33.726173,-0.10995574,-3.0525809,0},
{4,442,2.6238698,-16.806544,-34.098451,-0.10890854,-3.0487412,0},
{4,444,2.6474681,-16.75032,-34.470729,-0.10786135,-3.0449015,0},
{4,446,2.6710665,-16.694096,-34.843007,-0.10681415,-3.0410617,0},
{4,448,2.6946649,-16.637871,-35.215285,-0.10576695,-3.037222,0},
{4,450,2.7182633,-16.581647,-35.587564,-0.10471975,-3.0333823,0},
{4,452,2.7418616,-16.525423,-35.959842,-0.10367256,-3.0295426,0},
{4,454,2.76546,-16.469198,-36.33212,-0.10262536,-3.0257029,0},
{4,456,2.7890584,-16.412974,-36.704398,-0.10157816,-3.0218631,0},
{4,458,2.8126568,-16.35675,-37.076676,-0.10053096,-3.0180234,0},
{4,460,2.8362551,-16.300525,-37.448954,-0.099483768,-3.0141837,0},
{4,462,2.8598535,-16.244301,-37.821232,-0.09843657,-3.010344,0},
{4,464,2.8834519,-16.188076,-38.19351,-0.097389373,-3.0065043,0},
{4,466,2.9070503,-16.131852,-38.565788,-0.096342175,-3.0026645,0},
{4,468,2.9306486,-16.075628,-38.938067,-0.095294978,-2.9988248,0},
{4,470,2.954247,-16.019403,-39.310345,-0.094247781,-2.9949851,0},
{4,472,2.9583641,-16.008893,-39.34715,-0.09364071,-2.9941757,0},
{4,474,2.9624812,-15.998382,-39.383955,-0.093033638,-2.9933662,0},
{4,476,2.9665983,-15.987871,-39.420761,-0.092426567,-2.9925568,0},
{4,478,2.9707155,-15.97736,-39.457566,-0.091819496,-2.9917474,0},
{4,480,2.9748326,-15.966849,-39.494371,-0.091212425,-2.9909379,0},
{4,482,2.9789497,-15.956339,-39.531177,-0.090605354,-2.9901285,0},
{4,484,2.9830668,-15.945828,-39.567982,-0.089998283,-2.9893191,0},
{4,486,2.9871839,-15.935317,-39.604787,-0.089391212,-2.9885096,0},
{4,488,2.991301,-15.924806,-39.641592,-0.08878414,-2.9877002,0},
{4,490,2.9954182,-15.914295,-39.678398,-0.088177069,-2.9868908,0},
{4,492,2.9995353,-15.903784,-39.715203,-0.087569998,-2.9860813,0},
{4,494,3.0036524,-15.893274,-39.752008,-0.086962927,-2.9852719,0},
{4,496,3.0077695,-15.882763,-39.788814,-0.086355856,-2.9844625,0},
{4,498,3.0118866,-15.872252,-39.825619,-0.085748785,-2.983653,0},
{4,500,3.0160037,-15.861741,-39.862424,-0.085141714,-2.9828436,0},
{4,502,3.0201208,-15.85123,-39.89923,-0.084534642,-2.9820342,0},
{4,504,3.024238,-15.84072,-39.936035,-0.083927571,-2.9812247,0},
{4,506,3.0283551,-15.830209,-39.97284,-0.0833205,-2.9804153,0},
{4,508,3.0324722,-15.819698,-40.009645,-0.082713429,-2.9796058,0},
{4,510,3.0365893,-15.809187,-40.046451,-0.082106358,-2.9787964,0},
{4,512,3.0407064,-15.798676,-40.083256,-0.081499287,-2.977987,0},
{4,514,3.0448235,-15.788165,-40.120061,-0.080892215,-2.9771775,0},
{4,516,3.0489407,-15.777655,-40.156867,-0.080285144,-2.9763681,0},
{4,518,3.0530578,-15.767144,-40.193672,-0.079678073,-2.9755587,0},
{4,520,3.0571749,-15.756633,-40.230477,-0.079071002,-2.9747492,0},
{4,522,3.061292,-15.746122,-40.267283,-0.078463931,-2.9739398,0},
{4,524,3.0654091,-15.735611,-40.304088,-0.07785686,-2.9731304,0},
{4,526,3.0695262,-15.725101,-40.340893,-0.077249789,-2.9723209,0},
{4,528,3.0736434,-15.71459,-40.377699,-0.076642717,-2.9715115,0},
{4,530,3.0777605,-15.704079,-40.414504,-0.076035646,-2.9707021,0},
{4,532,3.0818776,-15.693568,-40.451309,-0.075428575,-2.9698926,0},
{4,534,3.0859947,-15.683057,-40.488114,-0.074821504,-2.9690832,0},
{4,536,3.0901118,-15.672546,-40.52492,-0.074214433,-2.9682738,0},
{4,538,3.0942289,-15.662036,-40.561725,-0.073607362,-2.9674643,0},
{4,540,3.4729212,-15.664904,-40.573681,-0.073303826,-2.9371397,0},
{4,542,4.2261887,-15.68115,-40.560787,-0.073303826,-2.8772999,0},
{4,544,4.9794562,-15.697397,-40.547894,-0.073303826,-2.8174601,0},
{4,546,5.7327237,-15.713643,-40.535,-0.073303826,-2.7576203,0},
{4,548,6.6006981,-15.305928,-41.225541,-0.049846601,-2.6693765,0},
{4,550,7.4686725,-14.898212,-41.916082,-0.026389377,-2.5811326,0},
{4,552,8.3366468,-14.490497,-42.606623,-0.0029321522,-2.4928887,0},
{4,554,9.2046212,-14.082781,-43.297164,0.020525073,-2.4046449,0},
{4,556,10.072596,-13.675066,-43.987705,0.043982297,-2.316401,0},
{4,558,11.091802,-13.257102,-44.598776,0.067439523,-2.2281572,0},
{4,560,12.111008,-12.839139,-45.209846,0.090896748,-2.1399133,0},
{4,562,13.130214,-12.421175,-45.820917,0.11435397,-2.0516695,0},
{4,564,14.14942,-12.003212,-46.431988,0.1378112,-1.9634256,0},
{4,566,15.256474,-11.486569,-47.290954,0.16126842,-1.8751818,0},
{4,568,16.363529,-10.969927,-48.14992,0.18472565,-1.7869379,0},
{4,570,17.470584,-10.453284,-49.008887,0.20818287,-1.6986941,0},
{4,572,17.930053,-10.432447,-49.309401,0.20662013,-1.6551092,0},
{4,574,17.741938,-10.907415,-49.051464,0.18003743,-1.6561832,0},
{4,576,17.553823,-11.382384,-48.793527,0.15345472,-1.6572573,0},
{4,578,17.365708,-11.857352,-48.53559,0.12687201,-1.6583313,0},
{4,580,17.177593,-12.332321,-48.277653,0.1002893,-1.6594054,0},
{4,582,16.989477,-12.80729,-48.019716,0.073706598,-1.6604794,0},
{4,584,16.801362,-13.282258,-47.761779,0.047123891,-1.6615535,0},
{4,586,16.613247,-13.757227,-47.503842,0.020541184,-1.6626275,0},
{4,588,16.425132,-14.232195,-47.245905,-0.0060415229,-1.6637016,0},
{4,590,16.237017,-14.707164,-46.987968,-0.03262423,-1.6647756,0},
{4,592,15.985491,-15.090146,-46.943259,-0.059206939,-1.6658497,0},
{4,594,15.733966,-15.473127,-46.89855,-0.085789649,-1.6669237,0},
{4,596,15.482441,-15.856109,-46.85384,-0.11237236,-1.6679977,0},
{4,598,15.356678,-16.0476,-46.831486,-0.12566371,-1.6685348,0},
{4,600,15.356678,-16.0476,-46.831486,-0.12566371,-1.6685348,0},
{4,602,15.356678,-16.0476,-46.831486,-0.12566371,-1.6685348,0},
{4,604,15.356678,-16.0476,-46.831486,-0.12566371,-1.6685348,0},
{4,606,15.356678,-16.0476,-46.831486,-0.12566371,-1.6685348,0},
{4,608,15.356678,-16.0476,-46.831486,-0.12566371,-1.6685348,0},
{4,610,15.356678,-16.0476,-46.831486,-0.12566371,-1.6685348,0},
{4,612,15.356678,-16.0476,-46.831486,-0.12566371,-1.6685348,0},
{4,614,15.356678,-16.0476,-46.831486,-0.12566371,-1.6685348,0},
{4,616,15.356678,-16.0476,-46.831486,-0.12566371,-1.6685348,0},
{4,618,15.356678,-16.0476,-46.831486,-0.12566371,-1.6685348,0},
{4,620,15.356678,-16.0476,-46.831486,-0.12566371,-1.6685348,0},
{4,622,15.356678,-16.0476,-46.831486,-0.12566371,-1.6685348,0},
{4,624,15.356678,-16.0476,-46.831486,-0.12566371,-1.6685348,0},
{4,626,15.356678,-16.0476,-46.831486,-0.12566371,-1.6685348,0},
{4,628,15.356678,-16.0476,-46.831486,-0.12566371,-1.6685348,0},
{4,630,15.356678,-16.0476,-46.831486,-0.12566371,-1.6685348,0},
{4,632,15.356678,-16.0476,-46.831486,-0.12566371,-1.6685348,0},
{4,634,15.356678,-16.0476,-46.831486,-0.12566371,-1.6685348,0},
{4,636,15.356678,-16.0476,-46.831486,-0.12566371,-1.6685348,0},
{4,638,15.356678,-16.0476,-46.831486,-0.12566371,-1.6685348,0},
{5,0,-1.6139852,-6.8743424,52.171162,-0.052359879,0.06981317,-2.1736993e-19},
{5,2,-1.6231874,-6.9294723,52.463532,-0.051385742,0.069488457,-2.072597e-19},
{5,4,-1.6323897,-6.9846022,52.755902,-0.050411605,0.069163745,-1.9714947e-19},
{5,6,-1.6415919,-7.0397321,53.048271,-0.049437467,0.068839033,-1.8703925e-19},
{5,8,-1.6507941,-7.094862,53.340641,-0.04846333,0.068514321,-1.7692902e-19},
{5,10,-1.6599964,-7.1499919,53.633011,-0.047489193,0.068189608,-1.6681879e-19},
{5,12,-1.6691986,-7.2051218,53.925381,-0.046515056,0.067864896,-1.5670856e-19},
{5,14,-1.6784008,-7.2602517,54.217751,-0.045540918,0.067540184,-1.4659833e-19},
{5,16,-1.6876031,-7.3153816,54.510121,-0.044566781,0.067215472,-1.364881e-19},
{5,18,-1.6968053,-7.3705115,54.802491,-0.043592644,0.066890759,-1.2637787e-19},
{5,20,-1.7060075,-7.4256414,55.094861,-0.042618507,0.066566047,-1.1626764e-19},
{5,22,-1.7152098,-7.4807713,55.387231,-0.041644369,0.066241335,-1.0615741e-19},
{5,24,-1.724412,-7.5359012,55.679601,-0.040670232,0.065916623,-9.604718e-20},
{5,26,-1.7336143,-7.5910311,55.971971,-0.039696095,0.06559191,-8.593695e-20},
{5,28,-1.7428165,-7.646161,56.264341,-0.038721958,0.065267198,-7.5826721e-20},
{5,30,-1.7520187,-7.7012909,56.556711,-0.03774782,0.064942486,-6.5716492e-20},
{5,32,-1.761221,-7.7564207,56.849081,-0.036773683,0.064617774,-5.5606262e-20},
{5,34,-1.7704232,-7.8115506,57.14145,-0.035799546,0.064293061,-4.5496033e-20},
{5,36,-1.7796254,-7.8666805,57.43382,-0.034825409,0.063968349,-3.5385803e-20},
{5,38,-1.7888277,-7.9218104,57.72619,-0.033851271,0.063643637,-2.5275574e-20},
{5,40,-1.7980299,-7.9769403,58.01856,-0.032877134,0.063318925,-1.5165344e-20},
{5,42,-1.8072321,-8.0320702,58.31093,-0.031902997,0.062994212,-5.0551147e-21},
{5,44,-1.8177129,-8.0692233,58.50467,-0.031490319,0.062946304,0},
{5,46,-1.8294722,-8.0883995,58.599779,-0.031639101,0.063175198,0},
{5,48,-1.8412315,-8.1075757,58.694888,-0.031787883,0.063404093,0},
{5,50,-1.8529908,-8.126752,58.789997,-0.031936666,0.063632988,0},
{5,52,-1.8647501,-8.1459282,58.885106,-0.032085448,0.063861883,0},
{5,54,-1.8765094,-8.1651044,58.980215,-0.03223423,0.064090777,0},
{5,56,-1.8882687,-8.1842806,59.075324,-0.032383012,0.064319672,0},
{5,58,-1.900028,-8.2034569,59.170433,-0.032531794,0.064548567,0},
{5,60,-0.090714296,-8.6388871,60.342831,-0.055335522,-0.14202975,0},
{5,62,1.7185994,-9.0743173,61.515228,-0.078139249,-0.34860807,0},
{5,64,3.5279131,-9.5097475,62.687626,-0.10094298,-0.55518639,0},
{5,66,5.3078284,-9.9931183,64.097794,-0.12411866,-0.76119244,0},
{5,68,5.435339,-10.016585,63.97234,-0.12417696,-0.7617107,0},
{5,70,5.2883412,-9.9904089,64.134477,-0.12423527,-0.76222895,0},
{5,72,5.3344957,-9.9991592,64.094589,-0.12429357,-0.76274721,0},
{5,74,5.5738025,-10.042836,63.852676,-0.12435187,-0.76326549,0},
{5,76,5.4012491,-10.012045,64.041,-0.12441018,-0.76378373,0},
{5,78,5.3587701,-10.004771,64.093641,-0.12446848,-0.76430198,0},
{5,80,5.4463654,-10.021012,64.010597,-0.12452678,-0.76482022,0},
{5,82,5.3629955,-10.006349,64.105568,-0.12458509,-0.76533846,0},
{5,84,5.3737758,-10.008703,64.102664,-0.12464339,-0.76585672,0},
{5,86,5.4787064,-10.028075,64.001884,-0.12470169,-0.76637501,0},
{5,88,5.3763755,-10.009987,64.116249,-0.12476,-0.76689325,0},
{5,90,5.3782086,-10.010724,64.122655,-0.1248183,-0.76741149,0},
{5,92,5.4842057,-10.030285,64.021103,-0.12487661,-0.76792973,0},
{5,94,5.4134647,-10.017909,64.102473,-0.12493491,-0.76844802,0},
{5,96,5.4050078,-10.016787,64.119481,-0.12499322,-0.76896628,0},
{5,98,5.4588351,-10.026918,64.072128,-0.12505151,-0.76948452,0},
{5,100,5.3566486,-10.008864,64.185679,-0.12510982,-0.77000276,0},
{5,102,5.3618662,-10.010212,64.188604,-0.12516812,-0.77052102,0},
{5,104,5.4744878,-10.030963,64.080902,-0.12522642,-0.77103931,0},
{5,106,5.3362346,-10.006398,64.231176,-0.12528473,-0.77155755,0},
{5,108,5.3296863,-10.005621,64.246195,-0.12534303,-0.77207579,0},
{5,110,5.454843,-10.028632,64.125961,-0.12540133,-0.77259403,0},
{5,112,5.3661618,-10.013024,64.224981,-0.12545964,-0.77311228,0},
{5,114,5.339266,-10.008574,64.26071,-0.12551794,-0.77363053,0},
{5,116,5.3741555,-10.015282,64.23315,-0.12557625,-0.77414879,0},
{5,118,5.4090451,-10.021989,64.205591,-0.12563456,-0.77466705,0},
{5,120,-1.6043059,-7.9902062,62.164188,0.026326196,0.013182598,0},
{5,122,-1.6036834,-8.0011188,62.142457,0.026383065,0.012879299,0},
{5,124,-1.603061,-8.0120314,62.120726,0.026439933,0.012576001,0},
{5,126,-1.6024385,-8.0229439,62.098995,0.026496802,0.012272702,0},
{5,128,-1.6018161,-8.0338565,62.077264,0.02655367,0.011969403,0},
{5,130,-1.6011937,-8.044769,62.055533,0.026610539,0.011666105,0},
{5,132,-1.6005712,-8.0556816,62.033802,0.026667407,0.011362806,0},
{5,134,-1.5999488,-8.0665941,62.012071,0.026724276,0.011059507,0},
{5,136,-1.5993263,-8.0775067,61.99034,0.026781144,0.010756209,0},
{5,138,-1.5987039,-8.0884192,61.968609,0.026838013,0.01045291,0},
{5,140,-1.5980814,-8.0993318,61.946879,0.026894881,0.010149611,0},
{5,142,-1.597459,-8.1102443,61.925148,0.02695175,0.0098463127,0},
{5,144,-1.5968366,-8.1211569,61.903417,0.027008618,0.009543014,0},
{5,146,-1.5962141,-8.1320694,61.881686,0.027065487,0.0092397153,0},
{5,148,-1.5955917,-8.142982,61.859955,0.027122355,0.0089364166,0},
{5,150,-1.5949692,-8.1538946,61.838224,0.027179224,0.0086331179,0},
{5,152,-1.5943468,-8.1648071,61.816493,0.027236092,0.0083298192,0},
{5,154,-1.5937244,-8.1757197,61.794762,0.027292961,0.0080265206,0},
{5,156,-1.5931019,-8.1866322,61.773031,0.027349829,0.0077232219,0},
{5,158,-1.5924795,-8.1975448,61.7513,0.027406698,0.0074199232,0},
{5,160,-1.591857,-8.2084573,61.729569,0.027463567,0.0071166245,0},
{5,162,-1.5912346,-8.2193699,61.707838,0.027520435,0.0068133258,0},
{5,164,-1.5906121,-8.2302824,61.686107,0.027577304,0.0065100272,0},
{5,166,-1.5899897,-8.241195,61.664376,0.027634172,0.0062067285,0},
{5,168,-1.5893673,-8.2521075,61.642645,0.027691041,0.0059034298,0},
{5,170,-1.5887448,-8.2630201,61.620914,0.027747909,0.0056001311,0},
{5,172,-1.5881224,-8.2739327,61.599183,0.027804778,0.0052968324,0},
{5,174,-1.5874999,-8.2848452,61.577452,0.027861646,0.0049935337,0},
{5,176,-1.5868775,-8.2957578,61.555721,0.027918515,0.0046902351,0},
{5,178,-1.5862551,-8.3066703,61.53399,0.027975383,0.0043869364,0},
{5,180,-1.5856326,-8.3175829,61.512259,0.028032252,0.0040836377,0},
{5,182,-1.5850102,-8.3284954,61.490528,0.02808912,0.003780339,0},
{5,184,-1.5843877,-8.339408,61.468797,0.028145989,0.0034770403,0},
{5,186,-1.5837653,-8.3503205,61.447066,0.028202857,0.0031737416,0},
{5,188,-1.5831428,-8.3612331,61.425335,0.028259726,0.002870443,0},
{5,190,-1.5825204,-8.3721456,61.403604,0.028316594,0.0025671443,0},
{5,192,-1.581898,-8.3830582,61.381873,0.028373463,0.0022638456,0},
{5,194,-1.5812755,-8.3939707,61.360142,0.028430331,0.0019605469,0},
{5,196,-1.5806531,-8.4048833,61.338411,0.0284872,0.0016572482,0},
{5,198,-1.5800306,-8.4157959,61.31668,0.028544068,0.0013539496,0},
{5,200,-1.5794082,-8.4267084,61.294949,0.028600937,0.0010506509,0},
{5,202,-1.5787858,-8.437621,61.273218,0.028657805,0.00074735219,0},
{5,204,-1.5781633,-8.4485335,61.251487,0.028714674,0.00044405351,0},
{5,206,-1.5775409,-8.4594461,61.229756,0.028771542,0.00014075482,0},
{5,208,-1.5769184,-8.4703586,61.208025,0.028828411,-0.00016254386,0},
{5,210,-1.576296,-8.4812712,61.186294,0.028885279,-0.00046584254,0},
{5,212,-1.5756735,-8.4921837,61.164563,0.028942148,-0.00076914122,0},
{5,214,-1.5750511,-8.5030963,61.142832,0.028999016,-0.0010724399,0},
{5,216,-1.5744287,-8.5140088,61.121101,0.029055885,-0.0013757386,0},
{5,218,-1.5738062,-8.5249214,61.09937,0.029112753,-0.0016790373,0},
{5,220,-1.5731838,-8.535834,61.077639,0.029169622,-0.001982336,0},
{5,222,-1.5725613,-8.5467465,61.055908,0.02922649,-0.0022856346,0},
{5,224,-1.5719389,-8.5576591,61.034177,0.029283359,-0.0025889333,0},
{5,226,-1.5713165,-8.5685716,61.012446,0.029340227,-0.002892232,0},
{5,228,-1.570694,-8.5794842,60.990715,0.029397096,-0.0031955307,0},
{5,230,-1.5700716,-8.5903967,60.968984,0.029453964,-0.0034988294,0},
{5,232,-1.5694491,-8.6013093,60.947253,0.029510833,-0.003802128,0},
{5,234,-1.5688267,-8.6122218,60.925522,0.029567701,-0.0041054267,0},
{5,236,-1.5682042,-8.6231344,60.903791,0.02962457,-0.0044087254,0},
{5,238,-1.5675818,-8.6340469,60.88206,0.029681439,-0.0047120241,0},
{5,240,-1.5669594,-8.6449595,60.860329,0.029738307,-0.0050153228,0},
{5,242,-1.5663369,-8.655872,60.838598,0.029795176,-0.0053186215,0},
{5,244,-1.5657145,-8.6667846,60.816867,0.029852044,-0.0056219201,0},
{5,246,-1.565092,-8.6776972,60.795136,0.029908913,-0.0059252188,0},
{5,248,-1.5644696,-8.6886097,60.773405,0.029965781,-0.0062285175,0},
{5,250,-1.5638472,-8.6995223,60.751674,0.03002265,-0.0065318162,0},
{5,252,-1.5632247,-8.7104348,60.729943,0.030079518,-0.0068351149,0},
{5,254,-1.5626023,-8.7213474,60.708212,0.030136387,-0.0071384136,0},
{5,256,-1.5619798,-8.7322599,60.686481,0.030193255,-0.0074417122,0},
{5,258,-1.5613574,-8.7431725,60.66475,0.030250124,-0.0077450109,0},
{5,260,-1.5607349,-8.754085,60.643019,0.030306992,-0.0080483096,0},
{5,262,-1.5601125,-8.7649976,60.621288,0.030363861,-0.0083516083,0},
{5,264,-1.5594901,-8.7759101,60.599557,0.030420729,-0.008654907,0},
{5,266,-1.5588676,-8.7868227,60.577826,0.030477598,-0.0089582056,0},
{5,268,-1.5582452,-8.7977353,60.556095,0.030534466,-0.0092615043,0},
{5,270,-1.5576227,-8.8086478,60.534364,0.030591335,-0.009564803,0},
{5,272,-1.5570003,-8.8195604,60.512633,0.030648203,-0.0098681017,0},
{5,274,-1.5563779,-8.8304729,60.490902,0.030705072,-0.0101714,0},
{5,276,-1.5557554,-8.8413855,60.469171,0.03076194,-0.010474699,0},
{5,278,-1.555133,-8.852298,60.44744,0.030818809,-0.010777998,0},
{5,280,-1.5545105,-8.8632106,60.425709,0.030875677,-0.011081296,0},
{5,282,-1.5538881,-8.8741231,60.403978,0.030932546,-0.011384595,0},
{5,284,-1.5532656,-8.8850357,60.382247,0.030989414,-0.011687894,0},
{5,286,-1.5526432,-8.8959482,60.360516,0.031046283,-0.011991192,0},
{5,288,-1.5520208,-8.9068608,60.338785,0.031103151,-0.012294491,0},
{5,290,-1.5513983,-8.9177734,60.317054,0.03116002,-0.01259779,0},
{5,292,-1.5507759,-8.9286859,60.295323,0.031216888,-0.012901089,0},
{5,294,-1.5501534,-8.9395985,60.273592,0.031273757,-0.013204387,0},
{5,296,-1.549531,-8.950511,60.251861,0.031330625,-0.013507686,0},
{5,298,-1.5489086,-8.9614236,60.23013,0.031387494,-0.013810985,0},
{5,300,29.606119,-120.02973,-136.85184,-0.75398225,-0.23736478,2.8556263e-17},
{5,302,30.319717,-120.80654,-136.47834,-0.75704148,-0.24348324,2.862907e-17},
{5,304,31.033316,-121.58335,-136.10484,-0.7601007,-0.2496017,2.8701877e-17},
{5,306,31.746914,-122.36015,-135.73134,-0.76315993,-0.25572016,2.8774684e-17},
{5,308,32.460512,-123.13696,-135.35784,-0.76621916,-0.26183862,2.8847491e-17},
{5,310,33.17411,-123.91377,-134.98434,-0.76927839,-0.26795707,2.8920297e-17},
{5,312,33.887709,-124.69058,-134.61084,-0.77233762,-0.27407553,2.8993104e-17},
{5,314,34.601307,-125.46738,-134.23734,-0.77539685,-0.28019399,2.9065911e-17},
{5,316,35.314905,-126.24419,-133.86384,-0.77845608,-0.28631245,2.9138718e-17},
{5,318,36.028503,-127.021,-133.49034,-0.78151531,-0.29243091,2.9211525e-17},
{5,320,36.742101,-127.7978,-133.11684,-0.78457454,-0.29854936,2.9284332e-17},
{5,322,37.4557,-128.57461,-132.74334,-0.78763377,-0.30466782,2.9357139e-17},
{5,324,38.169298,-129.35142,-132.36984,-0.790693,-0.31078628,2.9429945e-17},
{5,326,38.882896,-130.12823,-131.99634,-0.79375222,-0.31690474,2.9502752e-17},
{5,328,39.596494,-130.90503,-131.62284,-0.79681145,-0.3230232,2.9575559e-17},
{5,330,40.310093,-131.68184,-131.24934,-0.79987068,-0.32914165,2.9648366e-17},
{5,332,41.023691,-132.45865,-130.87584,-0.80292991,-0.33526011,2.9721173e-17},
{5,334,41.737289,-133.23546,-130.50234,-0.80598914,-0.34137857,2.979398e-17},
{5,336,42.450887,-134.01226,-130.12884,-0.80904837,-0.34749703,2.9866786e-17},
{5,338,43.164486,-134.78907,-129.75534,-0.8121076,-0.35361549,2.9939593e-17},
{5,340,43.878084,-135.56588,-129.38184,-0.81516683,-0.35973394,3.00124e-17},
{5,342,44.591682,-136.34268,-129.00834,-0.81822606,-0.3658524,3.0085207e-17},
{5,344,45.30528,-137.11949,-128.63484,-0.82128529,-0.37197086,3.0158014e-17},
{5,346,46.018878,-137.8963,-128.26134,-0.82434452,-0.37808932,3.0230821e-17},
{5,348,46.732477,-138.67311,-127.88784,-0.82740375,-0.38420778,3.0303627e-17},
{5,350,47.446075,-139.44991,-127.51434,-0.83046297,-0.39032623,3.0376434e-17},
{5,352,48.159673,-140.22672,-127.14084,-0.8335222,-0.39644469,3.0449241e-17},
{5,354,48.873271,-141.00353,-126.76734,-0.83658143,-0.40256315,3.0522048e-17},
{5,356,49.58687,-141.78034,-126.39384,-0.83964066,-0.40868161,3.0594855e-17},
{5,358,50.300468,-142.55714,-126.02034,-0.84269989,-0.41480007,3.0667662e-17},
{5,360,51.014066,-143.33395,-125.64684,-0.84575912,-0.42091852,3.0740468e-17},
{5,362,51.727664,-144.11076,-125.27334,-0.84881835,-0.42703698,3.0813275e-17},
{5,364,52.441263,-144.88757,-124.89984,-0.85187758,-0.43315544,3.0886082e-17},
{5,366,53.154861,-145.66437,-124.52634,-0.85493681,-0.4392739,3.0958889e-17},
{5,368,53.868459,-146.44118,-124.15284,-0.85799604,-0.44539235,3.1031696e-17},
{5,370,54.582057,-147.21799,-123.77934,-0.86105527,-0.45151081,3.1104503e-17},
{5,372,55.295655,-147.99479,-123.40584,-0.8641145,-0.45762927,3.1177309e-17},
{5,374,56.009254,-148.7716,-123.03234,-0.86717372,-0.46374773,3.1250116e-17},
{5,376,56.722852,-149.54841,-122.65884,-0.87023295,-0.46986619,3.1322923e-17},
{5,378,57.43645,-150.32522,-122.28534,-0.87329218,-0.47598464,3.139573e-17},
{5,380,58.150048,-151.10202,-121.91184,-0.87635141,-0.4821031,3.1468537e-17},
{5,382,58.863647,-151.87883,-121.53834,-0.87941064,-0.48822156,3.1541344e-17},
{5,384,59.577245,-152.65564,-121.16484,-0.88246987,-0.49434002,3.1614151e-17},
{5,386,60.290843,-153.43245,-120.79134,-0.8855291,-0.50045848,3.1686957e-17},
{5,388,61.004441,-154.20925,-120.41784,-0.88858833,-0.50657693,3.1759764e-17},
{5,390,2.4551821,-7.447444,66.438042,0.21991149,-0.43284166,0},
{5,392,2.5041059,-7.4213721,66.332161,0.21991149,-0.43284166,0},
{5,394,2.4792488,-7.4346184,66.385956,0.21991149,-0.43284166,0},
{5,396,2.3806109,-7.4871827,66.599426,0.21991149,-0.43284166,0},
{5,398,2.3751298,-7.4901036,66.611288,0.21991149,-0.43284166,0},
{5,400,2.4628056,-7.443381,66.421541,0.21991149,-0.43284166,0},
{5,402,2.4998683,-7.4236302,66.341331,0.21991149,-0.43284166,0},
{5,404,2.4863179,-7.4308515,66.370659,0.21991149,-0.43284166,0},
{5,406,2.5162552,-7.4148979,66.305868,0.21991149,-0.43284166,0},
{5,408,2.5896801,-7.3757696,66.146959,0.21991149,-0.43284166,0},
{5,410,2.605321,-7.3674346,66.11311,0.21991149,-0.43284166,0},
{5,412,2.5631778,-7.3898929,66.204319,0.21991149,-0.43284166,0},
{5,414,2.5782529,-7.3818594,66.171694,0.21991149,-0.43284166,0},
{5,416,2.6505463,-7.3433341,66.015234,0.21991149,-0.43284166,0},
{5,418,2.6834692,-7.3255634,65.962824,0.21991149,-0.43284166,0},
{5,420,2.6770216,-7.3285475,66.014463,0.21991149,-0.43284166,0},
{5,422,2.6788269,-7.290743,66.009043,0.21991149,-0.43284166,0},
{5,424,2.6888851,-7.21215,65.946562,0.21991149,-0.43284166,0},
{5,426,2.6642331,-7.1913997,65.97967,0.21991149,-0.43284166,0},
{5,428,2.6048709,-7.2284921,66.108366,0.21991149,-0.43284166,0},
{5,430,2.6032169,-7.2348317,66.11217,0.21991149,-0.43284166,0},
{5,432,2.6592711,-7.2104184,65.991083,0.21991149,-0.43284166,0},
{5,434,2.7153254,-7.1860051,65.869995,0.21991149,-0.43284166,0},
{5,436,2.6935249,-7.2030807,65.917398,0.21991149,-0.43284166,0},
{5,438,2.6717245,-7.2201562,65.964801,0.21991149,-0.43284166,0},
{5,440,2.6685298,-7.2273168,65.971939,0.21991149,-0.43284166,0},
{5,442,2.6839408,-7.2245624,65.938812,0.21991149,-0.43284166,0},
{5,444,2.6993517,-7.221808,65.905685,0.21991149,-0.43284166,0},
{5,446,2.6893525,-7.2325948,65.92755,0.21991149,-0.43284166,0},
{5,448,2.6539431,-7.2569226,66.004405,0.21991149,-0.43284166,0},
{5,450,2.6185336,-7.2812505,66.081261,0.21991149,-0.43284166,0},
{5,452,2.6459534,-7.2720966,66.022144,0.21991149,-0.43284166,0},
{5,454,2.6733732,-7.2629428,65.963028,0.21991149,-0.43284166,0},
{5,456,2.6249696,-7.2941953,66.068008,0.21991149,-0.43284166,0},
{5,458,2.5765659,-7.3254478,66.172989,0.21991149,-0.43284166,0},
{5,460,2.5578016,-7.3409054,66.213823,0.21991149,-0.43284166,0},
{5,462,2.5686767,-7.3405682,66.190511,0.21991149,-0.43284166,0},
{5,464,2.5795517,-7.3402309,66.167198,0.21991149,-0.43284166,0},
{5,466,2.5423759,-7.3655003,66.247878,0.21991149,-0.43284166,0},
{5,468,2.5052,-7.3907696,66.328557,0.21991149,-0.43284166,0},
{5,470,2.5145938,-7.3912218,66.308452,0.21991149,-0.43284166,0},
{5,472,2.5705572,-7.366857,66.187563,0.21991149,-0.43284166,0},
{5,474,2.6265206,-7.3424921,66.066673,0.21991149,-0.43284166,0},
{5,476,2.5579852,-7.3844728,66.215221,0.21991149,-0.43284166,0},
{5,478,2.4894498,-7.4264536,66.363768,0.21991149,-0.43284166,0},
{5,480,9.0768719,-16.393318,-69.188652,-0.16755161,-2.1921334,0},
{5,482,9.2065325,-16.420289,-69.095821,-0.16755161,-2.1921334,0},
{5,484,9.3361931,-16.44726,-69.002991,-0.16755161,-2.1921334,0},
{5,486,9.2058514,-16.420147,-69.096307,-0.16755161,-2.1921334,0},
{5,488,9.0755096,-16.393035,-69.189624,-0.16755161,-2.1921334,0},
{5,490,9.0757563,-16.393086,-69.189447,-0.16755161,-2.1921334,0},
{5,492,9.2065914,-16.420301,-69.095778,-0.16755161,-2.1921334,0},
{5,494,9.2280285,-16.42476,-69.080429,-0.16755161,-2.1921334,0},
{5,496,9.1400677,-16.406463,-69.143402,-0.16755161,-2.1921334,0},
{5,498,9.0521069,-16.388166,-69.206375,-0.16755161,-2.1921334,0},
{5,500,9.217223,-16.469921,-69.096521,-0.16755161,-2.1921334,0},
{5,502,9.3823391,-16.551675,-68.986667,-0.16755161,-2.1921334,0},
{5,504,9.3675661,-16.57051,-69.001104,-0.16755161,-2.1921334,0},
{5,506,9.172904,-16.526425,-69.139833,-0.16755161,-2.1921334,0},
{5,508,9.1670458,-16.521616,-69.143394,-0.16755161,-2.1921334,0},
{5,510,9.3499916,-16.55608,-69.011787,-0.16755161,-2.1921334,0},
{5,512,9.3696094,-16.55657,-68.99711,-0.16755161,-2.1921334,0},
{5,514,9.2258992,-16.523085,-69.099363,-0.16755161,-2.1921334,0},
{5,516,9.3120861,-16.537421,-69.037025,-0.16755161,-2.1921334,0},
{5,518,9.62817,-16.59958,-68.810097,-0.16755161,-2.1921334,0},
{5,520,9.7288555,-16.616932,-68.737379,-0.16755161,-2.1921334,0},
{5,522,9.6141426,-16.589479,-68.818874,-0.16755161,-2.1921334,0},
{5,524,9.4994297,-16.562025,-68.900368,-0.16755161,-2.1921334,0},
{5,526,9.6256437,-16.584688,-68.809374,-0.16755161,-2.1921334,0},
{5,528,9.7518578,-16.607351,-68.718381,-0.16755161,-2.1921334,0},
{5,530,9.8780718,-16.630014,-68.627388,-0.16755161,-2.1921334,0},
{5,532,9.7493307,-16.599643,-68.718925,-0.16755161,-2.1921334,0},
{5,534,9.6205896,-16.569271,-68.810463,-0.16755161,-2.1921334,0},
{5,536,9.5970083,-16.560774,-68.826712,-0.16755161,-2.1921334,0},
{5,538,9.6785868,-16.574152,-68.767673,-0.16755161,-2.1921334,0},
{5,540,9.7601652,-16.58753,-68.708633,-0.16755161,-2.1921334,0},
{5,542,9.6579466,-16.562675,-68.781184,-0.16755161,-2.1921334,0},
{5,544,9.555728,-16.537821,-68.853734,-0.16755161,-2.1921334,0},
{5,546,9.4535093,-16.512966,-68.926285,-0.16755161,-2.1921334,0},
{5,548,9.5313658,-16.52557,-68.86991,-0.16755161,-2.1921334,0},
{5,550,9.6092222,-16.538174,-68.813535,-0.16755161,-2.1921334,0},
{5,552,9.5392784,-16.520033,-68.862976,-0.16755161,-2.1921334,0},
{5,554,9.3215343,-16.471148,-69.018234,-0.16755161,-2.1921334,0},
{5,556,9.1037903,-16.422262,-69.173492,-0.16755161,-2.1921334,0},
{5,558,9.1873028,-16.436042,-69.113071,-0.16755161,-2.1921334,0},
{5,560,9.2708153,-16.449823,-69.052649,-0.16755161,-2.1921334,0},
{5,562,9.1940171,-16.430256,-69.106997,-0.16755161,-2.1921334,0},
{5,564,8.9569082,-16.377342,-69.276115,-0.16755161,-2.1921334,0},
{5,566,9.2721701,-16.439329,-69.049782,-0.16755161,-2.1921334,0},
{5,568,9.1419713,-16.408655,-69.142362,-0.16755161,-2.1921334,0},
{5,570,88.345779,-26.268847,-127.36648,-0.16755161,-0.72605699,2.7837301e-17},
{5,572,89.09679,-26.460169,-128.21236,-0.16755161,-0.72605699,2.7837301e-17},
{5,574,89.8478,-26.651491,-129.05824,-0.16755161,-0.72605699,2.7837301e-17},
{5,576,90.054871,-26.704243,-129.29147,-0.16755161,-0.72605699,2.7837301e-17},
{5,578,89.718002,-26.618425,-128.91205,-0.16755161,-0.72605699,2.7837301e-17},
{5,580,89.7794,-26.634067,-128.9812,-0.16755161,-0.72605699,2.7837301e-17},
{5,582,90.239063,-26.751168,-129.49894,-0.16755161,-0.72605699,2.7837301e-17},
{5,584,90.219193,-26.746106,-129.47656,-0.16755161,-0.72605699,2.7837301e-17},
{5,586,89.719788,-26.61888,-128.91406,-0.16755161,-0.72605699,2.7837301e-17},
{5,588,89.620789,-26.59366,-128.80256,-0.16755161,-0.72605699,2.7837301e-17},
{5,590,89.922195,-26.670445,-129.14204,-0.16755161,-0.72605699,2.7837301e-17},
{5,592,89.904324,-26.665892,-129.12191,-0.16755161,-0.72605699,2.7837301e-17},
{5,594,89.567173,-26.580001,-128.74216,-0.16755161,-0.72605699,2.7837301e-17},
{5,596,89.549406,-26.575475,-128.72215,-0.16755161,-0.72605699,2.7837301e-17},
{5,598,89.851023,-26.652312,-129.06187,-0.16755161,-0.72605699,2.7837301e-17},
{5,600,89.911819,-26.6678,-129.13035,-0.16755161,-0.72605699,2.7837301e-17},
{5,602,89.731796,-26.621939,-128.92759,-0.16755161,-0.72605699,2.7837301e-17},
{5,604,89.870718,-26.65733,-129.08406,-0.16755161,-0.72605699,2.7837301e-17},
{5,606,90.328585,-26.773973,-129.59977,-0.16755161,-0.72605699,2.7837301e-17},
{5,608,90.462372,-26.808056,-129.75045,-0.16755161,-0.72605699,2.7837301e-17},
{5,610,90.272079,-26.759579,-129.53612,-0.16755161,-0.72605699,2.7837301e-17},
{5,612,90.291217,-26.764454,-129.55768,-0.16755161,-0.72605699,2.7837301e-17},
{5,614,90.519785,-26.822683,-129.81512,-0.16755161,-0.72605699,2.7837301e-17},
{5,616,90.748352,-26.880911,-130.07257,-0.16755161,-0.72605699,2.7837301e-17},
{5,618,90.499636,-26.817549,-129.79243,-0.16755161,-0.72605699,2.7837301e-17},
{5,620,90.250921,-26.754188,-129.5123,-0.16755161,-0.72605699,2.7837301e-17},
{5,622,90.002205,-26.690826,-129.23216,-0.16755161,-0.72605699,2.7837301e-17},
{5,624,90.28804,-26.827403,-129.5541,-0.16755161,-0.72605699,2.7837301e-17},
{5,626,90.573875,-26.96398,-129.87604,-0.16755161,-0.72605699,2.7837301e-17},
{5,628,90.019734,-26.578963,-129.32651,-0.16755161,-0.72605699,2.7837301e-17},
{5,630,89.465593,-26.193946,-128.77699,-0.16755161,-0.72605699,2.7837301e-17},
{5,632,89.339622,-26.044016,-128.67083,-0.16755161,-0.72605699,2.7837301e-17},
{5,634,89.641823,-26.129173,-129.00805,-0.16755161,-0.72605699,2.7837301e-17},
{5,636,89.527995,-26.108346,-128.87668,-0.16755161,-0.72605699,2.7837301e-17},
{5,638,88.99814,-25.981535,-128.27672,-0.16755161,-0.72605699,2.7837301e-17},
{5,640,88.468285,-25.854725,-127.67677,-0.16755161,-0.72605699,2.7837301e-17},
{5,642,88.591441,-25.89427,-127.81233,-0.16755161,-0.72605699,2.7837301e-17},
{5,644,88.714598,-25.933816,-127.94788,-0.16755161,-0.72605699,2.7837301e-17},
{5,646,88.646872,-25.924733,-127.86844,-0.16755161,-0.72605699,2.7837301e-17},
{5,648,88.388263,-25.867023,-127.574,-0.16755161,-0.72605699,2.7837301e-17},
{5,650,88.129654,-25.809313,-127.27956,-0.16755161,-0.72605699,2.7837301e-17},
{5,652,88.258948,-25.850422,-127.42202,-0.16755161,-0.72605699,2.7837301e-17},
{5,654,88.388242,-25.891532,-127.56449,-0.16755161,-0.72605699,2.7837301e-17},
{5,656,88.327055,-25.884116,-127.49241,-0.16755161,-0.72605699,2.7837301e-17},
{5,658,88.075389,-25.828174,-127.20579,-0.16755161,-0.72605699,2.7837301e-17},
{5,660,87.823723,-25.772232,-126.91917,-0.16755161,-0.72605699,2.7837301e-17},
{5,662,87.959914,-25.815099,-127.0694,-0.16755161,-0.72605699,2.7837301e-17},
{5,664,88.096104,-25.857965,-127.21964,-0.16755161,-0.72605699,2.7837301e-17},
{5,666,87.980376,-25.836654,-127.08613,-0.16755161,-0.72605699,2.7837301e-17},
{5,668,87.612727,-25.751166,-126.66887,-0.16755161,-0.72605699,2.7837301e-17},
{5,670,87.245079,-25.665678,-126.25162,-0.16755161,-0.72605699,2.7837301e-17},
{5,672,87.520457,-25.744002,-126.55862,-0.16755161,-0.72605699,2.7837301e-17},
{5,674,87.795836,-25.822326,-126.86562,-0.16755161,-0.72605699,2.7837301e-17},
{5,676,87.753812,-25.819791,-126.81513,-0.16755161,-0.72605699,2.7837301e-17},
{5,678,87.394385,-25.736398,-126.40714,-0.16755161,-0.72605699,2.7837301e-17},
{5,680,87.034958,-25.653004,-125.99915,-0.16755161,-0.72605699,2.7837301e-17},
{5,682,87.536163,-25.788858,-126.5605,-0.16755161,-0.72605699,2.7837301e-17},
{5,684,88.037369,-25.924713,-127.12186,-0.16755161,-0.72605699,2.7837301e-17},
{5,686,87.738052,-25.856633,-126.78157,-0.16755161,-0.72605699,2.7837301e-17},
{5,688,87.438736,-25.788553,-126.44128,-0.16755161,-0.72605699,2.7837301e-17},
{5,690,87.13942,-25.720472,-126.10099,-0.16755161,-0.72605699,2.7837301e-17},
{5,692,87.592834,-25.844152,-126.60852,-0.16755161,-0.72605699,2.7837301e-17},
{5,694,88.046249,-25.967833,-127.11606,-0.16755161,-0.72605699,2.7837301e-17},
{5,696,88.499664,-26.091513,-127.62359,-0.16755161,-0.72605699,2.7837301e-17},
{5,698,88.286817,-26.04546,-127.38069,-0.16755161,-0.72605699,2.7837301e-17},
{5,700,88.07397,-25.999408,-127.13779,-0.16755161,-0.72605699,2.7837301e-17},
{5,702,87.861122,-25.953356,-126.8949,-0.16755161,-0.72605699,2.7837301e-17},
{5,704,88.192894,-26.046047,-127.26542,-0.16755161,-0.72605699,2.7837301e-17},
{5,706,88.524666,-26.138739,-127.63595,-0.16755161,-0.72605699,2.7837301e-17},
{5,708,88.856438,-26.23143,-128.00647,-0.16755161,-0.72605699,2.7837301e-17},
{5,710,88.417445,-26.127766,-127.50886,-0.16755161,-0.72605699,2.7837301e-17},
{5,712,87.978452,-26.024103,-127.01124,-0.16755161,-0.72605699,2.7837301e-17},
{5,714,87.539459,-25.920439,-126.51363,-0.16755161,-0.72605699,2.7837301e-17},
{5,716,88.837238,-26.259224,-127.97219,-0.16755161,-0.72605699,2.7837301e-17},
{5,718,90.135017,-26.598009,-129.43076,-0.16755161,-0.72605699,2.7837301e-17},
{5,720,89.766399,-26.512273,-129.01241,-0.16755161,-0.72605699,2.7837301e-17},
{5,722,89.39778,-26.426537,-128.59406,-0.16755161,-0.72605699,2.7837301e-17},
{5,724,88.929764,-26.315479,-128.06376,-0.16755161,-0.72605699,2.7837301e-17},
{5,726,88.36235,-26.1791,-127.42151,-0.16755161,-0.72605699,2.7837301e-17},
{5,728,87.794937,-26.042721,-126.77925,-0.16755161,-0.72605699,2.7837301e-17},
{5,730,88.681844,-26.276834,-127.77504,-0.16755161,-0.72605699,2.7837301e-17},
{5,732,88.846861,-26.327044,-127.95774,-0.16755161,-0.72605699,2.7837301e-17},
{5,734,88.289988,-26.19335,-127.32735,-0.16755161,-0.72605699,2.7837301e-17},
{5,736,88.349525,-26.216689,-127.39125,-0.16755161,-0.72605699,2.7837301e-17},
{5,738,89.025475,-26.39706,-128.14943,-0.16755161,-0.72605699,2.7837301e-17},
{5,740,89.182711,-26.445288,-128.32337,-0.16755161,-0.72605699,2.7837301e-17},
{5,742,88.821234,-26.361372,-127.91307,-0.16755161,-0.72605699,2.7837301e-17},
{5,744,88.174154,-26.204697,-127.18108,-0.16755161,-0.72605699,2.7837301e-17},
{5,746,87.24147,-25.975264,-126.1274,-0.16755161,-0.72605699,2.7837301e-17},
{5,748,87.977676,-26.170986,-126.95345,-0.16755161,-0.72605699,2.7837301e-17},
{5,750,-0.92534137,-7.4441047,55.586102,0.062831856,-0.034906585,0},
{5,752,-0.92958874,-7.4517615,55.707729,0.062831856,-0.034906585,0},
{5,754,-0.9338361,-7.4594183,55.829357,0.062831856,-0.034906585,0},
{5,756,-0.93072665,-7.4538128,55.740314,0.062831856,-0.034906585,0},
{5,758,-0.92761719,-7.4482072,55.651272,0.062831856,-0.034906585,0},
{5,760,-0.92450774,-7.4426017,55.562229,0.062831856,-0.034906585,0},
{5,762,-0.93064263,-7.5037174,55.563381,0.062831856,-0.034906585,0},
{5,764,-0.93677753,-7.5648332,55.564533,0.062831856,-0.034906585,0},
{5,766,-0.94084054,-7.5718738,55.681873,0.062831856,-0.034906585,0},
{5,768,-0.94490355,-7.5789144,55.799213,0.062831856,-0.034906585,0},
{5,770,-0.94569451,-7.5800562,55.822854,0.062831856,-0.034906585,0},
{5,772,-0.9432134,-7.5752993,55.752795,0.062831856,-0.034906585,0},
{5,774,-0.9407323,-7.5705423,55.682735,0.062831856,-0.034906585,0},
{5,776,-0.94539574,-7.5786654,55.817269,0.062831856,-0.034906585,0},
{5,778,-0.95005919,-7.5867884,55.951803,0.062831856,-0.034906585,0},
{5,780,-0.95164158,-7.5893571,55.998107,0.062831856,-0.034906585,0},
{5,782,-0.95014292,-7.5863714,55.956181,0.062831856,-0.034906585,0},
{5,784,-0.94864426,-7.5833858,55.914255,0.062831856,-0.034906585,0},
{5,786,-0.95033361,-7.5861472,55.963621,0.062831856,-0.034906585,0},
{5,788,-0.95521095,-7.5946558,56.10428,0.062831856,-0.034906585,0},
{5,790,-0.9600883,-7.6031643,56.24494,0.062831856,-0.034906585,0},
{5,792,-0.960455,-7.6035413,56.256431,0.062831856,-0.034906585,0},
{5,794,-0.95631105,-7.5957868,56.138754,0.062831856,-0.034906585,0},
{5,796,-0.95216709,-7.5880323,56.021077,0.062831856,-0.034906585,0},
{5,798,-0.95329487,-7.5897814,56.054363,0.062831856,-0.034906585,0},
{5,800,-0.95969439,-7.6010342,56.238611,0.062831856,-0.034906585,0},
{5,802,-0.9660939,-7.6122869,56.42286,0.062831856,-0.034906585,0},
{5,804,-0.96776951,-7.6150236,56.471834,0.062831856,-0.034906585,0},
{5,806,-0.96472123,-7.6092443,56.385532,0.062831856,-0.034906585,0},
{5,808,-0.96167295,-7.6034651,56.299231,0.062831856,-0.034906585,0},
{5,810,-0.96450339,-7.6082836,56.381274,0.062831856,-0.034906585,0},
{5,812,-0.97321254,-7.6236999,56.63166,0.062831856,-0.034906585,0},
{5,814,-0.98192169,-7.6391162,56.882047,0.062831856,-0.034906585,0},
{5,816,-0.99267131,-7.6552913,57.038527,0.062831856,-0.034906585,0},
{5,818,-1.0054614,-7.6722251,57.1011,0.062831856,-0.034906585,0},
{5,820,-1.0182515,-7.6891589,57.163674,0.062831856,-0.034906585,0},
{5,822,-1.0310416,-7.7060927,57.226247,0.062831856,-0.034906585,0},
{5,824,-1.0360842,-7.7120156,57.221187,0.062831856,-0.034906585,0},
{5,826,-1.0333793,-7.7069276,57.148492,0.062831856,-0.034906585,0},
{5,828,-1.0306744,-7.7018396,57.075797,0.062831856,-0.034906585,0},
{5,830,-1.0279695,-7.6967517,57.003102,0.062831856,-0.034906585,0},
{5,832,-1.0285494,-7.6975855,57.024473,0.062831856,-0.034906585,0},
{5,834,-1.0324142,-7.7043411,57.13991,0.062831856,-0.034906585,0},
{5,836,-1.036279,-7.7110966,57.255346,0.062831856,-0.034906585,0},
{5,838,-1.0401438,-7.7178522,57.370783,0.062831856,-0.034906585,0},
{5,840,-1.0411959,-7.7195372,57.405674,0.062831856,-0.034906585,0},
{5,842,-1.0394353,-7.7161516,57.360018,0.062831856,-0.034906585,0},
{5,844,-1.0376746,-7.7127659,57.314363,0.062831856,-0.034906585,0},
{5,846,-1.035914,-7.7093803,57.268708,0.062831856,-0.034906585,0},
{5,848,-1.0341533,-7.7059946,57.223053,0.062831856,-0.034906585,0},
{5,850,-1.0351549,-7.7075885,57.256499,0.062831856,-0.034906585,0},
{5,852,-1.0361565,-7.7091824,57.289944,0.062831856,-0.034906585,0},
{5,854,-1.0371581,-7.7107762,57.32339,0.062831856,-0.034906585,0},
{5,856,-1.0381597,-7.7123701,57.356836,0.062831856,-0.034906585,0},
{5,858,-1.0391613,-7.713964,57.390282,0.062831856,-0.034906585,0},
{5,860,-1.0367515,-7.7094081,57.326037,0.062831856,-0.034906585,0},
{5,862,-1.0343417,-7.7048522,57.261793,0.062831856,-0.034906585,0},
{5,864,-1.0319319,-7.7002962,57.197548,0.062831856,-0.034906585,0},
{5,866,-1.0295221,-7.6957403,57.133303,0.062831856,-0.034906585,0},
{5,868,-1.0278831,-7.692574,57.091132,0.062831856,-0.034906585,0},
{5,870,-1.027015,-7.6907972,57.071034,0.062831856,-0.034906585,0},
{5,872,-1.0261468,-7.6890205,57.050937,0.062831856,-0.034906585,0},
{5,874,-1.0252786,-7.6872437,57.030839,0.062831856,-0.034906585,0},
{5,876,-1.0244104,-7.685467,57.010741,0.062831856,-0.034906585,0},
{5,878,-1.0235423,-7.6836902,56.990644,0.062831856,-0.034906585,0},
{5,880,-1.0226741,-7.6819135,56.970546,0.062831856,-0.034906585,0},
{5,882,-1.0218059,-7.6801367,56.950448,0.062831856,-0.034906585,0},
{5,884,-1.021696,-7.6797268,56.952062,0.062831856,-0.034906585,0},
{5,886,-1.0223442,-7.6806837,56.975389,0.062831856,-0.034906585,0},
{5,888,-1.0229924,-7.6816406,56.998715,0.062831856,-0.034906585,0},
{5,890,-1.0236407,-7.6825974,57.022042,0.062831856,-0.034906585,0},
{5,892,-1.0242889,-7.6835543,57.045368,0.062831856,-0.034906585,0},
{5,894,-1.0249372,-7.6845112,57.068695,0.062831856,-0.034906585,0},
{5,896,-1.0255854,-7.6854681,57.092021,0.062831856,-0.034906585,0},
{5,898,-1.0262337,-7.686425,57.115348,0.062831856,-0.034906585,0},
{5,900,-1.0268819,-7.6873819,57.138674,0.062831856,-0.034906585,0},
{5,902,-1.0275301,-7.6883388,57.162,0.062831856,-0.034906585,0},
{5,904,-1.0281784,-7.6892957,57.185327,0.062831856,-0.034906585,0},
{5,906,-1.0288266,-7.6902526,57.208653,0.062831856,-0.034906585,0},
{5,908,-1.0294749,-7.6912094,57.23198,0.062831856,-0.034906585,0},
{5,910,-1.0301231,-7.6921663,57.255306,0.062831856,-0.034906585,0},
{5,912,-1.0285818,-7.6891762,57.215933,0.062831856,-0.034906585,0},
{5,914,-1.0270406,-7.686186,57.17656,0.062831856,-0.034906585,0},
{5,916,-1.0254993,-7.6831958,57.137188,0.062831856,-0.034906585,0},
{5,918,-1.023958,-7.6802056,57.097815,0.062831856,-0.034906585,0},
{5,920,-1.0224167,-7.6772155,57.058442,0.062831856,-0.034906585,0},
{5,922,-1.0208755,-7.6742253,57.019069,0.062831856,-0.034906585,0},
{5,924,-1.0193342,-7.6712351,56.979696,0.062831856,-0.034906585,0},
{5,926,-1.0177929,-7.668245,56.940323,0.062831856,-0.034906585,0},
{5,928,-1.0162516,-7.6652548,56.90095,0.062831856,-0.034906585,0},
{5,930,-1.0156294,-7.6639214,56.887895,0.062831856,-0.034906585,0},
{5,932,-1.0159262,-7.6642447,56.901157,0.062831856,-0.034906585,0},
{5,934,-1.016223,-7.664568,56.914419,0.062831856,-0.034906585,0},
{5,936,-1.0165198,-7.6648914,56.927681,0.062831856,-0.034906585,0},
{5,938,-1.0168166,-7.6652147,56.940944,0.062831856,-0.034906585,0},
{5,940,-1.0171133,-7.665538,56.954206,0.062831856,-0.034906585,0},
{5,942,-1.0174101,-7.6658613,56.967468,0.062831856,-0.034906585,0},
{5,944,-1.0177069,-7.6661847,56.98073,0.062831856,-0.034906585,0},
{5,946,-1.0180037,-7.666508,56.993992,0.062831856,-0.034906585,0},
{5,948,-1.0183005,-7.6668313,57.007254,0.062831856,-0.034906585,0},
{5,950,-1.0185973,-7.6671546,57.020517,0.062831856,-0.034906585,0},
{5,952,-1.0188941,-7.667478,57.033779,0.062831856,-0.034906585,0},
{5,954,-1.0191909,-7.6678013,57.047041,0.062831856,-0.034906585,0},
{5,956,-1.0194877,-7.6681246,57.060303,0.062831856,-0.034906585,0},
{5,958,-1.0197845,-7.668448,57.073565,0.062831856,-0.034906585,0},
{5,960,-1.0198717,-7.6683935,57.080826,0.062831856,-0.034906585,0},
{5,962,-1.0197493,-7.6679612,57.082086,0.062831856,-0.034906585,0},
{5,964,-1.019627,-7.6675289,57.083345,0.062831856,-0.034906585,0},
{5,966,-1.0195046,-7.6670967,57.084605,0.062831856,-0.034906585,0},
{5,968,-1.0193823,-7.6666644,57.085864,0.062831856,-0.034906585,0},
{5,970,-1.0192599,-7.6662321,57.087124,0.062831856,-0.034906585,0},
{5,972,-1.0191375,-7.6657999,57.088383,0.062831856,-0.034906585,0},
{5,974,-1.0190152,-7.6653676,57.089643,0.062831856,-0.034906585,0},
{5,976,-1.0188928,-7.6649353,57.090902,0.062831856,-0.034906585,0},
{5,978,-1.0187705,-7.6645031,57.092162,0.062831856,-0.034906585,0},
{5,980,-1.0186481,-7.6640708,57.093421,0.062831856,-0.034906585,0},
{5,982,-1.0185258,-7.6636385,57.094681,0.062831856,-0.034906585,0},
{5,984,-1.0184034,-7.6632063,57.09594,0.062831856,-0.034906585,0},
{5,986,-1.0182811,-7.662774,57.0972,0.062831856,-0.034906585,0},
{5,988,-1.0181587,-7.6623417,57.098459,0.062831856,-0.034906585,0},
{5,990,-1.0180363,-7.6619095,57.099719,0.062831856,-0.034906585,0},
{5,992,-1.017914,-7.6614772,57.100978,0.062831856,-0.034906585,0},
{5,994,-1.0177916,-7.6610449,57.102238,0.062831856,-0.034906585,0},
{5,996,-1.0176693,-7.6606126,57.103497,0.062831856,-0.034906585,0},
{5,998,-1.0175469,-7.6601804,57.104757,0.062831856,-0.034906585,0},
{5,1000,-1.0174246,-7.6597481,57.106016,0.062831856,-0.034906585,0},
{5,1002,-1.0173022,-7.6593158,57.107276,0.062831856,-0.034906585,0},
{5,1004,-1.0171798,-7.6588836,57.108535,0.062831856,-0.034906585,0},
{5,1006,-1.0170575,-7.6584513,57.109795,0.062831856,-0.034906585,0},
{5,1008,-1.0169351,-7.658019,57.111054,0.062831856,-0.034906585,0},
{5,1010,-1.0168128,-7.6575868,57.112314,0.062831856,-0.034906585,0},
{5,1012,-1.0166904,-7.6571545,57.113573,0.062831856,-0.034906585,0},
{5,1014,-1.0165681,-7.6567222,57.114833,0.062831856,-0.034906585,0},
{5,1016,-1.0164457,-7.65629,57.116092,0.062831856,-0.034906585,0},
{5,1018,-1.0163234,-7.6558577,57.117352,0.062831856,-0.034906585,0},
{5,1020,-1.016201,-7.6554254,57.118611,0.062831856,-0.034906585,0},
{5,1022,-1.0160786,-7.6549932,57.119871,0.062831856,-0.034906585,0},
{5,1024,-1.0159563,-7.6545609,57.12113,0.062831856,-0.034906585,0},
{5,1026,-1.0158339,-7.6541286,57.12239,0.062831856,-0.034906585,0},
{5,1028,-1.0157116,-7.6536963,57.123649,0.062831856,-0.034906585,0},
{5,1030,-1.0155892,-7.6532641,57.124909,0.062831856,-0.034906585,0},
{5,1032,-1.0154669,-7.6528318,57.126168,0.062831856,-0.034906585,0},
{5,1034,-1.0153445,-7.6523995,57.127428,0.062831856,-0.034906585,0},
{5,1036,-1.0152221,-7.6519673,57.128687,0.062831856,-0.034906585,0},
{5,1038,-1.0150998,-7.651535,57.129947,0.062831856,-0.034906585,0},
{5,1040,-1.0149774,-7.6511027,57.131206,0.062831856,-0.034906585,0},
{5,1042,-1.0148551,-7.6506705,57.132466,0.062831856,-0.034906585,0},
{5,1044,-1.0147327,-7.6502382,57.133725,0.062831856,-0.034906585,0},
{5,1046,-1.0146104,-7.6498059,57.134985,0.062831856,-0.034906585,0},
{5,1048,-1.014488,-7.6493737,57.136244,0.062831856,-0.034906585,0},
{5,1050,-1.0143656,-7.6489414,57.137504,0.062831856,-0.034906585,0},
{5,1052,-1.0142433,-7.6485091,57.138763,0.062831856,-0.034906585,0},
{5,1054,-1.0141209,-7.6480769,57.140023,0.062831856,-0.034906585,0},
{5,1056,-1.0139986,-7.6476446,57.141282,0.062831856,-0.034906585,0},
{5,1058,-1.0138762,-7.6472123,57.142542,0.062831856,-0.034906585,0},
{5,1060,-1.0137539,-7.64678,57.143801,0.062831856,-0.034906585,0},
{5,1062,-1.0136315,-7.6463478,57.145061,0.062831856,-0.034906585,0},
{5,1064,-1.0135092,-7.6459155,57.14632,0.062831856,-0.034906585,0},
{5,1066,-1.0133868,-7.6454832,57.14758,0.062831856,-0.034906585,0},
{5,1068,-1.0132644,-7.645051,57.148839,0.062831856,-0.034906585,0},
{5,1070,-1.0131421,-7.6446187,57.150099,0.062831856,-0.034906585,0},
{5,1072,-1.0130197,-7.6441864,57.151358,0.062831856,-0.034906585,0},
{5,1074,-1.0128974,-7.6437542,57.152618,0.062831856,-0.034906585,0},
{5,1076,-1.012775,-7.6433219,57.153877,0.062831856,-0.034906585,0},
{5,1078,-1.0126527,-7.6428896,57.155137,0.062831856,-0.034906585,0},
{5,1080,-1.0125303,-7.6424574,57.156396,0.062831856,-0.034906585,0},
{5,1082,-1.0124079,-7.6420251,57.157656,0.062831856,-0.034906585,0},
{5,1084,-1.0122856,-7.6415928,57.158915,0.062831856,-0.034906585,0},
{5,1086,-1.0121632,-7.6411606,57.160175,0.062831856,-0.034906585,0},
{5,1088,-1.0120409,-7.6407283,57.161434,0.062831856,-0.034906585,0},
{5,1090,-1.0119185,-7.640296,57.162694,0.062831856,-0.034906585,0},
{5,1092,-1.0117962,-7.6398638,57.163953,0.062831856,-0.034906585,0},
{5,1094,-1.0116738,-7.6394315,57.165213,0.062831856,-0.034906585,0},
{5,1096,-1.0115514,-7.6389992,57.166472,0.062831856,-0.034906585,0},
{5,1098,-1.0114291,-7.638567,57.167732,0.062831856,-0.034906585,0},
{5,1100,-1.0113067,-7.6381347,57.168991,0.062831856,-0.034906585,0},
{5,1102,-1.0111844,-7.6377024,57.170251,0.062831856,-0.034906585,0},
{5,1104,-1.011062,-7.6372702,57.17151,0.062831856,-0.034906585,0},
{5,1106,-1.0109397,-7.6368379,57.17277,0.062831856,-0.034906585,0},
{5,1108,-1.0108173,-7.6364056,57.174029,0.062831856,-0.034906585,0},
{5,1110,-1.0106949,-7.6359733,57.175289,0.062831856,-0.034906585,0},
{5,1112,-1.0105726,-7.6355411,57.176548,0.062831856,-0.034906585,0},
{5,1114,-1.0104502,-7.6351088,57.177808,0.062831856,-0.034906585,0},
{5,1116,-1.0103279,-7.6346765,57.179067,0.062831856,-0.034906585,0},
{5,1118,-1.0102055,-7.6342443,57.180327,0.062831856,-0.034906585,0},
{5,1120,-1.0100832,-7.633812,57.181587,0.062831856,-0.034906585,0},
{5,1122,-1.0099608,-7.6333797,57.182846,0.062831856,-0.034906585,0},
{5,1124,-1.0098384,-7.6329475,57.184106,0.062831856,-0.034906585,0},
{5,1126,-1.0097161,-7.6325152,57.185365,0.062831856,-0.034906585,0},
{5,1128,-1.0095937,-7.6320829,57.186625,0.062831856,-0.034906585,0},
{5,1130,-1.0094714,-7.6316507,57.187884,0.062831856,-0.034906585,0},
{5,1132,-1.009349,-7.6312184,57.189144,0.062831856,-0.034906585,0},
{5,1134,-1.0092267,-7.6307861,57.190403,0.062831856,-0.034906585,0},
{5,1136,-1.0091043,-7.6303539,57.191663,0.062831856,-0.034906585,0},
{5,1138,-1.0089819,-7.6299216,57.192922,0.062831856,-0.034906585,0},
{5,1140,-1.0088596,-7.6294893,57.194182,0.062831856,-0.034906585,0},
{5,1142,-1.0087372,-7.6290571,57.195441,0.062831856,-0.034906585,0},
{5,1144,-1.0086149,-7.6286248,57.196701,0.062831856,-0.034906585,0},
{5,1146,-1.0084925,-7.6281925,57.19796,0.062831856,-0.034906585,0},
{5,1148,-1.0083702,-7.6277603,57.19922,0.062831856,-0.034906585,0},
{5,1150,-1.0082478,-7.627328,57.200479,0.062831856,-0.034906585,0},
{5,1152,-1.0081254,-7.6268957,57.201739,0.062831856,-0.034906585,0},
{5,1154,-1.0080031,-7.6264635,57.202998,0.062831856,-0.034906585,0},
{5,1156,-1.0078807,-7.6260312,57.204258,0.062831856,-0.034906585,0},
{5,1158,-1.0077584,-7.6255989,57.205517,0.062831856,-0.034906585,0},
{5,1160,-1.007636,-7.6251667,57.206777,0.062831856,-0.034906585,0},
{5,1162,-1.0075137,-7.6247344,57.208036,0.062831856,-0.034906585,0},
{5,1164,-1.0073913,-7.6243021,57.209296,0.062831856,-0.034906585,0},
{5,1166,-1.0072689,-7.6238699,57.210555,0.062831856,-0.034906585,0},
{5,1168,-1.0071466,-7.6234376,57.211815,0.062831856,-0.034906585,0},
{5,1170,-1.0070242,-7.6230053,57.213074,0.062831856,-0.034906585,0},
{5,1172,-1.0069019,-7.622573,57.214334,0.062831856,-0.034906585,0},
{5,1174,-1.0067795,-7.6221408,57.215593,0.062831856,-0.034906585,0},
{5,1176,-1.0066572,-7.6217085,57.216853,0.062831856,-0.034906585,0},
{5,1178,-1.0065348,-7.6212762,57.218112,0.062831856,-0.034906585,0},
{5,1180,-1.0064124,-7.620844,57.219372,0.062831856,-0.034906585,0},
{5,1182,-1.0062901,-7.6204117,57.220631,0.062831856,-0.034906585,0},
{5,1184,-1.0061677,-7.6199794,57.221891,0.062831856,-0.034906585,0},
{5,1186,-1.0060454,-7.6195472,57.22315,0.062831856,-0.034906585,0},
{5,1188,-1.005923,-7.6191149,57.22441,0.062831856,-0.034906585,0},
{5,1190,-1.0058007,-7.6186826,57.225669,0.062831856,-0.034906585,0},
{5,1192,-1.0056783,-7.6182504,57.226929,0.062831856,-0.034906585,0},
{5,1194,-1.0055559,-7.6178181,57.228188,0.062831856,-0.034906585,0},
{5,1196,-1.0054336,-7.6173858,57.229448,0.062831856,-0.034906585,0},
{5,1198,-1.0053112,-7.6169536,57.230707,0.062831856,-0.034906585,0},
{5,1200,-1.0051889,-7.6165213,57.231967,0.062831856,-0.034906585,0},
{5,1202,-1.0050665,-7.616089,57.233226,0.062831856,-0.034906585,0},
{5,1204,-1.0049442,-7.6156568,57.234486,0.062831856,-0.034906585,0},
{5,1206,-1.0048218,-7.6152245,57.235745,0.062831856,-0.034906585,0},
{5,1208,-1.0046994,-7.6147922,57.237005,0.062831856,-0.034906585,0},
{5,1210,-1.0045771,-7.6143599,57.238264,0.062831856,-0.034906585,0},
{5,1212,-1.0044547,-7.6139277,57.239524,0.062831856,-0.034906585,0},
{5,1214,-1.0043324,-7.6134954,57.240783,0.062831856,-0.034906585,0},
{5,1216,-1.00421,-7.6130631,57.242043,0.062831856,-0.034906585,0},
{5,1218,-1.0040877,-7.6126309,57.243302,0.062831856,-0.034906585,0},
{5,1220,-1.0039653,-7.6121986,57.244561,0.062831856,-0.034906585,0},
{5,1222,-1.0038429,-7.6117663,57.245821,0.062831856,-0.034906585,0},
{5,1224,-1.0037206,-7.6113341,57.24708,0.062831856,-0.034906585,0},
{5,1226,-1.0035982,-7.6109018,57.24834,0.062831856,-0.034906585,0},
{5,1228,-1.0034759,-7.6104695,57.249599,0.062831856,-0.034906585,0},
{5,1230,-1.0033535,-7.6100373,57.250859,0.062831856,-0.034906585,0},
{5,1232,-1.0032312,-7.609605,57.252118,0.062831856,-0.034906585,0},
{5,1234,-1.0031088,-7.6091727,57.253378,0.062831856,-0.034906585,0},
{5,1236,-1.0029865,-7.6087404,57.254637,0.062831856,-0.034906585,0},
{5,1238,-1.0028641,-7.6083082,57.255897,0.062831856,-0.034906585,0},
{5,1240,-1.0027417,-7.6078759,57.257156,0.062831856,-0.034906585,0},
{5,1242,-1.0026194,-7.6074436,57.258416,0.062831856,-0.034906585,0},
{5,1244,-1.002497,-7.6070114,57.259675,0.062831856,-0.034906585,0},
{5,1246,-1.0023747,-7.6065791,57.260935,0.062831856,-0.034906585,0},
{5,1248,-1.0022523,-7.6061468,57.262194,0.062831856,-0.034906585,0},
{5,1250,-1.00213,-7.6057146,57.263454,0.062831856,-0.034906585,0},
{5,1252,-1.0020076,-7.6052823,57.264713,0.062831856,-0.034906585,0},
{5,1254,-1.0018852,-7.60485,57.265973,0.062831856,-0.034906585,0},
{5,1256,-1.0017629,-7.6044178,57.267232,0.062831856,-0.034906585,0},
{5,1258,-1.0016405,-7.6039855,57.268492,0.062831856,-0.034906585,0},
{5,1260,-1.0015182,-7.6035532,57.269751,0.062831856,-0.034906585,0},
{5,1262,-1.0013958,-7.6031209,57.271011,0.062831856,-0.034906585,0},
{5,1264,-1.0012735,-7.6026887,57.27227,0.062831856,-0.034906585,0},
{5,1266,-1.0011511,-7.6022564,57.27353,0.062831856,-0.034906585,0},
{5,1268,-1.0010287,-7.6018241,57.274789,0.062831856,-0.034906585,0},
{5,1270,-1.0009064,-7.6013919,57.276049,0.062831856,-0.034906585,0},
{5,1272,-1.000784,-7.6009596,57.277308,0.062831856,-0.034906585,0},
{5,1274,-1.0006617,-7.6005273,57.278568,0.062831856,-0.034906585,0},
{5,1276,-1.0005393,-7.6000951,57.279827,0.062831856,-0.034906585,0},
{5,1278,-1.000417,-7.5996628,57.281087,0.062831856,-0.034906585,0},
{5,1280,-1.0002946,-7.5992305,57.282346,0.062831856,-0.034906585,0},
{5,1282,-1.0001723,-7.5987983,57.283605,0.062831856,-0.034906585,0},
{5,1284,-1.0000499,-7.598366,57.284865,0.062831856,-0.034906585,0},
{5,1286,-0.99992754,-7.5979337,57.286124,0.062831856,-0.034906585,0},
{5,1288,-0.99980518,-7.5975014,57.287384,0.062831856,-0.034906585,0},
{5,1290,-0.99968283,-7.5970692,57.288643,0.062831856,-0.034906585,0},
{5,1292,-0.99956047,-7.5966369,57.289903,0.062831856,-0.034906585,0},
{5,1294,-0.99943811,-7.5962046,57.291162,0.062831856,-0.034906585,0},
{5,1296,-0.99931576,-7.5957724,57.292422,0.062831856,-0.034906585,0},
{5,1298,-0.9991934,-7.5953401,57.293681,0.062831856,-0.034906585,0},
{5,1300,-0.99907105,-7.5949078,57.294941,0.062831856,-0.034906585,0},
{5,1302,-0.99894869,-7.5944756,57.2962,0.062831856,-0.034906585,0},
{5,1304,-0.99882633,-7.5940433,57.29746,0.062831856,-0.034906585,0},
{5,1306,-0.99870398,-7.593611,57.298719,0.062831856,-0.034906585,0},
{5,1308,-0.99858162,-7.5931788,57.299979,0.062831856,-0.034906585,0},
{5,1310,-0.99845926,-7.5927465,57.301238,0.062831856,-0.034906585,0},
{5,1312,-0.99833691,-7.5923142,57.302498,0.062831856,-0.034906585,0},
{5,1314,-0.99821455,-7.5918819,57.303757,0.062831856,-0.034906585,0},
{5,1316,-0.99809219,-7.5914497,57.305017,0.062831856,-0.034906585,0},
{5,1318,-0.99796984,-7.5910174,57.306276,0.062831856,-0.034906585,0},
{5,1320,-0.99784748,-7.5905851,57.307536,0.062831856,-0.034906585,0},
{5,1322,-0.99772512,-7.5901529,57.308795,0.062831856,-0.034906585,0},
{5,1324,-0.99760277,-7.5897206,57.310055,0.062831856,-0.034906585,0},
{5,1326,-0.99748041,-7.5892883,57.311314,0.062831856,-0.034906585,0},
{5,1328,-0.99735805,-7.5888561,57.312574,0.062831856,-0.034906585,0},
{5,1330,-0.9972357,-7.5884238,57.313833,0.062831856,-0.034906585,0},
{5,1332,-0.99711334,-7.5879915,57.315093,0.062831856,-0.034906585,0},
{5,1334,-0.99699098,-7.5875593,57.316352,0.062831856,-0.034906585,0},
{5,1336,-0.99686863,-7.587127,57.317612,0.062831856,-0.034906585,0},
{5,1338,-0.99674627,-7.5866947,57.318871,0.062831856,-0.034906585,0},
{5,1340,-0.99662392,-7.5862624,57.32013,0.062831856,-0.034906585,0},
{5,1342,-0.99650156,-7.5858302,57.32139,0.062831856,-0.034906585,0},
{5,1344,-0.9963792,-7.5853979,57.322649,0.062831856,-0.034906585,0},
{5,1346,-0.99625685,-7.5849656,57.323909,0.062831856,-0.034906585,0},
{5,1348,-0.99613449,-7.5845334,57.325168,0.062831856,-0.034906585,0},
{5,1350,-0.99601213,-7.5841011,57.326428,0.062831856,-0.034906585,0},
{5,1352,-0.99588978,-7.5836688,57.327687,0.062831856,-0.034906585,0},
{5,1354,-0.99576742,-7.5832366,57.328947,0.062831856,-0.034906585,0},
{5,1356,-0.99564506,-7.5828043,57.330206,0.062831856,-0.034906585,0},
{5,1358,-0.99552271,-7.582372,57.331466,0.062831856,-0.034906585,0},
{5,1360,-0.99540035,-7.5819398,57.332725,0.062831856,-0.034906585,0},
{5,1362,-0.99527799,-7.5815075,57.333985,0.062831856,-0.034906585,0},
{5,1364,-0.99515564,-7.5810752,57.335244,0.062831856,-0.034906585,0},
{5,1366,-0.99503328,-7.5806429,57.336504,0.062831856,-0.034906585,0},
{5,1368,-0.99491092,-7.5802107,57.337763,0.062831856,-0.034906585,0},
{5,1370,-0.99478857,-7.5797784,57.339023,0.062831856,-0.034906585,0},
{5,1372,-0.99466621,-7.5793461,57.340282,0.062831856,-0.034906585,0},
{5,1374,-0.99454385,-7.5789139,57.341542,0.062831856,-0.034906585,0},
{5,1376,-0.9944215,-7.5784816,57.342801,0.062831856,-0.034906585,0},
{5,1378,-0.99429914,-7.5780493,57.344061,0.062831856,-0.034906585,0},
{5,1380,-0.99417679,-7.5776171,57.34532,0.062831856,-0.034906585,0},
{5,1382,-0.99405443,-7.5771848,57.34658,0.062831856,-0.034906585,0},
{5,1384,-0.99393207,-7.5767525,57.347839,0.062831856,-0.034906585,0},
{5,1386,-0.99380972,-7.5763203,57.349099,0.062831856,-0.034906585,0},
{5,1388,-0.99368736,-7.575888,57.350358,0.062831856,-0.034906585,0},
{5,1390,-0.993565,-7.5754557,57.351618,0.062831856,-0.034906585,0},
{5,1392,-0.99344265,-7.5750234,57.352877,0.062831856,-0.034906585,0},
{5,1394,-0.99332029,-7.5745912,57.354137,0.062831856,-0.034906585,0},
{5,1396,-0.99319793,-7.5741589,57.355396,0.062831856,-0.034906585,0},
{5,1398,-0.99307558,-7.5737266,57.356656,0.062831856,-0.034906585,0},
{5,1400,-0.99295322,-7.5732944,57.357915,0.062831856,-0.034906585,0},
{5,1402,-0.99283086,-7.5728621,57.359174,0.062831856,-0.034906585,0},
{5,1404,-0.99270851,-7.5724298,57.360434,0.062831856,-0.034906585,0},
{5,1406,-0.99258615,-7.5719976,57.361693,0.062831856,-0.034906585,0},
{5,1408,-0.99246379,-7.5715653,57.362953,0.062831856,-0.034906585,0},
{5,1410,-0.99234144,-7.571133,57.364212,0.062831856,-0.034906585,0},
{5,1412,-0.99221908,-7.5707008,57.365472,0.062831856,-0.034906585,0},
{5,1414,-0.99209672,-7.5702685,57.366731,0.062831856,-0.034906585,0},
{5,1416,-0.99197437,-7.5698362,57.367991,0.062831856,-0.034906585,0},
{5,1418,-0.99185201,-7.5694039,57.36925,0.062831856,-0.034906585,0},
{5,1420,-0.99172965,-7.5689717,57.37051,0.062831856,-0.034906585,0},
{5,1422,-0.9916073,-7.5685394,57.371769,0.062831856,-0.034906585,0},
{5,1424,-0.99148494,-7.5681071,57.373029,0.062831856,-0.034906585,0},
{5,1426,-0.99136259,-7.5676749,57.374288,0.062831856,-0.034906585,0},
{5,1428,-0.99124023,-7.5672426,57.375548,0.062831856,-0.034906585,0},
{5,1430,-0.99111787,-7.5668103,57.376807,0.062831856,-0.034906585,0},
{5,1432,-0.99099552,-7.5663781,57.378067,0.062831856,-0.034906585,0},
{5,1434,-0.99087316,-7.5659458,57.379326,0.062831856,-0.034906585,0},
{5,1436,-0.9907508,-7.5655135,57.380586,0.062831856,-0.034906585,0},
{5,1438,-0.99062845,-7.5650813,57.381845,0.062831856,-0.034906585,0},
{5,1440,-0.99050609,-7.564649,57.383105,0.062831856,-0.034906585,0},
{5,1442,-0.99038373,-7.5642167,57.384364,0.062831856,-0.034906585,0},
{5,1444,-0.99026138,-7.5637844,57.385624,0.062831856,-0.034906585,0},
{5,1446,-0.99013902,-7.5633522,57.386883,0.062831856,-0.034906585,0},
{5,1448,-0.99001666,-7.5629199,57.388143,0.062831856,-0.034906585,0},
{5,1450,-0.98989431,-7.5624876,57.389402,0.062831856,-0.034906585,0},
{5,1452,-0.98977195,-7.5620554,57.390662,0.062831856,-0.034906585,0},
{5,1454,-0.98964959,-7.5616231,57.391921,0.062831856,-0.034906585,0},
{5,1456,-0.98952724,-7.5611908,57.393181,0.062831856,-0.034906585,0},
{5,1458,-0.98940488,-7.5607586,57.39444,0.062831856,-0.034906585,0},
{5,1460,-0.98928252,-7.5603263,57.3957,0.062831856,-0.034906585,0},
{5,1462,-0.98916017,-7.559894,57.396959,0.062831856,-0.034906585,0},
{5,1464,-0.98903781,-7.5594618,57.398218,0.062831856,-0.034906585,0},
{5,1466,-0.98891546,-7.5590295,57.399478,0.062831856,-0.034906585,0},
{5,1468,-0.9887931,-7.5585972,57.400737,0.062831856,-0.034906585,0},
{6,0,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,2,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,4,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,6,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,8,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,10,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,12,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,14,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,16,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,18,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,20,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,22,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,24,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,26,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,28,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,30,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,32,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,34,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,36,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,38,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,40,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,42,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,44,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,46,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,48,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,50,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,52,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,54,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,56,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,58,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,60,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,62,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,64,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,66,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,68,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,70,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,72,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,74,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,76,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,78,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,80,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,82,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,84,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,86,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,88,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,90,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,92,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,94,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,96,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,98,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,100,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,102,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,104,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,106,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,108,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,110,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,112,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,114,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,116,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,118,7.6289997,-15.33128,-0.37257248,-0.020943951,4.7333331,-9.9399602e-16},
{6,120,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,122,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,124,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,126,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,128,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,130,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,132,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,134,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,136,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,138,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,140,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,142,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,144,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,146,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,148,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,150,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,152,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,154,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,156,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,158,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,160,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,162,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,164,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,166,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,168,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,170,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,172,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,174,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,176,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,178,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,180,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,182,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,184,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,186,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,188,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,190,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,192,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,194,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,196,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,198,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,200,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,202,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,204,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,206,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,208,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,210,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,212,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,214,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,216,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,218,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,220,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,222,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,224,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,226,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,228,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,230,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,232,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,234,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,236,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,238,9.8777952,-16.463926,-0.41967803,-0.10471976,4.7333331,3.31332e-16},
{6,240,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,242,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,244,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,246,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,248,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,250,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,252,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,254,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,256,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,258,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,260,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,262,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,264,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,266,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,268,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,270,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,272,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,274,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,276,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,278,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,280,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,282,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,284,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,286,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,288,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,290,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,292,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,294,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,296,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,298,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,300,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,302,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,304,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,306,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,308,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,310,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,312,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,314,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,316,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,318,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,320,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,322,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,324,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,326,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,328,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,330,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,332,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,334,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,336,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,338,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,340,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,342,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,344,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,346,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,348,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,350,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,352,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,354,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,356,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,358,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,360,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,362,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,364,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,366,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,368,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,370,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,372,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,374,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,376,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,378,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,380,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,382,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,384,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,386,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,388,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,390,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,392,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,394,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,396,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,398,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,400,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,402,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,404,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,406,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,408,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,410,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,412,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{6,414,41.730019,-74.943237,23.44009,0.2617994,1.7592919,0},
{7,0,0.039808977,-8.2491589,-19.39139,0.11519173,-0.07679449,-8.6992558e-19},
{7,2,0.12345694,-8.2677927,-20.273518,0.10871102,-0.07679449,-7.7835452e-19},
{7,4,0.16624658,-8.354455,-20.624643,0.1022303,-0.07679449,-6.867834e-19},
{7,6,0.14015569,-8.5370042,-20.080586,0.095749589,-0.07679449,-5.9521227e-19},
{7,8,0.095597133,-8.7418856,-19.29652,0.089268875,-0.07679449,-5.0364114e-19},
{7,10,0.032570913,-8.9690993,-18.272446,0.082788161,-0.07679449,-4.1207003e-19},
{7,12,-0.030455306,-9.196313,-17.248372,0.076307447,-0.07679449,-3.2049891e-19},
{7,14,-0.093481526,-9.4235267,-16.224297,0.069826732,-0.07679449,-2.2892779e-19},
{7,16,-0.15650775,-9.6507404,-15.200223,0.063346018,-0.07679449,-1.3735668e-19},
{7,18,-0.21953396,-9.8779541,-14.176148,0.056865304,-0.07679449,-4.5785558e-20},
{7,20,-0.25132237,-9.9919968,-13.660226,0.053615215,-0.07679449,0},
{7,22,-0.25187296,-9.9928685,-13.652454,0.053595753,-0.07679449,0},
{7,24,-0.25242355,-9.9937402,-13.644683,0.05357629,-0.07679449,0},
{7,26,-0.25297414,-9.9946119,-13.636912,0.053556828,-0.07679449,0},
{7,28,-0.25352473,-9.9954836,-13.629141,0.053537365,-0.07679449,0},
{7,30,-0.25407532,-9.9963553,-13.62137,0.053517902,-0.07679449,0},
{7,32,-0.25462591,-9.997227,-13.613599,0.05349844,-0.07679449,0},
{7,34,-0.2551765,-9.9980987,-13.605828,0.053478977,-0.07679449,0},
{7,36,-0.25572709,-9.9989704,-13.598056,0.053459515,-0.07679449,0},
{7,38,-0.25627769,-9.9998421,-13.590285,0.053440052,-0.07679449,0},
{7,40,-0.25682828,-10.000714,-13.582514,0.05342059,-0.07679449,0},
{7,42,-0.25737887,-10.001586,-13.574743,0.053401127,-0.07679449,0},
{7,44,-0.25792946,-10.002457,-13.566972,0.053381664,-0.07679449,0},
{7,46,-0.25848005,-10.003329,-13.559201,0.053362202,-0.07679449,0},
{7,48,-0.25903064,-10.004201,-13.55143,0.053342739,-0.07679449,0},
{7,50,-0.25958123,-10.005072,-13.543658,0.053323277,-0.07679449,0},
{7,52,-0.26013182,-10.005944,-13.535887,0.053303814,-0.07679449,0},
{7,54,-0.26068241,-10.006816,-13.528116,0.053284351,-0.07679449,0},
{7,56,-0.261233,-10.007687,-13.520345,0.053264889,-0.07679449,0},
{7,58,-0.26178359,-10.008559,-13.512574,0.053245426,-0.07679449,0},
{7,60,-0.26233418,-10.009431,-13.504803,0.053225964,-0.07679449,0},
{7,62,-0.26288477,-10.010303,-13.497032,0.053206501,-0.07679449,0},
{7,64,-0.26343536,-10.011174,-13.48926,0.053187039,-0.07679449,0},
{7,66,-0.26398595,-10.012046,-13.481489,0.053167576,-0.07679449,0},
{7,68,-0.26453654,-10.012918,-13.473718,0.053148113,-0.07679449,0},
{7,70,-0.26508713,-10.013789,-13.465947,0.053128651,-0.07679449,0},
{7,72,-0.26563772,-10.014661,-13.458176,0.053109188,-0.07679449,0},
{7,74,-0.26618832,-10.015533,-13.450405,0.053089726,-0.07679449,0},
{7,76,-0.26673891,-10.016404,-13.442634,0.053070263,-0.07679449,0},
{7,78,-0.2672895,-10.017276,-13.434863,0.053050801,-0.07679449,0},
{7,80,-0.26784009,-10.018148,-13.427091,0.053031338,-0.07679449,0},
{7,82,-0.26839068,-10.01902,-13.41932,0.053011875,-0.07679449,0},
{7,84,-0.26894127,-10.019891,-13.411549,0.052992413,-0.07679449,0},
{7,86,-0.26949186,-10.020763,-13.403778,0.05297295,-0.07679449,0},
{7,88,-0.27004245,-10.021635,-13.396007,0.052953488,-0.07679449,0},
{7,90,-0.27059304,-10.022506,-13.388236,0.052934025,-0.07679449,0},
{7,92,-0.27114363,-10.023378,-13.380465,0.052914563,-0.07679449,0},
{7,94,-0.27169422,-10.02425,-13.372693,0.0528951,-0.07679449,0},
{7,96,-0.27224481,-10.025121,-13.364922,0.052875637,-0.07679449,0},
{7,98,-0.2727954,-10.025993,-13.357151,0.052856175,-0.07679449,0},
{7,100,-0.27334599,-10.026865,-13.34938,0.052836712,-0.07679449,0},
{7,102,-0.27389658,-10.027737,-13.341609,0.05281725,-0.07679449,0},
{7,104,-0.27444717,-10.028608,-13.333838,0.052797787,-0.07679449,0},
{7,106,-0.27499776,-10.02948,-13.326067,0.052778324,-0.07679449,0},
{7,108,-0.27554836,-10.030352,-13.318295,0.052758862,-0.07679449,0},
{7,110,-0.27609895,-10.031223,-13.310524,0.052739399,-0.07679449,0},
{7,112,-0.27664954,-10.032095,-13.302753,0.052719937,-0.07679449,0},
{7,114,-0.27720013,-10.032967,-13.294982,0.052700474,-0.07679449,0},
{7,116,-0.27775072,-10.033838,-13.287211,0.052681012,-0.07679449,0},
{7,118,-0.27830131,-10.03471,-13.27944,0.052661549,-0.07679449,0},
{7,120,-0.2788519,-10.035582,-13.271669,0.052642086,-0.07679449,0},
{7,122,-0.27940249,-10.036454,-13.263897,0.052622624,-0.07679449,0},
{7,124,-0.27995308,-10.037325,-13.256126,0.052603161,-0.07679449,0},
{7,126,-0.28050367,-10.038197,-13.248355,0.052583699,-0.07679449,0},
{7,128,-0.28105426,-10.039069,-13.240584,0.052564236,-0.07679449,0},
{7,130,-0.28160485,-10.03994,-13.232813,0.052544774,-0.07679449,0},
{7,132,-0.28215544,-10.040812,-13.225042,0.052525311,-0.07679449,0},
{7,134,-0.28270603,-10.041684,-13.217271,0.052505848,-0.07679449,0},
{7,136,-0.28325662,-10.042556,-13.209499,0.052486386,-0.07679449,0},
{7,138,-0.28380721,-10.043427,-13.201728,0.052466923,-0.07679449,0},
{7,140,-0.2843578,-10.044299,-13.193957,0.052447461,-0.07679449,0},
{7,142,-0.28490839,-10.045171,-13.186186,0.052427998,-0.07679449,0},
{7,144,-0.28545899,-10.046042,-13.178415,0.052408535,-0.07679449,0},
{7,146,-0.28600958,-10.046914,-13.170644,0.052389073,-0.07679449,0},
{7,148,-0.28656017,-10.047786,-13.162873,0.05236961,-0.07679449,0},
{7,150,2.7227359,-8.6849575,-9.8626585,-0.020943951,-0.33510321,-4.5922462e-19},
{7,152,2.7227359,-8.6849575,-9.8626585,-0.020943951,-0.33510321,-4.2860965e-19},
{7,154,2.7227359,-8.6849575,-9.8626585,-0.020943951,-0.33510321,-3.9799467e-19},
{7,156,2.7227359,-8.6849575,-9.8626585,-0.020943951,-0.33510321,-3.673797e-19},
{7,158,2.7227359,-8.6849575,-9.8626585,-0.020943951,-0.33510321,-3.3676472e-19},
{7,160,2.7227359,-8.6849575,-9.8626585,-0.020943951,-0.33510321,-3.0614975e-19},
{7,162,2.7227359,-8.6849575,-9.8626585,-0.020943951,-0.33510321,-2.7553477e-19},
{7,164,2.7227359,-8.6849575,-9.8626585,-0.020943951,-0.33510321,-2.449198e-19},
{7,166,2.7227359,-8.6849575,-9.8626585,-0.020943951,-0.33510321,-2.1430482e-19},
{7,168,2.7227359,-8.6849575,-9.8626585,-0.020943951,-0.33510321,-1.8368985e-19},
{7,170,2.7227359,-8.6849575,-9.8626585,-0.020943951,-0.33510321,-1.5307487e-19},
{7,172,2.7227359,-8.6849575,-9.8626585,-0.020943951,-0.33510321,-1.224599e-19},
{7,174,2.7227359,-8.6849575,-9.8626585,-0.020943951,-0.33510321,-9.1844924e-20},
{7,176,2.7227359,-8.6849575,-9.8626585,-0.020943951,-0.33510321,-6.1229949e-20},
{7,178,2.7227359,-8.6849575,-9.8626585,-0.020943951,-0.33510321,-3.0614975e-20},
{7,180,2.7227359,-8.6849575,-9.8626585,-0.020943951,-0.33510321,0},
{7,182,2.4885854,-8.0321093,-9.8100576,-0.069813169,-0.35676081,0},
{7,184,2.2544349,-7.379261,-9.7574568,-0.11868239,-0.37841841,0},
{7,186,2.8801196,-6.9049506,-9.2796374,-0.14733488,-0.51881528,0},
{7,188,4.3656397,-6.6091781,-8.3765996,-0.15577064,-0.77795143,0},
{7,190,5.8511597,-6.3134055,-7.4735617,-0.1642064,-1.0370876,0},
{7,192,9.4023552,-6.765337,-5.5740962,-0.14089379,-1.3541502,0},
{7,194,15.019226,-7.9649725,-2.6782031,-0.085832801,-1.7291393,0},
{7,196,20.636097,-9.164608,0.21768996,-0.030771816,-2.1041284,0},
{7,198,21.664852,-8.7607865,-0.33074583,-0.0078747589,-2.1580765,0},
{7,200,22.693607,-8.3569651,-0.87918162,0.015022298,-2.2120247,0},
{7,202,24.561131,-6.7483525,0.84792078,0.065412447,-2.1962225,0},
{7,204,25.597307,-5.0565995,4.2721072,0.11580259,-2.1804205,0},
{7,206,26.049942,-4.2219926,5.9392563,0.14099766,-2.1725194,0},
{7,208,25.919037,-4.244532,5.849368,0.14099766,-2.1725194,0},
{7,210,25.813629,-4.2626813,5.7769873,0.14099766,-2.1725194,0},
{7,212,25.733717,-4.2764406,5.7221143,0.14099766,-2.1725194,0},
{7,214,25.653805,-4.2901999,5.6672413,0.14099766,-2.1725194,0},
{7,216,25.667374,-4.2878636,5.6765585,0.14099766,-2.1725194,0},
{7,218,25.774423,-4.2694318,5.7500658,0.14099766,-2.1725194,0},
{7,220,25.881472,-4.2509999,5.8235731,0.14099766,-2.1725194,0},
{7,222,25.801747,-4.2647271,5.7688284,0.14099766,-2.1725194,0},
{7,224,25.722022,-4.2784543,5.7140837,0.14099766,-2.1725194,0},
{7,226,25.642297,-4.2921815,5.659339,0.14099766,-2.1725194,0},
{7,228,25.641795,-4.2922679,5.6589946,0.14099766,-2.1725194,0},
{7,230,25.720518,-4.2787134,5.7130506,0.14099766,-2.1725194,0},
{7,232,25.79924,-4.265159,5.7671067,0.14099766,-2.1725194,0},
{7,234,25.877962,-4.2516046,5.8211627,0.14099766,-2.1725194,0},
{7,236,25.812523,-4.2628719,5.7762275,0.14099766,-2.1725194,0},
{7,238,25.747084,-4.2741392,5.7312922,0.14099766,-2.1725194,0},
{7,240,25.681644,-4.2854066,5.686357,0.14099766,-2.1725194,0},
{7,242,25.730241,-4.2770392,5.719727,0.14099766,-2.1725194,0},
{7,244,25.778837,-4.2686718,5.7530971,0.14099766,-2.1725194,0},
{7,246,25.827434,-4.2603044,5.7864671,0.14099766,-2.1725194,0},
{7,248,25.839278,-4.258265,5.7946003,0.14099766,-2.1725194,0},
{7,250,25.814371,-4.2625537,5.7774967,0.14099766,-2.1725194,0},
{7,252,25.789463,-4.2668424,5.7603931,0.14099766,-2.1725194,0},
{7,254,25.764555,-4.271131,5.7432895,0.14099766,-2.1725194,0},
{7,256,25.824953,-4.2607316,5.784763,0.14099766,-2.1725194,0},
{7,258,25.885351,-4.2503322,5.8262365,0.14099766,-2.1725194,0},
{7,260,25.945749,-4.2399328,5.86771,0.14099766,-2.1725194,0},
{7,262,25.941156,-4.2407237,5.864556,0.14099766,-2.1725194,0},
{7,264,25.871571,-4.2527048,5.8167744,0.14099766,-2.1725194,0},
{7,266,25.801986,-4.2646859,5.7689928,0.14099766,-2.1725194,0},
{7,268,25.732401,-4.2766671,5.7212113,0.14099766,-2.1725194,0},
{7,270,25.730544,-4.2769868,5.7199358,0.14099766,-2.1725194,0},
{7,272,25.796414,-4.2656453,5.7651664,0.14099766,-2.1725194,0},
{7,274,25.862283,-4.2543037,5.810397,0.14099766,-2.1725194,0},
{7,276,25.928153,-4.2429621,5.8556277,0.14099766,-2.1725194,0},
{7,278,25.94483,-4.2400908,5.8670788,0.14099766,-2.1725194,0},
{7,280,25.912313,-4.2456897,5.8447506,0.14099766,-2.1725194,0},
{7,282,25.879796,-4.2512886,5.8224223,0.14099766,-2.1725194,0},
{7,284,25.847279,-4.2568875,5.8000941,0.14099766,-2.1725194,0},
{7,286,25.86769,-4.2533731,5.8141099,0.14099766,-2.1725194,0},
{7,288,25.94103,-4.2407453,5.8644697,0.14099766,-2.1725194,0},
{7,290,26.01437,-4.2281176,5.9148296,0.14099766,-2.1725194,0},
{7,292,26.087709,-4.2154899,5.9651895,0.14099766,-2.1725194,0},
{7,294,26.04652,-4.2225819,5.9369062,0.14099766,-2.1725194,0},
{7,296,26.005331,-4.2296739,5.908623,0.14099766,-2.1725194,0},
{7,298,25.964142,-4.2367659,5.8803397,0.14099766,-2.1725194,0},
{7,300,25.922953,-4.2438579,5.8520565,0.14099766,-2.1725194,0},
{7,302,26.021379,-4.2269106,5.9196429,0.14099766,-2.1725194,0},
{7,304,26.119806,-4.2099633,5.9872293,0.14099766,-2.1725194,0},
{7,306,26.218233,-4.1930161,6.0548158,0.14099766,-2.1725194,0},
{7,308,26.165419,-4.2021096,6.0185501,0.14099766,-2.1725194,0},
{7,310,26.112605,-4.2112032,5.9822845,0.14099766,-2.1725194,0},
{7,312,26.059791,-4.2202967,5.9460188,0.14099766,-2.1725194,0},
{7,314,26.063711,-4.2196217,5.9487108,0.14099766,-2.1725194,0},
{7,316,26.124366,-4.2091782,5.9903605,0.14099766,-2.1725194,0},
{7,318,26.18502,-4.1987347,6.0320102,0.14099766,-2.1725194,0},
{7,320,26.196732,-4.1967182,6.0400522,0.14099766,-2.1725194,0},
{7,322,26.159501,-4.2031286,6.0144867,0.14099766,-2.1725194,0},
{7,324,26.12227,-4.2095391,5.9889212,0.14099766,-2.1725194,0},
{7,326,26.085039,-4.2159496,5.9633557,0.14099766,-2.1725194,0},
{7,328,26.11568,-4.2106737,5.9843963,0.14099766,-2.1725194,0},
{7,330,26.214194,-4.1937115,6.0520429,0.14099766,-2.1725194,0},
{7,332,26.312708,-4.1767492,6.1196895,0.14099766,-2.1725194,0},
{7,334,26.200103,-4.1961379,6.0423667,0.14099766,-2.1725194,0},
{7,336,26.087498,-4.2155266,5.965044,0.14099766,-2.1725194,0},
{7,338,26.145918,-4.2054676,6.0051592,0.14099766,-2.1725194,0},
{7,340,26.204338,-4.1954087,6.0452745,0.14099766,-2.1725194,0},
{7,342,26.262757,-4.1853497,6.0853897,0.14099766,-2.1725194,0},
{7,344,26.263346,-4.1852483,6.0857944,0.14099766,-2.1725194,0},
{7,346,26.206105,-4.1951043,6.0464885,0.14099766,-2.1725194,0},
{7,348,26.148863,-4.2049603,6.0071826,0.14099766,-2.1725194,0},
{7,350,26.172086,-4.2009617,6.0231291,0.14099766,-2.1725194,0},
{7,352,26.195309,-4.1969632,6.0390757,0.14099766,-2.1725194,0},
{7,354,26.218533,-4.1929646,6.0550222,0.14099766,-2.1725194,0},
{7,356,26.177277,-4.2000679,6.0266935,0.14099766,-2.1725194,0},
{7,358,26.136022,-4.2071712,5.9983648,0.14099766,-2.1725194,0},
{7,360,11.468645,-13.703092,-47.822708,0.10958175,-1.7187338,0},
{7,362,11.458179,-13.704256,-47.824268,0.10958175,-1.7187338,0},
{7,364,11.447713,-13.70542,-47.825828,0.10958175,-1.7187338,0},
{7,366,11.437246,-13.706584,-47.827387,0.10958175,-1.7187338,0},
{7,368,11.42678,-13.707749,-47.828947,0.10958175,-1.7187338,0},
{7,370,11.416314,-13.708913,-47.830507,0.10958175,-1.7187338,0},
{7,372,11.405847,-13.710077,-47.832067,0.10958175,-1.7187338,0},
{7,374,11.395381,-13.711241,-47.833626,0.10958175,-1.7187338,0},
{7,376,11.384915,-13.712405,-47.835186,0.10958175,-1.7187338,0},
{7,378,11.374449,-13.71357,-47.836746,0.10958175,-1.7187338,0},
{7,380,11.363982,-13.714734,-47.838306,0.10958175,-1.7187338,0},
{7,382,11.353516,-13.715898,-47.839865,0.10958175,-1.7187338,0},
{7,384,11.34305,-13.717062,-47.841425,0.10958175,-1.7187338,0},
{7,386,11.332584,-13.718227,-47.842985,0.10958175,-1.7187338,0},
{7,388,11.322117,-13.719391,-47.844545,0.10958175,-1.7187338,0},
{7,390,11.311651,-13.720555,-47.846105,0.10958175,-1.7187338,0},
{7,392,11.301185,-13.721719,-47.847664,0.10958175,-1.7187338,0},
{7,394,11.290719,-13.722883,-47.849224,0.10958175,-1.7187338,0},
{7,396,11.280252,-13.724048,-47.850784,0.10958175,-1.7187338,0},
{7,398,11.269786,-13.725212,-47.852344,0.10958175,-1.7187338,0},
{7,400,11.25932,-13.726376,-47.853903,0.10958175,-1.7187338,0},
{7,402,11.248853,-13.72754,-47.855463,0.10958175,-1.7187338,0},
{7,404,11.238387,-13.728705,-47.857023,0.10958175,-1.7187338,0},
{7,406,11.227921,-13.729869,-47.858583,0.10958175,-1.7187338,0},
{7,408,11.217455,-13.731033,-47.860142,0.10958175,-1.7187338,0},
{7,410,11.206988,-13.732197,-47.861702,0.10958175,-1.7187338,0},
{7,412,11.196522,-13.733362,-47.863262,0.10958175,-1.7187338,0},
{7,414,11.186056,-13.734526,-47.864822,0.10958175,-1.7187338,0},
{7,416,11.17559,-13.73569,-47.866381,0.10958175,-1.7187338,0},
{7,418,11.165123,-13.736854,-47.867941,0.10958175,-1.7187338,0},
{7,420,-0.58327204,-36.71291,-62.849079,0.15146965,-3.1080158,0},
{7,422,-0.26142607,-34.647426,-59.820567,0.15146965,-3.1080158,0},
{7,424,0.060419897,-32.581943,-56.792055,0.15146965,-3.1080158,0},
{7,426,0.38226587,-30.51646,-53.763543,0.15146965,-3.1080158,0},
{7,428,0.70411183,-28.450976,-50.735031,0.15146965,-3.1080158,0},
{7,430,1.0259578,-26.385493,-47.706519,0.15146965,-3.1080158,0},
{7,432,1.3478038,-24.32001,-44.678007,0.15146965,-3.1080158,0},
{7,434,1.6696497,-22.254526,-41.649495,0.15146965,-3.1080158,0},
{7,436,1.8096992,-21.316693,-40.756671,0.15146965,-3.1080158,0},
{7,438,1.767952,-21.50651,-41.999537,0.15146965,-3.1080158,0},
{7,440,1.7262049,-21.696327,-43.242402,0.15146965,-3.1080158,0},
{7,442,1.7420361,-21.624345,-42.771085,0.15146965,-3.1080158,0},
{7,444,1.8154457,-21.290565,-40.585587,0.15146965,-3.1080158,0},
{7,446,1.8888553,-20.956785,-38.400089,0.15146965,-3.1080158,0},
{7,448,1.9405555,-20.911704,-40.610104,0.15146965,-3.1080158,0},
{7,450,1.9922557,-20.866623,-42.820118,0.15146965,-3.1080158,0},
{7,452,2.0255512,-20.936972,-43.871552,0.15146965,-3.1080158,0},
{7,454,2.0404422,-21.122753,-43.764404,0.15146965,-3.1080158,0},
{7,456,2.0553331,-21.308534,-43.657257,0.15146965,-3.1080158,0},
{7,458,2.070224,-21.494314,-43.55011,0.15146965,-3.1080158,0},
{7,460,1.9121075,-21.164554,-43.515886,0.15146965,-3.1080158,0},
{7,462,1.753991,-20.834794,-43.481662,0.15146965,-3.1080158,0},
{7,464,1.8185055,-20.707749,-43.423957,0.15146965,-3.1080158,0},
{7,466,2.105651,-20.78342,-43.342771,0.15146965,-3.1080158,0},
{7,468,2.1678077,-20.714411,-43.276124,0.15146965,-3.1080158,0},
{7,470,2.0049758,-20.500723,-43.224017,0.15146965,-3.1080158,0},
{7,472,1.8421439,-20.287035,-43.171909,0.15146965,-3.1080158,0},
{7,474,2.0619618,-20.312645,-43.096106,0.15146965,-3.1080158,0},
{7,476,2.2817798,-20.338255,-43.020302,0.15146965,-3.1080158,0},
{7,478,2.3285458,-20.807195,-43.966925,0.15146965,-3.1080158,0},
{7,480,2.3753119,-21.276134,-44.913548,0.15146965,-3.1080158,0},
{7,482,2.3846984,-20.817145,-43.988073,0.15146965,-3.1080158,0},
{7,484,2.3940849,-20.358156,-43.062599,0.15146965,-3.1080158,0},
{7,486,1.9697056,-20.355601,-42.957701,0.15146965,-3.1080158,0},
{7,488,1.5453264,-20.353046,-42.852802,0.15146965,-3.1080158,0},
{7,490,1.60586,-20.642715,-44.043989,0.15146965,-3.1080158,0},
{7,492,1.6663936,-20.932384,-45.235176,0.15146965,-3.1080158,0},
{7,494,1.5502602,-21.469678,-46.899837,0.15146965,-3.1080158,0},
{7,496,1.4341269,-22.006971,-48.564499,0.15146965,-3.1080158,0},
{7,498,1.370635,-22.465294,-49.755537,0.15146965,-3.1080158,0},
{7,500,1.3071432,-22.923616,-50.946575,0.15146965,-3.1080158,0},
{7,502,1.5469847,-22.036751,-47.97221,0.15146965,-3.1080158,0},
{7,504,1.7868263,-21.149885,-44.997845,0.15146965,-3.1080158,0},
{7,506,1.8137366,-21.863102,-47.486317,0.15146965,-3.1080158,0},
{7,508,1.840647,-22.576319,-49.974789,0.15146965,-3.1080158,0},
{7,510,1.7965824,-22.232225,-49.482829,0.15146965,-3.1080158,0},
{7,512,1.7525178,-21.888132,-48.990868,0.15146965,-3.1080158,0},
{7,514,1.7138895,-21.790319,-49.063039,0.15146965,-3.1080158,0},
{7,516,1.6806973,-21.938787,-49.699341,0.15146965,-3.1080158,0},
{7,518,1.6475052,-22.087254,-50.335642,0.15146965,-3.1080158,0},
{7,520,1.6675182,-21.993807,-49.38796,0.15146965,-3.1080158,0},
{7,522,1.7407363,-21.658446,-46.856293,0.15146965,-3.1080158,0},
{7,524,1.8139545,-21.323085,-44.324626,0.15146965,-3.1080158,0},
{7,526,1.8139729,-21.275051,-42.893653,0.15146965,-3.1080158,0},
{7,528,1.7407917,-21.514343,-42.563374,0.15146965,-3.1080158,0},
{7,530,1.6676105,-21.753635,-42.233095,0.15146965,-3.1080158,0},
{7,532,1.6610189,-21.755156,-39.461149,0.15146965,-3.1080158,0},
{7,534,1.7210169,-21.518904,-34.247538,0.15146965,-3.1080158,0},
{7,536,1.7810148,-21.282652,-29.033926,0.15146965,-3.1080158,0},
{7,538,1.8909105,-21.02824,-31.282431,0.15146965,-3.1080158,0},
{7,540,2.0008061,-20.773828,-33.530937,0.15146965,-3.1080158,0},
{7,542,1.9994586,-20.790412,-33.525202,0.15146965,-3.1080158,0},
{7,544,1.886868,-21.077994,-31.265226,0.15146965,-3.1080158,0},
{7,546,1.8370579,-21.221062,-29.942166,0.15146965,-3.1080158,0},
{7,548,1.8500283,-21.219616,-29.556022,0.15146965,-3.1080158,0},
{7,550,1.8629986,-21.218171,-29.169878,0.15146965,-3.1080158,0},
{7,552,1.875969,-21.216725,-28.783733,0.15146965,-3.1080158,0},
{7,554,1.8889394,-21.21528,-28.397589,0.15146965,-3.1080158,0},
{7,556,1.9019098,-21.213834,-28.011445,0.15146965,-3.1080158,0},
{7,558,1.9148801,-21.212388,-27.6253,0.15146965,-3.1080158,0},
{7,560,1.9278505,-21.210943,-27.239156,0.15146965,-3.1080158,0},
{7,562,1.9408209,-21.209497,-26.853011,0.15146965,-3.1080158,0},
{7,564,1.9537912,-21.208052,-26.466867,0.15146965,-3.1080158,0},
{7,566,1.9667616,-21.206606,-26.080723,0.15146965,-3.1080158,0},
{7,568,1.979732,-21.205161,-25.694578,0.15146965,-3.1080158,0},
{7,570,1.9927024,-21.203715,-25.308434,0.15146965,-3.1080158,0},
{7,572,2.0056727,-21.202269,-24.922289,0.15146965,-3.1080158,0},
{7,574,2.0186431,-21.200824,-24.536145,0.15146965,-3.1080158,0},
{7,576,2.0316135,-21.199378,-24.150001,0.15146965,-3.1080158,0},
{7,578,2.0445838,-21.197933,-23.763856,0.15146965,-3.1080158,0},
{7,580,2.0575542,-21.196487,-23.377712,0.15146965,-3.1080158,0},
{7,582,2.0705246,-21.195042,-22.991567,0.15146965,-3.1080158,0},
{7,584,2.0834949,-21.193596,-22.605423,0.15146965,-3.1080158,0},
{7,586,2.0964653,-21.19215,-22.219279,0.15146965,-3.1080158,0},
{7,588,2.1094357,-21.190705,-21.833134,0.15146965,-3.1080158,0},
{7,590,2.1224061,-21.189259,-21.44699,0.15146965,-3.1080158,0},
{7,592,2.1353764,-21.187814,-21.060846,0.15146965,-3.1080158,0},
{7,594,2.1483468,-21.186368,-20.674701,0.15146965,-3.1080158,0},
{7,596,2.1613172,-21.184923,-20.288557,0.15146965,-3.1080158,0},
{7,598,2.1742875,-21.183477,-19.902412,0.15146965,-3.1080158,0},
{7,600,2.1872579,-21.182031,-19.516268,0.15146965,-3.1080158,0},
{7,602,2.2002283,-21.180586,-19.130124,0.15146965,-3.1080158,0},
{7,604,2.2131986,-21.17914,-18.743979,0.15146965,-3.1080158,0},
{7,606,2.226169,-21.177695,-18.357835,0.15146965,-3.1080158,0},
{7,608,2.2391394,-21.176249,-17.97169,0.15146965,-3.1080158,0},
{7,610,2.2521098,-21.174804,-17.585546,0.15146965,-3.1080158,0},
{7,612,2.2650801,-21.173358,-17.199402,0.15146965,-3.1080158,0},
{7,614,2.2780505,-21.171912,-16.813257,0.15146965,-3.1080158,0},
{7,616,2.2910209,-21.170467,-16.427113,0.15146965,-3.1080158,0},
{7,618,2.3039912,-21.169021,-16.040969,0.15146965,-3.1080158,0},
{7,620,2.3169616,-21.167576,-15.654824,0.15146965,-3.1080158,0},
{7,622,2.329932,-21.16613,-15.26868,0.15146965,-3.1080158,0},
{7,624,2.3429023,-21.164685,-14.882535,0.15146965,-3.1080158,0},
{7,626,2.3558727,-21.163239,-14.496391,0.15146965,-3.1080158,0},
{7,628,2.3688431,-21.161793,-14.110247,0.15146965,-3.1080158,0},
{7,630,2.3818135,-21.160348,-13.724102,0.15146965,-3.1080158,0},
{7,632,2.3947838,-21.158902,-13.337958,0.15146965,-3.1080158,0},
{7,634,2.4077542,-21.157457,-12.951813,0.15146965,-3.1080158,0},
{7,636,2.4207246,-21.156011,-12.565669,0.15146965,-3.1080158,0},
{7,638,2.4336949,-21.154566,-12.179525,0.15146965,-3.1080158,0},
{7,640,2.4466653,-21.15312,-11.79338,0.15146965,-3.1080158,0},
{7,642,2.4596357,-21.151674,-11.407236,0.15146965,-3.1080158,0},
{7,644,2.472606,-21.150229,-11.021091,0.15146965,-3.1080158,0},
{7,646,2.4855764,-21.148783,-10.634947,0.15146965,-3.1080158,0},
{7,648,2.4985468,-21.147338,-10.248803,0.15146965,-3.1080158,0},
{7,650,2.5115172,-21.145892,-9.8626583,0.15146965,-3.1080158,0},
{7,652,2.5244875,-21.144447,-9.4765139,0.15146965,-3.1080158,0},
{7,654,2.5374579,-21.143001,-9.0903696,0.15146965,-3.1080158,0},
{7,656,2.5504283,-21.141555,-8.7042252,0.15146965,-3.1080158,0},
{7,658,2.5633986,-21.14011,-8.3180808,0.15146965,-3.1080158,0},
{8,0,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,2,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,4,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,6,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,8,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,10,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,12,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,14,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,16,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,18,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,20,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,22,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,24,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,26,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,28,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,30,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,32,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,34,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,36,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,38,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,40,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,42,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,44,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,46,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,48,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,50,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,52,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,54,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,56,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,58,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,60,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,62,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,64,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,66,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,68,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,70,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,72,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,74,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,76,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,78,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,80,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,82,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,84,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,86,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,88,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,90,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,92,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,94,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,96,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,98,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,100,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,102,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,104,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,106,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,108,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,110,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,112,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,114,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,116,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,118,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,120,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,122,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,124,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,126,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,128,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,130,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,132,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,134,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,136,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,138,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,140,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,142,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,144,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,146,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,148,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,150,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,152,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,154,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,156,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,158,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,160,3.1413713,-53.258816,-20.803627,-0.031415928,-0.14660765,4.383837e-19},
{8,162,3.2173887,-53.275297,-20.983749,-0.031997704,-0.14932261,4.6315134e-19},
{8,164,3.2934062,-53.291778,-21.163872,-0.032579481,-0.15203757,4.8791898e-19},
{8,166,3.3694236,-53.308259,-21.343994,-0.033161257,-0.15475252,5.1268661e-19},
{8,168,3.4454411,-53.32474,-21.524116,-0.033743033,-0.15746748,5.3745425e-19},
{8,170,3.5214585,-53.341221,-21.704238,-0.03432481,-0.16018244,5.6222189e-19},
{8,172,3.597476,-53.357702,-21.884361,-0.034906586,-0.16289739,5.8698952e-19},
{8,174,3.6734935,-53.374183,-22.064483,-0.035488362,-0.16561235,6.1175716e-19},
{8,176,3.7495109,-53.390664,-22.244605,-0.036070139,-0.16832731,6.365248e-19},
{8,178,3.8255284,-53.407145,-22.424727,-0.036651915,-0.17104226,6.6129244e-19},
{8,180,3.9015458,-53.423626,-22.60485,-0.037233691,-0.17375722,6.8606007e-19},
{8,182,3.9775633,-53.440106,-22.784972,-0.037815468,-0.17647218,7.1082771e-19},
{8,184,4.0535808,-53.456587,-22.965094,-0.038397244,-0.17918713,7.3559535e-19},
{8,186,4.1295982,-53.473068,-23.145217,-0.03897902,-0.18190209,7.6036298e-19},
{8,188,4.2056157,-53.489549,-23.325339,-0.039560796,-0.18461705,7.8513062e-19},
{8,190,4.2816331,-53.50603,-23.505461,-0.040142573,-0.187332,8.0989826e-19},
{8,192,4.3576506,-53.522511,-23.685583,-0.040724349,-0.19004696,8.346659e-19},
{8,194,4.4336681,-53.538992,-23.865706,-0.041306125,-0.19276192,8.5943353e-19},
{8,196,4.5096855,-53.555473,-24.045828,-0.041887902,-0.19547687,8.8420117e-19},
{8,198,4.5555392,-53.460185,-24.284273,-0.041887902,-0.19547687,8.8420117e-19},
{8,200,4.601393,-53.364897,-24.522718,-0.041887902,-0.19547687,8.8420117e-19},
{8,202,4.6472467,-53.269608,-24.761164,-0.041887902,-0.19547687,8.8420117e-19},
{8,204,4.6931004,-53.17432,-24.999609,-0.041887902,-0.19547687,8.8420117e-19},
{8,206,4.7389541,-53.079031,-25.238054,-0.041887902,-0.19547687,8.8420117e-19},
{8,208,4.7848078,-52.983743,-25.4765,-0.041887902,-0.19547687,8.8420117e-19},
{8,210,4.8306615,-52.888454,-25.714945,-0.041887902,-0.19547687,8.8420117e-19},
{8,212,4.8765153,-52.793166,-25.95339,-0.041887902,-0.19547687,8.8420117e-19},
{8,214,4.922369,-52.697878,-26.191835,-0.041887902,-0.19547687,8.8420117e-19},
{8,216,4.9682227,-52.602589,-26.430281,-0.041887902,-0.19547687,8.8420117e-19},
{8,218,5.0140764,-52.507301,-26.668726,-0.041887902,-0.19547687,8.8420117e-19},
{8,220,5.0599301,-52.412012,-26.907171,-0.041887902,-0.19547687,8.8420117e-19},
{8,222,5.1057838,-52.316724,-27.145617,-0.041887902,-0.19547687,8.8420117e-19},
{8,224,5.1516376,-52.221436,-27.384062,-0.041887902,-0.19547687,8.8420117e-19},
{8,226,5.1516376,-52.221436,-27.384062,-0.041887902,-0.19547687,8.8420117e-19},
{8,228,5.1516376,-52.221436,-27.384062,-0.041887902,-0.19547687,8.8420117e-19},
{8,230,5.1516376,-52.221436,-27.384062,-0.041887902,-0.19547687,8.8420117e-19},
{8,232,5.1516376,-52.221436,-27.384062,-0.041887902,-0.19547687,8.8420117e-19},
{8,234,5.1516376,-52.221436,-27.384062,-0.041887902,-0.19547687,8.8420117e-19},
{8,236,5.1516376,-52.221436,-27.384062,-0.041887902,-0.19547687,8.8420117e-19},
{8,238,5.1516376,-52.221436,-27.384062,-0.041887902,-0.19547687,8.8420117e-19},
{8,240,-11.369158,-29.419794,-12.406284,-0.96342176,0.71209431,-7.3330931e-17},
{8,242,-11.400591,-29.489008,-12.4427,-0.96342176,0.71209431,-7.3330931e-17},
{8,244,-11.432024,-29.558223,-12.479115,-0.96342176,0.71209431,-7.3330931e-17},
{8,246,-11.463457,-29.627437,-12.515531,-0.96342176,0.71209431,-7.3330931e-17},
{8,248,-11.49489,-29.696651,-12.551946,-0.96342176,0.71209431,-7.3330931e-17},
{8,250,-11.526323,-29.765866,-12.588361,-0.96342176,0.71209431,-7.3330931e-17},
{8,252,-11.557755,-29.83508,-12.624777,-0.96342176,0.71209431,-7.3330931e-17},
{8,254,-11.589188,-29.904294,-12.661192,-0.96342176,0.71209431,-7.3330931e-17},
{8,256,-11.620621,-29.973509,-12.697608,-0.96342176,0.71209431,-7.3330931e-17},
{8,258,-11.652054,-30.042723,-12.734023,-0.96342176,0.71209431,-7.3330931e-17},
{8,260,-11.683487,-30.111937,-12.770438,-0.96342176,0.71209431,-7.3330931e-17},
{8,262,-11.71492,-30.181152,-12.806854,-0.96342176,0.71209431,-7.3330931e-17},
{8,264,-11.746353,-30.250366,-12.843269,-0.96342176,0.71209431,-7.3330931e-17},
{8,266,-11.777786,-30.31958,-12.879685,-0.96342176,0.71209431,-7.3330931e-17},
{8,268,-11.809219,-30.388795,-12.9161,-0.96342176,0.71209431,-7.3330931e-17},
{8,270,-11.840652,-30.458009,-12.952516,-0.96342176,0.71209431,-7.3330931e-17},
{8,272,-11.872085,-30.527223,-12.988931,-0.96342176,0.71209431,-7.3330931e-17},
{8,274,-11.903518,-30.596438,-13.025346,-0.96342176,0.71209431,-7.3330931e-17},
{8,276,-11.934951,-30.665652,-13.061762,-0.96342176,0.71209431,-7.3330931e-17},
{8,278,-11.966384,-30.734866,-13.098177,-0.96342176,0.71209431,-7.3330931e-17},
{8,280,-11.997817,-30.804081,-13.134593,-0.96342176,0.71209431,-7.3330931e-17},
{8,282,-12.02925,-30.873295,-13.171008,-0.96342176,0.71209431,-7.3330931e-17},
{8,284,-12.060683,-30.942509,-13.207423,-0.96342176,0.71209431,-7.3330931e-17},
{8,286,-12.092116,-31.011724,-13.243839,-0.96342176,0.71209431,-7.3330931e-17},
{8,288,-12.123549,-31.080938,-13.280254,-0.96342176,0.71209431,-7.3330931e-17},
{8,290,-12.139265,-31.115545,-13.298462,-0.96342176,0.71209431,-7.3330931e-17},
{8,292,-12.139265,-31.115545,-13.298462,-0.96342176,0.71209431,-7.3330931e-17},
{8,294,-12.139265,-31.115545,-13.298462,-0.96342176,0.71209431,-7.3330931e-17},
{8,296,-12.139265,-31.115545,-13.298462,-0.96342176,0.71209431,-7.3330931e-17},
{8,298,-12.139265,-31.115545,-13.298462,-0.96342176,0.71209431,-7.3330931e-17},
{8,300,-12.139265,-31.115545,-13.298462,-0.96342176,0.71209431,-7.3330931e-17},
{8,302,-12.139265,-31.115545,-13.298462,-0.96342176,0.71209431,-7.3330931e-17},
{8,304,-12.139265,-31.115545,-13.298462,-0.96342176,0.71209431,-7.3330931e-17},
{8,306,-12.139265,-31.115545,-13.298462,-0.96342176,0.71209431,-7.3330931e-17},
{8,308,-12.139265,-31.115545,-13.298462,-0.96342176,0.71209431,-7.3330931e-17},
{8,310,-12.139265,-31.115545,-13.298462,-0.96342176,0.71209431,-7.3330931e-17},
{8,312,-12.139265,-31.115545,-13.298462,-0.96342176,0.71209431,-7.3330931e-17},
{8,314,-12.139265,-31.115545,-13.298462,-0.96342176,0.71209431,-7.3330931e-17},
{8,316,-12.139265,-31.115545,-13.298462,-0.96342176,0.71209431,-7.3330931e-17},
{8,318,-12.139265,-31.115545,-13.298462,-0.96342176,0.71209431,-7.3330931e-17},
{8,320,-12.139265,-31.115545,-13.298462,-0.96342176,0.71209431,-7.3330931e-17},
{8,322,-12.139265,-31.115545,-13.298462,-0.96342176,0.71209431,-7.3330931e-17},
{8,324,-12.139265,-31.115545,-13.298462,-0.96342176,0.71209431,-7.3330931e-17},
{8,326,-12.139265,-31.115545,-13.298462,-0.96342176,0.71209431,-7.3330931e-17},
{8,328,-12.139265,-31.115545,-13.298462,-0.96342176,0.71209431,-7.3330931e-17},
{8,330,-12.139265,-31.115545,-13.298462,-0.96342176,0.71209431,-7.3330931e-17},
{8,332,-12.139265,-31.115545,-13.298462,-0.96342176,0.71209431,-7.3330931e-17},
{8,334,-12.139265,-31.115545,-13.298462,-0.96342176,0.71209431,-7.3330931e-17},
{8,336,-12.139265,-31.115545,-13.298462,-0.96342176,0.71209431,-7.3330931e-17},
{8,338,-12.139265,-31.115545,-13.298462,-0.96342176,0.71209431,-7.3330931e-17},
{8,340,-12.139265,-31.115545,-13.298462,-0.96342176,0.71209431,-7.3330931e-17},
{8,342,-12.139265,-31.115545,-13.298462,-0.96342176,0.71209431,-7.3330931e-17},
{8,344,-12.139265,-31.115545,-13.298462,-0.96342176,0.71209431,-7.3330931e-17},
{8,346,-12.139265,-31.115545,-13.298462,-0.96342176,0.71209431,-7.3330931e-17},
{8,348,-12.139265,-31.115545,-13.298462,-0.96342176,0.71209431,-7.3330931e-17},
{8,350,-12.139265,-31.115545,-13.298462,-0.96342176,0.71209431,-7.3330931e-17},
{8,352,-12.139265,-31.115545,-13.298462,-0.96342176,0.71209431,-7.3330931e-17},
{8,354,-12.139265,-31.115545,-13.298462,-0.96342176,0.71209431,-7.3330931e-17},
{8,356,-12.139265,-31.115545,-13.298462,-0.96342176,0.71209431,-7.3330931e-17},
{8,358,-12.139265,-31.115545,-13.298462,-0.96342176,0.71209431,-7.3330931e-17},
{8,360,-2.740387,-10.757452,12.913386,-0.84823,2.750639,0},
{8,362,-2.7365215,-10.760939,12.823694,-0.84852361,2.7518786,0},
{8,364,-2.7326561,-10.764425,12.734002,-0.84881722,2.7531183,0},
{8,366,-2.7287907,-10.767912,12.64431,-0.84911083,2.754358,0},
{8,368,-2.7249252,-10.771399,12.554617,-0.84940443,2.7555976,0},
{8,370,-2.7210598,-10.774885,12.464925,-0.84969804,2.7568373,0},
{8,372,-2.7171944,-10.778372,12.375233,-0.84999165,2.758077,0},
{8,374,-2.713329,-10.781859,12.285541,-0.85028525,2.7593167,0},
{8,376,-2.7094635,-10.785345,12.195848,-0.85057886,2.7605563,0},
{8,378,-2.7055981,-10.788832,12.106156,-0.85087247,2.761796,0},
{8,380,-2.7017327,-10.792319,12.016464,-0.85116607,2.7630357,0},
{8,382,-2.6978672,-10.795805,11.926772,-0.85145968,2.7642754,0},
{8,384,-2.6940018,-10.799292,11.83708,-0.85175329,2.765515,0},
{8,386,-2.6901364,-10.802779,11.747387,-0.85204689,2.7667547,0},
{8,388,-2.686271,-10.806265,11.657695,-0.8523405,2.7679944,0},
{8,390,-2.6824055,-10.809752,11.568003,-0.85263411,2.769234,0},
{8,392,-2.6785401,-10.813239,11.478311,-0.85292771,2.7704737,0},
{8,394,-2.6746747,-10.816725,11.388618,-0.85322132,2.7717134,0},
{8,396,-2.6708092,-10.820212,11.298926,-0.85351493,2.7729531,0},
{8,398,-2.6669438,-10.823699,11.209234,-0.85380854,2.7741927,0},
{8,400,-2.6630784,-10.827185,11.119542,-0.85410214,2.7754324,0},
{8,402,-2.659213,-10.830672,11.029849,-0.85439575,2.7766721,0},
{8,404,-2.6553475,-10.834159,10.940157,-0.85468936,2.7779117,0},
{8,406,-2.6514821,-10.837645,10.850465,-0.85498296,2.7791514,0},
{8,408,-2.6476167,-10.841132,10.760773,-0.85527657,2.7803911,0},
{8,410,-2.6437512,-10.844619,10.67108,-0.85557018,2.7816308,0},
{8,412,-2.6398858,-10.848105,10.581388,-0.85586378,2.7828704,0},
{8,414,-2.6360204,-10.851592,10.491696,-0.85615739,2.7841101,0},
{8,416,-2.6321549,-10.855078,10.402004,-0.856451,2.7853498,0},
{8,418,-2.6282895,-10.858565,10.312311,-0.8567446,2.7865894,0},
{8,420,-2.6244241,-10.862052,10.222619,-0.85703821,2.7878291,0},
{8,422,-2.6205587,-10.865538,10.132927,-0.85733182,2.7890688,0},
{8,424,-2.6166932,-10.869025,10.043235,-0.85762543,2.7903085,0},
{8,426,-2.6128278,-10.872512,9.9535426,-0.85791903,2.7915481,0},
{8,428,-2.6089624,-10.875998,9.8638503,-0.85821264,2.7927878,0},
{8,430,-2.6050969,-10.879485,9.7741581,-0.85850625,2.7940275,0},
{8,432,-2.6012315,-10.882972,9.6844658,-0.85879985,2.7952671,0},
{8,434,-2.5973661,-10.886458,9.5947736,-0.85909346,2.7965068,0},
{8,436,-2.5935007,-10.889945,9.5050814,-0.85938707,2.7977465,0},
{8,438,-2.5896352,-10.893432,9.4153891,-0.85968067,2.7989862,0},
{8,440,-2.5857698,-10.896918,9.3256969,-0.85997428,2.8002258,0},
{8,442,-2.5819044,-10.900405,9.2360047,-0.86026789,2.8014655,0},
{8,444,-2.5780389,-10.903892,9.1463124,-0.86056149,2.8027052,0},
{8,446,-2.5741735,-10.907378,9.0566202,-0.8608551,2.8039449,0},
{8,448,-2.5703081,-10.910865,8.966928,-0.86114871,2.8051845,0},
{8,450,-2.5664427,-10.914352,8.8772357,-0.86144232,2.8064242,0},
{8,452,-2.5625772,-10.917838,8.7875435,-0.86173592,2.8076639,0},
{8,454,-2.5587118,-10.921325,8.6978512,-0.86202953,2.8089035,0},
{8,456,-2.5548464,-10.924812,8.608159,-0.86232314,2.8101432,0},
{8,458,-2.5509809,-10.928298,8.5184668,-0.86261674,2.8113829,0},
{8,460,-2.5471155,-10.931785,8.4287745,-0.86291035,2.8126226,0},
{8,462,-2.5432501,-10.935272,8.3390823,-0.86320396,2.8138622,0},
{8,464,-2.5393846,-10.938758,8.2493901,-0.86349756,2.8151019,0},
{8,466,-2.5355192,-10.942245,8.1596978,-0.86379117,2.8163416,0},
{8,468,-2.5316538,-10.945732,8.0700056,-0.86408478,2.8175812,0},
{8,470,-2.5277884,-10.949218,7.9803134,-0.86437838,2.8188209,0},
{8,472,-2.5239229,-10.952705,7.8906211,-0.86467199,2.8200606,0},
{8,474,-2.5200575,-10.956192,7.8009289,-0.8649656,2.8213003,0},
{8,476,-2.5161921,-10.959678,7.7112367,-0.86525921,2.8225399,0},
{8,478,-2.5123266,-10.963165,7.6215444,-0.86555281,2.8237796,0},
{8,480,-2.5084612,-10.966652,7.5318522,-0.86584642,2.8250193,0},
{8,482,-2.5045958,-10.970138,7.4421599,-0.86614003,2.8262589,0},
{8,484,-2.5007304,-10.973625,7.3524677,-0.86643363,2.8274986,0},
{8,486,-2.4968649,-10.977112,7.2627755,-0.86672724,2.8287383,0},
{8,488,-2.4929995,-10.980598,7.1730832,-0.86702085,2.829978,0},
{8,490,-2.4891341,-10.984085,7.083391,-0.86731445,2.8312176,0},
{8,492,-2.4852686,-10.987572,6.9936988,-0.86760806,2.8324573,0},
{8,494,-2.4814032,-10.991058,6.9040065,-0.86790167,2.833697,0},
{8,496,-2.4775378,-10.994545,6.8143143,-0.86819527,2.8349366,0},
{8,498,-2.4736723,-10.998032,6.7246221,-0.86848888,2.8361763,0},
{8,500,-2.4698069,-11.001518,6.6349298,-0.86878249,2.837416,0},
{8,502,-2.4659415,-11.005005,6.5452376,-0.86907609,2.8386557,0},
{8,504,-2.4620761,-11.008492,6.4555453,-0.8693697,2.8398953,0},
{8,506,-2.4582106,-11.011978,6.3658531,-0.86966331,2.841135,0},
{8,508,-2.4543452,-11.015465,6.2761609,-0.86995692,2.8423747,0},
{8,510,-2.4504798,-11.018952,6.1864686,-0.87025052,2.8436144,0},
{8,512,-2.4466143,-11.022438,6.0967764,-0.87054413,2.844854,0},
{8,514,-2.4427489,-11.025925,6.0070842,-0.87083774,2.8460937,0},
{8,516,-2.4388835,-11.029411,5.9173919,-0.87113134,2.8473334,0},
{8,518,-2.4350181,-11.032898,5.8276997,-0.87142495,2.848573,0},
{8,520,-2.4311526,-11.036385,5.7380075,-0.87171856,2.8498127,0},
{8,522,-2.4272872,-11.039871,5.6483152,-0.87201216,2.8510524,0},
{8,524,-2.4234218,-11.043358,5.558623,-0.87230577,2.8522921,0},
{8,526,-2.4195563,-11.046845,5.4689307,-0.87259938,2.8535317,0},
{8,528,-2.4156909,-11.050331,5.3792385,-0.87289298,2.8547714,0},
{8,530,-2.4118255,-11.053818,5.2895463,-0.87318659,2.8560111,0},
{8,532,-2.4079601,-11.057305,5.199854,-0.8734802,2.8572507,0},
{8,534,-2.4040946,-11.060791,5.1101618,-0.87377381,2.8584904,0},
{8,536,-2.4002292,-11.064278,5.0204696,-0.87406741,2.8597301,0},
{8,538,-2.3963638,-11.067765,4.9307773,-0.87436102,2.8609698,0},
{8,540,-2.3924983,-11.071251,4.8410851,-0.87465463,2.8622094,0},
{8,542,-2.3886329,-11.074738,4.7513929,-0.87494823,2.8634491,0},
{8,544,-2.3847675,-11.078225,4.6617006,-0.87524184,2.8646888,0},
{8,546,-2.380902,-11.081711,4.5720084,-0.87553545,2.8659284,0},
{8,548,-2.3770366,-11.085198,4.4823162,-0.87582905,2.8671681,0},
{8,550,-2.3731712,-11.088685,4.3926239,-0.87612266,2.8684078,0},
{8,552,-2.3693058,-11.092171,4.3029317,-0.87641627,2.8696475,0},
{8,554,-2.3654403,-11.095658,4.2132394,-0.87670987,2.8708871,0},
{8,556,-2.3615749,-11.099145,4.1235472,-0.87700348,2.8721268,0},
{8,558,-2.3577095,-11.102631,4.033855,-0.87729709,2.8733665,0},
{8,560,-2.353844,-11.106118,3.9441627,-0.8775907,2.8746062,0},
{8,562,-2.3499786,-11.109605,3.8544705,-0.8778843,2.8758458,0},
{8,564,-2.3461132,-11.113091,3.7647783,-0.87817791,2.8770855,0},
{8,566,-2.3422478,-11.116578,3.675086,-0.87847152,2.8783252,0},
{8,568,-2.3383823,-11.120065,3.5853938,-0.87876512,2.8795648,0},
{8,570,-2.3345169,-11.123551,3.4957016,-0.87905873,2.8808045,0},
{8,572,-2.3306515,-11.127038,3.4060093,-0.87935234,2.8820442,0},
{8,574,-2.326786,-11.130525,3.3163171,-0.87964594,2.8832839,0},
{8,576,-2.326786,-11.130525,3.3163171,-0.87964594,2.8832839,0},
{8,578,-2.326786,-11.130525,3.3163171,-0.87964594,2.8832839,0},
{8,580,-2.326786,-11.130525,3.3163171,-0.87964594,2.8832839,0},
{8,582,-2.326786,-11.130525,3.3163171,-0.87964594,2.8832839,0},
{8,584,-2.326786,-11.130525,3.3163171,-0.87964594,2.8832839,0},
{8,586,-2.326786,-11.130525,3.3163171,-0.87964594,2.8832839,0},
{8,588,-2.326786,-11.130525,3.3163171,-0.87964594,2.8832839,0},
{8,590,-2.326786,-11.130525,3.3163171,-0.87964594,2.8832839,0},
{8,592,-2.326786,-11.130525,3.3163171,-0.87964594,2.8832839,0},
{8,594,-2.326786,-11.130525,3.3163171,-0.87964594,2.8832839,0},
{8,596,-2.326786,-11.130525,3.3163171,-0.87964594,2.8832839,0},
{8,598,-2.326786,-11.130525,3.3163171,-0.87964594,2.8832839,0}};
float DFHeight29(void){return storyY;}
static int cast30(int a,int b){return storyScene>=702&&storyAt&&((a==storyActor&&b==storyEnemy)||(b==storyActor&&a==storyEnemy));}
int DFLength30(int a,int b){if(storyScene==706&&cast30(a,b))return 149;return cast30(a,b)?(storyAid<0&&storyVegeta<0?98:165):0;}
int DFSoloClash(int a,int b){
 if(!cast30(a,b))return 0;
 finish30=dt;Port_Dbg3("DF30 clash resolved tick victor rival duration",dt,a,b,dt-dfDuel);return 1;
}
static int movieFrame(void){if(storyAt&&dt<storyAt)return -1;
 if(reverse37&&storyFired==2&&storyScene==703&&noOrbit706()&&BtlSeq_GetState()==3)return 3470; if(reverse37&&storyFired==2)return -1; if(storyAt&&storyScene==703&&finish30&&storyFired==2&&(BtlSeq_GetState()==4||BtlSeq_GetState()==6))return 4381;
 if(!storyAt||storyScene!=703||BtlSeq_GetState()!=3)return -1;
 int t=dt-storyAt;
 if(finish30){
  int h=dt-finish30;
  if(reverse37)return 3470;
  if(h<18)return 4011+h;
  if(noOrbit706()&&h<170)return 4123+(h-18)*88/152;
  if(h<82)return 4060;
  if(h<170)return 4123+h-82;
  if(h<258)return 4211+(h-170)*2;
  return 4381;
 }
 if(!dfDuel){
  if(t<55)return 2345+t;
  if(t<186)return 2540+(t-55)/2;
  if(t<155)return 2780+t-111;
  if(t<190)return 2850+t-155;
  return 2885+(t-190)%60;
 }
 int h=dt-dfDuel;
 if(h<61)return 2950+h;
 if(h<111)return 3100+h-61;
 if(h<168)return 3150+3*(h-111);
 if(h<240&&storyVegeta>=0)return 3490+h-168;
 if(h<270)return 3470+(h-168);
 if(h>=289)return h>=300?4001:3990+(h-289);return 3925+(h-270)%45;
}
static int movieRole(int i){if(i==storyActor&&finish30&&dt-finish30>=170)return 1;return i==storyActor?2:i==storyEnemy?3:i==storyAid?0:i==storyVegeta?4:i==base30?1:-1;}
static int launch30(void){int t=dt-storyAt;return t>=186&&(!dfDuel||dt-dfDuel<8);}
int DFHist(int i){if(launch30()&&(i==storyActor||i==storyEnemy))return 0;if(movieFrame()<0||movieRole(i)<0)return 0;return (i==storyActor||i==storyEnemy||i==storyVegeta)?2:1;}
int visible704(int actor){
   if(!storyAt||storyScene!=703||!reverse37||storyFired!=2||!finish30||(BtlSeq_GetState()!=4&&BtlSeq_GetState()!=6))return -1;
   if(actor!=storyEnemy)return 0;
   BtlFlagChr *lead=BtlChar_Get(storyEnemy);
   BtlChar_ClearFlag(lead,0x30);BtlChar_ClearFlag(lead,0xB);
   return 1;
 }
 int DFHiddenScene(int a){
   if(storyScene==706&&storyAt&&finish30&&dt-finish30>=8&&BtlSeq_GetState()==3)
     return a!=(reverse37?storyEnemy:storyActor);
 if(storyScene==703&&reverse37&&storyAt&&finish30&&dt-finish30>=18&&BtlSeq_GetState()==3)return a!=storyEnemy;
   if(storyScene==706&&storyAt&&reverse37&&dfDuel&&dt-dfDuel>=261&&a==storyActor)return 1;
   if(storyScene==706&&storyAt&&finish30&&a==(reverse37?storyActor:storyEnemy))return 1;
 if(storyScene==703&&finish30&&dt-finish30<18)return a!=(reverse37?storyActor:storyEnemy); if(storyScene==703&&reverse37&&finish30&&noOrbit706()&&dt-finish30>=18)return a!=storyEnemy;
 if(storyScene==702&&finish30&&dt-finish30>=34&&a==storyEnemy)return 1; if(storyScene==701&&storyAt&&dragonCut&&dt-dragonCut>28&&a==storyEnemy)return 1;
 int u=movieFrame();
 if(u>=0){
 int k=timeline[u][0],f=timeline[u][1],r=movieRole(a);
 if(r==0)return !(dfDuel&&dt-dfDuel>=111&&(k==5||(k==7&&f<180)));
 if(r==1)return k!=8||(f<180&&!(a==storyActor&&finish30&&dt-finish30==170));
 if(r==2)return k==6||(base30>=0&&k==8&&f>=180);
 if(r==3)return k==3||k==8||(k==7&&f>555);
 if(r==4)return !dfDuel||dt-dfDuel<164||dt-dfDuel>=242;
 return 1;
 }
 return storyAt&&(storyScene==701||storyScene>=702)&&BtlSeq_GetState()==3&&a!=storyActor&&a!=storyEnemy;
}
int DFStoryHUD(void){return  DFSceneOn()||(storyAt&&(storyScene>=703||((storyScene==701||storyScene==702)&&dt>=storyAt-9))&&BtlSeq_GetState()==3);}
/* Private 701, 702, 704. One-shot cues only. Common bank mask 4, action voices from each fighter. */
extern int Snd_PlaySeEx(unsigned,int,int,int,int);
extern void BtlChar_PlayVoice(BtlFlagChr*,int);
float chargeReadability(int obj){
   if(!storyAt||storyScene<701||storyScene>706||finish30||dt<storyAt||BtlSeq_GetState()!=3)return 1.f;
   if(storyActor<0||storyEnemy<0)return 1.f;
   int player=BtlChar_Get(storyActor)->objId==obj;
   if(!player&&BtlChar_Get(storyEnemy)->objId!=obj)return 1.f;
   if(storyScene==706)return player?.62f:.36f;
   if(storyScene==702){
    if(player==!frieza702){int time=dt-storyAt+(frieza702?6:0);return time<120?.14f:time<193?.055f:.20f;}
    return .54f;
   }
   if(storyScene==701)return dragonStart?(dt-dragonStart<15?.08f:.54f):.15f; if(storyScene==703&&!reverse37&&!player&&dfDuel&&dt-dfDuel>=289)return .10f;
   return .57f;
  }
  int liveDFaudio(void){return storyAt&&storyScene>=701&&storyScene<=706&&BtlSeq_GetState()==3;}
static int beamChannel6127=-1;
   void trackBeam6127(int owner,int id){
    if(owner<0||owner>1)return;
    if(id==0x8d30&&storyScene==706&&storyAt)beamChannel6127=owner+2;
    else if(beamChannel6127==owner+2)beamChannel6127=-1;
   }
   static void Score706(int t,int a,int v){
    if(t==0)beamChannel6127=-1;
    int n=dfDuel?dt-dfDuel:-1;
    if(n>=82&&n<=98&&v>=0&&v<2&&!finish30){
      extern void Adx_SetVolume(int,int);extern int Voice_IsStopped(int);
      float f=(n-82)/16.f;
      if(!Voice_IsStopped(v))Adx_SetVolume(4+v,78-(int)(54*f*f*(3-2*f)));
    }
    if(beamChannel6127>=2&&n>=70&&n<289&&!finish30){
      extern void Adx_SetVolume(int,int);
      float k=n<89?(n-70)/19.f:n<=188?1:n<202?(202-n)/14.f:n<239?0:n<254?(n-239)/15.f:1;
      if(k>0||n==202)Adx_SetVolume(beamChannel6127,82-(int)((n<202?72:69)*k*k*(3-2*k)));
    }
    if(n>=260&&n<=288&&!finish30){
      extern int Battle_GetStage(void),MapBgm_IsStopped(void);
      extern void MapBgm_PlayEx(int,int,int),MapBgm_SetVolume(int);
      static int restored;
      if(n==260){restored=(Battle_GetStage()==8||(!reverse37&&Battle_GetStage()==1))&&MapBgm_IsStopped();if(restored)MapBgm_PlayEx(0x10ba4+Battle_GetStage(),1,0);}
      if(restored){float u=(n-260)/28.f;MapBgm_SetVolume(1+(int)((Battle_GetStage()==8?24:14)*u*u*(3-2*u)));}
    }
   
 int h=dfDuel?dt-dfDuel:-1;
 if(finish30){
   if(reverse37&&!noOrbit706()&&dt-finish30==14){
     extern int Snd_PlaySeEx(unsigned,int,int,int,int);
     int sound=Snd_PlaySeEx(4,0x1b,98,0,-16);
     Port_Dbg3("6127 planet",dt,sound,14,0);
   }
   if(reverse37&&noOrbit706()&&dt-finish30==9){
    extern void BtlCharApi_PlaySoundAt(Vec4*,int,int,float,float);
    Vec4 pos=BtlChar_GetPos(BtlChar_Get(a))->pos;
    BtlCharApi_PlaySoundAt(&pos,0,0x1b,1500.f,4000.f);
   }
   return;
  }
 extern int BtlParam_GetChargeStartSound(void*),BtlParam_GetChargeLoopSound(void*);
 if(t>=48&&t<164){
  void *chr=BtlChar_Get(t<94?v:a);
  int id=t==48||t==94?BtlParam_GetChargeStartSound(chr):BtlParam_GetChargeLoopSound(chr);
  if(id>=0)BtlCharSnd_PlayCommon(chr,id);
  if(t==49||t==95)Port_Dbg3("706 charge",t,id,a,v);
 }
 if(t==50)BtlChar_PlayVoice(BtlChar_Get(v),7);
 if(t==99)BtlChar_PlayVoice(BtlChar_Get(a),5);
 if(h==98&&a>=0&&a<2){
   extern void Voice_PlayCharaEx(int,int,int,int,int);extern int Voice_IsStopped(int);
   int ready=Voice_IsStopped(a);
   if(ready)Voice_PlayCharaEx(a,0,85,106,0);
   Port_Dbg3("6127 Kaioken",a,h,85,ready);
  }

}
static void DFTick(void){
 if(BtlSeq_GetState()!=3||!localDF())return;
 dt++;if(dt%100==0)Port_Dbg3("DF37 hp",dt,BtlCharApi_GetHp(BtlChar_Get(0)->objId),BtlCharApi_GetHp(BtlChar_Get(1)->objId),BtlChar_GetCount());
 if((storyScene==702||storyScene==703)&&storyAt&&finish30&&dt-finish30==8&&noOrbit706()){
   extern void BtlScene_Reset(int);
   BtlScene_Reset(0);
   Port_Dbg3("DF local release",storyScene,reverse37,dt,finish30);
  }
  if((storyScene==702||storyScene==706)&&storyAt&&finish30&&dt-finish30==38&&storyFired==1){
  extern void DFResolve31(void*,int);
  int win=reverse37?storyEnemy:storyActor,lose=reverse37?storyActor:storyEnemy;
  storyFired=2;DFResolve31(BtlChar_Get(lose),win);
 if(storyScene==706&&!aliveDF(lose)&&aliveDF(win)){
 extern void BattleResult_Set(int,int);
 int rival=0;for(int j=0;j<BtlChar_GetCount();j++)if(Port_IsEnemy(win,j)&&aliveDF(j))rival=1;
 if(!rival)BattleResult_Set(Port_Team(win)==0?1:2,1);
 }
  Port_Dbg3("DF scene end tick opponent hp aidAlive",dt,storyEnemy,BtlCharApi_GetHp(BtlChar_Get(storyEnemy)->objId),storyAid>=0&&aliveDF(storyAid));
 }
 if(DFSceneOn()){
  int t=dt-storyAt;
  if(storyScene==701||storyScene==703){
   extern int Battle_GetStage(void),MapBgm_IsStopped(void);
   extern void MapBgm_PlayEx(int,int,int),MapBgm_SetVolume(int);
   int stage=Battle_GetStage();
   int n=storyScene==701?(dragonStart?dt-dragonStart-159:-1):(finish30?dt-finish30-(stage==8?1:48):-1);
   static int bed;
   if(storyScene==703&&!reverse37&&(stage==25||stage==42||stage==8)&&t>=0&&t<=30){
    if(t==0){bed=MapBgm_IsStopped();if(bed)MapBgm_PlayEx(0x10ba4+(stage==8?8:25),1,0);}
    if(bed){float u=t/30.f;MapBgm_SetVolume(1+(int)(12*u*u*(3-2*u)));}
   }else if(stage==16&&storyScene==703&&!reverse37&&n>=0&&n<=30){
    if(n==0){bed=MapBgm_IsStopped();if(bed)MapBgm_PlayEx(0x10ba4+8,1,0);}
    if(bed){float u=n/30.f;MapBgm_SetVolume(1+(int)(5*u*u*(3-2*u)));}
   }else if((stage==25||stage==8||stage==42)&&n>=0&&n<=30){
    if(n==0&&MapBgm_IsStopped()){bed=1;MapBgm_PlayEx(0x10ba4+(stage==42?25:stage),1,0);}
    else if(n==0)bed=0;
    if(bed){float u=n/30.f;MapBgm_SetVolume(1+(int)(20*u*u*(3-2*u)));}
   }
  }
  if(storyScene==701){
  extern int DFAnim(int);
  int a=storyActor,v=storyEnemy,m=DFAnim(a);
  if(t%10==0)Port_Dbg3("D701 time motion actor victim",t,m,DFCurrent(a),DFCurrent(v));
  if(!dragonStart&&t<94){
    if(t>=47)BtlChar_SetFxBit(BtlChar_Get(a),19);
    if(t>=57&&t<74)BtlChar_SetFxBit(BtlChar_Get(a),7);
    if(t==74)BtlChar_SetFxBit(BtlChar_Get(a),8);
    float set=t/74.f;if(set>1)set=1;
    float weight=set*set*(3-2*set);
    if(t<74){
    float duck=t<12?(t+2)/14.f:t<21?1.f:t<44?(44-t)/23.f:0;
    duck=duck*duck*(3-2*duck);
    DFStageActor(a,-13*weight-28*duck-24*(1-duck),46*duck,90+12*duck,t<27?52:53);
    weight-=duck*16;
   }
 BtlChar_GetPos(BtlChar_Get(a))->pos.y=storyY-112.f+5*weight+(t<14?28*(1-t/14.f):0);
 if(t>=74){
 float u=(t-74)/20.f;
 
 DFStageActor(a,-13+148*u*u*(1.55f-.55f*u),0,90,63);BtlChar_GetPos(BtlChar_Get(a))->pos.y=storyY-107-33*u*u*(2-u)-188*u*(1-u);
 }
    float recoil=t<35?1-t/35.f:0;
    DFStageActor(v,194-32*recoil*recoil,12,-90,t<35?55:4);
 extern void DFSetFallFrame(void*,int);
 if(t<35)DFSetFallFrame(BtlChar_GetObj(BtlChar_Get(v)),t*24/35);
 extern void DFSetFallFrame(void*,int);DFSetFallFrame(BtlChar_GetObj(BtlChar_Get(a)),t>=74?(t-74)*14/20:t<27?t:(t-27)*38/47);
    gPortTarget[a]=v;gPortTarget[v]=a;
  }
  if(!dragonStart&&t>=29&&t<74){
   extern int BtlParam_GetChargeStartSound(void*),BtlParam_GetChargeLoopSound(void*);
   void *ch=BtlChar_Get(a);int cue=t==29?BtlParam_GetChargeStartSound(ch):BtlParam_GetChargeLoopSound(ch);
   if(cue>=0)BtlCharSnd_PlayCommon(ch,cue);
   if(t==29)Port_Dbg3("Aura701 hold",t,a,v,7);
  }
  if(!dragonStart&&t>=94&&t<110){
    extern int BtlColl_StartThrow(void*,void*,int,unsigned);
    if(BtlColl_StartThrow(BtlChar_Get(a),BtlChar_Get(v),4,0x08490800)){
      storyFired=1;dragonStart=dt;Port_Dbg3("D701 contact",a,v,t,0);
    }
  }
  if(dragonStart&&dt-dragonStart<92){
   int age=dt-dragonStart;
   BtlChar_SetFxBit(BtlChar_Get(a),19);
   if((age>=15&&age<24)||(age>=46&&age<53))BtlChar_SetFxBit(BtlChar_Get(a),7);
   if(age==24||age==53)BtlChar_SetFxBit(BtlChar_Get(a),8);
  }
  if(dragonStart&&m==355)dragonSeen=1;
  if(dragonCut&&dt-dragonCut==48){
   extern void BtlCharApi_PlaySoundAt(Vec4*,int,int,float,float);
   Vec4 center=BtlChar_GetPos(BtlChar_Get(v))->pos;
   BtlCharApi_PlaySoundAt(&center,0,0x1b,2000.f,4000.f);
  }
  if(dragonSeen&&m==356&&!dragonCut)dragonCut=dt;if(dragonCut&&dt-dragonCut>28&&dt-dragonCut<68){DFStageActor(v,490,520,-90,0);BtlChar_GetPos(BtlChar_Get(v))->pos.y=storyY+4200;}
   if(!storyFired||storyFired==1){
   if((dragonCut&&dt-dragonCut>=68)||(!dragonStart&&t>=110)||t>=580){
    extern void DFResolve31(void*,int);
    storyFired=2;DFResolve31(BtlChar_Get(v),a);
    Port_Dbg3("D701 KO time cut hp seen",t,dragonCut,BtlCharApi_GetHp(BtlChar_Get(v)->objId),dragonSeen);
   }
  }
  return;
 }
 if(storyScene==703&&t>325&&!dfDuel&&!finish30){extern void DFResolve31(void*,int);storyFired=2;finish30=dt-270;DFResolve31(BtlChar_Get(reverse37?storyActor:storyEnemy),reverse37?storyEnemy:storyActor);Port_Dbg3("DF37 timeout",dt,t,0,0);return;}
  if(storyScene==706){
 int a=storyActor,v=storyEnemy; Score706(t,a,v);
   if(t==4){extern int BtlParam_GetDashSound(void*);void *c=BtlChar_Get(v);BtlCharSnd_PlayCommon(c,BtlParam_GetDashSound(c));}
   if(!finish30&&(!dfDuel||dt-dfDuel<190)){
    if(t>=48)BtlChar_SetFxBit(BtlChar_Get(v),19);
    if(!dfDuel){
     if(t>=48&&t<164)BtlChar_SetFxBit(BtlChar_Get(v),7);
     if(t>=94&&t<164)BtlChar_SetFxBit(BtlChar_Get(a),7);
     if(t==48||t==94)Port_Dbg3("Aura706 hold",t,v,a,7);
    }
    if(t>=94)BtlChar_SetFxBit(BtlChar_Get(a),19);
    if(dfDuel){BtlChar_SetFxBit(BtlChar_Get(v),7);if(dt-dfDuel<118)BtlChar_SetFxBit(BtlChar_Get(a),7);}
   }
  int h=dfDuel?dt-dfDuel:-1;
 extern int BtlCharApi_GetChara(int),BtlCharApi_GetCostume(int),BtlChange_GetPlayer(void),BtlChange_IsLoadedFor(int),DFAnim(int);
 extern void BtlChange_RequestChara(int,int,int,int,int,int,int),BtlChange_SetReady(int),BtlChange_SetDone(int),BtlChange_GetArgs(int*,int*,int*,int*,int*,int*,int*);
 static int pending706=-1,ready706;
 int obj=BtlChar_Get(a)->objId,form=BtlCharApi_GetChara(obj);
 static int fx706;
  extern int EftTransform_Start(void*),EftTransform_Flash(void),EftTransform_End(void);
  if(!t){pending706=-1;ready706=0;fx706=0;}
  if(h==118){extern int BtlParam_GetSlotId(void*,int),BtlParam_GetSlotA4(void*,int),BtlParam_GetSlotA0(void*,int);
   int req[2]={obj,1},map[12]={-1,1,0,5,6,2,3,4,7,8,9,10};
   for(int index=0;index<4;index++){
    int target=BtlParam_GetSlotId(BtlChar_Get(a),index),kind=BtlParam_GetSlotA4(BtlChar_Get(a),index);
    Port_Dbg3("DF706 slot",index,target,kind,BtlParam_GetSlotA0(BtlChar_Get(a),index));
    if(target==231&&kind>0&&kind<12)req[1]=map[kind];
   }
   Port_Dbg3("DF706 aura",h,req[1],a,obj);
   fx706=EftTransform_Start(req);Port_Dbg3("DF706 start",h,obj,fx706,form);}
  if(fx706&&(h>=164||finish30)){EftTransform_End();fx706=0;}
 if((t==3&&form==231)||(h==138&&form==0)){
   pending706=h<0?0:231;ready706=0;
   BtlChange_RequestChara(a,pending706,BtlCharApi_GetCostume(obj),0,-1,-1,-1);
   Port_Dbg3("706 request",t,h,form,pending706);
 }
 if(pending706>=0&&BtlChange_GetPlayer()==a&&BtlChange_IsLoadedFor(a)){
  int id=-1;BtlChange_GetArgs(&id,0,0,0,0,0,0);
  if(id==pending706){
   if(!ready706){BtlChange_SetReady(a);ready706=1;}
   else if(form==id){BtlChange_SetDone(a);/* Retain aura without full screen transform flash. */extern void BtlAnim_Play(void*,int,float);BtlAnim_Play(BtlChar_Get(a),DFAnim(a),0.f);pending706=-1;Port_Dbg3("706 bound",t,h,form,DFAnim(a));}
  }
 }
 if(t%10==0){
 Port_Dbg3("706 forms",t,h,DFAnim(v),DFAnim(a));
 Port_Dbg3("706 y/z",(int)(BtlChar_GetPos(BtlChar_Get(a))->pos.y-storyY),(int)BtlChar_GetPos(BtlChar_Get(a))->pos.z,(int)(BtlChar_GetPos(BtlChar_Get(v))->pos.y-storyY),(int)BtlChar_GetPos(BtlChar_Get(v))->pos.z);
 }


 if(h>=0&&a<2&&v<2){
  extern float EftStruggle_GetPower(int);
  extern void EftStruggle_SetPower(int,float);
  static float p706;
  if(h<=5)p706=EftStruggle_GetPower(a);
  if(finish30&&p706>0){EftStruggle_SetPower(a,p706);p706=0;}
  else if(h>=144&&p706>0){
   float u=(h-144)/22.f;if(u>1)u=1;
   EftStruggle_SetPower(a,h>=190?p706:p706*(1.f+3.f*u*u*(3-2*u)));
   if(h==169)Port_Dbg3("706 Kaioken x4",h,(int)(1000*p706),(int)(1000*EftStruggle_GetPower(a)),form);
  }
 }

 float rise=t>=48?1.f:t/48.f;rise=rise*rise*(3.f-2.f*rise);
 if(t==0){
 extern int BtlStage_ProbeGround(int,Vec4*,void*);
 Vec4 hit[4],q={0,storyY-200,350+lane706(),1};
 int zone=BtlStage_ProbeGround(-1,&q,hit);
 if(zone>=0&&hit[0].y>q.y+1&&hit[0].y<q.y+2000)storyY=hit[0].y;
 Port_Dbg3("706 floor",zone,(int)storyY,a,v);
 }
 if(finish30&&storyFired!=2){DFStageActor(a,0,350,180,reverse37?0:386);DFStageActor(v,0,-350,0,0);}

 if(t>=310&&!dfDuel&&!finish30){finish30=dt-37;storyFired=1;Port_Dbg3("706 fallback",t,dt,a,v);}
 if(!dfDuel&&!finish30){
 gPortTarget[a]=v;gPortTarget[v]=a;sPortLock[a]=sPortLock[v]=2;
 DFStageActor(a,0,350,180,t<164?(t<94?9:t<124?261:262):0);
 DFStageActor(v,0,-350,0,t<164?(t<48?43:t<70?329:330):0);
 BtlChar_GetPos(BtlChar_Get(v))->pos.y=storyY-310*rise;
  extern void BtlCtrl_SetRot(int,Vec4*);Vec4 g={0,3.14159265f,0,1};BtlCtrl_SetRot(a,&g);g.y=0;BtlCtrl_SetRot(v,&g);
 }
 }else if(storyScene>=703){
   if(storyScene==703){
    if(t>=32&&t<136&&!dfDuel){
     int who=reverse37?storyActor:storyEnemy,other=reverse37?storyEnemy:storyActor;
     if(t>=76){BtlChar_SetFxBit(BtlChar_Get(other),19);BtlChar_SetFxBit(BtlChar_Get(other),7);}
     BtlChar_SetFxBit(BtlChar_Get(who),19);BtlChar_SetFxBit(BtlChar_Get(who),7);
     if(t==32||t==76)Port_Dbg3("Aura703 hold",t,who,other,7);
    }
    if(t>=36&&t<136&&!dfDuel){
     extern int BtlParam_GetChargeStartSound(void*),BtlParam_GetChargeLoopSound(void*);
     void *chr=BtlChar_Get((t<85)!=reverse37?storyEnemy:storyActor);
     int id=t==36||t==85?BtlParam_GetChargeStartSound(chr):BtlParam_GetChargeLoopSound(chr);
     if(id>=0)BtlCharSnd_PlayCommon(chr,id);
    }
    if(dfDuel&&!finish30&&dt-dfDuel<199){BtlChar_SetFxBit(BtlChar_Get(storyActor),19);BtlChar_SetFxBit(BtlChar_Get(storyEnemy),19);}
    if(!reverse37&&finish30&&((storyAid<0)!=(storyVegeta<0))){
   int h=dt-finish30;
   if(h==55||h==85||h==170){
    extern float BtlCharApi_GetBlindRatio(int);
    Port_Dbg3("6127 blind",h,(int)(100*BtlCharApi_GetBlindRatio(0)),(int)(100*BtlCharApi_GetBlindRatio(1)),storyAid);
    if(h==55){extern void BtlScene_Reset(int);BtlScene_Reset(0);}
   }
  }
  if(!reverse37&&finish30&&dt-finish30==206&&storyActor>=0&&storyActor<2){
    extern void Voice_PlayCharaEx(int,int,int,int,int);extern int Voice_IsStopped(int);
    if(Voice_IsStopped(storyActor))Voice_PlayCharaEx(storyActor,14,63,74,0);
   }
  if(!reverse37&&finish30&&dt-finish30==198){
   extern void BtlCharApi_PlaySoundAt(Vec4*,int,int,float,float);
   Vec4 land={0,storyY,lane706(),1};BtlCharApi_PlaySoundAt(&land,0,31,1500.f,4000.f);
   Port_Dbg3("DF landing once",storyActor,dt,finish30,198);
  }
  if(reverse37&&finish30&&dt-finish30>=70){
    BtlChar_ClearFlag(BtlChar_Get(storyEnemy),0xB);
    if(dt-finish30==82)Port_Dbg3("704 rush",DFCurrent(storyEnemy),BtlChar_TestFlag(BtlChar_Get(storyEnemy),0xB),storyEnemy,dt);
  
    BtlChar_ClearFlag(BtlChar_Get(storyEnemy),0x30);
   }
   if(!reverse37&&finish30&&dt-finish30==146){extern void DFBase37(int); DFBase37(storyActor);}
    if(finish30 && dt-finish30==(noOrbit706()?17:60)){
     extern int BtlStage_ProbeGround(int,Vec4*,void*);
     Vec4 hit[4],q={0,storyY-200,lane706(),1};
     for(int j=0;j<4;j++){
       q.y=storyY-200+100*j;
       int zone=BtlStage_ProbeGround(-1,&q,hit);
       if(zone>=0&&hit[0].y>q.y+1&&hit[0].y<q.y+2000){
        Port_Dbg3("DF31 floor old new zone tick",(int)storyY,(int)hit[0].y,zone,dt);
        storyY=hit[0].y;break;
       }
     }
    }
    
 if(finish30 && dt-finish30>80 && dt%10==0){
     extern void BtlCharApi_GetNodePos(int,int,Vec4*);Vec4 v;
     BtlCharApi_GetNodePos(BtlChar_Get(dt-finish30>=172&&base30>=0?base30:storyActor)->objId,46,&v);
     Port_Dbg3("DF31 landing elapsed x dy100 z",dt-finish30,(int)v.x,(int)(100*(v.y-storyY)),(int)v.z);
    }
    if(!dfDuel&&t<232){
     gPortTarget[storyActor]=storyEnemy;gPortTarget[storyEnemy]=storyActor;sPortLock[storyActor]=sPortLock[storyEnemy]=2;
     DFStageActor(storyActor,0,350,180,0);DFStageActor(storyEnemy,0,-350,0,0);
     extern void BtlCtrl_SetRot(int,Vec4*);Vec4 f={0,3.14159265f,0,1};BtlCtrl_SetRot(storyActor,&f);f.y=0;BtlCtrl_SetRot(storyEnemy,&f);
    }
    if(storyAid>=0&&dfDuel&&dt-dfDuel==127){
 BtlChar_SetFxBit(BtlChar_Get(storyAid),0x3e);
 Port_Dbg3("DF35 aid fx",dt,storyAid,BtlSuper_GetId(BtlChar_Get(storyAid),2),0);}
 if(storyVegeta>=0&&dfDuel&&!finish30&&dt-dfDuel==170&&!veg30){
 extern void DF36Ki(void*,int);veg30=1;gPortTarget[storyVegeta]=storyEnemy;sPortLock[storyVegeta]=2;
 DF36Ki(BtlChar_Get(storyVegeta),BtlChar_Get(storyEnemy)->objId);Port_Dbg3("DF36 ki",dt,storyVegeta,storyEnemy,170);}
 if(storyVegeta>=0&&dfDuel&&dt-dfDuel<246){DFStageActor(storyVegeta,190,-345,-91,0);
     extern void BtlCtrl_SetRot(int,Vec4*);Vec4 face={0,-1.597f,0,1};BtlCtrl_SetRot(storyVegeta,&face);}
    if(finish30&&dt-finish30==(reverse37?82:270)){extern void DFResolve31(void*,int);storyFired=2;DFResolve31(BtlChar_Get(reverse37?storyActor:storyEnemy),reverse37?storyEnemy:storyActor);Port_Dbg3("DF31 end tick hp enemy story",dt,BtlCharApi_GetHp(BtlChar_Get(reverse37?storyActor:storyEnemy)->objId),reverse37?storyActor:storyEnemy,storyFired);}
   }
  }else if(storyScene==702){

   int a=storyActor,v=storyEnemy;
   if(!finish30&&(!dfDuel||dt-dfDuel<198)){
    if(!dfDuel&&t>=(frieza702?191:197)&&t<(frieza702?213:219))BtlChar_SetFxBit(BtlChar_Get(frieza702?v:a),19);
   if(!dfDuel&&t>=(frieza702?213:219))BtlChar_SetFxBit(BtlChar_Get(frieza702?v:a),20);
    if(!dfDuel){
     int foe=frieza702?a:v,son=frieza702?v:a;
     if(t>=0&&t<164){BtlChar_SetFxBit(BtlChar_Get(foe),7);}
     if(t>=(frieza702?191:197)&&t<(frieza702?217:223))BtlChar_SetFxBit(BtlChar_Get(son),7);
     if(t==0){
    extern int Battle_GetStage(void),MapBgm_IsStopped(void);
    extern void MapBgm_PlayEx(int,int,int),MapBgm_SetVolume(int);
    if(Battle_GetStage()==3){
     if(MapBgm_IsStopped())MapBgm_PlayEx(0x10ba4+3,1,0);
     MapBgm_SetVolume(3);
    }
   }
   if(t>=0&&t<164){
    extern void *EftAura_GetColors(int,int);extern int EftAura_ChangeType(int,int,int),BtlCharApi_GetAuraType(int);
    int who=BtlChar_Get(foe)->objId;
    static int selected;
    if(!t){
     float best=-10000;selected=0;
     for(int ix=0;ix<8;ix++){
      Vec4 *c=EftAura_GetColors(ix,0);if(!c)continue;
      float score=(c->x<c->z?c->x:c->z)-c->y+.16f*c->z;
      Port_Dbg3("6127 palette",ix,(int)c->x,(int)c->y,(int)c->z);
      if(score>best){best=score;selected=ix;}
     }
    }
    if(t<4||t==48||t==114||t==163)EftAura_ChangeType(who,t==163?BtlCharApi_GetAuraType(who):selected,0);
   }
   if(t==32||t==164)Port_Dbg3("Aura702 hold",t,foe,son,7);
    }
    if(t>=0)BtlChar_SetFxBit(BtlChar_Get(frieza702?a:v),19);
    if(dfDuel){
     extern void EftAura_Command(int,int);
     int elapsed=dt-dfDuel;
     if(elapsed==1||elapsed==194)for(int ix=0;ix<2;ix++)EftAura_Command(BtlChar_Get(ix?a:v)->objId,elapsed==1?2:3);
    }
    if(t==14){extern int BtlParam_GetDashSound(void*);void *c=BtlChar_Get(frieza702?v:a);BtlCharSnd_PlayCommon(c,BtlParam_GetDashSound(c));}
   }
   {
    static void *orb;
    int age=t+(frieza702?6:0);
    int who=BtlChar_Get(frieza702?v:a)->objId;
    extern void *EftOrbTail_Create(int,int);
    extern int EftOrbTail_Burst(void*),EftOrbTail_Kill(void*),BtlCharApi_GetAuraType(int);
    extern void BtlCharApi_GetNodePos(int,int,Vec4*),EftOrbTail_SetPos(void*,Vec4);
    if(t==0)orb=0;
    static void *pursuit;
    int foeNode=BtlChar_Get(frieza702?a:v)->objId;
    if(!t)pursuit=0;
    if(t==124){
     pursuit=EftOrbTail_Create(foeNode,BtlCharApi_GetAuraType(foeNode));
     Port_Dbg3("Namek pursuit",foeNode,t,pursuit!=0,frieza702);
    }
    if(pursuit){
      Vec4 pos;BtlCharApi_GetNodePos(who,46,&pos);
      float u=(t-132)/34.f;if(u>1)u=1;
      float gap=(frieza702?-1:1)*(7+18*(1-u)*(1-u));
      pos.x-=gap*.60f;pos.z-=gap*.80f;pos.y+=1.f;pos.w=1;
      extern int Battle_GetStage(void);if((frieza702||Battle_GetStage()==2)&&t>=151){
       float shift=(t-151)/4.f;if(shift>1)shift=1;
       if(!frieza702)shift=-shift;pos.x-=shift*5.4f;pos.z+=shift*5.1f;
      }
      EftOrbTail_SetPos(pursuit,pos);
      if(t==154)EftOrbTail_Burst(pursuit);
      if(t>=166){EftOrbTail_Kill(pursuit);pursuit=0;}
    }
    extern void Port_StoryChargeSpark(int,int),EftGlow_Request(int,int);
    if(age==198){
     EftGlow_Request(who,0);
     orb=EftOrbTail_Create(who,BtlCharApi_GetAuraType(who));
     Port_Dbg3("702 orb native",age,who,orb!=0,0);
    }
    if(age==215){EftGlow_Request(who,2);}
    if(orb){
     Vec4 palm,tip;
     BtlCharApi_GetNodePos(who,35,&palm);BtlCharApi_GetNodePos(who,39,&tip);
     palm.x+=.6f*(tip.x-palm.x);palm.y+=.6f*(tip.y-palm.y);palm.z+=.6f*(tip.z-palm.z);palm.w=1;
     EftOrbTail_SetPos(orb,palm);
     if(age==198)EftOrbTail_Burst(orb);
     if(age>=218||dfDuel){EftOrbTail_Kill(orb);orb=0;}
    }
   }
   if(t>=67&&t<155&&!dfDuel){
   extern int BtlParam_GetChargeStartSound(void*),BtlParam_GetChargeLoopSound(void*);
   void *freezer=BtlChar_Get(frieza702?a:v);
   int charge=t==67?BtlParam_GetChargeStartSound(freezer):BtlParam_GetChargeLoopSound(freezer);
   if(charge>=0)BtlCharSnd_PlayCommon(freezer,charge);
   if(t==67||t==118)Port_Dbg3("DF Namek charge",t,frieza702,charge,frieza702?a:v);
  }
  if(t>=(frieza702?191:197)&&t<222&&!dfDuel){
    void *cc=BtlChar_Get(frieza702?v:a);
    extern int BtlParam_GetChargeStartSound(void*),BtlParam_GetChargeLoopSound(void*);
    int cue=t==(frieza702?191:197)?BtlParam_GetChargeStartSound(cc):BtlParam_GetChargeLoopSound(cc);
    if(cue>=0)BtlCharSnd_PlayCommon(cc,cue);
   }
   extern int DFAnim(int);
   if(t==310&&!dfDuel){Port_Dbg3("702 no contact",dt,t,a,v);DFReset();return;}
   if(t==175||t==188){extern float BtlAnim_GetLength(void*);Port_Dbg3("Namek length",t,DFAnim(a),(int)BtlAnim_GetLength(BtlChar_Get(a)),v);}
   if(finish30&&dt-finish30>=18&&storyFired!=2){DFStageActor(a,0,810,180,387);}
   if(t%10==0)Port_Dbg3("Namek t motionA motionV duel",t,DFAnim(a),DFAnim(v),dfDuel);
   if(t>=164&&t<256&&(!dfDuel||dt-dfDuel<=1)){
 DFStageActor(a,0,frieza702?350:810,180,0);DFStageActor(v,0,frieza702?-350:-810,0,0);
 extern void BtlCtrl_SetRot(int,Vec4*);Vec4 g={0,3.14159265f,0,1};BtlCtrl_SetRot(a,&g);g.y=0;BtlCtrl_SetRot(v,&g);
 if(frieza702&&t<191){
 float u=(t-160)/26.f;if(u<0)u=0;u=u*u*(3-2*u);
 float yaw=-143.1f+143.1f*u;
 float glide=(191-t)/27.f;float coast=glide*glide*(3-2*glide);
 DFStageActor(v,40*coast,-350+84*coast,yaw,0);
 BtlChar_GetPos(BtlChar_Get(v))->pos.y=storyY+14*coast;
 g.y=yaw*.01745329252f;BtlCtrl_SetRot(v,&g);
 }
 if(!frieza702&&t<197){
 float u=(t-166)/26.f;if(u<0)u=0;u=u*u*(3.f-2.f*u);
 float yaw=36.9f+143.1f*u;
 float glide=(197-t)/33.f;float coast=glide*glide*(3-2*glide);
 DFStageActor(a,-58*coast,810-122*coast,yaw,0);
 BtlChar_GetPos(BtlChar_Get(a))->pos.y=storyY+18*coast;g.y=yaw*.01745329252f;BtlCtrl_SetRot(a,&g);
 }
 }
 if(t<164){if(frieza702){int j=a;a=v;v=j;}
    gPortTarget[a]=v;gPortTarget[v]=a;sPortLock[a]=sPortLock[v]=2;
    float gk=t/57.f;if(gk>1)gk=1;gk=gk*gk*(3-2*gk);
   float drift=t/164.f;gk=.29f*gk+.71f*drift;
   float zz=frieza702?-266:688,xx=frieza702?40:-58;
   float yaw0=frieza702?-143.1f:36.9f;
   DFStageActor(a,xx-(1-gk)*(frieza702?-259:259),zz-(1-gk)*(frieza702?-346:346),yaw0,t>=60&&t<96?43:13);
   BtlChar_GetPos(BtlChar_Get(a))->pos.y=storyY+(frieza702?14:18)+-30*(1-gk)-235*gk*(1-gk);
   DFStageActor(v,0,frieza702?350:-810,frieza702?180:0,t<32?329:330);
   extern void BtlCtrl_SetRot(int,Vec4*);Vec4 face={0,yaw0*.01745329252f,0,1};BtlCtrl_SetRot(a,&face);face.y=frieza702?3.14159265f:0;BtlCtrl_SetRot(v,&face);
   if(t>=0&&t<117){BtlChar_SetFxBit(BtlChar_Get(a),4);BtlChar_SetFxBit(BtlChar_Get(a),9);}if(t>=117){BtlChar_SetFxBit(BtlChar_Get(a),20);}
   if(0){
 float angle=36.9f;
 DFStageActor(a,206.3f- (1-gk)*123,268.4f-(1-gk)*164,angle,(t<14?43:t<60?13:t<96?43:13));
 BtlChar_GetPos(BtlChar_Get(a))->pos.y=storyY+37.f*(1-gk);
 if(t>=34&&t<62)BtlChar_SetFxBit(BtlChar_Get(a),19);
 
    DFStageActor(v,-196.3,-268.4,36.9,t<32?329:330);
    extern void BtlCtrl_SetRot(int,Vec4*);Vec4 f={0,angle*.01745329252f,0,1};BtlCtrl_SetRot(a,&f);f.y=.64403f;BtlCtrl_SetRot(v,&f);}
   }
  }else{DFStageActor(storyActor,-55,0,90,t<48?52:53);DFStageActor(storyEnemy,88,0,-90,0);}
 }
 int n=BtlChar_GetCount();
 if(n<3||n>16)return;
 for(int a=0;a<n;a++){
  BtlFlagChr *c=BtlChar_Get(a);
  int act=BtlAct_GetCurrent(c),pad=c->pad;
  if(dfPercent[a]&&act!=0x115&&dfShot[a]!=dt)dfPercent[a]=0;
  if(a==dk&&dk>=0&&dt-koTick<610){extern int BtlAnim_GetId(void*);extern float BtlAnim_GetFrame(void*);Port_Dbg3("DF cut tick motion frame active",dt,BtlAnim_GetId(c),(int)BtlAnim_GetFrame(c),ChrCam_IsCutActive(c));}
  if(dfFire[a]>=dt&&act==0x115&&dfPrimary[a]!=a){
  
  int main=dfPrimary[a];
  if(DFCurrent(main)!=0x115||BtlChar_TestFlag(BtlChar_Get(main),0xa8)||DFCurrent(dfTarget[a])==0x104){
   BtlChar_SetHeldFlag(c,0xa8);dfFire[a]=0;Port_Dbg3("DF release tick actor main victim",dt,a,main,dfTarget[a]);
  }
 }
 if(dfFocus[a]>=dt&&aliveDF(dfTarget[a]))gPortTarget[a]=dfTarget[a];if(lastAct[a]!=act){Port_Dbg3("DF state tick actor action human",dt,a,act,Port_TargetHuman(a));lastAct[a]=act;}
  if(!Port_TargetHuman(a)||!aliveDF(a)||(unsigned)pad>=4)continue;
  if(dfCycle(a,pad,act,n))return;
  /* A triangle pressed before hit eight belongs to the normal rush finisher.
     Never reinterpret that press as a beam when another hit lands. */
  if(act==68&&(Port_PadPressed(pad)&4096))tri[pad]=(dfLeader[pad]==a&&dfExpiry[pad]>=dt&&dfCount[pad]>=8)?dt+7:0;if(act==68&&tri[pad]>=dt&&beamStart(a,pad,0))return; int v=hit[a];
  if(until[a]<dt||!aliveDF(v)||cd[pad]>dt||!BtlChar_TestFlag(BtlChar_Get(v),0x95))continue;
  if(req[a]<dt)continue;
  if(quickTag[a]&&act!=68)continue;
  if(act==94&&dfCount[pad]<=6&&DFCurrent(v)==0xc0&&until[a]==dt+5){if(req[a]==dt)req[a]++;continue;}
  for(int pass=0;pass<2;pass++){for(int b=0;b<n;b++){
   if(!pass&&(dfContrib[pad]&(1<<b)))continue;
   if(b==a||Port_Team(a)!=Port_Team(b)||!freeDF(b))continue;
   BtlFlagChr *to=BtlChar_Get(b);
   BtlFlagPose *p=BtlChar_GetPos(c),*q=BtlChar_GetPos(to);
   Vec4 old=q->pos,start=p->pos;float yaw=p->yaw,back=q->yaw;if(BtlChar_IsFrozen(c))continue;
   if(quickTag[a]||act==97||act==99||act==94||act==100||(act==96&&until[a]<=dt+3)){
    BtlFlagPose *victim=BtlChar_GetPos(BtlChar_Get(v));extern float Port_sinf(float),Port_cosf(float);
    if(act==100)yaw+=1.57f;
    float gap=(quickTag[a]||act==97||act==99)?6.f:7.f;
    start=victim->pos;start.x-=gap*Port_sinf(yaw);start.z-=gap*Port_cosf(yaw);
    if(act==94)start.y-=8.f;
   }
   BtlChar_SetFxBit(to,12);
   if(!Port_AssistCommitPosition(a,&old.x,back))continue;if(!Port_AssistCommitPosition(b,&start.x,yaw)){Port_AssistCommitPosition(a,&start.x,yaw);continue;}q->yaw=yaw;p->yaw=back;
   arrive[a]=arrive[b]=1;dest[a]=old;dest[b]=start;heading[a]=back;heading[b]=yaw;dfLeaveUntil[a]=dt+12;dfLeave[a]=dt;BtlAct_ClearQueue(c);
   dfTransfer(a,b,pad);
   BtlInput_Init(to);BtlAct_ClearQueue(to);
   gPortTarget[b]=v;sPortLock[b]=v+1;sPortLockNew[b]=1;
   BtlChar_SetFxBit(c,13);BtlChar_SetFxBit(to,13);
   quickTag[b]=entryTick[a]=0;entryTick[b]=dfEntry[b]=dt;
   tri[pad]=0;dfLeader[pad]=b;cd[pad]=dt+7;req[a]=until[a]=until[b]=0;
   Port_Dbg3("DF tag tick from to victim",dt,a,b,v);return;}
  }
 }
}

int DFBeamContact(int);
static int DFPartnerPriority(int i,int a,int request){
 if(!((a>=11&&a<=26)||a==0x37||a==0x3e||a==0x3f)||!((request>=0x44&&request<=0xb7)||(request>=0x106&&request<=0x129)))return 0;
 if(dt<=0||BtlSeq_GetState()!=3||!localDF()||!aliveDF(i)||Port_TargetHuman(i))return 0;
 for(int j=0;j<BtlChar_GetCount();j++){
   if(!Port_TargetHuman(j)||!aliveDF(j)||Port_Team(j)!=Port_Team(i))continue;
   int k=BtlChar_Get(j)->pad;if((unsigned)k>=4)continue;
   int act=DFCurrent(j),v=gPortTarget[j];
   if(!aliveDF(v)||gPortTarget[i]!=v)continue;
   if(act>=94&&act<=102&&BtlChar_TestFlag(BtlChar_Get(j),6))return 1;
   if(dfLeader[k]==j&&dfExpiry[k]>=dt&&dfVictim[k]==v&&aliveDF(dfOriginal[k])&&BtlChar_TestFlag(BtlChar_Get(dfOriginal[k]),6)&&BtlChar_TestFlag(BtlChar_Get(v),0x95))return 1;
 }
 return 0;
}
int DFRequest(int i,int a,int request){
 if(storyAt&&storyScene>=702&&BtlSeq_GetState()==3&&(i==storyActor||i==storyEnemy)){
   if(dt<storyAt){
     int lost=i==(reverse37?storyActor:storyEnemy);
     int pose=lost&&storyAt-dt<=54?0xCB:4;
    if(storyScene==703&&storyAt-dt==50&&i==storyActor){
     extern void BtlScene_Reset(int);
     BtlScene_Reset(0);
    }
     if(storyScene==702&&frieza702&&storyAt-dt==50&&i==storyActor){
      extern void BtlScene_Reset(int);
      extern float BtlCharApi_GetBlindRatio(int);
      Port_Dbg3("705 blind",dt,(int)(100*BtlCharApi_GetBlindRatio(0)),(int)(100*BtlCharApi_GetBlindRatio(1)),0);
      BtlScene_Reset(0);
     }
     if((storyAt-dt)%9==0)Port_Dbg3("DF39 pause",dt,i,a,storyAt-dt);
     return a==pose?-1:pose;
   }
   if((storyScene==702||storyScene==706)&&finish30&&dt-finish30>=18&&i==(reverse37?storyEnemy:storyActor)&&storyFired!=2)return a==4?-1:4; if(dt-storyAt<(storyScene==703?136:164))return a==4?-1:4;
   int bit=i==storyActor?1:2;
   if(!(dfBoth&bit)){
     extern int BtlCtrl_UseTechnique(int,int);
     int enemy=i==storyActor?storyEnemy:storyActor;
     gPortTarget[i]=enemy;sPortLock[i]=2;
     int move=storyScene==706&&i==storyActor?2:4;
     for(int n=0;n<BtlChar_GetCount();n++)Port_Dbg3("DF cast slots actor 2 3 4",n,BtlSuper_GetId(BtlChar_Get(n),2),BtlSuper_GetId(BtlChar_Get(n),3),BtlSuper_GetId(BtlChar_Get(n),4));
     BtlCtrl_SetMaxPower(i,1);BtlCtrl_UseTechnique(i,move);
     BtlChar_ClearFlag(BtlChar_Get(i),0xFA);BtlChar_ClearFlag(BtlChar_Get(i),0xFB);BtlChar_ClearFlag(BtlChar_Get(i),0x101);
     for(int f=0x120;f<=0x124;f++)BtlChar_ClearFlag(BtlChar_Get(i),f);
     int act=BtlAct_GetTechniqueAction(BtlChar_Get(i),move);
     Port_Dbg3("DF paired tick actor act id",dt,i,act,BtlSuper_GetId(BtlChar_Get(i),move));
     dfBoth|=bit;storyFired=1;return act;
   }
   return request;
 }
 if(storyAt&&storyScene==701&&BtlSeq_GetState()==3&&storyFired!=2){
 if(i!=storyActor&&i!=storyEnemy)return -1;
 if(!dragonStart)return a==4?-1:4;
 if(dragonCut&&dt-dragonCut>66&&dt-dragonCut<150&&a<0x100)return a==11?-1:11;
 if(dt==dragonStart)return i==storyActor?0x12f:0x13b;
 return request;
 }
 if(DFSceneOn()&&storyScene!=701)return -1;
 if(a==0xc0&&request==11&&dt>0&&BtlSeq_GetState()==3&&localDF()){
  /* Preserve the existing stagger only during the committed group shot. */
  if((unsigned)i<16&&pulse[i]>=dt&&DFBeamContact(i))return -1;
  for(int pad=0;pad<4;pad++){
   int who=dfLeader[pad];
   if(dfExpiry[pad]>=dt&&dfVictim[pad]==i&&who>=0&&who<16&&quickTag[who]&&until[who]>=dt&&hit[who]==i&&aliveDF(who)&&Port_TargetHuman(who)&&DFCurrent(who)==68&&aliveDF(dfOriginal[pad])&&BtlChar_TestFlag(BtlChar_Get(dfOriginal[pad]),6))return -1;
  }
  for(int k=0;k<4;k++)if(dfExpiry[k]>=dt+9&&dfVictim[k]==i&&DFShortLift(dfLeader[k])){
    Port_Dbg3("DF lift link tick attacker target age",dt,dfLeader[k],i,dt+24-dfExpiry[k]);
    return -1;
  }
 }
 if(DFPartnerPriority(i,a,request))return -1;
 if((unsigned)i<16&&dfLeaveUntil[i]>=dt&&dt>0&&a>=11&&a<=26&&request>=0x106&&request<=0x12f&&!Port_TargetHuman(i))return -1;
 if((unsigned)i<16&&dt>0&&dfLeaveUntil[i]+38>=dt&&dfLeaveUntil[i]>0&&!Port_TargetHuman(i)&&a>=11&&a<=26&&request>=0x34&&request<=0x12f&&BtlSeq_GetState()==3){
  for(int k=0;k<4;k++)if(dfExpiry[k]>=dt&&(dfContrib[k]&(1<<i))&&aliveDF(dfOriginal[k])&&BtlChar_TestFlag(BtlChar_Get(dfOriginal[k]),6)&&aliveDF(dfVictim[k])&&BtlChar_TestFlag(BtlChar_Get(dfVictim[k]),0x95))return -1;
 }
 if(a>=0xd8&&a<=0xde&&request>=0xe1&&request<=0xe6&&DFBeamContact(i)){
  Port_Dbg3("DF recovery during beam tick actor request hits",dt,i,request,sourceDF[i]);return -1;
 }
 if((unsigned)i<16&&dt>0&&dfShot[i]==dt&&BtlSeq_GetState()==3){dfShot[i]=0;return 0x115;}if((unsigned)i<16&&dt>0&&dfLeave[i]==dt&&(a==68||(a>=94&&a<=102))){Port_AssistCommitPosition(i,&dest[i].x,heading[i]);BtlChar_GetPos(BtlChar_Get(i))->yaw=heading[i];dfLeave[i]=0;return 11;} if((unsigned)i<16&&dt>0&&dfEntry[i]==dt&&BtlSeq_GetState()==3){Port_AssistCommitPosition(i,&dest[i].x,heading[i]);BtlChar_GetPos(BtlChar_Get(i))->yaw=heading[i];dfEntry[i]=0;return 0x44;} return request;
}










void DFLate(void){
 for(int j=0;j<16;j++)if(arrive[j]){
  arrive[j]=0;
  if(localDF()&&BtlSeq_GetState()==3&&aliveDF(j)){
   Port_AssistCommitPosition(j,&dest[j].x,heading[j]);
   BtlChar_GetPos(BtlChar_Get(j))->yaw=heading[j];
  }
 }
}



int DFCurrent(int a){return aliveDF(a)?BtlAct_GetCurrent(BtlChar_Get(a)):-1;}

int DFTech(int i){return i>=0&&i==dk?(storyDF?2:DFClass()):0;}

int DFKeep(int a,int prev,int next,int frame){
 if(a>=0&&a==dk&&a==preserved&&(BtlSeq_GetState()==4||BtlSeq_GetState()==6||BtlSeq_GetState()==3)&&next<0x105)return 1;
 if(a!=dk||a<0||!DFClass()||Battle_GetMode()!=0||BtlSeq_GetState()!=3||!DFRecent()||!localDF()||aliveDF(dead)||!aliveDF(a))return 0;
 for(int j=0;j<BtlChar_GetCount();j++)if(aliveDF(j)&&Port_IsEnemy(a,j))return 0;
 Port_Dbg3("DF change actor prev next frame",a,prev,next,frame);
 if(prev>=0x105&&prev<0x16b&&next<0x105&&frame>0){preserved=a;{extern void DFBridge(int);DFBridge(a);}return 1;}
 return 0;
}

int DFArmed(void){return dt>0&&dk>=0&&DFClass()&&Battle_GetMode()==0;}

static void DFTrack(int a,int v,int act){
 if((unsigned)v>=16)return;
 pulse[v]=0;
 if(act==0x115&&dfFire[a]>=dt&&dfTarget[a]==v&&aliveDF(v)&&DFCurrent(dfPrimary[a])==0x115){
   pulse[v]=dt+3;sourceDF[v]=dfPrimary[a];
 }
}
int DFBeamContact(int v){
 if((unsigned)v>=16||!pulse[v]||dt>pulse[v]||!localDF()||BtlSeq_GetState()!=3||!aliveDF(v))return 0;
 int a=sourceDF[v],act=DFCurrent(v);
 if(DFCurrent(a)!=0x115||act<0xc0||act>0xde||dfTarget[a]!=v){pulse[v]=0;return 0;}
 Port_Dbg3("DF pulse tick target action limit",dt,v,act,pulse[v]);return 1;
}

static int DFTravel(Vec4 *p,Vec4 *r,float t,float floor,float x,float y,float z,float pitch,float yaw,float X,float Y,float Z,float P,float A){
 if(t<0)t=0;if(t>1)t=1;
 p->x=x+(X-x)*t;p->y=storyY-floor+y+(Y-y)*t;p->z=z+(Z-z)*t+lane706();p->w=1;
 r->x=(pitch+(P-pitch)*t)*.01745329252f;r->y=(yaw+(A-yaw)*t)*.01745329252f;r->z=0;r->w=1;
 return 1;
}
int DFImpactAge(int obj){
 if(storyScene!=703||!dfDuel||dk!=storyActor||dead!=storyEnemy||koTick<dfDuel||BtlSeq_GetState()!=3)return -1;
 return -1;int t=dt-koTick-111;
 return t>=0&&t<52&&BtlChar_Get(dead)->objId==obj?t:-1;
}
static int send702(void){
 if(!storyAt||!finish30||BtlSeq_GetState()!=3||!(storyScene==702||storyScene==703))return -1;
 int h=dt-finish30;return h>=0&&h<18?h:-1;
}
static int sent702(void*obj){return send702()>=0&&obj==BtlObj_Get(BtlChar_Get(storyScene==703&&reverse37?storyActor:storyEnemy)->objId);}
int air706(void){return storyAt&&storyScene==706&&!reverse37&&dfDuel&&!finish30&&dt-dfDuel>=190&&BtlSeq_GetState()==3?dt-dfDuel-190:-1;}
float travel706(int n){return 2.f*n+.082f*n*n;}
int DFTake29(void *obj){
 if(air706()>=0&&obj==BtlObj_Get(BtlChar_Get(storyEnemy)->objId))return 5;
 if(sent702(obj))return 4;
 extern void *BtlObj_Get(int);
 if(movieFrame()<0||launch30())return 0;
 if(dfDuel&&finish30&&timeline[movieFrame()][0]==7&&obj==BtlObj_Get(BtlChar_Get(storyEnemy)->objId)&&!DFHiddenScene(storyEnemy))return 4;
 if(storyVegeta>=0&&obj==BtlObj_Get(BtlChar_Get(storyVegeta)->objId)&&!DFHiddenScene(storyVegeta))return 3;
 for(int i=0;i<BtlChar_GetCount();i++)if(BtlObj_Get(BtlChar_Get(i)->objId)==obj)return DFHiddenScene(i)?-1:((i==storyAid&&timeline[movieFrame()][0]==5)?2:1);
 return 0;
}
float DFAdjustZ30(void *obj){if(sent702(obj)){int h=send702();return 160+(h<10?30-3*h:0);}
 extern void *BtlObj_Get(int);
 int u=movieFrame();if(u<0)return 0;
 int k=timeline[u][0];if(impact31&&!finish30&&dt-impact31<22&&obj==BtlObj_Get(BtlChar_Get(storyEnemy)->objId))return -350;if(k==7&&dfDuel&&!finish30&&obj==BtlObj_Get(BtlChar_Get(storyEnemy)->objId))return -308;
 if(k==7&&finish30)return 160+(dt-finish30<10?30.f-3.f*(dt-finish30):0.f);if(k!=4&&k!=5)return 0;
 float gap=k==4?300:275;
 if(obj==BtlObj_Get(BtlChar_Get(storyEnemy)->objId))return -gap;
 return gap;
}
int DFStudy(void *obj){
 if(air706()>=0&&obj==BtlObj_Get(BtlChar_Get(storyEnemy)->objId))return 46*4096+290+(air706()>5?(air706()-5)*68/94:0);if(sent702(obj)){int w=4011+send702();return 34*4096+(int)timeline[w][1];}
 extern void *BtlObj_Get(int);
 int u=movieFrame();if(u<0||launch30())return -1;
 if(storyVegeta>=0&&obj==BtlObj_Get(BtlChar_Get(storyVegeta)->objId)){
 if(DFHiddenScene(storyVegeta))return -1;
 int f=238+2*(dt-dfDuel-204);if(f<238)f=238;return 42*4096+(f>415?415:f);
 }
 for(int i=0;i<BtlChar_GetCount();i++)if(BtlObj_Get(BtlChar_Get(i)->objId)==obj&&!DFHiddenScene(i))
 if(i==storyEnemy&&impact31&&!finish30&&dt-impact31<22){
 return 33*4096+176+3*(dt-impact31);
 }else if(i==storyAid&&dfDuel&&timeline[u][0]==5){
 int t=dt-dfDuel-111;
 extern int BtlCharApi_GetChara(int),BtlCharApi_GetCostume(int);
 int oid=BtlChar_Get(i)->objId;
 if(t==0||t==40||t==132)Port_Dbg3("DF33 goku actor id costume clipFrame",i,BtlCharApi_GetChara(oid),BtlCharApi_GetCostume(oid),t>=99?197:t*2);
 return 45*4096+(t>=99?197:t*2);
 }else return (movieRole(i)*9+(int)timeline[u][0])*4096+(int)timeline[u][1];
 return -1;
}
static void ssCamera30(Vec4 *p,Vec4 *r,int i,float t){
 static const float views[6][12]={{138.987,-44.609,8.329,0.962,146.895,0.0,154.342,-44.755,-15.221,-0.975,146.895,0.0},{-111.997,-43.721,-35.128,-0.19,-90.724,0.0,-143.666,-43.394,-35.359,2.797,-90.007,0.0},{138.987,-44.609,8.329,0.962,146.895,0.0,154.342,-44.755,-15.221,-0.975,146.895,0.0},{-111.997,-43.721,-35.128,-0.19,-90.724,0.0,-143.666,-43.394,-35.359,2.797,-90.007,0.0},{138.987,-44.609,8.329,0.962,146.895,0.0,154.342,-44.755,-15.221,-0.975,146.895,0.0},{-111.997,-43.721,-35.128,-0.19,-90.724,0.0,-143.666,-43.394,-35.359,2.797,-90.007,0.0}};
 float x[6];for(int j=0;j<6;j++)x[j]=views[i][j]+t*(views[i][j+6]-views[i][j]);
 int son=i&1;
 p->x=x[2]+35;p->y=storyY+35+x[1];p->z=(son?350:-350)-(x[0]-(son?-160:160));
 r->x=x[3]*.01745329252f;r->y=(90+x[4])*.01745329252f;r->z=0;
}
static int coreView6127(Vec4*,Vec4*);
int front6127(void){return lane706()?(storyScene==702?(frieza702?-2:-3):-1):send702();}
int strikeLocal6127(void*obj){
 return storyScene==702&&storyAt&&finish30&&dt-finish30>=18&&noOrbit706()&&BtlSeq_GetState()==3&&storyActor>=0&&BtlObj_Get(BtlChar_Get(storyActor)->objId)==obj;
}
int DFGroupView(Vec4 *p,Vec4 *r){
   if(storyAt&&storyScene==702&&finish30&&noOrbit706()&&dt-finish30>=18&&BtlSeq_GetState()==3&&storyActor>=0){
    extern void BtlCharApi_GetNodePos(int,int,Vec4*);
    extern float Port_sinf(float),Port_cosf(float),Port_atan2f(float,float);
    Vec4 v;BtlCharApi_GetNodePos(BtlChar_Get(storyActor)->objId,46,&v);
    float t=(dt-finish30-18)/27.f;if(t>1)t=1;
    float a=3.14159265f+(frieza702?-.52f:1.59f);
    extern int Battle_GetStage(void);
    if(frieza702)a+=(Battle_GetStage()==16?.36f:0.f)-.18f+.07f*t;
    float d=(frieza702?30:20)+5*(1-t);
    p->x=v.x+Port_sinf(a)*d-Port_cosf(a)*(frieza702?0:.1f);
    p->z=v.z+Port_cosf(a)*d+Port_sinf(a)*(frieza702?0:.1f);
    p->y=v.y+(frieza702?2:-10);p->w=1;
    r->x=Port_atan2f(frieza702?-3.f:-15.4f,d);r->y=a+3.14159265f;r->z=0;r->w=1;
    return 1;
   }
   if(storyAt&&storyScene==703&&reverse37&&finish30&&noOrbit706()&&dt-finish30>=18&&BtlSeq_GetState()==3&&storyEnemy>=0){
    extern void BtlCharApi_GetNodePos(int,int,Vec4*);
    Vec4 head;BtlCharApi_GetNodePos(BtlChar_Get(storyEnemy)->objId,46,&head);
    float w=(dt-finish30)/109.f;if(w>1)w=1;w=w*w*(3-2*w);
    float dist=45.f-18.f*w,yaw=.51f-.18f*w;
    extern float Port_sinf(float),Port_cosf(float);
    p->x=head.x-dist*Port_sinf(yaw);p->y=head.y+2-2.8f*w;p->z=head.z+dist*Port_cosf(yaw);p->w=1;
    r->y=3.14159265f-yaw;r->x=-.045f+.02f*w;r->z=0;r->w=1;
    extern int Battle_GetStage(void);
    int seat=dt-finish30+(lane706()?0:27);if(seat>=79){
     float t=(seat-79)/28.f;if(t>1)t=1;t=t*t*(3-2*t);
     float u=7.f/77.f;u=u*(2-u);
     float a=-.43f+.31f*u,d=43-26*u,b=1.26f+.9f*(1-u);
     p->x+=t*(head.x+Port_sinf(a)*d-Port_cosf(a)*b-p->x);
     p->y+=t*(head.y+6.f-6.8f*u-p->y);
     p->z+=t*(head.z+Port_cosf(a)*d+Port_sinf(a)*b-p->z);
     r->y+=t*(a+yaw);r->x+=t*(-.067f-r->x);
     if(seat>=105)Port_Dbg3("6127 cell eye",dt-finish30,(int)((p->x-head.x)*100),(int)((p->y-head.y)*100),(int)((p->z-head.z)*100));
    }
    return 1;
   }
 static Vec4 priorP,priorR;static int stamp=-100;
 int h=send702();
 if(h>=0){
  if(h==0&&stamp==dt-1){*p=priorP;*r=priorR;return 1;}
  p->x=lane706()?(storyScene==702?-450:450):900;p->y=storyY-34;p->z=lane706()+105+(lane706()&&storyScene==702&&!frieza702?-390:0)-.12f*h+((storyScene==703||frieza702)&&h<6?(6-h)*1.28f:0.f);p->w=1;
  r->x=0;r->y=3.14159265f;r->z=0;r->w=1;return 1;
 }
 int ok=coreView6127(p,r);
 int closeCell=(!reverse37&&(storyAid>=0||storyVegeta>=0)&&dt-dfDuel>=289&&dt-dfDuel<305);
 if(ok&&storyScene==703&&storyAt&&dfDuel&&!finish30&&(closeCell||(storyAid<0&&storyVegeta<0&&dt-dfDuel>=226&&dt-dfDuel<238))){
   extern void BtlCharApi_GetNodePos(int,int,Vec4*);
   Vec4 head;int who=reverse37?storyActor:storyEnemy;
   BtlCharApi_GetNodePos(BtlChar_Get(who)->objId,46,&head);
   float u=(dt-dfDuel-226)/12.f;
   float side=reverse37?-1.f:1.f;
   p->x=head.x+17-3*u;p->y=head.y+1.f;p->z=head.z+side*(6-1.f*u);p->w=1;
   r->x=.01f;r->y=-1.5707963f-side*.34f;r->z=0;r->w=1;
   if(closeCell){
     float f=(dt-dfDuel-289)/16.f;
     p->x=head.x+11-1*f;p->y=head.y-4.f;p->z=head.z+7.f-.64f*f;
     r->y=-2.1375f;r->x=-.305f;
   }
   if(dt-dfDuel==237)Port_Dbg3("6127 face",who,(int)head.x,(int)(head.y-storyY),(int)head.z);
 }
 if(ok&&storyAt&&!finish30&&dfDuel&&(storyScene==702||storyScene==703)){
   priorP=*p;priorR=*r;stamp=dt;
 }
 return ok;
}
static int coreView6127(Vec4 *p,Vec4 *r){
 if((storyScene==702||storyScene==701)&&DFSceneOn()){
   int t=dt-storyAt,h=dfDuel?dt-dfDuel:-1;
   int n=storyScene==701?(t>=71&&t<94?t-71:-1):h>=132&&h<198?h-132:h>=68&&h<132?h-68:t>=186&&t<224?t-186:t>=92&&t<118?t-92:-1;
   if(n>=0&&n<30){
    extern void StgBlur_SetPasses(int,int),StgBlur_SetScale(int,float,float,float);
    extern void StgBlur_SetColor0Rgba(int,int,int,int,int),StgBlur_SetColor1Rgba(int,int,int,int,int),StgBlur_SetColor2Rgba(int,int,int,int,int),StgBlur_SetColor3Rgba(int,int,int,int,int);
    int k=n==0?1:122-n*100/30;
    StgBlur_SetPasses(0,3);StgBlur_SetScale(0,3.f,2,2);
    StgBlur_SetColor0Rgba(0,128,128,128,k/7);StgBlur_SetColor1Rgba(0,128,128,128,k/3);
    StgBlur_SetColor2Rgba(0,128,128,128,k);StgBlur_SetColor3Rgba(0,128,128,128,k==1?0:64);
    if(!n)Port_Dbg3("DF focus",t,h,storyScene,k);
   }
  }
  if(storyAt&&storyScene==701&&BtlSeq_GetState()==3){
 int t=dt-storyAt;
 if(t<0)return 0;
 if(dragonStart){
   int age=dt-dragonStart;
   Vec4 q;
  if(age<22){
 BtlCharApi_GetNodePos(BtlChar_Get(storyActor)->objId,46,&q);
 float f=age/22.f;
 p->x=q.x-45-39*f;p->y=q.y-19-15*f;p->z=q.z+139+97*f;p->w=1;
 r->x=-.11f;r->y=2.63f+.14f*f;r->z=.015f;r->w=1;}
 if(age<55){
    BtlCharApi_GetNodePos(BtlChar_Get(storyActor)->objId,46,&q);
    float u=(age-22)/50.f;
    p->x=q.x+34-15*u;p->y=q.y+1;p->z=q.z-20+9*u;p->w=1;
    r->x=.095f;r->y=-.99f;r->z=.08f-.13f*u;r->w=1;return 1;
  }
  if(age<101){
    int *part=(int*)((char*)BtlChar_Get(storyActor)+0x1330);
    if(part[0]==1){
     BtlCharApi_GetNodePos(part[2],4,&q);
     if(age<101){
      Vec4 b;BtlCharApi_GetNodePos(BtlChar_Get(storyActor)->objId,46,&b);
      float slide=(age-55)/40.f;if(slide>1)slide=1;slide=slide*(2-slide);
      Vec4 victim;BtlCharApi_GetNodePos(BtlChar_Get(storyEnemy)->objId,3,&victim);
      b.x+=(victim.x-b.x)*slide;b.y+=(victim.y-b.y)*slide;b.z+=(victim.z-b.z)*slide;
      p->x=b.x-136-153*slide;p->y=b.y-46+9*slide;p->z=b.z+121+108*slide;p->w=1;
      r->x=-.31f+.18f*slide;r->y=2.304f;r->z=.09f-.06f*slide;r->w=1;return 1;
     }
     float rush=(age-91)*.1f;p->x=q.x-60+10*rush;p->y=q.y-9;p->z=q.z-80+13*rush;p->w=1;
     r->x=-.065f;r->y=.56f;r->z=-.04f;r->w=1;return 1;
    }
  }
  BtlCharApi_GetNodePos(BtlChar_Get(storyEnemy)->objId,3,&q);
  float u=(age-106)*.010f;if(u>1)u=1;
  static Vec4 anchor;
 if(age>=165&&age<196)anchor=q;
 if(age>=196)q=anchor;
   if(age>=188){
   Vec4 head,dir;extern int DFFace(int,Vec4*);extern float Port_atan2f(float,float),Port_sinf(float),Port_cosf(float);
   int o=BtlChar_Get(storyActor)->objId;BtlCharApi_GetNodePos(o,46,&head);
   float a=-.95f;
   float d=124-1.1f*(age-188);
   p->x=head.x+Port_sinf(a)*d;p->z=head.z+Port_cosf(a)*d;p->y=head.y+21;p->w=1;
   r->x=Port_atan2f(14,d);r->y=a+3.14159265f;r->z=0;r->w=1;return 1;
  }
  if(age>=190){
    float f=(age-190)/36.f;if(f>1)f=1;f=f*f*(3-2*f);
    p->x=anchor.x+228;p->y=anchor.y;p->z=anchor.z+245;p->w=1;
    r->x=.04f+.43f*f;r->y=3.9f;r->z=0;r->w=1;return 1;
   }
 if(age>=101){if(u>.32f){float z=u-.32f;u=.32f+z/(1.f+1.85f*z);}
 if(age<227){int *part=(int*)((char*)BtlChar_Get(storyActor)+0x1330);extern void CoilAlign(int,Vec4*);if(part[0]==1)CoilAlign(part[2],&q);}
    extern float Port_sinf(float),Port_cosf(float);
    float ang=2.25f+2.25f*u,dist=390-40*u;
   if(age>=135&&age<157){
    Vec4 face;BtlCharApi_GetNodePos(BtlChar_Get(storyEnemy)->objId,46,&face);
    float t=(age-138)/36.f;
    p->x=face.x-82+18*t;p->y=face.y-15+4*t;p->z=face.z+202-12*t;p->w=1;
    r->x=-.05f;r->y=2.8f+.065f*t;r->z=-.035f;r->w=1;
   float w=age<141?(age-135)/6.f:age>151?(157-age)/6.f:1.f;
   w=w*w*(3-2*w);
   float x=q.x-Port_sinf(ang)*dist,y=q.y-36+52*u,z=q.z-Port_cosf(ang)*dist;
   p->x=x+w*(p->x-x);p->y=y+w*(p->y-y);p->z=z+w*(p->z-z);
   r->x=w*r->x+(1-w)*(-.11f+.19f*u);r->y=w*r->y+(1-w)*ang;r->z=w*r->z+(1-w)*(.055f-.09f*u);
   return 1;
   }
    p->x=q.x-Port_sinf(ang)*dist;p->y=q.y-36+52*u;p->z=q.z-Port_cosf(ang)*dist;p->w=1;
    r->x=-.11f+.19f*u;r->y=ang;r->z=.055f-.09f*u;r->w=1;return 1;
  }
  p->x=q.x-280+80*u;p->y=q.y-32;p->z=q.z-35;p->w=1;
  r->x=-.12f;r->y=1.43f-.04f*u;r->z=.04f;r->w=1;return 1;
 }
 Vec4 head;extern void BtlCharApi_GetNodePos(int,int,Vec4*);
 BtlCharApi_GetNodePos(BtlChar_Get(storyActor)->objId,46,&head);
 if(t<31){
 Vec4 hand;BtlCharApi_GetNodePos(BtlChar_Get(storyEnemy)->objId,21,&hand);
 Port_Dbg3("Giant21",t,hand.x-head.x,hand.y-head.y,hand.z-head.z);
 BtlCharApi_GetNodePos(BtlChar_Get(storyEnemy)->objId,35,&hand);
 Port_Dbg3("Giant35",t,hand.x-head.x,hand.y-head.y,hand.z-head.z);
 float f=t/31.f;float duckCam=t<14?t/14.f:t<21?1.f:(44-t)/23.f;duckCam=duckCam*duckCam*(3-2*duckCam);
 p->x=head.x-38+31*f;p->y=head.y-29+41*duckCam;p->z=head.z+102+8*f;p->w=1;
 r->x=-.21f;r->y=2.78f+.12f*f;r->z=.015f;r->w=1;return 1;}
 if(t>=74){
 float f=(t-74)/20.f;
 p->x=head.x-78+19*f;p->y=head.y-31+10*f;p->z=head.z+245-64*f;p->w=1;
 r->x=-.18f;r->y=2.62f+.07f*f;r->z=.015f;r->w=1;return 1;}
 float u=(t-31)/26.f;if(u>1)u=1;u=u*u*(3-2*u);if(t>57)u-=.86f*(t-57)/17.f;
 p->x=head.x+36-29*u;p->y=head.y-3+2*u;p->z=head.z+22-20*u;p->w=1;
 r->x=-.13f+.07f*u;r->y=-2.04f+.18f*u;r->z=0;r->w=1;return 1;
 if(t<27)return DFTravel(p,r,t/27.f,0,42,-14,-32,0,-53,32,-12,-12,-3,-69);
 return DFTravel(p,r,(t-27)/66.f,0,32,-12,-12,-3,-69,19,-14,-4,-4,-78);
 }
 int rem39=storyAt-dt;
 if(storyScene>=702&&rem39>0&&rem39<=41&&BtlSeq_GetState()==3){
  extern float Port_atan2f(float,float),Port_sinf(float),Port_cosf(float);
  Vec4 q=BtlChar_GetPos(BtlChar_Get(reverse37?storyActor:storyEnemy))->pos;
  Vec4 w=BtlChar_GetPos(BtlChar_Get(reverse37?storyEnemy:storyActor))->pos;
  float yaw=Port_atan2f(q.x-w.x,q.z-w.z)+.62f;
  float u=rem39/41.f,d=36.f+7.f*u*u*(3.f-2.f*u);
  p->x=q.x-Port_sinf(yaw)*d;p->y=q.y-10.f;p->z=q.z-Port_cosf(yaw)*d;p->w=1;
  r->x=0;r->y=yaw;r->z=0;r->w=1;return 1;
 }
 int u=movieFrame();
 if(u>=0){
 const float *v=timeline[u]+2;
 p->x=v[0];p->y=storyY+v[1];p->z=v[2];p->w=1;
 r->x=v[3];r->y=v[4];r->z=v[5];r->w=1;
 if(!reverse37&&finish30&&dt-finish30>=95&&dt-finish30<=215){
   int n=dt-finish30;
   float q=(n-95)/105.f;if(q>1)q=1;
   extern void BtlCharApi_GetNodePos(int,int,Vec4*);
   Vec4 head;BtlCharApi_GetNodePos(BtlChar_Get(storyActor)->objId,3,&head);
   static Vec4 stable;
   if(n>=168&&n<=171)head=stable;else stable=head;
   float dist=18.f+36.f*q,angle=.14f+1.18f*q*q;float settle=(n-191)/21.f;if(settle>1)settle=1;if(settle>0)dist-=9*settle*settle*(3-2*settle);
   extern float Port_sinf(float),Port_cosf(float);
   p->x=head.x-5;p->y=head.y-dist*Port_sinf(angle);p->z=head.z+dist*Port_cosf(angle);
   p->w=1;r->x=-angle;r->y=3.14159265f-.12f;r->z=0;r->w=1;
   return 1;
  }
  if(!reverse37&&finish30&&dt-finish30>212){
 float a=(dt-finish30-212)/58.f;if(a>1)a=1;a=a*a*(3-2*a);
 p->x-=3.2f*a; p->z-=1.f*a;
 }
 int age=dt-storyAt,h=dfDuel?dt-dfDuel:-1;
 if(age>=55&&age<111){
  p->x=27;p->y=storyY-10;p->z=14+age*.12f;r->x=0;r->y=-.82f;r->z=0;
 }else if(age>=111&&age<155){
  p->x=-30;p->y=storyY-11;p->z=-18;r->x=0;r->y=2.39f;r->z=0;
 }else if(age>=155&&h<0){
  p->x=29;p->y=storyY-11;p->z=54;r->x=0;r->y=-.98f;r->z=0;
 }
 if(h>=0&&!finish30){
  if(h<61){p->x=155-h*.65f;p->y=storyY-36;p->z=0;r->x=-.17f;r->y=-1.57079633f;r->z=.05f;}
  else if(h<111){p->x=-28;p->y=storyY-11;p->z=-58;r->x=0;r->y=2.03f;r->z=0;}
  else if(h<168){p->x=21;p->y=storyY-10;p->z=46;r->x=0;r->y=-.66f;r->z=0;}
  else if(h>=270){p->x=105;p->y=storyY-20;p->z=-25;r->x=-.10f;r->y=-1.57f;r->z=0;}
 }
 if(finish30&&dt-finish30==0){p->x=390;p->y=storyY-20;p->z=-225;r->x=-.10f;r->y=-1.57f;r->z=0;}else if(finish30&&dt-finish30<18){int a=dt-finish30;p->x=450;p->y=storyY-34;p->z=105-2.f*(a<10?a:10);r->x=0;r->y=3.14f;r->z=0;}
 if(!noOrbit706()&&finish30&&dt-finish30>=62&&dt-finish30<68){
   p->x=18;p->y=storyY-12;p->z=-15;r->x=-.03f;r->y=-2.65f;r->z=0;
 }
 if(!finish30){
 if(age>=55&&age<111)p->z+=300;
 else if(age>=111&&age<155)p->z-=300;
 else if(age>=155&&h<0)p->z+=275;
 else if(h>=0&&h<61){p->x=480-h*3;p->y=storyY-60;}
 else if(h>=61&&h<111)p->z-=275;
 else if(h>=111&&h<168)p->z+=275;
 else if(h>=270){p->z=-225;p->x=390;}
 }
 if(h<0&&age>=185){p->x=518;p->y=storyY-75;p->z=0;r->x=-.13f;r->y=-1.57f;r->z=0;}
 if(h>=111&&!finish30){
   if(h<168||((h>=240||storyVegeta<0)&&h<270)){
    p->x=24;p->y=storyY-10;p->z=357;r->x=-.03f;r->y=-1.86f;r->z=.04f;
   }
   if(h>=111&&h<132&&storyAid>=0){
    float t=(h-111)/21.f;p->x=-52+6*t;p->y=storyY-20+7*t;p->z=356+2*t;r->y=1.56f+.06f*t;r->x=-.09f+.06f*t;
   }else if(storyAid>=0&&((h>=132&&h<166)||(h>=240&&h<270&&(!impact31||dt-impact31>=22)))){
    float t=h<166?(h-132)/34.f:(h-240)/30.f;
    p->x=-49+6*t;p->y=storyY-17+5*t;p->z=341-3*t;r->x=-.11f+.08f*t;r->y=1.24f-.1f*t;r->z=.024f;
   }
   if(h>=166&&h<205&&storyVegeta>=0){
    p->x=7;p->y=storyY-15;p->z=-377;r->x=-.09f;r->y=-.32f;r->z=.09f;
   }
   if(h>=205&&h<240&&storyVegeta>=0){
    float a=(h-205)/35.f;
    p->x=169+3*a;p->y=storyY-7;p->z=-341;r->x=.22f;r->y=1.78f;r->z=0;
   }
   if(age%5==0){
    extern void BtlCharApi_GetNodePos(int,int,Vec4*);Vec4 head;
    for(int k=0;k<4;k++){
     BtlCharApi_GetNodePos(BtlChar_Get(k)->objId,46,&head);
     Port_Dbg3("DF30 heads actor x y z",k,(int)head.x,(int)(head.y-storyY),(int)head.z);
    }
   }
 }
 if(!finish30&&h>=289){
  p->x=15;p->y=storyY-13;p->z=-355;r->x=.06f;r->y=-1.71f;r->z=0;
  
 }
 if(impact31&&!finish30&&dt-impact31>=0&&dt-impact31<22){
  p->x=9;p->y=storyY-14;p->z=-385;r->x=-.09f;r->y=-.32f;r->z=.09f;
 }
 if(!finish30&&h>=270&&h<289){float t=(h-270)/35.f;
   p->x=335-85*t;p->y=storyY-40;p->z=-95-155*t;r->y=-1.57f;r->x=-.09f;}
 if(!finish30&&h>=240&&h<270&&storyAid<0){p->x=20;p->y=storyY-12;p->z=346;r->x=-.04f;r->y=-1.57f;}
 if(h>=0&&h<61){p->x=525-h*3.5f;p->y=storyY-48;}
 if(age>=55&&age<185){
   if(age<97){float t=(age-55)/42.f;p->x=17-8*t;p->y=storyY-10;p->z=328+8*t;r->x=.015f;r->y=-.63f+.09f*t;r->z=.02f;}
   else if(age<121)ssCamera30(p,r,0,(age-97)/28.f);
   else if(age<152){float t=(age-121)/31.f;p->x=13-3*t;p->y=storyY-11;p->z=329+3*t;r->x=0;r->y=-.56f;r->z=0;}
   else if(age<170)ssCamera30(p,r,4,(age-152)/23.f);
   else {p->x=17;p->y=storyY-11;p->z=332;r->x=0;r->y=-.71f;r->z=0;}
 }
 if(!finish30&&h>=168&&h<240&&storyVegeta<0){
  p->x=360-2*(h-168);p->z=-20;p->y=storyY-44;r->x=-.1f;r->y=-1.55f;r->z=-.07f;
 }
 if(reverse37&&finish30&&dt-finish30>=18){
    Vec4 head;extern void BtlCharApi_GetNodePos(int,int,Vec4*);
    BtlCharApi_GetNodePos(BtlChar_Get(storyEnemy)->objId,46,&head);
    float d=45-(dt-finish30)*.17f;if(d<21)d=21;
    p->x=head.x+d*.48f;p->y=head.y+4;p->z=head.z+d*.88f;p->w=1;
    r->x=.04f;r->y=-2.642f;r->z=0;r->w=1;
 }
 if(!(reverse37&&finish30&&dt-finish30>=18))p->z+=lane706();
 if(age%20==0)Port_Dbg3("DF30 tick phase movie frame",age,h,u,timeline[u][1]);
 if(u%30==0)Port_Dbg3("DF movie time block frame actors",u,timeline[u][0],timeline[u][1],BtlChar_GetCount());
 return 1;}
 if(storyScene==703&&dead>=0&&dead==storyEnemy){
  int o=BtlChar_Get(dead)->objId,t=DFImpactAge(o);
  if(t>=0){
   extern void BtlCharApi_GetPos(int,Vec4*);Vec4 a;BtlCharApi_GetPos(o,&a);
   p->x=a.x-25-t*.35f;p->y=a.y-13;p->z=a.z-32-t*.4f;p->w=1;
   r->x=-.05f;r->y=.67f;r->z=.06f; r->w=1;return 1;
  }
 }
 if(storyScene==706&&DFSceneOn()){
  extern int Battle_GetStage(void);
  if(finish30&&noOrbit706()){
    Vec4 head;extern void BtlCharApi_GetNodePos(int,int,Vec4*);
    if(reverse37&&dt==finish30){
    extern void ground6127(void*,float);
    ground6127(BtlObj_Get(BtlChar_Get(storyEnemy)->objId),storyY);
   }
   BtlCharApi_GetNodePos(BtlChar_Get(reverse37?storyEnemy:storyActor)->objId,46,&head);
    int n=dt-finish30;
    extern float Port_sinf(float),Port_cosf(float),Port_atan2f(float,float);
    float a=(reverse37?0.f:3.14159265f)+.37f;
    float u=n/39.f;if(u>1)u=1;u=u*u*(3-2*u);
    float d=40+10*(1-u);
    p->x=head.x+Port_sinf(a)*d;p->z=head.z+Port_cosf(a)*d;p->y=head.y+6;p->w=1;
    r->x=Port_atan2f(-1,d);r->y=a+3.14159265f;r->z=0;r->w=1;return 1;
  }
  int age=dt-storyAt,duel=dfDuel?dt-dfDuel:-1;
  int vf=age>=64&&age<94,gf=age>=129&&age<164;
  int v2=duel>=80&&duel<101,g2=duel>=118&&duel<142;
  if(vf||gf||v2||g2){
   int veg=vf||v2,actor=veg?storyEnemy:storyActor;
   int time=vf?age-64:gf?age-129:v2?duel-80:duel-118;
   float u=time/(vf?30.f:gf?35.f:v2?21.f:24.f);
   float dist=17.f-4.f*u*(2.f-u);
   extern void BtlCharApi_GetNodePos(int,int,Vec4*);
   Vec4 head;
   BtlCharApi_GetNodePos(BtlChar_Get(actor)->objId,46,&head);
   float side=-1.f;
   p->x=head.x+side*.95f*dist;p->z=head.z+(veg?.31f:-.31f)*dist;
   p->y=head.y+(veg?3.f:1.6f);p->w=1;
   r->x=veg?.17f:.015f;r->y=side*(veg?-1.886f:-1.256f);r->z=(veg?.085f:-.085f)*(1-u);r->w=1;
   extern void StgBlur_SetPasses(int,int),StgBlur_SetScale(int,float,float,float);
   extern void StgBlur_SetColor0Rgba(int,int,int,int,int),StgBlur_SetColor1Rgba(int,int,int,int,int),StgBlur_SetColor2Rgba(int,int,int,int,int),StgBlur_SetColor3Rgba(int,int,int,int,int);
   int k=100*(1-u)+22;
   StgBlur_SetPasses(0,3);StgBlur_SetScale(0,3.f,2,2);
   StgBlur_SetColor0Rgba(0,128,128,128,k/7);StgBlur_SetColor1Rgba(0,128,128,128,k/3);
   StgBlur_SetColor2Rgba(0,128,128,128,k);StgBlur_SetColor3Rgba(0,128,128,128,64);
   if(!time)Port_Dbg3("DF focus",age,actor,(int)head.y,k);
   return 1;
  }
 int t=dt-storyAt,h=dfDuel?dt-dfDuel:-1;
 if(t<48){float u=t/48.f;float a=u*u*(3-2*u);return DFTravel(p,r,u,310*a,19,-8,-323,14,-144,44,32,-312,24,-131);}
 if(t<94)return DFTravel(p,r,(t-48)/46.f,310,-23,-4,-322,13,140,-11,-11,-335,6,142);
 if(t<164)return DFTravel(p,r,(t-94)/70.f,0,-24,-5,323,12,39,-12,-10,334,9,36);
 if(t<183)return DFTravel(p,r,(t-164)/19.f,310,28,-17,-368,-11,-54,40,-28,-381,-18,-50);
 if(t<199)return DFTravel(p,r,(t-183)/16.f,155,548,-25,-90,2,-90,690,-17,0,0,-90);
 if(h<64)return DFTravel(p,r,h/64.f,155,690,-17,0,0,-90,525,-14,0,0,-90);
 if(h<101)return DFTravel(p,r,(h-64)/37.f,310,53,-24,-367,-12,-73,37,-23,-365,-16,-70);
 if(h<171)return DFTravel(p,r,(h-101)/70.f,0,54,-8,336,7,-75,29,-10,340,9,-71);
 if(reverse37&&h>=171){
   if(finish30)return DFTravel(p,r,0,0,33,-12,-319,0,-133,0,0,0,0,0);
   if(h<209)return DFTravel(p,r,(h-171)/38.f,155,615,-32,0,3,-90,511,15,73,2,-90);
   if(h<247)return DFTravel(p,r,(h-209)/38.f,310,48,-22,-365,-16,-70,55,-21,-361,-14,-72);
   if(h<260)return DFTravel(p,r,(h-247)/13.f,0,75,-9,336,7,-75,96,-10,340,9,-71);
   return DFTravel(p,r,(h-260)/29.f,35,370,-12,256,-3,-90,331,-12,295,-3,-90);
  }
  if(h<190)return DFTravel(p,r,(h-171)/19.f,155,615,-32,0,3,-90,520,-45,-70,4,-90);
 if(finish30)return DFTravel(p,r,0,0,33,-12,319,0,-47,0,0,0,0,0);
 if(h>=190&&h<205){
     Vec4 head;extern void BtlCharApi_GetNodePos(int,int,Vec4*);
     BtlCharApi_GetNodePos(BtlChar_Get(storyEnemy)->objId,46,&head);
     float t=(h-190)/15.f;
     p->x=head.x+10+5*t;p->y=head.y-1.8f;p->z=head.z+7.f+3.5f*t;p->w=1;
     r->x=-.155f;r->y=-2.18f;r->z=-.04f*t;r->w=1;return 1;
    }
    float n=h-190,d=travel706(n),u=n/99.f;
 float pull=(n-57.f)/42.f;if(pull<0)pull=0;
 extern char *getenv(const char *);
  int variant=1;
  if(pull>1)pull=1;
  float q=(n-79.f)/20.f;if(q<0)q=0;if(q>1)q=1;
  float zoom=46+11*u+(variant?30*pull*pull*(3-2*pull):122*pull*pull);
 float lead=variant?24*q*q*(3-2*q):n>79?(n-79)*(n-79)*.42f:0;
 if(h==190||h==216||h==248||h==280||h==288)Port_Dbg3("DF706 cam",h,variant,(int)(zoom*100),(int)(lead*100));p->x=zoom;p->y=storyY-318-.443f*(d-lead)+(.51f+.11f*u)*zoom;p->z=lane706()-350-d+lead+(.13f+.20f*u)*zoom;p->w=1;
 r->x=.54f;r->y=-1.5707963f;r->z=0;r->w=1;return 1;

 }
 if(storyAt&&storyScene>=703&&!dfDuel&&dt-storyAt>=156&&BtlSeq_GetState()==3&&dt-storyAt<196){
   p->x=0;p->y=storyY-22;p->z=-675;p->w=1;r->x=-.015f;r->y=0;r->z=0;r->w=1;return 1;
 }
 if(storyAt&&storyScene>=703&&dfDuel&&BtlSeq_GetState()==3&&dt-dfDuel>=36&&dt-dfDuel<141){
   Vec4 a,b;
   extern void BtlCharApi_GetPos(int,Vec4*);
   BtlCharApi_GetPos(BtlChar_Get(storyActor)->objId,&a);
   BtlCharApi_GetPos(BtlChar_Get(storyEnemy)->objId,&b);
   if((dt-dfDuel)%20==0){Port_Dbg3("DF struggle positions xz",(int)a.x,(int)a.z,(int)b.x,(int)b.z);}
   float u=(dt-dfDuel-36)/105.f;
   p->x=(a.x+b.x)*.5f;p->y=(a.y+b.y)*.5f-70.f-46*u;p->z=(a.z+b.z)*.5f-680+115*u;p->w=1;
   r->x=-.085f-.092f*u;r->y=0;r->z=.04f-.08f*u;r->w=1;return 1;
 }


 if(DFSceneOn()){
 int t=dt-storyAt;
 if(storyScene>=703){
 if(t<36)return DFTravel(p,r,t/36.f,-35,0,-195,-790,-10,0,0,-65,-637,-1,0);
 int b=t-36;
 int n=b<60?30:b<100?20:10;b-=b<60?0:b<100?60:100;
 int side=b<n,who=(side==(storyScene==703))?storyEnemy:storyActor;
 float u=(float)(b%n)/n;
 extern void BtlCharApi_GetNodePos(int,int,Vec4*);
 extern float Port_sinf(float),Port_cosf(float);
 Vec4 head;BtlCharApi_GetNodePos(BtlChar_Get(who)->objId,46,&head);
 float yaw=side?2.73f-u*.32f:-.74f-u*.34f,d=38-14*u;
 p->x=head.x-Port_sinf(yaw)*d;p->y=head.y+2.7f;p->z=head.z-Port_cosf(yaw)*d;p->w=1;
 r->x=0;r->y=yaw;r->z=0;r->w=1;return 1;
 }
 if(storyScene==702){
 if(t>=155&&t<203){
   int id=BtlChar_Get(frieza702?storyEnemy:storyActor)->objId;
   Vec4 head,dir;extern void BtlCharApi_GetNodePos(int,int,Vec4*);
   extern int DFFace(int,Vec4*);extern float Port_atan2f(float,float),Port_sinf(float),Port_cosf(float);
   BtlCharApi_GetNodePos(id,46,&head);
   static float eye;
   if(t==155){
    eye=DFFace(id,&dir)?Port_atan2f(dir.x,dir.z)+3.14159265f:(frieza702?3.14159265f:0)-2.3f;
    Port_Dbg3("6127 gaze",t,(int)(100*eye),id,frieza702);
   }
   float u=(t-155)/48.f;
   float turn=t<=167?0:(t-167)/24.f;if(turn>1)turn=1;turn=turn*turn*(3-2*turn);
   float theta=eye-.42f+.22f*u;
   float desired=(frieza702?3.14159265f:0)-.68f;
   float diff=desired-theta;
   while(diff>3.14159265f)diff-=6.2831853f;
   while(diff< -3.14159265f)diff+=6.2831853f;
   theta+=diff*turn;
   float distance=12.f-4.f*u*(2-u)+5*turn;
   p->x=head.x-distance*Port_sinf(theta);p->z=head.z-distance*Port_cosf(theta);
   p->y=head.y+1.7f-2.65f*turn;p->w=1;
   r->x=.18f-.235f*turn;r->y=theta;r->z=0;r->w=1;return 1;
  }
  if(t<164){
   int cut=t>=46;
   int id=(frieza702!=cut)?storyEnemy:storyActor;
   Vec4 head;extern void BtlCharApi_GetNodePos(int,int,Vec4*);
   BtlCharApi_GetNodePos(BtlChar_Get(id)->objId,46,&head);
   float u=cut?(t-46)/70.f:t/46.f;if(u>1)u=1;
   u=u*u*(3-2*u);
   float theta=(frieza702?3.14159265f:0)+(cut?1.79f+.54f*u:t<46?-.88f-.32f*u:-2.15f-.32f*u);
   float d=cut?9-3.1f*u:32+18*u;
   if(cut){
    extern int DFFace(int,Vec4*);extern float Port_atan2f(float,float);
    Vec4 dir;
    if(DFFace(BtlChar_Get(id)->objId,&dir))
     theta=Port_atan2f(dir.x,dir.z)+3.14159265f-.84f+.69f*u;
    if(t>=118){
     float surge=(t-118)/46.f;
     d=27+22*surge*surge;
     theta=(frieza702?3.14159265f:0)+1.91f-.58f*surge;
    }
   }
   extern float Port_sinf(float),Port_cosf(float);
   p->x=head.x-d*Port_sinf(theta);p->z=head.z-d*Port_cosf(theta);p->y=head.y+d*(cut?-.024f:.062f);
   if(!cut){float lead=1.f-2*u;p->y-=lead*4; p->x+=(frieza702?-1:1)*lead*12;}p->w=1;
   r->x=cut?-.105f:.077f+.065f*u;r->y=theta;r->z=.025f*(1-u);r->w=1;return 1;
 }
 extern int Battle_GetStage(void);
 if(Battle_GetStage()==8&&finish30&&dt-finish30>=12){
   Vec4 head;extern void BtlCharApi_GetNodePos(int,int,Vec4*);
   BtlCharApi_GetNodePos(BtlChar_Get(storyActor)->objId,46,&head);
   p->x=head.x+28;p->y=head.y+4;p->z=head.z-32;p->w=1;
   r->x=.025f;r->y=-.72f;r->z=0;r->w=1;return 1;
 }
 if(send702()>=0&&(!frieza702||send702()>1)){int h=send702();p->x=450;p->y=storyY-34;p->z=lane706()+105-2*(h<10?h:10);r->x=0;r->y=3.14159f;r->z=0;return 1;}
 if(dfDuel&&dt-dfDuel>=198&&(!finish30||(frieza702&&send702()>=0&&send702()<2))){
 extern void BtlCharApi_GetNodePos(int,int,Vec4*);Vec4 v;
 BtlCharApi_GetNodePos(BtlChar_Get(storyEnemy)->objId,46,&v);
 float u=(dt-dfDuel-198)/55.f;if(u>1)u=1;
 extern int DFFace(int,Vec4*);extern float Port_atan2f(float,float),Port_sinf(float),Port_cosf(float);Vec4 dir;
 float a=0;if(DFFace(BtlChar_Get(storyEnemy)->objId,&dir))a=Port_atan2f(dir.x,dir.z);
 a+=.015f;float d=5.35f-.85f*u;p->x=v.x+d*Port_sinf(a);p->z=v.z+d*Port_cosf(a);p->y=v.y-1.04f;p->w=1;
 r->x=-.14f;r->y=a+3.14159265f;r->z=0;r->w=1;return 1;}
 if(finish30&&dt-finish30>=35)return DFTravel(p,r,(dt-finish30-35)/15.f,0,15,-15,325,0,-31,13,-15,328,0,-31);if(finish30)return DFTravel(p,r,(dt-finish30)/50.f,0,490,-84,-336,-9,-90,425,-80,-344,-9,-90);if(t<(frieza702?180:186)){
 int id=frieza702?storyEnemy:storyActor;
 Vec4 head;extern void BtlCharApi_GetNodePos(int,int,Vec4*);
 BtlCharApi_GetNodePos(BtlChar_Get(id)->objId,46,&head);
 float u=(t-164)/(frieza702?16.f:22.f),d=13-7*u*(2-u);
 extern float Port_sinf(float),Port_cosf(float);
 float theta=(frieza702?3.14159265f:0)-2.15f-.32f*u;
 p->x=head.x-d*Port_sinf(theta);p->z=head.z-d*Port_cosf(theta);p->y=head.y-.43f;p->w=1;
 r->x=-.065f;r->y=theta;r->z=.02f*(1-u);r->w=1;return 1;
 }
 if(frieza702&&t<226){
 Vec4 at=BtlChar_GetPos(BtlChar_Get(storyEnemy))->pos;at.z-=lane706();if(t>=215){at.x=0;at.y=storyY;at.z=-350;}
 return DFTravel(p,r,(t-180)/38.f,storyY-at.y,at.x-36,-10,at.z+4,0,96,at.x-29,-12,at.z+9,-3,107);}
 if(!frieza702&&t<232){
 Vec4 at=BtlChar_GetPos(BtlChar_Get(storyActor))->pos;
 at.z-=lane706();return DFTravel(p,r,(t-186)/38.f,storyY-at.y,at.x+36,-10,at.z-4,0,-84,at.x+29,-12,at.z-9,-3,-73);}
 if(t<223){
 float side=frieza702?-1.f:1.f;
 return DFTravel(p,r,(t-195)/28.f,0,10,-16,(frieza702?354:814)*side,0,frieza702?-74:-106,9,-16,(frieza702?344:804)*side,0,frieza702?-123:-57);}
 if(t<233)return DFTravel(p,r,(t-223)/10.f,0,48,-13,frieza702?-308:768,-1,frieza702?-131:-49,88,-18,frieza702?-275:735,-3,frieza702?-131:-49);
 if(dfDuel){
    int beat=dt-dfDuel;
    if(!frieza702&&beat>=68&&beat<132)
     return DFTravel(p,r,(beat-68)/64.f,0,49,-17,-827,-5,-67,32,-13,-818,-2,-71);
    if(frieza702&&beat>=132&&beat<198)
     {
      extern void BtlCharApi_GetNodePos(int,int,Vec4*);
      Vec4 face;
      BtlCharApi_GetNodePos(BtlChar_Get(storyActor)->objId,46,&face);
      float t=(beat-132)/66.f,dist=15.f-6.f*t*(2.f-t);
      p->x=face.x+dist;p->y=face.y-dist*.26f;p->z=face.z+dist*.16f;p->w=1;
      r->x=-.27f;r->y=-1.78f;r->z=.09f*(1.f-t);r->w=1;
      if(beat==132||beat==188)Port_Dbg3("705 side",beat,(int)face.x,(int)face.y,(int)face.z);
      return 1;
     }
   }
   if(dfDuel&&dt-dfDuel>=68&&dt-dfDuel<132)return DFTravel(p,r,(dt-dfDuel-68)/64.f,0,65,-20,frieza702?-308:-768,-6,-123,38,-15,frieza702?-332:-792,-3,-115);
 if(dfDuel&&dt-dfDuel>=132&&dt-dfDuel<198)return DFTravel(p,r,(dt-dfDuel-132)/66.f,0,74,-18,frieza702?300:760,-4,-56,40,-14,frieza702?324:784,-2,-57);
 return DFTravel(p,r,(t-226)/240.f,0,950,-130,10,-7,-90,675,-55,0,-4,-90);
 }
 return DFTravel(p,r,t/48.f,0,.836,-1.85,-2.856,9.538,-89.654,-51.025,-24.186,-.359,-55.874,-88.397);
 }
 if(!groupUntil||dt>groupUntil||BtlSeq_GetState()!=3||!localDF()||!aliveDF(groupLead))return 0;
 *p=groupEye;*r=groupRot;return 1;
}

int DFPair(void){
 extern int BtlCharApi_GetChara(int);
 if(!aliveDF(dk)||dead<0||dead>=BtlChar_GetCount())return 0;
 int win=BtlCharApi_GetChara(BtlChar_Get(dk)->objId),lose=BtlCharApi_GetChara(BtlChar_Get(dead)->objId);
 Port_Dbg3("DF matchup winner loser ko actor",win,lose,koKind,dk);
 if(storyDF)return storyDF;
 if(win==16&&lose==3)return 608;if(win==3&&lose==16)return 607;if(win==16&&lose==31)return 605; if(win==31&&(lose==107||lose==108))return 606; if(win==31&&lose==3)return 603; if(win==3&&(lose==107||lose==108))return 604; if(win==16&&(lose==107||lose==108)&&koKind==0x12f)return 602;return win==3&&lose==31&&(koKind==0x12e||koKind==0x12f)?koKind:0;
}
int DFPoseObj(void){
 if(!DFArmed()||!localDF()||!aliveDF(dk)||aliveDF(dead)||!DFRecent())return -1;
 if(BtlSeq_GetState()!=3&&BtlSeq_GetState()!=4)return -1;
 for(int j=0;j<BtlChar_GetCount();j++)if(aliveDF(j)&&Port_IsEnemy(dk,j))return -1;
 return BtlChar_Get(dk)->objId;
}
int DFPoseId(void){extern int BtlAnim_GetId(void*);return BtlAnim_GetId(BtlChar_Get(dk));}

float DFLength(void){extern float BtlAnim_GetLength(void*);return BtlAnim_GetLength(BtlChar_Get(dk));}

int DFHoldTransform(int i){if(storyAt&&(storyScene==701||storyScene==703||storyScene==706))return 1;
 if((unsigned)i>=16||dt<=0||BtlSeq_GetState()!=3||!localDF())return 0;
 if(dfShot[i]&&dt<=dfFire[i]+24)return 1;
 for(int k=0;k<4;k++)if(dfExpiry[k]>=dt&&(dfContrib[k]&(1<<i))&&aliveDF(dfOriginal[k])&&BtlChar_TestFlag(BtlChar_Get(dfOriginal[k]),6)&&aliveDF(dfLeader[k])&&Port_TargetHuman(dfLeader[k]))return 1;
 return 0;
}

int DFShortLift(int i){
 if((unsigned)i>=16||dt<=0||BtlSeq_GetState()!=3||!localDF()||!Port_TargetHuman(i)||DFCurrent(i)!=94)return 0;
 int k=BtlChar_Get(i)->pad;
 if((unsigned)k>=4||dfLeader[k]!=i||dfExpiry[k]<dt||dfCount[k]<1||dfCount[k]>4||dfVictim[k]!=gPortTarget[i]||!aliveDF(dfVictim[k]))return 0;
 return dt<=dfExpiry[k]-9&&DFCurrent(dfVictim[k])==0xc0;
}



int DFNativePose(int i){
 /* Zangya's model separates at the wrists and boots on procedural recoil.
    Leave her native hit and knockout animation intact, including split views. */
 if(i>=0&&i<BtlChar_GetCount()){
  extern int BtlCharApi_GetChara(int);
  int oid=BtlChar_Get(i)->objId;
  if(oid>=0&&BtlCharApi_GetChara(oid)==134){
   static int reported;
   if(!reported){Port_Dbg3("native impact actor/object/character/views",i,oid,134,Port_TagTourViews());reported=1;}
   return 1;
  }
 }
 if(dt<=0||i<0||i>=BtlChar_GetCount()||!localDF())return 0;
 int state=BtlSeq_GetState();

 if(state<3||state>6||i!=dead||dk<0||dk>=BtlChar_GetCount()||aliveDF(i))return 0;
 for(int n=0;n<BtlChar_GetCount();n++)if(aliveDF(n)&&Port_IsEnemy(dk,n))return 0;
 return 1;
}


int counter706(void){return storyAt&&storyScene==706&&reverse37;}
 int after706(void){
  int state=BtlSeq_GetState();
  if(noOrbit706()||!counter706()||!dfDuel||!finish30||(state!=3&&state!=4&&state!=6))return -1;
  extern int DFResultFrame(void);
  if(state==6)return 200;
  return state==4?38+DFResultFrame():dt-finish30;
 }
  int DFPlanetFrame(void){
   extern int Battle_GetStage(void);
   if(noOrbit706())return 0;
   if(storyScene==706&&storyAt&&dfDuel&&(BtlSeq_GetState()==3||BtlSeq_GetState()==4)){
     int base=reverse37?705000:703000;
     if(!finish30)return base;
     extern int DFResultFrame(void);
     int f=BtlSeq_GetState()==4?38+DFResultFrame():dt-finish30;
     if(f>=64||f<0)return 0;
     return base+1+f;
   }
 if(storyScene==702&&storyAt&&dfDuel&&(BtlSeq_GetState()==3||BtlSeq_GetState()==4)){
 int h=finish30?dt-finish30-18:-1;
 if(BtlSeq_GetState()==4){extern int DFResultFrame(void);h=30+DFResultFrame();}
 return h>=64?0:(frieza702?705000:702000)+(h<0?0:h+1);
 }
 if(0){
 int n=dt-dragonStart-128;return dragonStart&&n>=0&&n<185?701001+n*64/185:0;
 }
 if(storyScene<703||storyScene>704||!dfDuel||!storyAt)return 0;
 int offset=(reverse37?704:storyScene)*1000;
 if(reverse37&&storyScene==703&&finish30&&dt-finish30>=75){
   extern int DFResultFrame(void);
   if(BtlSeq_GetState()==3)return offset+58;
   if(BtlSeq_GetState()==4){
    int n=DFResultFrame()-52;
    return n<0?offset+58:n<6?offset+59+n:0;
   }
   return 0;
 }
 if(storyScene==703){
   if(!finish30||dt-finish30<18)return offset;
   int f=dt-finish30-18;
    extern int Battle_GetStage(void);
    if(Battle_GetStage()==7&&!reverse37&&f>=0){
     return f>=182?0:offset+1+(f<174?f*58/174:58+(f-174)*6/8);
    }
   extern int Battle_GetStage(void);if(Battle_GetStage()==42&&!reverse37&&f>=0)f=f>=145?64:f*64/145;
   return f<64?offset+1+f:0;
 }
 if(dk!=storyActor||dead!=storyEnemy||koTick<dfDuel)return offset;
 extern int DFResultFrame(void);
 int clock=DFResultFrame();
 int index=clock>=0?clock+29:dt-koTick-(16);
 if(index<0)return offset;
 if(index>=64)return 0;
 return offset+index+1;
}
int DFImpactSource(void){return BtlChar_Get(storyActor)->objId;}


int DF31lead(int i){
 if(storyScene==706){int h=dt-dfDuel;
 int l=h<130?-h/10:h<146?-13:h<186?-13+(h-146):27;
 if(reverse37&&h>=158){int n=h-158;l=-1-n*26/54;if(l< -27)l=-27;}
 return i==storyActor?l:-l;}
 int h=dt-dfDuel;
 int bias=impact31||h>=195?-6:storyAid>=0&&h>=145?0:3;
 return (i==storyEnemy)!=reverse37?bias:-bias;
}
int DF31assist(int owner){
 if(impact31||!storyAt||storyScene!=703||!veg30||!dfDuel||finish30||storyVegeta<0||dt-dfDuel>255||owner!=BtlChar_Get(storyVegeta)->objId)return -1;
 return BtlChar_Get(storyEnemy)->objId;
}
void DF31report(int hit,float x,float y,float z){
 if(hit){if(impact31)return;impact31=dt;}
 Port_Dbg3(hit?"DF31 contact tick xyz":"DF31 ray tick xyz",dt,(int)x,(int)(y-storyY),(int)z);
}

int DF35age(int obj){
 if(storyAt&&storyScene==703&&dfDuel&&storyAid>=0&&obj==BtlChar_Get(storyAid)->objId&&dt-dfDuel>=126)return dt-dfDuel-126;
 return -1;
}


int DFMeet37(int a,int b){
 if(storyScene==706)return DFSceneOn()&&!dfDuel&&!finish30&&dt-storyAt>=199&&dt-storyAt<270&&cast30(a,b); if(storyScene==702)return DFSceneOn()&&!dfDuel&&!finish30&&dt-storyAt>=(frieza702?227:225)&&dt-storyAt<248&&cast30(a,b);if(storyScene!=703||!DFSceneOn()||dfDuel||finish30||dt-storyAt<199||dt-storyAt>220||!cast30(a,b))return 0;
 Port_Dbg3("DF37 meet",dt,a,b,dt-storyAt);return 1;
}

int DFTest37(int i,int n,int type,int z) {
 if((storyScene==702||storyScene==706)&&DFSceneOn()&&!dfDuel&&!finish30&&dt-storyAt>=185&&dt-storyAt<270&&(i==storyActor||i==storyEnemy)){
 Port_Dbg3("Namek launch",dt-storyAt,i,n*100+type,z);return dt-storyAt>=(storyScene==706?199:frieza702?227:225)&&type==1;}
 if(storyScene==703&&DFSceneOn()&&!dfDuel&&!finish30&&dt-storyAt>=186&&dt-storyAt<222&&(i==storyActor||i==storyEnemy)){
 Port_Dbg3("DF37 launch",dt-storyAt,i,n*100+type,z);return dt-storyAt>=199;
 }
 return 0;
}

int DFPairFree37(int i){if(storyScene==702||storyScene==706)return DFSceneOn()&&dt-storyAt>=160&&dt-storyAt<260&&(i==storyActor||i==storyEnemy);return storyScene==703&&DFSceneOn()&&!finish30&&dt-storyAt>=130&&dt-storyAt<235&&(i==storyActor||i==storyEnemy);}

int DF38CleanView(void){
 int state=BtlSeq_GetState();
 return storyAt&&storyScene==703&&(dt<storyAt||finish30)&&(state==3||state==4||state==6);
}

int D701Pair(int i){return storyAt&&storyScene==701&&dragonStart&&storyFired==1&&(i==storyActor||i==storyEnemy);}

int CoilAge(void *obj,Vec4 *out){
 if(!storyAt||storyScene!=701||!dragonStart||storyFired!=1||BtlSeq_GetState()!=3)return -1;
 int *part=(int*)((char*)BtlChar_Get(storyActor)+0x1330);
 extern void *BtlObj_Get(int);
 if(!part[0]||BtlObj_Get(part[2])!=obj)return -1;
 BtlCharApi_GetNodePos(BtlChar_Get(storyEnemy)->objId,3,out);return dt-dragonStart;
}
int DragonLight(void){return storyAt&&storyScene==701&&dragonStart&&BtlSeq_GetState()==3?dt-dragonStart:0;}

int AshAge(void *obj){
 extern void *BtlObj_Get(int);
 int age=DragonLight();
 if(!storyAt||storyScene!=701||!dragonStart||storyFired!=1||BtlSeq_GetState()!=3||BtlObj_Get(BtlChar_Get(storyEnemy)->objId)!=obj)return -1;
 return age;
}

// wrapOnly701
int wrapOnly701(void *obj){
 if(storyScene==701&&storyAt&&dragonStart&&dt-dragonStart>=188&&BtlSeq_GetState()==3){
    int *part=(int*)((char*)BtlChar_Get(storyActor)+0x1330);
    if(part[0]==1&&obj==BtlObj_Get(part[2]))return 1;
   }
   if(storyScene==701&&storyAt&&dragonStart&&dt-dragonStart>=188&&storyEnemy>=0&&BtlSeq_GetState()==3&&obj==BtlObj_Get(BtlChar_Get(storyEnemy)->objId))return 1;
 extern void *BtlObj_Get(int);
 int age=DragonLight();
 if(age>=188&&storyEnemy>=0&&obj==BtlObj_Get(BtlChar_Get(storyEnemy)->objId))return 1;
 return age>=56&&age<188&&storyActor>=0&&obj==BtlObj_Get(BtlChar_Get(storyActor)->objId);
}

int Freezer702(void){return frieza702&&storyScene==702;}

int ImpactFace702(void *obj){return storyScene==702&&dfDuel&&dt-dfDuel>=199&&(!finish30||dt-finish30<15)&&BtlObj_Get(BtlChar_Get(storyEnemy)->objId)==obj;}

int DFProtectO(void *chr){
 extern int Battle_GetStage(void);
 return storyAt&&storyScene>=702&&BtlSeq_GetState()==3&&Battle_GetStage()==43&&
 (chr==BtlChar_Get(storyActor)||chr==BtlChar_Get(storyEnemy));
}

int Firing702(void* obj){
 return storyScene==702&&!frieza702&&dfDuel&&!finish30&&dt-dfDuel<90&&BtlObj_Get(BtlChar_Get(storyActor)->objId)==obj?(dt-dfDuel<30?2:1):0;
}

int Pivot702(void* o){
 if(!storyAt||storyScene!=702||finish30||BtlSeq_GetState()!=3||storyActor<0||storyEnemy<0||BtlObj_Get(BtlChar_Get(frieza702?storyEnemy:storyActor)->objId)!=o)return -1;
 if(dfDuel)return dt-dfDuel<105?300+dt-dfDuel:-1;
 return dt-storyAt+(frieza702&&dt-storyAt>=164?6:0);
}

int dfWrist(int obj){
    int t=dt-storyAt+(frieza702?6:0);
    return storyScene==702&&DFSceneOn()&&t>=192&&t<224&&storyEnemy>=0&&storyActor>=0&&BtlChar_Get(frieza702?storyEnemy:storyActor)->objId==obj;
   }
   int wristGlow702(int obj){
    if(!storyAt||storyScene!=702||storyEnemy<0||storyActor<0||!DFSceneOn())return 0;
    int t=dt-storyAt+(frieza702?6:0);
    if(t<192||t>=225||BtlChar_Get(frieza702?storyEnemy:storyActor)->objId!=obj)return 0;
    return t-191;
   }
   int GoldTime702(void){return 0;
 int t=dt-storyAt+(frieza702?6:0);
 return storyAt&&storyScene==702&&storyEnemy>=0&&storyActor>=0&&BtlSeq_GetState()==3&&t>=197&&t<227?t-196:0;
}
int GoldPoint702(int node){
 if(!GoldTime702())return 0;
 extern int Port_ModHudProjectFine(int,Vec4*,int*,int*);
 extern void BtlCharApi_GetNodePos(int,int,Vec4*);
 Vec4 v;int x,y;BtlCharApi_GetNodePos(BtlChar_Get(frieza702?storyEnemy:storyActor)->objId,node,&v);v.w=1;
 if(!Port_ModHudProjectFine(0,&v,&x,&y)||x<=0||y<=0||x>=8192||y>=7168)return 0;
 return x*8192+y;
}

int burst706(void){return storyAt&&storyScene==706&&dfDuel&&!finish30&&BtlSeq_GetState()==3?dt-dfDuel:-1;}
int beam706(void){return burst706()>=123?BtlChar_Get(storyActor)->objId:-1;}

int DF702Audible(int owner){
 return liveDFaudio()&&(owner==storyActor||owner==storyEnemy);
}
int DFGoneSound(int owner,int kind,int id){
 if(storyAt&&storyScene==706&&finish30&&dt>=finish30&&dt-finish30<70&&kind>=0&&kind<4&&id==27)return 1;
 if(storyAt&&finish30&&dt>=finish30&&dt-finish30<300&&(BtlSeq_GetState()==3||BtlSeq_GetState()==4)){
   int n=dt-finish30;
   if((kind==0&&((storyScene>=702&&storyScene<=706&&id==32)||(storyScene==706&&id==31)))||
      (storyScene==703&&((kind==0&&id==31)||(kind>=1&&kind<4&&id==27))&&(reverse37||n<175))){
     Port_Dbg3("DF cut noise",owner,kind,id,n);return 1;
   }
 }
 if(kind==4&&id==0x8d31)return storyScene==706&&reverse37&&storyAt;
 if(!storyAt||storyScene<701||storyScene>706||owner!=(reverse37?storyActor:storyEnemy))return 0;
 if(storyScene==701){if(!dragonCut||dt-dragonCut<50)return 0;}else if(!finish30||dt<finish30)return 0;
 if(BtlSeq_GetState()==3&&BtlChar_GetCount()>2&&storyFired==2&&aliveDF(owner))return 0;
 Port_Dbg3("706 gone",owner,kind,id,dt);return 1;
}

extern int __real_Port_ModHudProject(int,Vec4*,int*,int*);
int __wrap_Port_ModHudProject(int q,Vec4*p,int*x,int*y){
 if(storyScene==701&&DFSceneOn()&&dragonStart&&dt-dragonStart>=18)return 0;
 return __real_Port_ModHudProject(q,p,x,y);
}

void Anchor705(int lead,int clock){
 extern int Battle_GetStage(void);
 if(!frieza702||Battle_GetStage()!=3||lead<0)return;
 Vec4 *p=&BtlChar_GetPos(BtlChar_Get(lead))->pos;
 if(clock%25==0)Port_Dbg3("DF705 root",clock,(int)p->x,(int)p->y,(int)p->z);

}
int incoming702(float *x,float *y,float *k){
 if(storyScene!=702||!DFSceneOn())return 0;
 int t=dt-storyAt;if(t<132||t>=166)return 0;
 extern int Port_ModHudProjectFine(int,Vec4*,int*,int*);
 extern void BtlCharApi_GetNodePos(int,int,Vec4*);
 Vec4 p;int u,v;
 BtlCharApi_GetNodePos(BtlChar_Get(frieza702?storyEnemy:storyActor)->objId,46,&p);
 float a=(t-132)/34.f,gap=(frieza702?-1:1)*(7+18*(1-a)*(1-a));
 p.x-=gap*.6f;p.z-=gap*.8f;p.y+=1;p.w=1;
 if(!Port_ModHudProjectFine(0,&p,&u,&v))return 0;
 extern int Battle_GetStage(void);*x=u/8192.f-((frieza702||Battle_GetStage()==2)&&t>=155?.34f:0);*y=v/7168.f;*k=a;
 return 1;
}

int localWin6127(void){return storyScene==706&&reverse37&&noOrbit706();}

int recoil6127(void *p){int n=air706();return n>=0&&BtlObj_Get(BtlChar_Get(storyEnemy)->objId)==p?n:-1;}

extern int __real_Snd_PlaySeEx(unsigned int,int,int,int,int);
int __wrap_Snd_PlaySeEx(unsigned int mask,int id,int vol,int pan,int pitch){
 extern int Results6127(void),Battle_GetStage(void);
 extern int DFActive(void);
   if(mask==8&&id==10&&Battle_GetStage()==15&&(DFSceneOn()||DFActive())){
    vol=vol*18/100;
    Port_Dbg3("6127 storm",id,vol,dt,BtlSeq_GetState());
   }
   if(mask==8&&id==10&&Battle_GetStage()==3&&(Results6127()||(storyAt&&storyScene==702&&BtlSeq_GetState()==3))){
  Port_Dbg3("6127 stage burst skipped",mask,id,dt,BtlSeq_GetState());return -1;
 }
 if(mask==4&&id==22&&DFSceneOn()&&!dfDuel&&((storyScene==702&&dt-storyAt>=67&&dt-storyAt<155)||(storyScene==706&&dt-storyAt>=48&&dt-storyAt<164))){
    vol=vol*46/100;Port_Dbg3("6127 charge loop",dt-storyAt,id,vol,pan);
   }
   return __real_Snd_PlaySeEx(mask,id,vol,pan,pitch);
}
int hue6127(void){return storyScene==702?(frieza702?1:2):storyScene==703&&!reverse37?3:0;}
int impactTime6127(void){
 if(!storyAt||BtlSeq_GetState()!=3)return -1000;
 if(storyScene==703){
  if(finish30)return dt-finish30;
  if(dfDuel&&storyVegeta>=0&&dt-dfDuel>=181&&dt-dfDuel<223)return -400+dt-dfDuel-181;
 }
 if(storyScene!=702)return -1000;
 if(finish30)return dt-finish30;
 
 if(!dfDuel&&dt-storyAt>=141&&dt-storyAt<221)return -200+dt-storyAt-141;
 return -1000;
}

int progress6127(void){return finish30?dt-finish30-18:-1;}

int fist6127(void*obj){
 int h=DragonLight();
 return h>=186&&storyActor>=0&&BtlObj_Get(BtlChar_Get(storyActor)->objId)==obj?h-186:-1;
}
int gohan6127(void*obj){
 if(storyScene==703&&!reverse37&&finish30&&BtlSeq_GetState()==3&&storyActor>=0&&BtlObj_Get(BtlChar_Get(storyActor)->objId)==obj)return dt-finish30;
 return -1;
}
int purple6127(int o){
 return storyScene==702&&DFSceneOn()&&!dfDuel&&BtlChar_Get(frieza702?storyActor:storyEnemy)->objId==o;
}

int sceneMouth6127(void*obj,int *tick){
 if(!DFSceneOn()||storyActor<0)return 0;
 int a=obj==BtlObj_Get(BtlChar_Get(storyActor)->objId);
 if(storyScene==703&&!reverse37&&a&&finish30){*tick=dt-finish30-208;return 34237;}
 if(storyScene==706&&dfDuel&&!finish30){
   int n=dt-dfDuel;
   if(!reverse37&&n>=190&&n<219&&storyEnemy>=0&&obj==BtlObj_Get(BtlChar_Get(storyEnemy)->objId)){
    *tick=n-190;return 70625;
   }
   if(a&&n>=98){*tick=n-100;return 32859;}
   if(reverse37&&storyEnemy>=0&&obj==BtlObj_Get(BtlChar_Get(storyEnemy)->objId)&&n>=256){*tick=n-258;return 35726;}
 }
 return 0;
}

void lock704(int i,int n){
 extern int Battle_GetStage(void);
 if(Battle_GetStage()!=15||i<0)return;
 BtlFlagPose *p=BtlChar_GetPos(BtlChar_Get(i));
 p->pos=(Vec4){-15.46f,0.f,19.89f,1.f};
}

int flight6127(int id){return storyScene==702&&DFSceneOn()&&!dfDuel&&BtlChar_Get(frieza702?storyEnemy:storyActor)->objId==id?dt-storyAt:-1;}

int settleG6127(void *p){
   if(storyScene!=706||reverse37||!finish30||!noOrbit706()||!DFSceneOn()||storyActor<0||BtlObj_Get(BtlChar_Get(storyActor)->objId)!=p)return -1;
   return dt-finish30;
  }
  int settleV6127(void *p){
   if(storyScene!=706||!reverse37||!dfDuel||!noOrbit706()||!DFSceneOn()||storyEnemy<0||BtlObj_Get(BtlChar_Get(storyEnemy)->objId)!=p)return -1;
   if(!finish30)return dt-dfDuel>=286?0:-1;
   return 1+dt-finish30;
  }

int sample52_6127(void *p){
    if(!DFSceneOn()||storyScene!=701||storyActor<0||p!=BtlObj_Get(BtlChar_Get(storyActor)->objId))return -1;
    if(dragonStart)return 1000+dt-dragonStart;
    int n=dt-storyAt;
    return n==0|| (n>0&&n<=12&&DFAnim(storyActor)==52)?n:-1;
   }

int wind3_6127(void){return storyScene==702&&storyAt&&dt>=storyAt-24&&BtlSeq_GetState()==3;}

int cellLanding6127(void*p){
   extern int Battle_GetStage(void);
   if(!DFSceneOn()||storyScene!=703||!reverse37||!finish30||!noOrbit706()||storyEnemy<0||p!=BtlObj_Get(BtlChar_Get(storyEnemy)->objId))return -1;
   return dt-finish30+(lane706()?0:27);
  }

int localNamek6127(void){return storyScene==702&&noOrbit706();}

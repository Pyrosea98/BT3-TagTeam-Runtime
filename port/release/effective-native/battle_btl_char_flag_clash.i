# 1 "/tmp/bt3-af-1213-gt/src/battle/btl_char_flag_clash.c"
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
# 1 "/tmp/bt3-af-1213-gt/src/battle/btl_char_flag_clash.c" 2
# 1 "port/include/mod_combat_damage.h" 1




int Port_CombatDamageFrom(void *victim, int amount, int flags, int attacker);
# 2 "/tmp/bt3-af-1213-gt/src/battle/btl_char_flag_clash.c" 2
# 1 "port/include/mod_damage_safe.h" 1




static int MD_Clamp(long long v){return v>2147483647LL?2147483647:v<(-2147483647LL-1)?(-2147483647-1):(int)v;}
static int MD_Add(int a,int b){return MD_Clamp((long long)a+b);}
static int MD_MulDiv(int a,int b,int divisor){return divisor?MD_Clamp((long long)a*b/divisor):0;}
static int MD_FromDouble(double v){if(v!=v)return 0;return v>=0x1fffffffc00000p-22?2147483647:v<=(-0x10000000000000p-21)?(-2147483647-1):(int)v;}
static int MD_FloatScale(int value,float scale){float product=value*scale;return MD_FromDouble((double)product);}
static int MD_Round10(int value){int rem;if(value<10)return value;rem=value%10;return rem?MD_Add(value-rem,10):value;}
static int MD_ComboTimer(int damage){int v;if(damage>=20000)return 90;v=(int)(damage*0xf00000p-19f*0xd1b717p-37f)+30;return v>90?90:v;}
# 3 "/tmp/bt3-af-1213-gt/src/battle/btl_char_flag_clash.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 4 "/tmp/bt3-af-1213-gt/src/battle/btl_char_flag_clash.c" 2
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
# 5 "/tmp/bt3-af-1213-gt/src/battle/btl_char_flag_clash.c" 2

# 1 "/usr/x86_64-w64-mingw32/include/stdio.h" 1 3








# 1 "/usr/x86_64-w64-mingw32/include/corecrt_stdio_config.h" 1 3
# 10 "/usr/x86_64-w64-mingw32/include/corecrt_stdio_config.h" 3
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
# 11 "/usr/x86_64-w64-mingw32/include/corecrt_stdio_config.h" 2 3
# 10 "/usr/x86_64-w64-mingw32/include/stdio.h" 2 3

#pragma pack(push,8)
# 24 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  struct _iobuf {
    char *_ptr;
    int _cnt;
    char *_base;
    int _flag;
    int _file;
    int _charbuf;
    int _bufsiz;
    char *_tmpfname;
  };
  typedef struct _iobuf FILE;
# 78 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
# 1 "/usr/x86_64-w64-mingw32/include/_mingw_off_t.h" 1 3




  typedef long _off_t;

  typedef long off32_t;





  __extension__ typedef long long _off64_t;

  __extension__ typedef long long off64_t;
# 26 "/usr/x86_64-w64-mingw32/include/_mingw_off_t.h" 3
typedef off32_t off_t;
# 79 "/usr/x86_64-w64-mingw32/include/stdio.h" 2 3

__attribute__ ((__dllimport__)) FILE *__cdecl __acrt_iob_func(unsigned index);


  __attribute__ ((__dllimport__)) FILE *__cdecl __iob_func(void);
# 102 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  __extension__ typedef long long fpos_t;
# 142 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
extern
  __attribute__((__format__ (gnu_scanf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_sscanf(const char * __restrict__ _Src,const char * __restrict__ _Format,...);
extern
  __attribute__((__format__ (gnu_scanf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_vsscanf (const char * __restrict__ _Str,const char * __restrict__ Format,va_list argp);
extern
  __attribute__((__format__ (gnu_scanf, 1, 2))) __attribute__ ((__nonnull__ (1)))
  int __cdecl __mingw_scanf(const char * __restrict__ _Format,...);
extern
  __attribute__((__format__ (gnu_scanf, 1, 0))) __attribute__ ((__nonnull__ (1)))
  int __cdecl __mingw_vscanf(const char * __restrict__ Format, va_list argp);
extern
  __attribute__((__format__ (gnu_scanf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_fscanf(FILE * __restrict__ _File,const char * __restrict__ _Format,...);
extern
  __attribute__((__format__ (gnu_scanf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_vfscanf (FILE * __restrict__ fp, const char * __restrict__ Format,va_list argp);

extern
  __attribute__((__format__ (gnu_printf, 3, 0))) __attribute__ ((__nonnull__ (3)))
  int __cdecl __mingw_vsnprintf(char * __restrict__ _DstBuf,size_t _MaxCount,const char * __restrict__ _Format,
                               va_list _ArgList);
extern
  __attribute__((__format__ (gnu_printf, 3, 4))) __attribute__ ((__nonnull__ (3)))
  int __cdecl __mingw_snprintf(char * __restrict__ s, size_t n, const char * __restrict__ format, ...);
extern
  __attribute__((__format__ (gnu_printf, 1, 2))) __attribute__ ((__nonnull__ (1)))
  int __cdecl __mingw_printf(const char * __restrict__ , ... ) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (gnu_printf, 1, 0))) __attribute__ ((__nonnull__ (1)))
  int __cdecl __mingw_vprintf (const char * __restrict__ , va_list) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (gnu_printf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_fprintf (FILE * __restrict__ , const char * __restrict__ , ...) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (gnu_printf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_vfprintf (FILE * __restrict__ , const char * __restrict__ , va_list) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (gnu_printf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_sprintf (char * __restrict__ , const char * __restrict__ , ...) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (gnu_printf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_vsprintf (char * __restrict__ , const char * __restrict__ , va_list) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (gnu_printf, 2, 3))) __attribute__((nonnull (1,2)))
  int __cdecl __mingw_asprintf(char ** __restrict__ , const char * __restrict__ , ...) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (gnu_printf, 2, 0))) __attribute__((nonnull (1,2)))
  int __cdecl __mingw_vasprintf(char ** __restrict__ , const char * __restrict__ , va_list) __attribute__ ((__nothrow__));

extern
  __attribute__((__format__ (ms_scanf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_sscanf(const char * __restrict__ _Src,const char * __restrict__ _Format,...);
extern
  __attribute__((__format__ (ms_scanf, 1, 2))) __attribute__ ((__nonnull__ (1)))
  int __cdecl __ms_scanf(const char * __restrict__ _Format,...);
extern
  __attribute__((__format__ (ms_scanf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_fscanf(FILE * __restrict__ _File,const char * __restrict__ _Format,...);

extern
  __attribute__((__format__ (ms_printf, 1, 2))) __attribute__ ((__nonnull__ (1)))
  int __cdecl __ms_printf(const char * __restrict__ , ... ) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (ms_printf, 1, 0))) __attribute__ ((__nonnull__ (1)))
  int __cdecl __ms_vprintf (const char * __restrict__ , va_list) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (ms_printf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_fprintf (FILE * __restrict__ , const char * __restrict__ , ...) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (ms_printf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_vfprintf (FILE * __restrict__ , const char * __restrict__ , va_list) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (ms_printf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_sprintf (char * __restrict__ , const char * __restrict__ , ...) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (ms_printf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_vsprintf (char * __restrict__ , const char * __restrict__ , va_list) __attribute__ ((__nothrow__));
# 560 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  __attribute__((__format__ (ms_printf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl fprintf(FILE * __restrict__ _File,const char * __restrict__ _Format,...);
  __attribute__((__format__ (ms_printf, 1, 2))) __attribute__ ((__nonnull__ (1)))
  int __cdecl printf(const char * __restrict__ _Format,...);
  __attribute__((__format__ (ms_printf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl sprintf(char * __restrict__ _Dest,const char * __restrict__ _Format,...) ;

  __attribute__((__format__ (ms_printf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int __cdecl vfprintf(FILE * __restrict__ _File,const char * __restrict__ _Format,va_list _ArgList);
  __attribute__((__format__ (ms_printf, 1, 0))) __attribute__ ((__nonnull__ (1)))
  int __cdecl vprintf(const char * __restrict__ _Format,va_list _ArgList);
  __attribute__((__format__ (ms_printf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int __cdecl vsprintf(char * __restrict__ _Dest,const char * __restrict__ _Format,va_list _Args) ;

  __attribute__((__format__ (ms_scanf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl fscanf(FILE * __restrict__ _File,const char * __restrict__ _Format,...) ;
  __attribute__((__format__ (ms_scanf, 1, 2))) __attribute__ ((__nonnull__ (1)))
  int __cdecl scanf(const char * __restrict__ _Format,...) ;
  __attribute__((__format__ (ms_scanf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl sscanf(const char * __restrict__ _Src,const char * __restrict__ _Format,...) ;






#pragma GCC diagnostic push
#pragma GCC diagnostic ignored "-Wshadow"


  __attribute__((__format__ (ms_scanf, 1, 0))) __attribute__ ((__nonnull__ (1)))
  int __cdecl __ms_vscanf(const char * __restrict__ Format, va_list argp);
  __attribute__((__format__ (ms_scanf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_vfscanf (FILE * __restrict__ fp, const char * __restrict__ Format,va_list argp);
  __attribute__((__format__ (ms_scanf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_vsscanf (const char * __restrict__ _Str,const char * __restrict__ Format,va_list argp);

  static __attribute__ ((__unused__)) __inline__ __cdecl
  __attribute__((__format__ (ms_scanf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int vfscanf (FILE *__stream, const char *__format, __builtin_va_list __local_argv)
  {
    return __ms_vfscanf (__stream, __format, __local_argv);
  }

  static __attribute__ ((__unused__)) __inline__ __cdecl
  __attribute__((__format__ (ms_scanf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int vsscanf (const char * __restrict__ __source, const char * __restrict__ __format, __builtin_va_list __local_argv)
  {
    return __ms_vsscanf( __source, __format, __local_argv );
  }
  static __attribute__ ((__unused__)) __inline__ __cdecl
  __attribute__((__format__ (ms_scanf, 1, 0))) __attribute__ ((__nonnull__ (1)))
  int vscanf(const char *__format, __builtin_va_list __local_argv)
  {
    return __ms_vscanf (__format, __local_argv);
  }


#pragma GCC diagnostic pop






  __attribute__ ((__dllimport__)) int __cdecl _filbuf(FILE *_File);
  __attribute__ ((__dllimport__)) int __cdecl _flsbuf(int _Ch,FILE *_File);



  __attribute__ ((__dllimport__)) FILE *__cdecl _fsopen(const char *_Filename,const char *_Mode,int _ShFlag);

  void __cdecl clearerr(FILE *_File);
  int __cdecl fclose(FILE *_File);
  __attribute__ ((__dllimport__)) int __cdecl _fcloseall(void);



  __attribute__ ((__dllimport__)) FILE *__cdecl _fdopen(int _FileHandle,const char *_Mode);

  int __cdecl feof(FILE *_File);
  int __cdecl ferror(FILE *_File);
  int __cdecl fflush(FILE *_File);
  int __cdecl fgetc(FILE *_File);
  __attribute__ ((__dllimport__)) int __cdecl _fgetchar(void);
  int __cdecl fgetpos(FILE * __restrict__ _File ,fpos_t * __restrict__ _Pos);
  int __cdecl fgetpos64(FILE * __restrict__ _File ,fpos_t * __restrict__ _Pos);
  char *__cdecl fgets(char * __restrict__ _Buf,int _MaxCount,FILE * __restrict__ _File);
  __attribute__ ((__dllimport__)) int __cdecl _fileno(FILE *_File);



  __attribute__ ((__dllimport__)) char *__cdecl _tempnam(const char *_DirName,const char *_FilePrefix);
  __attribute__ ((__dllimport__)) int __cdecl _flushall(void);
  FILE *__cdecl fopen(const char * __restrict__ _Filename,const char * __restrict__ _Mode) ;
  FILE *fopen64(const char * __restrict__ filename,const char * __restrict__ mode);
  int __cdecl fputc(int _Ch,FILE *_File);
  __attribute__ ((__dllimport__)) int __cdecl _fputchar(int _Ch);
  int __cdecl fputs(const char * __restrict__ _Str,FILE * __restrict__ _File);
  size_t __cdecl fread(void * __restrict__ _DstBuf,size_t _ElementSize,size_t _Count,FILE * __restrict__ _File);
  FILE *__cdecl freopen(const char * __restrict__ _Filename,const char * __restrict__ _Mode,FILE * __restrict__ _File) ;
  int __cdecl fsetpos(FILE *_File,const fpos_t *_Pos);
  int __cdecl fsetpos64(FILE *_File,const fpos_t *_Pos);
  int __cdecl fseek(FILE *_File,long _Offset,int _Origin);
  long __cdecl ftell(FILE *_File);



  __attribute__ ((__dllimport__)) int __cdecl _fseeki64(FILE *_File,long long _Offset,int _Origin);
  __attribute__ ((__dllimport__)) long long __cdecl _ftelli64(FILE *_File);
# 684 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  int fseeko64(FILE* stream, _off64_t offset, int whence);
  int fseeko(FILE* stream, _off_t offset, int whence);

  _off_t ftello(FILE * stream);
  _off64_t ftello64(FILE * stream);
# 705 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  size_t __cdecl fwrite(const void * __restrict__ _Str,size_t _Size,size_t _Count,FILE * __restrict__ _File);
  int __cdecl getc(FILE *_File);
  int __cdecl getchar(void);
  __attribute__ ((__dllimport__)) int __cdecl _getmaxstdio(void);
  char *__cdecl gets(char *_Buffer) ;
  int __cdecl _getw(FILE *_File);


  void __cdecl perror(const char *_ErrMsg);


  __attribute__ ((__dllimport__)) int __cdecl _pclose(FILE *_File);
  __attribute__ ((__dllimport__)) FILE *__cdecl _popen(const char *_Command,const char *_Mode);





  int __cdecl putc(int _Ch,FILE *_File);
  int __cdecl putchar(int _Ch);
  int __cdecl puts(const char *_Str);
  __attribute__ ((__dllimport__)) int __cdecl _putw(int _Word,FILE *_File);


  int __cdecl remove(const char *_Filename);
  int __cdecl rename(const char *_OldFilename,const char *_NewFilename);
  __attribute__ ((__dllimport__)) int __cdecl _unlink(const char *_Filename);

  int __cdecl unlink(const char *_Filename) ;


  void __cdecl rewind(FILE *_File);
  __attribute__ ((__dllimport__)) int __cdecl _rmtmp(void);
  void __cdecl setbuf(FILE * __restrict__ _File,char * __restrict__ _Buffer) ;
  __attribute__ ((__dllimport__)) int __cdecl _setmaxstdio(int _Max);
  __attribute__ ((__dllimport__)) unsigned int __cdecl _set_output_format(unsigned int _Format);
  __attribute__ ((__dllimport__)) unsigned int __cdecl _get_output_format(void);
  int __cdecl setvbuf(FILE * __restrict__ _File,char * __restrict__ _Buf,int _Mode,size_t _Size);
# 765 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  __attribute__ ((__dllimport__)) int __cdecl _scprintf(const char * __restrict__ _Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _snscanf(const char * __restrict__ _Src,size_t _MaxCount,const char * __restrict__ _Format,...) ;

  FILE *__cdecl tmpfile(void) ;
  char *__cdecl tmpnam(char *_Buffer);
  int __cdecl ungetc(int _Ch,FILE *_File);
# 787 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  __attribute__((__format__ (ms_printf, 3, 4))) __attribute__ ((__nonnull__ (3)))
  __attribute__ ((__dllimport__)) int __cdecl _snprintf(char * __restrict__ _Dest,size_t _Count,const char * __restrict__ _Format,...) ;
  __attribute__((__format__ (ms_printf, 3, 0))) __attribute__ ((__nonnull__ (3)))
  __attribute__ ((__dllimport__)) int __cdecl _vsnprintf(char * __restrict__ _Dest,size_t _Count,const char * __restrict__ _Format,va_list _Args) ;
# 854 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
#pragma GCC diagnostic push
#pragma GCC diagnostic ignored "-Wshadow"






  __attribute__((__format__ (ms_printf, 3, 0))) __attribute__ ((__nonnull__ (3)))
  int __cdecl __ms_vsnprintf(char * __restrict__ d,size_t n,const char * __restrict__ format,va_list arg)
                                                                         ;

  static __attribute__ ((__unused__)) __inline__ __cdecl
  __attribute__((__format__ (ms_printf, 3, 0))) __attribute__ ((__nonnull__ (3)))
  int vsnprintf (char * __restrict__ __stream, size_t __n, const char * __restrict__ __format, va_list __local_argv)
  {



    return __ms_vsnprintf (__stream, __n, __format, __local_argv);
  }

  __attribute__((__format__ (ms_printf, 3, 4))) __attribute__ ((__nonnull__ (3)))
  int __cdecl __ms_snprintf(char * __restrict__ s, size_t n, const char * __restrict__ format, ...);
# 892 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
static __attribute__ ((__unused__)) __inline__ __cdecl
__attribute__((__format__ (ms_printf, 3, 4))) __attribute__ ((__nonnull__ (3)))
int snprintf (char * __restrict__ __stream, size_t __n, const char * __restrict__ __format, ...)
{
  int __retval;
  __builtin_va_list __local_argv; __builtin_va_start( __local_argv, __format );
  __retval = __ms_vsnprintf (__stream, __n, __format, __local_argv);
  __builtin_va_end( __local_argv );
  return __retval;
}
# 947 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
#pragma GCC diagnostic pop




  __attribute__ ((__dllimport__)) int __cdecl _vscprintf(const char * __restrict__ _Format,va_list _ArgList);

  __attribute__ ((__dllimport__)) int __cdecl _set_printf_count_output(int _Value);
  __attribute__ ((__dllimport__)) int __cdecl _get_printf_count_output(void);




                                                     __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_swscanf(const wchar_t * __restrict__ _Src,const wchar_t * __restrict__ _Format,...);
                                                     __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_vswscanf (const wchar_t * __restrict__ _Str,const wchar_t * __restrict__ Format,va_list argp);
                                                     __attribute__ ((__nonnull__ (1)))
  int __cdecl __mingw_wscanf(const wchar_t * __restrict__ _Format,...);
                                                     __attribute__ ((__nonnull__ (1)))
  int __cdecl __mingw_vwscanf(const wchar_t * __restrict__ Format, va_list argp);
                                                     __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_fwscanf(FILE * __restrict__ _File,const wchar_t * __restrict__ _Format,...);
                                                     __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_vfwscanf (FILE * __restrict__ fp, const wchar_t * __restrict__ Format,va_list argp);

                                                      __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_fwprintf(FILE * __restrict__ _File,const wchar_t * __restrict__ _Format,...);
                                                      __attribute__ ((__nonnull__ (1)))
  int __cdecl __mingw_wprintf(const wchar_t * __restrict__ _Format,...);
                                                     __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_vfwprintf(FILE * __restrict__ _File,const wchar_t * __restrict__ _Format,va_list _ArgList);
                                                     __attribute__ ((__nonnull__ (1)))
  int __cdecl __mingw_vwprintf(const wchar_t * __restrict__ _Format,va_list _ArgList);
                                                      __attribute__ ((__nonnull__ (3)))
  int __cdecl __mingw_snwprintf (wchar_t * __restrict__ s, size_t n, const wchar_t * __restrict__ format, ...);
                                                      __attribute__ ((__nonnull__ (3)))
  int __cdecl __mingw_vsnwprintf (wchar_t * __restrict__ , size_t, const wchar_t * __restrict__ , va_list);
                                                      __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_swprintf(wchar_t * __restrict__ , const wchar_t * __restrict__ , ...);
                                                      __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_vswprintf(wchar_t * __restrict__ , const wchar_t * __restrict__ ,va_list);

                                                    __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_swscanf(const wchar_t * __restrict__ _Src,const wchar_t * __restrict__ _Format,...);
                                                    __attribute__ ((__nonnull__ (1)))
  int __cdecl __ms_wscanf(const wchar_t * __restrict__ _Format,...);
                                                    __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_fwscanf(FILE * __restrict__ _File,const wchar_t * __restrict__ _Format,...);

                                                     __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_fwprintf(FILE * __restrict__ _File,const wchar_t * __restrict__ _Format,...);
                                                     __attribute__ ((__nonnull__ (1)))
  int __cdecl __ms_wprintf(const wchar_t * __restrict__ _Format,...);
                                                    __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_vfwprintf(FILE * __restrict__ _File,const wchar_t * __restrict__ _Format,va_list _ArgList);
                                                    __attribute__ ((__nonnull__ (1)))
  int __cdecl __ms_vwprintf(const wchar_t * __restrict__ _Format,va_list _ArgList);
                                                     __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_swprintf(wchar_t * __restrict__ , const wchar_t * __restrict__ , ...);
                                                     __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_vswprintf(wchar_t * __restrict__ , const wchar_t * __restrict__ ,va_list);
# 1239 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  int __cdecl fwscanf(FILE * __restrict__ _File,const wchar_t * __restrict__ _Format,...) ;
  int __cdecl swscanf(const wchar_t * __restrict__ _Src,const wchar_t * __restrict__ _Format,...) ;
  int __cdecl wscanf(const wchar_t * __restrict__ _Format,...) ;

  int __cdecl __ms_vwscanf (const wchar_t * __restrict__ , va_list);
  int __cdecl __ms_vfwscanf (FILE * __restrict__ ,const wchar_t * __restrict__ ,va_list);
  int __cdecl __ms_vswscanf (const wchar_t * __restrict__ ,const wchar_t * __restrict__ ,va_list);

  static __attribute__ ((__unused__)) __inline__ __cdecl
  __attribute__ ((__nonnull__ (2)))
  int vfwscanf (FILE *__stream, const wchar_t *__format, __builtin_va_list __local_argv)
  {
    return __ms_vfwscanf (__stream, __format, __local_argv);
  }

  static __attribute__ ((__unused__)) __inline__ __cdecl
  __attribute__ ((__nonnull__ (2)))
  int vswscanf (const wchar_t * __restrict__ __source, const wchar_t * __restrict__ __format, __builtin_va_list __local_argv)
  {
    return __ms_vswscanf( __source, __format, __local_argv );
  }
  static __attribute__ ((__unused__)) __inline__ __cdecl
  __attribute__ ((__nonnull__ (1)))
  int vwscanf(const wchar_t *__format, __builtin_va_list __local_argv)
  {
    return __ms_vwscanf (__format, __local_argv);
  }



  int __cdecl fwprintf(FILE * __restrict__ _File,const wchar_t * __restrict__ _Format,...);
  int __cdecl wprintf(const wchar_t * __restrict__ _Format,...);
  int __cdecl vfwprintf(FILE * __restrict__ _File,const wchar_t * __restrict__ _Format,va_list _ArgList);
  int __cdecl vwprintf(const wchar_t * __restrict__ _Format,va_list _ArgList);
# 1283 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  __attribute__ ((__dllimport__)) FILE *__cdecl _wfsopen(const wchar_t *_Filename,const wchar_t *_Mode,int _ShFlag);


  wint_t __cdecl fgetwc(FILE *_File);
  __attribute__ ((__dllimport__)) wint_t __cdecl _fgetwchar(void);
  wint_t __cdecl fputwc(wchar_t _Ch,FILE *_File);
  __attribute__ ((__dllimport__)) wint_t __cdecl _fputwchar(wchar_t _Ch);
  wint_t __cdecl getwc(FILE *_File);
  wint_t __cdecl getwchar(void);
  wint_t __cdecl putwc(wchar_t _Ch,FILE *_File);
  wint_t __cdecl putwchar(wchar_t _Ch);
  wint_t __cdecl ungetwc(wint_t _Ch,FILE *_File);
  wchar_t *__cdecl fgetws(wchar_t * __restrict__ _Dst,int _SizeInWords,FILE * __restrict__ _File);
  int __cdecl fputws(const wchar_t * __restrict__ _Str,FILE * __restrict__ _File);
  __attribute__ ((__dllimport__)) wchar_t *__cdecl _getws(wchar_t *_String) ;
  __attribute__ ((__dllimport__)) int __cdecl _putws(const wchar_t *_Str);
# 1365 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  __attribute__ ((__dllimport__)) int __cdecl _scwprintf(const wchar_t * __restrict__ _Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _swprintf_c(wchar_t * __restrict__ _DstBuf,size_t _SizeInWords,const wchar_t * __restrict__ _Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _vswprintf_c(wchar_t * __restrict__ _DstBuf,size_t _SizeInWords,const wchar_t * __restrict__ _Format,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _snwprintf(wchar_t * __restrict__ _Dest,size_t _Count,const wchar_t * __restrict__ _Format,...) ;
  __attribute__ ((__dllimport__)) int __cdecl _vsnwprintf(wchar_t * __restrict__ _Dest,size_t _Count,const wchar_t * __restrict__ _Format,va_list _Args) ;
  __attribute__ ((__dllimport__)) int __cdecl _vscwprintf(const wchar_t * __restrict__ _Format,va_list _ArgList);
# 1379 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  int __cdecl __ms_snwprintf (wchar_t * __restrict__ s, size_t n, const wchar_t * __restrict__ format, ...);
  int __cdecl __ms_vsnwprintf (wchar_t * __restrict__ , size_t, const wchar_t * __restrict__ , va_list);
  static __attribute__ ((__unused__)) __inline__ __cdecl
  int snwprintf (wchar_t * __restrict__ s, size_t n, const wchar_t * __restrict__ format, ...)
  {
    int r;
    va_list argp;
    __builtin_va_start (argp, format);
    r = _vsnwprintf (s, n, format, argp);
    __builtin_va_end (argp);
    return r;
  }
  static __attribute__ ((__unused__)) __inline__ __cdecl
  int __cdecl vsnwprintf (wchar_t * __restrict__ s, size_t n, const wchar_t * __restrict__ format, va_list arg)
  {
    return _vsnwprintf(s,n,format,arg);
  }





  __attribute__ ((__dllimport__)) int __cdecl _swprintf(wchar_t * __restrict__ _Dest,const wchar_t * __restrict__ _Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _vswprintf(wchar_t * __restrict__ _Dest,const wchar_t * __restrict__ _Format,va_list _Args);



# 1 "/usr/x86_64-w64-mingw32/include/swprintf.inl" 1 3
# 10 "/usr/x86_64-w64-mingw32/include/swprintf.inl" 3
# 1 "/usr/lib/llvm-22/lib/clang/22/include/vadefs.h" 1 3
# 11 "/usr/x86_64-w64-mingw32/include/swprintf.inl" 2 3
# 25 "/usr/x86_64-w64-mingw32/include/swprintf.inl" 3
static __attribute__ ((__unused__)) __inline__ __cdecl
                                                      __attribute__ ((__nonnull__ (3)))
int vswprintf (wchar_t *__stream, size_t __count, const wchar_t *__format, __builtin_va_list __local_argv)
{
  return vsnwprintf( __stream, __count, __format, __local_argv );
}

static __attribute__ ((__unused__)) __inline__ __cdecl
                                                      __attribute__ ((__nonnull__ (3)))
int swprintf (wchar_t *__stream, size_t __count, const wchar_t *__format, ...)
{
  int __retval;
  __builtin_va_list __local_argv;

  __builtin_va_start( __local_argv, __format );
  __retval = vswprintf( __stream, __count, __format, __local_argv );
  __builtin_va_end( __local_argv );
  return __retval;
}
# 1407 "/usr/x86_64-w64-mingw32/include/stdio.h" 2 3
# 1416 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  __attribute__ ((__dllimport__)) wchar_t *__cdecl _wtempnam(const wchar_t *_Directory,const wchar_t *_FilePrefix);
  __attribute__ ((__dllimport__)) int __cdecl _snwscanf(const wchar_t * __restrict__ _Src,size_t _MaxCount,const wchar_t * __restrict__ _Format,...);
  __attribute__ ((__dllimport__)) FILE *__cdecl _wfdopen(int _FileHandle ,const wchar_t *_Mode);
  __attribute__ ((__dllimport__)) FILE *__cdecl _wfopen(const wchar_t * __restrict__ _Filename,const wchar_t *__restrict__ _Mode) ;
  __attribute__ ((__dllimport__)) FILE *__cdecl _wfreopen(const wchar_t * __restrict__ _Filename,const wchar_t * __restrict__ _Mode,FILE * __restrict__ _OldFile) ;



  __attribute__ ((__dllimport__)) void __cdecl _wperror(const wchar_t *_ErrMsg);

  __attribute__ ((__dllimport__)) FILE *__cdecl _wpopen(const wchar_t *_Command,const wchar_t *_Mode);




  __attribute__ ((__dllimport__)) int __cdecl _wremove(const wchar_t *_Filename);
  __attribute__ ((__dllimport__)) wchar_t *__cdecl _wtmpnam(wchar_t *_Buffer);
  __attribute__ ((__dllimport__)) wint_t __cdecl _fgetwc_nolock(FILE *_File);
  __attribute__ ((__dllimport__)) wint_t __cdecl _fputwc_nolock(wchar_t _Ch,FILE *_File);
  __attribute__ ((__dllimport__)) wint_t __cdecl _ungetwc_nolock(wint_t _Ch,FILE *_File);
# 1472 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  __attribute__ ((__dllimport__)) void __cdecl _lock_file(FILE *_File);
  __attribute__ ((__dllimport__)) void __cdecl _unlock_file(FILE *_File);
  __attribute__ ((__dllimport__)) int __cdecl _fclose_nolock(FILE *_File);
  __attribute__ ((__dllimport__)) int __cdecl _fflush_nolock(FILE *_File);
  __attribute__ ((__dllimport__)) size_t __cdecl _fread_nolock(void * __restrict__ _DstBuf,size_t _ElementSize,size_t _Count,FILE * __restrict__ _File);
  __attribute__ ((__dllimport__)) int __cdecl _fseek_nolock(FILE *_File,long _Offset,int _Origin);
  __attribute__ ((__dllimport__)) long __cdecl _ftell_nolock(FILE *_File);
  __extension__ __attribute__ ((__dllimport__)) int __cdecl _fseeki64_nolock(FILE *_File,long long _Offset,int _Origin);
  __extension__ __attribute__ ((__dllimport__)) long long __cdecl _ftelli64_nolock(FILE *_File);
  __attribute__ ((__dllimport__)) size_t __cdecl _fwrite_nolock(const void * __restrict__ _DstBuf,size_t _Size,size_t _Count,FILE * __restrict__ _File);
  __attribute__ ((__dllimport__)) int __cdecl _ungetc_nolock(int _Ch,FILE *_File);





  char *__cdecl tempnam(const char *_Directory,const char *_FilePrefix) ;
  int __cdecl fcloseall(void) ;
  FILE *__cdecl fdopen(int _FileHandle,const char *_Format) ;
  int __cdecl fgetchar(void) ;
  int __cdecl fileno(FILE *_File) ;
  int __cdecl flushall(void) ;
  int __cdecl fputchar(int _Ch) ;
  int __cdecl getw(FILE *_File) ;
  int __cdecl putw(int _Ch,FILE *_File) ;
  int __cdecl rmtmp(void) ;
# 1514 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
int __cdecl __mingw_str_wide_utf8 (const wchar_t * const wptr, char **mbptr, size_t * buflen);
# 1528 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
int __cdecl __mingw_str_utf8_wide (const char *const mbptr, wchar_t ** wptr, size_t * buflen);
# 1537 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
void __cdecl __mingw_str_free(void *ptr);






  __attribute__ ((__dllimport__)) intptr_t __cdecl _wspawnl(int _Mode,const wchar_t *_Filename,const wchar_t *_ArgList,...);
  __attribute__ ((__dllimport__)) intptr_t __cdecl _wspawnle(int _Mode,const wchar_t *_Filename,const wchar_t *_ArgList,...);
  __attribute__ ((__dllimport__)) intptr_t __cdecl _wspawnlp(int _Mode,const wchar_t *_Filename,const wchar_t *_ArgList,...);
  __attribute__ ((__dllimport__)) intptr_t __cdecl _wspawnlpe(int _Mode,const wchar_t *_Filename,const wchar_t *_ArgList,...);
  __attribute__ ((__dllimport__)) intptr_t __cdecl _wspawnv(int _Mode,const wchar_t *_Filename,const wchar_t *const *_ArgList);
  __attribute__ ((__dllimport__)) intptr_t __cdecl _wspawnve(int _Mode,const wchar_t *_Filename,const wchar_t *const *_ArgList,const wchar_t *const *_Env);
  __attribute__ ((__dllimport__)) intptr_t __cdecl _wspawnvp(int _Mode,const wchar_t *_Filename,const wchar_t *const *_ArgList);
  __attribute__ ((__dllimport__)) intptr_t __cdecl _wspawnvpe(int _Mode,const wchar_t *_Filename,const wchar_t *const *_ArgList,const wchar_t *const *_Env);
# 1568 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  __attribute__ ((__dllimport__)) intptr_t __cdecl _spawnv(int _Mode,const char *_Filename,const char *const *_ArgList);
  __attribute__ ((__dllimport__)) intptr_t __cdecl _spawnve(int _Mode,const char *_Filename,const char *const *_ArgList,const char *const *_Env);
  __attribute__ ((__dllimport__)) intptr_t __cdecl _spawnvp(int _Mode,const char *_Filename,const char *const *_ArgList);
  __attribute__ ((__dllimport__)) intptr_t __cdecl _spawnvpe(int _Mode,const char *_Filename,const char *const *_ArgList,const char *const *_Env);







#pragma pack(pop)

# 1 "/usr/x86_64-w64-mingw32/include/sec_api/stdio_s.h" 1 3








# 1 "/usr/x86_64-w64-mingw32/include/stdio.h" 1 3
# 10 "/usr/x86_64-w64-mingw32/include/sec_api/stdio_s.h" 2 3
# 29 "/usr/x86_64-w64-mingw32/include/sec_api/stdio_s.h" 3
  __attribute__ ((__dllimport__)) errno_t __cdecl clearerr_s(FILE *_File);

  size_t __cdecl fread_s(void *_DstBuf,size_t _DstSize,size_t _ElementSize,size_t _Count,FILE *_File);
# 494 "/usr/x86_64-w64-mingw32/include/sec_api/stdio_s.h" 3
  int __cdecl fprintf_s(FILE *_File,const char *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _fscanf_s_l(FILE *_File,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl fscanf_s(FILE *_File, const char *_Format, ...);
  int __cdecl printf_s(const char *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _scanf_l(const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _scanf_s_l(const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl scanf_s(const char *_Format, ...);
  __attribute__ ((__dllimport__)) int __cdecl _snprintf_c(char *_DstBuf,size_t _MaxCount,const char *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _vsnprintf_c(char *_DstBuf,size_t _MaxCount,const char *_Format,va_list _ArgList);

  __attribute__ ((__dllimport__)) int __cdecl _fscanf_l(FILE *_File,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _sscanf_l(const char *_Src,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _sscanf_s_l(const char *_Src,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl sscanf_s(const char *_Src,const char *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _snscanf_s(const char *_Src,size_t _MaxCount,const char *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _snscanf_l(const char *_Src,size_t _MaxCount,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _snscanf_s_l(const char *_Src,size_t _MaxCount,const char *_Format,_locale_t _Locale,...);
  int __cdecl vfprintf_s(FILE *_File,const char *_Format,va_list _ArgList);
  int __cdecl vprintf_s(const char *_Format,va_list _ArgList);

  int __cdecl vsnprintf_s(char *_DstBuf,size_t _DstSize,size_t _MaxCount,const char *_Format,va_list _ArgList);

  __attribute__ ((__dllimport__)) int __cdecl _vsnprintf_s(char *_DstBuf,size_t _DstSize,size_t _MaxCount,const char *_Format,va_list _ArgList);

  __declspec(dllimport) int __cdecl vsprintf_s(char *_DstBuf,size_t _Size,const char *_Format,va_list _ArgList);

  __declspec(dllimport) int __cdecl sprintf_s(char *_DstBuf,size_t _DstSize,const char *_Format,...);

  __attribute__ ((__dllimport__)) int __cdecl _snprintf_s(char *_DstBuf,size_t _DstSize,size_t _MaxCount,const char *_Format,...);

  __attribute__ ((__dllimport__)) int __cdecl _fprintf_p(FILE *_File,const char *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _printf_p(const char *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _sprintf_p(char *_Dst,size_t _MaxCount,const char *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _vfprintf_p(FILE *_File,const char *_Format,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _vprintf_p(const char *_Format,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _vsprintf_p(char *_Dst,size_t _MaxCount,const char *_Format,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _scprintf_p(const char *_Format,...);
  __declspec(dllimport) int __cdecl _vscprintf_p(const char *_Format,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _printf_l(const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _printf_p_l(const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vprintf_l(const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _vprintf_p_l(const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _fprintf_l(FILE *_File,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _fprintf_p_l(FILE *_File,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vfprintf_l(FILE *_File,const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _vfprintf_p_l(FILE *_File,const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _sprintf_l(char *_DstBuf,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _sprintf_p_l(char *_DstBuf,size_t _MaxCount,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vsprintf_l(char *_DstBuf,const char *_Format,_locale_t,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _vsprintf_p_l(char *_DstBuf,size_t _MaxCount,const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _scprintf_l(const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _scprintf_p_l(const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vscprintf_l(const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _vscprintf_p_l(const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _printf_s_l(const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vprintf_s_l(const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _fprintf_s_l(FILE *_File,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vfprintf_s_l(FILE *_File,const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _sprintf_s_l(char *_DstBuf,size_t _DstSize,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vsprintf_s_l(char *_DstBuf,size_t _DstSize,const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _snprintf_s_l(char *_DstBuf,size_t _DstSize,size_t _MaxCount,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vsnprintf_s_l(char *_DstBuf,size_t _DstSize,size_t _MaxCount,const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _snprintf_l(char *_DstBuf,size_t _MaxCount,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _snprintf_c_l(char *_DstBuf,size_t _MaxCount,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vsnprintf_l(char *_DstBuf,size_t _MaxCount,const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _vsnprintf_c_l(char *_DstBuf,size_t _MaxCount,const char *,_locale_t _Locale,va_list _ArgList);
# 568 "/usr/x86_64-w64-mingw32/include/sec_api/stdio_s.h" 3
  __attribute__ ((__dllimport__)) errno_t __cdecl fopen_s(FILE **_File,const char *_Filename,const char *_Mode);
  __attribute__ ((__dllimport__)) errno_t __cdecl freopen_s(FILE** _File, const char *_Filename, const char *_Mode, FILE *_Stream);

  __attribute__ ((__dllimport__)) char* __cdecl gets_s(char*,rsize_t);


  __attribute__ ((__dllimport__)) errno_t __cdecl tmpnam_s(char*,rsize_t);





  __attribute__ ((__dllimport__)) wchar_t *__cdecl _getws_s(wchar_t *_Str,size_t _SizeInWords);
# 786 "/usr/x86_64-w64-mingw32/include/sec_api/stdio_s.h" 3
  int __cdecl fwprintf_s(FILE *_File,const wchar_t *_Format,...);
  int __cdecl wprintf_s(const wchar_t *_Format,...);
  int __cdecl vfwprintf_s(FILE *_File,const wchar_t *_Format,va_list _ArgList);
  int __cdecl vwprintf_s(const wchar_t *_Format,va_list _ArgList);

  int __cdecl vswprintf_s(wchar_t *_Dst,size_t _SizeInWords,const wchar_t *_Format,va_list _ArgList);

  int __cdecl swprintf_s(wchar_t *_Dst,size_t _SizeInWords,const wchar_t *_Format,...);

  __attribute__ ((__dllimport__)) int __cdecl _vsnwprintf_s(wchar_t *_DstBuf,size_t _DstSizeInWords,size_t _MaxCount,const wchar_t *_Format,va_list _ArgList);

  __attribute__ ((__dllimport__)) int __cdecl _snwprintf_s(wchar_t *_DstBuf,size_t _DstSizeInWords,size_t _MaxCount,const wchar_t *_Format,...);


  __attribute__ ((__dllimport__)) int __cdecl _wprintf_s_l(const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vwprintf_s_l(const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _fwprintf_s_l(FILE *_File,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vfwprintf_s_l(FILE *_File,const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _swprintf_s_l(wchar_t *_DstBuf,size_t _DstSize,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vswprintf_s_l(wchar_t *_DstBuf,size_t _DstSize,const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _snwprintf_s_l(wchar_t *_DstBuf,size_t _DstSize,size_t _MaxCount,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vsnwprintf_s_l(wchar_t *_DstBuf,size_t _DstSize,size_t _MaxCount,const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _fwscanf_s_l(FILE *_File,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl fwscanf_s(FILE *_File, const wchar_t *_Format, ...);
  __attribute__ ((__dllimport__)) int __cdecl _swscanf_s_l(const wchar_t *_Src,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl swscanf_s(const wchar_t *_Src,const wchar_t *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _snwscanf_s(const wchar_t *_Src,size_t _MaxCount,const wchar_t *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _snwscanf_s_l(const wchar_t *_Src,size_t _MaxCount,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _wscanf_s_l(const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl wscanf_s(const wchar_t *_Format, ...);







  __attribute__ ((__dllimport__)) errno_t __cdecl _wfopen_s(FILE **_File,const wchar_t *_Filename,const wchar_t *_Mode);
  __attribute__ ((__dllimport__)) errno_t __cdecl _wfreopen_s(FILE **_File,const wchar_t *_Filename,const wchar_t *_Mode,FILE *_OldFile);

  __attribute__ ((__dllimport__)) errno_t __cdecl _wtmpnam_s(wchar_t *_DstBuf,size_t _SizeInWords);



  __attribute__ ((__dllimport__)) int __cdecl _fwprintf_p(FILE *_File,const wchar_t *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _wprintf_p(const wchar_t *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _vfwprintf_p(FILE *_File,const wchar_t *_Format,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _vwprintf_p(const wchar_t *_Format,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _swprintf_p(wchar_t *_DstBuf,size_t _MaxCount,const wchar_t *_Format,...);
  __declspec(dllimport) int __cdecl _vswprintf_p(wchar_t *_DstBuf,size_t _MaxCount,const wchar_t *_Format,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _scwprintf_p(const wchar_t *_Format,...);
  __declspec(dllimport) int __cdecl _vscwprintf_p(const wchar_t *_Format,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _wprintf_l(const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _wprintf_p_l(const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vwprintf_l(const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _vwprintf_p_l(const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _fwprintf_l(FILE *_File,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _fwprintf_p_l(FILE *_File,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vfwprintf_l(FILE *_File,const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _vfwprintf_p_l(FILE *_File,const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _swprintf_c_l(wchar_t *_DstBuf,size_t _MaxCount,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _swprintf_p_l(wchar_t *_DstBuf,size_t _MaxCount,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vswprintf_c_l(wchar_t *_DstBuf,size_t _MaxCount,const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _vswprintf_p_l(wchar_t *_DstBuf,size_t _MaxCount,const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _scwprintf_l(const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _scwprintf_p_l(const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vscwprintf_p_l(const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _snwprintf_l(wchar_t *_DstBuf,size_t _MaxCount,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vsnwprintf_l(wchar_t *_DstBuf,size_t _MaxCount,const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl __swprintf_l(wchar_t *_Dest,const wchar_t *_Format,_locale_t _Plocinfo,...);
  __attribute__ ((__dllimport__)) int __cdecl __vswprintf_l(wchar_t *_Dest,const wchar_t *_Format,_locale_t _Plocinfo,va_list _Args);
  __attribute__ ((__dllimport__)) int __cdecl _vscwprintf_l(const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _fwscanf_l(FILE *_File,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _swscanf_l(const wchar_t *_Src,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _snwscanf_l(const wchar_t *_Src,size_t _MaxCount,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _wscanf_l(const wchar_t *_Format,_locale_t _Locale,...);





  __attribute__ ((__dllimport__)) size_t __cdecl _fread_nolock_s(void *_DstBuf,size_t _DstSize,size_t _ElementSize,size_t _Count,FILE *_File);
# 1582 "/usr/x86_64-w64-mingw32/include/stdio.h" 2 3
# 7 "/tmp/bt3-af-1213-gt/src/battle/btl_char_flag_clash.c" 2
# 20 "/tmp/bt3-af-1213-gt/src/battle/btl_char_flag_clash.c"
extern f32 Port_atan2f(f32 y, f32 x);
extern f32 Port_sinf(f32 x);
extern f32 Port_cosf(f32 x);
extern f32 Mathf_Asin(f32 x);
extern void Vec3_Normalize(Vec4 *dst, Vec4 *src);
extern void Vec4_Lerp(Vec4 *dst, Vec4 *a, Vec4 *b, f32 t);
extern f32 BtlUtil_WrapAngle(f32 a);
extern f32 BtlUtil_ClampF(f32 v, f32 lo, f32 hi);
extern BtlFlagChr *BtlChar_Get(s32 i);
extern BtlFlagPose *BtlChar_GetPos(BtlFlagChr *chr);
extern s32 BtlChar_FrameMod(s32 n);
extern u32 BtlChar_Rand(void);
extern void BtlChar_PlayVoice(BtlFlagChr *chr, s32 kind);
extern s32 Battle_GetMode(void);
extern void ChrCam_SetCut(BtlFlagChr *chr, Vec4 *vecA, Vec4 *vecADelta, Vec4 *vecB, Vec4 *vecBDelta, Vec4 *vecC,
                          Vec4 *vecCDelta, s32 unk88, f32 valA, f32 valADelta, f32 valB, f32 valBDelta, f32 valC,
                          f32 valCDelta, s32 unk8C, s32 unk90, s32 unk94, s32 time, s32 flags);
extern void ChrCam_RequestCut(BtlFlagChr *chr, s32 arg1, s32 arg2);
extern void ChrCam_EndCut(BtlFlagChr *chr);
extern s32 BtlCharApi_IsInClashA(s32 objId);
extern s32 BtlAct_GetCurrent(BtlFlagChr *chr);
extern s32 BtlAct_GetCurrentClass(BtlFlagChr *chr);
extern void BtlAct_CountAndMarkOpponent(BtlFlagChr *chr);
extern f32 BtlCharApi_GetHeight(s32 objId);
extern void BtlCharApi_GetNodePos(s32 objId, s32 node, Vec4 *out);
extern f32 EftStruggle_GetCamDist(s32 side, s32 type);
extern f32 EftStruggle_GetMidDist(void);
extern void EftStruggle_End(s32 objId);
extern s32 BtlStage_GetPathCount(void);
extern BtlClashPath *BtlStage_GetPath(s32 n);
extern s32 BtlSuper_IsThrow(BtlFlagChr *chr, s32 cls);
extern s32 BtlSuper_GetFlags(BtlFlagChr *chr, s32 cls);
extern s32 BtlSuper_GetDamage(BtlFlagChr *chr, s32 cls, s32 arg2, s32 arg3);
extern void BtlColl_StartThrow(BtlFlagChr *chr, BtlFlagChr *target, s32 cls, s32 attr);
extern void BtlMember_Damage(BtlFlagChr *chr, s32 damage, s32 flags);

extern BtlFlagRoster * __ptr32 __uptr gBtlChars;
extern Vec4 D_002EC2A0;

typedef struct BtlClashProgress {
               u8 unk0[0x3C];
               s32 unk3C;
} BtlClashProgress;
extern BtlClashProgress * __ptr32 __uptr gProgress;
# 79 "/tmp/bt3-af-1213-gt/src/battle/btl_char_flag_clash.c"
extern s32 BtlChar_GetCount(void);
extern s32 Port_IsEnemy(s32 a, s32 b);
extern void Port_TargetHit(s32 attacker, s32 victim);
extern void Port_ClashPairLog(const char *what, int a, int b, int countA, int countB, int winner);
extern int Port_ForceClash(int *a, int *b);
extern void Port_ForceClashDone(void);
extern s32 BtlAct_IsTechniqueId(s32 action);
s32 gPortClash[2] = { 0, 1 };
static s32 sPortClashPending;






s32 Port_ClashPair(s32 a, s32 b);
s32 Port_StoryForceClash(s32 a, s32 b) {
    Vec4 * __ptr32 __uptr pa, * __ptr32 __uptr pb;
    f32 dx, dy, dz;
    if ((u32)a >= (u32)BtlChar_GetCount() || (u32)b >= (u32)BtlChar_GetCount() || gBtlChars->clashState != 0 || sPortClashPending > 0) {
        return 0;
    }
    pa = &BtlChar_GetPos(BtlChar_Get(a))->pos;
    pb = &BtlChar_GetPos(BtlChar_Get(b))->pos;
    dx = pa->x - pb->x; dy = pa->y - pb->y; dz = pa->z - pb->z;
    if (dx * dx + dy * dy + dz * dz >= 0xe10000p-14f || !Port_ClashPair(a, b)) {
        return 0;
    }
    ({ __auto_type __r2l1 = (BtlChar_Get(a)); BtlChar_SetFlag(__r2l1, 0x61); });
    ({ __auto_type __r2l2 = (BtlChar_Get(b)); BtlChar_SetFlag(__r2l2, 0x61); });
    return 1;
}


s32 Port_ClashBusy(void) {
    return gBtlChars->clashState != 0 || sPortClashPending > 0;
}


s32 Port_ClashPair(s32 a, s32 b) {
    if (a == b || (u32)a >= (u32)BtlChar_GetCount() || (u32)b >= (u32)BtlChar_GetCount() || !Port_IsEnemy(a, b)) {
        return 0;
    }
    if (Port_ClashBusy() && !((a == gPortClash[0] && b == gPortClash[1]) || (a == gPortClash[1] && b == gPortClash[0]))) {
        return 0;
    }
    gPortClash[0] = a < b ? a : b;
    gPortClash[1] = a < b ? b : a;
    sPortClashPending = 10;
    Port_TargetHit(a, b);
    return 1;
}


s32 Port_ClashPartner(s32 i) {
    if (BtlChar_GetCount() > 2 && Port_ClashBusy()) {
        if (i == gPortClash[0]) {
            return gPortClash[1];
        }
        if (i == gPortClash[1]) {
            return gPortClash[0];
        }
    }
    return -1;
}



static s32 Port_ClashKindOf(s32 i) {
    s32 action = BtlAct_GetCurrent(BtlChar_Get(i));

    if (BtlCharApi_IsInClashA(i)) {
        return 1;
    }
    return action == 0xFA ? 6 : action == 0xFB ? 9 : 0;
}


static void Port_ClashFind(void) {
    s32 count = BtlChar_GetCount();
    s32 i, k;

    if (sPortClashPending > 0) {
        sPortClashPending--;
    }
    if (count < 3) {
        gPortClash[0] = 0;
        gPortClash[1] = 1;
        sPortClashPending = 0;
        return;
    }
    if (sPortClashPending > 0 && Port_ClashKindOf(gPortClash[0]) != 0 && Port_ClashKindOf(gPortClash[0]) == Port_ClashKindOf(gPortClash[1])) {
        return;
    }
    for (i = 0; i < count; i++) {
        for (k = i + 1; k < count; k++) {
            if (Port_ClashKindOf(i) != 0 && Port_ClashKindOf(i) == Port_ClashKindOf(k) && Port_IsEnemy(i, k)) {
                gPortClash[0] = i;
                gPortClash[1] = k;
                Port_TargetHit(i, k);
                return;
            }
        }
    }
}







s32 BtlClash_BothInClashA(void) {
    if (BtlCharApi_IsInClashA(gPortClash[0]) && BtlCharApi_IsInClashA(gPortClash[1])) {
        return 1;
    }
    return 0;
}


void BtlClash_HoldClashA(s32 player) {
    if (BtlCharApi_IsInClashA(player)) {
        ({ __auto_type __r2l3 = (BtlChar_Get(player)); BtlChar_SetHeldFlag(__r2l3, 0xC3); });
    }
}


s32 BtlClash_BothInActionFA(void) {
    s32 action = BtlAct_GetCurrent(BtlChar_Get(gPortClash[0]));

    if (action != 0xFA) {
        return 0;
    }
    return BtlAct_GetCurrent(BtlChar_Get(gPortClash[1])) == action;
}


void BtlClash_EndActionFA(s32 player) {
    BtlFlagChr * __ptr32 __uptr chr = BtlChar_Get(player);

    if (BtlAct_GetCurrent(chr) == 0xFA) {
        BtlChar_SetFlag(chr, 0xBF);
    }
}


s32 BtlClash_BothInActionFB(void) {
    s32 action = BtlAct_GetCurrent(BtlChar_Get(gPortClash[0]));

    if (action != 0xFB) {
        return 0;
    }
    return BtlAct_GetCurrent(BtlChar_Get(gPortClash[1])) == action;
}


s32 BtlClash_BothInActionFC(void) {
    s32 action = BtlAct_GetCurrent(BtlChar_Get(gPortClash[0]));

    if (action != 0xFC) {
        return 0;
    }
    return BtlAct_GetCurrent(BtlChar_Get(gPortClash[1])) == action;
}


void BtlClash_EndActionFC(s32 player) {
    BtlFlagChr * __ptr32 __uptr chr = BtlChar_Get(player);

    if (BtlAct_GetCurrent(chr) == 0xFC) {
        BtlChar_SetFlag(chr, 0xC6);
    }
}


void BtlClash_SetOrbitCut(s32 player, s32 type) {
    Vec4 d;
    BtlFlagChr * __ptr32 __uptr chr;
    s32 nodeA = 3;
    s32 nodeB = 0x11;
    f32 pitch;
    f32 yaw;
    f32 dist;

    chr = BtlChar_Get(player);
    pitch = 0x0p0f;
    BtlOpp_GetDelta(chr, &d);
    yaw = 0x0p0f;
    dist = 0x0p0f;
    Vec3_Normalize(&d, &d);
    switch (type) {
    case 0:
        if (player == gPortClash[0]) {
            dist = 0x999999p-22f;
        } else {
            dist = (-0x999999p-22f);
        }
        pitch = 0x0p0f;
        yaw = BtlUtil_WrapAngle(BtlChar_GetPos(chr)->yaw - dist);
        dist = BtlCharApi_GetHeight(chr->objId);
        dist += EftStruggle_GetCamDist(player, type);
        break;
    case 1:
        if (player == gPortClash[0]) {
            dist = 0x800000p-24f;
        } else {
            dist = (-0x800000p-24f);
        }
        pitch = 0x0p0f;
        yaw = BtlUtil_WrapAngle(BtlChar_GetPos(chr)->yaw - dist);
        dist = BtlCharApi_GetHeight(chr->objId);
        dist += EftStruggle_GetCamDist(player, type);
        break;
    case 2:
        dist = 0xc90fdap-22f;
        nodeA = 0x30;
        nodeB = 0x30;
        yaw = BtlUtil_WrapAngle(BtlChar_GetPos(chr)->yaw - dist);
        pitch = Mathf_Asin(d.y) - 0xccccccp-26f;
        dist = BtlCharApi_GetHeight(chr->objId) * 0xccccccp-25f;
        dist += EftStruggle_GetCamDist(player, type);
        break;
    }
    ChrCam_SetCut(chr, &D_002EC2A0, &D_002EC2A0, &D_002EC2A0, &D_002EC2A0, &D_002EC2A0, &D_002EC2A0, nodeA, yaw, 0x0p0f,
                  pitch, 0x0p0f, dist, 0x0p0f, nodeA, nodeB, nodeB, 1, 0x45);
}


void BtlClash_SetMidCut(Vec4 *mid, f32 bias) {
    Vec4 d;
    Vec4 look;
    Vec4 a;
    Vec4 b;
    BtlFlagChr * __ptr32 __uptr chr = BtlChar_Get(gPortClash[0]);
    f32 ang = 0xc90fdap-23f;
    f32 half;
    f32 base;
    f32 yaw;
    f32 pitch;

    BtlOpp_GetDelta(chr, &d);
    half = 0x800000p-24f;
    ang = bias * ang;
    base = 0xc80000p-18f;
    Vec3_Normalize(&d, &d);
    BtlCharApi_GetNodePos(gPortClash[0], 0x11, &a);
    ang = ang * half;
    BtlCharApi_GetNodePos(gPortClash[1], 0x11, &b);
    Vec4_Lerp(&look, &b, &a, bias * 0x999999p-24f + half);
    ang = ang + (-0xc90fdap-23f);
    yaw = BtlUtil_WrapAngle(Port_atan2f(d.x, d.z) + ang);
    pitch = -Mathf_Asin(d.y);
    pitch *= bias;
    ({ __auto_type __r2l4 = (0x0p0f); __auto_type __r2l5 = (EftStruggle_GetMidDist() + base); __auto_type __r2l6 = (0x0p0f); __auto_type __r2l7 = (pitch); __auto_type __r2l8 = (0x0p0f); __auto_type __r2l9 = (yaw); __auto_type __r2l10 = (&D_002EC2A0); __auto_type __r2l11 = (&look); __auto_type __r2l12 = (&D_002EC2A0); __auto_type __r2l13 = (mid); __auto_type __r2l14 = (&D_002EC2A0); __auto_type __r2l15 = (mid); __auto_type __r2l16 = (chr); ChrCam_SetCut(__r2l16, __r2l15, __r2l14, __r2l13, __r2l12, __r2l11, __r2l10, -1, __r2l9, __r2l8, __r2l7, __r2l6, __r2l5, __r2l4, -1, -1, -1, 1, 0x45); });
}




s32 Port_VanishPathsReady(void){s32 i,n=BtlStage_GetPathCount();
 if(n<3)return 0;
 for(i=1;i<n;i++){BtlClashPath* __ptr32 __uptr p=BtlStage_GetPath(i);if(!p||!p->points||p->first<0||p->end-p->first<2)return 0;}
 return 1;
}



void BtlClash_SetPathCut(s32 n) {
    Vec4 pos;
    Vec4 look;
    BtlClashPath * __ptr32 __uptr path = BtlStage_GetPath(n);

    if (path != 0) {
        f32 * __ptr32 __uptr p = path->points;

        pos.x = p[0];
        pos.y = p[1];
        pos.z = p[2];
        pos.w = 0x800000p-23f;
        look.x = pos.x + Port_sinf(p[5]);
        look.y = pos.y - Port_sinf(p[4]);
        look.z = pos.z + Port_cosf(p[5]);
        look.w = 0x800000p-23f;
        ({ __auto_type __r2l17 = (0x0p0f); __auto_type __r2l18 = (0x0p0f); __auto_type __r2l19 = (0x0p0f); __auto_type __r2l20 = (0x0p0f); __auto_type __r2l21 = (0x0p0f); __auto_type __r2l22 = (0x0p0f); __auto_type __r2l23 = (&D_002EC2A0); __auto_type __r2l24 = (&look); __auto_type __r2l25 = (&D_002EC2A0); __auto_type __r2l26 = (&pos); __auto_type __r2l27 = (&D_002EC2A0); __auto_type __r2l28 = (&pos); __auto_type __r2l29 = (BtlChar_Get(gPortClash[0])); ChrCam_SetCut(__r2l29, __r2l28, __r2l27, __r2l26, __r2l25, __r2l24, __r2l23, -1, __r2l22, __r2l21, __r2l20, __r2l19, __r2l18, __r2l17, -1, -1, -1, 1, 0x45); });
    }
}


f32 BtlClash_CalcBias(s32 lead) {
    f32 x = lead * 0xccccccp-28f;

    return ({ __auto_type __r2l30 = (0xccccccp-24f); __auto_type __r2l31 = ((-0xccccccp-24f)); __auto_type __r2l32 = (x / (__builtin_fabsf(x) + 0x800000p-23f)); BtlUtil_ClampF(__r2l32, __r2l31, __r2l30); });
}


static s32 sPortBeamAudioSlot=-1;
static void port_beam_audio_end(void){extern void Port_StreamBeamLoop(s32,s32);if(sPortBeamAudioSlot>=0)Port_StreamBeamLoop(sPortBeamAudioSlot,0);sPortBeamAudioSlot=-1;}
static void port_beam_audio_begin(s32 owner){
 extern s32 Port_NetActive(void),BattleReplay_IsActive(void);
 extern void Port_StreamBeamLoop(s32,s32);
 port_beam_audio_end();if(Port_NetActive()||BattleReplay_IsActive())return;
 sPortBeamAudioSlot=(u32)owner<2?owner:0;Port_StreamBeamLoop(sPortBeamAudioSlot,1);
}




extern int Port_Setting(const char*,int),Port_NetActive(void),BattleReplay_IsActive(void),BtlCharApi_IsInputInjected(int);
# 1 "port/include/mod_clash_pace.h" 1




typedef struct { long long next; } ModClashPace;
static int MCP_Rate(int level){return level<=6?4:level<=13?6:8;}
static void MCP_Begin(ModClashPace*s,int base){(void)base;s->next=0;}
static int MCP_Point(ModClashPace*s,int frame,int beam,int level){
 long long elapsed=(long long)frame-(beam?16:0),now;
 if(elapsed<0)return 0;now=elapsed*MCP_Rate(level);
 if(now<s->next)return 0;s->next+=30;if(s->next<=now)s->next=now+30;
 return 1;
}
# 390 "/tmp/bt3-af-1213-gt/src/battle/btl_char_flag_clash.c" 2
static ModClashPace sCpuClashPace[16][2];
void Port_ClashCpuReset(int actor,int score,int beam){if(actor>=0&&actor<16)MCP_Begin(&sCpuClashPace[actor][!!beam],score);}
int Port_ClashCpuPoint(int actor,int frame,int beam){
 BtlFlagChr* __ptr32 __uptr c;extern int BtlCharApi_GetCpuLevel(int);
 if(Port_NetActive()||BattleReplay_IsActive()||actor<0||actor>=16||(c=BtlChar_Get(actor))==0||!BtlCharApi_IsInputInjected(c->objId))return 1;
 return ({ __auto_type __r2l33 = (BtlCharApi_GetCpuLevel(c->objId)); __auto_type __r2l34 = (beam); __auto_type __r2l35 = (frame); __auto_type __r2l36 = (&sCpuClashPace[actor][!!beam]); MCP_Point(__r2l36, __r2l35, __r2l34, __r2l33); });
}
static int port_clash_scale(int beam){int x;if(Port_NetActive()||BattleReplay_IsActive())return 1;x=Port_Setting(beam?"beam_struggle_length":"dash_struggle_length",0);return x==1?2:x==2?4:1;}
extern int Port_AssistScore(int,int,int);
static int port_clash_count(BtlFlagChr*c,int n,int beam){int x;if(Port_NetActive()||BattleReplay_IsActive())return n;
 if(BtlCharApi_IsInputInjected(c->objId)){x=Port_Setting(beam?"beam_struggle_cpu_power_percent":"dash_struggle_cpu_power_percent",100);if(x<25)x=25;if(x>200)x=200;n=(int)((long long)n*x/100);}
 return Port_AssistScore(c->player,n,beam);
}




s32 BtlClash_UpdateA(s32 state) {
    Vec4 a;
    Vec4 b;
    BtlFlagRoster * __ptr32 __uptr roster = gBtlChars;
    BtlFlagChr * __ptr32 __uptr chr0 = BtlChar_Get(gPortClash[0]);
    BtlFlagChr * __ptr32 __uptr chr1 = BtlChar_Get(gPortClash[1]);
    s32 count0 = port_clash_count(chr0,chr0->clashCountA,1);
    BtlClashA * __ptr32 __uptr c = &roster->clashA;
    s32 count1 = port_clash_count(chr1,chr1->clashCountA,1);

    switch (state) {
    case 1:
        c->timer = 0;
        c->lead = 0;
        state++;

        {extern int DFClashResult(int,int,int,int);DFClashResult(chr0->player,chr1->player,0,1);}port_beam_audio_begin(chr0->player);
        if(chr0->player>=2){extern void StreamSe_PlayDefault(s32,s32);StreamSe_PlayDefault(0,0x8D30);}
        else

        BtlCharSnd_PlayStream(chr0, 0x8D30);
        break;
    case 2:
        if (c->timer == 0) {
            BtlChar_PlayVoice(chr0, 0x14);
        }
        if (c->timer == 0x1E) {
            BtlChar_PlayVoice(chr1, 0x14);
        }
        if (c->timer < 0x1E) {
            BtlClash_SetOrbitCut(gPortClash[0], 0);
        } else if (c->timer < 0x3C) {
            BtlClash_SetOrbitCut(gPortClash[1], 0);
        } else {
            if (count1 < count0) {
                c->lead++;
            }
            if (count0 < count1) {
                c->lead--;
            }
            if (c->bias < (-0xa3d70ap-24f)) {
                BtlClash_SetOrbitCut(gPortClash[0], 1);
            } else if (0xa3d70ap-24f < c->bias) {
                BtlClash_SetOrbitCut(gPortClash[1], 1);
            } else {
                BtlClash_SetMidCut(&c->mid, c->bias);
            }
        }
        c->timer++;
        extern int DFLength30(int,int);if (c->timer >= DFLength30(chr0->player,chr1->player)+0x6A*(DFLength30(chr0->player,chr1->player)?1:port_clash_scale(1))) {
            c->timer = 0;
            state++;
        }
        break;
    case 3:
        if (c->timer == 0) {
            {extern int DFClashResult(int,int,int,int);c->lead=DFClashResult(chr0->player,chr1->player,c->lead,3);}if (c->lead == 0) {
                c->lead = BtlChar_FrameMod(2) ? 1 : -1;
            }
            if (c->lead > 0) {
                BtlChar_PlayVoice(chr0, 0x15);
            } else {
                BtlChar_PlayVoice(chr1, 0x15);
            }
        }
        if (c->lead > 0) {
            BtlClash_SetOrbitCut(gPortClash[0], 2);
        } else {
            BtlClash_SetOrbitCut(gPortClash[1], 2);
        }
        c->timer++;
        if (c->timer >= 0x10) {
            c->timer = 0;
            state++;
        }
        break;
    case 4:
        if (c->lead > 0) {
            c->lead += 4;
        } else {
            c->lead -= 4;
        }
        BtlClash_SetMidCut(&c->mid, c->bias);
        if (__builtin_abs(c->lead) >= 0x47) {
            c->timer = 0;
            state++;
        }
        break;
    case 5:
        if (c->timer == 0) {
            BtlFlagChr * __ptr32 __uptr winner;
            BtlFlagChr * __ptr32 __uptr loser;
            s32 flags = 0;
            s32 cls;
            s32 loserCls;
            s32 damage;

            winner = chr0;
            loser = chr1;
            if (!(c->lead > 0)) {
                if (c->lead < 0) {
                    winner = chr1;
                    loser = chr0;
                } else if (BtlChar_FrameMod(2) == 0) {
                    winner = chr1;
                    loser = chr0;
                }
            }
            cls = BtlAct_GetCurrentClass(winner);
            loserCls = BtlAct_GetCurrentClass(loser);
            BtlChar_SetHeldFlag(winner, 0xC1);
            BtlChar_SetHeldFlag(winner, 0xC3);

            {
                extern int Port_PowerArmorProtectsFinish(int, int),burst706(void);

                ({ __auto_type __r2l37 = (burst706()>=0||Port_PowerArmorProtectsFinish(winner->player, loser->player) ? 0xC3 : 0xC2); __auto_type __r2l38 = (loser); BtlChar_SetHeldFlag(__r2l38, __r2l37); });
            }



            extern int DFSoloClash(int,int);if(!DFSoloClash(winner->player,loser->player)&&BtlSuper_IsThrow(winner, cls)){
                ({ __auto_type __r2l39 = (BtlSuper_GetFlags(winner, cls)); __auto_type __r2l40 = (cls); __auto_type __r2l41 = (loser); __auto_type __r2l42 = (winner); BtlColl_StartThrow(__r2l42, __r2l41, __r2l40, __r2l39); });

                {extern void Port_AssistClashThrow(int,int);Port_AssistClashThrow(winner->player,loser->player);}

                BtlChar_SetHeldFlag(winner, 0xA0);
                EftStruggle_End(winner->objId);
            } else {
                damage = BtlSuper_GetDamage(winner, cls, 0, 1);
                damage = ({ __auto_type __r2l43 = (BtlSuper_GetDamage(loser, loserCls, 0, 1)/2); __auto_type __r2l44 = (damage); MD_Add(__r2l44, __r2l43); });
                switch (cls) {
                case 2:
                    flags = 0x800000;
                    break;
                case 3:
                    flags = 0x1000000;
                    break;
                case 4:
                    flags = 0x2000000;
                    break;
                }

                {extern int Port_AssistBeamClashDamage(int,int);damage=Port_AssistBeamClashDamage(winner->player,damage);}

                Port_CombatDamageFrom(loser, damage, flags, winner->player);



                {extern void Port_StoryAttackContact(int,int,int);
                 Port_StoryAttackContact(winner->player,loser->player,0x100+cls);}

                BtlChar_PlayVoice(loser, 0x16);
                BtlCharSnd_PlayStream(loser, 0x8D31);

                {extern void Port_TerrainBeamStruggle(void);Port_TerrainBeamStruggle();}

                EftStruggle_End(-1);
            }
            BtlChar_RaiseFirstClash(winner);
            c->winner = winner->player;

            Port_ClashPairLog("struggle decided", gPortClash[0], gPortClash[1], count0, count1, winner->player);

        }
        if (c->winner == gPortClash[0]) {
            BtlClash_SetOrbitCut(gPortClash[1], 0);
        } else {
            BtlClash_SetOrbitCut(gPortClash[0], 0);
        }
        c->lead = 0;
        state = 0;
        break;
    }
    {extern int DFLength30(int,int);extern int DF31lead(int);if(state==2&&DFLength30(chr0->player,chr1->player))c->lead=DF31lead(chr0->player);}c->bias = BtlClash_CalcBias(c->lead);
    BtlCharApi_GetNodePos(gPortClash[0], 0x11, &a);
    BtlCharApi_GetNodePos(gPortClash[1], 0x11, &b);
    Vec4_Lerp(&c->mid, &b, &a, c->bias * 0x800000p-24f + 0x800000p-24f);
    return state;
}


s32 BtlClash_UpdateB(s32 state) {
    BtlClashB * __ptr32 __uptr c = &gBtlChars->clashB;
    BtlFlagChr * __ptr32 __uptr chr0 = BtlChar_Get(gPortClash[0]);
    BtlFlagChr * __ptr32 __uptr chr1 = BtlChar_Get(gPortClash[1]);

    switch (state) {
    case 6:
        c->timer = 0;
        state = 7;
        ChrCam_RequestCut(chr0, 1, 6);
        break;
    case 7:
        if (c->timer == 0) {
            BtlChar_PlayVoice(chr0, 0x18);
        }
        if (c->timer == 0xF) {
            BtlChar_PlayVoice(chr1, 0x18);
        }
        c->timer++;
        if (c->timer >= 0x4C*port_clash_scale(0)) {
            c->timer = 0;
            state = 8;
        }
        if (!BtlClash_BothInActionFA()) {
            state = 0;
            BtlClash_EndActionFA(gPortClash[0]);
            BtlClash_EndActionFA(gPortClash[1]);
        }
        break;
    case 8:
        if (c->timer == 0) {
            s32 win;
            s32 lose;
            BtlFlagChr * __ptr32 __uptr winner;
            BtlFlagChr * __ptr32 __uptr loser;

            if (port_clash_count(chr1,chr1->clashCountB,0) < port_clash_count(chr0,chr0->clashCountB,0)) {
                win = 0;
            } else if (port_clash_count(chr0,chr0->clashCountB,0) < port_clash_count(chr1,chr1->clashCountB,0)) {
                win = 1;
            } else {
                win = BtlChar_FrameMod(2) == 0;
            }
            lose = !win;
            winner = BtlChar_Get(gPortClash[win]);
            loser = BtlChar_Get(gPortClash[lose]);
            BtlChar_SetFlag(winner, 0xBF);
            BtlChar_SetFlag(loser, 0xC0);

            {extern void Port_AssistRushOutcome(int,int);Port_AssistRushOutcome(winner->player,loser->player);}

            BtlChar_PlayVoice(winner, 0x19);
            BtlChar_RaiseFirstClash(winner);
            ChrCam_EndCut(chr0);
            c->winner = win;

            Port_ClashPairLog("blows decided", gPortClash[0], gPortClash[1], chr0->clashCountB, chr1->clashCountB, winner->player);

        }

        else {
            ({ __auto_type __r2l45 = (BtlChar_Get(gPortClash[c->winner])); BtlChar_SetFlag(__r2l45, 0xBF); });
            ({ __auto_type __r2l46 = (BtlChar_Get(gPortClash[!c->winner])); BtlChar_SetFlag(__r2l46, 0xC0); });
        }

        c->timer++;

        if (c->timer >= 180) {
            extern void BtlAct_Request(BtlFlagChr *chr, s32 action);
            extern void Port_AssistRushLaunch(s32);
            BtlFlagChr * __ptr32 __uptr w = BtlChar_Get(gPortClash[c->winner]);
            BtlFlagChr * __ptr32 __uptr l = BtlChar_Get(gPortClash[!c->winner]);
            if (BtlAct_GetCurrent(w) == 0xFA) {
                BtlAct_Request(w, 0xB);
            }
            if (BtlAct_GetCurrent(l) == 0xFA) {
                Port_AssistRushLaunch(l->player);
                BtlAct_Request(l, 0xD5);
            }
            ChrCam_EndCut(chr0);
            state = 0;
        } else

        if (!BtlClash_BothInActionFA()) {
            state = 0;
        }
        break;
    }
    return state;
}


s32 BtlClash_UpdateC(s32 state) {
    BtlClashC * __ptr32 __uptr c = &gBtlChars->clashC;
    BtlFlagChr * __ptr32 __uptr chr0 = BtlChar_Get(gPortClash[0]);
    BtlFlagChr * __ptr32 __uptr chr1 = BtlChar_Get(gPortClash[1]);
    BtlClashPath * __ptr32 __uptr path;
    BtlFlagChr * __ptr32 __uptr winner;
    BtlFlagChr * __ptr32 __uptr loser;

    static s32 sPortClashCWait, sPortClashCWin, sPortClashCLose;


    switch (state) {
    case 9:

        sPortClashCWait = 0;

        c->count = 0;
        c->path = (BtlChar_Rand() >> 2) % (u32)(BtlStage_GetPathCount() - 1) + 1;
        c->hold = (BtlChar_Rand() >> 2) % 10 < 7 ? 2 : 1;
        path = BtlStage_GetPath(c->path);
        if (path != 0) {
            c->point = (BtlChar_Rand() >> 2) % (u32)(path->end - path->first) + path->first;
        } else {
            c->point = 0;
        }
        c->prevPick = -1;
        c->pick = (BtlChar_Rand() >> 2) & 3;
        if (Battle_GetMode() == 1) {
            c->level = gProgress->unk3C;
        } else {
            c->level = 1;
        }
        state++;
        break;
    case 10:
        if (BtlClash_BothInActionFC()) {
            BtlClash_SetPathCut(c->path);
        }
        if (BtlChar_TestFlag(chr0, 0xC4) && BtlChar_TestFlag(chr1, 0xC4)) {

            sPortClashCWait = 0;

            if (chr0->unkE58 >= 0) {
                BtlAct_CountAndMarkOpponent(chr0);
            } else {
                BtlAct_CountAndMarkOpponent(chr1);
            }
            c->count++;
            if (c->count >= 7*port_clash_scale(0) && (chr0->clashCountB != chr1->clashCountB || c->count >= 12*port_clash_scale(0))) {
                if (port_clash_count(chr1,chr1->clashCountB,0) < port_clash_count(chr0,chr0->clashCountB,0)) {
                    winner = chr0;
                    loser = chr1;
                } else if (port_clash_count(chr0,chr0->clashCountB,0) < port_clash_count(chr1,chr1->clashCountB,0)) {
                    winner = chr1;
                    loser = chr0;
                } else if (BtlChar_FrameMod(2) == 0) {
                    winner = chr0;
                    loser = chr1;
                } else {
                    winner = chr1;
                    loser = chr0;
                }
                BtlChar_SetFlag(winner, 0xC7);
                state++;
                BtlChar_SetFlag(loser, 0xC8);

                sPortClashCWin = winner->player;
                sPortClashCLose = loser->player;
                sPortClashCWait = 0;
                {extern void Port_AssistRushOutcome(int,int);Port_AssistRushOutcome(winner->player,loser->player);}


                Port_ClashPairLog("vanish decided", gPortClash[0], gPortClash[1], chr0->clashCountB, chr1->clashCountB, winner->player);

            } else {
                c->hold--;
                if (c->hold <= 0) {
                    s32 prev = c->path;
                    s32 n = (BtlChar_Rand() >> 2) % (u32)(BtlStage_GetPathCount() - 2);
                    c->path = n + 1;
                    if (c->path >= prev) {
                        c->path = n + 2;
                    }
                    c->hold = (BtlChar_Rand() >> 2) % 10 < 7 ? 2 : 1;
                    c->point = 0;
                    path = BtlStage_GetPath(c->path);
                    if (path != 0) {
                        c->point = (BtlChar_Rand() >> 2) % (u32)(path->end - path->first) + path->first;
                    }
                } else {
                    path = BtlStage_GetPath(c->path);
                    if (path != 0) {
                        s32 prev = c->point;
                        c->point = (BtlChar_Rand() >> 2) % (u32)(path->end - path->first - 1) + path->first;
                        if (c->point >= prev) {
                            c->point++;
                        }
                    } else {
                        c->point = 0;
                    }
                }
                c->prevPick = c->pick;
                c->pick = (BtlChar_Rand() >> 2) & 3;
                BtlChar_SetFlag(chr0, 0xC5);
                BtlChar_SetFlag(chr1, 0xC5);
            }
        }

        sPortClashCWait++;
        if (sPortClashCWait >= 300) {
            state = 0;
            BtlClash_EndActionFC(gPortClash[0]);
            BtlClash_EndActionFC(gPortClash[1]);
        } else

        if (!BtlClash_BothInActionFB() && !BtlClash_BothInActionFC()) {
            state = 0;
            BtlClash_EndActionFC(gPortClash[0]);
            BtlClash_EndActionFC(gPortClash[1]);
        }
        break;
    case 11:

        {
            extern s32 BtlAnim_GetId(BtlFlagChr *chr);
            extern void BtlAct_Request(BtlFlagChr *chr, s32 action);
            extern void Port_AssistRushLaunch(s32);
            BtlFlagChr * __ptr32 __uptr w = BtlChar_Get(sPortClashCWin);
            BtlFlagChr * __ptr32 __uptr l = BtlChar_Get(sPortClashCLose);
            if (BtlAct_GetCurrent(w) == 0xFC && BtlAnim_GetId(w) != 0x175) {
                BtlChar_SetFlag(w, 0xC7);
            }
            if (BtlAct_GetCurrent(l) == 0xFC && BtlAnim_GetId(l) != 0x176) {
                BtlChar_SetFlag(l, 0xC8);
            }
            sPortClashCWait++;
            if (sPortClashCWait >= 180) {
                if (BtlAct_GetCurrent(w) == 0xFC) {
                    BtlAct_Request(w, 0xB);
                }
                if (BtlAct_GetCurrent(l) == 0xFC) {
                    Port_AssistRushLaunch(l->player);
                    BtlAct_Request(l, 0xD5);
                }
                state = 0;
            } else if (!BtlClash_BothInActionFC()) {
                state = 0;
            }
        }





        break;
    }
    return state;
}
# 855 "/tmp/bt3-af-1213-gt/src/battle/btl_char_flag_clash.c"
extern void BtlAct_Request(BtlFlagChr *chr, s32 action);
extern s32 BtlAct_GetRequested(BtlFlagChr *chr);
extern void Port_AssistRushLaunch(s32);

int Port_ClashActorBusy(int i) {
    BtlFlagChr * __ptr32 __uptr chr;
    s32 a;
    s32 r;

    if (gBtlChars == 0 || i < 0 || i >= BtlChar_GetCount()) {
        return 0;
    }
    chr = BtlChar_Get(i);
    if (chr == 0) {
        return 0;
    }
    a = BtlAct_GetCurrent(chr);
    r = BtlAct_GetRequested(chr);
    if ((a >= 0xFA && a <= 0xFC) || (r >= 0xFA && r <= 0xFC) || BtlCharApi_IsInClashA(i)) {
        return 1;
    }
    if (BtlChar_TestFlag(chr, 0x61) || BtlChar_TestFlag(chr, 0x62)) {
        return 1;
    }
    return gBtlChars->clashState != 0 && (i == gPortClash[0] || i == gPortClash[1]);
}


static s32 sPortWdFrames[16];
static s32 sPortWdStill[16];
static s32 sPortWdOrphan[16];
static s32 sPortWdCool[16];
static s32 sPortWdAct[16], sPortWdCount[16], sPortWdFrame[16];
static s32 sPortWdState[16], sPortWdExch[16];

static s32 port_wd_clash_action(s32 a) {
    return a >= 0xFA && a <= 0xFC;
}

static void port_wd_forget(s32 i) {
    sPortWdFrames[i] = 0;
    sPortWdStill[i] = 0;
    sPortWdOrphan[i] = 0;
}


static void port_wd_release(s32 i, s32 d5) {
    BtlFlagChr * __ptr32 __uptr chr = BtlChar_Get(i);

    BtlChar_ClearFlagRange(chr, 0xBF, 0xC8);
    BtlChar_ClearFlag(chr, 0x61);
    BtlChar_ClearFlag(chr, 0x62);
    if (d5) {
        Port_AssistRushLaunch(i);
        BtlAct_Request(chr, 0xD5);
    } else {
        BtlAct_Request(chr, 0xB);
    }
    sPortWdCool[i] = 60;
    port_wd_forget(i);
}

static void port_wd_resolve(s32 *state, s32 i, s32 why) {
    static const char * __ptr32 __uptr const kWhy[] = { "", "time cap", "no progress", "lone 0xFC" };
    s32 n = BtlChar_GetCount();
    s32 inPair = *state >= 6 && (i == gPortClash[0] || i == gPortClash[1]);
    s32 a = inPair ? gPortClash[0] : i;
    s32 b = inPair ? gPortClash[1] : -1;
    s32 k;
    s32 actA;
    s32 actB;
    s32 countA;
    s32 countB;
    BtlFlagChr * __ptr32 __uptr ca;
    BtlFlagChr * __ptr32 __uptr cb;

    if (n > 16) {
        n = 16;
    }
    if (!inPair) {
        for (k = 0; k < n; k++) {
            if (k != i && port_wd_clash_action(BtlAct_GetCurrent(BtlChar_Get(k))) && Port_IsEnemy(i, k)) {
                b = k;
                break;
            }
        }
    }
    ca = BtlChar_Get(a);
    cb = b >= 0 ? BtlChar_Get(b) : 0;
    actA = BtlAct_GetCurrent(ca);
    actB = cb != 0 ? BtlAct_GetCurrent(cb) : -1;
    countA = ca->clashCountB;
    countB = cb != 0 ? cb->clashCountB : 0;
    ({ __auto_type __r2l47 = (*state); __auto_type __r2l48 = (countB); __auto_type __r2l49 = (countA); __auto_type __r2l50 = (actB); __auto_type __r2l51 = (actA); __auto_type __r2l52 = (b); __auto_type __r2l53 = (a); __auto_type __r2l54 = (sPortWdStill[i]); __auto_type __r2l55 = (sPortWdFrames[i]); __auto_type __r2l56 = (i); __auto_type __r2l57 = (((void * __ptr64)(kWhy[why]))); __auto_type __r2l58 = ("bt3: clash watchdog: %s (actor%d %d frames, %d still) pair %d/%d actions 0x%X/0x%X counts %d/%d step %d -> released\n"); __auto_type __r2l59 = ((__acrt_iob_func(2))); fprintf(__r2l59, __r2l58, __r2l57, __r2l56, __r2l55, __r2l54, __r2l53, __r2l52, __r2l51, __r2l50, __r2l49, __r2l48, __r2l47); });
    if (cb != 0 && port_wd_clash_action(actA) && port_wd_clash_action(actB) && actA != 0xFB && actB != 0xFB) {
        s32 pa = port_clash_count(ca, countA, 0);
        s32 pb = port_clash_count(cb, countB, 0);
        s32 aWins = pa > pb || (pa == pb && a < b);

        port_wd_release(aWins ? a : b, 0);
        port_wd_release(aWins ? b : a, 1);
    } else {
        if (port_wd_clash_action(actA)) {
            port_wd_release(a, 0);
        }
        if (cb != 0 && port_wd_clash_action(actB)) {
            port_wd_release(b, 0);
        }
    }
    if (*state >= 6 && (inPair || a == gPortClash[0] || a == gPortClash[1] || b == gPortClash[0] || b == gPortClash[1])) {
        if (*state >= 6 && *state <= 8) {
            ChrCam_EndCut(BtlChar_Get(gPortClash[0]));
        }
        *state = 0;
    }
}

static void Port_ClashWatchdog(s32 *state) {
    s32 n = BtlChar_GetCount();
    s32 i;
    s32 cap;

    if (n > 16) {
        n = 16;
    }
    if (!Port_Setting("clash_watchdog", 1) || Port_NetActive() || BattleReplay_IsActive()) {
        for (i = 0; i < 16; i++) {
            port_wd_forget(i);
            sPortWdCool[i] = 0;
        }
        return;
    }
    cap = 720 * port_clash_scale(0);
    for (i = 0; i < n; i++) {
        BtlFlagChr * __ptr32 __uptr chr = BtlChar_Get(i);
        s32 act = BtlAct_GetCurrent(chr);

        if (sPortWdCool[i] > 0) {
            sPortWdCool[i]--;
            BtlChar_ClearFlag(chr, 0x61);
            BtlChar_ClearFlag(chr, 0x62);
        }
        if (!port_wd_clash_action(act)) {
            port_wd_forget(i);
            continue;
        }
        if (sPortWdFrames[i] == 0 || act != sPortWdAct[i] || chr->clashCountB != sPortWdCount[i] ||
            chr->unk964 < sPortWdFrame[i] || *state != sPortWdState[i] || gBtlChars->clashC.count != sPortWdExch[i]) {
            sPortWdStill[i] = 0;
        } else {
            sPortWdStill[i]++;
        }
        sPortWdFrames[i]++;
        sPortWdAct[i] = act;
        sPortWdCount[i] = chr->clashCountB;
        sPortWdFrame[i] = chr->unk964;
        sPortWdState[i] = *state;
        sPortWdExch[i] = gBtlChars->clashC.count;
        if (*state == 0 && act == 0xFC) {
            sPortWdOrphan[i]++;
        } else {
            sPortWdOrphan[i] = 0;
        }
    }
    for (i = 0; i < n; i++) {
        s32 why = 0;

        if (sPortWdFrames[i] == 0) {
            continue;
        }
        if (sPortWdFrames[i] >= cap) {
            why = 1;
        } else if (sPortWdStill[i] >= 300) {
            why = 2;
        } else if (sPortWdOrphan[i] >= 30) {
            why = 3;
        }
        if (why != 0) {
            port_wd_resolve(state, i, why);
            break;
        }
    }
}



void BtlClash_Update(void) {
    s32 * __ptr32 __uptr state = &gBtlChars->clashState;

    s32 was = *state;

    if (*state == 0) {
        s32 a, b;
        s32 kind = Port_ForceClash(&a, &b);




        if (kind == 3) {
            if ((u32)a < (u32)BtlChar_GetCount() && (u32)b < (u32)BtlChar_GetCount() &&
                BtlAct_IsTechniqueId(BtlAct_GetCurrent(BtlChar_Get(a))) &&
                BtlAct_IsTechniqueId(BtlAct_GetCurrent(BtlChar_Get(b))) &&
                (u32)(BtlAct_GetCurrentClass(BtlChar_Get(a)) - 2) < 3 &&
                (u32)(BtlAct_GetCurrentClass(BtlChar_Get(b)) - 2) < 3 && !BtlCharApi_IsInClashA(a) &&
                !BtlCharApi_IsInClashA(b) && !Port_ClashBusy() && Port_ClashPair(a, b)) {
                ({ __auto_type __r2l60 = (BtlChar_Get(a)); BtlChar_SetHeldFlag(__r2l60, 0xAA); });
                ({ __auto_type __r2l61 = (BtlChar_Get(b)); BtlChar_SetHeldFlag(__r2l61, 0xAA); });
            }
        } else if (kind != 0 && (u32)a < (u32)BtlChar_GetCount() && (u32)b < (u32)BtlChar_GetCount()) {

            Vec4 * __ptr32 __uptr pa = &BtlChar_GetPos(BtlChar_Get(a))->pos;
            Vec4 * __ptr32 __uptr pb = &BtlChar_GetPos(BtlChar_Get(b))->pos;
            f32 dx = pa->x - pb->x, dy = pa->y - pb->y, dz = pa->z - pb->z;

            if (dx * dx + dy * dy + dz * dz < 0xe10000p-14f && !Port_ClashBusy() && Port_ClashPair(a, b)) {
                ({ __auto_type __r2l62 = (kind == 2 ? 0x62 : 0x61); __auto_type __r2l63 = (BtlChar_Get(a)); BtlChar_SetFlag(__r2l63, __r2l62); });
                ({ __auto_type __r2l64 = (kind == 2 ? 0x62 : 0x61); __auto_type __r2l65 = (BtlChar_Get(b)); BtlChar_SetFlag(__r2l65, __r2l64); });
                Port_ForceClashDone();
            }
        }
        Port_ClashFind();
    }


    if (*state == 0) {
        if (BtlClash_BothInClashA()) {
            *state = 1;
        }
        if (BtlClash_BothInActionFA()) {
            *state = 6;
        }
        if (BtlClash_BothInActionFB()) {
            *state = 9;
        }
    }
    switch (*state) {
    case 0:




        {
            s32 i;

            for (i = 0; i < BtlChar_GetCount(); i++) {
                BtlClash_HoldClashA(i);
            }
            for (i = 0; i < BtlChar_GetCount(); i++) {
                BtlClash_EndActionFA(i);
                if (BtlChar_GetCount() > 2) {
                    BtlClash_EndActionFC(i);
                }
            }
        }






        break;
    case 1:
    case 2:
    case 3:
    case 4:
    case 5:
        *state = BtlClash_UpdateA(*state);
        if (!BtlClash_BothInClashA()) {
            BtlClash_HoldClashA(gPortClash[0]);
            BtlClash_HoldClashA(gPortClash[1]);
            *state = 0;
        }
        break;
    case 6:
    case 7:
    case 8:
        *state = BtlClash_UpdateB(*state);
        break;
    case 9:
    case 10:
    case 11:
        *state = BtlClash_UpdateC(*state);
        break;
    }

    Port_ClashWatchdog(state);
    if(sPortBeamAudioSlot>=0&&(*state<1||*state>4))port_beam_audio_end();
    if (BtlChar_GetCount() > 2 && *state != 0) {

        s32 i;

        for (i = 0; i < BtlChar_GetCount(); i++) {
            if (i != gPortClash[0] && i != gPortClash[1]) {
                BtlClash_HoldClashA(i);
                BtlClash_EndActionFA(i);
                BtlClash_EndActionFC(i);
            }
        }
    }
    if (was == 0 && *state != 0) {
        Port_ClashPairLog(*state < 6 ? "struggle starts" : *state < 9 ? "blows start" : "vanish starts", gPortClash[0], gPortClash[1],
                          0, 0, -1);
    }
    if (was != 0 && *state == 0) {
        Port_ClashPairLog(was < 6 ? "struggle over" : was < 9 ? "blows over" : "vanish over", gPortClash[0], gPortClash[1], 0, 0, -1);
    }

}

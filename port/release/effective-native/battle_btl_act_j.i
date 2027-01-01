# 1 "/tmp/bt3-af-1213-gt/src/battle/btl_act_j.c"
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
# 1 "/tmp/bt3-af-1213-gt/src/battle/btl_act_j.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/tmp/bt3-af-1213-gt/src/battle/btl_act_j.c" 2
# 1 "include/battle/btl_act_j.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_act_j.h" 2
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
# 6 "include/battle/btl_act_j.h" 2
# 19 "include/battle/btl_act_j.h"
typedef struct BtlActJPose {
               Vec4 pos;
               Vec4 rot;
} BtlActJPose;


typedef struct BtlActJMember {
               s32 chara;
               s32 costume;
} BtlActJMember;


typedef struct BtlActJGauge {
               s32 health;
               u8 unk4[0x20 - 0x4];
               s32 variant;
               u8 unk24[0x30 - 0x24];
               s32 unk30;
               s32 unk34;
               s32 skillLock[2];
               u8 unk40[0x4C - 0x40];
               s32 techLock[5];
} BtlActJGauge;


typedef struct BtlActJForm {
                        s32 index;
                        s32 chara;
                        s32 costume;
                        s32 cost;
                        s32 kind;
                        s32 variant;
                        s32 animChara;
                        s32 unk1C;
                        s32 voiceChara;
                        s32 unk24;
                        s32 unk28;
                        s32 partner;
                        s32 unk30;
                        s32 allowed;
} BtlActJForm;


typedef struct BtlActJChr {
                 s32 player;
                 s32 pad;
                 s32 side;
                 s32 objId;
                 u8 unk10[0x4A0 - 0x10];
                 f32 camYaw;
                 u8 unk4A4[0x99C - 0x4A4];
                 s32 switchGauge;
                 u8 unk9A0[0xD88 - 0x9A0];
                 s32 unkD88;
                 s32 unkD8C;
                 s32 attackId;
                 u8 unkD94[0xE00 - 0xD94];
                 s32 dodges;
                 s32 dodgesB;
                 u8 unkE08[0xE40 - 0xE08];
                 s32 techDelay;
                 u8 unkE44[0xE5C - 0xE44];
                 s32 unkE5C;
                 u8 unkE60[0xE9C - 0xE60];
                 s32 unkE9C;
                 u8 unkEA0[0xFB0 - 0xEA0];
                 s32 reaction;
                 s32 unkFB4;
                 s32 unkFB8;
                 s32 hitBack;
                 u8 unkFC0[0xFCC - 0xFC0];
                 f32 hitYaw;
                 f32 turnYaw;
                 s32 turnPitch;
                 u8 unkFD8[0xFE0 - 0xFD8];
                 s32 stunTime;
                 u8 unkFE4[0xFF4 - 0xFE4];
                 s32 unkFF4;
                 u8 unkFF8[0x1004 - 0xFF8];
                 s8 reactCount[0x32];
                 s8 reactTimer[0x32];
                 u8 unk1068[0x12CC - 0x1068];
                 BtlActJForm form;
                 u8 unk1304[0x1600 - 0x1304];
} BtlActJChr;

s32 BtlAct_QueueComboFinish(BtlActJChr *chr);
s32 BtlAct_CanTransform(BtlActJChr *chr, u32 index, s32 needBlast, s32 needAllowed);
s32 BtlAct_CheckTransformInput(BtlActJChr *chr);
s32 BtlAct_QueueTransform(BtlActJChr *chr, s32 index);
s32 BtlAct_CanFuse(BtlActJChr *chr, s32 index, s32 needBlast, s32 needAllowed, s32 *partner);
s32 BtlAct_CheckFusionInput(BtlActJChr *chr);
s32 BtlAct_QueueFusion(BtlActJChr *chr, s32 index, s32 partner);
s32 BtlAct_CanSwitch(BtlActJChr *chr, s32 needGauge, s32 needAllowed);
s32 BtlAct_CheckSwitchInput(BtlActJChr *chr);
s32 BtlAct_QueueSwitch(BtlActJChr *chr);
s32 BtlAct_GetTechniqueAction(BtlActJChr *chr, s32 slot);
s32 BtlAct_CanUseTechnique(BtlActJChr *chr, s32 slot);
s32 BtlAct_CheckTechniqueInput(BtlActJChr *chr);
s32 BtlAct_GetSkillAction(BtlActJChr *chr, s32 slot);
s32 BtlAct_CanUseSkill(BtlActJChr *chr, u32 slot);
s32 BtlAct_CheckSkillInput(BtlActJChr *chr);
s32 BtlAct_QueueReaction(BtlActJChr *chr, u32 reaction);
s32 BtlAct_GetLandingAction(BtlActJChr *chr, s32 arg1, u32 kind);
s32 BtlAct_QueueFlag21Action(BtlActJChr *chr);
s32 BtlAct_QueueFlag21ActionB(BtlActJChr *chr);
s32 BtlAct_CheckRecoveryInput(BtlActJChr *chr, s32 held);
s32 BtlAct_CheckStoryForced(BtlActJChr *chr);
s32 BtlAct_GetDownAction(BtlActJChr *chr);
s32 BtlAct_GetEvasionAttack(BtlActJChr *chr);
s32 BtlAct_GetChainAction(BtlActJChr *chr, u32 kind);
s32 BtlAct_GetIdleFollowUp(BtlActJChr *chr);
s32 BtlAct_GetAction14or16(BtlActJChr *chr);
s32 BtlAct_GetAction11or15(BtlActJChr *chr);
# 3 "/tmp/bt3-af-1213-gt/src/battle/btl_act_j.c" 2
# 17 "/tmp/bt3-af-1213-gt/src/battle/btl_act_j.c"
# 1 "/usr/lib/llvm-22/lib/clang/22/include/stdarg.h" 1 3
# 47 "/usr/lib/llvm-22/lib/clang/22/include/stdarg.h" 3
# 1 "/usr/lib/llvm-22/lib/clang/22/include/__stdarg_header_macro.h" 1 3
# 48 "/usr/lib/llvm-22/lib/clang/22/include/stdarg.h" 2 3



# 1 "/usr/lib/llvm-22/lib/clang/22/include/__stdarg___gnuc_va_list.h" 1 3
# 12 "/usr/lib/llvm-22/lib/clang/22/include/__stdarg___gnuc_va_list.h" 3
typedef __builtin_va_list __gnuc_va_list;
# 52 "/usr/lib/llvm-22/lib/clang/22/include/stdarg.h" 2 3




# 1 "/usr/lib/llvm-22/lib/clang/22/include/__stdarg_va_list.h" 1 3
# 12 "/usr/lib/llvm-22/lib/clang/22/include/__stdarg_va_list.h" 3
typedef __builtin_va_list va_list;
# 57 "/usr/lib/llvm-22/lib/clang/22/include/stdarg.h" 2 3




# 1 "/usr/lib/llvm-22/lib/clang/22/include/__stdarg_va_arg.h" 1 3
# 62 "/usr/lib/llvm-22/lib/clang/22/include/stdarg.h" 2 3




# 1 "/usr/lib/llvm-22/lib/clang/22/include/__stdarg___va_copy.h" 1 3
# 67 "/usr/lib/llvm-22/lib/clang/22/include/stdarg.h" 2 3




# 1 "/usr/lib/llvm-22/lib/clang/22/include/__stdarg_va_copy.h" 1 3
# 72 "/usr/lib/llvm-22/lib/clang/22/include/stdarg.h" 2 3
# 18 "/tmp/bt3-af-1213-gt/src/battle/btl_act_j.c" 2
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
# 31 "/usr/x86_64-w64-mingw32/include/vadefs.h" 3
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
# 19 "/tmp/bt3-af-1213-gt/src/battle/btl_act_j.c" 2
extern int Port_IsBeta25(void);






extern s32 BtlInput_GetFramesSincePress(BtlActJChr *chr, s32 n);
extern s32 BtlInput_GetNotHeldFrames(BtlActJChr *chr, s32 n);
extern int Port_FusionCostume(int source, int partner, int result);
extern int Port_Beta8FormSlotTargetForCostume(int,int,int,int);
extern int Port_Beta8TransformCostume(int,int,int);
extern int Port_Beta8FormTarget(int source, int target);
extern int Port_Beta8FormSlotTarget(int source, int slot, int target);
extern int Port_IsFormAllowed(int currentChara, int costume, int targetChara);
extern int Port_Beta8FusionResult(int source, int scost, int partner, int pcost, int result);
static void battle_log(const char *fmt, ...);
extern int Port_Beta8FusionPartnerMatches(int source, int candidate);
extern void Port_TeamFillFusion(void *chr);
extern int Port_ModelUsable(int chara, int costume, int variant);
extern int Port_ModelFileOk(int id);




static void Port_FusionLog(const char *fmt, ...) {
    FILE * __ptr32 __uptr fp = fopen("bt3_fusion.log", "a");
    va_list ap;

    if (fp == 0) {
        return;
    }
    __builtin_va_start(ap, ((void * __ptr64)(fmt)));
    vfprintf(fp, fmt, ap);
    __builtin_va_end(ap);
    fclose(fp);
}


static u8 sNoModelLogged[256];


extern s32 Battle_GetMode(void);
extern s32 BattleSide_IsCharaUsable(s32 side, s32 chara);
extern void BtlEvent_Raise(s32 player, s32 event);
extern s32 BtlStage_HasMoon(void);

extern f32 BtlUtil_WrapAngle(f32 a);
extern BtlActJPose *BtlChar_GetPos(BtlActJChr *chr);
extern s32 BtlChar_IsFree(BtlActJChr *chr);
extern s32 BtlChar_IsDead(BtlActJChr *chr);
extern s32 BtlChar_TestMemberUnk70(BtlActJChr *chr);
extern s32 BtlChar_TestFlag(BtlActJChr *chr, s32 bit);
extern void BtlChar_SetFlag(BtlActJChr *chr, s32 bit);
extern void BtlChar_ClearFlag(BtlActJChr *chr, s32 bit);
extern s32 BtlInput_IsHeld(BtlActJChr *chr, u32 mask);
extern s32 BtlInput_IsPressed(BtlActJChr *chr, u32 mask);
extern s32 BtlInput_TestAction(BtlActJChr *chr, s32 id, s32 want);
extern s32 BtlAnim_GetId(BtlActJChr *chr);
extern s32 BtlAnim_GetFlags(s32 anim);
extern s32 BtlOpp_GetPlayer(BtlActJChr *chr);
extern s32 BtlOpp_GetUnkD88(BtlActJChr *chr);

extern BtlActJMember *BtlMember_Get(BtlActJChr *chr, s32 member);
extern BtlActJMember *BtlMember_GetActive(BtlActJChr *chr);
extern s32 BtlMember_FindPresentIndex(BtlActJChr *chr, s32 chara);
extern BtlActJGauge *BtlMember_GetGauge(BtlActJChr *chr, s32 member);
extern BtlActJGauge *BtlMember_GetActiveGauge(BtlActJChr *chr);
extern s32 BtlMember_CountAlive(BtlActJChr *chr);
extern s32 BtlMember_HasKi(BtlActJChr *chr, s32 amount);
extern s32 BtlMember_HasBlast(BtlActJChr *chr, s32 amount);
extern s32 BtlMember_HasAbility(BtlActJChr *chr, s32 ability);

extern void BtlAct_SetQueue(BtlActJChr *chr, u32 slot, s32 id);
extern s32 BtlAct_GetCurrent(BtlActJChr *chr);
extern s32 BtlAct_GetQueued(BtlActJChr *chr);
extern void BtlAct_Request(BtlActJChr *chr, s32 id);
extern s32 BtlAct_IsTechniqueId(s32 id);
extern f32 BtlAct_GetHeightRatio(BtlActJChr *chr);
extern void BtlAct_PrepareSwitch(BtlActJChr *chr);
extern s32 BtlAct_IsAttackId(s32 id);
extern void BtlAct_ResetAttack(BtlActJChr *chr);


extern s32 BtlDecide_Common(BtlActJChr *chr, s32 mask);
extern s32 BtlDecide_Main(BtlActJChr *chr, u32 mask);
extern s32 BtlDecide_QueueAttack(BtlActJChr *chr, s32 attack);


extern s32 BtlParam_GetUnkAC(BtlActJChr *chr);
extern s32 BtlParam_GetSlotId(BtlActJChr *chr, s32 index);
extern s32 BtlParam_GetSlotCost(BtlActJChr *chr, s32 index);
extern s32 BtlParam_GetSlotA0(BtlActJChr *chr, s32 index);
extern s32 BtlParam_GetSlotA4(BtlActJChr *chr, s32 index);
extern s32 BtlParam_GetSlotA8(BtlActJChr *chr, s32 index);
extern s32 BtlParam_CountSlots(BtlActJChr *chr);
extern s32 BtlParam_TestUnkADBit(BtlActJChr *chr, s32 index);
extern s32 BtlParam_GetUnkB4(BtlActJChr *chr, s32 index);
extern s32 BtlParam_GetUnkB7(BtlActJChr *chr, s32 index);
extern s32 BtlParam_GetUnkBA(BtlActJChr *chr, s32 index, s32 n);
extern s32 BtlParam_GetCostAE(BtlActJChr *chr, s32 index);
extern s32 BtlParam_GetUnkB1(BtlActJChr *chr, s32 index);
extern s32 BtlParam_GetUnk8F(BtlActJChr *chr, s32 index);
extern s32 BtlParam_CanFly(BtlActJChr *chr);


extern s32 BtlSuper_GetFlags(BtlActJChr *chr, s32 slot);
extern s32 BtlSuper_GetType(BtlActJChr *chr, s32 slot);
extern s32 BtlSuper_GetKiCost(BtlActJChr *chr, s32 slot);
extern s32 BtlSkill_GetFlags(BtlActJChr *chr, s32 slot);
extern s32 BtlSkill_GetId(BtlActJChr *chr, s32 slot);
extern s32 BtlSkill_GetSequence(BtlActJChr *chr, s32 slot);
extern s32 BtlSkill_GetBlastCost(BtlActJChr *chr, s32 slot);






s32 BtlAct_QueueComboFinish(BtlActJChr *chr) {
    s32 n = 0;
    s32 col;
    s32 tech2;
    s32 tech3;

    if (!BtlChar_TestFlag(chr, 6)) {
        return 0;
    }
    if (!BtlInput_TestAction(chr, 0x50, 1)) {
        return 0;
    }
    switch (chr->attackId) {
        case 0xA6:
            col = 3;
            break;
        case 0xA7:
        case 0xA8:
            col = 6;
            break;
        case 0xA9:
            col = 5;
            break;
        case 0xAA:
            col = 4;
            break;
        case 0xAB:
            col = 7;
            break;
        case 0xAC:
            col = 8;
            break;
        case 0xAD:
            col = 2;
            break;
        case 0x5A:
        case 0x5B:
        case 0x5C:
        case 0x5D:
            col = 0;
            break;
        default:
            col = 1;
            break;
    }
    switch (BtlSuper_GetType(chr, 2)) {
        case 1:
            tech2 = 0x118;
            break;
        case 8:
            tech2 = 0x127;
            break;
        default:
            tech2 = 0x115;
            break;
    }
    switch (BtlSuper_GetType(chr, 3)) {
        case 1:
            tech3 = 0x119;
            break;
        case 8:
            tech3 = 0x128;
            break;
        default:
            tech3 = 0x116;
            break;
    }
    switch (BtlParam_GetUnk8F(chr, col)) {
        case 0:
            ({ __auto_type __r2l1 = (tech2); __auto_type __r2l2 = (n++); __auto_type __r2l3 = (chr); BtlAct_SetQueue(__r2l3, __r2l2, __r2l1); });
            break;
        case 1:
            ({ __auto_type __r2l4 = (tech3); __auto_type __r2l5 = (n++); __auto_type __r2l6 = (chr); BtlAct_SetQueue(__r2l6, __r2l5, __r2l4); });
            break;
        case 2:
            ({ __auto_type __r2l7 = (n++); __auto_type __r2l8 = (chr); BtlAct_SetQueue(__r2l8, __r2l7, 0x115); });
            break;
        case 3:
            ({ __auto_type __r2l9 = (n++); __auto_type __r2l10 = (chr); BtlAct_SetQueue(__r2l10, __r2l9, 0x2B); });
            ({ __auto_type __r2l11 = (n++); __auto_type __r2l12 = (chr); BtlAct_SetQueue(__r2l12, __r2l11, 0x2E); });
            ({ __auto_type __r2l13 = (tech2); __auto_type __r2l14 = (n++); __auto_type __r2l15 = (chr); BtlAct_SetQueue(__r2l15, __r2l14, __r2l13); });
            break;
        case 4:
            ({ __auto_type __r2l16 = (n++); __auto_type __r2l17 = (chr); BtlAct_SetQueue(__r2l17, __r2l16, 0x2B); });
            ({ __auto_type __r2l18 = (n++); __auto_type __r2l19 = (chr); BtlAct_SetQueue(__r2l19, __r2l18, 0x2E); });
            ({ __auto_type __r2l20 = (tech3); __auto_type __r2l21 = (n++); __auto_type __r2l22 = (chr); BtlAct_SetQueue(__r2l22, __r2l21, __r2l20); });
            break;
        case 5:
            ({ __auto_type __r2l23 = (n++); __auto_type __r2l24 = (chr); BtlAct_SetQueue(__r2l24, __r2l23, 0x2B); });
            ({ __auto_type __r2l25 = (n++); __auto_type __r2l26 = (chr); BtlAct_SetQueue(__r2l26, __r2l25, 0x2E); });
            ({ __auto_type __r2l27 = (n++); __auto_type __r2l28 = (chr); BtlAct_SetQueue(__r2l28, __r2l27, 0x115); });
            break;
    }
    BtlAct_ResetAttack(chr);
    return n;
}







static int Port_CpuTransformSlot(BtlActJChr *);
static int Port_CpuTryFusion(BtlActJChr *);
static int Port_CpuTransformOverride(BtlActJChr *);
static void Port_CpuTacticsQueued(BtlActJChr *,int,int);


static int Port_CpuFormAllowed(BtlActJChr*,int);


# 1 "port/include/mod_eggs_native.inc" 1

# 1 "port/include/plat_eggs.h" 1
# 17 "port/include/plat_eggs.h"
typedef struct EggRule {
    int absorber;
    int trigger;
    int targets[4];
    int result;
    int flags;
} EggRule;





typedef struct EggGate {
    int source;
    int target;
    int others[8];
    int hpPerStock;
    int flags;
} EggGate;




int Port_EggsEnabled(void);
void Port_EggsSetEnabled(int on);


int Port_EggsCost(int targetHp);
int Port_EggsCostSum(const int *hp, int count);




int Port_EggsResult(int absorber, int targetChara, int trigger, int *ruleIndex);
int Port_EggsRuleCount(void);
const EggRule *Port_EggsRuleAt(int index);


int Port_EggsAndroid13Ready(const int *presentTargets, const int *targetHp, int count);





int Port_EggsGateCost(int source, int target, const int *presentIds, const int *hp, int count);
const EggGate *Port_EggsGate(int source, int target);
int Port_EggsGateCount(void);
const EggGate *Port_EggsGateAt(int index);
# 3 "port/include/mod_eggs_native.inc" 2
# 1 "port/include/mod_scenarios.h" 1



# 1 "port/include/mod_select.h" 1



# 1 "port/include/ms_sagas.h" 1


# 1 "port/include/roster_era_order.h" 1





static int RosterEraKey(int id){static const int rows[][2]={

{11,0},{68,1},{66,2},{356,3},{189,4},{157,5},{152,6},{333,7},{69,8},{150,9},{70,10},{156,11},{148,12},{151,13},{155,14},{154,15},{279,16},{280,17},{187,18},
{661,19},{662,20},{663,21},{664,22},{665,23},{666,24},{667,25},{668,26},{670,27},{671,28},{672,29},

{0,100},{13,101},{22,102},{25,103},{26,104},{27,105},{28,106},{301,107},{208,108},{77,109},{79,110},{80,111},{29,112},{345,113},

{73,150},{612,151},{75,152},{190,153},{195,154},{197,155},{71,156},{393,157},

{118,200},{338,201},{120,202},{242,203},{192,204},{121,205},{198,206},{251,207},{325,208},{209,209},{123,210},{203,211},{204,212},

{1,300},{12,301},{167,302},{409,303},{24,304},{82,305},{376,306},{84,307},{85,308},{98,309},{99,310},{86,311},{87,312},{88,313},{89,314},{90,315},{91,316},{96,317},{97,318},

{126,400},{125,401},{206,402},{207,403},{128,404},{263,405},

{3,500},{14,501},{23,502},{159,503},{618,504},{39,505},{41,506},{31,507},{100,508},{101,509},{102,510},{103,511},{104,512},{105,513},{109,514},

{20,600},{408,601},{129,602},{252,603},{253,604},{131,605},{571,606},{267,607},{135,608},{134,609},{265,610},{254,611},

{34,800},{620,801},{434,802},{17,803},{44,804},{46,805},{48,806},{55,807},{56,808},{392,809},{58,810},{337,811},{320,812},{270,813},{184,814},{656,815},{335,816},{210,817},{375,818},{212,819},{205,820},{262,821},{111,822},{112,823},{114,824},{115,825},{116,826},{117,827},{51,828},

{61,900},{137,901},{110,902},{62,903},{383,904},{179,905},{576,906},{277,907},{153,908},{323,909},{324,910},

{181,1000},{586,1001},{578,1002},{579,1003},{580,1004},

{7,1200},{122,1201},{72,1202},{81,1203},{74,1204},{186,1205},{412,1206},{64,1207},{319,1208},{257,1209},{183,1210},{300,1211},{264,1212},{258,1213},{269,1214},{255,1215},{272,1216},{140,1217},{321,1218},{322,1219},{144,1220},{145,1221},{76,1222},{261,1223},{275,1224},{276,1225},{213,1226},{146,1227},

{418,2000},{423,2001},{57,2002},{60,2003},{429,2004},{528,2005},

{435,2050},{524,2051},{525,2052},{526,2053},{529,2054},

{600,2100},{601,2101},{428,2102},{351,2103},{535,2104},{540,2105},{541,2106},

{533,2150},

{445,2200},{426,2201},{359,2202},{447,2203},

{607,2250},

{164,2300},{602,2301},{605,2302},{367,2303},{369,2304},{371,2305},{542,2306},{543,2307},{422,2308},{523,2309},{527,2310},{427,2311},{373,2312},{544,2313},

{379,2400},{449,2401},

{389,2450},{545,2451},{546,2452},{599,2453},{610,2454},{394,2455},

{440,2500},{444,2501},{547,2502},{548,2503},{410,2504},

{161,2600},{170,2601},{177,2602},{260,2603},{256,2604},{259,2605},{271,2606},{185,2607},{278,2608},

{178,2700},{268,2701},{273,2702},{385,2703},{415,2704},{395,2705},{194,2706},{641,2710},{647,2711},{653,2712},{674,2713},{677,2714},{274,2707},{291,2708},

{215,2800},{214,2801},{224,2802},{234,2803},{616,2804},{247,2805},

{451,3000},{457,3001},{462,3002},{463,3003},{465,3004},{469,3005},{482,3006},{484,3007},{486,3008},

{467,3100},{470,3101},{478,3102},{481,3103},

{474,3200},{516,3201},{519,3202},

{489,3300},{490,3301},{491,3302},

{492,3400},{495,3401},{497,3402},

{499,3500},{503,3501},{504,3502},{506,3503},

{510,3600},

{512,3700},{513,3701},

{522,3800}
};unsigned i;for(i=0;i<sizeof(rows)/sizeof(rows[0]);i++)if(rows[i][0]==id)return rows[i][1];return 9000+id;}
# 4 "port/include/ms_sagas.h" 2
enum { SG_ALL,SG_DB,SG_SAIYAN,SG_NAMEK,SG_CELL,SG_BUU,SG_FILM,SG_GT,
       SG_SUPER,SG_DAIMA,SG_AF,SG_HEROES,SG_WHATIF,SG_MV,SG_OTHER,SG_COUNT };
static int sg_group(int cid){
 int key=RosterEraKey(cid==285?255:cid);
 if(cid==194||(cid>=641&&cid<=657)||(cid>=674&&cid<=679))return SG_AF;
 if(cid>=658&&cid<=660)return SG_GT;
 if(key<100)return SG_DB;
 if(key<200)return SG_SAIYAN;
 if(key<300)return SG_FILM;
 if(key<400)return SG_NAMEK;
 if(key<500)return SG_FILM;
 if(key<600)return SG_CELL;
 if(key<800)return SG_FILM;
 if(key<900)return SG_BUU;
 if(key<1200)return SG_FILM;
 if(key<2000)return SG_GT;
 if(key<2100||(key>=2400&&key<2450)||(key>=2500&&key<2600))return SG_FILM;
 if(key<2600)return SG_SUPER;
 if(key<2700)return SG_DAIMA;
 if(key<2800)return SG_HEROES;
 if(key<3000)return SG_WHATIF;
 return key<3900?SG_MV:SG_OTHER;
}
static int sg_in(int cid,int group){
 return cid>=0 && (!group || sg_group(cid)==group || (group==SG_AF && cid==17));
}
static int sg_step(const int *counts,int group,int dir){
 int n;
 for(n=0;n<SG_COUNT;n++){
  group=(group+dir+SG_COUNT)%SG_COUNT;
  if(counts[group])return group;
 }
 return SG_ALL;
}
# 5 "port/include/mod_select.h" 2
# 16 "port/include/mod_select.h"
typedef struct MsPick {int chara,costume,team,pad;int items[8];} MsPick;
int Port_RosterBrowse(int kind,MsPick *out,int count,int dp);
typedef struct MsView {
 int active,phase,mode,a,total,slot,cursor,costume,roster_count,stage,stage_count,error,pad,loading,form_cursor,form_count,preset;
 int disabled[512],formDisabled[10];
 int roster[512];
 int forms[10];
 MsPick pick[16];
 int human_team[4],result_team,player_count;
 int team_count;
 int potara_available, potara_red, potara_bars, potara_draft;
 int saga,sagaMenu,sagaFocus,sagaCount[SG_COUNT];
 int dummy[16];
} MsView;
typedef struct MsStageView {int active,music,cursor,count,bgmCursor,bgmCount,preview;int stages[192],songs[160],confirmedSong,playingSong;} MsStageView;
void Port_ModernStagePublish(const MsStageView *view);
int Port_ModernStageActive(void);
void Port_ModSelectPublish(const MsView *view);
int Port_ModSelectActive(void);
int Port_ModSelectRun(void);
int Port_ModSelectTournamentRun(MsPick *out,int count);
void Port_ModSelectClear(void);
void Port_ModSelectPlayers(int n);
int Port_ModSelectPlayerCount(void);
int Port_ModSelectCommit(const MsView *view);
int Port_ModSelectPlan(MsPick *out,int actor);
int Port_ModSelectPlanCount(void);
int Port_ModSelectMulti(void);
void Port_ModSelectResult(int team);
int Port_ModSelectWinnerPad(void);
int Port_ModSelectWinningTeam(void);
int Port_ModSelectPlayerWin(void);
int Port_ModSelectItems(int actor,unsigned short *out);
int Port_ModSelectSaveCell(int chara);
int Port_PotaraRedEnabled(int chara);
int Port_PotaraHealthBars(int chara);
void Port_PotaraSetOptions(int chara,int red,int healthBars);
int Port_ModSelectEnabled(void);
int Port_ModSelectCostumeOk(int chara,int costume);




static int MS_Size(int size){return size<1?1:size>9?9:size;}

static int MS_Resize(MsView *v,int side,int delta){
 int a=v->a,b=v->total-v->a;
 if(side==0)a+=delta;else b+=delta;
 if(a<1||b<1||a+b>10)return 0;
 v->a=a;v->total=a+b;return 1;
}
static int MS_Teams(const MsView*v){return v->mode==4?1:v->mode==2?v->total:v->team_count>2?v->team_count:2;}
static int MS_Count(const MsView*v,int team){int i,n=0;for(i=0;i<v->total;i++)if((v->mode==2?i:v->team_count>2?v->pick[i].team:(i<v->a?0:1))==team)n++;return n;}

static int MS_Layout(MsView*v,const int*sizes,int count){int t,j,i=0,total=0;if(count<2||count>10)return 0;for(t=0;t<count;t++){if(sizes[t]<1)return 0;total+=sizes[t];}if(total>10)return 0;v->team_count=count;v->total=total;v->a=sizes[0];for(t=0;t<count;t++)for(j=0;j<sizes[t];j++)v->pick[i++].team=t;return 1;}
static int MS_Edit(MsView*v,int row,int delta){int sizes[10],n=MS_Teams(v),i,best=0,total=v->total;for(i=0;i<n;i++)sizes[i]=MS_Count(v,i);if(row==0){if(delta>0){if(n==10)return 0;if(total==10){for(i=1;i<n;i++)if(sizes[i]>sizes[best])best=i;if(sizes[best]<=1)return 0;sizes[best]--;}sizes[n++]=1;}else{if(n<=2)return 0;n--;for(i=0;i<4;i++)if(v->human_team[i]>=n)v->human_team[i]=n-1;}}else{if(row<1||row>n||sizes[row-1]+delta<1||total+delta>10)return 0;sizes[row-1]+=delta;}return MS_Layout(v,sizes,n);}
static int MS_Side(const MsView *s,int slot){return s->mode==4?0:s->mode==2?slot:s->team_count>2?s->pick[slot].team:(slot<s->a?0:1);}
static int MS_RootSlot(const MsView *s,int actor){
 if(actor<0||actor>=s->total)return -1;
 if(s->mode==2)return actor;
 if(actor==0)return 0;
 if(actor==1)return s->a;
 return actor-1<s->a?actor-1:actor;
}
static int MS_Valid(const MsView *s){
 int i,j;unsigned seen=0;if(!s||s->mode<1||s->mode>3||s->total<2||s->total>16||s->a<1||s->a>=s->total)return 0;
 if(s->team_count>16||s->team_count==1||s->team_count<0)return 0;
 if(s->team_count>2&&(s->pick[0].team!=0||s->pick[s->a].team!=1))return 0;
 for(i=0;i<s->total;i++){
  if(s->team_count>2&&((i<s->a?s->pick[i].team!=0:s->pick[i].team==0)||(i&&s->pick[i].team<s->pick[i-1].team)))return 0;
  if(s->pick[i].team<0||s->pick[i].team>=(s->team_count>2?s->team_count:s->mode==2?s->total:2))return 0;
  seen|=1u<<s->pick[i].team;
  if(s->pick[i].chara<0||s->pick[i].chara>=1024||s->pick[i].costume<0||s->pick[i].costume>7||s->pick[i].team!=MS_Side(s,i)||s->pick[i].pad < -1||s->pick[i].pad>3)return 0;
  for(j=0;j<i;j++)if(s->pick[i].pad>=0&&s->pick[i].pad==s->pick[j].pad)return 0;
 }
 if(s->team_count>2&&seen!=((1u<<s->team_count)-1u))return 0;
 return 1;
}

static int MS_TournamentValid(const MsView *s){
 int i,j;if(!s||s->mode!=4||s->total<1||s->total>5||s->a!=s->total)return 0;
 for(i=0;i<s->total;i++){
  const MsPick*p=&s->pick[i];if(p->chara<0||p->chara>=1024||p->costume<0||p->costume>7||p->team!=0||p->pad< -1||p->pad>3)return 0;
  for(j=0;j<i;j++)if(p->pad>=0&&s->pick[j].pad==p->pad)return 0;
 }return 1;
}
static int MS_Move(int cursor,int delta,int count){if(count<1)return 0;return (cursor+delta%count+count)%count;}
# 5 "port/include/mod_scenarios.h" 2



typedef struct ScRoute {int family,rank,player,achievement;const char *name[2],*brief[2];} ScRoute;
static const ScRoute scRoutes[22]={
 {0,0,-1,2,{"Protect the androids","Protege a los androides"},{"Cell hunts Androids 17 and 18 while you seek an opening. Three sides share one battlefield. Defeat Cell while both Android 17 and Android 18 are still alive.","Cell acecha a los androides 17 y 18 mientras buscas una oportunidad. Tres bandos comparten el campo de batalla. Derrota a Cell con los androides 17 y 18 todav\303\255a con vida."}},
 {0,1,100,3,{"Android 16","Androide 16"},{"Cell has unleashed a terrifying power. Android 16 stands with 17 and 18 against him. Defeat this fearsome enemy, even if he manages to absorb your friends.","Cell ha desatado un poder aterrador. El androide 16 une fuerzas con 17 y 18 para enfrentarlo. Vence a este enemigo, aunque consiga absorber a tus amigos."}},
 {0,2,23,4,{"Piccolo (End)","Piccoro (Fin)"},{"Piccolo stands between Cell and his perfect form. Use his strength and cunning to win, even if Cell fulfills his ambition.","Piccoro se interpone entre Cell y su forma perfecta. Usa su fuerza y su astucia para vencer, aunque Cell cumpla su ambici\303\263n."}},
 {0,3,33,5,{"A perfect opponent","Un rival perfecto"},{"Vegeta wants a worthy opponent. Let Cell absorb 17 and 18, then prove that even perfection is no match for Super Vegeta.","Vegeta quiere un rival a su altura. Deja que Cell absorba a 17 y 18 y demuestra que ni la perfecci\303\263n puede con Super Vegeta."}},
 {1,1,-1,6,{"Android Assault","Asalto androide"},{"Three androids, one mission: destroy you. Choose your fighter and defeat Android 13, even if he claims the power of his companions.","Tres androides, una misi\303\263n: destruirte. Elige a tu luchador y derrota al androide 13, incluso si re\303\272ne el poder de sus compa\303\261eros."}},
 {1,2,2,7,{"Three Super Saiyans","Tres Super Saiyans"},{"Goku, Vegeta and Trunks unite as Super Saiyans. Break through the android assault and defeat 13, whatever form he takes.","Goku, Vegeta y Trunks unen sus fuerzas como Super Saiyans. Abre paso entre los androides y derrota a 13, tome la forma que tome."}},
 {1,3,2,8,{"Alone against Super 13","Solo contra Super 13"},{"This time Goku stands alone. Defeat 14 and 15, let their remains empower 13, then overcome Super Android 13 with your Super Saiyan strength.","Esta vez Goku est\303\241 solo. Derrota a 14 y 15, deja que sus restos fortalezcan a 13 y supera a Super Androide 13 con tu fuerza de Super Saiyan."}},
 {2,1,-1,9,{"Stop Buu's Feast","Det\303\251n el fest\303\255n de Buu"},{"Buu has his eyes on Piccolo and Gotenks. Join them and stop his feast; even if he devours an ally, the battle is not lost.","Buu les ha echado el ojo a Piccoro y Gotenks. \303\232nete a ellos y det\303\251n su fest\303\255n; aunque devore a un aliado, la batalla no est\303\241 perdida."}},
 {2,2,-1,10,{"Nobody on the menu","Nadie en el menu"},{"Not a single bite! Protect Piccolo and Gotenks and defeat Buu before he absorbs anyone. Even a fallen friend is not safe from his hunger.","\302\241Ni un solo bocado! Protege a Piccoro y Gotenks y vence a Buu sin que absorba a nadie. Ni un compa\303\261ero ca\303\255do est\303\241 a salvo de su hambre."}},
 {2,3,21,11,{"Too confident","Demasiada confianza"},{"Gohan trusts his ultimate power a little too much. Let Buu absorb an ally, then defeat him. Be careful: if Buutenks wears you down, you could be next.","Gohan conf\303\255a demasiado en su poder definitivo. Deja que Buu absorba a un aliado y luego derr\303\263talo. Cuidado: si Buutenks te deja sin fuerzas, podr\303\255as ser el siguiente."}},
 {3,1,-1,12,{"Baby's Invasion","La invasi\303\263n de Baby"},{"Goku and Vegeta are exhausted, with no strength left to resist. Once the two Babys take their bodies, stand alone against them and their possessed companions.","Goku y Vegeta est\303\241n debilitados y sin fuerzas para resistir. Cuando los dos Babys se apoderen de sus cuerpos, enfr\303\251ntate en solitario a ellos y a sus compa\303\261eros pose\303\255dos."}},
 {3,2,7,13,{"Goku against Baby","Goku contra Baby"},{"Vegeta is running out of strength, and Baby is waiting for his chance. Once he takes Vegeta's body, unleash Goku's power and free Earth from the invaders.","A Vegeta le quedan pocas fuerzas y Baby espera su oportunidad. Cuando se adue\303\261e de su cuerpo, desata el poder de Goku y libera la Tierra de los invasores."}},
 {3,3,186,14,{"Pan and Uub","Pan y Uub"},{"Grandpa can barely stand, and Baby is closing in. When he takes Goku's body, Pan and Uub must face him and his possessed allies. Bring everyone home!","El abuelo apenas puede mantenerse en pie y Baby se acerca. Cuando tome el cuerpo de Goku, Pan y Uub deber\303\241n enfrentarlo junto a sus aliados pose\303\255dos. \302\241Tr\303\241iganlos de vuelta!"}},
 {4,2,-1,0,{"Seven Shadow Dragons","Los siete dragones"},{"Seven corrupted Dragon Balls, seven fearsome enemies. Face the Shadow Dragons alone and defeat them all. Beware: Omega can claim the power of his fallen brothers.","Siete esferas corrompidas, siete enemigos temibles. Enfrenta solo a los dragones oscuros y derr\303\263talos a todos. Cuidado: Omega puede reclamar el poder de sus hermanos ca\303\255dos."}},
 {4,3,10,1,{"Legend of Super Saiyan 4","Leyenda del Super Saiyan 4"},{"One last battle for the fate of the Dragon Balls. Defeat all seven Shadow Dragons and claim victory as Super Saiyan 4 Goku.","Una \303\272ltima batalla por el destino de las esferas del drag\303\263n. Derrota a los siete dragones oscuros y alcanza la victoria como Goku Super Saiyan 4."}},
 {5,1,-1,15,{"Multiverse Buu","Buu Multiverso"},{"Goku and Vegeta are weakened and drained. Stand beside them against this strange Buu, whose hunger seeks Vegeta first, then Goku. Find a way to win.","Goku y Vegeta est\303\241n debilitados y sin fuerzas. Lucha a su lado contra este extra\303\261o Buu, cuyo apetito busca primero a Vegeta y despu\303\251s a Goku. Encuentra la forma de vencer."}},
 {5,2,7,16,{"The GT answer","La respuesta GT"},{"Buu seeks the strength of the exhausted Goku and Vegeta. Let him absorb them and reach Full Power, then unite the GT warriors as Vegetto. Win without becoming a Super Saiyan.","Buu ans\303\255a la fuerza de Goku y Vegeta, ya agotados. Deja que los absorba y alcance su m\303\241ximo poder; despu\303\251s une a los guerreros GT en Vegetto. Vence sin recurrir al Super Saiyan."}},
 {5,3,21,17,{"Gohan's last stand","La \303\272ltima batalla de Gohan"},{"Goku and Vegeta have little strength left, but Gohan, Gotenks and Piccolo refuse to surrender. Lead them against Multiverse Buu and end his hunger for Saiyan power.","A Goku y Vegeta les quedan pocas fuerzas, pero Gohan, Gotenks y Piccoro no piensan rendirse. Gu\303\255alos contra Buu Multiverso y acaba con su hambre de poder Saiyan."}},
 {6,0,-1,26,{"Demon King's return","El regreso del rey demonio"},{"Defeat Demon King Piccolo and the two sons he summons as he loses health.","Derrota al Rey Demonio Piccoro y a los dos hijos que invoca al perder vida."}},
 {6,1,11,27,{"Goku against the Demon King","Goku contra el rey demonio"},{"Defeat the Demon King, Tambourine and Drum as Kid Goku.","Vence al rey demonio, Tambourine y Drum con Goku ni\303\261o."}},
 {6,2,189,28,{"Mutaito's challenge","El desaf\303\255o de Mutaito"},{"Defeat the Demon King and his sons as Mutaito. Mafuba is available as his ultimate.","Vence al rey demonio y a sus hijos con Mutaito. Puedes usar Mafuba como ataque definitivo."}},
 {6,3,66,29,{"Roshi against the Demon King","Roshi contra el rey demonio"},{"Defeat the Demon King and his sons as Master Roshi.","Vence al rey demonio y a sus hijos con el Maestro Roshi."}}
};
static const char *scFamilies[2][7]={{"Prevent Perfection","Android Assault","Stop Buu's Feast","Baby's Invasion","Seven Shadow Dragons","Multiverse Buu","Demon King Piccolo"},{"Impide la perfecci\303\263n","Asalto androide","Det\303\251n el fest\303\255n de Buu","La invasi\303\263n de Baby","Los siete dragones","Buu Multiverso","Rey Demonio Piccoro"}};
static int SC_First(int family){int i;for(i=0;i<22;i++)if(scRoutes[i].family==family)return i;return 0;}
static int SC_DefaultStage(int route){static const int stages[7]={11,14,1,29,29,1,17};return route>=0&&route<22?stages[scRoutes[route].family]:-1;}
static int SC_Count(int family){int i,n=0;for(i=0;i<22;i++)if(scRoutes[i].family==family)n++;return n;}
static void SC_Add(MsView*v,int id,int costume,int team){MsPick*p=&v->pick[v->total++];MsPick empty={0};*p=empty;p->chara=id;p->costume=costume;p->team=team;p->pad=-1;}
static int SC_BuildDraft(MsView*v,int route,int variant,unsigned*weak){
 int i,slot,player;unsigned weakSlots=0;const ScRoute*r;if(route<0||route>=22||!v)return 0;r=&scRoutes[route];
 v->team_count=2;v->mode=1;v->phase=1;v->total=0;v->slot=0;v->error=0;player=r->player;
 if(route==16&&variant%2)player=122;
 if(route==14){static const int g[]={10,200,233};player=g[variant%3];}
 SC_Add(v,player,(player==7 || (r->family==6 && player==11))?2:0,0);v->pick[0].pad=0;
 switch(r->family){
 case 0:if(route==1){SC_Add(v,101,0,0);SC_Add(v,102,1,0);}else v->team_count=3;break;
 case 1:if(route==5){SC_Add(v,33,0,0);SC_Add(v,43,0,0);}break;
 case 2:SC_Add(v,48,0,0);SC_Add(v,23,0,0);break;
 case 3:
  if(route==10){weakSlots|=1u<<v->total;SC_Add(v,122,0,0);weakSlots|=1u<<v->total;SC_Add(v,7,2,0);}
  if(route==11){weakSlots|=1u<<v->total;SC_Add(v,122,0,0);}
  if(route==12){SC_Add(v,64,0,0);weakSlots|=1u<<v->total;SC_Add(v,7,2,0);}break;
 case 5:
  if(route==16)SC_Add(v,player==7?122:7,player==7?0:2,0);
  if(route==17){SC_Add(v,48,0,0);SC_Add(v,23,0,0);}
  weakSlots|=1u<<v->total;SC_Add(v,3,0,0);weakSlots|=1u<<v->total;SC_Add(v,34,0,0);break;
 }
 v->a=v->total;
 switch(r->family){
 case 0:SC_Add(v,105,0,1);if(route!=1){SC_Add(v,101,0,2);SC_Add(v,102,1,2);}break;
 case 1:SC_Add(v,129,0,1);SC_Add(v,252,0,1);SC_Add(v,253,0,1);break;
 case 2:SC_Add(v,114,0,1);break;
 case 3:SC_Add(v,255,0,1);if(route==10)SC_Add(v,255,0,1);SC_Add(v,72,2,1);SC_Add(v,81,2,1);SC_Add(v,74,0,1); break;
 case 4:{static const int dragons[]={146,261,76,145,275,213,276};for(i=0;i<7;i++)SC_Add(v,dragons[i],0,1);}break;
 case 5:SC_Add(v,291,0,1);break;
 case 6:SC_Add(v,155,0,1);SC_Add(v,154,0,1);SC_Add(v,279,0,1);break;
 }
 if(weak)*weak=weakSlots;
 v->slot=player<0?0:-1;return player<0?1:2;
}




void Port_ScenarioChoose(int,int),Port_ScenarioClear(void),Port_ScenarioRoundReset(void);
int Port_ScenarioActive(void),Port_ScenarioStage(void),Port_ScenarioBgm(void),Port_ScenarioDraft(MsView*),Port_ScenarioWeak(int);
int Port_ScenarioFormAllowed(int,int),Port_ScenarioFusionAllowed(int,int),Port_ScenarioAbsorbAllowed(int,int);
void Port_ScenarioConsumed(int,int),Port_ScenarioObserve(int,int),Port_ScenarioSetFinalHp(const int*,int);
int Port_ScenarioCpuScope(int);
int Port_ScenarioCpuFormGoal(int,int,int);
int Port_ScenarioIndependentTeams(void),Port_ScenarioObjectiveEnd(const int*,int),Port_ScenarioBossBuff(int),Port_ScenarioHealthMax(int,int);
unsigned Port_ScenarioResult(int,int,int,const int*,int,int);
# 4 "port/include/mod_eggs_native.inc" 2
extern int Port_NetActive(void),BattleReplay_IsActive(void),Port_Setting(const char*,int),Port_TargetHuman(int),Port_Team(int),BtlChar_GetCount(void),Port_FusionConsumedActor(int);
extern BtlActJChr *BtlChar_Get(int);
extern void Port_EggConsumeActor(int,int);
extern void Port_EggMergeDragonBonus(int,int);
extern void Port_EggDragonAbsorbBegin(int,int);
typedef struct EggPlan {int source,target,cost,count,actor[16],identity[16];} EggPlan;
static EggPlan sEggPlan[16];
static int eg_on(BtlActJChr*c){if(Port_ScenarioActive())return !Port_NetActive()&&!BattleReplay_IsActive();return !Port_NetActive()&&!BattleReplay_IsActive()&&Port_Setting("easter_eggs",0)&&(Port_TargetHuman(c->player)||Port_Setting("easter_eggs_cpu",0));}
static int eg_matches(const EggRule*r,int id){int k;
 if(r->absorber==255&&r->result==140&&(id==240||id==236))return 1;
 if(r->absorber==291){switch(id){case 29:case 30:case 31:case 32:case 33:case 34:case 35:case 36:case 38:case 122:case 170:case 237:case 202:case 240:case 236:case 244:return 1;default:return 0;}}
 if(r->absorber==292){switch(id){case 0:case 1:case 2:case 3:case 4:case 5:case 6:case 7:case 8:case 9:case 10:case 11:case 161:case 169:case 180:case 200:case 231:case 232:case 233:return 1;default:return 0;}}
 if(r->absorber==255&&r->result==272&&id==233)return 1;if(r->result==274&&r->targets[0]==91&&(id==95||id==96))return 1;for(k=0;k<4;k++)if(r->targets[k]!=255&&r->targets[k]==id)return 1;return 0;}
static int eg_pick(BtlActJChr*c,const EggRule*r,int exact){
 int i,best=-1,bestEnemy=-1,bestHp=0x7fffffff;
 for(i=0;i<BtlChar_GetCount()&&i<16;i++){
  BtlActJChr*t=BtlChar_Get(i);BtlActJGauge*g;int id,hp,enemy;
  if(!t||i==c->player||Port_FusionConsumedActor(i)||!Port_ScenarioAbsorbAllowed(c->player,i))continue;g=BtlMember_GetActiveGauge(t);if(!g)continue;hp=g->health;id=BtlMember_GetActive(t)->chara;
  if(exact>=0?id!=exact:!eg_matches(r,id))continue;


  if((r->flags&0x02)&&hp>0)continue;
  enemy=Port_Team(i)!=Port_Team(c->player);if(best<0||enemy>bestEnemy||(enemy==bestEnemy&&hp<bestHp)){best=i;bestEnemy=enemy;bestHp=hp;}
 }return best;
}
static void eg_add(EggPlan*p,int who){BtlActJChr*t;int j;if(who<0||p->count>=16)return;for(j=0;j<p->count;j++)if(p->actor[j]==who)return;t=BtlChar_Get(who);p->actor[p->count]=who;p->identity[p->count++]=BtlMember_GetActive(t)->chara;}
static int eg_price(BtlActJChr*c,int target,int normal,EggPlan*out){
 EggPlan p;int i,j,groups=0,required=0,cost=0;const EggGate*gate;memset(&p,0,sizeof(p));p.source=BtlMember_GetActive(c)->chara;p.target=target;p.cost=normal;
 if(!eg_on(c)){if(out)*out=p;return normal;}Port_EggsSetEnabled(1);gate=Port_EggsGate(p.source,target);
 if(gate){for(i=0;i<BtlChar_GetCount()&&i<16;i++){BtlActJChr*t=BtlChar_Get(i);int id;if(!t||i==c->player||Port_FusionConsumedActor(i))continue;id=BtlMember_GetActive(t)->chara;for(j=0;j<8;j++)if(gate->others[j]!=255&&gate->others[j]==id){eg_add(&p,i);break;}}for(i=0;i<p.count;i++){int hp=BtlMember_GetActiveGauge(BtlChar_Get(p.actor[i]))->health;if(hp>0)cost+=hp/100000;}if(cost>21474)return -1;p.cost=(cost<1?1:cost)*100000;if(out)*out=p;return p.cost;}
 for(i=0;i<Port_EggsRuleCount();i++){
  const EggRule*r=Port_EggsRuleAt(i);if(r->absorber!=p.source||r->trigger!=target)continue;required++;groups++;
  if((r->flags&0x08)&&r->result!=274){for(j=0;j<4;j++)if(r->targets[j]!=255){int a=eg_pick(c,r,r->targets[j]);if(a<0)return -1;eg_add(&p,a);}}
  else {int a=eg_pick(c,r,-1);if(a<0){if(target==274||p.source==291||p.source==292)return -1;groups--;continue;}eg_add(&p,a);}
 }
 if(required&&!groups&&Port_ScenarioActive())return -1;
 if(required&&groups){for(i=0;i<p.count;i++)cost+=Port_EggsCost(BtlMember_GetActiveGauge(BtlChar_Get(p.actor[i]))->health);if(cost>21474)return -1;p.cost=cost*100000;}
 if(out)*out=p;return p.cost;
}
static int eg_queue(BtlActJChr*c,int target,int normal){EggPlan p;int cost=eg_price(c,target,normal,&p);if(cost<0||!BtlMember_HasBlast(c,cost))return -1;if(c->player>=0&&c->player<16)sEggPlan[c->player]=p;return cost;}
int Port_EggTransformPay(void*actor,int cost){
 BtlActJChr*c=actor;EggPlan*p;int i;if(!c||c->player<0||c->player>=16)return cost;p=&sEggPlan[c->player];
 if(!p->count||!eg_on(c)||p->source!=BtlMember_GetActive(c)->chara||p->target!=c->form.chara||p->cost!=cost){p->count=0;return cost;}

 for(i=0;i<p->count;i++){BtlActJChr*t=BtlChar_Get(p->actor[i]);if(!t||Port_FusionConsumedActor(p->actor[i])||BtlMember_GetActive(t)->chara!=p->identity[i]){p->count=0;return cost;}}


 if(p->source==146&&p->target==147){for(i=0;i<p->count;i++)Port_EggMergeDragonBonus(c->player,p->actor[i]);Port_EggDragonAbsorbBegin(c->player,p->count);}
 for(i=0;i<p->count;i++){Port_EggConsumeActor(c->player,p->actor[i]);Port_ScenarioConsumed(c->player,p->actor[i]);}
 fprintf((__acrt_iob_func(2)),"bt3: easter egg actor%d %d->%d consumed%d cost%d stocks\n",c->player,p->source,p->target,p->count,cost/100000);p->count=0;return cost;
}
# 251 "/tmp/bt3-af-1213-gt/src/battle/btl_act_j.c" 2



# 1 "port/include/mod_irreversible_forms.inc" 1

extern int Port_CpuFormTier(int,int*,int*);
extern long long Port_CharaPowerValue(int,int);
static int Port_IrreversibleFormDrop(BtlActJChr*c,int target){
 BtlActJMember*m=BtlMember_GetActive(c);int family,tier,otherFamily,otherTier,costume;
 long long currentPower,targetPower;
 Port_CpuFormTier(m->chara,&family,&tier);
 if(family!=41&&family!=42&&family!=43&&family!=291)return 0;
 if(target<0||target==255||target==m->chara)return 0;
 Port_CpuFormTier(target,&otherFamily,&otherTier);
 if(otherFamily==family&&otherTier>=0&&otherTier<tier)return 1;
 costume=Port_Beta8TransformCostume(m->chara,m->costume,target);
 currentPower=Port_CharaPowerValue(m->chara,m->costume);targetPower=Port_CharaPowerValue(target,costume);
 return currentPower>0&&targetPower>0&&targetPower<currentPower;
}
# 255 "/tmp/bt3-af-1213-gt/src/battle/btl_act_j.c" 2




static void *quietDrop17[12];
int UiConsumeDrop17(int i,void*c){
 if((unsigned)i>=12||quietDrop17[i]!=c)return 0;
 quietDrop17[i]=0;return 1;
}
static int tryCollapse17(BtlActJChr*,int,int,int,int);
static int Port_ExhaustionCollapseQueued(BtlActJChr *chr, s32 index);






static s32 Port_FusionPartnerToken(s32 source, s32 token) {
    if (Port_IsBeta25()) return token;
    if ((source >= 451 && source <= 461) || (source >= 482 && source <= 485) || source == 552 || source == 553 ||
        source == 562 || source == 563 || source == 565 || source == 566 || source == 578 || source == 579)
        return -1;
    if (source >= 330 && source <= 450 && token >= 165 && token <= 252) return token + 165;
    return token;
}

s32 BtlAct_CanTransform(BtlActJChr *chr, u32 index, s32 needBlast, s32 needAllowed) {

    {extern int Port_DummyActor(int);if(Port_DummyActor(chr->player))return 0;}


    {extern int Port_MatchTransformsAllowed(int);if(!Port_MatchTransformsAllowed(chr->player))return 0;}



    extern int Port_StoryFormGranted(int,int);

    s32 chara;
    s32 cost;
    s32 kind;

    if (index >= 4) {

        extern int Port_Beta8ExtraFormField(int,int,int,int);
        if(({ __auto_type __r2l29 = (index); __auto_type __r2l30 = (BtlMember_GetActive(chr)->costume); __auto_type __r2l31 = (BtlMember_GetActive(chr)->chara); Port_Beta8ExtraFormField(__r2l31, __r2l30, __r2l29, 0); })<0)return 0;



    }

    if(needAllowed&&!Port_CpuFormAllowed(chr,index))return 0;

    if (needAllowed && chr->form.allowed == 0

        && !Port_CpuTransformOverride(chr)

    ) {
        return 0;
    }
    if (BtlMember_HasAbility(chr, 0x5E)

        && !({ __auto_type __r2l32 = (BtlParam_GetSlotId(chr,index)); __auto_type __r2l33 = (chr->player); Port_StoryFormGranted(__r2l33, __r2l32); })

    ) {
        return 0;
    }
    if (BtlChar_TestFlag(chr, 0xAF)) {
        return 0;
    }
    if (BtlChar_TestMemberUnk70(chr)) {
        return 0;
    }
    chara = BtlParam_GetSlotId(chr, index);

    chara = ({ __auto_type __r2l34 = (chara); __auto_type __r2l35 = ((int)index); __auto_type __r2l36 = (BtlMember_GetActive(chr)->costume); __auto_type __r2l37 = (BtlMember_GetActive(chr)->chara); Port_Beta8FormSlotTargetForCostume(__r2l37, __r2l36, __r2l35, __r2l34); });
    if (!({ __auto_type __r2l38 = (chara); __auto_type __r2l39 = (BtlMember_GetActive(chr)->costume); __auto_type __r2l40 = (BtlMember_GetActive(chr)->chara); Port_IsFormAllowed(__r2l40, __r2l39, __r2l38); })) {
        return 0;
    }
    if (needAllowed && Port_IsFormExhausted(chara)) {
        return 0;
    }

    cost = BtlParam_GetSlotCost(chr, index);
    kind = BtlParam_GetSlotA4(chr, index);

    if(!Port_ScenarioFormAllowed(chr->player,chara))return 0;
    cost=eg_price(chr,chara,cost,0);if(cost<0)return 0;

    if (chara == 0xFF

        && !(BtlMember_GetActive(chr)->chara == 285 && index == 0)

    ) {
        return 0;
    }

    {
    if (!Port_StoryFormGranted(chr->player,chara)&&!BattleSide_IsCharaUsable(chr->player,chara)) return 0;}





    if (kind == 3 && !BtlStage_HasMoon()

        && !Port_StoryFormGranted(chr->player,chara)

    ) {
        return 0;
    }
    if (needBlast && !BtlMember_HasBlast(chr, cost)) {
        return 0;
    }

    {


        s32 costume = ({ __auto_type __r2l41 = (chara); __auto_type __r2l42 = (BtlMember_GetActive(chr)->costume); __auto_type __r2l43 = (BtlMember_GetActive(chr)->chara); Port_Beta8TransformCostume(__r2l43, __r2l42, __r2l41); });
        s32 variant = BtlMember_GetActiveGauge(chr)->variant;

        if (BtlParam_TestUnkADBit(chr, index)) {
            variant = 0;
        }
        if (!Port_ModelUsable(chara, costume, variant)) {
            if (chara >= 0 && chara < 256 && !sNoModelLogged[chara]) {
                sNoModelLogged[chara] = 1;
                Port_FusionLog("transform: character %d costume %d variant %d has no model the port can bind\n", chara, costume, variant);
            }
            return 0;
        }
    }

    return 1;
}






s32 Port_CpuCheckFusionInput(BtlActJChr *chr) { return Port_CpuTryFusion(chr); }
s32 Port_CpuCheckTransformInput(BtlActJChr *chr) {
    int slot=Port_CpuTransformSlot(chr);
    if(slot>=0){int result=BtlAct_QueueTransform(chr,slot);Port_CpuTacticsQueued(chr,slot,result);if(result){extern int Port_WasActorExhausted(int),Port_CpuTransformRetry(int);if(Port_WasActorExhausted(chr->player)||Port_CpuTransformRetry(chr->player))({ __auto_type __r2l44 = (BtlAct_GetQueued(chr)); __auto_type __r2l45 = (chr); BtlAct_Request(__r2l45, __r2l44); });}return result;}
    return 0;
}

s32 BtlAct_CheckTransformInput(BtlActJChr *chr) {
    s32 index = -1;
    s32 def = BtlParam_GetUnkAC(chr);

    if (BtlInput_TestAction(chr, 0x63, 1)) {
        index = def;
    }
    if (BtlInput_TestAction(chr, 0x64, 1)) {
        index = 0;
    }
    if (BtlInput_TestAction(chr, 0x65, 1)) {
        index = 1;
    }
    if (BtlInput_TestAction(chr, 0x66, 1)) {
        index = 2;
    }
    if (BtlInput_TestAction(chr, 0x67, 1)) {
        index = 3;
    }

    {



        extern int Port_ThirdTransformDue(int frame);
        extern void Port_ThirdTransformTaken(int frame, int index, int chara);
        extern s32 BtlChar_FrameMod(s32 n);
        s32 frame = BtlChar_FrameMod(0x7FFFFFFF);
        s32 i;

        if (chr->player >= 2 && Port_ThirdTransformDue(frame)) {
            for (i = -1; i < 4; i++) {
                s32 n = i < 0 ? def : i;
                if (n >= 0 && BtlAct_CanTransform(chr, n, 0, 0)) {
                    ({ __auto_type __r2l46 = (BtlParam_GetSlotId(chr, n)); __auto_type __r2l47 = (n); __auto_type __r2l48 = (frame); Port_ThirdTransformTaken(__r2l48, __r2l47, __r2l46); });
                    return BtlAct_QueueTransform(chr, n);
                }
            }
        }
    }

    if (index < 0) {

        int slot=Port_CpuTransformSlot(chr);
        if(slot>=0){int result=BtlAct_QueueTransform(chr,slot);Port_CpuTacticsQueued(chr,slot,result);if(result){extern int Port_WasActorExhausted(int),Port_CpuTransformRetry(int);if(Port_WasActorExhausted(chr->player)||Port_CpuTransformRetry(chr->player))({ __auto_type __r2l49 = (BtlAct_GetQueued(chr)); __auto_type __r2l50 = (chr); BtlAct_Request(__r2l50, __r2l49); });}return result;}

        return 0;
    }
    if (BtlParam_CountSlots(chr) == 1 && def >= 0) {
        index = def;
    }
    if (({ __auto_type __r2l51 = (!BtlChar_TestFlag(chr, 0x10F)); __auto_type __r2l52 = (index); __auto_type __r2l53 = (chr); BtlAct_CanTransform(__r2l53, __r2l52, 1, __r2l51); })) {
        return BtlAct_QueueTransform(chr, index);
    }

    {
        s32 curC = BtlMember_GetActive(chr)->chara;
        s32 tgtC = ({ __auto_type __r2l54 = (BtlParam_GetSlotId(chr, index)); __auto_type __r2l55 = ((int)index); __auto_type __r2l56 = (BtlMember_GetActive(chr)->costume); __auto_type __r2l57 = (curC); Port_Beta8FormSlotTargetForCostume(__r2l57, __r2l56, __r2l55, __r2l54); });
        extern int Port_IsFormExhausted(int);
        extern int Port_IsFormAllowed(int, int, int);
        ({ __auto_type __r2l181 = (BtlParam_GetSlotCost(chr, index)); __auto_type __r2l182 = (BtlMember_GetActiveGauge(chr) ? ({ __auto_type __r2l61 = (BtlMember_GetActiveGauge(chr)); ct_read(__r2l61, 20); }) : -1); __auto_type __r2l183 = (Port_IsFormExhausted(tgtC)); __auto_type __r2l184 = (({ __auto_type __r2l58 = (tgtC); __auto_type __r2l59 = (BtlMember_GetActive(chr)->costume); __auto_type __r2l60 = (curC); Port_IsFormAllowed(__r2l60, __r2l59, __r2l58); })); __auto_type __r2l185 = (tgtC); __auto_type __r2l186 = (index); __auto_type __r2l187 = (curC); __auto_type __r2l188 = (chr->player); __auto_type __r2l189 = ("TRANSFORM-DENIED actor=%d from=%d slot=%d target=%d allowed=%d exhausted=%d blast=%d cost=%d"); battle_log(__r2l189, __r2l188, __r2l187, __r2l186, __r2l185, __r2l184, __r2l183, __r2l182, __r2l181); });
    }

    return 0;
}


s32 BtlAct_QueueTransform(BtlActJChr *chr, s32 index) {

    {extern int Port_DummyActor(int);if(Port_DummyActor(chr->player))return 0;}


    {extern int Port_FormPresentationOwner(void);int owner=Port_FormPresentationOwner();if(owner>=0&&owner!=chr->player)return 0;}

    s32 chara = BtlParam_GetSlotId(chr, index);
    s32 cost = BtlParam_GetSlotCost(chr, index);
    s32 seq = BtlParam_GetSlotA0(chr, index);
    s32 kind = BtlParam_GetSlotA4(chr, index);
    s32 unk24 = BtlParam_GetSlotA8(chr, index);
    s32 action;


    chara = ({ __auto_type __r2l62 = (chara); __auto_type __r2l63 = ((int)index); __auto_type __r2l64 = (BtlMember_GetActive(chr)->costume); __auto_type __r2l65 = (BtlMember_GetActive(chr)->chara); Port_Beta8FormSlotTargetForCostume(__r2l65, __r2l64, __r2l63, __r2l62); });
    if (!({ __auto_type __r2l66 = (chara); __auto_type __r2l67 = (BtlMember_GetActive(chr)->costume); __auto_type __r2l68 = (BtlMember_GetActive(chr)->chara); Port_IsFormAllowed(__r2l68, __r2l67, __r2l66); })) {
        return 0;
    }


    if(!Port_ExhaustionCollapseQueued(chr,index)&&Port_IrreversibleFormDrop(chr,chara))return 0;
    cost=eg_queue(chr,chara,cost);if(cost<0)return 0;

    chr->form.index = index;
    if((unsigned)chr->player<12)quietDrop17[chr->player]=0;
    chr->form.chara = chara; {extern void UiClear17(int);UiClear17(chr->player);}

    ({ __auto_type __r2l69 = (cost); __auto_type __r2l70 = (index); __auto_type __r2l71 = (chara); __auto_type __r2l72 = (BtlMember_GetActive(chr)->chara); __auto_type __r2l73 = (chr->player); __auto_type __r2l74 = ("TRANSFORM-OK actor=%d from=%d to=%d slot=%d cost=%d"); battle_log(__r2l74, __r2l73, __r2l72, __r2l71, __r2l70, __r2l69); });
    chr->form.costume = ({ __auto_type __r2l75 = (chara); __auto_type __r2l76 = (BtlMember_GetActive(chr)->costume); __auto_type __r2l77 = (BtlMember_GetActive(chr)->chara); Port_Beta8TransformCostume(__r2l77, __r2l76, __r2l75); });



    chr->form.cost = cost;
    chr->form.partner = -1;
    chr->form.kind = kind;
    chr->form.unk24 = unk24;
    chr->form.unk28 = 0;
    chr->form.variant = BtlMember_GetActiveGauge(chr)->variant;
    chr->form.animChara = chara;
    chr->form.unk1C = chara;
    chr->form.voiceChara = chara;
    if (BtlMember_GetActive(chr)->chara == 0x6A) {
        chr->form.unk28 = 2;
    }
    if (BtlParam_TestUnkADBit(chr, index)) {
        chr->form.variant = 0;
    }
    switch (seq) {
        case 1:
            action = 0xED;
            break;
        case 2:
            action = 0xEE;
            break;
        case 3:
            action = 0xEF;
            break;
        case 4:
            action = 0xF0;
            break;
        case 0:
            action = 0xEC;
            break;
        default:
            action = 0xEC;
            break;
    }
    BtlAct_SetQueue(chr, 0, action);
    return 1;
}







static int gtSide(int id){return id==81||id==243?3:id==74||id==193?2:0;}
static int gtPair(BtlActJChr *c,int m){
 int x=gtSide(BtlMember_GetActive(c)->chara),y=gtSide(BtlMember_Get(c,m)->chara);
 int u=BtlMember_GetActive(c)->costume,v=BtlMember_Get(c,m)->costume;
 if(!x||!y||x==y)return 0;
 /* The two GT actors must be in the same phase, including their MV outfits. */
 if((BtlMember_GetActive(c)->chara==193||BtlMember_GetActive(c)->chara==243)!=
    (BtlMember_Get(c,m)->chara==193||BtlMember_Get(c,m)->chara==243))return -1;
 if(!u&&!v)return 658;
 if(u==x&&v==y)return 486;
 return (u==0||v==0||u==x||v==y)?-1:0;
}
static int afMate(BtlActJChr *chr,int index){
 int id=BtlMember_GetActive(chr)->chara;
 if(id<641||id>652||index>1)return -1;
 int base=id<=646?647:641;
 for(int k=0;k<6;k++){
  int m=BtlMember_FindPresentIndex(chr,base+k);
  if(m>=0&&BtlMember_GetGauge(chr,m)->health>0&&!BtlMember_GetGauge(chr,m)->unk30)return m;
 }
 return -1;
}

s32 BtlAct_CanFuse(BtlActJChr *chr, s32 index, s32 needBlast, s32 needAllowed, s32 *partner) {

    {extern int Port_DummyActor(int);if(Port_DummyActor(chr->player))return 0;}

    s32 chara;
    s32 cost;
    s32 member;
    s32 i;



    Port_TeamFillFusion(chr);
    { extern int Port_Setting(const char*,int);extern int Port_FusionClockActive(int);if(Port_FusionClockActive(chr->player)||!Port_Setting("fusion_enabled",1))return 0; }

    if (needAllowed && chr->form.allowed == 0) {
        return 0;
    }
    if (BtlMember_HasAbility(chr, 0x5E)) {
        return 0;
    }
    if (BtlChar_TestFlag(chr, 0xAF)) {
        return 0;
    }
    if (BtlChar_TestMemberUnk70(chr)) {
        return 0;
    }
    chara = BtlParam_GetUnkB4(chr, index);

    if(!Port_ScenarioFusionAllowed(chr->player,chara))return 0;

    cost = BtlParam_GetCostAE(chr, index);
    if (chara == 0xFF) {
        return 0;
    }
    if (needBlast && !BtlMember_HasBlast(chr, cost)) {
        return 0;
    }
    member = -1;
    i = 0;
    while (i < 4) {

        s32 tok = ({ __auto_type __r2l190 = (({ __auto_type __r2l78 = (i++); __auto_type __r2l79 = (index); __auto_type __r2l80 = (chr); BtlParam_GetUnkBA(__r2l80, __r2l79, __r2l78); })); __auto_type __r2l191 = (BtlMember_GetActive(chr)->chara); Port_FusionPartnerToken(__r2l191, __r2l190); });
        if(BtlMember_GetActive(chr)->chara>=641&&BtlMember_GetActive(chr)->chara<=652){member=afMate(chr,index);break;}
        member = (tok >= 0) ? BtlMember_FindPresentIndex(chr, tok) : -1;
        if(member>=0&&gtPair(chr,member)<0)member=-1;



        if (member >= 0) {
            break;
        }
    }


    if(member<0&&BtlMember_GetActive(chr)->chara>=641&&BtlMember_GetActive(chr)->chara<=652)return 0;
    for (i = 0; member < 0 && i < 4; i++) {
        extern int Port_Beta8FusionPartnerAlias(int);
        s32 tok = ({ __auto_type __r2l81 = (BtlParam_GetUnkBA(chr, index, i)); __auto_type __r2l82 = (BtlMember_GetActive(chr)->chara); Port_FusionPartnerToken(__r2l82, __r2l81); });
        s32 alias = (tok >= 0) ? Port_Beta8FusionPartnerAlias(tok) : -1;
        if (alias >= 0) member = BtlMember_FindPresentIndex(chr, alias);
    }
    if (member < 0) {
        s32 activeIdx = BtlMember_GetActiveIndex(chr);
        s32 srcChara = BtlMember_GetActive(chr)->chara;
        s32 srcCost = BtlMember_GetActive(chr)->costume;
        for (i = 0; i < 5; i++) {
            BtlActJMember * __ptr32 __uptr tm = BtlMember_Get(chr, i);
            if (i != activeIdx && tm && tm->chara >= 0 && Port_Beta8FusionPartnerMatches(srcChara, tm->chara) &&
                (!(srcChara >= 451 && srcChara <= 461) || (srcCost == 4 && tm->costume == 4)) &&
                (!((srcChara == 81 || srcChara == 243)) || (srcCost == 3 && tm->costume == 2)) &&
                (!((srcChara == 74 || srcChara == 193)) || (srcCost == 2 && tm->costume == 3)) &&
                !((srcChara == 122 || srcChara == 240 || srcChara == 236 || srcChara == 38) && srcCost == 2) &&
                !((tm->chara == 122 || tm->chara == 240 || tm->chara == 236 || tm->chara == 38) && tm->costume == 2) &&
                !((srcChara == 359 && srcCost >= 2) || (tm->chara == 359 && tm->costume >= 2)) &&
                !(((srcChara == 426 || srcChara == 355 || srcChara == 357) && srcCost >= 4) ||
                  ((tm->chara == 426 || tm->chara == 355 || tm->chara == 357) && tm->costume >= 4))) {
                member = i;
                break;
            }
        }
    }

    if (member < 0) {
        return 0;
    }

    {
        s32 srcChara = BtlMember_GetActive(chr)->chara;
        s32 srcCost = BtlMember_GetActive(chr)->costume;
        s32 prtChara = BtlMember_Get(chr, member)->chara;
        s32 prtCost = BtlMember_Get(chr, member)->costume;
        if(gtPair(chr,member)<0)return 0;
        chara = Port_Beta8FusionResult(srcChara, srcCost, prtChara, prtCost, chara);
    }

    if (!BattleSide_IsCharaUsable(chr->player, chara)) {
        return 0;
    }

    {extern int Port_DanceCooldown(int),Port_FusionPartnerActor(int,int);
     if((BtlParam_GetUnkB1(chr,index)==1||BtlParam_GetUnkB1(chr,index)==2)&&(Port_DanceCooldown(chr->player)||Port_DanceCooldown(Port_FusionPartnerActor(chr->player,member))))return 0;}

    if (BtlMember_GetGauge(chr, member)->unk30 != 0) {
        return 0;
    }
    if (BtlMember_GetGauge(chr, member)->health <= 0) {
        return 0;
    }

    {


        s32 res = ({ __auto_type __r2l83 = (BtlParam_GetUnkB4(chr, index)); __auto_type __r2l84 = (BtlMember_Get(chr, member)->costume); __auto_type __r2l85 = (BtlMember_Get(chr, member)->chara); __auto_type __r2l86 = (BtlMember_GetActive(chr)->costume); __auto_type __r2l87 = (BtlMember_GetActive(chr)->chara); Port_Beta8FusionResult(__r2l87, __r2l86, __r2l85, __r2l84, __r2l83); });
        s32 rcost = ({ __auto_type __r2l88 = (res); __auto_type __r2l89 = (BtlMember_Get(chr, member)->chara); __auto_type __r2l90 = (BtlMember_GetActive(chr)->chara); Port_FusionCostume(__r2l90, __r2l89, __r2l88); });
        if (res == 371 && (BtlMember_GetActive(chr)->costume == 1 || BtlMember_Get(chr, member)->costume == 1)) rcost = 1;
        if (res == 110 && BtlMember_GetActive(chr)->chara >= 451 && BtlMember_GetActive(chr)->chara <= 461 &&
            BtlMember_GetActive(chr)->costume == 4 && BtlMember_Get(chr, member)->costume == 4) rcost = 3;
        if ((res == 486 || res == 487 || res == 488) &&
            (BtlMember_GetActive(chr)->costume >= 5 || BtlMember_Get(chr, member)->costume >= 5 ||
             ((BtlMember_GetActive(chr)->chara == 81 || BtlMember_GetActive(chr)->chara == 243) &&
              BtlMember_GetActive(chr)->costume == 3) ||
             ((BtlMember_GetActive(chr)->chara == 74 || BtlMember_GetActive(chr)->chara == 193) &&
              BtlMember_GetActive(chr)->costume == 2))) rcost = 2;
        if ((res == 48 || res == 49 || res == 50) &&
            (((BtlMember_GetActive(chr)->chara == 46 || BtlMember_GetActive(chr)->chara == 47 || BtlMember_GetActive(chr)->chara == 565) && BtlMember_GetActive(chr)->costume == 2) ||
             ((BtlMember_Get(chr, member)->chara == 46 || BtlMember_Get(chr, member)->chara == 47 || BtlMember_Get(chr, member)->chara == 565) && BtlMember_Get(chr, member)->costume == 2) ||
             ((BtlMember_GetActive(chr)->chara == 44 || BtlMember_GetActive(chr)->chara == 45 || BtlMember_GetActive(chr)->chara == 566) && BtlMember_GetActive(chr)->costume == 3) ||
             ((BtlMember_Get(chr, member)->chara == 44 || BtlMember_Get(chr, member)->chara == 45 || BtlMember_Get(chr, member)->chara == 566) && BtlMember_Get(chr, member)->costume == 3))) rcost = 2;
        s32 rvar = BtlMember_GetActiveGauge(chr)->variant;
        s32 pchara = BtlMember_Get(chr, member)->chara;
        s32 pcost = BtlMember_Get(chr, member)->costume;
        s32 pvar = BtlMember_GetGauge(chr, member)->variant;

        if(res==214){
            s32 source=BtlMember_GetActive(chr)->chara;
            s32 gcost=source==3?BtlMember_GetActive(chr)->costume:pchara==3?pcost:-1;
            if(gcost!=2)return 0;
        }
        if (res == 215 || res == 220 || res == 223) {

            s32 source = BtlMember_GetActive(chr)->chara;
            s32 gcost = (source == 7 || source == 8 || source == 10 || source == 233) ? BtlMember_GetActive(chr)->costume : pcost;
            s32 vcost = (source == 122 || source == 240 || source == 38) ? BtlMember_GetActive(chr)->costume : pcost;

            if ((gcost != 2 && source != 10 && pchara != 10 && source != 233 && pchara != 233) || vcost > 1) {
                return 0;
            }
        }
        if (!Port_ModelUsable(res, rcost, rvar)) {
            if (res >= 0 && res < 256 && !sNoModelLogged[res]) {
                sNoModelLogged[res] = 1;
                Port_FusionLog("fusion: result %d costume %d variant %d has no model the port can bind\n", res, rcost, rvar);
            }
            return 0;
        }
        if (!Port_ModelUsable(pchara, pcost, pvar)) {
            if (pchara >= 0 && pchara < 256 && !sNoModelLogged[pchara]) {
                sNoModelLogged[pchara] = 1;
                Port_FusionLog("fusion: partner %d costume %d has no model the port can bind\n", pchara, pcost);
            }
            return 0;
        }
    }

    if (partner != 0) {
        *partner = member;
    }
    return 1;
}




int Port_FusionReadyMask(BtlActJChr *chr) {
    extern int Port_TargetHuman(int),Port_NetActive(void),BattleReplay_IsActive(void);
    extern s32 BtlChar_FrameMod(s32);
    static struct {void * __ptr32 __uptr who;int chara;int costume;int tick;int mask;} cache[12];
    int p=chr?chr->player:-1,now,i,partner,chara,costume;
    if(p<0||p>=12||Port_NetActive()||BattleReplay_IsActive()||!Port_TargetHuman(p)||!BtlChar_IsFree(chr)||!chr->form.allowed)return 0;
    now=BtlChar_FrameMod(0x7fffffff);chara=BtlMember_GetActive(chr)->chara;costume=BtlMember_GetActive(chr)->costume;
    if(cache[p].who!=chr||cache[p].chara!=chara||cache[p].costume!=costume||now-cache[p].tick<0||now-cache[p].tick>=12){
        cache[p].who=chr;cache[p].chara=chara;cache[p].costume=costume;cache[p].tick=now;cache[p].mask=0;
        for(i=0;i<3;i++)if(BtlAct_CanFuse(chr,i,1,1,&partner))cache[p].mask|=1<<i;
    }
    return cache[p].mask;
}
void Port_FusionStageLog(const char *stage,int p,int action,int tick,int anim,int loaded,int obj,int result,int partner){
    ({ __auto_type __r2l91 = (partner); __auto_type __r2l92 = (result); __auto_type __r2l93 = (obj); __auto_type __r2l94 = (loaded); __auto_type __r2l95 = (anim); __auto_type __r2l96 = (tick); __auto_type __r2l97 = (action); __auto_type __r2l98 = (p); __auto_type __r2l99 = (((void * __ptr64)(stage))); __auto_type __r2l100 = ("fusion-stage: %s player=%d action=%x frame=%d anim=%x loaded=%d object=%d result=%d partner=%d\n"); Port_FusionLog(__r2l100, __r2l99, __r2l98, __r2l97, __r2l96, __r2l95, __r2l94, __r2l93, __r2l92, __r2l91); });
}
void Port_FusionChangeLog(int player,int state,int kind,int id){
    ({ __auto_type __r2l101 = (id); __auto_type __r2l102 = (kind); __auto_type __r2l103 = (state); __auto_type __r2l104 = (player); __auto_type __r2l105 = ("fusion-change: player=%d state=%d kind=%d id=%d\n"); Port_FusionLog(__r2l105, __r2l104, __r2l103, __r2l102, __r2l101); });
}


# 1 "port/include/mod_fusion_consent.inc" 1


extern int Port_TargetHuman(int),Port_FusionPartnerActor(int,int),Port_FusionConsumedActor(int),Port_NetActive(void),BattleReplay_IsActive(void);
extern void BtlAct_Request(BtlActJChr*,int);
extern BtlActJChr*BtlChar_Get(int);extern int BtlChar_GetCount(void),BtlSeq_GetState(void);
typedef struct FusionOffer {int active,partner,slot,member,age,accepted,sourceChara,partnerChara;} FusionOffer;
static FusionOffer sFusionOffer[12];static unsigned sFusionConsentHeld[12],sFusionConsentBlocked[12];
void Port_FusionConsentReset(void){int i;for(i=0;i<12;i++){sFusionOffer[i].active=0;sFusionConsentHeld[i]=sFusionConsentBlocked[i]=0;}}
static int pf_offer_for(int who){int i;for(i=0;i<12;i++)if(sFusionOffer[i].active&&(i==who||sFusionOffer[i].partner==who))return i;return -1;}
int Port_FusionConsentHud(int who){int i=pf_offer_for(who);return i>=0&&i!=who;}
unsigned Port_FusionConsentInput(int who,unsigned raw,unsigned r3){int i,press;if(who<0||who>=12)return raw;
 press=(raw&r3)&&!sFusionConsentHeld[who];sFusionConsentHeld[who]=raw&r3;
 if(Port_NetActive()||BattleReplay_IsActive()||BtlSeq_GetState()!=3)return raw;
 if(sFusionConsentBlocked[who]){if(!(raw&r3))sFusionConsentBlocked[who]=0;return raw&~r3;}
 i=pf_offer_for(who);if(i>=0&&i!=who&&press){sFusionOffer[i].accepted=1;sFusionConsentBlocked[who]=1;return raw&~r3;}
 return raw;
}
extern int BtlChar_IsFrozen(BtlActJChr*),ChrCam_IsCutActive(BtlActJChr*);
static int pf_consent_ready(BtlActJChr*c){int a=BtlAct_GetCurrent(c);return BtlChar_IsFree(c)&&c->form.allowed&&!BtlChar_IsFrozen(c)&&!ChrCam_IsCutActive(c)&&((a>=11&&a<=26)||a==67);}
static int Port_FusionConsentChoice(BtlActJChr*c){int who=c->player;FusionOffer*f;BtlActJChr*p;
 if(who<0||who>=12||Port_NetActive()||BattleReplay_IsActive())return -1;f=&sFusionOffer[who];if(!f->active||!f->accepted)return -1;
 p=BtlChar_Get(f->partner);return p&&pf_consent_ready(c)&&pf_consent_ready(p)?f->slot:-1;
}
static int Port_FusionInvite(BtlActJChr*c,int slot,int member){int who=c->player,target=Port_FusionPartnerActor(who,member),i;FusionOffer*f;BtlActJChr*p;
 if(Port_NetActive()||BattleReplay_IsActive()||!Port_TargetHuman(who)||target<0||!Port_TargetHuman(target))return 0;
 if(who<0||who>=12||target>=12||target==who)return 1;
 i=pf_offer_for(who);if(i==who){f=&sFusionOffer[who];p=BtlChar_Get(target);
  if(f->accepted&&f->partner==target&&f->slot==slot&&p&&pf_consent_ready(c)&&pf_consent_ready(p)){f->active=0;return 0;}
 }if(i>=0||pf_offer_for(target)>=0)return 1;
 p=BtlChar_Get(target);if(!p||Port_FusionConsumedActor(target)||BtlMember_GetActiveGauge(p)->health<=0)return 1;
 f=&sFusionOffer[who];f->active=1;f->partner=target;f->slot=slot;f->member=member;f->age=f->accepted=0;
 f->sourceChara=BtlMember_GetActive(c)->chara;f->partnerChara=BtlMember_GetActive(p)->chara;
 Port_FusionLog("fusion-consent: actor%d offers actor%d slot%d; partner taps R3\n",who,target,slot);return 1;
}
void Port_FusionConsentTick(void){int i,n=BtlChar_GetCount();if(Port_NetActive()||BattleReplay_IsActive()||BtlSeq_GetState()!=3){Port_FusionConsentReset();return;}
 for(i=0;i<12;i++)if(sFusionOffer[i].active){FusionOffer*f=&sFusionOffer[i];BtlActJChr*c=i<n?BtlChar_Get(i):0,*p=f->partner<n?BtlChar_Get(f->partner):0;int member=-1;
  if(++f->age>120||!c||!p||!Port_TargetHuman(i)||!Port_TargetHuman(f->partner)||Port_FusionConsumedActor(i)||Port_FusionConsumedActor(f->partner)||
     BtlMember_GetActiveGauge(c)->health<=0||BtlMember_GetActiveGauge(p)->health<=0||BtlMember_GetActive(c)->chara!=f->sourceChara||BtlMember_GetActive(p)->chara!=f->partnerChara){f->active=0;continue;}


 }
}
# 763 "/tmp/bt3-af-1213-gt/src/battle/btl_act_j.c" 2


s32 BtlAct_CheckFusionInput(BtlActJChr *chr) {

    {extern int Port_DummyActor(int);if(Port_DummyActor(chr->player))return 0;}

    s32 partner;
    s32 index = -1;

    static int sFusionHeld[12];
    static int sFusionDir[12];
    static int sFusionFrames[12];
    s32 p = chr->player;
    if (p < 0 || p >= 12) return 0;



    index=Port_FusionConsentChoice(chr);

    if (BtlInput_TestAction(chr, 0x68, 1)) {
        index = 0;
    }
    if (BtlInput_TestAction(chr, 0x69, 1)) {
        index = 1;
    }
    if (BtlInput_TestAction(chr, 0x6A, 1)) {
        index = 2;
    }





    if (index < 0 && BtlInput_IsHeld(chr, 0x00002000)) {
        s32 dir = -1;

        if (BtlInput_IsHeld(chr, 0x00000080)) {
            dir = 2;
        } else if (BtlInput_IsHeld(chr, 0x00000010)) {
            dir = 1;
        } else if (BtlInput_IsHeld(chr, 0x00000040)) {
            dir = 0;
        }
        if (dir >= 0) {
            if (sFusionDir[p] != dir) {
                sFusionDir[p] = dir;
                sFusionFrames[p] = 0;
                sFusionHeld[p] = 0;
            }
            if (!sFusionHeld[p] && ++sFusionFrames[p] >= 12) {
                sFusionHeld[p] = 1;
                index = dir;
            }
        } else {
            sFusionDir[p] = -1;
            sFusionFrames[p] = 0;
        }
    } else if (!BtlInput_IsHeld(chr, 0x00002000)) {
        sFusionHeld[p] = 0;
        sFusionDir[p] = -1;
        sFusionFrames[p] = 0;
    }

    if (index < 0) {

        if (BtlInput_IsHeld(chr, 0x00002000)) {
            ({ __auto_type __r2l106 = (BtlInput_GetNotHeldFrames(chr, 15)); __auto_type __r2l107 = (BtlInput_GetFramesSincePress(chr, 13)); __auto_type __r2l108 = (BtlInput_IsHeld(chr, 0x00000080)); __auto_type __r2l109 = (BtlInput_IsHeld(chr, 0x00000010)); __auto_type __r2l110 = (BtlInput_IsHeld(chr, 0x00000040)); __auto_type __r2l111 = ("fusion: R3 held, dirs L=%d U=%d R=%d, gp13=%d nh15=%d, idx=-1\n"); Port_FusionLog(__r2l111, __r2l110, __r2l109, __r2l108, __r2l107, __r2l106); });
        }

        return 0;
    }

    {
        s32 chara = BtlParam_GetUnkB4(chr, index);
        s32 cost = BtlParam_GetCostAE(chr, index);
        s32 partner2 = -1;
        s32 can;

        can = ({ __auto_type __r2l112 = (&partner2); __auto_type __r2l113 = (!BtlChar_TestFlag(chr, 0x10F)); __auto_type __r2l114 = (index); __auto_type __r2l115 = (chr); BtlAct_CanFuse(__r2l115, __r2l114, 1, __r2l113, __r2l112); });

        ({ __auto_type __r2l116 = (BtlMember_CountAlive(chr)); __auto_type __r2l117 = (BtlMember_Get(chr, 4)->chara); __auto_type __r2l118 = (BtlMember_Get(chr, 3)->chara); __auto_type __r2l119 = (BtlMember_Get(chr, 2)->chara); __auto_type __r2l120 = (BtlMember_Get(chr, 1)->chara); __auto_type __r2l121 = (BtlMember_Get(chr, 0)->chara); __auto_type __r2l122 = (BtlParam_GetUnkBA(chr, index, 3)); __auto_type __r2l123 = (BtlParam_GetUnkBA(chr, index, 2)); __auto_type __r2l124 = (BtlParam_GetUnkBA(chr, index, 1)); __auto_type __r2l125 = (BtlParam_GetUnkBA(chr, index, 0)); __auto_type __r2l126 = (BtlParam_GetUnkB7(chr, index)); __auto_type __r2l127 = (BtlParam_GetUnkB1(chr, index)); __auto_type __r2l128 = (partner2); __auto_type __r2l129 = (cost); __auto_type __r2l130 = (BtlMember_HasBlast(chr, cost)); __auto_type __r2l131 = (BattleSide_IsCharaUsable(chr->player, chara)); __auto_type __r2l132 = (chara); __auto_type __r2l133 = (BtlChar_TestMemberUnk70(chr)); __auto_type __r2l134 = (BtlChar_TestFlag(chr, 0xAF)); __auto_type __r2l135 = (BtlMember_HasAbility(chr, 0x5E)); __auto_type __r2l136 = (chr->form.allowed); __auto_type __r2l137 = (BtlMember_GetActive(chr)->chara); __auto_type __r2l138 = (can); __auto_type __r2l139 = (index); __auto_type __r2l140 = ("fusion: idx=%d can=%d active=%d allowed=%d a5E=%d af=%d u70=%d res=%d usable=%d blast=%d cost=%d partner=%d seq=%d b7=%d ba=%d,%d,%d,%d mem=%d,%d,%d,%d,%d alive=%d\n"); Port_FusionLog(__r2l140, __r2l139, __r2l138, __r2l137, __r2l136, __r2l135, __r2l134, __r2l133, __r2l132, __r2l131, __r2l130, __r2l129, __r2l128, __r2l127, __r2l126, __r2l125, __r2l124, __r2l123, __r2l122, __r2l121, __r2l120, __r2l119, __r2l118, __r2l117, __r2l116); });
        if (can) {
            return BtlAct_QueueFusion(chr, index, partner2);
        }
    }
    return 0;






}





s32 BtlAct_QueueFusion(BtlActJChr *chr, s32 index, s32 partner) {

    {extern int Port_DummyActor(int);if(Port_DummyActor(chr->player))return 0;}


    {extern int Port_FormPresentationOwner(void);int owner=Port_FormPresentationOwner();if(owner>=0&&owner!=chr->player)return 0;}

    s32 chara = BtlParam_GetUnkB4(chr, index);
    s32 cost = BtlParam_GetCostAE(chr, index);
    s32 seq = BtlParam_GetUnkB1(chr, index);
    s32 unk24 = BtlParam_GetUnkB7(chr, index);
    s32 i;
    s32 action;

    if (partner < 0) {
        i = 0;
        while (i < 4) {

            s32 tok = ({ __auto_type __r2l192 = (({ __auto_type __r2l141 = (i++); __auto_type __r2l142 = (index); __auto_type __r2l143 = (chr); BtlParam_GetUnkBA(__r2l143, __r2l142, __r2l141); })); __auto_type __r2l193 = (BtlMember_GetActive(chr)->chara); Port_FusionPartnerToken(__r2l193, __r2l192); });
            if(BtlMember_GetActive(chr)->chara>=641&&BtlMember_GetActive(chr)->chara<=652){partner=afMate(chr,index);break;}
        partner = (tok >= 0) ? BtlMember_FindPresentIndex(chr, tok) : -1;
        if(partner>=0&&gtPair(chr,partner)<0)partner=-1;



            if (partner >= 0) {
                break;
            }
        }


        if(partner<0&&BtlMember_GetActive(chr)->chara>=641&&BtlMember_GetActive(chr)->chara<=652)return 0;
    for (i = 0; partner < 0 && i < 4; i++) {
            extern int Port_Beta8FusionPartnerAlias(int);
            s32 tok = ({ __auto_type __r2l144 = (BtlParam_GetUnkBA(chr, index, i)); __auto_type __r2l145 = (BtlMember_GetActive(chr)->chara); Port_FusionPartnerToken(__r2l145, __r2l144); });
            s32 alias = (tok >= 0) ? Port_Beta8FusionPartnerAlias(tok) : -1;
            if (alias >= 0) partner = BtlMember_FindPresentIndex(chr, alias);
        }
        if (partner < 0) {
            s32 activeIdx = BtlMember_GetActiveIndex(chr);
            s32 srcChara = BtlMember_GetActive(chr)->chara;
            for (i = 0; i < 5; i++) {
                BtlActJMember * __ptr32 __uptr tm = BtlMember_Get(chr, i);
                if (i != activeIdx && tm && tm->chara >= 0 && Port_Beta8FusionPartnerMatches(srcChara, tm->chara) &&
                    (!(srcChara >= 451 && srcChara <= 461) || (BtlMember_GetActive(chr)->costume == 4 && tm->costume == 4)) &&
                    (!((srcChara == 81 || srcChara == 243)) || (BtlMember_GetActive(chr)->costume == 3 && tm->costume == 2)) &&
                    (!((srcChara == 74 || srcChara == 193)) || (BtlMember_GetActive(chr)->costume == 2 && tm->costume == 3)) &&
                    !((srcChara == 122 || srcChara == 240 || srcChara == 236 || srcChara == 38) && BtlMember_GetActive(chr)->costume == 2) &&
                    !((tm->chara == 122 || tm->chara == 240 || tm->chara == 236 || tm->chara == 38) && tm->costume == 2) &&
                    !((srcChara == 359 && BtlMember_GetActive(chr)->costume >= 2) || (tm->chara == 359 && tm->costume >= 2)) &&
                    !(((srcChara == 426 || srcChara == 355 || srcChara == 357) && BtlMember_GetActive(chr)->costume >= 4) ||
                      ((tm->chara == 426 || tm->chara == 355 || tm->chara == 357) && tm->costume >= 4))) {
                    partner = i;
                    break;
                }
            }
        }

        if (partner < 0) {
            return 0;
        }
    }

    {extern int Port_DanceCooldown(int),Port_FusionPartnerActor(int,int);
     if((seq==1||seq==2)&&(Port_DanceCooldown(chr->player)||Port_DanceCooldown(Port_FusionPartnerActor(chr->player,partner))))return 0;}
    if(gtPair(chr,partner)<0)return 0;
    if(Port_FusionInvite(chr,index,partner))return 0;

    chr->form.index = index;
    chr->form.cost = cost;
    chr->form.kind = 5;
    chr->form.unk24 = unk24;
    if(gtPair(chr,partner)>0)chr->form.unk24=BtlMember_Get(chr,partner)->chara;



    if (!Port_IsBeta25() && ((BtlMember_GetActive(chr)->chara == 202 &&
        (BtlMember_Get(chr, partner)->chara == 10 || BtlMember_Get(chr, partner)->chara == 233)) ||
        BtlMember_Get(chr, partner)->chara >= 330))
        chr->form.unk24 = BtlMember_Get(chr, partner)->chara;

    if((unsigned)chr->player<12)quietDrop17[chr->player]=0;
    chr->form.chara = chara; {extern void UiClear17(int);UiClear17(chr->player);}

    chr->form.costume = ({ __auto_type __r2l146 = (chara); __auto_type __r2l147 = (BtlMember_Get(chr, partner)->chara); __auto_type __r2l148 = (BtlMember_GetActive(chr)->chara); Port_FusionCostume(__r2l148, __r2l147, __r2l146); });


    chara = ({ __auto_type __r2l149 = (chara); __auto_type __r2l150 = (BtlMember_Get(chr, partner)->costume); __auto_type __r2l151 = (BtlMember_Get(chr, partner)->chara); __auto_type __r2l152 = (BtlMember_GetActive(chr)->costume); __auto_type __r2l153 = (BtlMember_GetActive(chr)->chara); Port_Beta8FusionResult(__r2l153, __r2l152, __r2l151, __r2l150, __r2l149); });
    if (chara == 371 && (BtlMember_GetActive(chr)->costume == 1 || BtlMember_Get(chr, partner)->costume == 1)) {
        chr->form.costume = 1;
    }
    if (chara == 110 && BtlMember_GetActive(chr)->chara >= 451 && BtlMember_GetActive(chr)->chara <= 461 &&
        BtlMember_GetActive(chr)->costume == 4 && BtlMember_Get(chr, partner)->costume == 4) {
        chr->form.costume = 3;
    }
    if ((chara == 486 || chara == 487 || chara == 488) &&
        (BtlMember_GetActive(chr)->costume >= 5 || BtlMember_Get(chr, partner)->costume >= 5 ||
         ((BtlMember_GetActive(chr)->chara == 81 || BtlMember_GetActive(chr)->chara == 243) &&
          BtlMember_GetActive(chr)->costume == 3) ||
         ((BtlMember_GetActive(chr)->chara == 74 || BtlMember_GetActive(chr)->chara == 193) &&
          BtlMember_GetActive(chr)->costume == 2))) {
        chr->form.costume = 2;
    }
    if ((chara == 48 || chara == 49 || chara == 50) &&
        (((BtlMember_GetActive(chr)->chara == 46 || BtlMember_GetActive(chr)->chara == 47 || BtlMember_GetActive(chr)->chara == 565) && BtlMember_GetActive(chr)->costume == 2) ||
         ((BtlMember_Get(chr, partner)->chara == 46 || BtlMember_Get(chr, partner)->chara == 47 || BtlMember_Get(chr, partner)->chara == 565) && BtlMember_Get(chr, partner)->costume == 2) ||
         ((BtlMember_GetActive(chr)->chara == 44 || BtlMember_GetActive(chr)->chara == 45 || BtlMember_GetActive(chr)->chara == 566) && BtlMember_GetActive(chr)->costume == 3) ||
         ((BtlMember_Get(chr, partner)->chara == 44 || BtlMember_Get(chr, partner)->chara == 45 || BtlMember_Get(chr, partner)->chara == 566) && BtlMember_Get(chr, partner)->costume == 3))) {
        chr->form.costume = 2;
    }
    if((unsigned)chr->player<12)quietDrop17[chr->player]=0;
    chr->form.chara = chara; {extern void UiClear17(int);UiClear17(chr->player);}



    chr->form.partner = partner;
    chr->form.unk28 = BtlMember_Get(chr, partner)->costume;
    chr->form.unk30 = 0;
    chr->form.variant = BtlMember_GetActiveGauge(chr)->variant;
    chr->form.animChara = chara;
    chr->form.unk1C = chara;
    chr->form.voiceChara = chara;
    switch (seq) {
        case 1:
            action = 0xF1;
            break;
        case 2:
            action = 0xF2;
            break;
        default:
            return 0;
    }
    BtlAct_SetQueue(chr, 0, action);

    ({ __auto_type __r2l154 = (chr->form.variant); __auto_type __r2l155 = (chr->form.partner); __auto_type __r2l156 = (chr->form.unk28); __auto_type __r2l157 = (chr->form.unk24); __auto_type __r2l158 = (chr->form.costume); __auto_type __r2l159 = (chr->form.chara); __auto_type __r2l160 = (action); __auto_type __r2l161 = (chr->player); __auto_type __r2l162 = ("fusion-queued: player=%d action=%x result=%d costume=%d object=%d objectCostume=%d partner=%d variant=%d\n"); Port_FusionLog(__r2l162, __r2l161, __r2l160, __r2l159, __r2l158, __r2l157, __r2l156, __r2l155, __r2l154); });

    return 1;
}


s32 BtlAct_CanSwitch(BtlActJChr *chr, s32 needGauge, s32 needAllowed) {
    if (needAllowed && chr->form.allowed == 0) {
        return 0;
    }
    if (BtlChar_TestFlag(chr, 0xAF)) {
        return 0;
    } else {
        if (needGauge && chr->switchGauge < 100000) {
            return 0;
        }

        { extern int Port_TagBenchAlive(const void *);
          if (Port_TagBenchAlive(chr) < 2) {
              return 0;
          } }





        return 1;
    }
}


s32 BtlAct_CheckSwitchInput(BtlActJChr *chr) {
    if (!BtlInput_TestAction(chr, 0x6B, 1)) {
        return 0;
    }
    if (!({ __auto_type __r2l163 = (!BtlChar_TestFlag(chr, 0x10F)); __auto_type __r2l164 = (chr); BtlAct_CanSwitch(__r2l164, 1, __r2l163); })) {
        return 0;
    }
    return BtlAct_QueueSwitch(chr);
}


s32 BtlAct_QueueSwitch(BtlActJChr *chr) {



    { extern int Port_IsFusionMirror(const void *,int); extern s32 BtlMember_GetSwitchTarget(BtlActJChr *);
      if (({ __auto_type __r2l165 = (BtlMember_GetSwitchTarget(chr)); __auto_type __r2l166 = (chr); Port_IsFusionMirror(__r2l166, __r2l165); })) {
          return 0;
      } }

    BtlAct_PrepareSwitch(chr);
    BtlAct_SetQueue(chr, 0, 0xF3);
    return 1;
}


s32 BtlAct_GetTechniqueAction(BtlActJChr *chr, s32 slot) {
    s32 n = slot - 2;

    switch (BtlSuper_GetType(chr, slot)) {
        case 0:
        case 7:
            return n + 0x106;
        case 1:
            return n + 0x10C;
        case 2:
            return n + 0x10F;
        case 3:
            return n + 0x112;
        case 6:
            return n + 0x11E;
        case 4:
        case 5:
            return n + 0x11B;
        case 9:
            return n + 0x109;
        case 8:
            return n + 0x124;
        case 10:
            return n + 0x121;
        default:
            return slot + 0x104;
    }
}






s32 BtlAct_CanUseTechnique(BtlActJChr *chr, s32 slot) {
    s32 check;

    if ((u32)(slot - 2) >= 3) {
        return 0;
    }
    if (BtlChar_TestMemberUnk70(chr)) {
        return 0;
    }
    if (!BtlChar_TestFlag(chr, 5)) {
        return 0;
    }
    if (slot == 4 && !BtlChar_TestFlag(chr, 6)) {
        return 0;
    }
    if (!({ __auto_type __r2l167 = (BtlSuper_GetKiCost(chr, slot)); __auto_type __r2l168 = (chr); BtlMember_HasKi(__r2l168, __r2l167); })) {
        return 0;
    }
    if (BtlSuper_GetFlags(chr, slot) & 0x2000) {
        if (Battle_GetMode() == 5) {
            return 1;
        }
        if (Battle_GetMode() == 6) {
            return 1;
        }
        check = 1;
        if (Battle_GetMode() == 1) {
            check = !BtlChar_TestFlag(chr, 0x11F);
        }
        if (check) {
            if (BtlMember_GetActiveGauge(chr)->techLock[slot] > 0) {
                return 0;
            }
        }
    }
    return 1;
}





s32 BtlAct_CheckTechniqueInput(BtlActJChr *chr) {
    s32 slot = -1;
    s32 n = 0;
    s32 pre;
    s32 flags;
    s32 kind;

    if (chr->techDelay > 0) {
        return 0;
    }
    if (BtlInput_TestAction(chr, 0x6C, 1)) {
        slot = 2;
    }
    if (BtlInput_TestAction(chr, 0x6D, 1)) {
        slot = 3;
    }
    if (BtlInput_TestAction(chr, 0x6E, 1)) {
        slot = 4;
    }
    if (slot < 0) {
        return 0;
    }

    if (chr->player >= 2) {
        extern void Port_Dbg3(const char *what, int a, int b, int c, int d);
        ({ __auto_type __r2l194 = (BtlChar_IsFree(chr)); __auto_type __r2l195 = (({ __auto_type __r2l169 = (BtlSuper_GetKiCost(chr, slot)); __auto_type __r2l170 = (chr); BtlMember_HasKi(__r2l170, __r2l169); })); __auto_type __r2l196 = (BtlChar_TestFlag(chr, 5)); __auto_type __r2l197 = (slot); __auto_type __r2l198 = ("third fighter asks for skill: slot / locked on / has the ki / free"); Port_Dbg3(__r2l198, __r2l197, __r2l196, __r2l195, __r2l194); });
    }

    if (!BtlAct_CanUseTechnique(chr, slot)) {
        return 0;
    }
    if (!BtlChar_IsFree(chr)) {
        return 0;
    }
    if (BtlChar_TestFlag(chr, 0x13)) {
        flags = BtlSuper_GetFlags(chr, slot) & 0x200;
        kind = BtlSuper_GetType(chr, slot);
        pre = flags == 0;
        if (kind == 10) {
            pre = 0;
        }
        if (pre) {
            BtlAct_SetQueue(chr, 0, 0x1B);
            n = 1;
        }
    }
    if (slot == 4) {
        ({ __auto_type __r2l171 = (n++); __auto_type __r2l172 = (chr); BtlAct_SetQueue(__r2l172, __r2l171, 0x105); });
    }
    ({ __auto_type __r2l173 = (BtlAct_GetTechniqueAction(chr, slot)); __auto_type __r2l174 = (n++); __auto_type __r2l175 = (chr); BtlAct_SetQueue(__r2l175, __r2l174, __r2l173); });
    return n;
}


s32 BtlAct_GetSkillAction(BtlActJChr *chr, s32 slot) {
    switch (BtlSkill_GetSequence(chr, slot)) {
        case 1:
            return slot + 0xFF;
        case 0:
            return slot + 0xFD;
        case 2:
            return slot + 0x101;
        default:
            return slot + 0xFD;
    }
}






s32 BtlAct_CanUseSkill(BtlActJChr *chr, u32 slot) {
    s32 flags;
    s32 stack;

    if (slot >= 2) {
        return 0;
    }
    flags = BtlSkill_GetFlags(chr, slot);
    stack = (flags >> 8) & 1;
    if (BtlChar_TestMemberUnk70(chr)) {
        return 0;
    }
    if (!BtlChar_TestFlag(chr, 5) && (flags & 1)) {
        return 0;
    }
    if (!({ __auto_type __r2l176 = (BtlSkill_GetBlastCost(chr, slot)); __auto_type __r2l177 = (chr); BtlMember_HasBlast(__r2l177, __r2l176); })) {
        return 0;
    }
    if ((flags & 0x10) && BtlMember_GetActiveGauge(chr)->skillLock[slot] > 0) {
        return 0;
    }
    switch (BtlSkill_GetId(chr, slot)) {
        case 0xC:
        case 0x32:
            if (stack) {
                if (chr->dodges >= 3) {
                    return 0;
                }
            } else {
                if (chr->dodges > 0) {
                    return 0;
                }
            }
            break;
        case 0x37:
            if (stack) {
                if (chr->dodgesB >= 3) {
                    return 0;
                }
            } else {
                if (chr->dodgesB > 0) {
                    return 0;
                }
            }
            break;
        case 0x41:
            if (chr->unkE5C >= 3) {
                return 0;
            }
            break;
    }
    return 1;
}





s32 BtlAct_CheckSkillInput(BtlActJChr *chr) {
    s32 slot = -1;

    if (BtlInput_TestAction(chr, 0x71, 1)) {
        slot = 0;
    }
    if (BtlInput_TestAction(chr, 0x72, 1)) {
        slot = 1;
    }
    if (slot < 0) {
        return 0;
    }
    if (!BtlAct_CanUseSkill(chr, slot)) {
        return 0;
    }
    if (!BtlChar_IsFree(chr)) {
        return 0;
    }
    if ((BtlAnim_GetFlags(BtlAnim_GetId(chr)) & 0x10) && !(BtlSkill_GetFlags(chr, slot) & 8)) {
        return 0;
    }
    ({ __auto_type __r2l178 = (BtlAct_GetSkillAction(chr, slot)); __auto_type __r2l179 = (chr); BtlAct_SetQueue(__r2l179, 0, __r2l178); });
    return 1;
}
# 1314 "/tmp/bt3-af-1213-gt/src/battle/btl_act_j.c"
s32 BtlAct_QueueReaction(BtlActJChr *chr, u32 reaction) {
    s32 action;

    if (reaction < 2) {
        return 0;
    }
    if (reaction == 2 && !BtlChar_IsDead(chr)) {
        return 0;
    }
    if (chr->reactCount[reaction] < 100) {
        chr->reactCount[reaction]++;
    }
    switch (reaction) {
        case 0x23:
            chr->reactCount[0x24]++;
            break;
        case 0x24:
            chr->reactCount[0x23]++;
            break;
    }
    switch (reaction) {
        case 5:
        case 6:
        case 7:
        case 8:
        case 9:
        case 10:
        case 11:
        case 12:
        case 13:
        case 35:
        case 36:
        case 42:
        case 45:
        case 46:
        case 47:
            if (chr->reactCount[reaction] >= 2) {
                BtlChar_SetFlag(chr, 0x94);
                reaction = 0x10;
                if (chr->hitBack != 0) {
                    chr->turnYaw = chr->hitYaw;
                    chr->turnPitch = 0;
                } else {
                    chr->turnYaw = BtlUtil_WrapAngle(chr->hitYaw + 0xc90fdap-22f);
                    chr->turnPitch = 0;
                }
            }
            break;
    }
    if (BtlChar_IsDead(chr)) {
        switch (reaction) {
            case 2:
            case 3:
            case 4:
            case 5:
            case 6:
            case 7:
            case 8:
            case 9:
            case 23:
            case 24:
            case 25:
            case 42:
            case 43:
            case 44:
            case 45:
            case 46:
            case 47:
            case 48:
                BtlChar_SetFlag(chr, 0x94);
                reaction = 0xF;
                if (chr->hitBack != 0) {
                    chr->turnYaw = chr->hitYaw;
                    chr->turnPitch = 0;
                } else {
                    chr->turnYaw = BtlUtil_WrapAngle(chr->hitYaw + 0xc90fdap-22f);
                    chr->turnPitch = 0;
                }
                break;
        }
    }
    chr->reactTimer[reaction] = 0;
    switch (reaction) {
        case 4:
            action = 0xC1;
            break;
        case 5:
            action = 0xC2;
            break;
        case 6:
            action = 0xC3;
            break;
        case 7:
        case 43:
        case 46:
            action = 0xC4;
            break;
        case 8:
        case 44:
            action = 0xC5;
            break;
        case 9:
        case 42:
        case 45:
        case 47:
        case 48:
            action = 0xC6;
            break;
        case 10:
            action = 0xCE;
            break;
        case 11:
            action = 0xCD;
            break;
        case 14:
            action = 0xDA;
            break;
        case 15:
            action = 0xCF;
            break;
        case 16:
            action = 0xD0;
            break;
        case 38:
            action = 0xD1;
            break;
        case 17:
            action = 0xD5;
            break;
        case 18:
            action = 0xD6;
            break;
        case 19:
            action = 0xD4;
            break;
        case 20:
            action = 0xB8;
            break;
        case 37:
            action = 0xBC;
            break;
        case 22:
            action = 0xBA;
            break;
        case 49:
            action = 0xBF;
            break;
        case 12:
        case 39:
            action = 0xCB;
            break;
        case 13:
            action = 0xCC;
            break;
        case 31:
            action = 0xDB;
            break;
        case 32:
            action = 0xDC;
            break;
        case 33:
            action = 0xDD;
            break;
        case 35:
            action = 0xC7;
            break;
        case 36:
            action = 0xC8;
            break;
        case 40:
            action = 0xDF;
            break;
        case 23:
            action = 0xD3;
            if (chr->stunTime <= 0) {
                chr->stunTime = 15;
            }
            break;
        case 24:
            action = 0xD3;
            if (chr->stunTime <= 0) {
                chr->stunTime = 30;
            }
            break;
        case 25:
            action = 0xD3;
            if (chr->stunTime <= 0) {
                chr->stunTime = 45;
            }
            break;
        case 26:
            action = 0xE0;
            if (chr->stunTime <= 0) {
                chr->stunTime = 15;
            }
            break;
        case 27:
            action = 0xE0;
            if (chr->stunTime <= 0) {
                chr->stunTime = 30;
            }
            break;
        case 28:
            action = 0xE0;
            if (chr->stunTime <= 0) {
                chr->stunTime = 45;
            }
            break;
        case 34:
            action = chr->unkE9C + 0x137;
            break;
        case 29:
        case 30:
            action = chr->unkE9C + 0x131;
            break;
        case 41:
            action = chr->unkFF4 + 0x134;
            break;
        case 3:
        default:
            action = 0xC0;
            break;
    }
    if (BtlAnim_GetFlags(BtlAnim_GetId(chr))) {
        ({ __auto_type __r2l180 = (BtlOpp_GetPlayer(chr)); BtlEvent_Raise(__r2l180, 0x55); });
    }
    BtlChar_SetFlag(chr, 0x129);
    BtlAct_SetQueue(chr, 0, action);
    return 1;
}


s32 BtlAct_GetLandingAction(BtlActJChr *chr, s32 arg1, u32 kind) {
    s32 action = 0xCF;

    switch (kind) {
        case 0:
            action = 0xD8;
            break;
        case 1:
            action = 0xD9;
            break;
        case 2:
            action = 0xCF;
            break;
        case 3:
            action = 0xD0;
            break;
        case 4:
            action = 0xD5;
            break;
        case 6:
            action = 0xD4;
            break;
        case 7:
            action = 0xDB;
            break;
    }
    return action;
}


s32 BtlAct_QueueFlag21Action(BtlActJChr *chr) {
    if (BtlChar_TestFlag(chr, 0x21)) {
        if (!BtlParam_CanFly(chr)) {
            BtlAct_SetQueue(chr, 0, 0x25);
            return 1;
        } else {
            BtlAct_SetQueue(chr, 0, 0x27);
            return 1;
        }
    }
    if (BtlChar_TestFlag(chr, 0x22)) {
        if (!BtlChar_TestFlag(chr, 5)) {
            if (!BtlParam_CanFly(chr)) {
                BtlAct_SetQueue(chr, 0, 0x25);
                return 1;
            } else {
                BtlAct_SetQueue(chr, 0, 0x27);
                return 1;
            }
        } else {
            BtlAct_SetQueue(chr, 0, 0x28);
            return 1;
        }
    }
    return 0;
}


s32 BtlAct_QueueFlag21ActionB(BtlActJChr *chr) {
    if (BtlChar_TestFlag(chr, 0x21)) {
        BtlAct_SetQueue(chr, 0, 0x29);
        return 1;
    }
    if (BtlChar_TestFlag(chr, 0x22)) {
        if (!BtlChar_TestFlag(chr, 5)) {
            BtlAct_SetQueue(chr, 0, 0x29);
            return 1;
        } else {
            BtlAct_SetQueue(chr, 0, 0x2A);
            return 1;
        }
    }
    return 0;
}
# 1628 "/tmp/bt3-af-1213-gt/src/battle/btl_act_j.c"
s32 BtlAct_CheckRecoveryInput(BtlActJChr *chr, s32 held) {
    BtlActJPose * __ptr32 __uptr pose = BtlChar_GetPos(chr);
    s32 (* __ptr32 __uptr test)(BtlActJChr *chr, u32 mask);
    s32 button;
    s32 front;

    if (held) {
        test = BtlInput_IsHeld;
    } else {
        test = BtlInput_IsPressed;
    }
    if (!BtlChar_IsFree(chr)) {
        return 0;
    }
    if (BtlChar_TestFlag(chr, 0x11)) {
        if (((__typeof__(*(test)) *)(test))(chr, 0xF0)) {
            BtlAct_SetQueue(chr, 0, 0xE6);
            return 1;
        }
        if (((__typeof__(*(test)) *)(test))(chr, 0x100000)) {
            BtlAct_SetQueue(chr, 0, 0xE6);
            return 1;
        }
    } else {
        button = BtlInput_IsPressed(chr, 0x100000);
        front = 0;
        if (button) {
            test = BtlInput_IsHeld;
        }
        if (__builtin_fabsf(BtlUtil_WrapAngle(pose->rot.y - chr->camYaw)) < 0xc90fdap-23f) {
            front = 1;
        }
        if (((__typeof__(*(test)) *)(test))(chr, 0x40)) {
            BtlAct_SetQueue(chr, 0, front ? 0xE2 : 0xE3);
            return 1;
        }
        if (((__typeof__(*(test)) *)(test))(chr, 0x80)) {
            BtlAct_SetQueue(chr, 0, front ? 0xE3 : 0xE2);
            return 1;
        }
        if (((__typeof__(*(test)) *)(test))(chr, 0x10)) {
            BtlAct_SetQueue(chr, 0, front ? 0xE5 : 0xE4);
            return 1;
        }
        if (((__typeof__(*(test)) *)(test))(chr, 0x20)) {
            BtlAct_SetQueue(chr, 0, front ? 0xE4 : 0xE5);
            return 1;
        }
        if (button) {
            BtlAct_SetQueue(chr, 0, 0xE1);
            return 1;
        }
    }
    return 0;
}






s32 BtlAct_CheckStoryForced(BtlActJChr *chr) {
    if (Battle_GetMode() != 1) {



        extern s32 Port_StorySceneActorShown(s32 actor);
        if(Port_StorySceneActorShown(chr->player) && BtlChar_TestFlag(chr,0xFA)){
            BtlAct_SetQueue(chr,0,4);return 1;
        }

        return 0;
    }
    if (BtlChar_TestFlag(chr, 0xFA)) {
        BtlAct_SetQueue(chr, 0, 4);
        return 1;
    }
    if (!BtlAct_IsTechniqueId(BtlAct_GetCurrent(chr))) {
        if (BtlChar_TestFlag(chr, 0x116)) {
            BtlChar_ClearFlag(chr, 0x116);
            BtlAct_QueueTransform(chr, 0);
            return 1;
        }
        if (BtlChar_TestFlag(chr, 0x117)) {
            BtlChar_ClearFlag(chr, 0x117);
            BtlAct_QueueTransform(chr, 1);
            return 1;
        }
        if (BtlChar_TestFlag(chr, 0x118)) {
            BtlChar_ClearFlag(chr, 0x118);
            BtlAct_QueueTransform(chr, 2);
            return 1;
        }
        if (BtlChar_TestFlag(chr, 0x119)) {
            BtlChar_ClearFlag(chr, 0x119);
            BtlAct_QueueTransform(chr, 3);
            return 1;
        }
        if (BtlChar_TestFlag(chr, 0x11A)) {
            BtlChar_ClearFlag(chr, 0x11A);
            BtlAct_QueueFusion(chr, 0, -1);
            return 1;
        }
        if (BtlChar_TestFlag(chr, 0x11B)) {
            BtlChar_ClearFlag(chr, 0x11B);
            BtlAct_QueueFusion(chr, 1, -1);
            return 1;
        }
        if (BtlChar_TestFlag(chr, 0x11C)) {
            BtlChar_ClearFlag(chr, 0x11C);
            BtlAct_QueueFusion(chr, 2, -1);
            return 1;
        }
        if (BtlChar_TestFlag(chr, 0x11D)) {
            BtlChar_ClearFlag(chr, 0x11D);
            BtlAct_QueueSwitch(chr);
            return 1;
        }
    }
    if (BtlChar_TestFlag(chr, 0x110)) {
        BtlChar_ClearFlag(chr, 0x110);
        BtlAct_SetQueue(chr, 0, 5);
        return 1;
    }
    if (BtlChar_TestFlag(chr, 0x111)) {
        BtlChar_ClearFlag(chr, 0x111);
        BtlAct_SetQueue(chr, 0, 6);
        return 1;
    }
    if (BtlChar_TestFlag(chr, 0x112)) {
        BtlChar_ClearFlag(chr, 0x112);
        BtlAct_SetQueue(chr, 0, 7);
        return 1;
    }
    if (BtlChar_TestFlag(chr, 0x113)) {
        BtlChar_ClearFlag(chr, 0x113);
        BtlAct_SetQueue(chr, 0, 8);
        return 1;
    }
    if (BtlChar_TestFlag(chr, 0x114)) {
        BtlChar_ClearFlag(chr, 0x114);
        BtlAct_SetQueue(chr, 0, 9);
        return 1;
    }
    if (BtlChar_TestFlag(chr, 0x115)) {
        BtlChar_ClearFlag(chr, 0x115);
        BtlAct_SetQueue(chr, 0, 10);
        return 1;
    }
    return 0;
}


s32 BtlAct_GetDownAction(BtlActJChr *chr) {
    return chr->stunTime > 0 ? 0xE0 : 0xD8;
}





s32 BtlAct_GetEvasionAttack(BtlActJChr *chr) {
    s32 n = chr->unkD88;

    n += BtlOpp_GetUnkD88(chr);
    switch (n % 3) {
        case 1:
            return 0x89;
        case 0:
            return BtlAct_GetHeightRatio(chr) > 0x800000p-24f ? 0x8C : 0x8B;
        case 2:
            return 0x8A;
    }
    return 0x8C;
}





s32 BtlAct_GetChainAction(BtlActJChr *chr, u32 kind) {
    s32 id;

    switch (kind) {
        case 0:
            id = 0x6A;
            break;
        case 1:
            id = 0x9E;
            break;
        case 2:
            id = 0x9F;
            break;
        case 3:
            id = 0xA0;
            break;
        case 4:
            id = 0xA1;
            break;
        case 5:
        default:
            return 0x6A;
    }
    if (!BtlAct_IsAttackId(id)) {
        return id;
    }
    if (BtlDecide_QueueAttack(chr, id)) {
        return BtlAct_GetQueued(chr);
    }
    return 0x6A;
}





s32 BtlAct_GetIdleFollowUp(BtlActJChr *chr) {
    BtlAct_SetQueue(chr, 0, 0xB);
    BtlDecide_Main(chr, 0x80000);
    BtlDecide_Common(chr, 0xF);
    return BtlAct_GetQueued(chr);
}


s32 BtlAct_GetAction14or16(BtlActJChr *chr) {
    return !BtlParam_CanFly(chr) ? 0x16 : 0x14;
}


s32 BtlAct_GetAction11or15(BtlActJChr *chr) {
    if (!BtlParam_CanFly(chr)) {
        if (!BtlChar_TestFlag(chr, 0x11)) {
            return 0x11;
        }
    }
    return 0x15;
}

# 1 "port/include/mod_fusion_native.inc" 1


extern int Port_Setting(const char *,int),Port_NetActive(void),BattleReplay_IsActive(void);
extern s32 BtlChar_GetCount(void),BtlChar_IsFrozen(BtlActJChr *);
extern BtlActJChr *BtlChar_Get(s32);
extern void BtlAct_Request(BtlActJChr *,s32);
extern int Port_ExtraFusionRelease(int,int,const void *,const void *);
extern int BtlSeq_GetState(void);
extern s32 ChrCam_IsCutActive(BtlActJChr *);
typedef struct PortFusionReceipt {
 int state,member,slot,remaining,total,kind,hp,hpMax,ki,blast,mega;
 unsigned char leader[0xA4],partner[0xA4];
} PortFusionReceipt;
static PortFusionReceipt sFusionReceipts[12];
extern int Port_FusionPartnerActor(int,int),Port_DefusionPresenting(int);
static int sDanceCooldown[12];
int Port_DanceCooldown(int who){return !Port_NetActive()&&!BattleReplay_IsActive()&&who>=0&&who<12?sDanceCooldown[who]:0;}
static void pf_cooldown_start(int who,int member){
 int sec=Port_Setting("fusion_dance_cooldown_seconds",10),partner=Port_FusionPartnerActor(who,member);
 if(sec<0)sec=0;if(sec>300)sec=300;
 if(who>=0&&who<12)sDanceCooldown[who]=sec*30;
 if(partner>=0&&partner<12)sDanceCooldown[partner]=sec*30;
}

static int pf_rd(const void *p,int o){return *(const int*)((const unsigned char*)p+o);}
static void pf_wr(void *p,int o,int v){*(int*)((unsigned char*)p+o)=v;}
static void pf_copy(void *d,const void *s,int n){int i;for(i=0;i<n;i++)((unsigned char*)d)[i]=((const unsigned char*)s)[i];}
# 1 "port/include/mod_defuse_cinematic.inc" 1
# 22 "port/include/mod_defuse_cinematic.inc"
# 1 "/usr/x86_64-w64-mingw32/include/stdlib.h" 1 3
# 10 "/usr/x86_64-w64-mingw32/include/stdlib.h" 3
# 1 "/usr/x86_64-w64-mingw32/include/corecrt_wstdlib.h" 1 3
# 15 "/usr/x86_64-w64-mingw32/include/corecrt_wstdlib.h" 3
  __attribute__ ((__dllimport__)) errno_t __cdecl _itow_s (int _Val,wchar_t *_DstBuf,size_t _SizeInWords,int _Radix);


  __attribute__ ((__dllimport__)) errno_t __cdecl _ltow_s (long _Val,wchar_t *_DstBuf,size_t _SizeInWords,int _Radix);


  __attribute__ ((__dllimport__)) errno_t __cdecl _ultow_s (unsigned long _Val,wchar_t *_DstBuf,size_t _SizeInWords,int _Radix);


  __attribute__ ((__dllimport__)) errno_t __cdecl _wgetenv_s(size_t *_ReturnSize,wchar_t *_DstBuf,size_t _DstSizeInWords,const wchar_t *_VarName);


  __attribute__ ((__dllimport__)) errno_t __cdecl _wdupenv_s(wchar_t **_Buffer,size_t *_BufferSizeInWords,const wchar_t *_VarName);
  __attribute__ ((__dllimport__)) errno_t __cdecl _i64tow_s(long long _Val,wchar_t *_DstBuf,size_t _SizeInWords,int _Radix);
  __attribute__ ((__dllimport__)) errno_t __cdecl _ui64tow_s(unsigned long long _Val,wchar_t *_DstBuf,size_t _SizeInWords,int _Radix);

  __attribute__ ((__dllimport__)) errno_t __cdecl _wmakepath_s(wchar_t *_PathResult,size_t _SizeInWords,const wchar_t *_Drive,const wchar_t *_Dir,const wchar_t *_Filename,const wchar_t *_Ext);


  __attribute__ ((__dllimport__)) errno_t __cdecl _wputenv_s(const wchar_t *_Name,const wchar_t *_Value);

  __attribute__ ((__dllimport__)) errno_t __cdecl _wsearchenv_s(const wchar_t *_Filename,const wchar_t *_EnvVar,wchar_t *_ResultPath,size_t _SizeInWords);


  __attribute__ ((__dllimport__)) errno_t __cdecl _wsplitpath_s(const wchar_t *_FullPath,wchar_t *_Drive,size_t _DriveSizeInWords,wchar_t *_Dir,size_t _DirSizeInWords,wchar_t *_Filename,size_t _FilenameSizeInWords,wchar_t *_Ext,size_t _ExtSizeInWords);
# 11 "/usr/x86_64-w64-mingw32/include/stdlib.h" 2 3
# 1 "/usr/lib/llvm-22/lib/clang/22/include/limits.h" 1 3
# 25 "/usr/lib/llvm-22/lib/clang/22/include/limits.h" 3
# 1 "/usr/x86_64-w64-mingw32/include/limits.h" 1 3





# 1 "/usr/x86_64-w64-mingw32/include/crtdefs.h" 1 3
# 7 "/usr/x86_64-w64-mingw32/include/limits.h" 2 3
# 26 "/usr/lib/llvm-22/lib/clang/22/include/limits.h" 2 3
# 12 "/usr/x86_64-w64-mingw32/include/stdlib.h" 2 3
# 26 "/usr/x86_64-w64-mingw32/include/stdlib.h" 3
#pragma pack(push,8)
# 50 "/usr/x86_64-w64-mingw32/include/stdlib.h" 3
  typedef int (__cdecl *_onexit_t)(void);
# 60 "/usr/x86_64-w64-mingw32/include/stdlib.h" 3
  typedef struct _div_t {
    int quot;
    int rem;
  } div_t;

  typedef struct _ldiv_t {
    long quot;
    long rem;
  } ldiv_t;





#pragma pack(4)
  typedef struct {
    unsigned char ld[10];
  } _LDOUBLE;
#pragma pack()



  typedef struct {
    double x;
  } _CRT_DOUBLE;

  typedef struct {
    float f;
  } _CRT_FLOAT;




  typedef struct {
    long double x;
  } _LONGDOUBLE;



#pragma pack(4)
  typedef struct {
    unsigned char ld12[12];
  } _LDBL12;
#pragma pack()
# 116 "/usr/x86_64-w64-mingw32/include/stdlib.h" 3
  extern int * __imp___mb_cur_max;




__attribute__ ((__dllimport__)) int __cdecl ___mb_cur_max_func(void);
# 143 "/usr/x86_64-w64-mingw32/include/stdlib.h" 3
  typedef void (__cdecl *_purecall_handler)(void);

  __attribute__ ((__dllimport__)) _purecall_handler __cdecl _set_purecall_handler(_purecall_handler _Handler);
  __attribute__ ((__dllimport__)) _purecall_handler __cdecl _get_purecall_handler(void);

  typedef void (__cdecl *_invalid_parameter_handler)(const wchar_t *,const wchar_t *,const wchar_t *,unsigned int,uintptr_t);
  __attribute__ ((__dllimport__)) _invalid_parameter_handler __cdecl _set_invalid_parameter_handler(_invalid_parameter_handler _Handler);
  __attribute__ ((__dllimport__)) _invalid_parameter_handler __cdecl _get_invalid_parameter_handler(void);



  __attribute__ ((__dllimport__)) extern int *__cdecl _errno(void);

  errno_t __cdecl _set_errno(int _Value);
  errno_t __cdecl _get_errno(int *_Value);

  __attribute__ ((__dllimport__)) unsigned long *__cdecl __doserrno(void);

  errno_t __cdecl _set_doserrno(unsigned long _Value);
  errno_t __cdecl _get_doserrno(unsigned long *_Value);
# 173 "/usr/x86_64-w64-mingw32/include/stdlib.h" 3
  extern __declspec(dllimport) char *_sys_errlist[1];
  extern __declspec(dllimport) int _sys_nerr;





  __attribute__ ((__dllimport__)) char ***__cdecl __p___argv(void);
  __attribute__ ((__dllimport__)) int *__cdecl __p__fmode(void);
# 191 "/usr/x86_64-w64-mingw32/include/stdlib.h" 3
  errno_t __cdecl _get_pgmptr(char **_Value);
  errno_t __cdecl _get_wpgmptr(wchar_t **_Value);
  __attribute__ ((__dllimport__)) errno_t __cdecl _set_fmode(int _Mode);
  __attribute__ ((__dllimport__)) errno_t __cdecl _get_fmode(int *_PMode);
# 282 "/usr/x86_64-w64-mingw32/include/stdlib.h" 3
  extern int * __imp___argc;



  extern char *** __imp___argv;



  extern wchar_t *** __imp___wargv;
# 322 "/usr/x86_64-w64-mingw32/include/stdlib.h" 3
  extern char *** __imp__environ;




  extern wchar_t *** __imp__wenviron;






  extern char ** __imp__pgmptr;




  extern wchar_t ** __imp__wpgmptr;




  extern unsigned int * __imp__osplatform;




  extern unsigned int * __imp__osver;




  extern unsigned int * __imp__winver;




  extern unsigned int * __imp__winmajor;




  extern unsigned int * __imp__winminor;





  errno_t __cdecl _get_osplatform(unsigned int *_Value);
  errno_t __cdecl _get_osver(unsigned int *_Value);
  errno_t __cdecl _get_winver(unsigned int *_Value);
  errno_t __cdecl _get_winmajor(unsigned int *_Value);
  errno_t __cdecl _get_winminor(unsigned int *_Value);
# 388 "/usr/x86_64-w64-mingw32/include/stdlib.h" 3
  void __cdecl __attribute__ ((__nothrow__)) exit(int _Code) __attribute__ ((__noreturn__));
  void __cdecl __attribute__ ((__nothrow__)) _exit(int _Code) __attribute__ ((__noreturn__));



  void __cdecl _Exit(int) __attribute__ ((__noreturn__));
# 402 "/usr/x86_64-w64-mingw32/include/stdlib.h" 3
  void __cdecl __attribute__ ((__noreturn__)) abort(void);




  __attribute__ ((__dllimport__)) unsigned int __cdecl _set_abort_behavior(unsigned int _Flags,unsigned int _Mask);



  int __cdecl abs(int _X);
  long __cdecl labs(long _X);


  __extension__ long long __cdecl _abs64(long long);

  extern __inline__ __attribute__((__always_inline__,__gnu_inline__)) long long __cdecl _abs64(long long x) {
    return __builtin_llabs(x);
  }


  int __cdecl atexit(void (__cdecl *)(void));


  double __cdecl atof(const char *_String);
  double __cdecl _atof_l(const char *_String,_locale_t _Locale);

  int __cdecl atoi(const char *_Str);
  __attribute__ ((__dllimport__)) int __cdecl _atoi_l(const char *_Str,_locale_t _Locale);
  long __cdecl atol(const char *_Str);
  __attribute__ ((__dllimport__)) long __cdecl _atol_l(const char *_Str,_locale_t _Locale);


  void *__cdecl bsearch(const void *_Key,const void *_Base,size_t _NumOfElements,size_t _SizeOfElements,int (__cdecl *_PtFuncCompare)(const void *,const void *));
  void __cdecl qsort(void *_Base,size_t _NumOfElements,size_t _SizeOfElements,int (__cdecl *_PtFuncCompare)(const void *,const void *));

  unsigned short __cdecl _byteswap_ushort(unsigned short _Short);
  unsigned long __cdecl _byteswap_ulong (unsigned long _Long);
  __extension__ unsigned long long __cdecl _byteswap_uint64(unsigned long long _Int64);
  div_t __cdecl div(int _Numerator,int _Denominator);
  char *__cdecl getenv(const char *_VarName) ;
  __attribute__ ((__dllimport__)) char *__cdecl _itoa(int _Value,char *_Dest,int _Radix);
  __extension__ __attribute__ ((__dllimport__)) char *__cdecl _i64toa(long long _Val,char *_DstBuf,int _Radix) ;
  __extension__ __attribute__ ((__dllimport__)) char *__cdecl _ui64toa(unsigned long long _Val,char *_DstBuf,int _Radix) ;
  __extension__ __attribute__ ((__dllimport__)) long long __cdecl _atoi64(const char *_String);
  __extension__ __attribute__ ((__dllimport__)) long long __cdecl _atoi64_l(const char *_String,_locale_t _Locale);
  __extension__ __attribute__ ((__dllimport__)) long long __cdecl _strtoi64(const char *_String,char **_EndPtr,int _Radix);
  __extension__ __attribute__ ((__dllimport__)) long long __cdecl _strtoi64_l(const char *_String,char **_EndPtr,int _Radix,_locale_t _Locale);
  __extension__ __attribute__ ((__dllimport__)) unsigned long long __cdecl _strtoui64(const char *_String,char **_EndPtr,int _Radix);
  __extension__ __attribute__ ((__dllimport__)) unsigned long long __cdecl _strtoui64_l(const char *_String,char **_EndPtr,int _Radix,_locale_t _Locale);
  ldiv_t __cdecl ldiv(long _Numerator,long _Denominator);
  __attribute__ ((__dllimport__)) char *__cdecl _ltoa(long _Value,char *_Dest,int _Radix) ;
  int __cdecl mblen(const char *_Ch,size_t _MaxCount);
  __attribute__ ((__dllimport__)) int __cdecl _mblen_l(const char *_Ch,size_t _MaxCount,_locale_t _Locale);
  __attribute__ ((__dllimport__)) size_t __cdecl _mbstrlen(const char *_Str);
  __attribute__ ((__dllimport__)) size_t __cdecl _mbstrlen_l(const char *_Str,_locale_t _Locale);
  __attribute__ ((__dllimport__)) size_t __cdecl _mbstrnlen(const char *_Str,size_t _MaxCount);
  __attribute__ ((__dllimport__)) size_t __cdecl _mbstrnlen_l(const char *_Str,size_t _MaxCount,_locale_t _Locale);
  int __cdecl mbtowc(wchar_t * __restrict__ _DstCh,const char * __restrict__ _SrcCh,size_t _SrcSizeInBytes);
  __attribute__ ((__dllimport__)) int __cdecl _mbtowc_l(wchar_t * __restrict__ _DstCh,const char * __restrict__ _SrcCh,size_t _SrcSizeInBytes,_locale_t _Locale);
  size_t __cdecl mbstowcs(wchar_t * __restrict__ _Dest,const char * __restrict__ _Source,size_t _MaxCount);
  __attribute__ ((__dllimport__)) size_t __cdecl _mbstowcs_l(wchar_t * __restrict__ _Dest,const char * __restrict__ _Source,size_t _MaxCount,_locale_t _Locale);
  int __cdecl mkstemp(char *template_name);
  int __cdecl Port_Rand(void);
  __attribute__ ((__dllimport__)) int __cdecl _set_error_mode(int _Mode);
  void __cdecl Port_Srand(unsigned int _Seed);
# 493 "/usr/x86_64-w64-mingw32/include/stdlib.h" 3
  double __cdecl __attribute__ ((__nothrow__)) strtod(const char * __restrict__ _Str,char ** __restrict__ _EndPtr);
  float __cdecl __attribute__ ((__nothrow__)) strtof(const char * __restrict__ nptr, char ** __restrict__ endptr);

  long double __cdecl __attribute__ ((__nothrow__)) strtold(const char * __restrict__ , char ** __restrict__ );


  extern double __cdecl __attribute__ ((__nothrow__))
  __strtod (const char * __restrict__ , char ** __restrict__);







  float __cdecl __mingw_strtof (const char * __restrict__, char ** __restrict__);
  double __cdecl __mingw_strtod (const char * __restrict__, char ** __restrict__);
  long double __cdecl __mingw_strtold(const char * __restrict__, char ** __restrict__);

  __attribute__ ((__dllimport__)) double __cdecl _strtod_l(const char * __restrict__ _Str,char ** __restrict__ _EndPtr,_locale_t _Locale);
  long __cdecl strtol(const char * __restrict__ _Str,char ** __restrict__ _EndPtr,int _Radix);
  __attribute__ ((__dllimport__)) long __cdecl _strtol_l(const char * __restrict__ _Str,char ** __restrict__ _EndPtr,int _Radix,_locale_t _Locale);
  unsigned long __cdecl strtoul(const char * __restrict__ _Str,char ** __restrict__ _EndPtr,int _Radix);
  __attribute__ ((__dllimport__)) unsigned long __cdecl _strtoul_l(const char * __restrict__ _Str,char ** __restrict__ _EndPtr,int _Radix,_locale_t _Locale);


  int __cdecl system(const char *_Command);

  __attribute__ ((__dllimport__)) char *__cdecl _ultoa(unsigned long _Value,char *_Dest,int _Radix) ;
  int __cdecl wctomb(char *_MbCh,wchar_t _WCh) ;
  __attribute__ ((__dllimport__)) int __cdecl _wctomb_l(char *_MbCh,wchar_t _WCh,_locale_t _Locale) ;
  size_t __cdecl wcstombs(char * __restrict__ _Dest,const wchar_t * __restrict__ _Source,size_t _MaxCount) ;
  __attribute__ ((__dllimport__)) size_t __cdecl _wcstombs_l(char * __restrict__ _Dest,const wchar_t * __restrict__ _Source,size_t _MaxCount,_locale_t _Locale) ;



  void *__cdecl calloc(size_t _NumOfElements,size_t _SizeOfElements);
  void __cdecl free(void *_Memory);
  void *__cdecl Port_Malloc(size_t _Size);
  void *__cdecl realloc(void *_Memory,size_t _NewSize);
  __attribute__ ((__dllimport__)) void *__cdecl _recalloc(void *_Memory,size_t _Count,size_t _Size);






  __attribute__ ((__dllimport__)) void __cdecl _aligned_free(void *_Memory);
  __attribute__ ((__dllimport__)) void *__cdecl _aligned_malloc(size_t _Size,size_t _Alignment);



  __attribute__ ((__dllimport__)) void *__cdecl _aligned_offset_malloc(size_t _Size,size_t _Alignment,size_t _Offset);
  __attribute__ ((__dllimport__)) void *__cdecl _aligned_realloc(void *_Memory,size_t _Size,size_t _Alignment);
  __attribute__ ((__dllimport__)) void *__cdecl _aligned_recalloc(void *_Memory,size_t _Count,size_t _Size,size_t _Alignment);
  __attribute__ ((__dllimport__)) void *__cdecl _aligned_offset_realloc(void *_Memory,size_t _Size,size_t _Alignment,size_t _Offset);
  __attribute__ ((__dllimport__)) void *__cdecl _aligned_offset_recalloc(void *_Memory,size_t _Count,size_t _Size,size_t _Alignment,size_t _Offset);





  __attribute__ ((__dllimport__)) wchar_t *__cdecl _itow(int _Value,wchar_t *_Dest,int _Radix) ;
  __attribute__ ((__dllimport__)) wchar_t *__cdecl _ltow(long _Value,wchar_t *_Dest,int _Radix) ;
  __attribute__ ((__dllimport__)) wchar_t *__cdecl _ultow(unsigned long _Value,wchar_t *_Dest,int _Radix) ;

  double __cdecl __mingw_wcstod(const wchar_t * __restrict__ _Str,wchar_t ** __restrict__ _EndPtr);
  float __cdecl __mingw_wcstof(const wchar_t * __restrict__ nptr, wchar_t ** __restrict__ endptr);
  long double __cdecl __mingw_wcstold(const wchar_t * __restrict__, wchar_t ** __restrict__);
# 574 "/usr/x86_64-w64-mingw32/include/stdlib.h" 3
  double __cdecl wcstod(const wchar_t * __restrict__ _Str,wchar_t ** __restrict__ _EndPtr);
  float __cdecl wcstof(const wchar_t * __restrict__ nptr, wchar_t ** __restrict__ endptr);


  long double __cdecl wcstold(const wchar_t * __restrict__, wchar_t ** __restrict__);

  __attribute__ ((__dllimport__)) double __cdecl _wcstod_l(const wchar_t * __restrict__ _Str,wchar_t ** __restrict__ _EndPtr,_locale_t _Locale);
  long __cdecl wcstol(const wchar_t * __restrict__ _Str,wchar_t ** __restrict__ _EndPtr,int _Radix);
  __attribute__ ((__dllimport__)) long __cdecl _wcstol_l(const wchar_t * __restrict__ _Str,wchar_t ** __restrict__ _EndPtr,int _Radix,_locale_t _Locale);
  unsigned long __cdecl wcstoul(const wchar_t * __restrict__ _Str,wchar_t ** __restrict__ _EndPtr,int _Radix);
  __attribute__ ((__dllimport__)) unsigned long __cdecl _wcstoul_l(const wchar_t * __restrict__ _Str,wchar_t ** __restrict__ _EndPtr,int _Radix,_locale_t _Locale);
  __attribute__ ((__dllimport__)) wchar_t *__cdecl _wgetenv(const wchar_t *_VarName) ;


  __attribute__ ((__dllimport__)) int __cdecl _wsystem(const wchar_t *_Command);

  __attribute__ ((__dllimport__)) double __cdecl _wtof(const wchar_t *_Str);
  __attribute__ ((__dllimport__)) double __cdecl _wtof_l(const wchar_t *_Str,_locale_t _Locale);
  __attribute__ ((__dllimport__)) int __cdecl _wtoi(const wchar_t *_Str);
  __attribute__ ((__dllimport__)) int __cdecl _wtoi_l(const wchar_t *_Str,_locale_t _Locale);
  __attribute__ ((__dllimport__)) long __cdecl _wtol(const wchar_t *_Str);
  __attribute__ ((__dllimport__)) long __cdecl _wtol_l(const wchar_t *_Str,_locale_t _Locale);

  __extension__ __attribute__ ((__dllimport__)) wchar_t *__cdecl _i64tow(long long _Val,wchar_t *_DstBuf,int _Radix) ;
  __extension__ __attribute__ ((__dllimport__)) wchar_t *__cdecl _ui64tow(unsigned long long _Val,wchar_t *_DstBuf,int _Radix) ;
  __extension__ __attribute__ ((__dllimport__)) long long __cdecl _wtoi64(const wchar_t *_Str);
  __extension__ __attribute__ ((__dllimport__)) long long __cdecl _wtoi64_l(const wchar_t *_Str,_locale_t _Locale);
  __extension__ __attribute__ ((__dllimport__)) long long __cdecl _wcstoi64(const wchar_t *_Str,wchar_t **_EndPtr,int _Radix);
  __extension__ __attribute__ ((__dllimport__)) long long __cdecl _wcstoi64_l(const wchar_t *_Str,wchar_t **_EndPtr,int _Radix,_locale_t _Locale);
  __extension__ __attribute__ ((__dllimport__)) unsigned long long __cdecl _wcstoui64(const wchar_t *_Str,wchar_t **_EndPtr,int _Radix);
  __extension__ __attribute__ ((__dllimport__)) unsigned long long __cdecl _wcstoui64_l(const wchar_t *_Str ,wchar_t **_EndPtr,int _Radix,_locale_t _Locale);


  __attribute__ ((__dllimport__)) int __cdecl _putenv(const char *_EnvString);
  __attribute__ ((__dllimport__)) int __cdecl _wputenv(const wchar_t *_EnvString);



  __attribute__ ((__dllimport__)) char *__cdecl _fullpath(char *_FullPath,const char *_Path,size_t _SizeInBytes);
  __attribute__ ((__dllimport__)) char *__cdecl _ecvt(double _Val,int _NumOfDigits,int *_PtDec,int *_PtSign) ;
  __attribute__ ((__dllimport__)) char *__cdecl _fcvt(double _Val,int _NumOfDec,int *_PtDec,int *_PtSign) ;
  __attribute__ ((__dllimport__)) char *__cdecl _gcvt(double _Val,int _NumOfDigits,char *_DstBuf) ;
  __attribute__ ((__dllimport__)) int __cdecl _atodbl(_CRT_DOUBLE *_Result,char *_Str);
  __attribute__ ((__dllimport__)) int __cdecl _atoldbl(_LDOUBLE *_Result,char *_Str);
  __attribute__ ((__dllimport__)) int __cdecl _atoflt(_CRT_FLOAT *_Result,char *_Str);
  __attribute__ ((__dllimport__)) int __cdecl _atodbl_l(_CRT_DOUBLE *_Result,char *_Str,_locale_t _Locale);
  __attribute__ ((__dllimport__)) int __cdecl _atoldbl_l(_LDOUBLE *_Result,char *_Str,_locale_t _Locale);
  __attribute__ ((__dllimport__)) int __cdecl _atoflt_l(_CRT_FLOAT *_Result,char *_Str,_locale_t _Locale);
# 637 "/usr/x86_64-w64-mingw32/include/stdlib.h" 3
unsigned long __cdecl _lrotl(unsigned long,int);
unsigned long __cdecl _lrotr(unsigned long,int);





  __attribute__ ((__dllimport__)) void __cdecl _makepath(char *_Path,const char *_Drive,const char *_Dir,const char *_Filename,const char *_Ext);
  _onexit_t __cdecl _onexit(_onexit_t _Func);
# 655 "/usr/x86_64-w64-mingw32/include/stdlib.h" 3
  __extension__ unsigned long long __cdecl _rotl64(unsigned long long _Val,int _Shift);
  __extension__ unsigned long long __cdecl _rotr64(unsigned long long Value,int Shift);






  unsigned int __cdecl _rotr(unsigned int _Val,int _Shift);
  unsigned int __cdecl _rotl(unsigned int _Val,int _Shift);


  __extension__ unsigned long long __cdecl _rotr64(unsigned long long _Val,int _Shift);
  __attribute__ ((__dllimport__)) void __cdecl _searchenv(const char *_Filename,const char *_EnvVar,char *_ResultPath) ;
  __attribute__ ((__dllimport__)) void __cdecl _splitpath(const char *_FullPath,char *_Drive,char *_Dir,char *_Filename,char *_Ext) ;
  __attribute__ ((__dllimport__)) void __cdecl _swab(char *_Buf1,char *_Buf2,int _SizeInBytes);



  __attribute__ ((__dllimport__)) wchar_t *__cdecl _wfullpath(wchar_t *_FullPath,const wchar_t *_Path,size_t _SizeInWords);
  __attribute__ ((__dllimport__)) void __cdecl _wmakepath(wchar_t *_ResultPath,const wchar_t *_Drive,const wchar_t *_Dir,const wchar_t *_Filename,const wchar_t *_Ext);




  __attribute__ ((__dllimport__)) void __cdecl _wsearchenv(const wchar_t *_Filename,const wchar_t *_EnvVar,wchar_t *_ResultPath) ;
  __attribute__ ((__dllimport__)) void __cdecl _wsplitpath(const wchar_t *_FullPath,wchar_t *_Drive,wchar_t *_Dir,wchar_t *_Filename,wchar_t *_Ext) ;


  __attribute__ ((__dllimport__)) void __cdecl _beep(unsigned _Frequency,unsigned _Duration) __attribute__ ((__deprecated__));

  __attribute__ ((__dllimport__)) void __cdecl _seterrormode(int _Mode) __attribute__ ((__deprecated__));
  __attribute__ ((__dllimport__)) void __cdecl _sleep(unsigned long _Duration) __attribute__ ((__deprecated__));
# 708 "/usr/x86_64-w64-mingw32/include/stdlib.h" 3
  char *__cdecl ecvt(double _Val,int _NumOfDigits,int *_PtDec,int *_PtSign) ;
  char *__cdecl fcvt(double _Val,int _NumOfDec,int *_PtDec,int *_PtSign) ;
  char *__cdecl gcvt(double _Val,int _NumOfDigits,char *_DstBuf) ;
  char *__cdecl itoa(int _Val,char *_DstBuf,int _Radix) ;
  char *__cdecl ltoa(long _Val,char *_DstBuf,int _Radix) ;
  int __cdecl putenv(const char *_EnvString) ;



  void __cdecl swab(char *_Buf1,char *_Buf2,int _SizeInBytes) ;


  char *__cdecl ultoa(unsigned long _Val,char *_Dstbuf,int _Radix) ;
  _onexit_t __cdecl onexit(_onexit_t _Func);





  typedef struct { __extension__ long long quot, rem; } lldiv_t;

  __extension__ lldiv_t __cdecl lldiv(long long, long long);

  __extension__ long long __cdecl llabs(long long);




  __extension__ long long __cdecl strtoll(const char * __restrict__, char ** __restrict, int);
  __extension__ unsigned long long __cdecl strtoull(const char * __restrict__, char ** __restrict__, int);


  __extension__ long long __cdecl atoll (const char *);


  __extension__ long long __cdecl wtoll (const wchar_t *);
  __extension__ char *__cdecl lltoa (long long, char *, int);
  __extension__ char *__cdecl ulltoa (unsigned long long , char *, int);
  __extension__ wchar_t *__cdecl lltow (long long, wchar_t *, int);
  __extension__ wchar_t *__cdecl ulltow (unsigned long long, wchar_t *, int);
# 766 "/usr/x86_64-w64-mingw32/include/stdlib.h" 3
#pragma pack(pop)

# 1 "/usr/x86_64-w64-mingw32/include/sec_api/stdlib_s.h" 1 3








# 1 "/usr/x86_64-w64-mingw32/include/stdlib.h" 1 3
# 10 "/usr/x86_64-w64-mingw32/include/sec_api/stdlib_s.h" 2 3





  __attribute__ ((__dllimport__)) errno_t __cdecl _dupenv_s(char **_PBuffer,size_t *_PBufferSizeInBytes,const char *_VarName);
  __attribute__ ((__dllimport__)) errno_t __cdecl _itoa_s(int _Value,char *_DstBuf,size_t _Size,int _Radix);

  __attribute__ ((__dllimport__)) errno_t __cdecl _i64toa_s(long long _Val,char *_DstBuf,size_t _Size,int _Radix);
  __attribute__ ((__dllimport__)) errno_t __cdecl _ui64toa_s(unsigned long long _Val,char *_DstBuf,size_t _Size,int _Radix);
  __attribute__ ((__dllimport__)) errno_t __cdecl _ltoa_s(long _Val,char *_DstBuf,size_t _Size,int _Radix);
  __attribute__ ((__dllimport__)) errno_t __cdecl mbstowcs_s(size_t *_PtNumOfCharConverted,wchar_t *_DstBuf,size_t _SizeInWords,const char *_SrcBuf,size_t _MaxCount);
  __attribute__ ((__dllimport__)) errno_t __cdecl _mbstowcs_s_l(size_t *_PtNumOfCharConverted,wchar_t *_DstBuf,size_t _SizeInWords,const char *_SrcBuf,size_t _MaxCount,_locale_t _Locale);
  __attribute__ ((__dllimport__)) errno_t __cdecl _ultoa_s(unsigned long _Val,char *_DstBuf,size_t _Size,int _Radix);
  __attribute__ ((__dllimport__)) errno_t __cdecl _wctomb_s_l(int *_SizeConverted,char *_MbCh,size_t _SizeInBytes,wchar_t _WCh,_locale_t _Locale);
  __attribute__ ((__dllimport__)) errno_t __cdecl wcstombs_s(size_t *_PtNumOfCharConverted,char *_Dst,size_t _DstSizeInBytes,const wchar_t *_Src,size_t _MaxCountInBytes);
  __attribute__ ((__dllimport__)) errno_t __cdecl _wcstombs_s_l(size_t *_PtNumOfCharConverted,char *_Dst,size_t _DstSizeInBytes,const wchar_t *_Src,size_t _MaxCountInBytes,_locale_t _Locale);


  __attribute__ ((__dllimport__)) errno_t __cdecl _ecvt_s(char *_DstBuf,size_t _Size,double _Val,int _NumOfDights,int *_PtDec,int *_PtSign);
  __attribute__ ((__dllimport__)) errno_t __cdecl _fcvt_s(char *_DstBuf,size_t _Size,double _Val,int _NumOfDec,int *_PtDec,int *_PtSign);
  __attribute__ ((__dllimport__)) errno_t __cdecl _gcvt_s(char *_DstBuf,size_t _Size,double _Val,int _NumOfDigits);
  __attribute__ ((__dllimport__)) errno_t __cdecl _makepath_s(char *_PathResult,size_t _Size,const char *_Drive,const char *_Dir,const char *_Filename,const char *_Ext);
  __attribute__ ((__dllimport__)) errno_t __cdecl _putenv_s(const char *_Name,const char *_Value);
  __attribute__ ((__dllimport__)) errno_t __cdecl _searchenv_s(const char *_Filename,const char *_EnvVar,char *_ResultPath,size_t _SizeInBytes);

  __attribute__ ((__dllimport__)) errno_t __cdecl _splitpath_s(const char *_FullPath,char *_Drive,size_t _DriveSize,char *_Dir,size_t _DirSize,char *_Filename,size_t _FilenameSize,char *_Ext,size_t _ExtSize);




  __attribute__ ((__dllimport__)) void __cdecl qsort_s(void *_Base,size_t _NumOfElements,size_t _SizeOfElements,int (__cdecl *_PtFuncCompare)(void *,const void *,const void *),void *_Context);
# 769 "/usr/x86_64-w64-mingw32/include/stdlib.h" 2 3
# 1 "/usr/x86_64-w64-mingw32/include/malloc.h" 1 3
# 11 "/usr/x86_64-w64-mingw32/include/malloc.h" 3
#pragma pack(push,8)
# 46 "/usr/x86_64-w64-mingw32/include/malloc.h" 3
  typedef struct _heapinfo {
    int *_pentry;
    size_t _size;
    int _useflag;
  } _HEAPINFO;


  extern unsigned int _amblksiz;
# 103 "/usr/x86_64-w64-mingw32/include/malloc.h" 3
void * __mingw_aligned_malloc (size_t _Size, size_t _Alignment);
void __mingw_aligned_free (void *_Memory);
void * __mingw_aligned_offset_realloc (void *_Memory, size_t _Size, size_t _Alignment, size_t _Offset);
void * __mingw_aligned_realloc (void *_Memory, size_t _Size, size_t _Offset);




  __attribute__ ((__dllimport__)) int __cdecl _resetstkoflw (void);

  __attribute__ ((__dllimport__)) unsigned long __cdecl _set_malloc_crt_max_wait(unsigned long _NewValue);

  __attribute__ ((__dllimport__)) void *__cdecl _expand(void *_Memory,size_t _NewSize);
  __attribute__ ((__dllimport__)) size_t __cdecl _msize(void *_Memory);






  __attribute__ ((__dllimport__)) size_t __cdecl _get_sbh_threshold(void);
  __attribute__ ((__dllimport__)) int __cdecl _set_sbh_threshold(size_t _NewValue);
  __attribute__ ((__dllimport__)) errno_t __cdecl _set_amblksiz(size_t _Value);
  __attribute__ ((__dllimport__)) errno_t __cdecl _get_amblksiz(size_t *_Value);
  __attribute__ ((__dllimport__)) int __cdecl _heapadd(void *_Memory,size_t _Size);
  __attribute__ ((__dllimport__)) int __cdecl _heapchk(void);
  __attribute__ ((__dllimport__)) int __cdecl _heapmin(void);
  __attribute__ ((__dllimport__)) int __cdecl _heapset(unsigned int _Fill);
  __attribute__ ((__dllimport__)) int __cdecl _heapwalk(_HEAPINFO *_EntryInfo);
  __attribute__ ((__dllimport__)) size_t __cdecl _heapused(size_t *_Used,size_t *_Commit);
  __attribute__ ((__dllimport__)) intptr_t __cdecl _get_heap_handle(void);
# 146 "/usr/x86_64-w64-mingw32/include/malloc.h" 3
  static __inline void *_MarkAllocaS(void *_Ptr,unsigned int _Marker) {
    if(_Ptr) {
      *((unsigned int*)_Ptr) = _Marker;
      _Ptr = (char*)_Ptr + 16;
    }
    return _Ptr;
  }
# 165 "/usr/x86_64-w64-mingw32/include/malloc.h" 3
  static __inline void __cdecl _freea(void *_Memory) {
    unsigned int _Marker;
    if(_Memory) {
      _Memory = (char*)_Memory - 16;
      _Marker = *(unsigned int *)_Memory;
      if(_Marker==0xDDDD) {
 free(_Memory);
      }





    }
  }
# 211 "/usr/x86_64-w64-mingw32/include/malloc.h" 3
#pragma pack(pop)
# 770 "/usr/x86_64-w64-mingw32/include/stdlib.h" 2 3
# 23 "port/include/mod_defuse_cinematic.inc" 2
extern int Port_DefuseClipOk(int,int),Port_FusionPartnerActor(int,int);
extern void Port_DefuseWhiten(int,float);
extern int Port_AssistSafePoint(int,float*),Port_AssistCommitPosition(int,const float*,float);
extern int Port_DefuseNodeFrame(int,int,float*,float*,float*);
# 1 "port/include/mod_defuse_crack.h" 1






typedef struct PortCrackPt {
    int node, parent;
    float w;
    float p[3], n[3];
    float origin[3], porigin[3];
} PortCrackPt;
# 28 "port/include/mod_defuse_cinematic.inc" 2
extern int Port_DefuseCrackBuild(int,PortCrackPt*,int),Port_DefuseCrackPlace(int,const PortCrackPt*,float*,float*);
extern s32 Port_ModHudProjectFine(s32,Vec4*,s32*,s32*);
extern void ChrCam_SetCut(void*,Vec4*,Vec4*,Vec4*,Vec4*,Vec4*,Vec4*,s32,f32,f32,f32,f32,f32,f32,s32,s32,s32,s32,s32);
extern f32 BtlCharApi_GetHeight(s32),Port_atan2f(f32,f32),Mathf_Sin(f32),Mathf_Cos(f32);
extern void BtlCharApi_GetNodePos(s32,s32,Vec4*),BtlChar_PlayVoice(BtlActJChr*,s32);
# 43 "port/include/mod_defuse_cinematic.inc"
typedef struct PortDefuseCine {int stage,style,frames,white,closing,partner,pushed,crackN,crackTried,held;f32 angle,camYaw,camDist,camGrow;Vec4 camAt;PortCrackPt crack[24];} PortDefuseCine;
static PortDefuseCine sDefuse[12];
extern void Port_DemoCamHold(s32);

static void pd_release_camera(PortDefuseCine *d){if(d->held){d->held=0;Port_DemoCamHold(0);}}
static void pd_end(PortDefuseCine *d){d->stage=0;pd_release_camera(d);}
static void pd_reset(void){int i;for(i=0;i<12;i++){pd_end(&sDefuse[i]);sDefuse[i].style=0;}}

static void pd_begin(BtlActJChr *c){PortDefuseCine *d;
 if(c->player<0||c->player>=12||!Port_Setting("fusion_defuse_cinematic",1))return;
 d=&sDefuse[c->player];pd_release_camera(d);d->stage=1;d->style=0;d->frames=d->white=d->closing=d->pushed=d->crackN=d->crackTried=0;d->partner=-1;
}

s32 Port_DefuseStyle(void *actor,s32 phase){BtlActJChr *c=(BtlActJChr*)actor;PortDefuseCine *d;
 if(!c||c->player<0||c->player>=12)return 0;d=&sDefuse[c->player];
 if(phase==0)d->style=d->stage==1&&Port_DefuseClipOk(c->objId,0x1F)&&Port_DefuseClipOk(c->objId,0x20);
 return d->style;
}

int Port_DefuseLight(void *actor,int *grow,int *white){BtlActJChr *c=(BtlActJChr*)actor;PortDefuseCine *d;int g,w;
 if(!c||c->player<0||c->player>=12)return 0;d=&sDefuse[c->player];if(d->stage!=1)return 0;
 g=d->frames*1000/24;w=d->white*1000/15;
 *grow=g>1000?1000:g;*white=w>1000?1000:w;return 1;
}



s32 Port_DefuseReady(void *actor){BtlActJChr *c=(BtlActJChr*)actor;
 return c&&c->player>=0&&c->player<12&&sDefuse[c->player].white>=15 +4;
}


extern s32 DemoCam_IsActive(void);
void Port_DefuseHoldCamera(void *actor){BtlActJChr *c=(BtlActJChr*)actor;PortDefuseCine *d;
 if(!c||c->player<0||c->player>=12)return;d=&sDefuse[c->player];
 if(d->stage==1&&!d->held&&DemoCam_IsActive()){Port_DemoCamHold(1);d->held=1;}
}




static int pd_project(int view,const float *p,float *x,float *y){Vec4 v;s32 sx,sy;v.x=p[0];v.y=p[1];v.z=p[2];v.w=0x800000p-23f;
 if(!Port_ModHudProjectFine(view,&v,&sx,&sy))return 0;*x=(float)sx;*y=(float)sy;return 1;}
static void pd_unit(float *v){float l=Port_sqrtf(v[0]*v[0]+v[1]*v[1]+v[2]*v[2]);if(l>0x8637bdp-43f){v[0]/=l;v[1]/=l;v[2]/=l;}}


static float pd_facing(int view,const float *p,const float *normal,float size){float n[3],a[3],b[3],pa[3],pb[3],s0[2],s1[2],s2[2],u,v,w;int i;
 for(i=0;i<3;i++)n[i]=normal[i];pd_unit(n);
 a[0]=-n[2];a[1]=0x0p0f;a[2]=n[0];if(a[0]*a[0]+a[2]*a[2]<0xd1b717p-37f){a[0]=0x800000p-23f;a[1]=0x0p0f;a[2]=0x0p0f;}pd_unit(a);
 b[0]=a[1]*n[2]-a[2]*n[1];b[1]=a[2]*n[0]-a[0]*n[2];b[2]=a[0]*n[1]-a[1]*n[0];
 for(i=0;i<3;i++){pa[i]=p[i]+a[i]*size;pb[i]=p[i]+b[i]*size;}
 if(!pd_project(view,p,&s0[0],&s0[1])||!pd_project(view,pa,&s1[0],&s1[1])||!pd_project(view,pb,&s2[0],&s2[1]))return 0x0p0f;
 u=(s1[0]-s0[0])*(s2[1]-s0[1])-(s1[1]-s0[1])*(s2[0]-s0[0]);
 v=Port_sqrtf((s1[0]-s0[0])*(s1[0]-s0[0])+(s1[1]-s0[1])*(s1[1]-s0[1]))*Port_sqrtf((s2[0]-s0[0])*(s2[0]-s0[0])+(s2[1]-s0[1])*(s2[1]-s0[1]));
 if(v<0x83126ep-33f)return 0x0p0f;w=0xc00000p-22f*u/v;return w<0x0p0f?0x0p0f:w>0x800000p-23f?0x800000p-23f:w;}


int Port_DefuseCrack(void *actor,int view,int *out,int max){
 BtlActJChr *c=(BtlActJChr*)actor;PortDefuseCine *d;float P[24][3],Nn[24][3],head[3],hip[3],f0[3],r0[3],h,grow,white,glow,reach,flick,pxu,ax,ay,bx,by;
 int i,j,k,n=0,count;
 if(!c||c->player<0||c->player>=12||max<1)return 0;d=&sDefuse[c->player];
 if(d->stage!=1||d->white>=15)return 0;
 if(!d->crackTried){d->crackTried=1;d->crackN=Port_DefuseCrackBuild(c->objId,d->crack,24);
  fprintf((__acrt_iob_func(2)),"bt3: defuse cinematic: actor%d crack of %d surface points\n",c->player,d->crackN);}
 count=d->crackN;if(count<2)return 0;
 for(i=0;i<count;i++)if(!Port_DefuseCrackPlace(c->objId,&d->crack[i],P[i],Nn[i]))return 0;
 if(!Port_DefuseNodeFrame(c->objId,48,head,f0,r0)||!Port_DefuseNodeFrame(c->objId,2,hip,f0,r0))return 0;
 h=BtlCharApi_GetHeight(c->objId);if(!(h>0x800000p-23f&&h<0xfa0000p-14f))return 0;
 grow=(float)d->frames/24;if(grow>0x800000p-23f)grow=0x800000p-23f;
 white=(float)d->white/15;
 flick=0x800000p-23f-0xe66666p-26f*(0x800000p-23f+Mathf_Sin(d->frames*0x866666p-22f)*Mathf_Sin(d->frames*0xa99999p-21f+0xd99999p-23f));
 glow=(0x800000p-23f-0xb33333p-24f*white)*flick;

 if(!pd_project(view,head,&ax,&ay)||!pd_project(view,hip,&bx,&by))return 0;
 {float x=head[0]-hip[0],y=head[1]-hip[1],z=head[2]-hip[2],w=Port_sqrtf(x*x+y*y+z*z);if(w<0x83126ep-33f)return 0;pxu=Port_sqrtf((ax-bx)*(ax-bx)+(ay-by)*(ay-by))/w;}
 reach=grow*(count-1);
 for(k=0;k+1<count&&n<max;k++){float f,b[3],x0,y0,x1,y1,face;
  if(k>=reach)break;f=reach-k;if(f>0x800000p-23f)f=0x800000p-23f;
  for(j=0;j<3;j++)b[j]=P[k][j]+(P[k+1][j]-P[k][j])*f;
  face=pd_facing(view,P[k],Nn[k],h*0xccccccp-28f);
  if(face<=0x83126ep-31f||!pd_project(view,P[k],&x0,&y0)||!pd_project(view,b,&x1,&y1))continue;
  {int *o=out+6*n++;float a=glow*face;o[0]=(int)x0;o[1]=(int)y0;o[2]=(int)x1;o[3]=(int)y1;o[4]=(int)(0xff0000p-16f*(a>0x800000p-23f?0x800000p-23f:a));o[5]=(int)(0xccccccp-27f*face*pxu);}
 }
 return n;
}



static int pd_release_now(BtlActJChr *c){PortDefuseCine *d;int a;
 if(c->player<0||c->player>=12)return 0;d=&sDefuse[c->player];a=BtlAct_GetCurrent(c);
 return d->stage==1&&d->style&&d->closing>=1&&(a<0xEC||a>0xF8);
}
static void pd_cut(BtlActJChr *c,Vec4 *mid,f32 yaw,f32 dist,f32 grow,int time){
 static Vec4 zero;Vec4 at=*mid;

 ChrCam_SetCut(c,&at,&zero,&at,&zero,&at,&zero,-1,BtlUtil_WrapAngle(yaw+0xc90fdap-22f),0x0p0f,(-0xccccccp-26f),0x0p0f,dist,grow,-1,-1,-1,time,0x45);
}



static int pd_stagger(BtlActJChr *x,f32 angle){f32 yaw=BtlChar_GetPos(x)->rot.y;
 return Mathf_Sin(angle)*Mathf_Cos(yaw)-Mathf_Cos(angle)*Mathf_Sin(yaw)>=0x0p0f?0xC2:0xC3;
}
static int pd_push(BtlActJChr *c,int member){PortDefuseCine *d;BtlActJChr *p;int t,pa,ca;Vec4 a,b,mid;f32 dx,dz,h,dist;
 if(c->player<0||c->player>=12)return 0;d=&sDefuse[c->player];if(d->stage!=1){pd_end(d);return 0;}d->stage=0;
 t=Port_FusionPartnerActor(c->player,member);p=t>=0&&t<BtlChar_GetCount()?BtlChar_Get(t):0;if(!p||p==c){pd_release_camera(d);return 0;}
 dx=BtlChar_GetPos(p)->pos.x-BtlChar_GetPos(c)->pos.x;dz=BtlChar_GetPos(p)->pos.z-BtlChar_GetPos(c)->pos.z;
 d->angle=dx*dx+dz*dz>0xd1b717p-37f?Port_atan2f(dx,dz):BtlUtil_WrapAngle(BtlChar_GetPos(c)->rot.y+0xc90fdap-23f);
 pa=pd_stagger(p,d->angle);ca=pd_stagger(c,BtlUtil_WrapAngle(d->angle+0xc90fdap-22f));

 if(!Port_DefuseClipOk(p->objId,pa==0xC2?0xB3:0xB4)||!Port_DefuseClipOk(p->objId,0xB1)||
    !Port_DefuseClipOk(c->objId,ca==0xC2?0xB3:0xB4)||!Port_DefuseClipOk(c->objId,0xB1)){pd_release_camera(d);return 0;}

 BtlAct_Request(c,ca);if(!d->style)BtlChar_PlayVoice(c,1);
 BtlAct_Request(p,pa);BtlChar_PlayVoice(p,1);
 BtlCharApi_GetNodePos(c->objId,3,&a);BtlCharApi_GetNodePos(p->objId,3,&b);
 mid.x=(a.x+b.x)*0x800000p-24f;mid.y=(a.y+b.y)*0x800000p-24f;mid.z=(a.z+b.z)*0x800000p-24f;mid.w=0x800000p-23f;
 h=BtlCharApi_GetHeight(c->objId);if(BtlCharApi_GetHeight(p->objId)>h)h=BtlCharApi_GetHeight(p->objId);if(!(h>0x800000p-23f&&h<0xfa0000p-14f))h=0xa00000p-19f;

 {f32 gap=Port_sqrtf(dx*dx+dz*dz),slide=0x0p0f,step;for(step=0xc00000p-22f;step>0x0p0f;step-=0xb33333p-25f)slide+=step;
  dist=(gap+0x800000p-22f*slide)*0xe66666p-24f+h*0xccccccp-24f;if(dist<h*0xccccccp-23f)dist=h*0xccccccp-23f;if(dist>h*0xc00000p-22f)dist=h*0xc00000p-22f;}

 d->camAt=mid;d->camYaw=BtlChar_GetPos(c)->rot.y;d->camDist=dist;d->camGrow=h*0x999999p-25f;
 if(!d->held)pd_cut(c,&mid,d->camYaw,dist,d->camGrow,45);
 d->stage=2;d->frames=0;d->pushed=0;d->partner=t;
 fprintf((__acrt_iob_func(2)),"bt3: defuse cinematic: actor%d and actor%d pushed apart\n",c->player,t);return 1;
}


static void pd_shift(int who,f32 angle,f32 step){BtlActJChr *x=BtlChar_Get(who);BtlActJPose *pose=x?BtlChar_GetPos(x):0;float point[4];
 if(!pose||!(step>0x0p0f))return;
 point[0]=pose->pos.x+Mathf_Sin(angle)*step;point[1]=pose->pos.y;point[2]=pose->pos.z+Mathf_Cos(angle)*step;point[3]=0x800000p-23f;
 if(Port_AssistSafePoint(who,point))Port_AssistCommitPosition(who,point,pose->rot.y);
}

static void pd_tick(void){int i;
 for(i=0;i<12;i++){PortDefuseCine *d=&sDefuse[i];BtlActJChr *c,*p;int a,anim;f32 fade;
  if(!d->stage)continue;
  c=i<BtlChar_GetCount()?BtlChar_Get(i):0;
  if(!c||c->player!=i||BtlMember_GetActiveGauge(c)->health<=0){pd_end(d);continue;}
  if(d->stage==1){
   if(sFusionReceipts[i].state!=2&&sFusionReceipts[i].state!=3){pd_end(d);continue;}
   a=BtlAct_GetCurrent(c);if(a<0xEC||a>0xF8)continue;
   if(++d->frames>750){pd_end(d);continue;}
   anim=BtlAnim_GetId(c);

   if(d->white||(d->frames>=24&&(d->style?anim==0x20:anim==0x179)))d->white++;
   if(d->style&&(anim==0xB4||anim==0xB1))d->closing++;
   if(d->white)Port_DefuseWhiten(c->objId,d->white>=15?0xe66666p-24f:0xe66666p-24f*d->white/15);
   continue;
  }
  p=d->partner>=0&&d->partner<BtlChar_GetCount()?BtlChar_Get(d->partner):0;
  if(!p||BtlMember_GetActiveGauge(p)->health<=0){if(BtlAct_GetCurrent(c)==0xC2||BtlAct_GetCurrent(c)==0xC3)BtlAct_Request(c,0xB);pd_end(d);continue;}
  d->frames++;
  if(d->frames==2&&!d->held)pd_cut(c,&d->camAt,d->camYaw,d->camDist,d->camGrow,45 -2);
  fade=d->frames<14?0xe66666p-24f*(14 -d->frames)/14:0x0p0f;
  Port_DefuseWhiten(c->objId,fade);Port_DefuseWhiten(p->objId,fade);
  {f32 step=0xc00000p-22f -0xb33333p-25f*(d->frames-1);
   if(step>0x0p0f){pd_shift(i,BtlUtil_WrapAngle(d->angle+0xc90fdap-22f),step);pd_shift(d->partner,d->angle,step);d->pushed=3;}}

  if(d->frames<45){BtlChar_SetFlag(c,0x125);BtlChar_SetFlag(p,0x125);continue;}
  pd_end(d);
 }
}







extern int Port_DefusePreviewLink(int,int,int),Port_Team(int);
static volatile int sDefusePreviewRec;
static int sDefusePreviewState,sDefusePreviewTicks,sDefusePreviewTail;
int Port_DefusePreviewRecording(void){return sDefusePreviewRec;}

s32 Port_DefusePreviewHolding(void){static int read;static const char *spec;if(!read){read=1;spec=getenv("BT3_DEFUSE_PREVIEW");}
 return spec!=0&&!Port_NetActive()&&sDefusePreviewState!=2;}
static void pd_preview_tick(void){
 static const char *spec;static int read;int at=0,chara=-1,costume=-1,i,t=-1,member;BtlActJChr *c;PortFusionReceipt *r;
 if(!read){read=1;spec=getenv("BT3_DEFUSE_PREVIEW");}
 if(!spec||Port_NetActive()||sDefusePreviewState==2)return;
 if(sDefusePreviewState==1){

  if(sDefuse[0].stage||sFusionReceipts[0].state){sDefusePreviewTail=0;return;}
  if(++sDefusePreviewTail>=30){sDefusePreviewRec=0;sDefusePreviewState=2;fprintf((__acrt_iob_func(2)),"bt3: defuse preview: done\n");}
  return;
 }
 {static int calls;if(calls++%120==0)fprintf((__acrt_iob_func(2)),"bt3: defuse preview: waiting (sequence %d, fight updates %d, fighters %d, actor0 free %d, teams %d/%d)\n",
   BtlSeq_GetState(),sDefusePreviewTicks,BtlChar_GetCount(),BtlChar_GetCount()>0?BtlChar_IsFree(BtlChar_Get(0)):-1,Port_Team(0),BtlChar_GetCount()>2?Port_Team(2):-1);}
 if(BtlSeq_GetState()!=3)return;
 sscanf(spec,"%d,%d,%d",&at,&chara,&costume);
 if(++sDefusePreviewTicks<at)return;
 c=BtlChar_GetCount()>0?BtlChar_Get(0):0;if(!c||!BtlChar_IsFree(c))return;
 for(i=2;i<BtlChar_GetCount()&&i<12;i++)if(Port_Team(i)==Port_Team(0)){t=i;break;}
 if(t<0){fprintf((__acrt_iob_func(2)),"bt3: defuse preview: actor 0 has no ally (BT3_EXTRA_FIGHTERS=<chara>:0)\n");sDefusePreviewState=2;return;}
 r=&sFusionReceipts[0];r->slot=pf_rd(c,0x994);member=r->slot==1?2:1;
 pf_copy(r->leader,BtlMember_GetActive(c),0xA4);pf_copy(r->partner,BtlMember_GetActive(BtlChar_Get(t)),0xA4);
 if(chara>=0){pf_wr(r->leader,0,chara);pf_wr(r->leader,4,costume>=0?costume:0);}
 if(!Port_DefusePreviewLink(0,member,t)){sDefusePreviewState=2;return;}
 r->member=member;r->kind=0xF1;r->remaining=0;r->total=30*65536;r->state=1;
 sDefusePreviewState=1;sDefusePreviewRec=1;
 fprintf((__acrt_iob_func(2)),"bt3: defuse preview: actor%d merged into actor0 (member %d), original body %d costume %d\n",t,member,pf_rd(r->leader,0),pf_rd(r->leader,4));
}
# 29 "port/include/mod_fusion_native.inc" 2
typedef struct PortFusionControls {int active,slot,pad[2],ticks;} PortFusionControls;
static PortFusionControls sFusionControls[12];
extern int Port_FusionPartnerPad(int,int);
void Port_FusionControlsCapture(void *actor,int member){BtlActJChr *c=(BtlActJChr*)actor;int who=c->player,pad=Port_FusionPartnerPad(who,member);PortFusionControls *f;
 if(who<0||who>=12||Port_NetActive()||BattleReplay_IsActive())return;f=&sFusionControls[who];f->active=0;
 if(pad<0||pad>3||c->pad<0||c->pad>3||pad==c->pad)return;
 f->active=1;f->slot=pf_rd(c,0x994);f->pad[0]=c->pad;f->pad[1]=pad;f->ticks=0;
}
int Port_FusionControlPads(int who,int *move,int *attack){PortFusionControls *f;int mode,sec,turn;
 if(who<0||who>=12||Port_NetActive()||BattleReplay_IsActive())return 0;f=&sFusionControls[who];if(!f->active)return 0;
 mode=Port_Setting("coop_fusion_controls",0);sec=Port_Setting("coop_fusion_swap_seconds",10);if(sec<5)sec=5;if(sec>60)sec=60;turn=(f->ticks/(sec*30))&1;
 if(mode==4)turn=0;else if(mode==5)turn=1;
 if(mode==1||mode==2||mode==3){int role=mode==1?0:mode==2?1:turn;*move=f->pad[role];*attack=f->pad[role^1];}
 else *move=*attack=f->pad[turn];return 1;
}
int Port_FusionControlSeconds(int who){int sec;if(who<0||who>=12||!sFusionControls[who].active)return 0;sec=Port_Setting("coop_fusion_swap_seconds",10);if(sec<5)sec=5;if(sec>60)sec=60;return sec-(sFusionControls[who].ticks/30)%sec;}
void Port_FusionControlsTick(void){int i;for(i=0;i<12;i++)if(sFusionControls[i].active){BtlActJChr *c=i<BtlChar_GetCount()?BtlChar_Get(i):0;PortFusionControls *f=&sFusionControls[i];
 if(!c||pf_rd(c,0x994)!=f->slot){f->active=0;continue;}
 if(BtlMember_GetActiveGauge(c)->health<=0)continue;
 if(BtlSeq_GetState()==3&&!BtlChar_IsFrozen(c)&&!ChrCam_IsCutActive(c))f->ticks=(f->ticks+1)%108000;
}}
static void BergRoundReset(void);
void Port_FusionClockReset(void){BergRoundReset();extern void Port_FusionConsentReset(void);int i;Port_FusionConsentReset();for(i=0;i<12;i++){sFusionReceipts[i].state=0;sFusionControls[i].active=0;sDanceCooldown[i]=0;}pd_reset();}
int Port_FusionClockSeconds(int who){return who>=0&&who<12&&sFusionReceipts[who].state?((sFusionReceipts[who].remaining+65535)/65536+29)/30:0;}
int Port_FusionClockActive(int who){return who>=0&&who<12&&sFusionReceipts[who].state!=0;}
int Port_FusionClockProgress(int who){PortFusionReceipt*r;if(who<0||who>=12)return 0;r=&sFusionReceipts[who];return r->state&&r->total>0?(int)((long long)r->remaining*1000/r->total):0;}
void Port_FusionDrainSeconds(int who,int sec){
 if(who<0||who>=12||sec<=0||!sFusionReceipts[who].mega||sFusionReceipts[who].state!=1)return;
 long long cut=(long long)sec*30*65536;
 if(sFusionReceipts[who].remaining>cut)sFusionReceipts[who].remaining-=(int)cut;
 else sFusionReceipts[who].remaining=0;
}
void Port_FusionClockCapture(void *actor,int partner,int kind,int newChara){
 BtlActJChr *c=(BtlActJChr*)actor;int who=c->player,sec,cur;PortFusionReceipt *r;
 if(who<0||who>=12||Port_NetActive()||BattleReplay_IsActive()||!Port_Setting("fusion_duration_enabled",1))return;
 cur=newChara;

 if(kind!=0xF1&&!(kind==0xF2&&(cur==447||cur==371)))return;
 r=&sFusionReceipts[who];if(r->state||partner<0||partner>=5)return;
 r->slot=pf_rd(c,0x994);if(r->slot<0||r->slot>=5||r->slot==partner)return;
 sec=Port_Setting("fusion_duration_seconds",100);if(sec<1)sec=1;if(sec>300)sec=300;
 pf_copy(r->leader,BtlMember_GetActive(c),0xA4);pf_copy(r->partner,BtlMember_Get(c,partner),0xA4);
 r->mega=newChara>=330;r->member=partner;r->kind=kind;r->remaining=r->total=sec*30*65536;r->state=1;
 fprintf((__acrt_iob_func(2)),"bt3: fusion timer: actor%d dance committed, %d combat seconds\n",who,sec);
}
static int pf_rate(int chara){
 int tier=0,preset=Port_Setting("fusion_form_drain_preset",1);
 static const int penalties[3][6]={{0,5,10,15,20,25},{0,10,20,30,40,50},{0,20,35,50,60,70}};
 if(!Port_Setting("fusion_time_by_form",1))return 65536;
 switch(chara){
 case 49:case 52:case 53:case 216:case 220:case 225:case 235:case 448:case 450:case 471:case 487:case 616:case 618:tier=1;break;
 case 166:case 249:case 218:case 221:case 226:case 238:case 331:case 372:case 554:case 567:case 431:case 472:case 617:case 619:tier=2;break;
 case 50:case 149:case 172:case 219:case 222:case 229:case 239:case 342:case 598:case 432:case 473:case 488:tier=3;break;
 case 675:case 54:case 59:case 223:case 230:case 241:case 433:tier=4;break;
 case 676:case 384:case 430:tier=5;break;
 default:break;}
 {extern int Port_IsBeta25(void);if(Port_IsBeta25()&&chara!=49&&chara!=50&&chara!=52&&chara!=53&&chara!=54)tier=0;}

 if(preset<0||preset>2)preset=1;
 if(chara==676&&tier==5){static const int remaining[]={40,20,10};return (6553600+remaining[preset]/2)/remaining[preset];}
 return (6553600+(100-penalties[preset][tier])/2)/(100-penalties[preset][tier]);
}
void Port_FusionClockTick(void){
 int i,a;BtlActJChr *c;PortFusionReceipt *r;BtlActJGauge *g;
 pd_preview_tick();
 if(Port_NetActive()||BattleReplay_IsActive()||BtlSeq_GetState()!=3)return;
 for(i=0;i<BtlChar_GetCount()&&i<12;i++){
  c=BtlChar_Get(i);
  if(sDanceCooldown[i]>0&&c&&!BtlChar_IsFrozen(c)&&!ChrCam_IsCutActive(c)&&!Port_DefusionPresenting(i))sDanceCooldown[i]--;
 }
 for(i=0;i<BtlChar_GetCount()&&i<12;i++){
  r=&sFusionReceipts[i];if(r->state!=1&&r->state!=2&&r->state!=3)continue;c=BtlChar_Get(i);if(!c||pf_rd(c,0x994)!=r->slot)continue;g=BtlMember_GetActiveGauge(c);
  if(r->state==1&&!Port_Setting("fusion_duration_enabled",1))continue;
  if(g->health<=0){



   if(r->state==3){pf_cooldown_start(c->player,r->member);Port_ExtraFusionRelease(c->player,r->member,r->partner,c);sFusionControls[c->player].active=0;r->state=0;}
   else if(r->state==2){pd_end(&sDefuse[c->player]);r->state=1;}
   continue;
  }
  a=BtlAct_GetCurrent(c);


  if(r->state==3){
   if(!pd_release_now(c)&&(BtlChar_IsFrozen(c)||ChrCam_IsCutActive(c)||(a>=0xEC&&a<=0xF8)))continue;
   pf_cooldown_start(c->player,r->member);
   if(Port_ExtraFusionRelease(c->player,r->member,r->partner,c))pd_push(c,r->member);else pd_end(&sDefuse[c->player]);
   sFusionControls[c->player].active=0;r->state=0;
   fprintf((__acrt_iob_func(2)),"bt3: defusion: actor%d paired reveal after original placement restored\n",c->player);continue;
  }
  if(BtlChar_IsFrozen(c)||ChrCam_IsCutActive(c)||(a>=0xEC&&a<=0xF8))continue;

  if(r->state==1&&r->remaining>0){int rate=pf_rate(BtlMember_GetActive(c)->chara);r->remaining=r->remaining>rate?r->remaining-rate:0;}


  if(r->remaining||a>0x37||!BtlChar_IsFree(c))continue;
  if(!Port_ModelUsable(pf_rd(r->leader,0),pf_rd(r->leader,4),pf_rd(r->leader,0x60)))continue;
  r->hp=g->health;r->hpMax=pf_rd(g,4);r->ki=pf_rd(g,12);r->blast=pf_rd(g,20);
  c->form.index=-1;c->form.chara=pf_rd(r->leader,0);c->form.costume=pf_rd(r->leader,4);c->form.cost=0;
  c->form.kind=0;c->form.partner=-1;c->form.variant=pf_rd(r->leader,0x60);c->form.unk24=0;c->form.unk28=0;
  c->form.animChara=c->form.chara;c->form.unk1C=c->form.chara;c->form.voiceChara=c->form.chara;
  r->state=2;BtlAct_Request(c,0xEC);pd_begin(c);
  fprintf((__acrt_iob_func(2)),"bt3: fusion timer: actor%d expiry requesting native original-body reload\n",i);
 }
 pd_tick();
}
void Port_FusionClockOnReload(void *actor){
 BtlActJChr *c=(BtlActJChr*)actor;PortFusionReceipt *r;void *m,*p;int hp1,hp2,max1,max2,ki1,ki2,blast1,blast2;
 if(c->player<0||c->player>=12)return;r=&sFusionReceipts[c->player];
 if(r->state!=2||pf_rd(c,0x994)!=r->slot||BtlMember_GetActive(c)->chara!=pf_rd(r->leader,0))return;
 if(BtlMember_GetActiveGauge(c)->health<=0){r->state=0;return;}
 max1=pf_rd(r->leader,0x44);max2=pf_rd(r->partner,0x44);if(r->hpMax<1)r->hpMax=max1+max2;
 if(r->hpMax<1){r->state=0;return;}
 hp1=(int)((long long)r->hp*max1/r->hpMax);hp2=(int)((long long)r->hp*max2/r->hpMax);
 if(hp1<1)hp1=1;if(hp1>max1)hp1=max1;if(hp2<1)hp2=1;if(hp2>max2)hp2=max2;
 ki1=r->ki/2;ki2=r->ki-ki1;blast1=r->blast/2;blast2=r->blast-blast1;
 pf_wr(r->leader,0x40,hp1);pf_wr(r->partner,0x40,hp2);
 pf_wr(r->leader,0x4C,ki1);pf_wr(r->partner,0x4C,ki2);
 if(blast1>pf_rd(r->leader,0x58))blast1=pf_rd(r->leader,0x58);if(blast2>pf_rd(r->partner,0x58))blast2=pf_rd(r->partner,0x58);
 pf_wr(r->leader,0x54,blast1);pf_wr(r->partner,0x54,blast2);
 pf_wr(r->leader,0x5C,0);pf_wr(r->partner,0x5C,0);pf_wr(r->leader,0x74,0);pf_wr(r->partner,0x74,0);
 m=BtlMember_GetActive(c);p=BtlMember_Get(c,r->member);pf_copy(m,r->leader,0xA4);if(p)pf_copy(p,r->partner,0xA4);
 r->state=3;fprintf((__acrt_iob_func(2)),"bt3: defusion: actor%d original bodies loaded; waiting for native placement restore\n",c->player);
}



int Port_DefusionPresenting(int who){return who>=0&&who<12&&(sFusionReceipts[who].state>=2||sDefuse[who].stage!=0);}
# 1867 "/tmp/bt3-af-1213-gt/src/battle/btl_act_j.c" 2

# 1 "port/include/mod_cpu_tactics_native.inc" 1


# 1 "port/include/mod_cpu_form_tiers.inc" 1


extern int Port_Setting(const char *name, int defval);
extern int Port_ModelFileOk(int id);

static void ct_tier(int chara,int *family,int *tier){
    *family=0;*tier=-1;

    {
        extern int Port_IsBeta25(void),Port_Beta25Tier(int,int*,int*);
        if(Port_IsBeta25()){Port_Beta25Tier(chara,family,tier);return;}
        if(chara>=330&&chara<=450){
            switch(chara){

            case 408:*family=223;*tier=0;return;case 396:*family=223;*tier=1;return;case 397:*family=223;*tier=2;return;case 330:*family=223;*tier=3;return;

            case 440:*family=221;*tier=0;return;case 441:*family=221;*tier=1;return;
            case 442:*family=221;*tier=2;return;case 443:*family=221;*tier=3;return;case 411:*family=221;*tier=4;return;

            case 444:*family=215;*tier=0;return;case 406:*family=215;*tier=1;return;case 407:*family=215;*tier=2;return;

            case 445:*family=208;*tier=0;return;case 446:*family=208;*tier=1;return;

            case 447:*family=204;*tier=0;return;case 448:*family=204;*tier=1;return;
            case 449:*family=205;*tier=0;return;case 450:*family=205;*tier=1;return;

            case 418:*family=200;*tier=0;return;case 419:*family=200;*tier=1;return;case 420:*family=200;*tier=2;return;
            case 421:*family=200;*tier=3;return;case 332:*family=200;*tier=4;return;case 344:*family=200;*tier=5;return;
            case 363:*family=200;*tier=6;return;case 364:*family=200;*tier=6;return;
            case 422:*family=200;*tier=7;return;case 377:*family=200;*tier=8;return;case 401:*family=200;*tier=9;return;

            case 423:*family=201;*tier=0;return;case 346:*family=201;*tier=1;return;case 424:*family=201;*tier=2;return;
            case 347:*family=201;*tier=2;return;case 348:*family=201;*tier=3;return;case 349:*family=201;*tier=4;return;
            case 365:*family=201;*tier=4;return;case 366:*family=201;*tier=5;return;case 425:*family=201;*tier=6;return;

            case 426:*family=202;*tier=0;return;case 355:*family=202;*tier=1;return;case 357:*family=202;*tier=2;return;
            case 359:*family=203;*tier=0;return;case 360:*family=203;*tier=1;return;case 417:*family=203;*tier=2;return;

            case 331:*family=204;*tier=2;return;case 342:*family=204;*tier=4;return;case 430:*family=204;*tier=5;return;
            case 431:*family=205;*tier=2;return;case 432:*family=205;*tier=3;return;case 433:*family=205;*tier=4;return;
            case 384:*family=205;*tier=5;return;

            case 379:*family=206;*tier=0;return;case 380:*family=206;*tier=1;return;case 381:*family=206;*tier=2;return;case 382:*family=206;*tier=3;return;
            case 435:*family=207;*tier=0;return;case 436:*family=207;*tier=1;return;case 437:*family=207;*tier=2;return;
            case 438:*family=207;*tier=3;return;case 439:*family=207;*tier=4;return;
            case 350:*family=207;*tier=5;return;
            case 404:*family=207;*tier=6;return;
            case 354:*family=208;*tier=2;return;case 358:*family=208;*tier=5;return;
            case 351:*family=209;*tier=0;return;case 352:*family=209;*tier=1;return;
            case 367:*family=210;*tier=0;return;case 368:*family=210;*tier=1;return;
            case 369:*family=211;*tier=0;return;case 400:*family=211;*tier=1;return;case 370:*family=211;*tier=2;return;
            case 371:*family=212;*tier=0;return;case 372:*family=212;*tier=1;return;
            case 373:*family=213;*tier=0;return;case 374:*family=213;*tier=1;return;
            case 427:*family=214;*tier=0;return;case 378:*family=214;*tier=1;return;
            case 410:*family=216;*tier=0;return;case 416:*family=216;*tier=1;return;
            case 389:*family=217;*tier=0;return;case 390:*family=217;*tier=1;return;case 391:*family=217;*tier=2;return;
            case 394:*family=218;*tier=2;return;case 403:*family=218;*tier=3;return;case 405:*family=218;*tier=4;return;
            case 385:*family=219;*tier=0;return;case 386:*family=219;*tier=1;return;
            case 415:*family=220;*tier=0;return;case 388:*family=220;*tier=1;return;case 387:*family=220;*tier=2;return;
            default:return;
            }
        }
        if(chara>=451&&chara<=522){
            switch(chara){
            case 451:*family=240;*tier=0;return;case 455:*family=240;*tier=1;return;case 452:*family=240;*tier=2;return;case 453:*family=240;*tier=3;return;case 454:*family=240;*tier=4;return;case 456:*family=240;*tier=5;return;
            case 457:*family=241;*tier=0;return;case 458:*family=241;*tier=1;return;case 459:*family=241;*tier=2;return;case 460:*family=241;*tier=3;return;case 461:*family=241;*tier=4;return;
            case 463:*family=242;*tier=0;return;case 464:*family=242;*tier=1;return;
            case 465:*family=243;*tier=0;return;case 466:*family=243;*tier=1;return;
            case 467:*family=244;*tier=0;return;case 468:*family=244;*tier=1;return;
            case 470:*family=245;*tier=0;return;case 471:*family=245;*tier=1;return;case 472:*family=245;*tier=2;return;case 473:*family=245;*tier=3;return;
            case 474:*family=246;*tier=0;return;case 475:*family=246;*tier=1;return;case 476:*family=246;*tier=2;return;case 477:*family=246;*tier=3;return;
            case 478:*family=247;*tier=0;return;case 479:*family=247;*tier=1;return;case 480:*family=247;*tier=2;return;
            case 482:*family=248;*tier=0;return;case 483:*family=248;*tier=1;return;
            case 484:*family=249;*tier=0;return;case 485:*family=249;*tier=1;return;
            case 486:*family=250;*tier=0;return;case 487:*family=250;*tier=1;return;case 488:*family=250;*tier=2;return;
            case 489:*family=264;*tier=0;return;
            case 490:*family=265;*tier=0;return;
            case 491:*family=266;*tier=0;return;
            case 492:*family=251;*tier=0;return;case 493:*family=251;*tier=1;return;case 494:*family=251;*tier=2;return;
            case 495:*family=252;*tier=0;return;case 496:*family=252;*tier=1;return;
            case 497:*family=253;*tier=0;return;case 498:*family=253;*tier=1;return;
            case 499:*family=254;*tier=0;return;case 500:*family=254;*tier=1;return;case 501:*family=254;*tier=2;return;case 502:*family=254;*tier=3;return;
            case 504:*family=255;*tier=0;return;case 505:*family=255;*tier=1;return;
            case 506:*family=256;*tier=0;return;case 507:*family=256;*tier=1;return;case 508:*family=256;*tier=2;return;case 509:*family=256;*tier=3;return;
            case 510:*family=257;*tier=0;return;case 511:*family=257;*tier=1;return;
            case 514:*family=258;*tier=0;return;case 515:*family=258;*tier=1;return;
            case 516:*family=259;*tier=0;return;case 517:*family=259;*tier=1;return;case 518:*family=259;*tier=2;return;
            case 519:*family=260;*tier=0;return;case 520:*family=260;*tier=1;return;case 521:*family=260;*tier=2;return;
            default:return;
            }
        }
        if(chara>=523&&chara<=619){
            switch(chara){
            case 529:*family=261;*tier=0;return;case 530:*family=261;*tier=1;return;case 531:*family=261;*tier=2;return;case 532:*family=261;*tier=3;return;
            case 533:*family=262;*tier=0;return;case 534:*family=262;*tier=1;return;
            case 535:*family=263;*tier=0;return;case 536:*family=263;*tier=1;return;case 537:*family=263;*tier=2;return;case 538:*family=263;*tier=3;return;case 539:*family=263;*tier=4;return;
            case 555:*family=43;*tier=1;return;
            case 549:*family=208;*tier=2;return;case 556:*family=208;*tier=3;return;case 550:*family=208;*tier=4;return;
            case 551:*family=209;*tier=2;return;case 552:*family=210;*tier=2;return;case 553:*family=211;*tier=3;return;case 554:*family=212;*tier=2;return;
            case 557:*family=264;*tier=1;return;
            case 558:*family=265;*tier=1;return;
            case 559:*family=266;*tier=1;return;
            case 560:*family=4;*tier=1;return;
            case 561:*family=56;*tier=4;return;
            case 562:*family=248;*tier=2;return;
            case 563:*family=249;*tier=2;return;
            case 564:*family=14;*tier=3;return;
            case 565:*family=7;*tier=2;return;
            case 566:*family=6;*tier=2;return;
            case 567:*family=2;*tier=2;return;
            case 568:*family=36;*tier=1;return;
            case 569:*family=38;*tier=1;return;
            case 570:*family=45;*tier=1;return;
            case 571:*family=267;*tier=0;return;case 572:*family=267;*tier=1;return;
            case 573:*family=49;*tier=3;return;case 574:*family=49;*tier=4;return;case 575:*family=49;*tier=5;return;
            case 576:*family=268;*tier=0;return;case 577:*family=268;*tier=1;return;
            case 578:*family=269;*tier=0;return;case 579:*family=270;*tier=0;return;case 580:*family=271;*tier=0;return;
            case 581:*family=272;*tier=1;return;
            case 582:*family=273;*tier=1;return;
            case 583:*family=274;*tier=1;return;
            case 584:*family=275;*tier=1;return;
            case 585:*family=31;*tier=1;return;
            case 586:*family=276;*tier=0;return;case 587:*family=276;*tier=1;return;
            case 588:*family=277;*tier=1;return;
            case 589:*family=17;*tier=3;return;
            case 590:*family=35;*tier=1;return;
            case 591:*family=63;*tier=1;return;
            case 592:*family=64;*tier=1;return;
            case 593:*family=64;*tier=1;return;
            case 594:*family=65;*tier=1;return;
            case 595:*family=65;*tier=1;return;
            case 596:*family=41;*tier=3;return;
            case 597:*family=41;*tier=4;return;
            case 598:*family=204;*tier=3;return;

            case 599:*family=278;*tier=0;return;
            case 600:*family=279;*tier=0;return;
            case 601:*family=280;*tier=0;return;
            case 602:*family=281;*tier=0;return;case 603:*family=281;*tier=1;return;case 604:*family=281;*tier=2;return;
            case 605:*family=282;*tier=0;return;case 606:*family=282;*tier=1;return;
            case 607:*family=283;*tier=0;return;case 608:*family=283;*tier=1;return;
            case 609:*family=215;*tier=3;return;
            case 610:*family=218;*tier=0;return;case 611:*family=218;*tier=1;return;
            case 612:*family=284;*tier=0;return;
            case 613:*family=14;*tier=6;return;
            case 614:*family=62;*tier=4;return;
            case 615:*family=11;*tier=2;return;
            case 616:*family=285;*tier=0;return;case 617:*family=285;*tier=1;return;
            case 618:*family=286;*tier=0;return;case 619:*family=286;*tier=1;return;
            default:return;
            }
        }
    }
    if(Port_Setting("cpu_dbs_form_tiers", 1)){
        if(chara == 39){ *family=21; *tier=0; return; }
        if(chara == 40){ *family=21; *tier=1; return; }
        if(chara == 41){ *family=21; *tier=0; return; }
        if(chara == 42){ *family=21; *tier=2; return; }
        if(chara == 43){ *family=21; *tier=3; return; }
        if(chara == 233 && Port_ModelFileOk(233*10+1424)){ *family=11; *tier=5; return; }
        if((chara == 158 || chara == 213) && Port_ModelFileOk(158*10+1424)){
            *family=61; *tier=(chara==213)?1:0; return;
        }
        if((chara == 208 || chara == 209) && Port_ModelFileOk(208*10+1424)){
            *family=62; *tier=(chara==209)?1:0; return;
        }
        if((chara == 245 || chara == 251) && Port_ModelFileOk(245*10+1424)){
            *family=63; *tier=(chara==251)?1:0; return;
        }
    }

    switch(chara){
case 0:*family=8;*tier=0;break;
case 257:*family=258;*tier=0;break;
case 1:*family=9;*tier=0;break;
case 2:*family=9;*tier=1;break;
case 3:*family=4;*tier=0;break;
case 4:*family=4;*tier=1;break;
case 5:*family=4;*tier=2;break;
case 6:*family=4;*tier=3;break;
case 7:*family=11;*tier=0;break;
case 8:*family=11;*tier=1;break;
case 9:*family=11;*tier=3;break;
case 10:*family=11;*tier=4;break;
case 11:*family=12;*tier=0;break;
case 14:*family=13;*tier=0;break;
case 15:*family=13;*tier=1;break;
case 16:*family=13;*tier=2;break;
case 17:*family=14;*tier=0;break;
case 18:*family=14;*tier=1;break;
case 19:*family=14;*tier=2;break;
case 20:*family=15;*tier=0;break;
case 21:*family=14;*tier=4;break;
case 29:*family=16;*tier=0;break;
case 30:*family=16;*tier=1;break;
case 31:*family=17;*tier=0;break;
case 32:*family=17;*tier=1;break;
case 33:*family=17;*tier=2;break;
case 34:*family=5;*tier=0;break;
case 35:*family=5;*tier=1;break;
case 36:*family=5;*tier=2;break;
case 38:*family=19;*tier=3;break;
case 39:*family=20;*tier=0;break;
case 40:*family=20;*tier=1;break;
case 41:*family=21;*tier=0;break;
case 42:*family=21;*tier=1;break;
case 43:*family=21;*tier=2;break;
case 44:*family=6;*tier=0;break;
case 45:*family=6;*tier=1;break;
case 46:*family=7;*tier=0;break;
case 47:*family=7;*tier=1;break;
case 48:*family=2;*tier=0;break;
case 49:*family=2;*tier=1;break;
case 50:*family=2;*tier=3;break;
case 51:*family=3;*tier=0;break;
case 52:*family=3;*tier=1;break;
case 53:*family=1;*tier=1;break;
case 54:*family=1;*tier=5;break;
case 57:*family=10;*tier=0;break;
case 58:*family=27;*tier=0;break;
case 59:*family=3;*tier=5;break;
case 62:*family=28;*tier=0;break;
case 64:*family=29;*tier=0;break;
case 66:*family=30;*tier=0;break;
case 71:*family=31;*tier=0;break;
case 72:*family=32;*tier=0;break;
case 73:*family=33;*tier=0;break;
case 74:*family=34;*tier=0;break;
case 75:*family=35;*tier=0;break;
case 77:*family=36;*tier=0;break;
case 78:*family=36;*tier=1;break;
case 80:*family=38;*tier=0;break;
case 81:*family=39;*tier=0;break;
case 82:*family=40;*tier=0;break;
case 91:*family=41;*tier=0;break;
case 92:*family=41;*tier=1;break;
case 93:*family=41;*tier=2;break;
case 94:*family=41;*tier=5;break;
case 128:*family=277;*tier=0;break;
case 95:*family=41;*tier=6;break;
case 98:*family=37;*tier=0;break;
case 99:*family=37;*tier=0;break;
case 105:*family=42;*tier=0;break;
case 106:*family=42;*tier=1;break;
case 107:*family=42;*tier=2;break;
case 108:*family=42;*tier=3;break;
case 110:*family=1;*tier=0;break;
case 112:*family=43;*tier=0;break;
case 113:*family=43;*tier=1;break;
case 114:*family=43;*tier=2;break;
case 115:*family=43;*tier=3;break;
case 116:*family=43;*tier=4;break;
case 118:*family=44;*tier=0;break;
case 121:*family=45;*tier=0;break;
case 122:*family=19;*tier=0;break;
case 123:*family=46;*tier=0;break;
case 124:*family=46;*tier=1;break;
case 126:*family=47;*tier=0;break;
case 127:*family=47;*tier=1;break;
case 129:*family=48;*tier=0;break;
case 130:*family=48;*tier=1;break;
case 131:*family=49;*tier=0;break;
case 132:*family=49;*tier=1;break;
case 133:*family=49;*tier=2;break;
case 135:*family=50;*tier=0;break;
case 136:*family=50;*tier=1;break;
case 137:*family=51;*tier=0;break;
case 138:*family=51;*tier=1;break;
case 139:*family=28;*tier=1;break;
case 140:*family=52;*tier=0;break;
case 141:*family=52;*tier=1;break;
case 142:*family=52;*tier=2;break;
case 143:*family=52;*tier=3;break;
case 144:*family=53;*tier=0;break;
case 146:*family=54;*tier=0;break;
case 147:*family=54;*tier=1;break;
case 149:*family=3;*tier=3;break;
case 152:*family=55;*tier=0;break;
case 159:*family=56;*tier=0;break;
case 160:*family=56;*tier=1;break;
case 165:*family=15;*tier=1;break;
case 166:*family=3;*tier=2;break;
case 168:*family=55;*tier=1;break;
case 169:*family=11;*tier=4;break;
case 171:*family=27;*tier=1;break;
case 172:*family=1;*tier=3;break;
case 173:*family=44;*tier=1;break;
case 174:*family=35;*tier=1;break;
case 175:*family=38;*tier=1;break;
case 176:*family=33;*tier=1;break;
case 180:*family=12;*tier=1;break;
case 188:*family=36;*tier=1;break;
case 191:*family=30;*tier=1;break;
case 193:*family=34;*tier=1;break;
case 196:*family=45;*tier=1;break;
case 200:*family=4;*tier=4;break;
case 201:*family=53;*tier=1;break;
case 202:*family=5;*tier=4;break;
case 211:*family=40;*tier=1;break;
case 217:*family=49;*tier=4;break;
case 227:*family=29;*tier=1;break;
case 228:*family=31;*tier=1;break;
case 231:*family=8;*tier=1;break;
case 232:*family=15;*tier=2;break;
case 236:*family=19;*tier=2;break;
case 237:*family=5;*tier=3;break;
case 240:*family=19;*tier=1;break;
case 243:*family=39;*tier=1;break;
case 246:*family=32;*tier=1;break;
case 248:*family=49;*tier=3;break;
case 249:*family=1;*tier=2;break;
case 250:*family=14;*tier=5;break;
case 214:*family=57;*tier=0;break;
case 216:*family=57;*tier=1;break;
case 218:*family=57;*tier=2;break;
case 219:*family=57;*tier=3;break;
case 215:*family=58;*tier=0;break;
case 220:*family=58;*tier=1;break;
case 221:*family=58;*tier=2;break;
case 222:*family=58;*tier=3;break;
case 223:*family=58;*tier=5;break;
case 224:*family=59;*tier=0;break;
case 225:*family=59;*tier=1;break;
case 226:*family=59;*tier=2;break;
case 229:*family=59;*tier=3;break;
case 230:*family=59;*tier=5;break;
case 234:*family=60;*tier=0;break;
case 235:*family=60;*tier=1;break;
case 238:*family=60;*tier=2;break;
case 239:*family=60;*tier=3;break;
case 241:*family=60;*tier=5;break;
case 244:*family=16;*tier=5;break;
case 213:*family=213;*tier=0;break;
case 245:*family=213;*tier=1;break;
case 291:*family=291;*tier=0;break;case 292:*family=291;*tier=1;break;case 293:*family=291;*tier=2;break;case 294:*family=291;*tier=3;break;
case 295:*family=41;*tier=7;break;
case 309:*family=16;*tier=1;break;case 310:*family=16;*tier=3;break;case 311:*family=16;*tier=1;break;case 318:*family=16;*tier=4;break;
case 312:*family=20;*tier=2;break;case 313:*family=20;*tier=3;break;
case 314:*family=33;*tier=1;break;case 315:*family=33;*tier=2;break;case 199:*family=33;*tier=3;break;case 329:*family=33;*tier=4;break;
case 163:*family=56;*tier=2;break;case 281:*family=56;*tier=3;break;
case 161:*family=61;*tier=0;break;case 302:*family=61;*tier=1;break;case 303:*family=61;*tier=2;break;case 304:*family=61;*tier=3;break;case 305:*family=61;*tier=4;break;
case 170:*family=62;*tier=0;break;case 306:*family=62;*tier=1;break;case 307:*family=62;*tier=2;break;case 308:*family=62;*tier=3;break;
case 620:*family=287;*tier=0;break;case 621:*family=287;*tier=1;break;case 622:*family=287;*tier=2;break;case 623:*family=287;*tier=3;break;
case 190:*family=63;*tier=0;break;case 328:*family=63;*tier=1;break;
case 323:*family=64;*tier=0;break;case 326:*family=64;*tier=1;break;
case 324:*family=65;*tier=0;break;case 327:*family=65;*tier=1;break;
case 22:*family=66;*tier=0;break;case 23:*family=66;*tier=1;break;case 24:*family=66;*tier=2;break;
case 25:*family=272;*tier=0;break;case 26:*family=274;*tier=0;break;case 27:*family=273;*tier=0;break;case 28:*family=275;*tier=0;break;
case 97:*family=97;*tier=0;break;
case 296:*family=97;*tier=1;break;case 297:*family=97;*tier=2;break;case 298:*family=97;*tier=3;break;case 299:*family=97;*tier=4;break;
default:break;}}
# 4 "port/include/mod_cpu_tactics_native.inc" 2
# 1 "port/include/mod_power_ratio.h" 1



static int PU_AtLeastPercent(long long value,long long reference,int percent){
 if(value<0||reference<=0||percent<0)return 0;
 return (__int128)value*100 >= (__int128)reference*percent;
}

// Impartial Beerus is appended by __wrap_Port_FightExtras. Never filter a character ID.
extern int BulmaGuest(int),Port_StoryActive(void);
static int ctRoster(void){
 int n=BtlChar_GetCount();
 return n>2 && BulmaGuest(n-1) ? n-1 : n;
}
static long long ctAddPower(long long a,long long b){
 return b>0 && a>9223372036854775807LL-b ? 9223372036854775807LL : a+b;
}
typedef struct {float x,y,z;int ki,target,charge;} CtStill;
static CtStill ctStill[16];
static int ctWait(int i,int ticks,float *pos,int target,int ki,int charge){
 CtStill *s=&ctStill[i];
 float x=pos[0]-s->x,y=pos[1]-s->y,z=pos[2]-s->z;
 /* Retargeting another living enemy is not movement. Keep the
    watchdog running while the fighter remains in the same spot. */
 s->target=target;
 if(!ticks||s->charge!=charge||x*x+y*y+z*z>4.f||(charge&&ki>s->ki)){
  s->x=pos[0];s->y=pos[1];s->z=pos[2];s->ki=ki;s->target=target;s->charge=charge;
  return 1;
 }
 return ticks<600?ticks+1:ticks;
}
# 5 "port/include/mod_cpu_tactics_native.inc" 2
extern int Port_TargetHuman(int),Port_Team(int),Port_CamTarget(int),Battle_GetMode(void),Port_ModesFight(void);
extern s32 BtlChar_IsFree(BtlActJChr *c);
extern int Port_IsFormAllowed(int currentChara, int costume, int targetChara);
extern void BtlAct_SetQueue(BtlActJChr *c, u32 slot, s32 id);






static void ct_brain_tick(void);static void ct_brain_reset(void);static int ct_window_open(int);
extern int Port_IsEnemy(int,int);
typedef struct CpuTacticsState {int age,nextEval,nextTransform,lastHp,chara;int target,formAge,formChara,lastBaseSlot,reverts;unsigned triedSlot;int failDest,failFrom,failCount,staminaHold;} CpuTacticsState;
static CpuTacticsState sCpuTactics[16];
static unsigned sCpuPolicyLogged;
static int sCpuFusionEval[16],sCpuFusionChoice[16];
static int sCpuFuryTicks[16],sCpuPrideTicks[16],sCpuLastHp[16];
static int sBt4FatigueTicks[16],sBt4BlastCooldown[16],sBt4EvadeSince[16],sBt4EvadeHp[16];
static int sCpuRetreatCooldown[16],sCpuComboRescueCooldown[16];
static int sCpuAssistCooldown[16];
static int sCpuPatternNoteAction[16],sCpuPatternNoteHp[16],sCpuPatternNoteTime[16];
static int sCpuAntiPatternCount[16],sCpuAntiPatternTicks[16];
static int sEnemyLastAction[16],sEnemyActionRepeat[16],sCpuAnticipateCooldown[16];
static int sCpuDominanceCooldown[16];
static int sCpuDesperationStockCd[16];
static int sCpuStallTicks[16];
static int sCpuHpWindow[16],sCpuHpWindowAge[16];
static int sCpuClashCooldown[16];
static int sCpuGrabCooldown[16];
static int sCpuSkillMechCd[16];


static int sCpuChain[16];


extern long long Port_ActorEffectivePower(int);
extern int Port_FormStaminaOf(int),Port_FormDrainActive(int),Port_ActorEgo(int),Port_ActorZenkai(int),Port_ActorBrolyFury(int),Port_ActorMoroStacks(int),Port_HitTimeSkipReady(int);
extern int Port_CpuSkillRegenWant(int),Port_CpuGohanRageWant(int),Port_ActorNeedsGrabCopy(int);


extern int Port_ClashActorBusy(int);
extern s32 BtlMember_SetSwitchTarget(BtlActJChr*,s32);
static int sCpuStaminaCd[16],sCpuStaminaChargeNext[16];
static int sCpuGrabFails[16],sCpuGrabPending[16],sCpuGrabPendHp[16],sCpuGrabBackoff[16];
static int sCpuHitTsCd[16],sCpuHitFollow[16],sCpuHitLastEAct[16];
static int sCpuRegenChara[16];
static int ct_broly_kind(int cid){if(Port_IsBeta25())return cid==217?2:(cid>=214&&cid<=216)?1:0;if(cid==133||cid==518||cid==573||cid==574||cid==575||cid==382)return 2;return (cid==131||cid==132||cid==516||cid==517||cid==248||cid==379||cid==380||cid==381)?1:0;}
static int ct_is_moro(int cid){return Port_IsBeta25()?(cid>=224&&cid<=226):(cid>=389&&cid<=391);}


static int ct_skill_ok(BtlActJChr *c,int who,int slot){
 if(!BtlAct_CanUseSkill(c,slot))return 0;
 if(slot==1&&who>=0&&who<16&&Port_Setting("cpu_skill_smart",1)){BtlActJMember *m=BtlMember_GetActive(c);
  if(Port_CpuSkillRegenWant(who)){if(m)sCpuRegenChara[who]=m->chara+1;return 0;}
  if(m&&sCpuRegenChara[who]==m->chara+1)return 0;}
 return 1;
}

static int ct_broly_damp(int who,int cid){int f;if(!Port_Setting("cpu_skill_smart",1)||!ct_broly_kind(cid))return 100;f=Port_ActorBrolyFury(who);if(f<0)f=0;if(f>200)f=200;return 10000/(100+f);}
static int ct_stamina_low(int who,int ki){int st;if(!Port_Setting("cpu_stamina_care",1)||!Port_Setting("form_exhaustion_enabled",1)||!Port_FormDrainActive(who))return 0;st=Port_FormStaminaOf(who);return st>=0&&(st<40000||ki<5000);}


static void ct_grab_attempt(int gi,int tgt){BtlActJChr *en=(tgt>=0&&tgt<ctRoster())?BtlChar_Get(tgt):0;BtlActJGauge *eg=en?BtlMember_GetActiveGauge(en):0;
 if(gi<0||gi>=16)return;
 if(sCpuGrabPending[gi]>0&&++sCpuGrabFails[gi]>=6){sCpuGrabFails[gi]=0;sCpuGrabPending[gi]=0;sCpuGrabBackoff[gi]=300;fprintf((__acrt_iob_func(2)),"bt3: cpu grab: actor%d gives up grabbing for 300 ticks (10 s)\n",gi);return;}
 sCpuGrabPending[gi]=75;sCpuGrabPendHp[gi]=eg?eg->health:0;}
static int ct_is_bonded(int fa, int fb) {
    if (!fa || !fb) return 0;
    if (fa == fb) return 1;

    int aG = (fa==4||fa==8||fa==9||fa==11||fa==12||fa==13||fa==14||fa==16||fa==200||fa==221||fa==223||
              fa==240||fa==243||fa==244||fa==246||fa==247||fa==248||fa==250||fa==251||fa==255);
    int bG = (fb==4||fb==8||fb==9||fb==11||fb==12||fb==13||fb==14||fb==16||fb==200||fb==221||fb==223||
              fb==240||fb==243||fb==244||fb==246||fb==247||fb==248||fb==250||fb==251||fb==255);
    if (aG && bG) return 1;


    int aV = (fa==2||fa==3||fa==6||fa==7||fa==5||fa==17||fa==20||fa==201||fa==204||fa==208||
              fa==241||fa==245||fa==247||fa==249||fa==254||fa==256||fa==257||fa==287);
    int bV = (fb==2||fb==3||fb==6||fb==7||fb==5||fb==17||fb==20||fb==201||fb==204||fb==208||
              fb==241||fb==245||fb==247||fb==249||fb==254||fb==256||fb==257||fb==287);
    if (aV && bV) return 1;
    if ((fa==15 && (fb==13||fb==14||fb==221)) || (fb==15 && (fa==13||fa==14||fa==221))) return 1;
    if ((fa==205 && fb==1) || (fb==205 && fa==1)) return 1;
    if ((fa==253 && fb==246) || (fb==253 && fa==246)) return 1;
    if ((fa==248 && fb==249) || (fb==248 && fa==249)) return 1;
    return 0;
}
static int ct_is_proud(int f) { return (f==2||f==3||f==6||f==7||f==15||f==201||f==241||f==245||f==254||f==256||f==259); }
int Port_CpuPrideActive(int who) { return who>=0 && who<16 && sCpuPrideTicks[who]>0; }
static int ct_read(const void *p,int o){return *(const int*)((const unsigned char*)p+o);}
void Port_CpuTacticsReset(void){int i;sCpuPolicyLogged=0;for(i=0;i<16;i++)sCpuGrabCooldown[i]=0;for(i=0;i<16;i++){sCpuTactics[i].age=sCpuTactics[i].nextEval=sCpuTactics[i].nextTransform=sCpuTactics[i].lastHp=0;sCpuTactics[i].chara=-1;sCpuTactics[i].target=-1;sCpuTactics[i].formAge=0;sCpuTactics[i].formChara=-1;sCpuTactics[i].lastBaseSlot=0;sCpuTactics[i].reverts=0;sCpuTactics[i].triedSlot=0;sCpuTactics[i].failDest=sCpuTactics[i].failFrom=-1;sCpuTactics[i].failCount=0;sCpuTactics[i].staminaHold=0;sCpuFusionEval[i]=sCpuFusionChoice[i]=sCpuChain[i]=0;sCpuFuryTicks[i]=sCpuPrideTicks[i]=sCpuLastHp[i]=sBt4FatigueTicks[i]=sBt4BlastCooldown[i]=sBt4EvadeSince[i]=sBt4EvadeHp[i]=sCpuRetreatCooldown[i]=sCpuComboRescueCooldown[i]=sCpuAssistCooldown[i]=sCpuPatternNoteAction[i]=sCpuPatternNoteHp[i]=sCpuPatternNoteTime[i]=sCpuAntiPatternCount[i]=sCpuAntiPatternTicks[i]=sEnemyLastAction[i]=sEnemyActionRepeat[i]=sCpuAnticipateCooldown[i]=sCpuDominanceCooldown[i]=sCpuDesperationStockCd[i]=sCpuStallTicks[i]=sCpuHpWindow[i]=sCpuHpWindowAge[i]=sCpuClashCooldown[i]=sCpuSkillMechCd[i]=0;sCpuStaminaCd[i]=sCpuStaminaChargeNext[i]=sCpuGrabFails[i]=sCpuGrabPending[i]=sCpuGrabPendHp[i]=sCpuGrabBackoff[i]=sCpuHitTsCd[i]=sCpuHitFollow[i]=sCpuHitLastEAct[i]=sCpuRegenChara[i]=0;}ct_brain_reset();}

static int ct_gate(void){return !Port_NetActive()&&!BattleReplay_IsActive()&&BtlSeq_GetState()==3&&(Battle_GetMode()!=1||Port_Setting("cpu_tactics_story",0))&&Battle_GetMode()!=5&&Battle_GetMode()!=6&&Port_ModesFight()!=3;}
# 130 "port/include/mod_cpu_tactics_native.inc"
enum{CT_RUSHER=0,CT_BALANCED=1,CT_ZONER=2};
extern int BtlChar_FrameMod(int);
extern s32 BtlMember_IsKiFull(BtlActJChr*);
extern s32 BtlAiMgr_GetLevel(s32);
extern int Port_IsFormExhausted(int);
extern int Port_SpecialCopiedChara(int);


extern int Port_ActorBergamoStacks(int),Port_ActorGanosGrowth(int),Port_ActorIsGiant(int),Port_ActorGomahAdapt(int),Port_WasActorExhausted(int);
typedef struct CtBrain{
 unsigned holdButtons,press;int holdStart,holdUntil,holdFlags,holdHp,holdTgt,pressStart,pressEnd;
 int sensed,tgt,eAct,eLastAct,eChara,eHpPct,hpPct,eDownAt;float d,lastD,closing;
 int winKind,winOpen,winClose,winNew;
 int reactKind,reactDue,defSeenAct,defSeenTgt;
 int hpMark,hpMarkAt,adrenUntil;
 int histAct[4],histAt[4],histPos,lastEvade,evadeRun;
 int foeEvade[4];
 int persChara,aggr,caution,baseAggr,baseCaution;
 int plan,planUntil,comboAt,comboHp;
 int hurtBy[3],lastHp;
 int trait,mood,moodState,moodTick,lastEHpPct,lastOwnPct,planLock;
 int rivHurt[16][3],rivEvade[16][4];
 int defenseCd,punishCd,spacingCd,breathCd,maxPowerCd,tagCd,charCd,backoffPhase,backoffAt,hitDue,tfWait,fuWait,enemyTfUntil,beamSide,sideStep;
} CtBrain;
static CtBrain sCtB[16];
static int ct_now(void){return BtlChar_FrameMod(0x7fffffff);}

static int ct_due(int at){int now=ct_now();return now>=at||at-now>3000;}
static float ct_sqrtf(float x){float r;int k;if(x<=0x0p0f)return 0x0p0f;r=x>0x800000p-23f?x*0x800000p-24f:0x800000p-23f;for(k=0;k<24;k++)r=0x800000p-24f*(r+x/r);return r;}


static unsigned ct_mix(unsigned s){s^=s<<13;s^=s>>17;s^=s<<5;return s;}
static unsigned ct_rng(int who,unsigned salt){unsigned s=(unsigned)ct_now()*0x9E3779B1u^(unsigned)(who+1)*0x45d9f3bu^salt*0x27d4eb2du^0xA511E9B3u;if(!s)s=0x6b43a9b5u;s=ct_mix(s);s=ct_mix(s);return ct_mix(s);}
static int ct_rand(int who,unsigned salt,int n){return n>0?(int)(ct_rng(who,salt)%(unsigned)n):0;}
static int ct_chance(int who,unsigned salt,int pct){if(pct>=100)return 1;if(pct<=0)return 0;return ct_rand(who,salt,100)<pct;}

static int ct_jit(int who,unsigned salt,int cd){if(Port_Setting("cpu_reaction_humanize",1)<=0)return cd;return cd*(75+ct_rand(who,salt^0x51u,51))/100;}
static int ct_in_hitstun(int a){return a>=193&&a<=235;}
static int ct_is_down(int a){return (a>=205&&a<=229)||(a>=0xE1&&a<=0xE5);}
static int ct_idle_act(int a){return a==0||a==7||a==10||a==11||a==12||a==13;}
static int ct_melee_act(int a){return BtlAct_IsAttackId(a)||a==0x34||a==0x2B||a==0x2C;}
static int ct_cheats(void){return Port_Setting("cpu_resource_cheats",0)!=0;}



static int ct_level(int i){int l;if(i<0||i>=16)return 13;l=BtlAiMgr_GetLevel(i);if(l<0)return 13;return l>29?29:l;}
static int ct_md(int i){int m=Port_Setting("cpu_very_hard_mode",0);if(m>=2)return 1;if(m==1&&!(Port_ModesFight()!=2&&Port_Team(i)==Port_Team(0)))return 1;return ct_level(i)>=29;}

static int ct_band(int i){int l;if(ct_md(i))return 4;l=ct_level(i);return l>=21?3:l>=13?2:l>=6?1:0;}
static int ct_band_pct(int i){static const int p[5]={10,50,65,80,100};return p[ct_band(i)];}
static int ct_allow(int i,unsigned salt){return ct_chance(i,salt,ct_band_pct(i));}

static int ct_legacy_allow(int i,unsigned salt){return ct_band(i)>=2||ct_allow(i,salt);}



extern const char *Port_CharaName(int);






typedef struct{const char *k;signed char a,c,t;}CtStyle;
static const CtStyle kCtStyles[]={
 {"gotenks",80,18,0},{"goten",76,22,0},{"broly",85,15,8},{"kale",85,15,8},{"kefla",72,30,8},{"caulifla",74,28,2},{"hildegarn",85,10,8},
 {"janemba",78,22,8},{"buu",76,18,8},{"boo",76,18,8},{"nappa",80,20,8},{"raditz",70,30,2},{"turles",72,30,2},{"bardock",72,30,0},
 {"black",70,35,2},{"zamas",62,28,2},{"vegetto",70,40,2},{"gogeta",70,40,0},{"vegeta",78,30,2},{"jiren",62,50,4},{"toppo",60,50,2},
 {"hit",40,70,4},{"piccolo",45,62,1},{"cell",58,48,1},{"freezer",55,45,1},{"frieza",55,45,1},{"cooler",62,42,2},{"frost",50,50,1},
 {"goku",66,40,0},{"kakarotto",66,40,0},{"gohan",55,50,0},{"trunks",65,45,0},{"krilin",40,66,1},{"krillin",40,66,1},
 {"tenshinhan",48,60,1},{"yamcha",62,35,0},{"roshi",35,72,4},{"mestre",35,72,4},{"whis",30,80,4},{"vados",30,80,4},
 {"bills",52,55,4},{"beerus",52,55,4},{"moro",50,55,4},{"ganos",62,32,8},{"bergamo",70,32,8},{"gomah",58,45,2},{"tapion",45,60,4},
 {"paragus",50,55,0},{"tarble",40,60,1},{"videl",60,40,0},{"pan",60,40,0},{"uub",62,42,0},{"cabba",62,45,0},{"gamma",58,48,1},
 {"androide",55,50,1},{"android",55,50,1},{"majin",72,25,0}
};
static int ct_alpha(char ch){return (ch>='a'&&ch<='z')||(ch>='A'&&ch<='Z');}
static int ct_word_has(const char *n,const char *k){int i,j;
 for(i=0;n[i];i++){if(i>0&&ct_alpha(n[i-1]))continue;
  for(j=0;k[j];j++){char ch=n[i+j];if(ch>='A'&&ch<='Z')ch=(char)(ch-'A'+'a');if(ch!=k[j])break;}
  if(!k[j]&&!ct_alpha(n[i+j]))return 1;}
 return 0;}
static int ct_style(int cid,int *a,int *c,int *t){const char *n=Port_CharaName(cid);unsigned k;
 if(!n||!n[0])return 0;
 for(k=0;k<sizeof(kCtStyles)/sizeof(kCtStyles[0]);k++)if(ct_word_has(n,kCtStyles[k].k)){*a=kCtStyles[k].a;*c=kCtStyles[k].c;*t=kCtStyles[k].t;return 1;}
 return 0;}

static void ct_personality(int who,int cid){
 CtBrain *s=&sCtB[who];unsigned h;int f=0,t=0;
 if(s->persChara==cid+1)return;s->persChara=cid+1;
 if(!Port_Setting("cpu_personality",1)){s->aggr=s->baseAggr=60;s->caution=s->baseCaution=40;return;}
 h=ct_mix(ct_mix((unsigned)(cid+1)*0x2545F491u^(unsigned)(who+1)*0x9E3779B1u^0x5bd1e995u));
 {int sa,sc,st=0;s->trait=0;
  if(ct_style(cid,&sa,&sc,&st)){s->trait=st;
   s->aggr=sa+(int)(h%11u)-5;h=ct_mix(h);s->caution=sc+(int)(h%11u)-5;
   if(s->aggr<10)s->aggr=10;if(s->aggr>95)s->aggr=95;if(s->caution<5)s->caution=5;if(s->caution>90)s->caution=90;
   fprintf((__acrt_iob_func(2)),"bt3: cpu style: actor%d chara%d aggr%d caution%d trait%d\n",who,cid,s->aggr,s->caution,s->trait);
  }else{
   s->aggr=40+(int)(h%41u);h=ct_mix(h);s->caution=20+(int)(h%41u);
   ct_tier(cid,&f,&t);if(ct_is_proud(f)){s->aggr+=10;if(s->aggr>90)s->aggr=90;}
  }}
 s->baseAggr=s->aggr;s->baseCaution=s->caution;s->plan=0;s->planUntil=0;
}

static int ct_is_hakai(int cid){return !Port_IsBeta25()&&(cid==429||cid==374||cid==600);}
static int ct_is_bergamo(int cid){return !Port_IsBeta25()&&(cid==607||cid==608);}
static int ct_is_gomah(int cid){return !Port_IsBeta25()&&(cid==260||cid==287||cid==289);}
static int ct_arch_of(int cid){
 if(ct_broly_kind(cid))return CT_RUSHER;
 if(Port_IsBeta25())return CT_BALANCED;
 if(cid==599||cid==601||(cid>=602&&cid<=604)||(cid>=435&&cid<=439))return CT_ZONER;
 if(cid==600||cid==429||cid==373||cid==374||cid==427||cid==378||cid==607||cid==608||cid==609||cid==610||cid==611||cid==496)return CT_RUSHER;
 return CT_BALANCED;
}
static int ct_arch(int who,int cid){
 int a=ct_arch_of(cid);
 if(!Port_Setting("cpu_character_ai",1))return a;
 if(ct_is_moro(cid))return Port_ActorMoroStacks(who)>=200?CT_RUSHER:CT_BALANCED;
 if(cid==545){int cc=Port_SpecialCopiedChara(who);if(cc>0&&cc!=545)return ct_arch_of(cc);}
 if(ct_is_bergamo(cid))return Port_ActorBergamoStacks(who)>=40?CT_RUSHER:CT_BALANCED;
 if(ct_is_gomah(cid))return Port_ActorGomahAdapt(who)>=120?CT_RUSHER:CT_BALANCED;
 if(!Port_IsBeta25()&&cid==606){int gr=Port_ActorGanosGrowth(who);return gr<30?CT_ZONER:gr>=60?CT_RUSHER:CT_BALANCED;}
 if(cid==425&&Port_ActorEgo(who)>=80)return CT_RUSHER;
 if((cid==426||cid==355||cid==357)&&Port_ActorZenkai(who)>=50)return CT_RUSHER;
 return a;
}

static void ct_pref_range(int who,int cid,float *lo,float *hi){
 int a=ct_arch(who,cid);
 if(a==CT_RUSHER){*lo=0x800000p-20f;*hi=0xf00000p-20f;}else if(a==CT_ZONER){*lo=0x8c0000p-18f;*hi=0xf00000p-18f;}else{*lo=0xf00000p-20f;*hi=0xf00000p-19f;}
 if(Port_ActorIsGiant(who)){*lo*=0xccccccp-23f;*hi*=0xccccccp-23f;}
}




static int ct_reaction_delay(int who,int *miss){
 static const int lo[5]={20,16,12,8,5},hi[5]={34,28,22,15,11},mp[5]={65,50,35,20,10};
 int mode=Port_Setting("cpu_reaction_humanize",1),b,l,h,m,d;CtBrain *s=&sCtB[who];
 if(miss)*miss=0;
 if(mode<=0)return 0;
 b=ct_band(who);l=lo[b];h=hi[b];m=mp[b];
 if(mode>=2){l=l*3/2;h=h*3/2;m+=10;}
 if(s->adrenUntil&&!ct_due(s->adrenUntil)){l=3;h=6;}
 d=l+ct_rand(who,0x7E1u,h-l+1);
 if(s->hpPct<50)d+=(50-s->hpPct)/10;
 if(s->plan==4&&b<4){d+=2;m+=10;}
 if(miss)*miss=ct_chance(who,0x7E2u,m);
 return d;
}


static int ct_is_evasive(int a){return a==0x1B||a==0x1C||a==0x1D||(a>=0x20&&a<=0x24)||a==0x33;}
static int ct_act_ok(int who,int act){
 CtBrain *s;int k,n=0,now;
 if(act>=0x25&&act<=0x2A)return 0;
 if(who<0||who>=16)return 1;s=&sCtB[who];now=ct_now();
 if(Port_Setting("cpu_reaction_humanize",1)>0&&ct_is_evasive(act)&&s->lastEvade==act&&s->evadeRun>=2)return 0;
 if(Port_Setting("cpu_personality",1)){for(k=0;k<4;k++)if(s->histAct[k]==act+1&&now-s->histAt[k]>=0&&now-s->histAt[k]<150)n++;if(n>=2)return 0;}
 return 1;
}
static void ct_note(int who,int act){
 CtBrain *s;if(who<0||who>=16)return;s=&sCtB[who];
 s->histAct[s->histPos&3]=act+1;s->histAt[s->histPos&3]=ct_now();s->histPos=(s->histPos+1)&3;
 if(ct_is_evasive(act)){if(s->lastEvade==act)s->evadeRun++;else{s->lastEvade=act;s->evadeRun=1;}}
}
static int ct_queue(BtlActJChr *c,int who,int act){if(!ct_act_ok(who,act))return 0;BtlAct_SetQueue(c,0,act);ct_note(who,act);return 1;}

static int ct_hold_active(int who){CtBrain *s;int now;if(who<0||who>=16)return 0;s=&sCtB[who];now=ct_now();
 return (s->holdButtons&&now<s->holdUntil&&now>=s->holdStart)||(s->press&&now<s->pressEnd);}
static int ct_holding(int who,unsigned b){CtBrain *s;if(who<0||who>=16)return 0;s=&sCtB[who];return (s->holdButtons&b)&&!ct_due(s->holdUntil);}
static void ct_hold_cancel(int who){if(who<0||who>=16)return;sCtB[who].holdButtons=0;sCtB[who].press=0;sCtB[who].pressEnd=0;}



static int ct_hold(int who,unsigned buttons,int minF,int maxF,int flags){
 CtBrain *s;BtlActJChr *c;BtlActJGauge *g;int now;
 if(who<0||who>=16||!buttons||!Port_Setting("cpu_input_hold",1))return 0;
 if(minF<1)minF=1;if(maxF>300)maxF=300;if(minF>maxF)minF=maxF;
 s=&sCtB[who];now=ct_now();
 s->holdButtons=buttons;s->holdStart=now;s->holdUntil=now+minF+ct_rand(who,0x401u^buttons,maxF-minF+1);s->holdFlags=flags;
 c=who<ctRoster()?BtlChar_Get(who):0;g=c?BtlMember_GetActiveGauge(c):0;s->holdHp=g?g->health:0;s->holdTgt=Port_CamTarget(who);
 return 1;
}

static int ct_press_after(int who,unsigned buttons,int count,int delay){
 CtBrain *s;int now;
 if(who<0||who>=16||!buttons||count<=0||!Port_Setting("cpu_input_hold",1))return 0;
 if(delay<0)delay=0;if(delay>60)delay=60;if(count>20)count=20;
 s=&sCtB[who];now=ct_now();s->press=buttons;s->pressStart=now+delay;s->pressEnd=s->pressStart+count*2;
 return 1;
}
static int ct_press(int who,unsigned buttons,int count){return ct_press_after(who,buttons,count,0);}
static int ct_threat(int who){CtBrain *s=&sCtB[who];
 if(!s->sensed||s->tgt<0)return 0;
 if(s->d<=0xc80000p-19f&&(ct_melee_act(s->eAct)||BtlAct_IsTechniqueId(s->eAct)))return 1;
 return s->closing>0xccccccp-24f&&s->d<0xf00000p-19f;}


void Port_CpuInputOverlay(int objId,unsigned *buttons,float *sx,float *sy){
 int i,n,who=-1,now,act;CtBrain *s;BtlActJChr *c;BtlActJGauge *g;
 if(!buttons)return;
 n=ctRoster();
 for(i=0;i<n&&i<16;i++){BtlActJChr *o=BtlChar_Get(i);if(o&&ct_read(o,0xC)==objId){who=i;break;}}
 if(who<0)return;
 s=&sCtB[who];if(!s->holdButtons&&!s->press)return;
 if(!Port_Setting("cpu_input_hold",1)||!ct_gate()||Port_TargetHuman(who)){ct_hold_cancel(who);return;}
 c=BtlChar_Get(who);g=c?BtlMember_GetActiveGauge(c):0;
 if(!c||!g||g->health<=0||BtlChar_IsFrozen(c)||ChrCam_IsCutActive(c)||Port_ClashActorBusy(who)){ct_hold_cancel(who);return;}
 now=ct_now();act=BtlAct_GetCurrent(c);
 if(act>=0xE1&&act<=0xE5){ct_hold_cancel(who);return;}
 if(ct_in_hitstun(act)){

  int maxHp=ct_read(g,4);
  if(!(s->holdButtons&0x1u)||act==0xEA||g->health<s->holdHp-(maxHp>0?maxHp/50:0)){ct_hold_cancel(who);return;}
 }
 if(s->holdButtons){
  int drop=0;
  if(now>=s->holdUntil||now<s->holdStart||s->holdUntil-s->holdStart>300)drop=1;
  else if((s->holdFlags&4)&&g->health<s->holdHp)drop=1;
  else if((s->holdFlags&2)&&BtlMember_IsKiFull(c))drop=1;
  else if((s->holdFlags&8)&&ct_threat(who))drop=1;
  if(!drop&&(s->holdFlags&16)){
   BtlActJChr *en=(s->holdTgt>=0&&s->holdTgt<n)?BtlChar_Get(s->holdTgt):0;
   if(!en||BtlChar_IsDead(en)||!BtlAct_IsTechniqueId(BtlAct_GetCurrent(en))){if(s->holdUntil>now+6)s->holdUntil=now+6;}
  }
  if(drop)s->holdButtons=0;
  else if(s->holdFlags&1){*buttons=s->holdButtons;if(sx)*sx=0x0p0f;if(sy)*sy=0x0p0f;}
  else *buttons|=s->holdButtons;
 }
 if(s->press&&now>=s->pressStart){
  if(now>=s->pressEnd||s->pressEnd-s->pressStart>300)s->press=0;
  else{*buttons&=~(0x1u|0x2u|0x4u|0x8u|0x200u|0x100000u|0x1000000u);if(((now-s->pressStart)&1)==0)*buttons|=s->press;}
 }
}


static int ct_charge(BtlActJChr *c,int who,int minF,int maxF,int flags,int fallback){
 if(ct_hold(who,0x200u,minF,maxF,flags|1)){ct_note(who,0x37);return 1;}
 if(fallback){BtlAct_SetQueue(c,0,0x37);return 1;}
 return 0;
}
static int ct_guard(BtlActJChr *c,int who,int minF,int maxF,int flags){
 if(ct_hold(who,0x1u,minF,maxF,flags|1)){ct_note(who,0x38);return 1;}
 BtlAct_Request(c,0x38);return 1;
}

static float ct_dist2(int who,int *outTgt){
 int tgt=Port_CamTarget(who);BtlActJChr *c,*en;float *p1,*p2,dx,dy,dz;
 if(outTgt)*outTgt=-1;
 if(tgt<0||tgt>=ctRoster()||!Port_IsEnemy(who,tgt))return 0xe8d4a5p16f;
 c=BtlChar_Get(who);en=BtlChar_Get(tgt);if(!c||!en||BtlChar_IsDead(en))return 0xe8d4a5p16f;
 p1=(float*)BtlChar_GetPos(c);p2=(float*)BtlChar_GetPos(en);if(!p1||!p2)return 0xe8d4a5p16f;
 if(outTgt)*outTgt=tgt;dx=p1[0]-p2[0];dy=p1[1]-p2[1];dz=p1[2]-p2[2];return dx*dx+dy*dy+dz*dz;
}


static int ct_safe_window(int who,int tgt){
 BtlActJChr *en;int ea;float d2;
 if(tgt<0||tgt>=ctRoster())return 1;en=BtlChar_Get(tgt);if(!en||BtlChar_IsDead(en))return 1;
 ea=BtlAct_GetCurrent(en);if(ct_is_down(ea))return 1;
 d2=ct_dist2(who,0);if(d2>0xfd2000p-13f)return 1;
 return ct_in_hitstun(ea)&&d2>0xa20000p-15f;
}


static int ct_attack(BtlActJChr *c,int who,float d2){
 BtlActJGauge *g=BtlMember_GetActiveGauge(c);int ki=g?ct_read(g,12):0;
 if(d2<=0xe10000p-16f){if(ct_press(who,0x8u,3+ct_rand(who,0xA71u,4))){ct_note(who,0x70);return 1;}BtlAct_SetQueue(c,0,0x34);return 1;}
 if(d2<=0xfd2000p-13f){BtlAct_SetQueue(c,0,0x34);ct_press_after(who,0x8u,3+ct_rand(who,0xA72u,4),8);ct_note(who,0x34);return 1;}
 if(ki>=15000&&ct_chance(who,0xA73u,50)&&ct_hold(who,0x4u,18,32,1|4)){ct_note(who,0x105);return 1;}
 BtlAct_SetQueue(c,0,ki>=12000?0x2B:0x34);ct_note(who,ki>=12000?0x2B:0x34);return 1;
}

static int ct_super(BtlActJChr *c,int who,int ult){
 static const int a[3]={4,3,2};int k;
 for(k=ult?0:1;k<3;k++)if(BtlAct_CanUseTechnique(c,a[k])){int act=BtlAct_GetTechniqueAction(c,a[k]);


  if(act>=0x11B&&act<=0x120&&who>=0&&who<16&&sCtB[who].sensed&&sCtB[who].d>0x900000p-19f)continue;
  BtlAct_SetQueue(c,0,act);ct_note(who,0x106);return 1;}
 return 0;
}

static int ct_free(BtlActJChr *c,int who){
 return ct_idle_act(BtlAct_GetCurrent(c))&&ct_read(c,0x94c)==-1&&BtlChar_IsFree(c)&&!BtlChar_IsFrozen(c)&&!ChrCam_IsCutActive(c)&&!Port_ClashActorBusy(who)&&!ct_hold_active(who);
}

static int ct_charge_safe(int who){CtBrain *s=&sCtB[who];
 if(!s->sensed)return 1;
 if(ct_is_down(s->eAct)&&ct_now()-s->eDownAt<=60)return 1;
 return s->d>0x8c0000p-18f&&s->closing<0x800000p-24f&&!BtlAct_IsTechniqueId(s->eAct)&&!ct_melee_act(s->eAct);}







static int sMemLoaded,sMemDirty,sMemHurt[3],sMemAct[8],sMemCnt[8];
static int ct_mem_on(void){return Port_Setting("cpu_learn_player",1)!=0;}
static void ct_mem_load(void){FILE *f;int k;
 if(sMemLoaded)return;sMemLoaded=1;f=fopen("bt3_cpu_memory.txt","r");if(!f)return;
 if(fscanf(f,"v1 %d %d %d",&sMemHurt[0],&sMemHurt[1],&sMemHurt[2])==3)
  for(k=0;k<8;k++)if(fscanf(f,"%d %d",&sMemAct[k],&sMemCnt[k])!=2)break;
 fclose(f);
 for(k=0;k<3;k++)if(sMemHurt[k]<0||sMemHurt[k]>100000)sMemHurt[k]=0;
 for(k=0;k<8;k++)if(sMemCnt[k]<0||sMemCnt[k]>100000)sMemCnt[k]=0;
}
static void ct_mem_save(void){FILE *f=fopen("bt3_cpu_memory.txt","w");int k;
 if(!f)return;fprintf(f,"v1 %d %d %d\n",sMemHurt[0],sMemHurt[1],sMemHurt[2]);
 for(k=0;k<8;k++)if(sMemCnt[k]>0)fprintf(f,"%d %d\n",sMemAct[k],sMemCnt[k]);
 fclose(f);}
static void ct_mem_note_hurt(int cls){int j;ct_mem_load();if(cls<0||cls>2)return;
 if(++sMemHurt[cls]>500)for(j=0;j<3;j++)sMemHurt[j]/=2;sMemDirty=1;}
static void ct_mem_note_act(int act){int k,lo=0;ct_mem_load();
 for(k=0;k<8;k++)if(sMemCnt[k]>0&&sMemAct[k]==act){if(++sMemCnt[k]>500){int j;for(j=0;j<8;j++)sMemCnt[j]/=2;}sMemDirty=1;return;}
 for(k=1;k<8;k++)if(sMemCnt[k]<sMemCnt[lo])lo=k;
 sMemAct[lo]=act;sMemCnt[lo]=1;sMemDirty=1;}

static int ct_mem_habit(int act){int k,b1=-1,b2=-1;ct_mem_load();
 for(k=0;k<8;k++){if(sMemCnt[k]<10)continue;if(b1<0||sMemCnt[k]>sMemCnt[b1]){b2=b1;b1=k;}else if(b2<0||sMemCnt[k]>sMemCnt[b2])b2=k;}
 return (b1>=0&&sMemAct[b1]==act)||(b2>=0&&sMemAct[b2]==act);}
static void ct_mem_seed(CtBrain *s){int t,j;ct_mem_load();t=sMemHurt[0]+sMemHurt[1]+sMemHurt[2];
 if(t<10)return;for(j=0;j<3;j++)s->hurtBy[j]=(int)((long long)sMemHurt[j]*10/t);}
static void ct_mem_end_fight(void){int k;
 if(!sMemDirty)return;sMemDirty=0;
 for(k=0;k<3;k++)sMemHurt[k]=sMemHurt[k]*9/10;for(k=0;k<8;k++)sMemCnt[k]=sMemCnt[k]*9/10;
 ct_mem_save();}
static void ct_brain_reset(void){int i;static const CtBrain z;ct_mem_end_fight();for(i=0;i<16;i++){sCtB[i]=z;sCtB[i].tgt=-1;sCtB[i].holdTgt=-1;}}



static int Port_CpuTransformOverride(BtlActJChr *c){
 int who=c->player,scope;
 if(who<0||who>=16||BulmaGuest(who)||!ct_gate()||Port_TargetHuman(who)||ct_read(c,0x1278)!=1)return 0;
 scope=Port_Setting(Port_ModesFight()!=2&&Port_Team(who)==Port_Team(0)?"cpu_transform_allies":"cpu_transform_enemies",1);
 {int scenario=Port_ScenarioCpuScope(who);if(scenario>=0)scope=scenario;}
 return scope==1||scope==2;
}
static void ct_tick_body(void){int i;if(!ct_gate())return;for(i=0;i<ctRoster()&&i<16;i++){
 BtlActJChr *c=BtlChar_Get(i);if(!c||Port_TargetHuman(i)||ct_read(c,0x1278)!=1||BtlMember_GetActiveGauge(c)->health<=0||BtlChar_IsFrozen(c)||ChrCam_IsCutActive(c))continue;

 if(sCpuTactics[i].age>=1000000000){sCpuTactics[i].nextEval-=sCpuTactics[i].age;sCpuTactics[i].nextTransform-=sCpuTactics[i].age;sCpuTactics[i].age=0;}
 sCpuTactics[i].age++;
 {extern int Port_WasActorExhausted(int);int ex=Port_WasActorExhausted(i);
  if((sCpuTactics[i].age>=sCpuTactics[i].nextEval||(ex&&sCpuTactics[i].age>=sCpuTactics[i].nextTransform))&&BtlChar_IsFree(c)&&!Port_ClashActorBusy(i)){
   if(ex)sCpuTactics[i].nextEval=sCpuTactics[i].age;
   int slot=Port_CpuTransformSlot(c);
   if(slot>=0){int result=BtlAct_QueueTransform(c,slot);Port_CpuTacticsQueued(c,slot,result);if(result&&ex){extern int BtlAct_GetQueued(BtlActJChr*);BtlAct_Request(c,BtlAct_GetQueued(c));}}
  }}
 }
 if(Port_Setting("cpu_fury_pride_fusion",1)){
  for(i=0;i<ctRoster()&&i<16;i++){
   BtlActJChr *c=BtlChar_Get(i);if(!c)continue;
   BtlActJGauge *g=BtlMember_GetActiveGauge(c);
   int hp = g ? g->health : 0;
   if(sCpuLastHp[i] > 0 && hp <= 0){
    int deadFam=0,deadTier=0;
    ct_tier(BtlMember_GetActive(c)->chara, &deadFam, &deadTier);
    int j;
    for(j=0;j<ctRoster()&&j<16;j++){
     if(j==i || Port_Team(j)!=Port_Team(i) || Port_TargetHuman(j))continue;
     BtlActJChr *tm=BtlChar_Get(j);if(!tm)continue;
     BtlActJGauge *tg=BtlMember_GetActiveGauge(tm);
     if(!tg || tg->health <= 0)continue;
     int tFam=0,tTier=0;
     ct_tier(BtlMember_GetActive(tm)->chara, &tFam, &tTier);
     if(ct_is_bonded(deadFam, tFam)){
      sCpuTactics[j].nextTransform = sCpuTactics[j].age;
      if(ct_cheats()){sCpuFuryTicks[j] = 300;*(int*)((unsigned char*)tg + 12) = 50000;}
      else sCpuFuryTicks[j] = ct_md(j) ? 40 : 0;
      fprintf((__acrt_iob_func(2)), "bt3: cpu fury: actor%d enraged by fallen teammate%d\n", j, i);
     }
    }
    for(j=0;j<ctRoster()&&j<16;j++){
     if(Port_Team(j)==Port_Team(i) || Port_TargetHuman(j))continue;
     BtlActJChr *en=BtlChar_Get(j);if(!en)continue;
     BtlActJGauge *eg=BtlMember_GetActiveGauge(en);
     if(!eg || eg->health <= 0)continue;
     int eFam=0,eTier=0;
     ct_tier(BtlMember_GetActive(en)->chara, &eFam, &eTier);
     if(ct_is_proud(eFam)){
      sCpuPrideTicks[j] = 150;
      fprintf((__acrt_iob_func(2)), "bt3: cpu pride: actor%d pride active after KO\n", j);
     }
    }
   }
   sCpuLastHp[i] = hp;
   if(sCpuFuryTicks[i] > 0){
    sCpuFuryTicks[i]--;
    if(g && ct_cheats()){ if(ct_read(g,12) < 40000) *(int*)((unsigned char*)g + 12) = 40000; }
    else if(g){ int nk=ct_read(g,12)+1500,mk=ct_read(g,16); if(mk>0&&nk>mk)nk=mk; *(int*)((unsigned char*)g + 12) = nk; }
   }
   if(sCpuPrideTicks[i] > 0) sCpuPrideTicks[i]--;
  }
 }
 if(Port_Setting("cpu_bt4_tactics",1)){
  for(i=0;i<ctRoster()&&i<16;i++){
   BtlActJChr *c=BtlChar_Get(i);if(!c)continue;
   int isHuman=Port_TargetHuman(i)!=0;
   BtlActJGauge *g=BtlMember_GetActiveGauge(c);if(!g||g->health<=0)continue;
   int cid=BtlMember_GetActive(c)->chara;
   int fam=0,tier=0;ct_tier(cid,&fam,&tier);
   int ki=ct_read(g,12);
   int maxHp=ct_read(g,4);


   if(!isHuman && tier>=2 && ki<1000){ sBt4FatigueTicks[i]++; } else { sBt4FatigueTicks[i]=0; }
   if(sBt4BlastCooldown[i]>0) sBt4BlastCooldown[i]--;
   else if(!isHuman && maxHp>0 && g->health<=(maxHp/10) && ki>=5000 && !ct_legacy_allow(i,0xB41u)) sBt4BlastCooldown[i]=ct_jit(i,0xB42u,300);
   else if(!isHuman && maxHp>0 && g->health<=(maxHp/10) && ki>=5000 && BtlChar_IsFree(c) && !BtlChar_IsFrozen(c) && !ChrCam_IsCutActive(c) && !Port_ClashActorBusy(i)){
    int tgt=Port_CamTarget(i);
    if(tgt>=0 && tgt<ctRoster() && Port_IsEnemy(i,tgt)){
     BtlActJChr *en=BtlChar_Get(tgt);
     if(en && !BtlChar_IsDead(en)){
      float *p1=(float*)BtlChar_GetPos(c),*p2=(float*)BtlChar_GetPos(en);
      if(p1 && p2){
       float dx=p1[0]-p2[0],dy=p1[1]-p2[1],dz=p1[2]-p2[2];
       if(dx*dx+dy*dy+dz*dz <= 0x9c4000p-12f){
        int slot = -1;
        if(BtlAct_CanUseSkill(c,0)) slot = 0;
        else if(ct_skill_ok(c,i,1)) slot = 1;
        {
         int lvl=ct_level(i);
         sBt4BlastCooldown[i]=ct_jit(i,0xB43u,((lvl>=24||ct_md(i))&&Port_Setting("cpu_bt4_extreme",1))?900:1800);
        }
        *(int*)((unsigned char*)g+12)-=5000;
        if(slot >= 0){
         int bAct = BtlAct_GetSkillAction(c, slot);
         BtlAct_SetQueue(c, 0, bAct);
         fprintf((__acrt_iob_func(2)), "bt3: cpu bt4: actor%d emergency blast (skill %d) queued\n", i, bAct);
        } else {
         BtlAct_SetQueue(c, 0, 32);
         fprintf((__acrt_iob_func(2)), "bt3: cpu bt4: actor%d emergency vanish back queued\n", i);
        }
       }
      }
     }
    }
   }
   int act=BtlAct_GetCurrent(c);
   int tgt=Port_CamTarget(i);
   int isEvading=((act>=27 && act<=29) || (act>=32 && act<=36));
   if(isEvading && tgt>=0 && tgt<ctRoster()){
    BtlActJChr *en=BtlChar_Get(tgt);
    int eAct=en?BtlAct_GetCurrent(en):0;
    if(BtlAct_IsTechniqueId(eAct)){
     if(!sBt4EvadeSince[i]){
      sBt4EvadeSince[i]=1;
      sBt4EvadeHp[i]=g->health;
     } else {
      sBt4EvadeSince[i]++;
      if(g->health < sBt4EvadeHp[i]){
       sBt4EvadeSince[i]=0;
      } else if(sBt4EvadeSince[i]>=30){
       void *m=BtlMember_GetActive(c);
       if(m&&ct_cheats()){ *(int*)((unsigned char*)m+0x54)+=100000; fprintf((__acrt_iob_func(2)), "bt3: cpu bt4: actor%d clean evade +1 stock\n", i); }
       sBt4EvadeSince[i]=0;
      }
     }
    } else { sBt4EvadeSince[i]=0; }
   } else { sBt4EvadeSince[i]=0; }
  }
 }
 for(i=0;i<ctRoster()&&i<16;i++){
  BtlActJChr *c=BtlChar_Get(i);if(!c||Port_TargetHuman(i)||ct_read(c,0x1278)!=1)continue;
  if(sCpuSkillMechCd[i]>0){sCpuSkillMechCd[i]--;continue;}
  BtlActJGauge *g=BtlMember_GetActiveGauge(c);if(!g||g->health<=0)continue;
  int act=BtlAct_GetCurrent(c);
  if((act==11||act==0||act==10||act==12||act==13) && ct_read(c,0x94c)==-1 && BtlChar_IsFree(c) && !BtlChar_IsFrozen(c) && !ChrCam_IsCutActive(c)){
   extern int Port_CpuSkillRegenWant(int), Port_CpuGohanRageWant(int);
   extern s32 BtlAct_CanUseSkill(BtlActJChr*, u32), BtlAct_GetSkillAction(BtlActJChr*, s32);
   int rageOk=Port_CpuGohanRageWant(i);
   if(rageOk&&!Port_CpuSkillRegenWant(i)&&Port_Setting("cpu_skill_smart",1)){
    int tgt=Port_CamTarget(i);BtlActJChr *en=(tgt>=0&&tgt<ctRoster()&&Port_IsEnemy(i,tgt))?BtlChar_Get(tgt):0;
    float *p1=(float*)BtlChar_GetPos(c),*p2=en?(float*)BtlChar_GetPos(en):0;rageOk=0;
    if(en&&!BtlChar_IsDead(en)&&p1&&p2){int ea=BtlAct_GetCurrent(en);float dx=p1[0]-p2[0],dy=p1[1]-p2[1],dz=p1[2]-p2[2];
     if(dx*dx+dy*dy+dz*dz<=0x992000p-13f||(ea>=193&&ea<=235)||(Port_Setting("cpu_punish_windows",1)&&ct_window_open(i)))rageOk=1;}
   }
   if(Port_CpuSkillRegenWant(i)&&Port_Setting("cpu_character_ai",1)){int rt=-1;float rd2=ct_dist2(i,&rt);
    if(rt>=0&&(rd2<=0xc80000p-13f||BtlAct_IsTechniqueId(BtlAct_GetCurrent(BtlChar_Get(rt)))))continue;}
   if((Port_CpuSkillRegenWant(i) || rageOk) && BtlAct_CanUseSkill(c, 1)){
    int bAct = BtlAct_GetSkillAction(c, 1);
    BtlAct_Request(c, bAct);
    sCpuSkillMechCd[i] = 360;
   }
  }
 }
 if(Port_Setting("cpu_retreat_rescue",1)){
  for(i=0;i<ctRoster()&&i<16;i++){
   BtlActJChr *c=BtlChar_Get(i);if(!c||Port_TargetHuman(i))continue;
   BtlActJGauge *g=BtlMember_GetActiveGauge(c);if(!g||g->health<=0)continue;
   int act=BtlAct_GetCurrent(c);
   int maxHp=ct_read(g,4);
   int ki=ct_read(g,12);
   if(sCpuRetreatCooldown[i]>0) sCpuRetreatCooldown[i]--;
   else if(Port_Setting("cpu_character_ai",1)&&ct_broly_kind(BtlMember_GetActive(c)->chara)&&Port_ActorBrolyFury(i)>=100) ;
   else if((act==11||act==0||act==10||act==12||act==13) && ct_read(c,0x94c)==-1 && BtlChar_IsFree(c) && maxHp>0 && !BtlChar_IsFrozen(c) && !ChrCam_IsCutActive(c)){
    float *p1=(float*)BtlChar_GetPos(c);
    int nearCount=0, nearAllies=0, j;
    if(p1){
     for(j=0;j<ctRoster()&&j<16;j++){
      if(j==i)continue;
      BtlActJChr *other=BtlChar_Get(j);if(!other||BtlChar_IsDead(other))continue;
      float *p2=(float*)BtlChar_GetPos(other);if(!p2)continue;
      float dx=p1[0]-p2[0],dy=p1[1]-p2[1],dz=p1[2]-p2[2];
      if(dx*dx+dy*dy+dz*dz <= 0xa20000p-15f){
       if(Port_IsEnemy(i,j)) nearCount++;
       else nearAllies++;
      }
     }
    }
    extern int Port_CpuAggressiveBoost(int);
    int rNeed=2;{BtlActJMember *rm=BtlMember_GetActive(c);int dp=rm?ct_broly_damp(i,rm->chara):100;if(dp<100)rNeed=(200+dp-1)/dp;}
    if(!Port_CpuAggressiveBoost(i) && nearCount>=rNeed && (nearAllies==0 || g->health < maxHp/2) &&
       !((sCtB[i].trait&(2|8))&&(long long)g->health*10>(long long)maxHp*3)){
     sCpuRetreatCooldown[i]=ct_jit(i,0x2E1u,480);
     if(ct_legacy_allow(i,0x2E2u)){BtlAct_SetQueue(c, 0, 27);ct_note(i,27);}
     fprintf((__acrt_iob_func(2)), "bt3: cpu retreat: actor%d backdash spacing (near=%d)\n", i, nearCount);
    }
   }
   if(sCpuComboRescueCooldown[i]>0) sCpuComboRescueCooldown[i]--;
   else if(act>=193 && act<=235 && ki>=25000 && !BtlChar_IsFrozen(c) && !ChrCam_IsCutActive(c)){


    CtBrain *rb=&sCtB[i];int now=ct_now(),lost,need;
    if(!rb->comboAt||now-rb->comboAt>60||now<rb->comboAt){rb->comboAt=now;rb->comboHp=g->health;}
    lost=rb->comboHp-g->health;need=maxHp>0?maxHp*6/100:1;if(rb->hpPct<30)need/=2;
    if(lost<=0?now-rb->comboAt<45:(lost<need&&now-rb->comboAt<20))goto ct_no_rescue;
    rb->comboAt=0;
    sCpuComboRescueCooldown[i]=ct_jit(i,0xC51u,ct_md(i)?360:600);
    if(ct_legacy_allow(i,0xC52u)&&ct_chance(i,0xC53u,ct_md(i)?90:ct_band_pct(i))){
    *(int*)((unsigned char*)g+12)-=5000;
    BtlAct_Request(c, 36);
    ct_note(i,36);fprintf((__acrt_iob_func(2)), "bt3: cpu combo rescue: actor%d vanish escape (combo -%d HP)\n", i, lost);}
    ct_no_rescue:;
   }
   else if(!(act>=193&&act<=235))sCtB[i].comboAt=0;
  }
 }


 if(Port_Setting("cpu_stamina_care",1)&&Port_Setting("form_exhaustion_enabled",1)){
  extern s32 BtlMember_IsKiFull(BtlActJChr*);
  for(i=0;i<ctRoster()&&i<16;i++){
   if(sCpuStaminaCd[i]>0)sCpuStaminaCd[i]--;
   BtlActJChr *c=BtlChar_Get(i);if(!c||Port_TargetHuman(i)||ct_read(c,0x1278)!=1){sCpuStaminaChargeNext[i]=0;continue;}
   BtlActJGauge *g=BtlMember_GetActiveGauge(c);if(!g||g->health<=0){sCpuStaminaChargeNext[i]=0;continue;}
   if(sCpuStaminaCd[i]>0)continue;
   int act=BtlAct_GetCurrent(c);
   if(!(act==0||act==10||act==11||act==12||act==13)||ct_read(c,0x94c)!=-1||!BtlChar_IsFree(c)||BtlChar_IsFrozen(c)||ChrCam_IsCutActive(c))continue;
   if(sCpuStaminaChargeNext[i]){sCpuStaminaChargeNext[i]=0;sCpuStaminaCd[i]=90;if(!BtlMember_IsKiFull(c)&&!ct_hold_active(i)&&ct_charge_safe(i))ct_charge(c,i,45,150,2|4|8,1);continue;}
   if(!Port_FormDrainActive(i))continue;
   int st=Port_FormStaminaOf(i),ki=ct_read(g,12),maxHp=ct_read(g,4);
   if(st<0)continue;
   if(st<20000&&maxHp>0&&(long long)g->health*100<(long long)maxHp*40&&BtlAct_CanSwitch(c,1,!BtlChar_TestFlag(c,0x10F))){
    int n,cnt=ct_read(c,0x998),best=-1,bestHp=0;BtlActJMember *am=BtlMember_GetActive(c);
    for(n=0;n<cnt&&n<5;n++){BtlActJMember *tm=BtlMember_Get(c,n);BtlActJGauge *tg=BtlMember_GetGauge(c,n);int tMax;
     if(!tm||!tg||tm==am||tm->chara<0||tg->health<=0)continue;tMax=ct_read(tg,4);
     if(tMax<=0||(long long)tg->health*100<(long long)tMax*50)continue;
     if(best<0||tg->health>bestHp){best=n;bestHp=tg->health;}}
    if(best>=0&&BtlMember_SetSwitchTarget(c,best)&&BtlAct_QueueSwitch(c)){sCpuStaminaCd[i]=600;fprintf((__acrt_iob_func(2)),"bt3: cpu stamina: actor%d tags out to member%d (stamina %d)\n",i,best,st);continue;}
   }
   if((st<40000||ki<5000)&&!BtlMember_IsKiFull(c)){
    int tgt=Port_CamTarget(i);BtlActJChr *en=(tgt>=0&&tgt<ctRoster()&&Port_IsEnemy(i,tgt))?BtlChar_Get(tgt):0;
    float *p1=(float*)BtlChar_GetPos(c),*p2=en?(float*)BtlChar_GetPos(en):0;float d2=0xf423f0p-4f;
    if(en&&!BtlChar_IsDead(en)&&p1&&p2){float dx=p1[0]-p2[0],dy=p1[1]-p2[1],dz=p1[2]-p2[2];d2=dx*dx+dy*dy+dz*dz;}
    if(ct_hold_active(i))continue;
    if(d2>0x992000p-13f&&ct_charge_safe(i)){sCpuStaminaCd[i]=120;ct_charge(c,i,45,150,2|4|8,1);}
    else{sCpuStaminaCd[i]=20;sCpuStaminaChargeNext[i]=1;BtlAct_SetQueue(c,0,27);}
   }
  }
 }

 if(Port_Setting("cpu_skill_smart",1)){
  for(i=0;i<ctRoster()&&i<16;i++){
   if(sCpuHitTsCd[i]>0)sCpuHitTsCd[i]--;
   BtlActJChr *c=BtlChar_Get(i);if(!c||Port_TargetHuman(i)||ct_read(c,0x1278)!=1){sCpuHitFollow[i]=0;continue;}
   BtlActJGauge *g=BtlMember_GetActiveGauge(c);if(!g||g->health<=0){sCpuHitFollow[i]=0;continue;}
   int tgt=Port_CamTarget(i);BtlActJChr *en=(tgt>=0&&tgt<ctRoster()&&Port_IsEnemy(i,tgt))?BtlChar_Get(tgt):0;
   if(!en||BtlChar_IsDead(en)){sCpuHitFollow[i]=0;continue;}
   int act=BtlAct_GetCurrent(c),eAct=BtlAct_GetCurrent(en);
   int idle=((act==0||act==10||act==11||act==12||act==13)&&ct_read(c,0x94c)==-1&&BtlChar_IsFree(c)&&!BtlChar_IsFrozen(c)&&!ChrCam_IsCutActive(c));
   int prevE=sCpuHitLastEAct[i];
   int eStart=(eAct!=prevE)&&(BtlAct_IsAttackId(eAct)||eAct==0x34);
   sCpuHitLastEAct[i]=eAct;
   float *p1=(float*)BtlChar_GetPos(c),*p2=(float*)BtlChar_GetPos(en),d2=0xf423f0p-4f;
   if(p1&&p2){float dx=p1[0]-p2[0],dy=p1[1]-p2[1],dz=p1[2]-p2[2];d2=dx*dx+dy*dy+dz*dz;}
   if(sCpuHitFollow[i]>0){
    sCpuHitFollow[i]--;
    if(idle&&d2<=0xdc8000p-13f){sCpuHitFollow[i]=0;ct_attack(c,i,d2);fprintf((__acrt_iob_func(2)),"bt3: cpu hit: actor%d time-skip punish\n",i);}
    continue;
   }
   if(sCtB[i].hitDue){
    if(!ct_due(sCtB[i].hitDue))continue;
    sCtB[i].hitDue=0;
    if(idle&&(BtlAct_IsAttackId(eAct)||eAct==0x34)&&sCpuHitTsCd[i]==0&&d2<=0xe10000p-14f&&Port_HitTimeSkipReady(i)){
     sCpuHitTsCd[i]=240;sCpuHitFollow[i]=120;BtlAct_SetQueue(c,0,36);ct_note(i,36);
     fprintf((__acrt_iob_func(2)),"bt3: cpu hit: actor%d vanishes behind actor%d (action%d)\n",i,tgt,eAct);}
    continue;
   }
   if(idle&&eStart&&sCpuHitTsCd[i]==0&&d2<=0xe10000p-14f&&Port_HitTimeSkipReady(i)&&Port_Setting("cpu_reaction_humanize",1)>0){
    sCtB[i].hitDue=ct_now()+4+ct_rand(i,0x4171u,5);
    continue;
   }
   if(idle&&sCpuHitTsCd[i]==0&&d2<=0xe10000p-14f&&Port_HitTimeSkipReady(i)&&Port_Setting("cpu_character_ai",1)&&BtlAct_IsTechniqueId(prevE)&&!BtlAct_IsTechniqueId(eAct)&&ct_chance(i,0x4172u,20)){
    sCpuHitTsCd[i]=240;sCpuHitFollow[i]=120;BtlAct_SetQueue(c,0,36);ct_note(i,36);
    fprintf((__acrt_iob_func(2)),"bt3: cpu hit: actor%d counters the end of actor%d's technique\n",i,tgt);continue;
   }
   if(idle&&eStart&&sCpuHitTsCd[i]==0&&d2<=0xe10000p-14f&&Port_HitTimeSkipReady(i)){
    sCpuHitTsCd[i]=240;sCpuHitFollow[i]=120;
    BtlAct_SetQueue(c,0,36);
    fprintf((__acrt_iob_func(2)),"bt3: cpu hit: actor%d vanishes behind actor%d (action%d)\n",i,tgt,eAct);
   }
  }
 }
 if(Port_Setting("cpu_adaptive_learning",1)){
  for(i=0;i<ctRoster()&&i<16;i++){
   BtlActJChr *c=BtlChar_Get(i);if(!c||Port_TargetHuman(i))continue;
   BtlActJGauge *g=BtlMember_GetActiveGauge(c);if(!g||g->health<=0)continue;
   int tgt=Port_CamTarget(i);
   if(tgt<0||tgt>=ctRoster()||!Port_IsEnemy(i,tgt))continue;
   BtlActJChr *en=BtlChar_Get(tgt);if(!en||BtlChar_IsDead(en))continue;
   BtlActJGauge *eg=BtlMember_GetActiveGauge(en);if(!eg||eg->health<=0)continue;
   if(sCpuAntiPatternTicks[i]>0) sCpuAntiPatternTicks[i]--;
   if(sCpuPatternNoteAction[i]>0){
    sCpuPatternNoteTime[i]++;
    int maxHp = ct_read(g,4);
    if(maxHp>0 && (sCpuPatternNoteHp[i] - g->health) >= (maxHp * 15 / 100)){
     sCpuAntiPatternCount[i]++;
     sCpuAntiPatternTicks[i] = 300;
     fprintf((__acrt_iob_func(2)), "bt3: cpu adaptive: actor%d punished for action%d (count=%d), entering safe mode\n", i, sCpuPatternNoteAction[i], sCpuAntiPatternCount[i]);
     sCpuPatternNoteAction[i] = 0;
    } else if(sCpuPatternNoteTime[i] >= 90){
     sCpuPatternNoteAction[i] = 0;
    }
   }
   int eAct=BtlAct_GetCurrent(en);
   if(sCpuAnticipateCooldown[i]>0) sCpuAnticipateCooldown[i]--;
   if(eAct != sEnemyLastAction[i]){
    if(BtlAct_IsTechniqueId(eAct)){
     sEnemyActionRepeat[i] = (sEnemyActionRepeat[i] > 0 && sEnemyLastAction[i] == eAct) ? (sEnemyActionRepeat[i] + 1) : (sEnemyActionRepeat[i] + 1);
    } else if(eAct != 11 && eAct != 0 && eAct != 10 && eAct != 12 && eAct != 13 && eAct != 40 && eAct != 41){
     sEnemyActionRepeat[i] = 0;
    }
    sEnemyLastAction[i] = eAct;
    {int hum=Port_TargetHuman(tgt)&&ct_mem_on();if(hum&&BtlAct_IsTechniqueId(eAct))ct_mem_note_act(eAct);
     if(hum&&ct_mem_habit(eAct)&&sEnemyActionRepeat[i]>0)sEnemyActionRepeat[i]++;}
    if(BtlAct_IsTechniqueId(eAct) && sCpuAnticipateCooldown[i] == 0){
     int lvl=ct_level(i);
     int extreme=((lvl>=24||ct_md(i))&&Port_Setting("cpu_bt4_extreme",1));
     int repNeed=extreme?2:3;
     if(sEnemyActionRepeat[i] >= repNeed){
      int act=BtlAct_GetCurrent(c);
      if((act==11||act==0||act==10||act==12||act==13) && BtlChar_IsFree(c) && !BtlChar_IsFrozen(c) && !ChrCam_IsCutActive(c)){
       sCpuAnticipateCooldown[i] = ct_jit(i,0xA11u,extreme ? 90 : 180);
       sEnemyActionRepeat[i] = 0;
       if(ct_legacy_allow(i,0xA12u)&&!ct_queue(c, i, 33))ct_queue(c, i, 34);
       fprintf((__acrt_iob_func(2)), "bt3: cpu adaptive: actor%d anticipated habit of actor%d (action%d repeat=%d)\n", i, tgt, eAct, repNeed);
      }
     }
    }
   }
  }
 }
 if(Port_Setting("cpu_team_assist_intercept",1)){
  for(i=0;i<ctRoster()&&i<16;i++){
   if(sCpuAssistCooldown[i]>0) sCpuAssistCooldown[i]--;
   BtlActJChr *c=BtlChar_Get(i);if(!c||Port_TargetHuman(i))continue;
   BtlActJGauge *g=BtlMember_GetActiveGauge(c);if(!g||g->health<=0)continue;
   int myKi=ct_read(g,12);
   if(myKi<25000||sCpuAssistCooldown[i]>0)continue;
   int myAct=BtlAct_GetCurrent(c);
   if(!(myAct==11||myAct==0||myAct==10||myAct==12||myAct==13)||ct_read(c,0x94c)!=-1||!BtlChar_IsFree(c)||BtlChar_IsFrozen(c)||ChrCam_IsCutActive(c))continue;

   int myTeam=Port_Team(i);
   int bestAlly=-1,bestAttacker=-1;
   float bestDistSq=0x98967fp0f;
   int a;
   for(a=0;a<ctRoster()&&a<16;a++){
    if(a==i||Port_Team(a)!=myTeam)continue;
    BtlActJChr *ally=BtlChar_Get(a);if(!ally||BtlChar_IsDead(ally))continue;
    BtlActJGauge *ag=BtlMember_GetActiveGauge(ally);if(!ag||ag->health<=0)continue;
    int aAct=BtlAct_GetCurrent(ally);
    int inTrouble=(aAct>=193&&aAct<=235)||BtlAct_IsTechniqueId(aAct);
    if(!inTrouble)continue;

    int e,attacker=-1;
    for(e=0;e<ctRoster()&&e<16;e++){
     if(!Port_IsEnemy(i,e))continue;
     BtlActJChr *en=BtlChar_Get(e);if(!en||BtlChar_IsDead(en))continue;
     int eTgt=Port_CamTarget(e);
     int eAct=BtlAct_GetCurrent(en);
     float *pEn=(float*)BtlChar_GetPos(en),*pAl=(float*)BtlChar_GetPos(ally);
     if(pEn&&pAl){
      float edx=pEn[0]-pAl[0],edy=pEn[1]-pAl[1],edz=pEn[2]-pAl[2];
      if(edx*edx+edy*edy+edz*edz<=0x9c4000p-14f||eTgt==a||eAct>=30){
       attacker=e;
       break;
      }
     }
    }
    if(attacker<0)continue;

    float *pMe=(float*)BtlChar_GetPos(c),*pAtk=(float*)BtlChar_GetPos(BtlChar_Get(attacker));
    if(!pMe||!pAtk)continue;
    float mdx=pMe[0]-pAtk[0],mdy=pMe[1]-pAtk[1],mdz=pMe[2]-pAtk[2];
    float mDistSq=mdx*mdx+mdy*mdy+mdz*mdz;

    int o,otherIsCloser=0;
    for(o=0;o<ctRoster()&&o<16;o++){
     if(o==i||o==a||Port_Team(o)!=myTeam||Port_TargetHuman(o))continue;
     BtlActJChr *other=BtlChar_Get(o);
     if(!other||BtlChar_IsDead(other)||!BtlChar_IsFree(other))continue;
     float *pOther=(float*)BtlChar_GetPos(other);if(!pOther)continue;
     float odx=pOther[0]-pAtk[0],ody=pOther[1]-pAtk[1],odz=pOther[2]-pAtk[2];
     if(odx*odx+ody*ody+odz*odz<mDistSq){
      otherIsCloser=1;
      break;
     }
    }
    if(otherIsCloser)continue;

    if(mDistSq<bestDistSq){
     bestDistSq=mDistSq;
     bestAlly=a;
     bestAttacker=attacker;
    }
   }

   if(bestAttacker>=0 && bestDistSq<=0xc80000p-13f){
    int slot=-1;
    if(BtlAct_CanUseSkill(c,0))slot=0;
    else if(ct_skill_ok(c,i,1))slot=1;
    if(slot>=0){
     int bAct=BtlAct_GetSkillAction(c,slot);
     sCpuAssistCooldown[i]=600;
     BtlAct_SetQueue(c,0,bAct);
     fprintf((__acrt_iob_func(2)),"bt3: cpu team assist: actor%d (team %d) firing skill%d to intercept enemy%d attacking ally%d\n",i,myTeam,bAct,bestAttacker,bestAlly);
    }
   }
  }
 }

 for(i=0;i<ctRoster()&&i<16;i++){
  if(sCpuDominanceCooldown[i]>0)sCpuDominanceCooldown[i]--;
  BtlActJChr *c=BtlChar_Get(i);if(!c||Port_TargetHuman(i))continue;
  BtlActJGauge *g=BtlMember_GetActiveGauge(c);if(!g||g->health<=0)continue;
  if(sCpuDominanceCooldown[i]>0)continue;
  int act=BtlAct_GetCurrent(c);
  if(!(act==11||act==0||act==10||act==12||act==13)||ct_read(c,0x94c)!=-1||!BtlChar_IsFree(c)||BtlChar_IsFrozen(c)||ChrCam_IsCutActive(c))continue;
  int tgt=Port_CamTarget(i);
  if(tgt<0||tgt>=ctRoster()||!Port_IsEnemy(i,tgt))continue;
  BtlActJChr *en=BtlChar_Get(tgt);if(!en||BtlChar_IsDead(en))continue;
  BtlActJMember *mm=BtlMember_GetActive(c),*em=BtlMember_GetActive(en);if(!mm||!em)continue;
  extern long long Port_CharaPowerValue(int,int);
  long long myP=Port_CharaPowerValue(mm->chara,mm->costume),enP=Port_CharaPowerValue(em->chara,em->costume);
  {int pn=2,pd=1;
   if(Port_Setting("cpu_ego_zenkai_press",1)){
    if(mm->chara==425&&Port_ActorEgo(i)>=50){pn=1;pd=1;}
    else if((mm->chara==426&&Port_ActorZenkai(i)>=50)||((mm->chara==355||mm->chara==357)&&((mm->costume==5&&!Port_IsBeta25())||Port_ActorZenkai(i)>=50))){pn=3;pd=2;}
    if(pn!=2){long long ep=Port_ActorEffectivePower(i),xp=Port_ActorEffectivePower(tgt);if(ep>0)myP=ep;if(xp>0)enP=xp;}
   }
   if(myP<=0||enP<=0||!PU_AtLeastPercent(myP,enP,100*pn/pd))continue;}
  float *p1=(float*)BtlChar_GetPos(c),*p2=(float*)BtlChar_GetPos(en);if(!p1||!p2)continue;
  float dx=p1[0]-p2[0],dy=p1[1]-p2[1],dz=p1[2]-p2[2],d2=dx*dx+dy*dy+dz*dz;
  if(d2<=0xa20000p-15f||d2>0xa20000p-13f)continue;
  int ki=ct_read(g,12);
  if(ki<15000)continue;
  sCpuDominanceCooldown[i]=ct_jit(i,0xD01u,(PU_AtLeastPercent(myP,enP,4000))?90:(PU_AtLeastPercent(myP,enP,1000))?120:180);
  if(!ct_legacy_allow(i,0xD02u)||ct_hold_active(i))continue;
  {
    int slot=-1;
    if(ct_skill_ok(c,i,1))slot=1;
    else if(BtlAct_CanUseSkill(c,0))slot=0;
    if(slot>=0)BtlAct_SetQueue(c,0,BtlAct_GetSkillAction(c,slot));
    else ct_attack(c,i,d2);
  }
  }


 for(i=0;i<ctRoster()&&i<16;i++){
  BtlActJChr *c=BtlChar_Get(i);if(!c||Port_TargetHuman(i)){sCpuStallTicks[i]=0;continue;}
  BtlActJGauge *g=BtlMember_GetActiveGauge(c);if(!g||g->health<=0||BtlChar_IsFrozen(c)||ChrCam_IsCutActive(c)){sCpuStallTicks[i]=0;continue;}
  int act=BtlAct_GetCurrent(c);
  int passive=ct_idle_act(act)||act==0x37;
  if(!passive||ct_hold_active(i)){sCpuStallTicks[i]=0;continue;}
  int ki=ct_read(g,12);
  int tgt=Port_CamTarget(i);
  float d2=0xf423f0p-4f;
  BtlActJChr *en=(tgt>=0&&tgt<ctRoster()&&Port_IsEnemy(i,tgt))?BtlChar_Get(tgt):0;
  float *p1=(float*)BtlChar_GetPos(c),*p2=en?(float*)BtlChar_GetPos(en):0;
  if(en&&!BtlChar_IsDead(en)&&p1&&p2){
   float dx=p1[0]-p2[0],dy=p1[1]-p2[1],dz=p1[2]-p2[2];
   d2=dx*dx+dy*dy+dz*dz;
  }
  if(Port_StoryActive()||Port_ScenarioActive()){
  if(act==0x37&&ki<45000&&d2>0x9c4000p-14f){sCpuStallTicks[i]=0;continue;}
  if(act==0x37&&d2>0xa20000p-15f&&ct_stamina_low(i,ki)){sCpuStallTicks[i]=0;continue;}
  int chargingSparking=(act==0x37&&ki>=35000&&ki<50000&&ct_read(g,20)>=100000);
  sCpuStallTicks[i]++;
  int limit=chargingSparking?300:((act==0x37)?((d2<=0x9c4000p-14f)?90:180):240);
  if(sCpuStallTicks[i]>=limit&&ct_read(c,0x94c)==-1&&BtlChar_IsFree(c)){
   if(en&&!BtlChar_IsDead(en)&&p1&&p2){
    sCpuStallTicks[i]=0;
    if(d2<=0xf20000p-15f){
     int slot=(ki>=20000)?(ct_skill_ok(c,i,1)?1:(BtlAct_CanUseSkill(c,0)?0:-1)):-1;
     if(slot>=0)BtlAct_SetQueue(c,0,BtlAct_GetSkillAction(c,slot));else ct_attack(c,i,d2);
    }else{
     int slot=(ki>=25000)?(BtlAct_CanUseSkill(c,0)?0:(ct_skill_ok(c,i,1)?1:-1)):-1;
     if(slot>=0)BtlAct_SetQueue(c,0,BtlAct_GetSkillAction(c,slot));else ct_attack(c,i,d2);
    }
   }
  }

   continue;
  }
  // Only respond to sustained stillness, never overwrite a queued action.
  if(!en||!p1||!p2||BtlChar_IsDead(en)||ct_read(c,0x1278)!=1||
     Port_ClashActorBusy(i)||Port_FusionConsumedActor(i)||Port_FusionConsumedActor(tgt)){
    sCpuStallTicks[i]=0;continue;
  }
  int ticks=ctWait(i,sCpuStallTicks[i],p1,tgt,ki,act==0x37);
  sCpuStallTicks[i]=ticks;
  if(ticks<(act==0x37?150:90)||!BtlChar_IsFree(c))continue;
  if(ct_read(c,0x94c)!=-1||ct_read(c,0x954)!=-1||ct_read(c,0x958)!=-1||
     ct_read(c,0x95c)!=-1||ct_read(c,0x960)!=-1)continue;
  sCpuStallTicks[i]=0;
  if(d2>2025.f) {BtlAct_SetQueue(c,0,0x34);ct_note(i,0x34);}
  else ct_attack(c,i,d2);
  {extern void Port_Dbg3(const char*,int,int,int,int);
   Port_Dbg3("CPU idle recovery actor target ticks action",i,tgt,ticks,act);}
 }

 for(i=0;i<ctRoster()&&i<16;i++){
  if(sCpuGrabCooldown[i]>0)sCpuGrabCooldown[i]--;
 }
 if(Port_Setting("cpu_moro73_smart",1)){
  int gi;
  for(gi=0;gi<ctRoster()&&gi<16;gi++){
   if(sCpuGrabBackoff[gi]>0){sCpuGrabBackoff[gi]--;sCpuGrabPending[gi]=0;}
   else if(sCpuGrabPending[gi]>0){
    int tgt=Port_CamTarget(gi);BtlActJChr *en=(tgt>=0&&tgt<ctRoster())?BtlChar_Get(tgt):0;BtlActJGauge *eg=en?BtlMember_GetActiveGauge(en):0;
    if(!Port_ActorNeedsGrabCopy(gi)||(eg&&eg->health<sCpuGrabPendHp[gi])){sCpuGrabPending[gi]=0;sCpuGrabFails[gi]=0;}
    else if(--sCpuGrabPending[gi]==0&&++sCpuGrabFails[gi]>=6){sCpuGrabFails[gi]=0;sCpuGrabBackoff[gi]=300;fprintf((__acrt_iob_func(2)),"bt3: cpu grab: actor%d gives up grabbing for 300 ticks (10 s)\n",gi);}
   }

   BtlActJChr *c=BtlChar_Get(gi);if(!c||Port_TargetHuman(gi)||ct_read(c,0x1278)!=1)continue;
   BtlActJGauge *g=BtlMember_GetActiveGauge(c);BtlActJMember *gm=BtlMember_GetActive(c);
   if(!g||g->health<=0||!gm||!ct_is_moro(gm->chara)||BtlChar_IsFrozen(c)||ChrCam_IsCutActive(c))continue;
   int tgt=Port_CamTarget(gi);if(tgt<0||tgt>=ctRoster()||!Port_IsEnemy(gi,tgt))continue;
   BtlActJChr *en=BtlChar_Get(tgt);if(!en||BtlChar_IsDead(en)||!BtlAct_IsTechniqueId(BtlAct_GetCurrent(en))||Port_ActorMoroStacks(gi)>=200)continue;
   int act=BtlAct_GetCurrent(c);
   if(sCpuGrabCooldown[gi]<20)sCpuGrabCooldown[gi]=20;

   if(act!=0x38&&(act==0||act==10||act==11||act==12||act==13)&&ct_read(c,0x94c)==-1&&BtlChar_IsFree(c)&&!ct_holding(gi,0x1u))ct_guard(c,gi,120,120,16);
  }
 }

 {
  extern int Port_ActorNeedsGrabCopy(int);
  int gi;
  for(gi=0;gi<ctRoster()&&gi<16;gi++){
   BtlActJChr *c=BtlChar_Get(gi);if(!c||Port_TargetHuman(gi)||sCpuGrabCooldown[gi]>0)continue;
   BtlActJGauge *g=BtlMember_GetActiveGauge(c);if(!g||g->health<=0||BtlChar_IsFrozen(c)||ChrCam_IsCutActive(c))continue;
   if(!Port_ActorNeedsGrabCopy(gi)||!BtlChar_IsFree(c)||ct_read(c,0x94c)!=-1||Port_ClashActorBusy(gi)||ct_hold_active(gi))continue;
   {BtlActJMember *mm0=BtlMember_GetActive(c);if(mm0&&ct_is_moro(mm0->chara)&&Port_Setting("cpu_character_ai",1)&&!ct_window_open(gi))continue;}
   if(BtlAct_GetCurrent(c)==0x37&&ct_read(g,12)>=35000&&ct_read(g,12)<50000&&ct_read(g,20)>=100000)continue;
   int tgt=Port_CamTarget(gi);if(tgt<0||tgt>=ctRoster()||!Port_IsEnemy(gi,tgt))continue;
   BtlActJChr *en=BtlChar_Get(tgt);float *p1=(float*)BtlChar_GetPos(c),*p2=en?(float*)BtlChar_GetPos(en):0;
   if(!en||BtlChar_IsDead(en)||BtlChar_IsFrozen(en)||ChrCam_IsCutActive(en)||!p1||!p2)continue;
   float dx=p1[0]-p2[0],dy=p1[1]-p2[1],dz=p1[2]-p2[2],d2=dx*dx+dy*dy+dz*dz;
   BtlActJMember *gm=BtlMember_GetActive(c);
   int isMoro73=(gm&&(Port_IsBeta25()?gm->chara==225:gm->chara==390));
   int isGrabCopier=(gm&&(gm->chara==545||(Port_IsBeta25()?(gm->chara>=224&&gm->chara<=226):(gm->chara>=389&&gm->chara<=391))));
   int smartGrab=Port_Setting("cpu_moro73_smart",1);
   if(smartGrab){
    int eAct=BtlAct_GetCurrent(en);
    if(sCpuGrabBackoff[gi]>0)continue;
    if(eAct==0x38||(eAct>=205&&eAct<=229)||BtlAct_IsTechniqueId(eAct))continue;
    if(gm&&gm->chara==545&&Port_ActorEffectivePower(tgt)<=Port_ActorEffectivePower(gi))continue;
   }
   if(isMoro73){
    if(d2<=0xf20000p-15f){
     BtlAct_SetQueue(c,0,0xB5);if(smartGrab)ct_grab_attempt(gi,tgt);
     sCpuGrabCooldown[gi]=60;
    }else if(d2<=0xafc800p-11f){
     BtlAct_SetQueue(c,0,0x34);
     sCpuGrabCooldown[gi]=35;
    }
   }else if(isGrabCopier){
    static unsigned char sCpuGrabTechAlt[16];
    if(d2<=0xe10000p-14f){
     if(BtlAct_CanUseTechnique(c,3)&&(sCpuGrabTechAlt[gi]||d2>0xf20000p-15f)){
      sCpuGrabTechAlt[gi]=0;
      BtlAct_SetQueue(c,0,BtlAct_GetTechniqueAction(c,3));if(smartGrab)ct_grab_attempt(gi,tgt);
      sCpuGrabCooldown[gi]=90;
     }else if(d2<=0xf20000p-15f){
      sCpuGrabTechAlt[gi]=1;
      BtlAct_SetQueue(c,0,0xB5);if(smartGrab)ct_grab_attempt(gi,tgt);
      sCpuGrabCooldown[gi]=75;
     }else{
      BtlAct_SetQueue(c,0,0x34);
      sCpuGrabCooldown[gi]=40;
     }
    }else if(d2<=0x992000p-11f){BtlAct_SetQueue(c,0,0x34);sCpuGrabCooldown[gi]=45;}
   }else{
    if(d2<=0xe10000p-16f){BtlAct_SetQueue(c,0,0x34);sCpuGrabCooldown[gi]=90;}
    else if(d2<=0xdc8000p-13f){BtlAct_SetQueue(c,0,0x34);sCpuGrabCooldown[gi]=60;}
   }
  }
 }
 for(i=0;i<ctRoster()&&i<16;i++){
  if(sCpuClashCooldown[i]>0)sCpuClashCooldown[i]--;
  BtlActJChr *c=BtlChar_Get(i);if(!c||Port_TargetHuman(i)||sCpuClashCooldown[i]>0)continue;
  BtlActJGauge *g=BtlMember_GetActiveGauge(c);if(!g||g->health<=0)continue;
  int egoPress=0;{BtlActJMember *cm=BtlMember_GetActive(c);egoPress=(cm&&cm->chara==425&&Port_Setting("cpu_ego_zenkai_press",1)&&Port_ActorEgo(i)>=50);}
  if(ct_read(g,12)<(egoPress?25000:40000))continue;
  int act=BtlAct_GetCurrent(c);
  if(!(act==0||act==10||act==11||act==12||act==13)||ct_read(c,0x94c)!=-1||!BtlChar_IsFree(c)||BtlChar_IsFrozen(c)||ChrCam_IsCutActive(c))continue;
  int tgt=Port_CamTarget(i);
  if(tgt<0||tgt>=ctRoster()||!Port_IsEnemy(i,tgt))continue;
  BtlActJChr *en=BtlChar_Get(tgt);if(!en||BtlChar_IsDead(en))continue;
  if(!BtlAct_IsTechniqueId(BtlAct_GetCurrent(en)))continue;
  BtlActJMember *mm=BtlMember_GetActive(c),*em=BtlMember_GetActive(en);if(!mm||!em)continue;
  extern long long Port_CharaPowerValue(int,int);
  long long myP=Port_CharaPowerValue(mm->chara,mm->costume),enP=Port_CharaPowerValue(em->chara,em->costume);
  if(egoPress){long long ep=Port_ActorEffectivePower(i),xp=Port_ActorEffectivePower(tgt);if(ep>0)myP=ep;if(xp>0)enP=xp;if(myP<=0||enP<=0||myP<enP/3)continue;}
  else if(myP<=0||enP<=0||myP<enP/2||enP<myP/2)continue;
  int slot=ct_skill_ok(c,i,1)?1:(BtlAct_CanUseSkill(c,0)?0:-1);
  if(slot>=0){sCpuClashCooldown[i]=ct_jit(i,0xC1Au,240);if(ct_legacy_allow(i,0xC1Bu))BtlAct_SetQueue(c,0,BtlAct_GetSkillAction(c,slot));}
 }
 ct_brain_tick();
}


static const int sCtActSlots[5]={0x94c,0x954,0x958,0x95c,0x960};
void Port_CpuTacticsTick(void){
 int i,k,snap[16][5];unsigned mask=0;
 if(!ct_gate())return;
 for(i=0;i<ctRoster()&&i<16;i++){BtlActJChr *c=BtlChar_Get(i);if(!c||!Port_ClashActorBusy(i))continue;mask|=1u<<i;for(k=0;k<5;k++)snap[i][k]=ct_read(c,sCtActSlots[k]);}
 ct_tick_body();
 for(i=0;i<ctRoster()&&i<16;i++){BtlActJChr *c=BtlChar_Get(i);int changed=0;if(!c||!(mask&(1u<<i)))continue;
  for(k=0;k<5;k++)if(ct_read(c,sCtActSlots[k])!=snap[i][k]){*(int*)((unsigned char*)c+sCtActSlots[k])=snap[i][k];changed=1;}
  if(changed)fprintf((__acrt_iob_func(2)),"bt3: cpu tactics: actor%d action dropped during clash\n",i);
 }
}
static int ct_pressure(int hp,int max,int ki,int enemyHp,int enemyMax,int enemyKi,int lastHp,int tierBehind){
 int ownPct,enemyPct,score=0;if(hp<=0||max<=0||enemyHp<=0||enemyMax<=0)return -1;
 ownPct=(int)((long long)hp*100/max);enemyPct=(int)((long long)enemyHp*100/enemyMax);
 if(ownPct<=50)score++;if(enemyPct-ownPct>=25)score+=2;
 if((long long)enemyKi-ki>=20000)score++;if(lastHp>hp)score++;if(tierBehind)score+=2;
 if(Port_Setting("cpu_adaptive_learning",1)){
  if(enemyPct-ownPct>=35) score+=2;
  else if(ownPct-enemyPct>=40) score-=1;
 }
 return score;
}

int Port_CpuFormTier(int chara,int *family,int *tier){ct_tier(chara,family,tier);return *family!=0;}




extern long long Port_CharaPowerValue(int,int);

extern int Port_WorldFinalRank(int);
extern long long Port_WorldFinalPower(int,long long);
static long long ct_battle_power(int actor,int character,int costume){
 return Port_WorldFinalPower(Port_WorldFinalRank(actor),Port_CharaPowerValue(character,costume));
}


static int ct_deficit(int ownMax,int preset){
 int d;
 if(preset<=0)d=ownMax/10;else if(preset==1)d=ownMax/20;else return 0;
 return d>10000?d:10000;
}


static int ct_has_stronger_branch(int current,int costume,long long power){
 int id,family,tier,f,t;ct_tier(current,&family,&tier);
 if(family<=0)return 0;
 for(id=0;id<1024;id++){
  ct_tier(id,&f,&t);
  if(id!=current&&f==family&&t>0&&Port_CharaPowerValue(id,costume)>power)return 1;
 }
 return 0;
}

static int ct_can_reach_power(BtlActJChr *c,long long threat){
 int k;BtlActJMember *m=BtlMember_GetActive(c);
 if(!m||threat<=0)return 0;
 for(k=0;k<4;k++){int dest=Port_Beta8FormSlotTargetForCostume(m->chara,m->costume,k,BtlParam_GetSlotId(c,k));
  if(dest<0||dest>=1024||dest==255||dest==m->chara)continue;
  if(!Port_IsFormAllowed(m->chara,m->costume,dest)||Port_IsFormExhausted(dest)||!BtlAct_CanTransform(c,k,0,1))continue;
  if(Port_CharaPowerValue(dest,m->costume)>=threat)return 1;
 }
 return 0;
}
static int Port_CpuTransformSlot(BtlActJChr *c){
 static const int queues[]={0x94c,0x954,0x958,0x95c,0x960};
 CpuTacticsState *s;BtlActJChr *enemy;BtlActJMember *m,*em;BtlActJGauge *g,*eg;
 int who=c->player,target,scope,preset,action,k,current,family,tier;
 int ownHpMax,ownHp,enemyHp,need,jump,best=-1,bestTier=0,bestCost=0,bestDest=0;
 int haveFamily=0,haveAny=0,outclassed=0,urgent=0;
 long long ownPow,enemyPow,bestPow=0;
 if(who<0||who>=16||BulmaGuest(who)||!ct_gate()||Port_TargetHuman(who)||ct_read(c,0x1278)!=1||Port_ClashActorBusy(who))return -1;{extern int DFHoldTransform(int);if(DFHoldTransform(who))return -1;}
 scope=Port_Setting(Port_ModesFight()!=2&&Port_Team(who)==Port_Team(0)?"cpu_transform_allies":"cpu_transform_enemies",1);
 {int scenario=Port_ScenarioCpuScope(who);if(scenario>=0)scope=scenario;}
 if(!(sCpuPolicyLogged&(1u<<who))){sCpuPolicyLogged|=1u<<who;fprintf((__acrt_iob_func(2)),"bt3: cpu policy: actor%d scope%d native_allowed%d effective_override%d mode%d mod%d\n",who,scope,ct_read(c,0x1300),Port_CpuTransformOverride(c),Battle_GetMode(),Port_ModesFight());}
 if(scope<1||scope>2)return -1;
 s=&sCpuTactics[who];if(s->age<s->nextEval)return -1;s->nextEval=s->age+10;
 m=BtlMember_GetActive(c);g=BtlMember_GetActiveGauge(c);current=m->chara;
 if(s->chara!=current){s->chara=current;s->lastHp=g->health;sCpuHpWindow[who]=g->health;sCpuHpWindowAge[who]=s->age;}
 if(sCpuHpWindow[who]<=0)sCpuHpWindow[who]=g->health;
 int hpDropPct5s=(ct_read(g,4)>0&&sCpuHpWindow[who]>g->health)?(int)((long long)(sCpuHpWindow[who]-g->health)*100/ct_read(g,4)):0;
 if(s->age-sCpuHpWindowAge[who]>=150){sCpuHpWindow[who]=g->health;sCpuHpWindowAge[who]=s->age;}
 target=Port_CamTarget(who);if(target<0||target>=ctRoster()||target==who||Port_Team(target)==Port_Team(who))return -1;
 enemy=BtlChar_Get(target);if(!enemy)return -1;eg=BtlMember_GetActiveGauge(enemy);em=BtlMember_GetActive(enemy);
 ct_tier(current,&family,&tier);
 preset=Port_Setting("cpu_tactics_preset",1);if(preset<0||preset>2)preset=1;
 ownPow=ct_battle_power(who,m->chara,m->costume);
 enemyPow=ct_battle_power(target,em->chara,em->costume);
 {extern int Port_StoryActorPower(int,int);int a=Port_StoryActorPower(who,m->chara),b=Port_StoryActorPower(target,em->chara);if(a>0)ownPow=a;if(b>0)enemyPow=b;}
 if(ownPow<=0||enemyPow<=0){ownPow=ct_read(g,4);enemyPow=ct_read(eg,4);}
 ownHpMax=ct_read(g,4);ownHp=g->health;enemyHp=eg->health;
 s->lastHp=ownHp;
 if(ownPow<=0||enemyPow<=0||ownHp<=0||enemyHp<=0)return -1;


 {extern int Port_ScenarioCpuFormGoal(int,int,int);int ready=1;
  if(s->age<s->nextTransform)ready=0;
  action=BtlAct_GetCurrent(c);if((action!=7&&action!=11&&action!=15)||BtlChar_IsFrozen(c)||ChrCam_IsCutActive(c))ready=0;
  for(k=0;k<5;k++)if(ct_read(c,queues[k])!=-1)ready=0;
  if(ct_read(c,0xd98)||ct_read(c,0xdac)||ct_read(c,0xdb8))ready=0;
  if(ready)for(k=0;k<4;k++){int dest=BtlParam_GetSlotId(c,k);dest=Port_Beta8FormSlotTargetForCostume(current,m->costume,k,dest);
   if(!Port_IsFormAllowed(current,m->costume,dest))continue;
   if(!Port_ScenarioCpuFormGoal(who,current,dest)||!BtlAct_CanTransform(c,k,1,1))continue;
   sCpuChain[who]=1;fprintf((__acrt_iob_func(2)),"bt3: cpu scenario progression: actor%d %d->%d slot%d native admitted\n",who,current,dest,k);return k;
  }
 }

 int enemiesAlive=0,alliesAlive=0,nearbyEnemies=0;
 long long maxEnemyPow=enemyPow,sumEnemyPow=0;
 float *myPos=(float*)BtlChar_GetPos(c);
 {
  int j,cnt=ctRoster();
  for(j=0;j<cnt&&j<16;j++){
   BtlActJChr *other=BtlChar_Get(j);if(!other)continue;
   BtlActJGauge *og=BtlMember_GetActiveGauge(other);if(!og||og->health<=0)continue;
   if(Port_Team(j)==Port_Team(who)){alliesAlive++;continue;}
   enemiesAlive++;
   BtlActJMember *om=BtlMember_GetActive(other);
   long long ep=om?Port_CharaPowerValue(om->chara,om->costume):0;
   {extern int Port_StoryActorPower(int,int);int sp=om?Port_StoryActorPower(j,om->chara):0;if(sp>0)ep=sp;}
   if(ep<=0)ep=ct_read(og,4);
   if(ep>maxEnemyPow)maxEnemyPow=ep;
   sumEnemyPow=ctAddPower(sumEnemyPow,ep);
   if(myPos){
    float *epos=(float*)BtlChar_GetPos(other);
    if(epos){
     float dx=myPos[0]-epos[0],dy=myPos[1]-epos[1],dz=myPos[2]-epos[2];
     if(dx*dx+dy*dy+dz*dz<=0x992000p-13f)nearbyEnemies++;
    }
   }
  }
 }
 int ownHpPct=(ownHpMax>0)?(int)((long long)ownHp*100/ownHpMax):100;
 int outnumbered=(enemiesAlive>alliesAlive);
 if(s->age<4){
   fprintf((__acrt_iob_func(2)),"bt3: CPU roster actor%d count%d allies%d enemies%d max%lld sum%lld\n",who,ctRoster(),alliesAlive,enemiesAlive,maxEnemyPow,sumEnemyPow);
 }
 int swarmed=(nearbyEnemies>=2&&ownHpPct<=85)||(nearbyEnemies>=3&&ownHpPct<=95);
 int battered=(ownHpPct<=55)||(hpDropPct5s>=18);
 long long threatPow=(outnumbered&&sumEnemyPow>maxEnemyPow)?sumEnemyPow:maxEnemyPow;
 extern int Port_WasActorExhausted(int);
 int wasExhausted=Port_WasActorExhausted(who);
 {int dp=ct_broly_damp(who,current);if(dp<100)threatPow=threatPow/100*dp+threatPow%100*dp/100;}




 if(!wasExhausted&&s->age>=s->nextTransform&&Port_Setting("cpu_stamina_care",1)&&Port_Setting("form_exhaustion_enabled",1)&&Port_FormDrainActive(who)){
  int st=Port_FormStaminaOf(who),lim=(ct_broly_kind(current)==2&&Port_Setting("cpu_skill_smart",1))?10000:25000;
  if(lim==25000)lim=(sCtB[who].plan==3||sCtB[who].eHpPct<=25)?15000:35000;
  action=BtlAct_GetCurrent(c);
  if(st>=0&&st<lim&&(action==0||action==7||action==10||action==11||action==12||action==13||action==15)&&!BtlChar_IsFrozen(c)&&!ChrCam_IsCutActive(c)&&!ct_read(c,0xd98)&&!ct_read(c,0xdac)&&!ct_read(c,0xdb8)){
   for(k=0;k<5;k++)if(ct_read(c,queues[k])!=-1)break;
   if(k==5){extern int Port_IsFormExhausted(int);int pick=-1,pickDest=-1;long long pickPow=-1,curPow=Port_CharaPowerValue(current,m->costume);
    for(k=0;k<4;k++){
     int dest=BtlParam_GetSlotId(c,k),df,dt;long long pw;
     dest=Port_Beta8FormSlotTargetForCostume(current,m->costume,k,dest);
     if(dest<0||dest>=1024||dest==255||dest==current)continue;
     if(!Port_IsFormAllowed(current,m->costume,dest)||Port_IsFormExhausted(dest))continue;
     if(!BtlAct_CanTransform(c,k,0,1))continue;
     ct_tier(dest,&df,&dt);
     if(family>0&&tier>=1&&df==family&&dt==tier-1){pick=k;pickDest=dest;break;}
     pw=Port_CharaPowerValue(dest,m->costume);
     if(pw>0&&curPow>0&&pw<curPow&&pw>pickPow){pickPow=pw;pick=k;pickDest=dest;}
    }
    if(pick>=0){
     sCpuChain[who]=-1;
     fprintf((__acrt_iob_func(2)),"bt3: cpu stamina: actor%d requests lower tier (stamina %d) slot%d %d->%d\n",who,st,pick,current,pickDest);
     return pick;
    }
   }
  }
 }

 if(!wasExhausted&&family>0&&tier>=1&&s->age>=s->nextTransform&&Port_Setting("cpu_transform_windows",1)&&Port_Setting("form_exhaustion_enabled",1)&&Port_FormDrainActive(who)
    &&!(ct_broly_kind(current)==2&&Port_Setting("cpu_skill_smart",1))&&threatPow>0&&threatPow<=ownPow/5&&!swarmed&&!battered){
  action=BtlAct_GetCurrent(c);
  if((action==0||action==7||action==10||action==11||action==12||action==13||action==15)&&!BtlChar_IsFrozen(c)&&!ChrCam_IsCutActive(c)&&!ct_read(c,0xd98)&&!ct_read(c,0xdac)&&!ct_read(c,0xdb8)){
   for(k=0;k<5;k++)if(ct_read(c,queues[k])!=-1)break;
   if(k==5)for(k=0;k<4;k++){int dest=BtlParam_GetSlotId(c,k),df,dt;
    dest=Port_Beta8FormSlotTargetForCostume(current,m->costume,k,dest);
    if(dest<0||dest>=1024||dest==255||dest==current)continue;ct_tier(dest,&df,&dt);
    if(df!=family||dt!=tier-1||!Port_IsFormAllowed(current,m->costume,dest)||Port_IsFormExhausted(dest)||!BtlAct_CanTransform(c,k,0,1))continue;

    if(Port_CharaPowerValue(dest,m->costume)<ctAddPower(threatPow,threatPow/2))continue;
    sCpuChain[who]=-2;
    fprintf((__acrt_iob_func(2)),"bt3: cpu power save: actor%d requests lower tier (%lld vs %lld) slot%d %d->%d\n",who,ownPow,threatPow,k,current,dest);
    return k;
   }
  }
 }


 if(!PU_AtLeastPercent(threatPow,ownPow,85)&&!swarmed&&!battered&&!wasExhausted)return -1;

 jump=PU_AtLeastPercent(maxEnemyPow,ownPow,150)||(swarmed&&ownHpPct<=50)||(hpDropPct5s>=30)||(outnumbered&&PU_AtLeastPercent(sumEnemyPow,ownPow,200)&&ownHpPct<=70);
 if(!jump&&!wasExhausted&&ct_broly_kind(current)==2&&Port_Setting("cpu_skill_smart",1))return -1;

 if(!jump&&!wasExhausted&&!swarmed&&sCtB[who].plan==2&&ownHpPct>50&&!ct_can_reach_power(c,threatPow))return -1;

 outclassed=preset>=1&&PU_AtLeastPercent(threatPow,ownPow,110);
 if(!jump&&!swarmed&&!battered&&!wasExhausted&&!outclassed){

  need=ct_deficit(ownHpMax,preset);
  if(enemyHp-ownHp<need)return -1;
 }
 if(!jump&&!swarmed&&!battered&&!outclassed&&scope==2&&ownHp>=enemyHp)return -1;
 if(s->age<s->nextTransform)return -1;



 {int ca=BtlAct_GetCurrent(c),qa=BtlAct_GetQueued(c);if((ca>=0xEC&&ca<=0xF0)||(qa>=0xEC&&qa<=0xF0))return -1;}


 urgent=jump&&(swarmed||outnumbered||PU_AtLeastPercent(threatPow,ownPow,300)||ownHpPct<=50);


 if(!wasExhausted&&s->age<s->staminaHold&&!(urgent&&ownHpPct<=35)){
  if((s->age%150)==0)fprintf((__acrt_iob_func(2)),"bt3: cpu transform held: actor%d recovering stamina after a step-down\n",who);
  return -1;}
 if(!wasExhausted&&!urgent&&Port_Setting("cpu_adaptive_learning",1) && sCpuAntiPatternTicks[who]>0){
  float *p1=(float*)BtlChar_GetPos(c), *p2=enemy?(float*)BtlChar_GetPos(enemy):0;
  if(p1 && p2){
   float dx=p1[0]-p2[0],dy=p1[1]-p2[1],dz=p1[2]-p2[2];
   if(dx*dx+dy*dy+dz*dz <= 0xe10000p-16f) return -1;
  }
 }
 action=BtlAct_GetCurrent(c);
 if(!wasExhausted&&!urgent){
  if((action!=0&&action!=7&&action!=10&&action!=11&&action!=12&&action!=13&&action!=15)||BtlChar_IsFrozen(c)||ChrCam_IsCutActive(c))return -1;
  for(k=0;k<5;k++)if(ct_read(c,queues[k])!=-1)return -1;
  if(ct_read(c,0xd98)||ct_read(c,0xdac)||ct_read(c,0xdb8))return -1;
 } else if(BtlChar_IsFrozen(c)||ChrCam_IsCutActive(c)||!BtlChar_IsFree(c)) {
  return -1;
 }


 if(!wasExhausted&&Port_Setting("cpu_transform_windows",1)){
  int eMax=ct_read(eg,4);
  if(eMax>0&&(long long)enemyHp*5<=(long long)eMax&&ownPow>=enemyPow&&ownHpPct>25)return -1;
  if(!(jump&&ownHpPct<=35)&&!PU_AtLeastPercent(threatPow,ownPow,300)&&!ct_safe_window(who,target)){if(++sCtB[who].tfWait<15)return -1;}
  sCtB[who].tfWait=0;
 }

 if(s->target!=target){s->target=target;s->triedSlot=0;s->lastBaseSlot=0;s->reverts=0;s->formAge=0;s->formChara=current;}
 if(s->formChara!=current){s->formChara=current;s->formAge=0;}else if(s->formAge<1000000)s->formAge++;
 if(family>0&&tier==1&&!wasExhausted){

  int spent=72;
  if(enemyHp-ownHp>=ownHpMax/3)spent=24;
  if(s->formAge>=spent&&s->reverts<1&&ct_has_stronger_branch(current,m->costume,ownPow)){
   for(k=0;k<4;k++){
    int dest=BtlParam_GetSlotId(c,k),df,dt;
    dest=Port_Beta8FormSlotTargetForCostume(current,BtlMember_GetActive(c)->costume,k,dest);
    if(dest<0||dest>=1024||dest==255||dest==current)continue;ct_tier(dest,&df,&dt);
    if(!Port_IsFormAllowed(current,BtlMember_GetActive(c)->costume,dest))continue;
  if(Port_IsFormExhausted(dest))continue;
    if(df!=family||dt!=0)continue;
    if(!BtlAct_CanTransform(c,k,0,1))continue;
    s->triedSlot|=1u<<(s->lastBaseSlot&3);s->reverts++;s->formAge=0;sCpuChain[who]=0;
    fprintf((__acrt_iob_func(2)),"bt3: cpu transform: actor%d vuelve a base (salida%d no alcanzo, %lld vs %lld), slot%d base%d\n",who,s->lastBaseSlot,ownPow,enemyPow,k,dest);
    return k;
   }
  }
 }
 for(k=0;k<4;k++){
  int dest=BtlParam_GetSlotId(c,k),cost=BtlParam_GetSlotCost(c,k),df,dt,inFamily;
  long long pw;
  dest=Port_Beta8FormSlotTargetForCostume(current,BtlMember_GetActive(c)->costume,k,dest);
  if(dest<0||dest>=1024||dest==255||dest==current)continue;ct_tier(dest,&df,&dt);
  if(!Port_IsFormAllowed(current,BtlMember_GetActive(c)->costume,dest))continue;
  if(Port_IsFormExhausted(dest))continue;
  if(!Port_Setting("form_exhaustion_enabled",1) && Port_Setting("cpu_bt4_tactics",1) && sBt4FatigueTicks[who]>=1200 && tier>=2 &&
     family && family==df && dt==tier-1 && !(ct_broly_kind(current)==2&&Port_Setting("cpu_skill_smart",1)) && BtlAct_CanTransform(c,k,1,1)){
   sBt4FatigueTicks[who]=0;
   fprintf((__acrt_iob_func(2)), "bt3: cpu bt4: actor%d tired, one form down\n", who);
   return k;
  }
  if(BtlParam_GetSlotA0(c,k)==1)continue;
  if(family&&family==df&&dt<=tier)continue;
  inFamily=(family&&family==df&&dt>tier);
  if(cost<=0&&!inFamily)continue;
   if(!BtlAct_CanTransform(c,k,1,1)){
    if((jump||wasExhausted)&&s->age>=(urgent?20:60)&&s->age>=sCpuDesperationStockCd[who]&&BtlAct_CanTransform(c,k,0,1)){
     int needBlast=BtlParam_GetSlotCost(c,k),curBlast=ct_read(g,20),maxBlast=ct_read(g,24);
     if(ct_cheats()&&needBlast>curBlast&&maxBlast>=needBlast){*(int*)((unsigned char*)g+20)=needBlast;sCpuDesperationStockCd[who]=s->age+(wasExhausted?30:240);}
    }
    if(!BtlAct_CanTransform(c,k,1,1)){
     if(wasExhausted&&inFamily&&(s->age%120)==0)fprintf((__acrt_iob_func(2)),"bt3: cpu retransform blocked: actor%d %d->%d (slot%d cost%d blast%d/%d can0=%d)\n",who,current,dest,k,BtlParam_GetSlotCost(c,k),ct_read(g,20),ct_read(g,24),BtlAct_CanTransform(c,k,0,1));
     continue;
    }
   }
   if(!wasExhausted&&tier==0&&(s->triedSlot&(1u<<(k&3))))continue;
   pw=Port_CharaPowerValue(dest,BtlMember_GetActive(c)->costume);
   if(jump&&!wasExhausted&&dt>=3&&dt>tier+1&&ct_read(g,12)<20000&&Port_Setting("cpu_stamina_care",1)&&Port_Setting("form_exhaustion_enabled",1))continue;
   if(jump||(wasExhausted&&battered)){


    long long want=ctAddPower(threatPow,threatPow/10);
    int enough=(pw>=want),curEnough=(best>=0&&bestPow>=want);
    if(best<0||(enough&&(!curEnough||pw<bestPow))||(!enough&&!curEnough&&(pw>bestPow||(pw==bestPow&&(dt>bestTier||(dt==bestTier&&cost>bestCost)))))){best=k;bestPow=pw;bestCost=cost;bestTier=dt;bestDest=dest;}
   }else if(inFamily&&preset>=1){


    int enough=(pw>=threatPow),curEnough=(best>=0&&bestPow>=threatPow);
    if(!haveFamily){haveFamily=1;best=k;bestPow=pw;bestCost=cost;bestTier=dt;bestDest=dest;}
    else if(enough&&(!curEnough||dt<bestTier||(dt==bestTier&&pw<bestPow))){best=k;bestPow=pw;bestCost=cost;bestTier=dt;bestDest=dest;}
    else if(!enough&&!curEnough&&(pw>bestPow||(pw==bestPow&&dt>bestTier))){best=k;bestPow=pw;bestCost=cost;bestTier=dt;bestDest=dest;}
   }else if(wasExhausted&&inFamily){

    int enough=(pw>=threatPow);
    int curEnough=(best>=0&&bestPow>=threatPow);
    if(best<0){best=k;bestPow=pw;bestCost=cost;bestTier=dt;bestDest=dest;}
    else if(enough&&(!curEnough||dt<bestTier||(dt==bestTier&&pw<bestPow))){best=k;bestPow=pw;bestCost=cost;bestTier=dt;bestDest=dest;}
    else if(!enough&&!curEnough&&(pw>bestPow||(pw==bestPow&&dt>bestTier))){best=k;bestPow=pw;bestCost=cost;bestTier=dt;bestDest=dest;}
   }else if(inFamily){
    if(!haveFamily){haveFamily=1;best=k;bestTier=dt;bestDest=dest;}
    else if(dt<bestTier){best=k;bestTier=dt;bestDest=dest;}
   }else if(!haveFamily){
    if(!haveAny){haveAny=1;best=k;bestCost=cost;bestDest=dest;}
    else if(cost<bestCost){best=k;bestCost=cost;bestDest=dest;}
   }
  }
  if(best<0&&urgent&&(s->age%150)==0)fprintf((__acrt_iob_func(2)),"bt3: cpu transform blocked: actor%d urgent (%lld vs %lld, hp %d%%) but no usable slot\n",who,ownPow,threatPow,ownHpPct);
  if(best<0&&s->triedSlot){s->triedSlot=0;return -1;}
  if(best>=0){


   if(s->failDest==bestDest&&s->failFrom==current){if(++s->failCount>=4){s->failCount=0;s->nextTransform=s->age+300;
     fprintf((__acrt_iob_func(2)),"bt3: cpu transform: actor%d %d->%d did not land 4 times, backing off\n",who,current,bestDest);return -1;}}
   else{s->failDest=bestDest;s->failFrom=current;s->failCount=1;}
   if(tier==0)s->lastBaseSlot=best;
   sCpuChain[who]=(jump||wasExhausted||(bestPow>0&&bestPow<threatPow))?1:0;
  fprintf((__acrt_iob_func(2)),"bt3: cpu transform: actor%d slot%d destino%d power %lld vs %lld, health %d vs %d, jump%d rama%d paso%d actual%d\n",who,best,bestDest,ownPow,enemyPow,ownHp,enemyHp,jump,family,tier,current);
 }
 return best;
}


int Port_CpuTransformRetry(int who){return who>=0&&who<16&&sCpuTactics[who].failCount>=2;}
static void Port_CpuTacticsQueued(BtlActJChr *c,int slot,int success){
 static const int cooldowns[]={240,150,90};int p=Port_Setting("cpu_tactics_preset",1),who=c->player,wait,chain;
 if(who>=0&&who<16){chain=sCpuChain[who];sCpuChain[who]=0;}else chain=0;
 if(who<0||who>=16)return;
 /* Negative values are voluntary drop requests, not rapid chains. */
 if(chain<0){
  CpuTacticsState *state=&sCpuTactics[who];
  if(!success){
   if(state->nextTransform<state->age+30)state->nextTransform=state->age+30;
   return;
  }
  if(chain==-1)state->staminaHold=state->age+450;
  state->formAge=0;
  chain=0;
 }
 if(!success)return;
 if(p<0||p>2)p=1;
 if(Port_Setting("cpu_adaptive_learning",1)){
  BtlActJGauge *qg=BtlMember_GetActiveGauge(c);
  sCpuPatternNoteAction[who]=235;
  sCpuPatternNoteHp[who]=qg?qg->health:0;
  sCpuPatternNoteTime[who]=0;
 }
 wait=chain?30:cooldowns[p];
  sCpuTactics[who].nextTransform=sCpuTactics[who].age+wait;
 fprintf((__acrt_iob_func(2)),"bt3: cpu tactics: actor%d slot%d admitted through ordinary transform, cooldown%d ticks\n",who,slot,wait);}



static void ct_open_window(CtBrain *s,int kind,int len){int now=ct_now();s->winKind=kind;s->winOpen=now;s->winClose=now+len;s->winNew=kind;}
static int ct_window_open(int who){CtBrain *s;int now;if(who<0||who>=16)return 0;s=&sCtB[who];now=ct_now();return s->sensed&&s->winKind&&now>=s->winOpen&&now<s->winClose;}

static void ct_sense(int i,BtlActJChr *c,BtlActJGauge *g){
 CtBrain *s=&sCtB[i];int now=ct_now(),tgt=Port_CamTarget(i),max=ct_read(g,4),la,ea,k;BtlActJChr *en;BtlActJGauge *eg;BtlActJMember *em;float *p1,*p2,dx,dy,dz,d;
 s->hpPct=max>0?(int)((long long)g->health*100/max):100;
 if(!s->hpMark||now-s->hpMarkAt>=150||now<s->hpMarkAt){s->hpMark=g->health;s->hpMarkAt=now;}
 else if(max>0&&(long long)(s->hpMark-g->health)*100>=(long long)max*15){s->adrenUntil=now+90;s->hpMark=g->health;s->hpMarkAt=now;}
 s->winNew=0;
 en=(tgt>=0&&tgt<ctRoster()&&Port_IsEnemy(i,tgt))?BtlChar_Get(tgt):0;
 if(!en||BtlChar_IsDead(en)){s->sensed=0;s->tgt=-1;return;}
 eg=BtlMember_GetActiveGauge(en);em=BtlMember_GetActive(en);
 p1=(float*)BtlChar_GetPos(c);p2=(float*)BtlChar_GetPos(en);
 if(!eg||!em||!p1||!p2){s->sensed=0;return;}
 dx=p1[0]-p2[0];dy=p1[1]-p2[1];dz=p1[2]-p2[2];d=ct_sqrtf(dx*dx+dy*dy+dz*dz);
 ea=BtlAct_GetCurrent(en);
 {int emax=ct_read(eg,4);s->eHpPct=emax>0?(int)((long long)eg->health*100/emax):100;}
 if(s->tgt!=tgt||!s->sensed){


  if(s->tgt>=0&&s->tgt<16){for(k=0;k<3;k++)s->rivHurt[s->tgt][k]=s->hurtBy[k];for(k=0;k<4;k++)s->rivEvade[s->tgt][k]=s->foeEvade[k];}
  s->tgt=tgt;s->eAct=s->eLastAct=ea;s->d=s->lastD=d;s->closing=0x0p0f;s->winKind=0;s->eChara=em->chara;s->defSeenAct=-1;
  if(tgt<16){for(k=0;k<3;k++)s->hurtBy[k]=s->rivHurt[tgt][k];for(k=0;k<4;k++)s->foeEvade[k]=s->rivEvade[tgt][k];}else for(k=0;k<4;k++)s->foeEvade[k]=0;
  s->lastEHpPct=s->eHpPct;s->sensed=1;
  if(Port_TargetHuman(tgt)&&ct_mem_on()&&!s->hurtBy[0]&&!s->hurtBy[1]&&!s->hurtBy[2])ct_mem_seed(s);
  return;
 }
 la=s->eAct;s->eLastAct=la;s->eAct=ea;s->lastD=s->d;s->d=d;s->closing=s->lastD-d;
 if(ct_is_down(ea)&&!ct_is_down(la))s->eDownAt=now;


 if(s->lastHp>g->health&&max>0&&(long long)(s->lastHp-g->health)*100>=max){
  int cls=(ct_melee_act(ea)||ct_melee_act(la))?0:(BtlAct_IsTechniqueId(ea)||BtlAct_IsTechniqueId(la))?1:2,j;
  if(++s->hurtBy[cls]>40)for(j=0;j<3;j++)s->hurtBy[j]/=2;
  if(Port_TargetHuman(tgt)&&ct_mem_on())ct_mem_note_hurt(cls);
 }
 s->lastHp=g->health;



 if(now-s->moodTick>=30||now<s->moodTick){int dE=s->lastEHpPct-s->eHpPct,dO=s->lastOwnPct-s->hpPct,ms;
  if(s->moodTick){if(dE>0&&dE<60)s->mood+=dE*3;if(dO>0&&dO<60)s->mood-=dO*3;}
  if(s->mood>0)s->mood-=2;else if(s->mood<0)s->mood+=2;
  if(s->mood>100)s->mood=100;if(s->mood<-100)s->mood=-100;
  ms=s->mood>=50?1:s->mood<=-50?-1:0;
  if(ms!=s->moodState){s->moodState=ms;if(ms)fprintf((__acrt_iob_func(2)),"bt3: cpu mood: actor%d %s (%d)\n",i,ms>0?"confident":((s->trait&2)?"enraged":"frustrated"),s->mood);}
  s->moodTick=now;s->lastEHpPct=s->eHpPct;s->lastOwnPct=s->hpPct;}

 if(BtlAct_IsTechniqueId(la)&&!BtlAct_IsTechniqueId(ea)&&!ct_in_hitstun(ea))ct_open_window(s,1,24);
 else if(ea>=0xE1&&ea<=0xE5&&!(la>=0xE1&&la<=0xE5))ct_open_window(s,2,24);
 else if(la==0x34&&ea!=0x34&&ct_idle_act(ea)&&d<=0xa00000p-19f)ct_open_window(s,3,18);
 else if(ea==0xEA&&la!=0xEA)ct_open_window(s,5,30);
 else if(em->chara!=s->eChara&&Port_WasActorExhausted(tgt))ct_open_window(s,6,45);
 else if(ea==0x37&&d>0x8c0000p-18f){if(s->winKind!=4||now>=s->winClose)ct_open_window(s,4,45);else s->winClose=now+10;}

 if(ea!=la){if(ea==0x21||ea==0x1C)s->foeEvade[0]++;else if(ea==0x22||ea==0x1D)s->foeEvade[1]++;else if(ea==0x20||ea==0x1B)s->foeEvade[2]++;else if(ea==0x23)s->foeEvade[3]++;
  for(k=0;k<4;k++)if(s->foeEvade[k]>60){int j;for(j=0;j<4;j++)s->foeEvade[j]/=2;break;}}

 if(em->chara!=s->eChara){int f0=0,t0=0,f1=0,t1=0;ct_tier(s->eChara,&f0,&t0);ct_tier(em->chara,&f1,&t1);if(f1&&f1==f0&&t1>t0)s->enemyTfUntil=now+150;s->eChara=em->chara;}
}

static void ct_react_detect(int i,BtlActJChr *c,BtlActJMember *m){
 CtBrain *s=&sCtB[i];int ea=s->eAct,la=s->eLastAct,delay,miss,pct,cid=m->chara,charAi=Port_Setting("cpu_character_ai",1);
 if(s->reactKind)return;
 if(s->winNew&&Port_Setting("cpu_punish_windows",1)&&ct_due(s->punishCd)){
  pct=ct_md(i)?100:ct_band_pct(i)*(s->aggr+40)/100;
  if(charAi&&cid==425&&Port_ActorEgo(i)>=80)pct=100;
  if(s->trait&4)pct+=25;
  if(ct_chance(i,0x9A1u+(unsigned)s->winNew,pct)){
   delay=ct_reaction_delay(i,&miss);if(s->winNew==2&&delay<12)delay=12;
   if(!miss&&s->winClose-ct_now()>=delay+6){s->reactKind=3;s->reactDue=ct_now()+delay;return;}
  }
  s->punishCd=ct_now()+ct_jit(i,0x9A2u,20);
 }
 if(!Port_Setting("cpu_defense_mix",1)||!ct_due(s->defenseCd))return;
 if(ct_melee_act(ea)&&s->d<=0xc00000p-20f&&(s->closing>0xccccccp-28f||s->d<=0xc00000p-21f)&&!(ea==s->defSeenAct&&s->tgt==s->defSeenTgt)){
  s->defSeenAct=ea;s->defSeenTgt=s->tgt;
  pct=ct_md(i)?100:ct_band_pct(i)*(60+s->caution)/100;
  if(charAi){
   if(cid==425){int ego=Port_ActorEgo(i);if(ego<50)pct/=2;else if(ego>=80)pct=pct*6/10;}
   if(ct_is_bergamo(cid)&&Port_ActorBergamoStacks(i)<40)pct=pct*3/10;
   if(ct_is_gomah(cid)&&Port_ActorGomahAdapt(i)<120&&s->hpPct>40)pct=pct*4/10;
  }
  pct+=s->hurtBy[0]>s->hurtBy[1]?(s->hurtBy[0]>12?20:s->hurtBy[0]):0;
  if(!ct_chance(i,0xDE1u,pct))return;
  delay=ct_reaction_delay(i,&miss);if(miss){s->defenseCd=ct_now()+delay;return;}
  s->reactKind=1;s->reactDue=ct_now()+delay;return;
 }
 if(BtlAct_IsTechniqueId(ea)&&!BtlAct_IsTechniqueId(la)){
  pct=ct_md(i)?100:ct_band_pct(i)*(60+s->caution)/100;
  pct+=s->hurtBy[1]>s->hurtBy[0]?(s->hurtBy[1]>12?20:s->hurtBy[1]):0;
  if(!ct_chance(i,0xDE2u,pct))return;
  delay=ct_reaction_delay(i,&miss);if(miss){s->defenseCd=ct_now()+delay;return;}
  s->reactKind=2;s->reactDue=ct_now()+delay;
 }
}

static int ct_pick_vanish(int who){
 static const int dir[4]={0x21,0x22,0x20,0x23},base[4]={30,30,25,15};
 CtBrain *s=&sCtB[who];int w[4],k,tot=0,sum=0,r;
 for(k=0;k<4;k++)tot+=s->foeEvade[k];
 for(k=0;k<4;k++){w[k]=base[k]+(tot>0?8*(tot-s->foeEvade[k])*10/(tot*4+1):0);if(!ct_act_ok(who,dir[k]))w[k]=0;sum+=w[k];}
 if(sum<=0)return -1;
 r=ct_rand(who,0x7A1u,sum);for(k=0;k<4;k++){if(r<w[k])return dir[k];r-=w[k];}
 return -1;
}
static void ct_punish(BtlActJChr *c,int i,BtlActJGauge *g,BtlActJMember *m,int kind){
 CtBrain *s=&sCtB[i];int cid=m->chara,ki=ct_read(g,12),charAi=Port_Setting("cpu_character_ai",1);
 if(charAi){
  if(ct_is_hakai(cid)&&(s->eAct==0xEA||s->eHpPct<20)&&ct_super(c,i,1)){fprintf((__acrt_iob_func(2)),"bt3: cpu brain: actor%d hakai finisher\n",i);return;}
  if(ct_is_bergamo(s->eChara)&&ct_band(i)>=2&&ki>=20000&&ct_super(c,i,0))return;
  if(ct_is_gomah(s->eChara)&&ct_band(i)>=2&&ki>=20000&&ct_super(c,i,0))return;
  if(!Port_IsBeta25()&&cid==599&&kind==4&&s->d>0x8c0000p-18f&&ct_hold(i,0x4u,20,35,1|4))return;
 }
 if((ct_md(i)&&s->eHpPct<25)||(ct_band(i)>=2&&(s->plan==3||kind==6)&&s->eHpPct<40)){if(ct_super(c,i,0)){fprintf((__acrt_iob_func(2)),"bt3: cpu brain: actor%d super into window%d\n",i,kind);return;}}
 ct_attack(c,i,s->d*s->d);
}
static void ct_react_exec(int i,BtlActJChr *c,BtlActJGauge *g,BtlActJMember *m,int kind){
 CtBrain *s=&sCtB[i];int act=BtlAct_GetCurrent(c),ki=ct_read(g,12),now=ct_now(),ea,cid=m->chara,charAi=Port_Setting("cpu_character_ai",1);
 BtlActJChr *en=(s->tgt>=0&&s->tgt<ctRoster())?BtlChar_Get(s->tgt):0;
 if(!en||BtlChar_IsDead(en)||ct_in_hitstun(act)||!BtlChar_IsFree(c)||ct_read(c,0x94c)!=-1||ct_hold_active(i))return;
 ea=BtlAct_GetCurrent(en);
 if(kind==1){
  int wg,wv,wsd,r,done=0;
  if(!ct_melee_act(ea)||s->d>0xe00000p-20f)return;
  if(ct_md(i)){wg=55;wv=30;wsd=15;}else{wg=60;wv=10+5*ct_band(i);wsd=40-wv;}
  if(charAi){
   if(ct_is_hakai(cid))wg=wg*7/10;
   if(!Port_IsBeta25()&&cid==601){wg/=2;wv*=2;}
  }
  if(ki<20000)wv=0;
  r=ct_rand(i,0xDF1u,wg+wv+wsd>0?wg+wv+wsd:1);
  if(r>=wg&&r<wg+wv){int v=ct_pick_vanish(i);if(v>=0&&ct_queue(c,i,v))done=1;}
  else if(r>=wg+wv){s->sideStep^=1;if(ct_queue(c,i,s->sideStep?0x1D:0x1C))done=1;}
  if(!done)ct_guard(c,i,18,36,0);
  s->defenseCd=now+ct_jit(i,0xDF2u,ct_md(i)?20:40);
  return;
 }
 if(kind==2){
  if(!BtlAct_IsTechniqueId(ea))return;





  if(Port_Setting("cpu_beam_clash",1)&&!(ea>=0x11B&&ea<=0x120)&&s->d>0xc00000p-20f&&s->d<0x8c0000p-17f&&ki>=30000&&!ct_is_moro(cid)
     &&Port_CamTarget(i)==s->tgt&&Port_CamTarget(s->tgt)==i){
   static const int bp[5]={10,30,45,55,65};static const int sl[3]={3,2,4};
   BtlActJMember *em=BtlMember_GetActive(en);long long myP=Port_CharaPowerValue(cid,m->costume),enP=em?Port_CharaPowerValue(em->chara,em->costume):0;
   int pct=bp[ct_band(i)],k2;
   if(myP>0&&enP>0){if(PU_AtLeastPercent(myP,enP,50)&&PU_AtLeastPercent(enP,myP,50))pct+=15;else if(myP<=(enP-1)/3)pct-=20;}
   if(s->plan==4)pct-=10;if(s->hpPct<=20)pct-=15;
   if(s->trait&2)pct+=20;else if(s->trait&1)pct+=10;
   if(ct_chance(i,0xBC1u,pct))for(k2=0;k2<3;k2++)if(BtlAct_CanUseTechnique(c,sl[k2])){int ta=BtlAct_GetTechniqueAction(c,sl[k2]);
    if(ta>=0x11B&&ta<=0x120)continue;
    BtlAct_SetQueue(c,0,ta);ct_note(i,0x106);s->defenseCd=now+ct_jit(i,0xBC2u,90);
    fprintf((__acrt_iob_func(2)),"bt3: cpu beam clash: actor%d answers actor%d's beam with slot%d (d=%d, %d%%)\n",i,s->tgt,sl[k2],(int)s->d,pct);
    return;}
  }
  if(s->d>0xa00000p-18f){s->beamSide^=1;if(!(ki>=20000&&ct_queue(c,i,s->beamSide?0x21:0x22)))ct_queue(c,i,s->beamSide?0x1C:0x1D);}
  else if(s->d>0xc80000p-19f){s->beamSide^=1;if(!ct_queue(c,i,s->beamSide?0x1C:0x1D))ct_guard(c,i,120,120,16);}
  else{
   BtlActJMember *em=BtlMember_GetActive(en);long long myP=Port_CharaPowerValue(cid,m->costume),enP=em?Port_CharaPowerValue(em->chara,em->costume):0;
   int comparable=myP>0&&enP>0&&PU_AtLeastPercent(myP,enP,50)&&PU_AtLeastPercent(enP,myP,50);
   (void)comparable;ct_guard(c,i,120,120,16);
  }
  s->defenseCd=now+ct_jit(i,0xDF3u,60);
  return;
 }
 if(kind==3){
  if(!ct_window_open(i)||!ct_idle_act(act))return;
  ct_punish(c,i,g,m,s->winKind);
  s->punishCd=now+ct_jit(i,0x9A3u,45);
 }
}

static int ct_transform_to(BtlActJChr *c,int who,int destId){
 static const int q[5]={0x94c,0x954,0x958,0x95c,0x960};int k,r;BtlActJMember *m=BtlMember_GetActive(c);
 if(!m||!Port_CpuTransformOverride(c)||Port_ClashActorBusy(who))return 0;
 for(k=0;k<5;k++)if(ct_read(c,q[k])!=-1)return 0;
 if(ct_read(c,0xd98)||ct_read(c,0xdac)||ct_read(c,0xdb8))return 0;
 for(k=0;k<4;k++){int dest=Port_Beta8FormSlotTargetForCostume(m->chara,m->costume,k,BtlParam_GetSlotId(c,k));
  if(dest!=destId||!Port_IsFormAllowed(m->chara,m->costume,dest)||Port_IsFormExhausted(dest)||!BtlAct_CanTransform(c,k,1,1))continue;
  r=BtlAct_QueueTransform(c,k);Port_CpuTacticsQueued(c,k,r);
  if(r){fprintf((__acrt_iob_func(2)),"bt3: cpu brain: actor%d transforms %d->%d (slot%d)\n",who,m->chara,destId,k);return 1;}
 }
 return 0;
}

static void ct_char_ai(int i,BtlActJChr *c,BtlActJGauge *g,BtlActJMember *m){
 CtBrain *s=&sCtB[i];int cid=m->chara,now=ct_now(),ki=ct_read(g,12);
 if(!Port_Setting("cpu_character_ai",1))return;

 if(cid==426||cid==355||cid==357){
  if(s->backoffPhase==1){if(ct_due(s->backoffAt)){s->backoffPhase=0;if(ct_free(c,i)&&ct_charge(c,i,60,60,4,0))fprintf((__acrt_iob_func(2)),"bt3: cpu brain: actor%d backs off to charge\n",i);}return;}
  if(s->hpPct<30&&s->d<0xa00000p-18f&&ct_due(s->charCd)&&ct_free(c,i)){
   if(ct_queue(c,i,ki>=20000?0x20:0x1B)){s->backoffPhase=1;s->backoffAt=now+12;}
   s->charCd=now+ct_jit(i,0xB1u,600);return;
  }
 }
 if(Port_IsBeta25())return;

 if(cid==607&&ct_due(s->charCd)&&ct_free(c,i)&&(Port_ActorBergamoStacks(i)>=60||s->hpPct<50)){s->charCd=now+(ct_transform_to(c,i,608)?300:60);return;}



 if(cid==495&&ct_due(s->charCd)&&ct_free(c,i)&&s->hpPct>=15&&ki>=20000){
  long long mp=Port_ActorEffectivePower(i),ep=(s->tgt>=0&&s->tgt<12)?Port_ActorEffectivePower(s->tgt):0;
  if(s->hpPct<45||(mp>0&&ep/3>=mp)){s->charCd=now+(ct_transform_to(c,i,496)?300:60);return;}
 }
 if(cid==496&&ct_due(s->charCd)&&ct_free(c,i)&&(s->hpPct<15||ki<15000)){s->charCd=now+(ct_transform_to(c,i,495)?300:60);return;}
 if(cid==605&&ct_due(s->charCd)&&ct_free(c,i)&&(s->hpPct<50||(ct_md(i)&&(s->hpPct<85||sCpuTactics[i].age>=300)))){s->charCd=now+(ct_transform_to(c,i,606)?300:60);return;}
}

static void ct_spacing(int i,BtlActJChr *c,BtlActJGauge *g,BtlActJMember *m){
 CtBrain *s=&sCtB[i];int now=ct_now(),arch,ki=ct_read(g,12);float lo,hi,d=s->d;
 if(!Port_Setting("cpu_spacing_ai",1)||!ct_due(s->spacingCd)||s->reactKind||!ct_free(c,i))return;
 s->spacingCd=now+ct_jit(i,0x5A9u,ct_md(i)?35:50);
 if(!ct_allow(i,0x5A1u))return;
 arch=ct_arch(i,m->chara);ct_pref_range(i,m->chara,&lo,&hi);
 if(Port_Setting("cpu_personality",1)){
  if(s->trait&8)arch=CT_RUSHER;
  else if((s->trait&1)&&arch==CT_BALANCED&&s->plan!=3)arch=CT_ZONER;}
 if(Port_Setting("cpu_character_ai",1)&&!Port_IsBeta25()){
  if(s->eChara==606&&Port_ActorGanosGrowth(s->tgt)<60)arch=CT_RUSHER;
  if(ct_is_bergamo(s->eChara)&&arch==CT_ZONER)arch=CT_BALANCED;
 }
 if(s->plan==2)arch=CT_ZONER;
 else if(s->plan!=3&&s->hurtBy[1]>=s->hurtBy[0]+6&&arch==CT_ZONER)arch=CT_BALANCED;
 else if(s->plan!=3&&s->hurtBy[0]>=s->hurtBy[1]+6&&arch==CT_RUSHER&&s->hpPct<60)arch=CT_BALANCED;
 else if((s->plan==1||s->plan==3)&&arch==CT_BALANCED)arch=CT_RUSHER;
 if(s->aggr>=70){lo*=0xd99999p-24f;hi*=0xd99999p-24f;}
 if(arch!=CT_ZONER&&d>=0xa00000p-20f&&d<=0xf00000p-19f&&(s->eAct==0x37||BtlAct_IsTechniqueId(s->eAct))){
  if(ct_queue(c,i,0x33)){ct_press_after(i,0x8u,3,10);s->spacingCd=now+ct_jit(i,0x5A3u,90);return;}
 }
 if(d>hi+0xa00000p-20f){
  if(arch!=CT_ZONER&&d>0xb40000p-18f&&ct_chance(i,0x5A4u,s->aggr))ct_queue(c,i,0x34);
  else if(arch==CT_ZONER&&ki>=20000&&ct_chance(i,0x5A5u,40))ct_hold(i,0x4u,18,32,1|4|8);
  return;
 }
 if(arch==CT_ZONER){
  if(d<lo-0x800000p-22f&&s->closing>=0x0p0f){ct_queue(c,i,ki>=20000?0x20:0x1B);s->spacingCd=now+ct_jit(i,0x5A6u,75);return;}
  if(d<=hi+0xa00000p-20f&&ki>=20000&&ct_chance(i,0x5A7u,35))ct_hold(i,0x4u,18,32,1|4|8);
  return;
 }
 if(arch==CT_BALANCED&&d<lo-0xc00000p-22f&&s->closing>0x999999p-25f&&ct_chance(i,0x5A8u,s->caution))ct_queue(c,i,0x1B);
}

static void ct_economy(int i,BtlActJChr *c,BtlActJGauge *g){
 CtBrain *s=&sCtB[i];int now=ct_now(),kiFull;
 if(!ct_free(c,i)||s->reactKind)return;
 kiFull=BtlMember_IsKiFull(c);
 if(ct_band(i)>=2&&kiFull&&ct_read(g,20)>=100000&&s->d>0xc80000p-18f&&!BtlChar_TestFlag(c,6)&&ct_due(s->maxPowerCd)&&ct_charge_safe(i)){
  s->maxPowerCd=now+ct_jit(i,0xEC1u,450);
  if(ct_charge(c,i,60,120,4|8,0))fprintf((__acrt_iob_func(2)),"bt3: cpu brain: actor%d charges to MAX POWER\n",i);
  return;
 }

 if(ct_band(i)>=2&&Port_WasActorExhausted(i)&&!kiFull&&ct_read(g,12)<60000&&s->d>0x8c0000p-18f&&ct_due(s->breathCd)&&ct_charge_safe(i)){
  s->breathCd=now+ct_jit(i,0xEC4u,180);
  if(ct_charge(c,i,40,90,2|4|8,0))fprintf((__acrt_iob_func(2)),"bt3: cpu brain: actor%d recharges ki after collapse\n",i);
  return;
 }
 if(Port_Setting("cpu_personality",1)&&!kiFull&&s->d>0xc80000p-18f&&s->hpPct-s->eHpPct>=15&&ct_due(s->breathCd)&&ct_charge_safe(i)){
  s->breathCd=now+ct_jit(i,0xEC2u,240);
  if(ct_chance(i,0xEC3u,30+s->caution))ct_charge(c,i,30,60,2|4|8,0);
 }
}

static void ct_smart_tag(int i,BtlActJChr *c,BtlActJMember *m){
 CtBrain *s=&sCtB[i];int now=ct_now(),n,cnt,want=-1,bestPct=0;long long bestPow=0,myPow,enPow=0;BtlActJMember *am=m;
 if(!Port_Setting("cpu_smart_tag",1)||ct_band(i)<1||!ct_due(s->tagCd)||sCpuPrideTicks[i]>0||!ct_free(c,i))return;
 if(!BtlAct_CanSwitch(c,1,!BtlChar_TestFlag(c,0x10F))){s->tagCd=now+30;return;}
 cnt=ct_read(c,0x998);myPow=Port_CharaPowerValue(am->chara,am->costume);
 if(s->tgt>=0){BtlActJChr *en=BtlChar_Get(s->tgt);BtlActJMember *em=en?BtlMember_GetActive(en):0;if(em)enPow=Port_CharaPowerValue(em->chara,em->costume);}
 for(n=0;n<cnt&&n<5;n++){BtlActJMember *tm=BtlMember_Get(c,n);BtlActJGauge *tg=BtlMember_GetGauge(c,n);int tMax,pct;long long p;
  if(!tm||!tg||tm==am||tm->chara<0||tg->health<=0)continue;tMax=ct_read(tg,4);if(tMax<=0)continue;
  pct=(int)((long long)tg->health*100/tMax);p=Port_CharaPowerValue(tm->chara,tm->costume);
  if(s->hpPct<35){if(pct>60&&pct>bestPct){bestPct=pct;want=n;}}
  else if(!ct_due(s->enemyTfUntil)&&enPow>0&&myPow>0&&pct>=40&&PU_AtLeastPercent(p,myPow,130)&&p>bestPow&&s->hpPct<=s->eHpPct+10){bestPow=p;want=n;}
 }
 if(want>=0&&BtlMember_SetSwitchTarget(c,want)&&BtlAct_QueueSwitch(c)){s->tagCd=now+ct_jit(i,0x7A61u,600);s->enemyTfUntil=0;fprintf((__acrt_iob_func(2)),"bt3: cpu brain: actor%d tags member%d in (%s)\n",i,want,s->hpPct<35?"hurt":"counter-pick");}
 else s->tagCd=now+30;
}




static int ct_outnumbered(int i){int a,n=ctRoster(),foes=0,mates=0;
 for(a=0;a<n&&a<16;a++){BtlActJChr *ac=BtlChar_Get(a);BtlActJGauge *ag;if(!ac||BtlChar_IsDead(ac))continue;ag=BtlMember_GetActiveGauge(ac);if(!ag||ag->health<=0)continue;
  if(Port_IsEnemy(i,a))foes++;else mates++;}
 return foes>mates;}
static void ct_plan(int i,BtlActJChr *c,BtlActJGauge *g,BtlActJMember *m){
 static const char *names[5]={"neutral","press","bait","finish","survive"};
 CtBrain *s=&sCtB[i];int now=ct_now(),plan=0,da=0,dc=0,tgt=s->tgt;long long mp,ep;
 if(!Port_Setting("cpu_personality",1)||ct_band(i)<2){s->aggr=s->baseAggr;s->caution=s->baseCaution;return;}
 if(!ct_due(s->planUntil))return;
 s->planUntil=now+ct_jit(i,0x91Au,90);
 mp=Port_ActorEffectivePower(i);ep=(tgt>=0&&tgt<16)?Port_ActorEffectivePower(tgt):0;
 if(s->eHpPct<=25&&s->hpPct>=s->eHpPct)plan=3;
 else if(s->hpPct<=25&&s->eHpPct>=s->hpPct+25)plan=4;
 else if(tgt>=0&&mp>0&&ep/2>=mp&&s->hpPct<=60&&s->hpPct<s->eHpPct+15&&!ct_can_reach_power(c,ep))plan=4;
 else if(tgt>=0&&Port_Setting("form_exhaustion_enabled",1)&&Port_FormDrainActive(tgt)&&mp>0&&ep>=ctAddPower(mp,mp/3)&&ep<=ctAddPower(mp,mp)&&s->hpPct>=35&&!ct_can_reach_power(c,ep)&&!ct_outnumbered(i))plan=2;
 else if((tgt>=0&&Port_WasActorExhausted(tgt))||ct_is_gomah(s->eChara)||ct_is_bergamo(s->eChara)||
         s->hpPct>=s->eHpPct+((s->trait&4)?30:(s->trait&8)?10:20)||(s->moodState>0&&s->hpPct>=s->eHpPct))plan=1;


 if(plan==0&&tgt>=0){int a,n=ctRoster();
  for(a=0;a<n&&a<16;a++){BtlActJChr *ac;BtlActJGauge *ag;int amax,act;
   if(a==i||Port_IsEnemy(i,a)||Port_CamTarget(tgt)!=a)continue;
   ac=BtlChar_Get(a);if(!ac||BtlChar_IsDead(ac))continue;ag=BtlMember_GetActiveGauge(ac);if(!ag||ag->health<=0)continue;
   amax=ct_read(ag,4);act=BtlAct_GetCurrent(ac);
   if(act==0x37||(amax>0&&(long long)ag->health*100<(long long)amax*30)){plan=1;break;}
  }
 }


 if(s->plan==1&&plan==0&&s->hpPct>=s->eHpPct+10)plan=1;
 {int strong=(plan==3&&s->eHpPct<=25)||(plan==4&&s->hpPct<=25)||now<s->adrenUntil;
  if(plan!=s->plan&&now<s->planLock&&!strong)plan=s->plan;}
 if(plan!=s->plan)s->planLock=now+ct_jit(i,0x91Bu,240);
 switch(plan){case 1:da=20;dc=-10;break;case 2:da=-25;dc=30;break;case 3:da=30;dc=-15;break;case 4:da=-10;dc=25;break;}

 da+=s->mood/5;dc-=s->mood/6;
 if((s->trait&2)&&s->moodState<0){da+=15;dc-=15-s->mood/6;}
 s->aggr=s->baseAggr+da;if(s->aggr<10)s->aggr=10;if(s->aggr>95)s->aggr=95;
 s->caution=s->baseCaution+dc;if(s->caution<5)s->caution=5;if(s->caution>90)s->caution=90;
 if(plan!=s->plan){s->plan=plan;fprintf((__acrt_iob_func(2)),"bt3: cpu plan: actor%d -> %s (hp %d%% vs %d%%)\n",i,names[plan],s->hpPct,s->eHpPct);}
}
static void ct_brain_tick(void){
 int i,n=ctRoster();
 for(i=0;i<n&&i<16;i++){
  BtlActJChr *c=BtlChar_Get(i);BtlActJGauge *g;BtlActJMember *m;CtBrain *s=&sCtB[i];
  if(!c||Port_TargetHuman(i)||ct_read(c,0x1278)!=1){s->sensed=0;s->reactKind=0;continue;}
  g=BtlMember_GetActiveGauge(c);m=BtlMember_GetActive(c);
  if(!g||!m||g->health<=0){s->sensed=0;s->reactKind=0;continue;}
  ct_personality(i,m->chara);
  ct_sense(i,c,g);
  if(BtlChar_IsFrozen(c)||ChrCam_IsCutActive(c)||Port_ClashActorBusy(i)){s->reactKind=0;continue;}
  if(!s->sensed)continue;
  ct_plan(i,c,g,m);
  ct_react_detect(i,c,m);
  if(s->reactKind&&ct_due(s->reactDue)){int k=s->reactKind;s->reactKind=0;if(ct_now()-s->reactDue<=30)ct_react_exec(i,c,g,m,k);}
  ct_char_ai(i,c,g,m);
  ct_spacing(i,c,g,m);
  ct_economy(i,c,g);
  ct_smart_tag(i,c,m);
 }
}



extern int Port_Beta8SizeClass(int,int),BtlChar_FrameMod(int);
static int Port_CpuFormAllowed(BtlActJChr*c,int slot){
 int who=c->player,cid,dest,policy,chance;unsigned seed;char key[48];
 if(BulmaGuest(who))return 0;
 if(Port_NetActive()||BattleReplay_IsActive()||who<0||who>=16||Port_TargetHuman(who)||ct_read(c,0x1278)!=1)return 1;
 cid=BtlMember_GetActive(c)->chara;dest=Port_Beta8FormSlotTargetForCostume(cid,BtlMember_GetActive(c)->costume,slot,BtlParam_GetSlotId(c,slot));
 if(!Port_IsFormAllowed(cid,BtlMember_GetActive(c)->costume,dest))return 0;
 /* Match the queue before the CPU chooses a slot or changes its timers. */
 if(!Port_ExhaustionCollapseQueued(c,slot)&&Port_IrreversibleFormDrop(c,dest))return 0;
 snprintf(key,sizeof(key),"cpu_transform_%d",cid);policy=Port_Setting(key,0);
 if(Port_ScenarioActive())return 1;
 if(policy==2)return 0;
 if(policy!=1){if(Port_Setting("disable_npc_transformations",0))return 0;
  if(Port_Setting("disable_npc_giant_transformations",0)&&Port_Beta8SizeClass(dest,BtlMember_GetActive(c)->costume)==4)return 0;
 }
 chance=Port_Setting("npc_transform_chance_percent",100);if(chance>=100)return 1;if(chance<=0)return 0;


 seed=(unsigned)(BtlChar_FrameMod(0x7fffffff)/64)^(unsigned)(who*0x45d9f3bu)^0x9e3779b9u;
 seed^=seed<<13;seed^=seed>>17;seed^=seed<<5;
 return (seed&255u)<(unsigned)((chance*256+50)/100);
}





static int Port_CpuTryFusion(BtlActJChr*c){
 extern int Port_FusionPartnerActor(int,int),Port_FusionConsumedActor(int),Port_FormPresentationOwner(void);
 int who=c->player,cid,action,target,k,slot,start,member,partner,ef,et,family,tier,score;BtlActJChr*enemy,*ally;BtlActJGauge*g,*eg;
 if(!Port_CpuTransformOverride(c)||Port_FormPresentationOwner()>=0||Port_ClashActorBusy(who))return 0;
 cid=BtlMember_GetActive(c)->chara;
 if(sCpuTactics[who].age<sCpuFusionEval[who])return 0;sCpuFusionEval[who]=sCpuTactics[who].age+10;
 action=BtlAct_GetCurrent(c);if(!BtlChar_IsFree(c)||(action!=0&&action!=7&&action!=10&&action!=11&&action!=12&&action!=13&&action!=15)||BtlChar_IsFrozen(c)||ChrCam_IsCutActive(c))return 0;
 for(k=0;k<5;k++){static const int queue[]={0x94c,0x954,0x958,0x95c,0x960};if(ct_read(c,queue[k])!=-1)return 0;}
 target=Port_CamTarget(who);if(target<0||target>=ctRoster()||Port_Team(target)==Port_Team(who))return 0;
 enemy=BtlChar_Get(target);if(!enemy)return 0;g=BtlMember_GetActiveGauge(c);eg=BtlMember_GetActiveGauge(enemy);
 ct_tier(cid,&family,&tier);ct_tier(BtlMember_GetActive(enemy)->chara,&ef,&et);
 score=ct_pressure(g->health,ct_read(g,4),ct_read(g,12),eg->health,ct_read(eg,4),ct_read(eg,12),sCpuTactics[who].lastHp,et>tier||((Port_WorldFinalRank(who)||Port_WorldFinalRank(target))&&PU_AtLeastPercent(ct_battle_power(target,BtlMember_GetActive(enemy)->chara,BtlMember_GetActive(enemy)->costume),ct_battle_power(who,cid,BtlMember_GetActive(c)->costume),150)));
 int isEmergency = 0;
 if(Port_Setting("cpu_fury_pride_fusion",1)){
  int maxHp = ct_read(g,4);
  if(maxHp > 0 && (long long)g->health * 100 <= (long long)maxHp * 15) isEmergency = 1;
 }
 int severeOutmatch=0;long long fuThreat=0;
 if(Port_DanceCooldown(who)>0||Port_FusionClockActive(who)||Port_DefusionPresenting(who))return 0;
 {
  long long ownP=Port_CharaPowerValue(cid,BtlMember_GetActive(c)->costume);
  long long enP=Port_CharaPowerValue(BtlMember_GetActive(enemy)->chara,BtlMember_GetActive(enemy)->costume);
  fuThreat=enP;
  int maxHp=ct_read(g,4);
  int below75=(maxHp>0 && (long long)g->health*4 <= (long long)maxHp*3);
  int outmatched=(PU_AtLeastPercent(enP,ownP,130) && (below75 || sCpuTactics[who].age>=180));
  severeOutmatch=(ownP>0&&PU_AtLeastPercent(enP,ownP,300));
  if(!isEmergency && score<1 && !outmatched && (long long)ct_read(eg,4)*2<=(long long)ct_read(g,4)*3)return 0;
 }


 if(!isEmergency&&fuThreat>0&&ct_can_reach_power(c,fuThreat))return 0;
 if(!isEmergency&&Port_Setting("cpu_transform_windows",1)&&!ct_safe_window(who,target)){if(++sCtB[who].fuWait<15)return 0;}
 sCtB[who].fuWait=0;



 {int cSlot[3],cMem[3],cPart[3],cRes[3],nc=0,best=-1,j;long long cPow[3];
 start=(who+sCpuFusionChoice[who]++)%3;
 for(k=0;k<3;k++){slot=severeOutmatch?(2-k):((start+k)%3);
  if(!BtlAct_CanFuse(c,slot,1,0,&member)){
   if(severeOutmatch&&sCpuTactics[who].age>=90&&sCpuTactics[who].age>=sCpuDesperationStockCd[who]&&BtlAct_CanFuse(c,slot,0,0,&member)){
    int curBlast=ct_read(g,20),maxBlast=ct_read(g,24),add=curBlast+300000;
    if(add>maxBlast)add=maxBlast;
    if(ct_cheats()&&add>curBlast){*(int*)((unsigned char*)g+20)=add;sCpuDesperationStockCd[who]=sCpuTactics[who].age+240;}
   }
   if(!BtlAct_CanFuse(c,slot,1,0,&member))continue;
  }
  partner=Port_FusionPartnerActor(who,member);
  if(partner>=0){
   if(partner>=ctRoster()||Port_TargetHuman(partner)||Port_FusionConsumedActor(partner))continue;


   if(partner<12&&(Port_FusionClockActive(partner)||Port_DefusionPresenting(partner)||Port_DanceCooldown(partner)>0))continue;
   ally=BtlChar_Get(partner);if(!ally||BtlMember_GetActiveGauge(ally)->health<=0||BtlChar_IsFrozen(ally)||ChrCam_IsCutActive(ally))continue;
   action=BtlAct_GetCurrent(ally);if((action>=0xEC&&action<=0xF8)||Port_ClashActorBusy(partner))continue;
  }
  {BtlActJMember *sm=BtlMember_GetActive(c),*pm=BtlMember_Get(c,member);int r=BtlParam_GetUnkB4(c,slot);
   if(pm)r=Port_Beta8FusionResult(sm->chara,sm->costume,pm->chara,pm->costume,r);
   cSlot[nc]=slot;cMem[nc]=member;cPart[nc]=partner;cRes[nc]=r;cPow[nc]=Port_CharaPowerValue(r,sm->costume);nc++;}
 }
 for(j=0;j<nc;j++){
  if(fuThreat>0&&cPow[j]>=fuThreat&&(best<0||cPow[j]<cPow[best]))best=j;}
 if(best<0)for(j=0;j<nc;j++)if(best<0||cPow[j]>cPow[best])best=j;
 if(best>=0&&nc>1){int alt=-1;
  for(j=0;j<nc;j++)if(j!=best&&cPow[j]>0&&cPow[best]>0&&PU_AtLeastPercent(cPow[j],cPow[best],85)&&PU_AtLeastPercent(cPow[best],cPow[j],85)&&(fuThreat<=0||(cPow[j]>=fuThreat)==(cPow[best]>=fuThreat)))alt=j;
  if(alt>=0&&ct_chance(who,0xF05u,50))best=alt;}
 if(best>=0&&BtlAct_QueueFusion(c,cSlot[best],cMem[best])){sCpuFusionEval[who]=sCpuTactics[who].age+240;
  fprintf((__acrt_iob_func(2)),"bt3: cpu fusion: actor%d partner%d slot%d -> %d (power %lld vs %lld, %d options) %s\n",who,cPart[best],cSlot[best],cRes[best],cPow[best],fuThreat,nc,isEmergency?"emergency fusion":"under pressure");return 1;}
 }return 0;
}
# 1869 "/tmp/bt3-af-1213-gt/src/battle/btl_act_j.c" 2

# 1 "port/include/mod_exhaustion_native.inc" 1






extern int Port_ClashActorBusy(int);
static int sExhaustionCharaCooldown[1024];
static int sExhaustionCollapsedInThisKnockdown[12];
static int sExhaustionRollCooldown[12];
static int sExhaustionPendingSlot[12];
static int sExhaustionPendingChara[12];
static int sExhaustionPendingRefusals[12];
static int sFormStamina[12];
static int sFormStaminaChara[12];
static int sRecentShock[12];
static int sWasTechnique[12];
static int sExhaustedActor[12], sExhaustedFrom[12], sExhaustedLanded[12];
static int sBigHitTrigger[12];
static int sZamasLastHp[12];
static int sZamasLastCid[12];
static int sZamasRegenAcc[12];
static int sZamasCorruptTried[12];
static int sMoroAuraFrame[12];
static int sMoroAbsorbed[12];
static long long sMoroAbsorbedPower[12];
static unsigned int sMoroAbsorbedMask[12];
static int sMoroLastHitBy[12];
static int sMoroLastMilestone[12];
static int sMoroBeamHpFrame[12];
static int sBrolyFury[12];
static int sBrolyLastMilestone[12];
static int sHildeAdapt[12];
static int sSpecialHitBy[12];
static int sUeEgo[12], sUeLastMilestone[12];
static int sBlackZenkai[12], sBlackLastMilestone[12];
static int sSkillRegenLeft[12], sSkillRegenPerTick[12], sSkillRegenAcc[12], sSkillRegenKiEnd[12];
static int sGohanRageTicks[12], sGohanRageAtkPct[12], sGohanRageSuperPct[12], sGohanRageKi[12];
static int sHitCleanHits[12], sHitVanishTicks[12], sHitTimeSkipCd[12];
static int sFormDrainActive[12];


static long long sCopiedPower[12];
static long long sCopiedBonus[12];
static unsigned int sCopiedMask[12];
static int sCopiedChara[12] = {-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1};
# 55 "port/include/mod_exhaustion_native.inc"
static int sGanosGrowth10[12], sGanosFrame[12];
/* Each form retains its own absorption across 607 <-> 608. */
typedef struct { int target[2], level[2], form, phase[2], held, queued[2]; long long lost[2]; const void *model; } BergGrowth;
static BergGrowth berg[12];
static void BergRoundReset(void){
    for(int i=0;i<12;i++)berg[i]=(BergGrowth){0};
}
static int bergLocal(void){return !Port_IsBeta25()&&!Port_NetActive()&&!BattleReplay_IsActive();}
static long long bergPower(int id,int costume,long long cap,int level){
    extern long long Port_CharaPowerValue(int,int);
    long long start=id==608?Port_CharaPowerValue(607,costume):cap/2;
    if(start<1||start>cap)start=cap;
    long long gap=cap-start;
    return start+(gap/100)*level+(gap%100)*level/100;
}
/* Only commit a change at the start of a pose. The previous pose's root,
   hitboxes, attack volumes and camera must all read its original scale. */
static int bergLocked(BtlActJChr *c,int i){
    extern int Port_SequencePartner(int),Port_StoryHeld(int);
    return BtlChar_IsFrozen(c)||ChrCam_IsCutActive(c)||Port_ClashActorBusy(i)||
           Port_SequencePartner(i)>=0||Port_StoryHeld(i)||
           BtlChar_TestFlag(c,0x3F)||BtlChar_TestFlag(c,0xAE);
}
static void bergPoseLog(int,int,int,const void*);
int BergBind(BtlActJChr *c,const void *obj){
    if(!c||(unsigned)c->player>=12)return 0;
    BergGrowth *g=berg+c->player;
    BtlActJMember *m=BtlMember_GetActive(c);
    int id=m?m->chara:0;
    g->model=0;
    if((id!=607&&id!=608)||!bergLocal())return 0;
    g->form=id;g->model=obj;
    int k=id==608;
    if(g->queued[k]&&obj&&BtlSeq_GetState()==3&&!bergLocked(c,c->player)){
        BtlActJGauge *hp=BtlMember_GetActiveGauge(c);
        if(hp&&hp->health>0){
            g->queued[k]=0;
            if(g->level[k]<g->target[k]){
                ++g->level[k];
                if(g->level[k]%10==0||g->level[k]==g->target[k])
                    bergPoseLog(c->player,id,g->level[k],obj);
            }
        }
    }
    return 1;
}
/* -1 means unrelated. 0..100 normal, 101..201 giant. */
int BergPose(const void *obj){
    for(int i=0;i<12;i++)if(berg[i].model==obj&&obj){
        int giant=berg[i].form==608;
        return giant*101+berg[i].level[giant];
    }
    return -1;
}





static int sGomahAdapt[12], sGomahLastMilestone[12];
static int gomah_is_chara(int c) { return c == 260 || c == 287 || c == 289; }
static int gomah_on(void) { return !Port_IsBeta25() && Port_Setting("gomah_adaptation", 1) != 0; }
static int sR6LastChara[12] = {-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1};




static int sTapSealFrame[12];
extern int Port_Setting(const char *name, int defval);
extern int Port_IsBeta25(void);
static int tap_seal_on(void) { return !Port_IsBeta25() && Port_Setting("tapion_hildegarn_seal", 1) != 0; }
static int sBattleLogStarted = 0;
/* One state per defender, reset on spawn/form change. Input is Beta25 slot.
   Engine owns attack lifetime: one ticket per attack instance and defender,
   retained through all contacts, discarded when the attack ends. */
enum { WHIS_LIMIT17=13, WHIS_OPEN17=15 };
typedef struct { unsigned last; int chain; } UiState;
typedef struct { int resolved, avoided; } UiTicket;
typedef enum { HIT, COVERED, LEAN, VANISH } UiMove;
typedef struct { UiMove move; int cost, revert, fatigue; } UiResult;

static UiResult ui_contact(UiState *s, UiTicket *attack, unsigned tick,
                           int slot, int ki, int special, int clash, int base_link)
{
    UiResult r = {0};
    if (clash || (slot != 83 && slot != 212 && slot != 178)) return r;
    if (attack->resolved) {
        if (attack->avoided) r.move = COVERED;
        return r;
    }
    attack->resolved = 1;
    if (slot == 178) {
        unsigned elapsed = tick - s->last;
        if (s->chain >= WHIS_LIMIT17 && elapsed < WHIS_OPEN17) { s->chain=0; return r; }
        if (elapsed >= 60 || s->chain >= WHIS_LIMIT17) s->chain = 0;
        ++s->chain;
        s->last = tick;
    } else {
        if (ki <= 0) return r;
        if (tick-s->last>=60) s->chain=0;
        int base=slot==83?10000:5000;
        int extra=s->chain<3?0:s->chain<5?1:s->chain<7?2:3;
        r.cost=base+extra*(base/4);
        if(s->chain<7)++s->chain;
        s->last=tick;
        if (ki <= r.cost) {
            r.cost = ki;
            r.revert = !!base_link;
            r.fatigue = !base_link;
        }
    }
    attack->avoided = 1;
    r.move = special ? VANISH : LEAN;
    return r;
}


static UiState uiState[12];
static int uiForm[12],uiPending[12],uiDir[12];
typedef struct {unsigned tick,zoneStart; int key,zone; UiTicket ticket;} UiTrack;
static UiTrack uiTrack[12][12][3];
static int sBattleLogFrame = 0;
static FILE *sBattleLogFp = 0;

static void battle_log(const char *fmt, ...) {
    if (!sBattleLogStarted) {
        if (sBattleLogFp) { fclose(sBattleLogFp); sBattleLogFp = 0; }
        FILE *rf = fopen("bt3_battle_events.log", "rb");
        if (rf) {
            static char sTrimBuf[512 * 1024];
            fseek(rf, 0, 2);
            long sz = ftell(rf);
            if (sz > 0) {
                long off = (sz >= (long)sizeof(sTrimBuf)) ? (sz - (long)sizeof(sTrimBuf) + 1) : 0;
                long toRead = sz - off;
                fseek(rf, off, 0);
                size_t n = fread(sTrimBuf, 1, (size_t)toRead, rf);
                sTrimBuf[n] = '\0';
                fclose(rf);
                rf = 0;
                const char *starts[64];
                int cnt = 0;
                size_t i;
                for (i = 0; i + 14 <= n; i++) {
                    if (sTrimBuf[i] == '=' && sTrimBuf[i+1] == '=' && sTrimBuf[i+2] == '=' && sTrimBuf[i+3] == ' ' &&
                        sTrimBuf[i+4] == 'B' && sTrimBuf[i+5] == 'A' && sTrimBuf[i+6] == 'T' && sTrimBuf[i+7] == 'T' &&
                        sTrimBuf[i+8] == 'L' && sTrimBuf[i+9] == 'E' && sTrimBuf[i+10] == ' ' &&
                        sTrimBuf[i+11] == '=' && sTrimBuf[i+12] == '=' && sTrimBuf[i+13] == '=') {
                        if (cnt < 64) starts[cnt++] = sTrimBuf + i;
                        else {
                            int k;
                            for (k = 0; k < 63; k++) starts[k] = starts[k + 1];
                            starts[63] = sTrimBuf + i;
                        }
                        i += 13;
                    }
                }
                if (cnt >= 20) {
                    const char *keep = starts[cnt - 19];
                    FILE *wf = fopen("bt3_battle_events.log", "wb");
                    if (wf) {
                        fwrite(keep, 1, (size_t)(sTrimBuf + n - keep), wf);
                        fclose(wf);
                    }
                } else if (off > 0 && cnt > 0) {
                    const char *keep = starts[0];
                    FILE *wf = fopen("bt3_battle_events.log", "wb");
                    if (wf) {
                        fwrite(keep, 1, (size_t)(sTrimBuf + n - keep), wf);
                        fclose(wf);
                    }
                }
            }
            if (rf) fclose(rf);
        }
        sBattleLogFp = fopen("bt3_battle_events.log", "a");
        if (sBattleLogFp) {
            setvbuf(sBattleLogFp, 0, 0x0000, 8192);
            fprintf(sBattleLogFp, "=== BATTLE ===\n");
        }
        sBattleLogStarted = 1;
    }
    if (!sBattleLogFp) return;
    fprintf(sBattleLogFp, "[f=%d] ", sBattleLogFrame);
    va_list ap;
    __builtin_va_start(ap, fmt);
    vfprintf(sBattleLogFp, fmt, ap);
    __builtin_va_end(ap);
    fputc('\n', sBattleLogFp);
    fflush(sBattleLogFp);
    if ((sBattleLogFrame % 60) == 0 || fmt[0] == 'S' || fmt[0] == 'C' || fmt[0] == 'T') {
        fflush(sBattleLogFp);
    }
}

void Port_BattleAttackLog(int kind, int actor, int a, int b, int c) {
    if (!Port_Setting("form_exhaustion_enabled", 1)) return;


    if (Port_NetActive() || BattleReplay_IsActive() || (kind != 10 && BtlSeq_GetState() != 3)) return;
    if (kind == 0) {
        battle_log("TECH-START actor=%d cls=%d action=0x%X flagsB=0x%X", actor, a, b, c);
    } else if (kind == 1) {
        battle_log("BEAM-INIT actor=%d speedx100=%d flags=0x%X defFlags=0x%X", actor, a, b, c);
    } else if (kind == 2) {
        battle_log("BEAM-FIRE actor=%d speedx100=%d flags=0x%X state=%d", actor, a, b, c);
    } else if (kind == 3) {
        battle_log("BEAM-END actor=%d state=%d flags=0x%X hit=0x%X", actor, a, b, c);
    } else if (kind == 4) {
        battle_log("BEAM-HIT actor=%d target=%d hitFlags=0x%X type=%d", actor, a, b, c);
    } else if (kind == 5) {
        battle_log("BOMB-LAUNCH actor=%d speedx100=%d radiusx100=%d life=%d", actor, a, b, c);
    } else if (kind == 6) {
        battle_log("SHOT-START actor=%d slot=%d type=%d id=0x%X", actor, a, b, c);
    } else if (kind == 7) {
        battle_log("CLASH-START state=%d p0=%d p1=%d count=%d", actor, a, b, c);
    } else if (kind == 8) {
        battle_log("CLASH-DECIDE kind=%d winner=%d c0=%d c1=%d", actor, a, b, c);
    } else if (kind == 9) {
        battle_log("CLASH-END was=%d p0=%d p1=%d", actor, a, b);
    } else if (kind == 10) {
        battle_log("SUPER-PATCH chara=%d slot=%d oldId=0x%X newId=0x%X", actor, a, b, c);
    } else if (kind == 11) {
        battle_log("GRAB-DASH actor=%d action=0x%X", actor, a);
    } else if (kind == 12) {
        battle_log("GRAB-HIT actor=%d opp=%d status=%d detail=%d", actor, a, b, c);
    }
}


static long long r6_sat_add_pct(long long p, int num, int den) {
    const long long cap = 9000000000000000000LL;
    if (p <= 0 || num <= 0 || den <= 0) return p;
    if (p >= cap || p / den > (cap - p) / num) return cap;
    long long total = p + (p / den) * num;
    long long tail = ((p % den) * num) / den;
    return tail >= cap - total ? cap : total + tail;
}
static int r6_clamp_damage(long long v) {
    if (v < 1) return 1;
    return v > 2000000000 ? 2000000000 : (int)v;
}
static int r6_is_bergamo(int cid) { return cid == 607 || cid == 608; }
static int r6_is_giant_chara(int cid) { return cid == 604 || cid == 608 || cid == 609 || cid == 496 || cid == 289; }

long long Port_ActorEffectivePower(int actor) {
    if (actor < 0 || actor >= 12) return 0;
    BtlActJChr *c = BtlChar_Get(actor);
    BtlActJMember *m = c ? BtlMember_GetActive(c) : 0;
    if (!m) return 0;
    extern long long Port_CharaPowerValue(int, int);
    long long p = Port_CharaPowerValue(m->chara, m->costume);
    if (p <= 0) p = 1;
    if (copy_grab_chara(m->chara)) {
        if (sCopiedPower[actor] > p) {
            p = sCopiedPower[actor];
        }
        if (sCopiedBonus[actor] > 0) {
            p = ctAddPower(p, sCopiedBonus[actor]);
        }
    }
    if (moro_is_chara(m->chara) && (sMoroAbsorbed[actor] > 0 || sMoroAbsorbedPower[actor] > p)) {
        int s = sMoroAbsorbed[actor];
        long long boosted = r6_sat_add_pct(p, s <= 200 ? s : 200, 150);
        if (s > 200) boosted = ctAddPower(boosted, r6_sat_add_pct(p, s - 200, 400) - p);
        if (sMoroAbsorbedPower[actor] > boosted) {
            boosted = sMoroAbsorbedPower[actor];
        }
        p = boosted > 9000000000000000000LL ? 9000000000000000000LL : boosted;
    }
    if (broly_tier(m->chara) > 0 && sBrolyFury[actor] > 0) {
        int f = sBrolyFury[actor];
        p = r6_sat_add_pct(p, f, broly_tier(m->chara) == 2 ? 100 : 200);
    }
    if (m->chara == 425 && sUeEgo[actor] > 0) {
        p = r6_sat_add_pct(p, sUeEgo[actor] * 3, 400);
    }
    if (m->chara == 606 && sGanosGrowth10[actor] > 0) {
        p = r6_sat_add_pct(p, sGanosGrowth10[actor], 1000);
    }
    if (gomah_is_chara(m->chara) && sGomahAdapt[actor] > 0 && gomah_on()) {
        p = r6_sat_add_pct(p, sGomahAdapt[actor] * 3, 200);
    }
    if (r6_is_bergamo(m->chara)&&bergLocal())
        p=bergPower(m->chara,m->costume,p,berg[actor].level[m->chara==608]);
    if ((m->chara == 426 || m->chara == 355 || m->chara == 357) && sBlackZenkai[actor] > 0) {
        int z = sBlackZenkai[actor];
        if (m->costume == 5) {
            p = m->chara == 357 ? r6_sat_add_pct(p,z,100) : r6_sat_add_pct(p,z*3,400);
        } else {
            p = m->chara == 357 ? r6_sat_add_pct(p,z*11,1800) : r6_sat_add_pct(p,z,200);
        }
    }
    return p;
}

int Port_WasActorExhausted(int actor) {
    if (!Port_Setting("form_exhaustion_enabled", 1)) return 0;
    return (actor >= 0 && actor < 12) ? sExhaustedActor[actor] : 0;
}


int Port_FormStaminaOf(int actor) {
    if (actor < 0 || actor >= 12) return -1;
    return Port_Setting("form_exhaustion_enabled", 1) ? sFormStamina[actor] : 100000;
}

int Port_FormDrainActive(int actor) {
    if (!Port_Setting("form_exhaustion_enabled", 1)) return 0;
    return (actor >= 0 && actor < 12) ? sFormDrainActive[actor] : 0;
}

int Port_ActorEgo(int actor) {
    return (actor >= 0 && actor < 12) ? sUeEgo[actor] : 0;
}

int Port_ActorZenkai(int actor) {
    return (actor >= 0 && actor < 12) ? sBlackZenkai[actor] : 0;
}

int Port_ActorBrolyFury(int actor) {
    return (actor >= 0 && actor < 12) ? sBrolyFury[actor] : 0;
}

int Port_ActorMoroStacks(int actor) {
    return (actor >= 0 && actor < 12) ? sMoroAbsorbed[actor] : 0;
}


int Port_ActorBergamoStacks(int actor) {
    return (actor >= 0 && actor < 12) ? berg[actor].level[berg[actor].form==608] : 0;
}
int Port_ActorGomahAdapt(int actor) {
    return (actor >= 0 && actor < 12) ? sGomahAdapt[actor] : 0;
}
int Port_ActorGanosGrowth(int actor) {
    return (actor >= 0 && actor < 12) ? sGanosGrowth10[actor] / 10 : 0;
}
int Port_ActorIsGiant(int actor) {
    extern int Port_Beta8SizeClass(int, int);
    if (actor < 0 || actor >= 12) return 0;
    BtlActJChr *c = BtlChar_Get(actor);
    BtlActJMember *m = c ? BtlMember_GetActive(c) : 0;
    if (!m) return 0;
    if (r6_is_giant_chara(m->chara)) return 1;
    return Port_Beta8SizeClass(m->chara, m->costume) == 4;
}


int Port_CharaMechanicFlags(int chara) {
    int f = 0;
    if (chara == 599) f |= 1;
    if (r6_is_giant_chara(chara)) f |= 2;
    if (chara == 606) f |= 4;
    if (r6_is_bergamo(chara)) f |= 8;
    if (chara == 601) f |= 16;
    if (chara == 600) f |= 32;
    return f;
}

int Port_HitTimeSkipReady(int actor) {
    if (actor < 0 || actor >= 12) return 0;
    BtlActJChr *c = BtlChar_Get(actor);
    BtlActJMember *m = c ? BtlMember_GetActive(c) : 0;
    return (m && m->chara == 428 && sHitTimeSkipCd[actor] == 0) ? 1 : 0;
}

int Port_IsFormExhausted(int targetChara) {
    if (!Port_Setting("form_exhaustion_enabled", 1)) return 0;
    if (targetChara >= 0 && targetChara < 1024) {
        return sExhaustionCharaCooldown[targetChara] > 0;
    }
    return 0;
}

static int tsOwner=-1,tsForm,tsLeft,tsCd[4],tsHeld[4],tsPrev[4],tsCeil,tsLock;
static int testingContact,tsCast,castCamera;
void TimeSpecialEnd(int);
extern void TimeFxReset(void);
static int rushEnd[4],rushTarget[4];
static int landed[4],retry[4];
static int committed[4];
static int flank[4];
static int intent[4],sideStep[4];
static int aiWindow[4][4];
static int aiTarget[4],aiCount[4],aiFollow[4],aiWatch[4],aiHp[4],aiForm[4],aiGap,aiAge;
static int lineUp[4],castTried[4],specialWait[4],startedHits[4],exitSide[4],endTap[4];
static int timeChoose(BtlActJChr*c,int i,int f,int foe,int ki,int remaining,float d){
 BtlActJGauge*eg=BtlMember_GetActiveGauge(BtlChar_Get(foe));
 int max=ct_read(eg,4),weak=max>0&&(long long)eg->health*100<=22LL*max;
 int punish=intent[i]==1||intent[i]==5;
 int finish=landed[i]>=2;
 if(castTried[i]||specialWait[i]||remaining<8||d>22500.f||!Port_IsEnemy(i,foe)||eg->health<=0)return 0;
 if(lineUp[i]&&(f==428?30-tsLeft:tsLeft)<lineUp[i])return 0;
 if(!ct_idle_act(BtlAct_GetCurrent(c))||!BtlChar_IsFree(c))return 0;
 if(f==428&&!finish&&!weak&&!(punish&&d>225.f)&&d<1600.f)return 0;
 if(f==90&&(!finish&&!weak&&d<256.f))return 0;
 if(f==90&&!finish&&tsLeft<flank[i])return 0;
 for(int m=0;m<3;m++){
  int slot=m==0?4:(m==1?(f==428?2:3):(f==428?3:2));
  if(slot==4&&!weak)continue;
  if(!BtlAct_CanUseTechnique(c,slot))continue;
  int cost=BtlSuper_GetKiCost(c,slot),action=BtlAct_GetTechniqueAction(c,slot);
  if(cost<0||ki<cost+(f==90?4800:0)||!BtlAct_IsTechniqueId(action))continue;
  if(action>=0x11b&&action<=0x120&&(d>225.f||remaining<24))continue;
  castTried[i]=4;specialWait[i]=600;
  BtlAct_SetQueue(c,0,action);
  battle_log("TIME_CHOICE actor=%d slot=%d action=%d ki=%d cost=%d hits=%d dist2=%d weak=%d",i,slot,action,ki,cost,landed[i],(int)d,weak);
  return 1;
 }
 return 0;
}

static int timeMobile(int a){return ct_idle_act(a)||a==15||a==16||a==55||a==56;}
int TimeHeldActor(int i){return !castCamera&&!testingContact&&tsOwner>=0 && i!=tsOwner && (unsigned)i<4;}
void TimeButton(int i,unsigned raw){if((unsigned)i<4)tsHeld[i]=(raw&6)==2;}
static void timeReset(void){
 int i;tsCast=castCamera=0;TimeFxReset();tsOwner=-1;tsLeft=tsLock=aiGap=aiAge=0;for(i=0;i<4;i++)specialWait[i]=rushEnd[i]=aiFollow[i]=aiWatch[i]=aiCount[i]=0;
 for(i=0;i<4;i++)for(int k=0;k<4;k++)aiWindow[i][k]=0;
 for(i=0;i<4;i++)tsHeld[i]=tsPrev[i]=tsCd[i]=0;
}
void TimeStep(int busy){
 extern int Port_StoryActive(void);
 if(Port_NetActive()||BattleReplay_IsActive()||BtlSeq_GetState()!=3||BtlChar_GetCount()<2||BtlChar_GetCount()>4||Port_StoryActive()){timeReset();return;}
 int n=BtlChar_GetCount();int i,old=tsOwner,edge[4];
 tsOwner=-1;
 for(i=0;i<4;i++){
  edge[i]=tsHeld[i]&&!tsPrev[i];tsPrev[i]=tsHeld[i];
  
 }
 castCamera=0;
 if(old>=0&&old<n){
  BtlActJChr*caster=BtlChar_Get(old);
  if(caster&&BtlMember_GetActive(caster)->chara==tsForm&&BtlMember_GetActiveGauge(caster)->health>0&&
     (tsCast||BtlAct_IsTechniqueId(BtlAct_GetCurrent(caster)))){
   if(!tsCast)battle_log("TIME_CAST actor=%d act=%d",old,BtlAct_GetCurrent(caster));
   tsOwner=old;
   if(++tsCast>360){TimeSpecialEnd(-2);return;}
   if(busy||ChrCam_IsCutActive(caster)){
    castCamera=1;
    return;
   }
   if(tsForm==428){
    if(tsLeft<=0){TimeSpecialEnd(-2);return;}
    tsLeft--;
   }else{
    int *energy=(int*)((unsigned char*)BtlMember_GetActiveGauge(caster)+12);
    if(*energy<=0||tsCeil<=0||(Port_TargetHuman(old)&&!tsHeld[old])){TimeSpecialEnd(-2);return;}
    if(*energy>tsCeil)*energy=tsCeil;
    *energy=*energy>600?*energy-600:0;tsCeil=*energy;tsLeft++;
   }
   return;
  }
 }
 tsCast=0;
 if(busy)return;
 if(aiAge<30000)aiAge++;
 if(aiGap>0)aiGap--;
 for(i=0;i<n;i++){
  if(specialWait[i]>0)specialWait[i]--;if(tsCd[i]>0)tsCd[i]--;
  if(rushEnd[i]>0)rushEnd[i]--;
  for(int j=0;j<4;j++)if(aiWindow[i][j]>0)aiWindow[i][j]--;
  if(aiFollow[i])aiFollow[i]--;
  if(aiWatch[i]>0){
   BtlActJChr *actor=BtlChar_Get(i),*foe=aiTarget[i]<n?BtlChar_Get(aiTarget[i]):0;
   if(!actor||!foe||BtlChar_IsDead(actor)||BtlChar_IsDead(foe)||Port_CamTarget(i)!=aiTarget[i]||BtlMember_GetActive(actor)->chara!=aiForm[i]){
    aiWatch[i]=aiFollow[i]=0;continue;
   }
   int hp=BtlMember_GetActiveGauge(foe)->health,act=BtlAct_GetCurrent(actor);if(ct_in_hitstun(act)||act==192)aiFollow[i]=0;
   if(hp<aiHp[i]||aiWatch[i]%4==0)battle_log("TIME_RESULT actor=%d action=%d ticks=%d damage=%d",i,act,31-aiWatch[i],aiHp[i]-hp);
   if(aiFollow[i]&&landed[i]&&!retry[i]&&tsOwner<0&&old<0&&ct_idle_act(act)&&
      !ct_is_down(BtlAct_GetCurrent(foe))&&BtlChar_IsFree(actor)&&!BtlChar_IsFrozen(actor)&&
      !ChrCam_IsCutActive(actor)&&!Port_TargetHuman(i)&&ct_dist2(i,0)<=225.f){
    retry[i]=1;
    ct_press_after(i,8u,4,3);
    BtlAct_SetQueue(actor,0,68);
    battle_log("TIME_CHAIN actor=%d contacts=%d",i,landed[i]);
   }
   aiHp[i]=hp;aiWatch[i]--;
  }
 }
 for(i=0;i<n;i++){
  BtlActJChr*c=BtlChar_Get(i);
  if(!c||ChrCam_IsCutActive(c)||Port_ClashActorBusy(i)||BtlChar_IsFrozen(c)||BtlMember_GetActiveGauge(c)->health<=0)return;
 }
 for(i=0;i<n;i++){
  if(old>=0?i!=old:tsCd[i])continue;
  BtlActJChr*c=BtlChar_Get(i);
  int f=BtlMember_GetActive(c)->chara;
  if(f!=90&&f!=428)continue;
  int human=Port_TargetHuman(i),plan=0;
  int target=Port_CamTarget(i);
  if(target<0||target>=n||target==i)continue;
  if(old>=0&&!human){
   if(aiTarget[i]!=target||aiForm[i]!=f)return;
   int counter=f==90&&committed[i]!=0&&ct_dist2(i,0)<=400.f;
   if((f==428&&tsLeft<=0)||(f==90&&(tsCeil<=0||*(int*)((unsigned char*)BtlMember_GetActiveGauge(c)+12)<=0))){
    int e=BtlAct_GetCurrent(BtlChar_Get(target));
    float dist=ct_dist2(i,0);
    int attack=(landed[i]&&dist<625.f)||counter||(!ct_is_down(e)&&!ct_in_hitstun(e)&&Port_CamTarget(target)==i&&
      (f==428?dist<1024.f:(dist>=900.f&&dist<22500.f&&tsCeil>=6000&&!ct_melee_act(e))));
    aiWatch[i]=30;aiHp[i]=BtlMember_GetActiveGauge(BtlChar_Get(target))->health;
    if(f==90&&exitSide[i])attack=0;
    aiFollow[i]=attack?(landed[i]?(f==428?26:18):((f==428||counter)?12:5)):0;
    battle_log("TIME_RELEASE actor=%d attack=%d dist2=%d",i,attack,(int)dist);
    return;
   }
  }
  if(old<0){
   if(human){if(!edge[i])continue;}
   else{
    BtlActJChr *enemy=BtlChar_Get(target);
    if(aiWindow[i][f==428?3:1]||aiGap||aiAge<65||!Port_Setting("cpu_character_ai",1)||Port_CamTarget(target)!=i)continue;
    int ea=BtlAct_GetCurrent(enemy);
    float d=ct_dist2(i,0);
    if(ct_is_down(ea)||ct_in_hitstun(ea)||!Port_IsEnemy(i,target))continue;
    BtlActJPose *us=BtlChar_GetPos(c),*them=BtlChar_GetPos(enemy);
    float dy=us->pos.y-them->pos.y;
    extern int TimeIncoming(int,float,float,float);
    int shot=TimeIncoming(enemy->objId,us->pos.x,us->pos.y+5.f,us->pos.z);
    int strike=(ea==52||(ea>=68&&ea<=173&&BtlAct_IsAttackId(ea)))&&d<=1600.f&&dy*dy<225.f;
    CtBrain *brain=&sCtB[i];
    int seen=brain->sensed&&brain->tgt==target;
    int punish=seen&&ct_window_open(i)&&(brain->winKind==1||brain->winKind==5);
    int closing=seen&&brain->closing>0.6f&&d<1225.f&&(ea==15||ea==16);
    int opening=(ea==55||(punish&&!ct_idle_act(ea)))&&d<2704.f&&dy*dy<144.f;
    // A close rush can retain its active collision for the entire stop.
    // Let that phase pass instead of freezing a live counter at punch range.
    if(ea==52&&f==428){
     if(d<=1600.f&&dy*dy<144.f){rushEnd[i]=7;rushTarget[i]=target;}
     continue;
    }
    if(ea==52&&d<=400.f)continue;
    if(f==428&&rushEnd[i]&&rushTarget[i]==target&&ct_idle_act(ea)&&d<=625.f&&dy*dy<64.f)opening=1;
    if(shot&&(f==90||d<6400.f))plan=1;
    else if(strike)plan=2;
    else if((ea==174||ea==175)&&d<1600.f&&dy*dy<144.f)plan=5;
    else if(f==428&&opening)plan=3;
    else if(f==428&&closing&&dy*dy<100.f){
     // Track the dash without spending Ki on its moving hurtbox.
     rushTarget[i]=target;
     rushEnd[i]=7;
     continue;
    }
    if(!plan)continue;
   }
  }
  BtlActJGauge*g=BtlMember_GetActiveGauge(c);
  int*k=(int*)((unsigned char*)g+12);
  if(human&&BtlInput_IsHeld(c,0x220d))return;
  if(old<0){
   if(!(human?ct_idle_act(BtlAct_GetCurrent(c)):timeMobile(BtlAct_GetCurrent(c))))continue;
   if(f==428){
    if(sHitTimeSkipCd[i]>0)continue;
    if(sHitCleanHits[i]<6&&!sHitVanishTicks[i]){if(*k<30000)continue;*k-=30000;}
    sHitCleanHits[i]=sHitVanishTicks[i]=0;sHitTimeSkipCd[i]=180;
    tsLeft=30;tsCd[i]=180;
   }else{
    if(*k<(human?10000:20000))continue;
    tsLeft=0;tsCd[i]=300;
   }
   if(!human){
    lineUp[i]=castTried[i]=startedHits[i]=endTap[i]=exitSide[i]=0;landed[i]=retry[i]=0;committed[i]=0;intent[i]=plan;
    BtlActJPose *pos=BtlChar_GetPos(c),*opp=BtlChar_GetPos(BtlChar_Get(target));
    sideStep[i]=(pos->pos.x*opp->pos.z-pos->pos.z*opp->pos.x)>0.f?0x40:0x80;
    battle_log("TIME_PLAN actor=%d goal=%d dist2=%d",i,plan,(int)ct_dist2(i,0));
    if(f==90){
     // Reserve Ki for the approach and counter. Sidestep longer against a rush.
     int budget=*k/600-14;
     flank[i]=plan==1?10:plan==2?(BtlAct_GetCurrent(c)==15?12:21):12;
     if(flank[i]>budget)flank[i]=budget>0?budget:0;
    }
    // Step away from the attack line first. Recheck cost, range and legality before spending.
    if(!specialWait[i]&&ct_dist2(i,0)>225.f&&ct_dist2(i,0)<22500.f){
     int delay=f==90?8:6;
     if(f==90||plan==1||plan==5||ct_dist2(i,0)>=1600.f){
      for(int slot=2;slot<=3;slot++){
       int cost=BtlSuper_GetKiCost(c,slot),action=BtlAct_GetTechniqueAction(c,slot);
       if(cost<=0||*k<cost+(f==90?(delay+10)*600:0)||!BtlAct_CanUseTechnique(c,slot))continue;
       if(action>=0x11b&&action<=0x120)continue;
       lineUp[i]=delay;
       if(f==90)flank[i]=delay;
       break;
      }
     }
    }
    aiCount[i]++;aiTarget[i]=target;aiForm[i]=f;aiGap=240;
    for(int j=3;j>0;j--)aiWindow[i][j]=aiWindow[i][j-1];
    aiWindow[i][0]=1800;
    tsCd[i]=(f==428?240:450)+(aiCount[i]*37+i*11)%76;
    battle_log("TIME_DECISION actor=%d tick=%d cooldown=%d enemy=%d",i,aiAge,tsCd[i],BtlAct_GetCurrent(BtlChar_Get(target)));
   }
   TimeFxReset();tsCeil=*k;tsForm=f;
  }
  if(f!=tsForm||(f==428&&tsLeft<=0))return;
  if(f==90){
   if((human&&!tsHeld[i])||*k<=0||tsCeil<=0)return;
   if(*k>tsCeil)*k=tsCeil;
   *k=*k>600?*k-600:0;tsCeil=*k;
   if(tsCd[i]<300)tsCd[i]=300;
  }
  if(!human&&castTried[i]>0&&!--castTried[i])lineUp[i]=0;
  if(!human&&!castTried[i]){
   int elapsed=f==428?30-tsLeft:tsLeft;
   int left=f==428?tsLeft:*k/600;
   float range=ct_dist2(i,0);
   int act=BtlAct_GetCurrent(c);
   if(f==90&&left<10&&range>225.f)exitSide[i]=1;
   if(lineUp[i]&&elapsed>=lineUp[i]+4)lineUp[i]=0;
   if(!exitSide[i]&&!timeChoose(c,i,f,target,*k,left,range)&&!lineUp[i]){
    if(f==90&&tsLeft>=flank[i]&&range>3600.f&&left>16&&timeMobile(act))
     BtlAct_SetQueue(c,0,52);
    if(committed[i]&&ct_idle_act(act)&&elapsed>=committed[i]+5){
     if(f==90&&landed[i]-startedHits[i]>=3)flank[i]=tsLeft+8;
     committed[i]=0;
    }
    if(!committed[i]&&ct_idle_act(act)&&range<=225.f&&left>=4&&(f==428||tsLeft>=flank[i])){
     committed[i]=elapsed+1;startedHits[i]=landed[i];endTap[i]=0;
     BtlAct_SetQueue(c,0,68);
     ct_press_after(i,8u,4,3);
     battle_log("TIME_STRIKE actor=%d elapsed=%d dist2=%d",i,elapsed,(int)range);
    }
   }
  }
  tsOwner=i;if(f==428)tsLeft--;else tsLeft++;
  if(old<0){
   extern int ScrWarp_Spawn(int,void*,float,float,float,float,float);
   extern int Battle_IsSplitScreen(void),BtlScene_IsSingleView(void);
   Vec4 pt; BtlCharApi_GetNodePos(c->objId,3,&pt);
   int views=Battle_IsSplitScreen()&&!BtlScene_IsSingleView()?2:1;
   for(int view=0;view<views;view++)ScrWarp_Spawn(view,&pt,.27f,5.f,35.f,f==428?12.f:8.f,.08f);
   battle_log("TIME_START human=%d actor=%d count=%d target=%d",human,i,n,target);
  }
  BtlActJPose *o=BtlChar_GetPos(c),*v=BtlChar_GetPos(BtlChar_Get(target));battle_log("TIME actor=%d form=%d left=%d act=%d ki=%d x=%d z=%d vx=%d vz=%d",i,f,tsLeft,BtlAct_GetCurrent(c),*k,(int)(1000*o->pos.x),(int)(1000*o->pos.z),(int)(1000*v->pos.x),(int)(1000*v->pos.z));
  return;
 }
}


int TimeWorld(void){return !castCamera&&tsOwner>=0 && BtlSeq_GetState()==3;}

extern void TimeTint(int,int,int);
void TimeCastTesting(int on){testingContact=on;}
int TimeCastOwner(void){
 if(!tsCast||tsOwner<0||tsOwner>=BtlChar_GetCount())return -1;
 return BtlChar_Get(tsOwner)->objId;
}
void TimeSpecialEnd(int target){
 int i=tsOwner;
 if(i<0||i>=4)return;
 battle_log("TIME_SPECIAL_END actor=%d target=%d",i,target);
 tsCast=castCamera=0;tsOwner=-1;tsLeft=0;aiFollow[i]=aiWatch[i]=0;TimeFxReset();
}
void TimePaint(void){
 if(TimeWorld())TimeTint(tsForm,(tsForm==428?30-tsLeft:tsLeft),tsCeil);
}

static int hitEchoActor(void*obj){
 extern void* BtlChar_GetObj(BtlActJChr*);
 if(tsOwner>=0&&tsForm==428&&TimeWorld()&&BtlChar_GetObj(BtlChar_Get(tsOwner))==obj)return tsOwner;
 return -1;
}


int TimeCpuStep(int i){
 if(tsCast||(unsigned)i>=4||(tsOwner!=i&&!aiFollow[i])||Port_TargetHuman(i)||BtlSeq_GetState()!=3)return 0;
 if(TimeWorld()&&tsOwner==i){
  float d=ct_dist2(i,0);
  int side=sideStep[i];
  if(castTried[i])return 0x100;
  if(lineUp[i])return (tsForm==428?30-tsLeft:tsLeft)<=lineUp[i]?side:0x100;
  if(exitSide[i])return side|0x20;
  if(committed[i]){
   int hits=landed[i]-startedHits[i];
   int age=(tsForm==428?30-tsLeft:tsLeft)-committed[i];
   if(hits>=(tsForm==428?4:3)&&!endTap[i]&&d<=400.f){
    endTap[i]=1;battle_log("TIME_FINISH actor=%d hits=%d",i,hits);return 4;
   }
   return (age%4==1||age%4==2)?8:0x100;
  }
  if((tsForm==90&&tsLeft<=flank[i])||(intent[i]==1&&tsForm==428&&tsLeft>25))return side;
  return d>225.f?0x10:0x100;
 }
 if(tsOwner<0&&aiFollow[i]&&Port_CamTarget(i)==aiTarget[i]){
  float d=ct_dist2(i,0);
  if(aiForm[i]==90&&!landed[i]&&committed[i]==0)return aiFollow[i]==5?0x100:4;
  if(d>1024.f)return 0;
  if(d>400.f)return 0x10;
  return (aiFollow[i]%4)<2?0x100:8;
 }
 return 0;
}





int TimeContact(void){
 if(!TimeWorld())return 0;
 extern void BtlBodyHit_Update(void),BtlHit_BeginFrame(void*),BtlHit_TestHit(void*),BtlHit_ApplyHit(void*),BtlColl_UpdateFrozen(void*);
 int i=tsOwner,enemy=Port_CamTarget(i);
 if(enemy<0||enemy>=BtlChar_GetCount())return 1;
 BtlActJChr *c=BtlChar_Get(i);
 BtlActJGauge *g=BtlMember_GetActiveGauge(BtlChar_Get(enemy));
 int hp=g->health;
 int special=tsCast||BtlAct_IsTechniqueId(BtlAct_GetCurrent(c));
 if(special&&!tsCast){tsCast=1;battle_log("TIME_CAST actor=%d act=%d",i,BtlAct_GetCurrent(c));}
 int oldHP[4];
 for(int k=0;k<BtlChar_GetCount();k++)oldHP[k]=BtlMember_GetActiveGauge(BtlChar_Get(k))->health;
 testingContact=1;
 BtlBodyHit_Update();
 BtlHit_BeginFrame(c);
 BtlColl_UpdateFrozen(c);
 BtlHit_TestHit(c);
 // HitStatus.target, resolved by the native guard/dodge and collision passes.
 int actual=ct_read(c,0xF40);
 BtlHit_ApplyHit(c);
 testingContact=0;
 if(actual>=0&&actual<BtlChar_GetCount()&&Port_IsEnemy(i,actual)){
  enemy=actual;g=BtlMember_GetActiveGauge(BtlChar_Get(enemy));hp=oldHP[enemy];
 }
 if(tsOwner==i&&special&&(actual>=0||hp>g->health)){
  TimeSpecialEnd(actual);
  return 1;
 }
 if(hp>g->health&&!Port_TargetHuman(i))landed[i]++;
 if(hp!=g->health)battle_log("TIME_CONTACT actor=%d damage=%d left=%d",i,hp-g->health,tsLeft);
 return 1;
}




void Port_FormExhaustionReset(void) {
 timeReset();
    int i;
    for (i = 0; i < 1024; i++) sExhaustionCharaCooldown[i] = 0;
    for (i = 0; i < 12; i++) {
        sExhaustionCollapsedInThisKnockdown[i] = 0;
        sExhaustionRollCooldown[i] = 0;
        sExhaustionPendingSlot[i] = 0;
        sExhaustionPendingChara[i] = -1;
        sExhaustionPendingRefusals[i] = 0;
        sFormStamina[i] = 100000;
        sFormStaminaChara[i] = -1;
        sRecentShock[i] = 0;
        sWasTechnique[i] = 0;
        sExhaustedActor[i] = 0;
        sExhaustedFrom[i] = -1;
        sExhaustedLanded[i] = -1;
        sBigHitTrigger[i] = 0;
        sZamasLastHp[i] = 0;
        sZamasLastCid[i] = -1;
        sZamasRegenAcc[i] = 0;
        sZamasCorruptTried[i] = 0;
        sMoroAuraFrame[i] = 0;
        sMoroAbsorbed[i] = 0;
        sMoroAbsorbedPower[i] = 0;
        sMoroAbsorbedMask[i] = 0;
        sMoroLastHitBy[i] = -1;
        sMoroLastMilestone[i] = 0;
        sMoroBeamHpFrame[i] = -1000;
        sBrolyFury[i] = 0;
        sBrolyLastMilestone[i] = 0;
        sHildeAdapt[i] = 0;
        sSpecialHitBy[i] = -1;
        sUeEgo[i] = 0;
        sUeLastMilestone[i] = 0;
        sBlackZenkai[i] = 0;
        sBlackLastMilestone[i] = 0;
        sSkillRegenLeft[i] = 0;
        sSkillRegenPerTick[i] = 0;
        sSkillRegenAcc[i] = 0;
        sSkillRegenKiEnd[i] = 0;
        sGohanRageTicks[i] = 0;
        sGohanRageAtkPct[i] = 0;
        sGohanRageSuperPct[i] = 0;
        sGohanRageKi[i] = 0;
        sHitCleanHits[i] = 0;
        sHitVanishTicks[i] = 0;
        sHitTimeSkipCd[i] = 0;
        sFormDrainActive[i] = 0;
        sCopiedPower[i] = 0;
        sCopiedBonus[i] = 0;
        sCopiedMask[i] = 0;
        sCopiedChara[i] = -1;
        sGanosGrowth10[i] = 0;
        sGanosFrame[i] = 0;
        berg[i]=(BergGrowth){0};
        sGomahAdapt[i] = 0;
        sGomahLastMilestone[i] = 0;
        sR6LastChara[i] = -1;
        sTapSealFrame[i] = 0;
    }
    sBattleLogStarted = 0;
    sBattleLogFrame = 0;
    __builtin_memset(quietDrop17,0,sizeof quietDrop17);
    __builtin_memset(uiForm,0,sizeof uiForm);
    __builtin_memset(uiTrack,0,sizeof uiTrack);
}

static int moro_is_chara(int cid) {

    return Port_IsBeta25() ? (cid == 224 || cid == 225 || cid == 226) : (cid == 389 || cid == 390 || cid == 391);
}

static int moro_target_immune(int cid) {

    if (cid == 343 || cid == 413 || cid == 414 || (Port_IsBeta25() && (cid == 178 || cid == 248 || cid == 249))) return 1;
    if (cid == 60 || cid == 429 || cid == 374 || (Port_IsBeta25() && cid == 209)) return 1;
    if (!Port_IsBeta25() && (cid == 600 || cid == 601)) return 1;
    if ((cid >= 112 && cid <= 117) || (cid >= 291 && cid <= 294) || cid == 256 || cid == 259) return 1;

    if ((cid >= 100 && cid <= 104) || cid == 129 || cid == 130 || cid == 144 || cid == 523 || cid == 527 ||
        cid == 128 || cid == 588 || cid == 545 || cid == 547 || cid == 548) return 1;
    return 0;
}

static int copy_grab_chara(int cid) {
    return cid == 545 || (Port_IsBeta25() ? cid == 225 : cid == 390);
}

int Port_ActorNeedsGrabCopy(int actor) {
    if (actor < 0 || actor >= 12) return 0;
    BtlActJChr *c = BtlChar_Get(actor);
    BtlActJMember *m = c ? BtlMember_GetActive(c) : 0;
    BtlActJGauge *ag = c ? BtlMember_GetActiveGauge(c) : 0;
    if (!m) return 0;
    extern long long Port_CharaPowerValue(int, int);
    if (copy_grab_chara(m->chara)) {
        long long myP = Port_CharaPowerValue(m->chara, m->costume);
        if (sCopiedPower[actor] > myP) myP = sCopiedPower[actor];
        int tgt = Port_CamTarget(actor);
        BtlActJChr *en = (tgt >= 0 && tgt < 12 && tgt != actor) ? BtlChar_Get(tgt) : 0;
        BtlActJMember *em = en ? BtlMember_GetActive(en) : 0;
        if (em) {
            long long enP = Port_CharaPowerValue(em->chara, em->costume);
            int notCopiedYet = (tgt >= 0 && tgt < 12) ? !(sCopiedMask[actor] & (1u << tgt)) : 0;
            if (sCopiedPower[actor] == 0 || enP > myP || notCopiedYet) return 1;
        }
        {
            int k, cnt = BtlChar_GetCount();
            for (k = 0; k < cnt && k < 12; k++) {
                if (k == actor || !Port_IsEnemy(actor, k)) continue;
                BtlActJChr *ec = BtlChar_Get(k);
                BtlActJMember *em2 = ec ? BtlMember_GetActive(ec) : 0;
                BtlActJGauge *eg2 = ec ? BtlMember_GetActiveGauge(ec) : 0;
                if (em2 && eg2 && eg2->health > 0) {
                    long long enP2 = Port_CharaPowerValue(em2->chara, em2->costume);
                    if (sCopiedPower[actor] == 0 || enP2 > myP || !(sCopiedMask[actor] & (1u << k))) return 1;
                }
            }
        }
        if (!moro_is_chara(m->chara)) return 0;
    }
    if (moro_is_chara(m->chara)) {
        long long effP = Port_ActorEffectivePower(actor);
        int lowHp = 0;
        if (ag && ct_read(ag, 4) > 0) {
            lowHp = ((long long)ag->health * 100 / ct_read(ag, 4)) < 65;
        }
        int tgt = Port_CamTarget(actor);
        BtlActJChr *en = (tgt >= 0 && tgt < 12 && tgt != actor) ? BtlChar_Get(tgt) : 0;
        BtlActJMember *em = en ? BtlMember_GetActive(en) : 0;
        if (em && !moro_target_immune(em->chara)) {
            long long enP = Port_CharaPowerValue(em->chara, em->costume);
            int notAbsorbedYet = (tgt >= 0 && tgt < 12) ? !(sMoroAbsorbedMask[actor] & (1u << tgt)) : 0;
            if (notAbsorbedYet || enP > effP || sMoroAbsorbed[actor] < 200 || lowHp) return 1;
        }
        {
            int k, cnt = BtlChar_GetCount();
            for (k = 0; k < cnt && k < 12; k++) {
                if (k == actor || !Port_IsEnemy(actor, k)) continue;
                BtlActJChr *ec = BtlChar_Get(k);
                BtlActJMember *em2 = ec ? BtlMember_GetActive(ec) : 0;
                BtlActJGauge *eg2 = ec ? BtlMember_GetActiveGauge(ec) : 0;
                if (em2 && eg2 && eg2->health > 0 && !moro_target_immune(em2->chara)) {
                    long long enP2 = Port_CharaPowerValue(em2->chara, em2->costume);
                    if (!(sMoroAbsorbedMask[actor] & (1u << k)) || enP2 > effP) return 1;
                }
            }
        }
    }
    return 0;
}

int Port_GrabCopierTarget(int actor) {
    if (actor < 0 || actor >= 12) return -1;
    BtlActJChr *c = BtlChar_Get(actor);
    BtlActJMember *m = c ? BtlMember_GetActive(c) : 0;
    if (!m) return -1;
    extern long long Port_CharaPowerValue(int, int);
    int cnt = BtlChar_GetCount();
    int best = -1;
    long long bestP = -1;
    if (copy_grab_chara(m->chara)) {
        long long myP = Port_CharaPowerValue(m->chara, m->costume);
        if (sCopiedPower[actor] > myP) myP = sCopiedPower[actor];
        int k;
        for (k = 0; k < cnt && k < 12; k++) {
            if (k == actor || !Port_IsEnemy(actor, k)) continue;
            BtlActJChr *ec = BtlChar_Get(k);
            BtlActJMember *em = ec ? BtlMember_GetActive(ec) : 0;
            BtlActJGauge *eg = ec ? BtlMember_GetActiveGauge(ec) : 0;
            if (!em || !eg || eg->health <= 0 || BtlChar_IsDead(ec)) continue;
            long long enP = Port_CharaPowerValue(em->chara, em->costume);
            int notCopiedYet = !(sCopiedMask[actor] & (1u << k));
            if ((sCopiedPower[actor] == 0 || enP > myP || notCopiedYet) && enP > bestP) {
                bestP = enP;
                best = k;
            }
        }
        if (best >= 0) return best;
    }
    if (moro_is_chara(m->chara)) {
        long long effP = Port_ActorEffectivePower(actor);
        int k;
        for (k = 0; k < cnt && k < 12; k++) {
            if (k == actor || !Port_IsEnemy(actor, k)) continue;
            BtlActJChr *ec = BtlChar_Get(k);
            BtlActJMember *em = ec ? BtlMember_GetActive(ec) : 0;
            BtlActJGauge *eg = ec ? BtlMember_GetActiveGauge(ec) : 0;
            if (!em || !eg || eg->health <= 0 || BtlChar_IsDead(ec)) continue;
            if (moro_target_immune(em->chara)) continue;
            long long enP = Port_CharaPowerValue(em->chara, em->costume);
            int notAbsorbedYet = !(sMoroAbsorbedMask[actor] & (1u << k));
            if ((notAbsorbedYet || enP > effP) && enP > bestP) {
                bestP = enP;
                best = k;
            }
        }
    }
    return best;
}

int Port_IsMoroChr(void *chrPtr) {
    BtlActJChr *chr = (BtlActJChr *)chrPtr;
    BtlActJMember *m = chr ? BtlMember_GetActive(chr) : 0;
    return (m && moro_is_chara(m->chara)) ? 1 : 0;
}

static void moro_add_absorbed(int actor, int add);

void Port_MoroOnBeamAbsorb(void *defChrPtr, void *atkChrPtr, int kiAmount, int isBlast) {
    BtlActJChr *def = (BtlActJChr *)defChrPtr;
    BtlActJChr *atk = (BtlActJChr *)atkChrPtr;
    if (!def) return;
    BtlActJMember *dm = BtlMember_GetActive(def);
    BtlActJGauge *dg = BtlMember_GetActiveGauge(def);
    if (!dm || !dg || !moro_is_chara(dm->chara)) return;
    int ap = def->player;
    if (ap < 0 || ap >= 12) return;

    int dp = atk ? atk->player : -1;
    BtlActJMember *am = atk ? BtlMember_GetActive(atk) : 0;
    BtlActJGauge *ag = atk ? BtlMember_GetActiveGauge(atk) : 0;
    if (am && moro_target_immune(am->chara)) return;
    if (!atk) {
        int tgt = Port_CamTarget(ap);
        BtlActJChr *en = (tgt >= 0 && tgt < 12 && tgt != ap) ? BtlChar_Get(tgt) : 0;
        BtlActJMember *em = en ? BtlMember_GetActive(en) : 0;
        if (em && moro_target_immune(em->chara)) return;
    }

    int addStacks = isBlast ? 1 : 3;
    moro_add_absorbed(ap, addStacks);

    int dMax = *(int *)((unsigned char *)dg + 4);
    if (dMax > 0 && dg->health < dMax) {
        int healPct = isBlast ? 5 : 15;
        int heal = (dMax * healPct) / 1000;
        if (heal < (isBlast ? 400 : 1200)) heal = isBlast ? 400 : 1200;
        int nh = dg->health + heal;
        dg->health = (nh > dMax) ? dMax : nh;
    }

    if (atk && dp >= 0 && dp < 12 && dp != ap && am) {
        {
            extern long long Port_CharaPowerValue(int, int);
            long long ownP = Port_CharaPowerValue(dm->chara, dm->costume);
            long long atkP = Port_CharaPowerValue(am->chara, am->costume);
            int isNewVictim = !(sMoroAbsorbedMask[ap] & (1u << dp));
            sMoroAbsorbedMask[ap] |= (1u << dp);
            if (atkP > ownP) {
                if (atkP > sMoroAbsorbedPower[ap]) {
                    sMoroAbsorbedPower[ap] = atkP;
                } else if (isNewVictim) {
                    sMoroAbsorbedPower[ap] = ctAddPower(sMoroAbsorbedPower[ap], atkP / 4);
                }
            } else if (isNewVictim && atkP > 0) {
                if (sMoroAbsorbedPower[ap] < ownP) sMoroAbsorbedPower[ap] = ownP;
                sMoroAbsorbedPower[ap] = ctAddPower(sMoroAbsorbedPower[ap], atkP / 4);
            }
            if (ag && (sBattleLogFrame - sMoroBeamHpFrame[ap]) >= 60) {
                int aMax = *(int *)((unsigned char *)ag + 4);
                if (aMax > dMax) {
                    int newMax = dMax + ((aMax - dMax) * 50) / 100;
                    int hpGain = newMax - dMax;
                    *(int *)((unsigned char *)dg + 4) = newMax;
                    dg->health += hpGain;
                    dMax = newMax;
                    sMoroBeamHpFrame[ap] = sBattleLogFrame;
                }
            }
        }
    }
    battle_log("MORO-BEAM-ABSORB actor=%d from=%d blast=%d ki=%d stacks=%d effPower=%lld hpMax=%d",
               ap, dp, isBlast, kiAmount, sMoroAbsorbed[ap], Port_ActorEffectivePower(ap), dMax);
}



static int garlic_immortal(int cid, int costume) {
    return (cid == 118 || cid == 119 || cid == 173) && costume != 5;
}

static int roster_regen_rate10(int cid, int costume) {
    if ((cid == 359 && (costume == 0 || costume == 2)) || garlic_immortal(cid, costume)) return 35;
    if (cid == 360) return (costume == 1 || costume == 3) ? 20 : 25;
    if (cid == 114 || cid == 115 || cid == 116 || cid == 117 ||
        (cid >= 291 && cid <= 294)) return 15;
    if (cid == 112 || cid == 113) return 10;
    if (Port_IsBeta25()) return 0;


    if (cid == 555) return 12;
    if (cid == 519 || cid == 520) return 10;
    if (cid == 521) return 15;
    if (cid == 256 || cid == 259) return 7;
    return 0;
}

static int moro_atk_pct(int s) {
    if (s <= 0) return 0;
    return (s <= 200) ? (s / 2) : (100 + (s - 200) / 10);
}

static int moro_def_pct(int s) {
    if (s <= 0) return 0;
    if (s <= 200) return (s * 30) / 200;
    int pct = 30 + (s - 200) / 25;
    return (pct > 40) ? 40 : pct;
}

static void moro_add_absorbed(int actor, int add) {
    if (actor < 0 || actor >= 12 || add <= 0) return;
    sMoroAbsorbed[actor] += add;
    if (sMoroAbsorbed[actor] > 450) sMoroAbsorbed[actor] = 450;
    int ms = sMoroAbsorbed[actor] / 28;
    if (ms > sMoroLastMilestone[actor]) {
        sMoroLastMilestone[actor] = ms;
        battle_log("MORO-ABSORB actor=%d stacks=%d atkBonus=+%d%% defBonus=-%d%%",
                   actor, sMoroAbsorbed[actor],
                   moro_atk_pct(sMoroAbsorbed[actor]),
                   moro_def_pct(sMoroAbsorbed[actor]));
    }
}

static int broly_tier(int cid) {
    if (Port_IsBeta25()) {
        if (cid == 217) return 2;
        return (cid == 214 || cid == 215 || cid == 216) ? 1 : 0;
    }
    if (cid == 133 || cid == 518 || cid == 573 || cid == 574 || cid == 575 || cid == 382) return 2;
    if (cid == 131 || cid == 132 || cid == 516 || cid == 517 || cid == 248 || cid == 379 || cid == 380 || cid == 381) return 1;
    return 0;
}

static void broly_add_fury(int actor, int add) {
    if (actor < 0 || actor >= 12 || add <= 0) return;
    sBrolyFury[actor] += add;
    int ms = sBrolyFury[actor] / 25;
    if (ms > sBrolyLastMilestone[actor]) {
        sBrolyLastMilestone[actor] = ms;
        battle_log("BROLY-FURY actor=%d fury=%d", actor, sBrolyFury[actor]);
    }
}

static int hilde_is_chara(int cid) {
    return cid == 139 || cid == 317 || cid == 576 || cid == 577 || cid == 496;
}

static int vegeta_pfe_active(int cid, int costume) {
    if (costume != 5 && costume != 6) return 0;
    return cid == 423 || cid == 346 || cid == 424 || cid == 348 || cid == 349 || cid == 366 || cid == 425;
}

static int ue_is_chara(int cid) { return cid == 425; }
static int black_is_chara(int cid) { return cid == 426 || cid == 355 || cid == 357; }

static void ue_add_ego(int actor, int add) {
    if (actor < 0 || actor >= 12 || add <= 0) return;
    sUeEgo[actor] += add;
    if (sUeEgo[actor] > 200) sUeEgo[actor] = 200;
    int ms = sUeEgo[actor] / 25;
    if (ms > sUeLastMilestone[actor]) {
        sUeLastMilestone[actor] = ms;
        battle_log("UE-EGO actor=%d ego=%d", actor, sUeEgo[actor]);
    }
}

static void black_add_zenkai(int actor, int cid, int costume, int add) {
    if (actor < 0 || actor >= 12 || add <= 0) return;
    sBlackZenkai[actor] += add;
    if (costume != 5) {
        int cap = (cid == 357) ? 180 : 120;
        if (sBlackZenkai[actor] > cap) sBlackZenkai[actor] = cap;
    }
    int ms = sBlackZenkai[actor] / 25;
    if (ms > sBlackLastMilestone[actor]) {
        sBlackLastMilestone[actor] = ms;
        battle_log("BLACK-ZENKAI actor=%d zenkai=%d potenciado=%d", actor, sBlackZenkai[actor], costume == 5 ? 1 : 0);
    }
}

static int namek_cell_regen_spec(int cid, int costume, int *cost, int *pct, int *kiEnd) {
    int c = 0, p = 0, k = 0;
    switch (cid) {
        case 22: case 24: case 155: case 497: c = 3; p = 12; break;
        case 152: case 105: case 106: c = 3; p = 14; break;
        case 23: case 462: c = 3; p = 15; break;
        case 444: case 406: case 498: c = 3; p = 16; break;
        case 542: case 543: c = 3; p = 17; break;
        case 153: case 522: c = 4; p = 18; break;
        case 407: c = 4; p = 20; break;
        case 107: case 108: case 512: c = 4; p = 20; k = 5000; break;
        case 359:
            if (costume != 0 && costume != 2) return 0;
            c = 4; p = 18; break;
        case 360: c = 4; p = 16; break;
        case 118: case 119: case 173:
            if (!garlic_immortal(cid, costume)) return 0;
            c = 4; p = 18; break;
        default: return 0;
    }
    if (cost) *cost = c;
    if (pct) *pct = p;
    if (kiEnd) *kiEnd = k;
    return 1;
}

static int gohan_rage_spec(int cid, int *atkPct, int *superPct, int *kiPerTick, int *ticks) {
    int a = 0, s = 0, k = 0, t = 720;
    switch (cid) {
        case 13: a = 30; k = 60; t = 600; break;
        case 14: case 15: a = 25; k = 45; t = 720; break;
        case 16: a = 30; s = 10; k = 45; t = 720; break;
        case 17: case 18: case 19: case 564: case 72: a = 20; k = 35; t = 720; break;
        case 20: a = 15; k = 30; t = 720; break;
        case 21: case 477: case 532: case 443: a = 25; k = 40; t = 840; break;
        case 474: case 475: case 476: case 529: case 530: case 531: case 440: case 441: case 442:
            a = 22; k = 35; t = 840; break;
        case 159: case 160: case 163: case 281: case 561: a = 25; k = 45; t = 840; break;
        case 411: a = 28; s = 10; k = 60; t = 900; break;
        default: return 0;
    }
    if (atkPct) *atkPct = a;
    if (superPct) *superPct = s;
    if (kiPerTick) *kiPerTick = k;
    if (ticks) *ticks = t;
    return 1;
}

int Port_SkillCostOverride(void *chrPtr, int slot, int origCost) {
    BtlActJChr *c = (BtlActJChr *)chrPtr;
    if (!c || slot != 1 || Port_NetActive() || BattleReplay_IsActive() || BtlSeq_GetState() != 3) return origCost;
    BtlActJMember *m = BtlMember_GetActive(c);
    int cost = 0;
    if (m && namek_cell_regen_spec(m->chara, m->costume, &cost, 0, 0)) {
        return cost > origCost ? cost : origCost;
    }
    return origCost;
}

void Port_OnSkillApply(void *chrPtr, int slot) {
    BtlActJChr *c = (BtlActJChr *)chrPtr;
    if (!c || slot != 1 || Port_NetActive() || BattleReplay_IsActive() || BtlSeq_GetState() != 3) return;
    int p = c->player;
    BtlActJMember *m = BtlMember_GetActive(c);
    BtlActJGauge *g = BtlMember_GetActiveGauge(c);
    if (!m || !g || p < 0 || p >= 12) return;
    int cost = 0, pct = 0, kiEnd = 0;
    if (namek_cell_regen_spec(m->chara, m->costume, &cost, &pct, &kiEnd)) {
        int maxHp = *(int *)((unsigned char *)g + 4);
        if (maxHp > 0) {
            sSkillRegenLeft[p] = 240;
            sSkillRegenPerTick[p] = (int)(((long long)maxHp * pct) / 100);
            sSkillRegenAcc[p] = 0;
            sSkillRegenKiEnd[p] = kiEnd;
            battle_log("SKILL-REGEN actor=%d chara=%d pct=%d cost=%d", p, m->chara, pct, cost);
        }
        return;
    }
    int atk = 0, sup = 0, kiTick = 0, ticks = 0;
    if (gohan_rage_spec(m->chara, &atk, &sup, &kiTick, &ticks)) {
        sGohanRageTicks[p] = ticks;
        sGohanRageAtkPct[p] = atk;
        sGohanRageSuperPct[p] = sup;
        sGohanRageKi[p] = kiTick;
        battle_log("GOHAN-RAGE actor=%d chara=%d atk=+%d%% sup=+%d%%", p, m->chara, atk, sup);
    }
}

int Port_CpuSkillRegenWant(int actor) {
    if (actor < 0 || actor >= 12 || sSkillRegenLeft[actor] > 0) return 0;
    BtlActJChr *c = BtlChar_Get(actor);
    BtlActJMember *m = c ? BtlMember_GetActive(c) : 0;
    BtlActJGauge *g = c ? BtlMember_GetActiveGauge(c) : 0;
    if (!m || !g || g->health <= 0) return 0;
    if (!namek_cell_regen_spec(m->chara, m->costume, 0, 0, 0)) return 0;
    int maxHp = *(int *)((unsigned char *)g + 4);
    return maxHp > 0 && g->health < (maxHp * 75) / 100;
}

int Port_CpuGohanRageWant(int actor) {
    if (actor < 0 || actor >= 12 || sGohanRageTicks[actor] > 0) return 0;
    BtlActJChr *c = BtlChar_Get(actor);
    BtlActJMember *m = c ? BtlMember_GetActive(c) : 0;
    BtlActJGauge *g = c ? BtlMember_GetActiveGauge(c) : 0;
    if (!m || !g || g->health <= 0) return 0;
    if (!gohan_rage_spec(m->chara, 0, 0, 0, 0)) return 0;
    int maxHp = *(int *)((unsigned char *)g + 4);
    return maxHp > 0 && g->health < (maxHp * 85) / 100;
}

int Port_CpuAggressiveBoost(int actor) {
    if (actor < 0 || actor >= 12) return 0;
    BtlActJChr *c = BtlChar_Get(actor);
    BtlActJMember *m = c ? BtlMember_GetActive(c) : 0;
    BtlActJGauge *g = c ? BtlMember_GetActiveGauge(c) : 0;
    if (!m || !g || g->health <= 0) return 0;
    int maxHp = *(int *)((unsigned char *)g + 4);
    if (ue_is_chara(m->chara) && (sUeEgo[actor] >= 50 || (maxHp > 0 && g->health * 2 < maxHp))) return 1;
    if (black_is_chara(m->chara) && (sBlackZenkai[actor] >= 50 || (maxHp > 0 && g->health * 2 < maxHp))) return 1;
    if (sGohanRageTicks[actor] > 0) return 1;
    if (m->chara == 428 && (sHitCleanHits[actor] >= 6 || sHitVanishTicks[actor] > 0) && sHitTimeSkipCd[actor] == 0) return 1;
    return 0;
}

# 1 "port/include/mod_battle_scale.h" 1


# 1 "/usr/x86_64-w64-mingw32/include/math.h" 1 3
# 11 "/usr/x86_64-w64-mingw32/include/math.h" 3




struct _exception;

#pragma pack(push,8)
# 119 "/usr/x86_64-w64-mingw32/include/math.h" 3
  typedef union __mingw_dbl_type_t {
    double x;
    unsigned long long val;
    __extension__ struct {
      unsigned int low, high;
    } lh;
  } __mingw_dbl_type_t;

  typedef union __mingw_flt_type_t {
    float x;
    unsigned int val;
  } __mingw_flt_type_t;

  typedef union __mingw_ldbl_type_t
  {
    long double x;
    __extension__ struct {
      unsigned int low, high;
      int sign_exponent : 16;
      int res1 : 16;
      int res0 : 32;
    } lh;
  } __mingw_ldbl_type_t;




  extern double * __imp__HUGE;
# 158 "/usr/x86_64-w64-mingw32/include/math.h" 3
  struct _exception {
    int type;
    const char *name;
    double arg1;
    double arg2;
    double retval;
  };

  void __mingw_raise_matherr (int typ, const char *name, double a1, double a2,
         double rslt);
  void __mingw_setusermatherr (int (__cdecl *)(struct _exception *));
  __attribute__ ((__dllimport__)) void __setusermatherr(int (__cdecl *)(struct _exception *));



  double __cdecl sin(double _X);
  double __cdecl cos(double _X);
  double __cdecl tan(double _X);
  double __cdecl sinh(double _X);
  double __cdecl cosh(double _X);
  double __cdecl tanh(double _X);
  double __cdecl asin(double _X);
  double __cdecl acos(double _X);
  double __cdecl atan(double _X);
  double __cdecl atan2(double _Y,double _X);
  double __cdecl exp(double _X);
  double __cdecl log(double _X);
  double __cdecl log10(double _X);
  double __cdecl Port_pow(double _X,double _Y);
  double __cdecl sqrt(double _X);
  double __cdecl ceil(double _X);
  double __cdecl floor(double _X);


  extern float __cdecl Port_fabsf (float x);
  extern long double __cdecl fabsl (long double);
  extern double __cdecl fabs (double _X);
# 233 "/usr/x86_64-w64-mingw32/include/math.h" 3
  double __cdecl ldexp(double _X,int _Y);
  double __cdecl frexp(double _X,int *_Y);
  double __cdecl modf(double _X,double *_Y);
  double __cdecl fmod(double _X,double _Y);

  void __cdecl sincos (double __x, double *p_sin, double *p_cos);
  void __cdecl sincosl (long double __x, long double *p_sin, long double *p_cos);
  void __cdecl sincosf (float __x, float *p_sin, float *p_cos);
# 260 "/usr/x86_64-w64-mingw32/include/math.h" 3
  struct _complex {
    double x;
    double y;
  };


  double __cdecl _cabs(struct _complex _ComplexA);
  double __cdecl _hypot(double _X,double _Y);
  __attribute__ ((__dllimport__)) double __cdecl _j0(double _X);
  __attribute__ ((__dllimport__)) double __cdecl _j1(double _X);
  __attribute__ ((__dllimport__)) double __cdecl _jn(int _X,double _Y);
  __attribute__ ((__dllimport__)) double __cdecl _y0(double _X);
  __attribute__ ((__dllimport__)) double __cdecl _y1(double _X);
  __attribute__ ((__dllimport__)) double __cdecl _yn(int _X,double _Y);


  __attribute__ ((__dllimport__)) int __cdecl _matherr (struct _exception *);
# 287 "/usr/x86_64-w64-mingw32/include/math.h" 3
  __attribute__ ((__dllimport__)) double __cdecl _chgsign (double _X);
  __attribute__ ((__dllimport__)) double __cdecl _copysign (double _Number,double _Sign);
  __attribute__ ((__dllimport__)) double __cdecl _logb (double);
  __attribute__ ((__dllimport__)) double __cdecl _nextafter (double, double);
  __attribute__ ((__dllimport__)) double __cdecl _scalb (double, long);
  __attribute__ ((__dllimport__)) int __cdecl _finite (double);
  __attribute__ ((__dllimport__)) int __cdecl _fpclass (double);
  __attribute__ ((__dllimport__)) int __cdecl _isnan (double);






__attribute__ ((__dllimport__)) double __cdecl j0 (double) ;
__attribute__ ((__dllimport__)) double __cdecl j1 (double) ;
__attribute__ ((__dllimport__)) double __cdecl jn (int, double) ;
__attribute__ ((__dllimport__)) double __cdecl y0 (double) ;
__attribute__ ((__dllimport__)) double __cdecl y1 (double) ;
__attribute__ ((__dllimport__)) double __cdecl yn (int, double) ;

__attribute__ ((__dllimport__)) double __cdecl chgsign (double);
# 317 "/usr/x86_64-w64-mingw32/include/math.h" 3
  __attribute__ ((__dllimport__)) int __cdecl finite (double);
  __attribute__ ((__dllimport__)) int __cdecl fpclass (double);
# 362 "/usr/x86_64-w64-mingw32/include/math.h" 3
typedef float float_t;
typedef double double_t;
# 397 "/usr/x86_64-w64-mingw32/include/math.h" 3
  extern int __cdecl __fpclassifyl (long double);
  extern int __cdecl __fpclassifyf (float);
  extern int __cdecl __fpclassify (double);
# 510 "/usr/x86_64-w64-mingw32/include/math.h" 3
  extern int __cdecl __isnan (double);
  extern int __cdecl __isnanf (float);
  extern int __cdecl __isnanl (long double);
# 597 "/usr/x86_64-w64-mingw32/include/math.h" 3
  extern int __cdecl __signbit (double);
  extern int __cdecl __signbitf (float);
  extern int __cdecl __signbitl (long double);
# 654 "/usr/x86_64-w64-mingw32/include/math.h" 3
  extern float __cdecl Port_sinf(float _X);
  extern long double __cdecl sinl(long double);

  extern float __cdecl Port_cosf(float _X);
  extern long double __cdecl cosl(long double);

  extern float __cdecl Port_tanf(float _X);
  extern long double __cdecl tanl(long double);
  extern float __cdecl Port_asinf(float _X);
  extern long double __cdecl asinl(long double);

  extern float __cdecl Port_acosf (float);
  extern long double __cdecl acosl (long double);

  extern float __cdecl Port_atanf (float);
  extern long double __cdecl atanl (long double);

  extern float __cdecl Port_atan2f (float, float);
  extern long double __cdecl atan2l (long double, long double);


  extern float __cdecl sinhf(float _X);



  extern long double __cdecl sinhl(long double);

  extern float __cdecl coshf(float _X);



  extern long double __cdecl coshl(long double);

  extern float __cdecl tanhf(float _X);



  extern long double __cdecl tanhl(long double);



  extern double __cdecl acosh (double);
  extern float __cdecl acoshf (float);
  extern long double __cdecl acoshl (long double);


  extern double __cdecl asinh (double);
  extern float __cdecl asinhf (float);
  extern long double __cdecl asinhl (long double);


  extern double __cdecl atanh (double);
  extern float __cdecl atanhf (float);
  extern long double __cdecl atanhl (long double);



  extern float __cdecl Port_expf(float _X);



  extern long double __cdecl expl(long double);


  extern double __cdecl exp2(double);
  extern float __cdecl exp2f(float);
  extern long double __cdecl exp2l(long double);



  extern double __cdecl expm1(double);
  extern float __cdecl expm1f(float);
  extern long double __cdecl expm1l(long double);


  extern float frexpf(float _X,int *_Y);



  extern long double __cdecl frexpl(long double,int *);




  extern int __cdecl ilogb (double);
  extern int __cdecl ilogbf (float);
  extern int __cdecl ilogbl (long double);


  extern float __cdecl ldexpf(float _X,int _Y);



  extern long double __cdecl ldexpl (long double, int);


  extern float __cdecl Port_logf (float);
  extern long double __cdecl logl(long double);


  extern float __cdecl log10f (float);
  extern long double __cdecl log10l(long double);


  extern double __cdecl log1p(double);
  extern float __cdecl log1pf(float);
  extern long double __cdecl log1pl(long double);


  extern double __cdecl log2 (double);
  extern float __cdecl log2f (float);
  extern long double __cdecl log2l (long double);


  extern double __cdecl logb (double);
  extern float __cdecl logbf (float);
  extern long double __cdecl logbl (long double);
# 857 "/usr/x86_64-w64-mingw32/include/math.h" 3
  extern float __cdecl modff (float, float*);
  extern long double __cdecl modfl (long double, long double*);


  extern double __cdecl scalbn (double, int);
  extern float __cdecl scalbnf (float, int);
  extern long double __cdecl scalbnl (long double, int);

  extern double __cdecl scalbln (double, long);
  extern float __cdecl scalblnf (float, long);
  extern long double __cdecl scalblnl (long double, long);



  extern double __cdecl cbrt (double);
  extern float __cdecl cbrtf (float);
  extern long double __cdecl cbrtl (long double);


  extern double __cdecl hypot (double, double) ;
  extern float __cdecl hypotf (float x, float y);



  extern long double __cdecl hypotl (long double, long double);


  extern float __cdecl Port_powf(float _X,float _Y);



  extern long double __cdecl powl (long double, long double);


  extern float __cdecl Port_sqrtf (float);
  extern long double sqrtl(long double);


  extern double __cdecl erf (double);
  extern float __cdecl erff (float);
  extern long double __cdecl erfl (long double);


  extern double __cdecl erfc (double);
  extern float __cdecl erfcf (float);
  extern long double __cdecl erfcl (long double);


  extern double __cdecl lgamma (double);
  extern float __cdecl lgammaf (float);
  extern long double __cdecl lgammal (long double);

  extern int signgam;


  extern double __cdecl tgamma (double);
  extern float __cdecl tgammaf (float);
  extern long double __cdecl tgammal (long double);


  extern float __cdecl Port_ceilf (float);
  extern long double __cdecl ceill (long double);


  extern float __cdecl Port_floorf (float);
  extern long double __cdecl floorl (long double);


  extern double __cdecl nearbyint ( double);
  extern float __cdecl nearbyintf (float);
  extern long double __cdecl nearbyintl (long double);



extern double __cdecl rint (double);
extern float __cdecl rintf (float);
extern long double __cdecl rintl (long double);


extern long __cdecl lrint (double);
extern long __cdecl lrintf (float);
extern long __cdecl lrintl (long double);

__extension__ long long __cdecl llrint (double);
__extension__ long long __cdecl llrintf (float);
__extension__ long long __cdecl llrintl (long double);
# 1024 "/usr/x86_64-w64-mingw32/include/math.h" 3
  extern double __cdecl round (double);
  extern float __cdecl roundf (float);
  extern long double __cdecl roundl (long double);


  extern long __cdecl lround (double);
  extern long __cdecl lroundf (float);
  extern long __cdecl lroundl (long double);
  __extension__ long long __cdecl llround (double);
  __extension__ long long __cdecl llroundf (float);
  __extension__ long long __cdecl llroundl (long double);



  extern double __cdecl trunc (double);
  extern float __cdecl truncf (float);
  extern long double __cdecl truncl (long double);


  extern float __cdecl Port_fmodf (float, float);
  extern long double __cdecl fmodl (long double, long double);


  extern double __cdecl remainder (double, double);
  extern float __cdecl remainderf (float, float);
  extern long double __cdecl remainderl (long double, long double);


  extern double __cdecl remquo(double, double, int *);
  extern float __cdecl remquof(float, float, int *);
  extern long double __cdecl remquol(long double, long double, int *);


  extern double __cdecl copysign (double, double);
  extern float __cdecl copysignf (float, float);
  extern long double __cdecl copysignl (long double, long double);
# 1081 "/usr/x86_64-w64-mingw32/include/math.h" 3
  extern double __cdecl nan(const char *tagp);
  extern float __cdecl nanf(const char *tagp);
  extern long double __cdecl nanl(const char *tagp);
# 1092 "/usr/x86_64-w64-mingw32/include/math.h" 3
  extern double __cdecl nextafter (double, double);
  extern float __cdecl nextafterf (float, float);
  extern long double __cdecl nextafterl (long double, long double);


  extern double __cdecl nexttoward (double, long double);
  extern float __cdecl nexttowardf (float, long double);
  extern long double __cdecl nexttowardl (long double, long double);



  extern double __cdecl fdim (double x, double y);
  extern float __cdecl fdimf (float x, float y);
  extern long double __cdecl fdiml (long double x, long double y);







  extern double __cdecl fmax (double, double);
  extern float __cdecl fmaxf (float, float);
  extern long double __cdecl fmaxl (long double, long double);


  extern double __cdecl fmin (double, double);
  extern float __cdecl fminf (float, float);
  extern long double __cdecl fminl (long double, long double);



  extern double __cdecl fma (double, double, double);
  extern float __cdecl fmaf (float, float, float);
  extern long double __cdecl fmal (long double, long double, long double);
# 1175 "/usr/x86_64-w64-mingw32/include/math.h" 3
   __attribute__ ((__dllimport__)) float __cdecl _copysignf (float _Number,float _Sign);
   __attribute__ ((__dllimport__)) float __cdecl _chgsignf (float _X);
   __attribute__ ((__dllimport__)) float __cdecl _logbf(float _X);
   __attribute__ ((__dllimport__)) float __cdecl _nextafterf(float _X,float _Y);
   __attribute__ ((__dllimport__)) int __cdecl _finitef(float _X);
   __attribute__ ((__dllimport__)) int __cdecl _isnanf(float _X);
   __attribute__ ((__dllimport__)) int __cdecl _fpclassf(float _X);



   extern long double __cdecl _chgsignl (long double);
# 1575 "/usr/x86_64-w64-mingw32/include/math.h" 3
#pragma pack(pop)
# 4 "port/include/mod_battle_scale.h" 2


static float PS_PositiveFloat(long long power){
 union {unsigned bits;float value;} n;unsigned long long v;unsigned mantissa;int exponent=0;
 if(power<=0)return 0x0p0f;v=(unsigned long long)power;
 while(v>1){v>>=1;exponent++;}
 mantissa=exponent>23?(unsigned)((unsigned long long)power>>(exponent-23)):(unsigned)power<<(23-exponent);
 n.bits=((unsigned)(127+exponent)<<23)|(mantissa&0x7fffffu);return n.value;
}

static float PS_Strength(long long power,int mode){
 float lp,z,v;if(mode==0||power<=0)return 0x800000p-23f;
 lp=Port_logf(PS_PositiveFloat(power));
 if(mode==1){

  z=(lp-0x933e57p-19f)/0x87bbcfp-20f;
  return 0x833333p-23f+0xe66666p-26f*z/Port_sqrtf(0x800000p-23f+z*z);
 }


 z=lp-Port_logf(0x9184e7p23f);v=Port_expf(z*(z<0x0p0f?0x800000p-25f:0x999999p-25f));
 return v;
}
# 841 "port/include/mod_exhaustion_native.inc" 2

static float ps_off_ratio(long long effP, long long ownP, float cap) {
    float fOwn, fEff, mult;
    if (effP <= ownP || effP <= 0) return 0x800000p-23f;
    fOwn = PS_Strength(ownP > 0 ? ownP : 1, 2);
    fEff = PS_Strength(effP, 2);
    if (fOwn <= 0x0p0f) return 0x800000p-23f;
    mult = fEff / fOwn;
    if (mult > cap) mult = cap;
    return (mult < 0x800000p-23f) ? 0x800000p-23f : mult;
}

static float ps_def_ratio(long long effP, long long ownP, float cap) {
    float fOwn, fEff, eqOwn, eqEff, dOwn, dEff, mult;
    if (effP <= ownP || effP <= 0) return 0x800000p-23f;
    fOwn = PS_Strength(ownP > 0 ? ownP : 1, 2);
    fEff = PS_Strength(effP, 2);
    if (fOwn <= 0x0p0f || fEff <= 0x0p0f) return 0x800000p-23f;
    eqOwn = 0x999999p-23f + 0x8cccccp-23f * Port_logf(0x800000p-23f + fOwn);
    eqEff = 0x999999p-23f + 0x8cccccp-23f * Port_logf(0x800000p-23f + fEff);
    dOwn = eqOwn / (0x999999p-22f * fOwn);
    dEff = eqEff / (0x999999p-22f * fEff);
    if (dOwn > 0xc00000p-20f) dOwn = 0xc00000p-20f;
    if (dEff < 0x8637bdp-43f) dEff = 0x8637bdp-43f;
    mult = dOwn / dEff;
    if (mult > cap) mult = cap;
    return (mult < 0x800000p-23f) ? 0x800000p-23f : mult;
}


/* Wide positive combat amounts. Round at the original formula boundaries.
   Split multiply/divide so a representable quotient never wraps. */
typedef long long D64;
static D64 DReal(double x){
    return !(x>0)?0:x>=0x1p63?9223372036854775807LL:(D64)x;
}
static int DNative(D64 v){return v>2147483647LL?2147483647:v<0?0:(int)v;}
static D64 DAdd(D64 a,D64 b){
    return b>0 && a>9223372036854775807LL-b?9223372036854775807LL:a+b;
}
static D64 DRatio(D64 v,int m,int n){
    if(v<=0 || m<=0 || n<=0)return 0;
    D64 q=v/n;
    if(q>9223372036854775807LL/m)return 9223372036854775807LL;
    return DAdd(q*m,(v%n)*m/n);
}
static D64 DScale(D64 v,float k){
    float old=(float)v*k;
    if(v<=2147483647 && old<0x1p31f)return DReal(old);
    return DReal((double)v*(double)k);
}
static D64 DRound(D64 v){return v<10 || !(v%10)?v:DAdd(v,10-v%10);}
/* Credit actual nonlethal HP loss after rounding and mode-specific limits.
   Retain sub-percent damage. Splitting a hit cannot increase credit. */
static int bergCredit(BergGrowth *g,int k,int damage,int hp){
    if(damage<=0||hp<=0||g->target[k]>=100)return 0;
    g->lost[k]+=damage;
    long long points=g->lost[k]*500/(3LL*hp);
    if(points>g->target[k])g->target[k]=points>=100?100:(int)points;
    return 1;
}
void BergAfterDamage(int actor,int damage,int hp,int owner){
    if((unsigned)actor>=12||BtlSeq_GetState()!=3||!bergLocal())return;
    BtlActJChr *c=BtlChar_Get(actor);
    BtlActJMember *m=c?BtlMember_GetActive(c):0;
    if(!m||!r6_is_bergamo(m->chara))return;
    int k=m->chara==608;
    BergGrowth *g=berg+actor;
    if(bergCredit(g,k,damage,hp))
        battle_log("BERGAMO-ABSORB actor=%d form=%d target=%d dmg=%d lost=%lld hp=%d owner=%d",actor,m->chara,g->target[k],damage,g->lost[k],hp,owner);
}
D64 SpecialDamage64(int defSide,D64 amount, int maxHp) {
    if (defSide < 0 || defSide >= 12 || amount <= 0) return amount;
    if (Port_NetActive() || BattleReplay_IsActive() || BtlSeq_GetState() != 3) return amount;
    int atkIdx = sMoroLastHitBy[defSide];
    int hitIdx = sSpecialHitBy[defSide];
    sMoroLastHitBy[defSide] = -1;
    sSpecialHitBy[defSide] = -1;

    BtlActJChr *dc = BtlChar_Get(defSide);
    BtlActJMember *dm = dc ? BtlMember_GetActive(dc) : 0;


    if (dm && dm->chara == 601 && !Port_IsBeta25() && (Port_NetActive() || BattleReplay_IsActive()) && hitIdx >= 0 && hitIdx < 12 && hitIdx != defSide) {
        BtlActJChr *ac = BtlChar_Get(hitIdx);
        BtlActJGauge *dg = dc ? BtlMember_GetActiveGauge(dc) : 0;
        if (ac && dg && BtlAct_GetCurrentClass(ac) < 2) {
            int dKi = *(int *)((unsigned char *)dg + 12);
            if (dKi >= 10000) {
                unsigned int x = (unsigned int)sBattleLogFrame * 2654435761u ^ (unsigned int)(defSide + 1) * 0x9E3779B9u ^ (unsigned int)amount;
                if (x == 0) x = 0x6D2B79F5u;
                x ^= x << 13; x ^= x >> 17; x ^= x << 5;
                if ((x % 100u) < 20u) {
                    *(int *)((unsigned char *)dg + 12) = dKi - 10000;
                    battle_log("ANGEL-EVADE actor=%d by=%d amount=%d ki=%d", defSide, hitIdx, DNative(amount), dKi - 10000);
                    return 0;
                }
            }
        }
    }

    if (dm && dm->chara == 496 && tap_seal_on() && hitIdx >= 0 && hitIdx < 12 && hitIdx != defSide &&
        (maxHp <= 0 || amount < maxHp / 5)) {
        BtlActJChr *ac = BtlChar_Get(hitIdx);
        BtlActJGauge *dg = dc ? BtlMember_GetActiveGauge(dc) : 0;
        if (ac && dg && BtlAct_GetCurrentClass(ac) < 2) {
            int dKi = *(int *)((unsigned char *)dg + 12);
            if (dKi >= 5000) {
                unsigned int x = (unsigned int)sBattleLogFrame * 2246822519u ^ (unsigned int)(defSide + 1) * 0x85EBCA6Bu ^ (unsigned int)amount ^ 0x496u;
                if (x == 0) x = 0x6D2B79F5u;
                x ^= x << 13; x ^= x >> 17; x ^= x << 5;
                if ((x % 100u) < 15u) {
                    *(int *)((unsigned char *)dg + 12) = dKi - 5000;
                    battle_log("HILDE-PHASE actor=%d by=%d amount=%d ki=%d", defSide, hitIdx, DNative(amount), dKi - 5000);
                    return 0;
                }
            }
        }
    }
    if (atkIdx >= 0 && atkIdx < 12 && atkIdx != defSide && sMoroAbsorbed[atkIdx] > 0) {
        BtlActJChr *ac = BtlChar_Get(atkIdx);
        BtlActJMember *am = ac ? BtlMember_GetActive(ac) : 0;
        if (am && moro_is_chara(am->chara)) {
            amount = DRatio(amount,(100 + moro_atk_pct(sMoroAbsorbed[atkIdx])),100);
        }
    }
    if (hitIdx >= 0 && hitIdx < 12 && hitIdx != defSide) {
        BtlActJChr *ac = BtlChar_Get(hitIdx);
        BtlActJMember *am = ac ? BtlMember_GetActive(ac) : 0;
        if (am) {
            if (copy_grab_chara(am->chara) && (sCopiedPower[hitIdx] > 0 || sCopiedBonus[hitIdx] > 0)) {
                extern long long Port_CharaPowerValue(int, int);
                long long ownP = Port_CharaPowerValue(am->chara, am->costume);
                long long effP = Port_ActorEffectivePower(hitIdx);
                float mult = ps_off_ratio(effP, ownP, 0x800000p-17f);
                if (mult < 0xacccccp-23f) mult = 0xacccccp-23f;
                amount = DScale(amount,mult);
            } else if (moro_is_chara(am->chara) && (sMoroAbsorbed[hitIdx] > 0 || sMoroAbsorbedPower[hitIdx] > 0)) {
                extern long long Port_CharaPowerValue(int, int);
                long long ownP = Port_CharaPowerValue(am->chara, am->costume);
                long long effP = Port_ActorEffectivePower(hitIdx);
                float mult = ps_off_ratio(effP, ownP, 0x800000p-17f);
                if (mult > 0x800000p-23f) {
                    amount = DScale(amount,mult);
                }
            }
            if (broly_tier(am->chara) > 0 && sBrolyFury[hitIdx] > 0) {
                extern long long Port_CharaPowerValue(int, int);
                long long ownP = Port_CharaPowerValue(am->chara, am->costume);
                long long effP = Port_ActorEffectivePower(hitIdx);
                float mult = ps_off_ratio(effP, ownP, 0x800000p-20f);
                if (mult > 0x800000p-23f) {
                    amount = DScale(amount,mult);
                }
                int f = sBrolyFury[hitIdx];
                int pct = (broly_tier(am->chara) == 2)
                    ? ((f <= 100) ? (f * 60 / 100) : (60 + (f - 100) / 5))
                    : ((f <= 60) ? (f / 2) : (30 + (f - 60) / 10));
                amount = DRatio(amount,(100 + pct),100);
            }
            if (vegeta_pfe_active(am->chara, am->costume) && dm) {
                extern int Port_FusionClockActive(int);
                if (sMoroAbsorbed[defSide] > 0 || Port_FusionClockActive(defSide) || sBrolyFury[defSide] > 0 || sHildeAdapt[defSide] > 0) {
                    amount = DRatio(amount,115,100);
                }
            }
            if (ue_is_chara(am->chara) && sUeEgo[hitIdx] > 0) {
                extern long long Port_CharaPowerValue(int, int);
                long long ownP = Port_CharaPowerValue(am->chara, am->costume);
                long long effP = Port_ActorEffectivePower(hitIdx);
                float mult = ps_off_ratio(effP, ownP, 0x800000p-20f);
                if (mult > 0x800000p-23f) amount = DScale(amount,mult);
                int pct = (sUeEgo[hitIdx] * 50) / 100;
                BtlActJGauge *ag = BtlMember_GetActiveGauge(ac);
                int aMax = ag ? *(int *)((unsigned char *)ag + 4) : 0;
                if (ag && aMax > 0 && ag->health * 2 < aMax) pct += 15;
                amount = DRatio(amount,(100 + pct),100);
            }
            if (am->chara == 606 && sGanosGrowth10[hitIdx] > 0) {

                extern long long Port_CharaPowerValue(int, int);
                long long ownP = Port_CharaPowerValue(am->chara, am->costume);
                long long effP = Port_ActorEffectivePower(hitIdx);
                float mult = ps_off_ratio(effP, ownP, 0x800000p-19f);
                if (mult > 0x800000p-23f) amount = r6_clamp_damage(DReal((double)amount * (double)mult));
            }
            if (r6_is_bergamo(am->chara)&&bergLocal()){
                extern long long Port_CharaPowerValue(int,int);
                long long cap=Port_CharaPowerValue(am->chara,am->costume);
                float ratio=ps_off_ratio(cap,Port_ActorEffectivePower(hitIdx),64.f);
                if(ratio>1&&amount>0){amount=DReal((double)amount/ratio);if(!amount)amount=1;}
            }
            if (black_is_chara(am->chara) && sBlackZenkai[hitIdx] > 0) {
                extern long long Port_CharaPowerValue(int, int);
                long long ownP = Port_CharaPowerValue(am->chara, am->costume);
                long long effP = Port_ActorEffectivePower(hitIdx);
                float mult = ps_off_ratio(effP, ownP, 0x800000p-20f);
                if (mult > 0x800000p-23f) amount = DScale(amount,mult);
                int z = sBlackZenkai[hitIdx];
                int pct = (am->costume == 5) ? (z / 2) : ((z * 2) / 5);
                if (pct > 90 && am->costume != 5) pct = 90;
                amount = DRatio(amount,(100 + pct),100);
            }
            if (am->chara == 496 && tap_seal_on()) {

                BtlActJGauge *ag = BtlMember_GetActiveGauge(ac);
                int aMax = ag ? *(int *)((unsigned char *)ag + 4) : 0;
                int pct = 20;
                if (ag && aMax > 0) pct += (int)((100 - (long long)ag->health * 100 / aMax) / 5);
                if (pct > 35) pct = 35;
                amount = DRatio(amount,(100 + pct),100);
            }
            if (sGohanRageTicks[hitIdx] > 0) {
                int gPct = sGohanRageAtkPct[hitIdx];
                if (am->chara == 159 || am->chara == 160 || am->chara == 163 || am->chara == 281 || am->chara == 561) {
                    BtlActJGauge *ag = BtlMember_GetActiveGauge(ac);
                    int aMax = ag ? *(int *)((unsigned char *)ag + 4) : 0;
                    if (ag && aMax > 0 && ((long long)ag->health * 100 / aMax) < 40) gPct += 5;
                }
                if (sGohanRageSuperPct[hitIdx] > 0 && BtlAct_GetCurrentClass(ac) >= 2) {
                    gPct += sGohanRageSuperPct[hitIdx];
                }
                amount = DRatio(amount,(100 + gPct),100);
            }
        }
    }
    int hitTimeSkip = 0;
    if (hitIdx >= 0 && hitIdx < 12 && hitIdx != defSide) {
        BtlActJChr *ac = BtlChar_Get(hitIdx);
        BtlActJMember *am = ac ? BtlMember_GetActive(ac) : 0;
        if (am && am->chara == 428 && (sHitCleanHits[hitIdx] >= 6 || sHitVanishTicks[hitIdx] > 0) && sHitTimeSkipCd[hitIdx] == 0) {
            hitTimeSkip = 1;
            sHitCleanHits[hitIdx] = 0;
            sHitVanishTicks[hitIdx] = 0;
            sHitTimeSkipCd[hitIdx] = 180;
            amount = DRatio(amount,115,100);
        }
    }
    D64 preDefAmount = amount;
    if (dm && copy_grab_chara(dm->chara) && (sCopiedPower[defSide] > 0 || sCopiedBonus[defSide] > 0)) {
        extern long long Port_CharaPowerValue(int, int);
        long long ownP = Port_CharaPowerValue(dm->chara, dm->costume);
        long long effP = Port_ActorEffectivePower(defSide);
        float mult = ps_def_ratio(effP, ownP, 0x800000p-17f);
        if (mult < 0xacccccp-23f) mult = 0xacccccp-23f;
        amount = DReal(amount<=2147483647LL?(double)((float)amount/mult):(double)amount/mult);
    } else if (dm && moro_is_chara(dm->chara) && (sMoroAbsorbed[defSide] > 0 || sMoroAbsorbedPower[defSide] > 0)) {
        extern long long Port_CharaPowerValue(int, int);
        long long ownP = Port_CharaPowerValue(dm->chara, dm->costume);
        long long effP = Port_ActorEffectivePower(defSide);
        float mult = ps_def_ratio(effP, ownP, 0x800000p-17f);
        if (mult > 0x800000p-23f) {
            amount = DReal(amount<=2147483647LL?(double)((float)amount/mult):(double)amount/mult);
        }
    }
    if (dm && broly_tier(dm->chara) > 0 && sBrolyFury[defSide] > 0) {
        extern long long Port_CharaPowerValue(int, int);
        long long ownP = Port_CharaPowerValue(dm->chara, dm->costume);
        long long effP = Port_ActorEffectivePower(defSide);
        float mult = ps_def_ratio(effP, ownP, 0x800000p-20f);
        if (mult > 0x800000p-23f) {
            amount = DReal(amount<=2147483647LL?(double)((float)amount/mult):(double)amount/mult);
        }
        int f = sBrolyFury[defSide];
        int red = (broly_tier(dm->chara) == 2)
            ? ((f <= 100) ? (f * 30 / 100) : (30 + (f - 100) / 15))
            : ((f <= 60) ? (f * 15 / 60) : (15 + (f - 60) / 20));
        int cap = (broly_tier(dm->chara) == 2) ? 45 : 25;
        if (red > cap) red = cap;
        amount = DRatio(amount,(100 - red),100);
    }
    if (dm && moro_is_chara(dm->chara) && sMoroAbsorbed[defSide] > 0) {
        amount = DRatio(amount,(100 - moro_def_pct(sMoroAbsorbed[defSide])),100);
    }
    if (dm && dm->chara == 606 && sGanosGrowth10[defSide] > 0) {
        extern long long Port_CharaPowerValue(int, int);
        long long ownP = Port_CharaPowerValue(dm->chara, dm->costume);
        long long effP = Port_ActorEffectivePower(defSide);
        float mult = ps_def_ratio(effP, ownP, r6_is_bergamo(dm->chara) ? 0x800000p-19f : 0x800000p-20f);
        if (mult > 0x800000p-23f) amount = DReal(amount<=2147483647LL?(double)((float)amount/mult):(double)amount/mult);
    }
    if(dm&&r6_is_bergamo(dm->chara)&&bergLocal()){
        extern long long Port_CharaPowerValue(int,int);
        long long cap=Port_CharaPowerValue(dm->chara,dm->costume);
        float ratio=ps_def_ratio(cap,Port_ActorEffectivePower(defSide),16.f);
        if(ratio>1)amount=DReal((double)amount*ratio);
    }
    if (dm && gomah_is_chara(dm->chara) && sGomahAdapt[defSide] > 0 && gomah_on()) {
        int red = sGomahAdapt[defSide] / 4;
        if (red > 55) red = 55;
        amount = DRatio(amount,(100 - red),100);
    }
    if (dm && hilde_is_chara(dm->chara) && maxHp > 0) {
        int act = BtlAct_GetCurrent(dc);
        int isAttacking = (act >= 0x30 && act <= 0xB0);
        if (amount >= (maxHp / 5)) {

            if (sHildeAdapt[defSide] > 0) amount = DRatio(amount,115,100);
            sHildeAdapt[defSide] = 0;
        } else if (!isAttacking) {
            if (sHildeAdapt[defSide] > 0) {
                amount = DRatio(amount,(100 - sHildeAdapt[defSide]),100);
            }
            sHildeAdapt[defSide] += 9;
            if (sHildeAdapt[defSide] > 45) sHildeAdapt[defSide] = 45;
        }
    }
    if (dm && (dm->chara == 60 || dm->chara == 374 || dm->chara == 429 || (dm->chara == 600 && !Port_IsBeta25())) && hitIdx >= 0 && hitIdx < 12 && maxHp > 0 && amount < (maxHp / 15)) {
        BtlActJChr *ac = BtlChar_Get(hitIdx);
        if (ac && BtlAct_GetCurrentClass(ac) < 2) {
            int hakaiPct = (dm->chara == 60 || dm->chara == 429 || dm->chara == 600) ? 15 : 12;
            amount = DRatio(amount,(100 - hakaiPct),100);
        }
    }
    if (hitTimeSkip && amount < preDefAmount) {
        amount += (preDefAmount - amount) / 4;
    }
    if (dm && maxHp > 0 && amount > 0) {
        BtlActJGauge *dg = BtlMember_GetActiveGauge(dc);
        if (dg && dg->health > amount) {
            int pctLost = (int)((long long)amount * 100 / maxHp);
            if (ue_is_chara(dm->chara)) {
                int add = 6 + pctLost;
                if (add > 25) add = 25;
                ue_add_ego(defSide, add);
            } else if (dm->chara == 606 && !Port_IsBeta25() && pctLost >= 5) {

                int before = sGanosGrowth10[defSide];
                sGanosGrowth10[defSide] = (sGanosGrowth10[defSide] > 1000000 - 30) ? 1000000 : sGanosGrowth10[defSide] + 30;
                if (sGanosGrowth10[defSide] / 150 > before / 150) battle_log("GANOS-GROWTH actor=%d bonus=%d%% (hit)", defSide, sGanosGrowth10[defSide] / 10);
            } else if (gomah_is_chara(dm->chara) && gomah_on()) {
                int add = 8 + pctLost * 3;
                if (add > 60) add = 60;
                if (dm->chara == 289) add += add / 2;
                sGomahAdapt[defSide] = (sGomahAdapt[defSide] > 1000000 - add) ? 1000000 : sGomahAdapt[defSide] + add;
                if (sGomahAdapt[defSide] / 50 > sGomahLastMilestone[defSide]) {
                    sGomahLastMilestone[defSide] = sGomahAdapt[defSide] / 50;
                    battle_log("GOMAH-ADAPT actor=%d stacks=%d power=+%d%% guard=%d%%", defSide, sGomahAdapt[defSide],
                               sGomahAdapt[defSide] * 3 / 2, sGomahAdapt[defSide] / 4 > 55 ? 55 : sGomahAdapt[defSide] / 4);
                }
            } else if (black_is_chara(dm->chara)) {
                int add = (dm->costume == 5 ? 6 : 4) + pctLost / 2;
                int cap = (dm->costume == 5) ? 16 : 12;
                if (add > cap) add = cap;
                black_add_zenkai(defSide, dm->chara, dm->costume, add);
            }
        }
    }
    if (amount < 1) amount = 1;
    return amount;
}
int Port_SpecialAdjustDamage(int d,int a,int h){return DNative(SpecialDamage64(d,a,h));}



void Port_SpecialCopyOnAttack(void *atkPtr, void *defPtr) {
    BtlActJChr *atk = (BtlActJChr *)atkPtr;
    BtlActJChr *def = (BtlActJChr *)defPtr;
    if (!atk || !def) return;



    if (Port_NetActive() || BattleReplay_IsActive() || BtlSeq_GetState() != 3) return;
    BtlActJMember *am = BtlMember_GetActive(atk);
    BtlActJMember *dm = BtlMember_GetActive(def);
    BtlActJGauge *ag = BtlMember_GetActiveGauge(atk);
    if (!am || !dm || !ag || !copy_grab_chara(am->chara)) return;
    int ap = atk->player;
    int dp = def->player;
    if (ap < 0 || ap >= 12) return;
    extern long long Port_CharaPowerValue(int, int);
    long long ownP = Port_CharaPowerValue(am->chara, am->costume);
    long long defP = Port_CharaPowerValue(dm->chara, dm->costume);
    int isNewTarget = (dp >= 0 && dp < 12) ? !(sCopiedMask[ap] & (1u << dp)) : 0;
    int isStronger = (defP > ownP && defP > sCopiedPower[ap]);
    if (isStronger || isNewTarget) {
        extern void BtlCharSnd_PlayCommon(void *, int);
        extern void BtlChar_SetFxBit(void *, int);
        BtlActJGauge *dg = BtlMember_GetActiveGauge(def);
        if (dp >= 0 && dp < 12) sCopiedMask[ap] |= (1u << dp);
        if (isStronger) {
            sCopiedPower[ap] = defP;
            sCopiedChara[ap] = dm->chara;
        } else {
            long long add = (defP > 0 ? defP : ownP) / 4;
            if (add < ownP / 4) add = ownP / 4;
            sCopiedBonus[ap] = ctAddPower(sCopiedBonus[ap], add);
        }
        int kiGain = isStronger ? 30000 : 15000;
        int aKi = *(int *)((unsigned char *)ag + 12) + kiGain;
        *(int *)((unsigned char *)ag + 12) = (aKi > 50000) ? 50000 : aKi;
        int aMax = *(int *)((unsigned char *)ag + 4);
        if (dg && isStronger) {
            int dMax = *(int *)((unsigned char *)dg + 4);
            if (dMax > aMax) {
                int newMax = aMax + ((dMax - aMax) * 75) / 100;
                int hpGain = newMax - aMax;
                *(int *)((unsigned char *)ag + 4) = newMax;
                ag->health += hpGain;
                aMax = newMax;
            }
        }
        if (aMax > 0 && ag->health < aMax) {
            int healDiv = isStronger ? 4 : 6;
            int nh = ag->health + (aMax / healDiv);
            ag->health = (nh > aMax) ? aMax : nh;
        }
        BtlCharSnd_PlayCommon(atk, 0x35);
        BtlCharSnd_PlayCommon(atk, 0x52);
        BtlChar_SetFxBit(atk, 0x15);
        BtlChar_SetFxBit(atk, 0x38);
        battle_log("COPY-GRAB actor=%d chara=%d copiedChara=%d copiedPower=%lld bonus=%lld hpMax=%d",
                   ap, am->chara, dm->chara, sCopiedPower[ap], sCopiedBonus[ap], aMax);
    } else {
        BtlActJGauge *dg = BtlMember_GetActiveGauge(def);
        int aKi = *(int *)((unsigned char *)ag + 12);
        if (dg) {
            int dKi = *(int *)((unsigned char *)dg + 12);
            int steal = (dKi >= 10000) ? 10000 : dKi;
            if (steal > 0) *(int *)((unsigned char *)dg + 12) = dKi - steal;
        }
        aKi += 10000;
        *(int *)((unsigned char *)ag + 12) = (aKi > 50000) ? 50000 : aKi;
        int aMax = *(int *)((unsigned char *)ag + 4);
        if (aMax > 0 && ag->health < aMax) {
            int nh = ag->health + (aMax / 20);
            ag->health = (nh > aMax) ? aMax : nh;
        }
    }
}

int Port_SpecialCopiedChara(int actor) {
    if (actor < 0 || actor >= 12 || sCopiedChara[actor] < 0) return -1;
    BtlActJChr *c = BtlChar_Get(actor);
    BtlActJMember *m = c ? BtlMember_GetActive(c) : 0;
    return (m && copy_grab_chara(m->chara)) ? sCopiedChara[actor] : -1;
}

void Port_SpecialCombatOnHit(void *atkPtr, void *defPtr, int kind) {
    BtlActJChr *atk = (BtlActJChr *)atkPtr;
    BtlActJChr *def = (BtlActJChr *)defPtr;
    if (!atk || !def || atk == def || atk->player == def->player) return;
    if (Port_NetActive() || BattleReplay_IsActive() || BtlSeq_GetState() != 3) return;
    BtlActJMember *am = BtlMember_GetActive(atk);
    BtlActJGauge *ag = BtlMember_GetActiveGauge(atk);
    BtlActJGauge *dg = BtlMember_GetActiveGauge(def);
    if (!am || !ag || !dg || ag->health <= 0) return;

    int ap = atk->player, dp = def->player;
    if (dp >= 0 && dp < 12) sSpecialHitBy[dp] = ap;
    int heavy = (kind != 0);


    if (broly_tier(am->chara) > 0 && ap >= 0 && ap < 12) {
        broly_add_fury(ap, (broly_tier(am->chara) == 2) ? 2 : 1);
    }
    if (ue_is_chara(am->chara) && ap >= 0 && ap < 12) {
        ue_add_ego(ap, heavy ? 3 : 2);
    }
    if (black_is_chara(am->chara) && ap >= 0 && ap < 12) {
        int bAdd = (am->costume == 5) ? (heavy ? 5 : 3) : ((am->chara == 357) ? 3 : 2);
        black_add_zenkai(ap, am->chara, am->costume, bAdd);
        if (am->chara == 357) {
            int kiAdd = (am->costume == 5) ? 900 : 600;
            int aKi = *(int *)((unsigned char *)ag + 12) + kiAdd;
            *(int *)((unsigned char *)ag + 12) = (aKi > 50000) ? 50000 : aKi;
        }
    }
    if (am->chara == 428 && ap >= 0 && ap < 12 && sHitTimeSkipCd[ap] == 0 && sHitCleanHits[ap] < 6) {
        sHitCleanHits[ap]++;
    }
    {
        BtlActJMember *dm = BtlMember_GetActive(def);
        if (dm && broly_tier(dm->chara) > 0 && dp >= 0 && dp < 12) {
            broly_add_fury(dp, (broly_tier(dm->chara) == 2) ? 2 : 1);
        }
    }


    if (vegeta_pfe_active(am->chara, am->costume)) {
        extern int Port_FusionClockActive(int);
        extern void Port_FusionDrainSeconds(int, int);
        if (dp >= 0 && dp < 12 && sMoroAbsorbed[dp] > 0) {
            int strip = heavy ? 22 : 8;
            sMoroAbsorbed[dp] -= strip;
            if (sMoroAbsorbed[dp] < 0) sMoroAbsorbed[dp] = 0;
            sMoroLastMilestone[dp] = sMoroAbsorbed[dp] / 25;
            int dKi = *(int *)((unsigned char *)dg + 12);
            int kiBack = heavy ? 5000 : 2500;
            int taken = (dKi >= kiBack) ? kiBack : dKi;
            if (taken > 0) {
                *(int *)((unsigned char *)dg + 12) = dKi - taken;
                int aKi = *(int *)((unsigned char *)ag + 12) + taken;
                *(int *)((unsigned char *)ag + 12) = (aKi > 50000) ? 50000 : aKi;
            }
            int aMax = *(int *)((unsigned char *)ag + 4);
            if (aMax > 0 && ag->health < aMax) {
                int nh = ag->health + (aMax / 100);
                ag->health = (nh > aMax) ? aMax : nh;
            }
        }
        if (dp >= 0 && dp < 12 && Port_FusionClockActive(dp)) {
            Port_FusionDrainSeconds(dp, heavy ? 12 : 4);
        }
        if (dp >= 0 && dp < 12) {
            if (sBrolyFury[dp] > 0) { sBrolyFury[dp] -= 10; if (sBrolyFury[dp] < 0) sBrolyFury[dp] = 0; }
            if (sHildeAdapt[dp] > 0) { sHildeAdapt[dp] -= 15; if (sHildeAdapt[dp] < 0) sHildeAdapt[dp] = 0; }
            sFormStamina[dp] -= heavy ? 3000 : 1500;
            if (sFormStamina[dp] < 0) sFormStamina[dp] = 0;
        }
    }

    int actAtk = BtlAct_GetCurrent(atk);
    int isGrabOnly = (kind == 0x55 || kind == 0x56 || (actAtk >= 0xB4 && actAtk <= 0xBC));
    int isSlot3Tech = (actAtk == BtlAct_GetTechniqueAction(atk, 3));

    if (isGrabOnly || (am->chara == 545 && isSlot3Tech)) {
        BtlActJMember *dmCopy = BtlMember_GetActive(def);

        if (!(moro_is_chara(am->chara) && dmCopy && moro_target_immune(dmCopy->chara)))
            Port_SpecialCopyOnAttack(atk, def);
    }

    if (!moro_is_chara(am->chara)) return;
    {
        BtlActJMember *dmMoro = BtlMember_GetActive(def);
        if (dmMoro && moro_target_immune(dmMoro->chara)) return;
    }
    if (dp >= 0 && dp < 12) sMoroLastHitBy[dp] = ap;

    int isGrab = isGrabOnly;
    int isMoroDrain = (isGrab || (am->chara != 390 && am->chara != 225 && isSlot3Tech));
    int kiSteal = isGrab ? 20000 : (isSlot3Tech ? 10000 : (heavy ? 3500 : 1200));
    int dKi = *(int *)((unsigned char *)dg + 12);
    int aKi = *(int *)((unsigned char *)ag + 12);
    int taken = (dKi >= kiSteal) ? kiSteal : dKi;
    if (taken > 0) {
        *(int *)((unsigned char *)dg + 12) = dKi - taken;
        int nKi = aKi + taken;
        *(int *)((unsigned char *)ag + 12) = (nKi > 50000) ? 50000 : nKi;
    }
    int aMax = *(int *)((unsigned char *)ag + 4);
    int dMax = *(int *)((unsigned char *)dg + 4);
    if (isMoroDrain && dp >= 0 && dp < 12) {
        extern void BtlCharSnd_PlayCommon(void *, int);
        extern void BtlChar_SetFxBit(void *, int);
        extern long long Port_CharaPowerValue(int, int);
        BtlActJMember *dmMoro = BtlMember_GetActive(def);
        long long defP = dmMoro ? Port_CharaPowerValue(dmMoro->chara, dmMoro->costume) : 0;
        long long ownP = Port_CharaPowerValue(am->chara, am->costume);
        int isNewVictim = !(sMoroAbsorbedMask[ap] & (1u << dp));
        sMoroAbsorbedMask[ap] |= (1u << dp);
        if (defP > ownP) {
            if (defP > sMoroAbsorbedPower[ap]) {
                sMoroAbsorbedPower[ap] = defP;
            } else if (isNewVictim) {
                sMoroAbsorbedPower[ap] = ctAddPower(sMoroAbsorbedPower[ap], defP / 4);
            }
        } else if (isNewVictim && defP > 0) {
            if (sMoroAbsorbedPower[ap] < ownP) sMoroAbsorbedPower[ap] = ownP;
            sMoroAbsorbedPower[ap] = ctAddPower(sMoroAbsorbedPower[ap], defP / 4);
        }
        if (dMax > aMax) {
            int newMax = aMax + ((dMax - aMax) * 50) / 100;
            int hpGain = newMax - aMax;
            *(int *)((unsigned char *)ag + 4) = newMax;
            ag->health += hpGain;
            aMax = newMax;
        }
        if (dMax > 0 && dg->health > 1) {
            int lifePct = isGrab ? 7 : 3;
            int lifeDrain = (dMax * lifePct) / 100;
            if (lifeDrain >= dg->health) lifeDrain = dg->health - 1;
            if (lifeDrain > 0) {
                dg->health -= lifeDrain;
                if (aMax > 0 && ag->health < aMax) {
                    int healExtra = (aMax * (isGrab ? 6 : 3)) / 100;
                    int nh = ag->health + lifeDrain + healExtra;
                    ag->health = (nh > aMax) ? aMax : nh;
                }
            }
        }
        sFormStamina[dp] -= isGrab ? 9000 : 6000;
        if (sFormStamina[dp] < 0) sFormStamina[dp] = 0;
        BtlCharSnd_PlayCommon(atk, 0x35);
        BtlCharSnd_PlayCommon(atk, 0x52);
        BtlChar_SetFxBit(atk, 0x15);
        BtlChar_SetFxBit(atk, 0x38);
        moro_add_absorbed(ap, isGrab ? (isNewVictim ? 18 : 10) : (isNewVictim ? 10 : 6));
        battle_log(isGrab ? "MORO-GRAB-DRAIN actor=%d victim=%d hpMax=%d effPower=%lld stacks=%d"
                          : "MORO-TECH-DRAIN actor=%d victim=%d hpMax=%d effPower=%lld stacks=%d",
                   ap, dp, aMax, Port_ActorEffectivePower(ap), sMoroAbsorbed[ap]);
    } else if (aMax > 0 && ag->health < aMax) {
        int heal = (aMax * (heavy ? 18 : 4)) / 1000;
        if (heal < (heavy ? 700 : 400)) heal = (heavy ? 700 : 400);
        int nh = ag->health + heal;
        ag->health = (nh > aMax) ? aMax : nh;
        if (dp >= 0 && dp < 12) {
            sFormStamina[dp] -= heavy ? 2500 : 800;
            if (sFormStamina[dp] < 0) sFormStamina[dp] = 0;
        }
        moro_add_absorbed(ap, heavy ? 5 : 1);
    } else {
        if (dp >= 0 && dp < 12) {
            sFormStamina[dp] -= heavy ? 2500 : 800;
            if (sFormStamina[dp] < 0) sFormStamina[dp] = 0;
        }
        moro_add_absorbed(ap, heavy ? 5 : 1);
    }
    if (dp >= 0 && dp < 12) {
        extern int Port_FusionClockActive(int);
        extern void Port_FusionDrainSeconds(int, int);
        if (Port_FusionClockActive(dp)) {
            int fDrain = isGrab ? 6 : (isSlot3Tech ? 3 : (heavy ? 2 : 0));
            if (fDrain > 0) Port_FusionDrainSeconds(dp, fDrain);
        }
        sFormStamina[dp] -= isGrab ? 8000 : (heavy ? 2800 : 1200);
        if (sFormStamina[dp] < 0) sFormStamina[dp] = 0;
    }
}

void Port_ExhaustionOnDamage(int actor, int amount, int maxHp) {
    if (actor < 0 || actor >= 12 || amount <= 0 || maxHp <= 0) return;
    if (!Port_Setting("form_exhaustion_enabled", 1)) return;


    if (Port_NetActive() || BattleReplay_IsActive() || BtlSeq_GetState() != 3) return;
    sBattleLogFrame++;
    if (sBattleLogFrame == 1) {
        int a, cnt = BtlChar_GetCount();
        extern long long Port_CharaPowerValue(int, int);
        for (a = 0; a < cnt && a < 12; a++) {
            BtlActJChr *bc = BtlChar_Get(a);
            BtlActJMember *bm = bc ? BtlMember_GetActive(bc) : 0;
            BtlActJGauge *bg = bc ? BtlMember_GetActiveGauge(bc) : 0;
            if (bm && bg) {
                battle_log("START actor=%d chara=%d costume=%d hpMax=%d power=%lld",
                           a, (int)bm->chara, (int)bm->costume, ct_read(bg, 4),
                           Port_CharaPowerValue(bm->chara, bm->costume));
            }
        }
    }
    int pct = (int)((long long)amount * 100 / maxHp);
    if (pct < 5) return;
    sRecentShock[actor] += pct;
    if (sRecentShock[actor] > 100) sRecentShock[actor] = 100;
    if (pct >= 28) {
        if (pct > sBigHitTrigger[actor]) sBigHitTrigger[actor] = pct;
    }
    if (pct >= 6) {
        BtlActJChr *chr = BtlChar_Get(actor);
        BtlActJGauge *g = chr ? BtlMember_GetActiveGauge(chr) : 0;
        BtlActJMember *m = chr ? BtlMember_GetActive(chr) : 0;
        int drain = pct * 250;
        if (drain > 22000) drain = 22000;
        if (m && broly_tier(m->chara) == 2) drain = (drain * 70) / 100;
        sFormStamina[actor] -= drain;
        if (sFormStamina[actor] < 0) sFormStamina[actor] = 0;
        if (g) {
            int ki = ct_read(g, 12) - pct * 45;
            if (ki < 0) ki = 0;
            *(int*)((unsigned char*)g + 12) = ki;
        }
        battle_log("HIT actor=%d chara=%d dmg=%d (%d%%) stamina=%d shock=%d",
                   actor, m ? (int)m->chara : -1, amount, pct, sFormStamina[actor], sRecentShock[actor]);
    }
}

static void bergPoseLog(int i,int cid,int level,const void *obj){
    extern float Port_GiantScale(const void*),Port_GiantCameraScale(const void*);
    battle_log("BERGAMO-GROW actor=%d form=%d level=%d power=%lld scale1000=%d camera1000=%d",i,cid,level,Port_ActorEffectivePower(i),
               (int)(1000*Port_GiantScale(obj)+.5f),(int)(1000*Port_GiantCameraScale(obj)+.5f));
}
void Port_FormExhaustionTick(void) {
    if (Port_NetActive() || BattleReplay_IsActive() || BtlSeq_GetState() != 3) return;
    sBattleLogFrame++;
    if (sBattleLogFrame == 1) {
        int a, cnt = BtlChar_GetCount();
        extern long long Port_CharaPowerValue(int, int);
        for (a = 0; a < cnt && a < 12; a++) {
            BtlActJChr *bc = BtlChar_Get(a);
            BtlActJMember *bm = bc ? BtlMember_GetActive(bc) : 0;
            BtlActJGauge *bg = bc ? BtlMember_GetActiveGauge(bc) : 0;
            if (bm && bg) {
                battle_log("START actor=%d chara=%d costume=%d hpMax=%d power=%lld",
                           a, (int)bm->chara, (int)bm->costume, ct_read(bg, 4),
                           Port_CharaPowerValue(bm->chara, bm->costume));
            }
        }
    }


    int exOn = Port_Setting("form_exhaustion_enabled", 1) != 0;


    {
        int a, cnt = BtlChar_GetCount();
        for (a = 0; a < cnt && a < 12; a++) {
            BtlActJChr *bc = BtlChar_Get(a);
            BtlActJMember *bm = bc ? BtlMember_GetActive(bc) : 0;
            BtlActJGauge *bg = bc ? BtlMember_GetActiveGauge(bc) : 0;
            if (bm && bg && bm->chara == 545 && bg->health > 0 && !BtlChar_IsFrozen(bc)) {
                int curKi = *(int *)((unsigned char *)bg + 12);
                if (curKi < 50000) {
                    int gain = (sCopiedPower[a] > 0 || sCopiedBonus[a] > 0) ? 95 : 45;
                    if (sCopiedBonus[a] > 0) gain += 20;
                    int nk = curKi + gain;
                    *(int *)((unsigned char *)bg + 12) = (nk > 50000) ? 50000 : nk;
                }
            }
            if (bm && bg && moro_is_chara(bm->chara) && sMoroAbsorbed[a] > 0 && bg->health > 0 && !BtlChar_IsFrozen(bc)) {
                int curKi = *(int *)((unsigned char *)bg + 12);
                if (curKi < 50000) {
                    int mGain = 10 + (sMoroAbsorbed[a] / 4);
                    if (mGain > 60) mGain = 60;
                    int nk = curKi + mGain;
                    *(int *)((unsigned char *)bg + 12) = (nk > 50000) ? 50000 : nk;
                }
            }
        }
    }

    int c;
    for (c = 0; c < 1024; c++) {
        if (sExhaustionCharaCooldown[c] > 0) {
            sExhaustionCharaCooldown[c]--;
            if (sExhaustionCharaCooldown[c] == 0) {
                fprintf((__acrt_iob_func(2)), "bt3: form exhaustion: cooldown expired for chara %d\n", c);
                battle_log("COOLDOWN-END chara=%d", c);
            }
        }
    }

    int i, count = BtlChar_GetCount();
    for (i = 0; i < 12; i++) sFormDrainActive[i] = 0;
    for (i = 0; i < count && i < 12; i++) {
        BtlActJChr *chr = BtlChar_Get(i);
        if (!chr) continue;
        BtlActJGauge *g = BtlMember_GetActiveGauge(chr);
        if (!g) continue;
        BtlActJMember *m = BtlMember_GetActive(chr);
        if (!m) continue;

        int cid = m->chara;
        int maxHp = ct_read(g, 4);


        if (sR6LastChara[i] != cid) {
            if (cid != 606) { sGanosGrowth10[i] = 0; sGanosFrame[i] = 0; }
            if (!r6_is_bergamo(cid)) berg[i]=(BergGrowth){0};
            if (!gomah_is_chara(cid)) { sGomahAdapt[i] = 0; sGomahLastMilestone[i] = 0; }
            if (cid != 496) sTapSealFrame[i] = 0;
            sR6LastChara[i] = cid;
        }
        if (r6_is_bergamo(cid)&&bergLocal()&&g->health>0){
            BergGrowth *bg=berg+i;
            int k=cid==608;
            if(bg->level[k]<bg->target[k]){
                int locked=bergLocked(chr,i);
                if(bg->held!=locked){
                    bg->held=locked;
                    battle_log("BERGAMO-LOCK actor=%d form=%d held=%d level=%d target=%d",i,cid,locked,bg->level[k],bg->target[k]);
                }
                if(!locked&&!bg->queued[k]&&++bg->phase[k]>=2){
                    bg->phase[k]=0;
                    bg->queued[k]=1;
                }
            }
        }
        if (cid == 606 && !Port_IsBeta25() && g->health > 0 && !BtlChar_IsFrozen(chr) && !ChrCam_IsCutActive(chr)) {
            if (++sGanosFrame[i] >= 30) {
                sGanosFrame[i] = 0;

                int before = sGanosGrowth10[i];
                int step = (maxHp > 0 && (long long)g->health * 2 < (long long)maxHp) ? 2 * 15 : 15;
                sGanosGrowth10[i] = (sGanosGrowth10[i] > 1000000 - step) ? 1000000 : sGanosGrowth10[i] + step;
                if (sGanosGrowth10[i] / 150 > before / 150) battle_log("GANOS-GROWTH actor=%d bonus=%d%%", i, sGanosGrowth10[i] / 10);
            }
        }
        if (cid == 496 && tap_seal_on() && maxHp > 0 && g->health > 0 && !BtlChar_IsFrozen(chr) && !ChrCam_IsCutActive(chr)) {
            if (++sTapSealFrame[i] >= 30) {
                int floorHp = maxHp / 10, drain = maxHp / 200;
                sTapSealFrame[i] = 0;
                if (drain < 1) drain = 1;
                if (g->health > floorHp) {
                    int nh = g->health - drain;
                    g->health = (nh < floorHp) ? floorHp : nh;
                }
            }
        }
        if (sZamasLastCid[i] != cid) {
            sZamasLastCid[i] = cid;
            sZamasLastHp[i] = g->health;
            sZamasRegenAcc[i] = 0;
        }

        if (((cid == 359 && (m->costume == 0 || m->costume == 2)) || garlic_immortal(cid, m->costume) || cid == 360) && maxHp > 0 && sZamasLastHp[i] > 0 && g->health < sZamasLastHp[i]) {
            int dmg = sZamasLastHp[i] - g->health;
            if (dmg > 0 && dmg < (maxHp / 5)) {
                int pctBack = (cid == 359 || garlic_immortal(cid, m->costume)) ? 35 : ((cid == 360 && (m->costume == 1 || m->costume == 3)) ? 25 : 30);
                int newHp = g->health + (dmg * pctBack) / 100;
                if (newHp > maxHp) newHp = maxHp;
                if (newHp > 0) g->health = newHp;
            }
        }

        if (g->health > 0 && maxHp > 0 && !BtlChar_IsFrozen(chr) && !ChrCam_IsCutActive(chr)) {
            int rate10 = roster_regen_rate10(cid, m->costume);
            if (rate10 > 0 && g->health < maxHp) {
                sZamasRegenAcc[i] += maxHp * rate10;
                int add = sZamasRegenAcc[i] / 60000;
                if (add > 0) {
                    sZamasRegenAcc[i] -= add * 60000;
                    int nh = g->health + add;
                    g->health = (nh > maxHp) ? maxHp : nh;
                }
            }

            if (moro_is_chara(cid)) {
                sMoroAuraFrame[i]++;
                if ((sMoroAuraFrame[i] % 60) == 0) {
                    int oppIdx, tot = BtlChar_GetCount();
                    for (oppIdx = 0; oppIdx < tot && oppIdx < 12; oppIdx++) {
                        if (oppIdx == i || !Port_IsEnemy(i, oppIdx)) continue;
                        BtlActJChr *opp = BtlChar_Get(oppIdx);
                        BtlActJMember *om = opp ? BtlMember_GetActive(opp) : 0;
                        BtlActJGauge *og = opp ? BtlMember_GetActiveGauge(opp) : 0;
                        if (og && og->health > 0 && (!om || !moro_target_immune(om->chara))) {
                            float *mp = (float *)BtlChar_GetPos(chr);
                            float *op = (float *)BtlChar_GetPos(opp);
                            float d2 = 0xf423f0p-4f;
                            if (mp && op) {
                                float dx = mp[0] - op[0], dy = mp[1] - op[1], dz = mp[2] - op[2];
                                d2 = dx * dx + dy * dy + dz * dz;
                            }
                            int oKi = ct_read(og, 12);
                            int wantKi = (d2 <= 0xe10000p-12f) ? 1000 : 500;
                            int availKi = (oKi > 1500) ? (oKi - 1500) : 0;
                            int drainKi = (availKi >= wantKi) ? wantKi : availKi;
                            if (drainKi > 0) {
                                *(int *)((unsigned char *)og + 12) = oKi - drainKi;
                                int mKi = ct_read(g, 12) + drainKi;
                                *(int *)((unsigned char *)g + 12) = (mKi > 50000) ? 50000 : mKi;
                                if ((sMoroAuraFrame[i] % 120) == 0) {
                                    moro_add_absorbed(i, 1);
                                }
                            }
                            if (sMoroAbsorbed[i] >= 80 && d2 <= 0xfd2000p-13f && og->health > 1) {
                                int oMax = ct_read(og, 4);
                                int mMax = ct_read(g, 4);
                                int hDrain = (oMax > 0) ? (oMax / 500) : 150;
                                if (hDrain >= og->health) hDrain = og->health - 1;
                                if (hDrain > 0) {
                                    og->health -= hDrain;
                                    if (mMax > 0 && g->health < mMax) {
                                        int nh = g->health + hDrain;
                                        g->health = (nh > mMax) ? mMax : nh;
                                    }
                                }
                            }
                            if ((sMoroAuraFrame[i] % 120) == 0 && d2 <= 0xfd2000p-13f) {
                                extern int Port_FusionClockActive(int);
                                extern void Port_FusionDrainSeconds(int, int);
                                if (Port_FusionClockActive(oppIdx)) Port_FusionDrainSeconds(oppIdx, 1);
                            }
                            sFormStamina[oppIdx] -= 900;
                            if (sFormStamina[oppIdx] < 0) sFormStamina[oppIdx] = 0;
                        }
                    }
                    if (sMoroAuraFrame[i] >= 120) sMoroAuraFrame[i] = 0;
                }
            }

            if (broly_tier(cid) > 0) {
                sMoroAuraFrame[i]++;
                if ((sMoroAuraFrame[i] % 60) == 0) {
                    int bt = broly_tier(cid);
                    if (bt == 2 || (sMoroAuraFrame[i] % 120) == 0) {
                        broly_add_fury(i, 1);
                    }
                    int stamRec = (bt == 2) ? 400 : 150;
                    sFormStamina[i] += stamRec;
                    if (sFormStamina[i] > 100000) sFormStamina[i] = 100000;
                    int kiAdd = (bt == 2) ? (1200 + sBrolyFury[i] * 8) : (600 + sBrolyFury[i] * 4);
                    int kiCap = (bt == 2) ? 3000 : 1500;
                    if (kiAdd > kiCap) kiAdd = kiCap;
                    int cKi = ct_read(g, 12) + kiAdd;
                    *(int *)((unsigned char *)g + 12) = (cKi > 50000) ? 50000 : cKi;
                    if (sMoroAuraFrame[i] >= 120) sMoroAuraFrame[i] = 0;
                }
            }

            if (sSkillRegenLeft[i] > 0 && g->health > 0 && maxHp > 0 && !BtlChar_IsFrozen(chr) && !ChrCam_IsCutActive(chr)) {
                int actNow = BtlAct_GetCurrent(chr);
                if (actNow >= 0xBD && actNow <= 0xD7) {
                    sSkillRegenLeft[i] = 0;
                } else {
                    sSkillRegenAcc[i] += sSkillRegenPerTick[i];
                    int heal = sSkillRegenAcc[i] / 240;
                    if (heal > 0) {
                        sSkillRegenAcc[i] %= 240;
                        int nh = g->health + heal;
                        g->health = (nh > maxHp) ? maxHp : nh;
                    }
                    sSkillRegenLeft[i]--;
                    if (sSkillRegenLeft[i] == 0 && sSkillRegenKiEnd[i] > 0) {
                        int nKi = ct_read(g, 12) + sSkillRegenKiEnd[i];
                        *(int *)((unsigned char *)g + 12) = (nKi > 50000) ? 50000 : nKi;
                    }
                }
            }

            if (sGohanRageTicks[i] > 0 && g->health > 0 && !BtlChar_IsFrozen(chr) && !ChrCam_IsCutActive(chr)) {
                if (sGohanRageKi[i] > 0) {
                    int nKi = ct_read(g, 12) + sGohanRageKi[i];
                    *(int *)((unsigned char *)g + 12) = (nKi > 50000) ? 50000 : nKi;
                }
                sGohanRageTicks[i]--;
            }

            if (cid == 428 && g->health > 0) {
                int actNow = BtlAct_GetCurrent(chr);
                if (actNow >= 0x20 && actNow <= 0x24 && sHitTimeSkipCd[i] == 0) {
                    sHitVanishTicks[i] = 120;
                }
                if (sHitVanishTicks[i] > 0) sHitVanishTicks[i]--;
            }
            if (sHitTimeSkipCd[i] > 0) sHitTimeSkipCd[i]--;
        }
        sZamasLastHp[i] = g->health;

        if (cid == 360 && (m->costume == 1 || m->costume == 3) && g->health > 0 && maxHp > 0 && !sZamasCorruptTried[i] &&
            ((long long)g->health * 100 / maxHp) <= 18 &&
            !BtlChar_IsFrozen(chr) && !ChrCam_IsCutActive(chr) && BtlChar_IsFree(chr) && !Port_ClashActorBusy(i)) {
            extern int Port_FormPresentationOwner(void);
            if (Port_FormPresentationOwner() < 0 && BtlAct_QueueTransform(chr, 0)) {
                BtlAct_Request(chr, BtlAct_GetQueued(chr));
                sZamasCorruptTried[i] = 1;
            }
        }
        if (g->health <= 0) continue;

        if (sExhaustedActor[i]) {
            if (sExhaustedLanded[i] < 0) { if (cid != sExhaustedFrom[i]) sExhaustedLanded[i] = cid; }
            else if (cid != sExhaustedLanded[i]) sExhaustedActor[i] = 0;
        }
        if (sFormStaminaChara[i] != cid) {
            if (sFormStaminaChara[i] >= 0) {
                int f0 = 0, t0 = -1, f1 = 0, t1 = -1;
                ct_tier(sFormStaminaChara[i], &f0, &t0);
                ct_tier(cid, &f1, &t1);
                if (f0 == 0 || f0 != f1) {
                    sGohanRageTicks[i] = 0;
                    sSkillRegenLeft[i] = 0;
                    sHitVanishTicks[i] = 0;
                    sHitCleanHits[i] = 0;
                }
            }
            sFormStaminaChara[i] = cid;
            sFormStamina[i] = 100000;
            sRecentShock[i] = 0;
        }
        if (!exOn) {


            sFormStamina[i] = 100000;
            sRecentShock[i] = 0;
            sBigHitTrigger[i] = 0;
            sWasTechnique[i] = 0;
            sExhaustedActor[i] = 0;
            sExhaustionPendingSlot[i] = 0;
            sExhaustionPendingChara[i] = -1;
            sExhaustionCollapsedInThisKnockdown[i] = 0;
            sExhaustionRollCooldown[i] = 0;
            continue;
        }
        if (sRecentShock[i] > 0 && (BtlChar_FrameMod(2) == 0)) sRecentShock[i]--;
        int norm = (!Port_IsBeta25() && cid >= 330 && cid <= 417) ? (cid - 330 + 165) : cid;


        if (!Port_IsBeta25()) switch (cid) {
        case 170: case 177: case 178: case 179: case 181: case 182: case 183: case 184: case 185: case 186:
        case 187: case 189: case 190: case 192: case 194: case 195: case 197: case 198: case 203: case 204:
        case 205: case 206: case 207: case 208: case 209: case 242: case 251: case 252:

        case 23: case 24: case 26: case 27: case 58:


        case 224: case 225: case 226: case 229: case 230:
        case 234: case 235: case 238: case 239: case 241:


        case 201: case 212: case 213: case 217: case 233: case 236: case 246: norm = -1; break;
        default: break;
        }
        int fam = 0, tier = -1;
        ct_tier(cid, &fam, &tier);


        if (!Port_IsBeta25() && cid >= 330 && cid <= 417 && fam == 0) norm = -1;
        int ki = ct_read(g, 12);
        int act = BtlAct_GetCurrent(chr);


        int is_ssj3 = (norm == 6 || norm == 9 || norm == 50 || norm == 58 || norm == 149 || norm == 237 ||
                       (!Port_IsBeta25() && (cid == 222 || cid == 229 || cid == 239)) ||
                       cid == 304 || cid == 308 || cid == 623 ||
                       cid == 281 || cid == 310 || cid == 313 || cid == 315 || cid == 421 || cid == 432 || cid == 598 ||
                       cid == 454 || cid == 460 || cid == 473 || cid == 488 || cid == 502 || cid == 564);
        int is_ssj_god = (cid == 332 || cid == 347 || cid == 348 || cid == 342 || cid == 433);
        int is_dbs_branch_ui_ue = (((cid == 422 || cid == 377 || cid == 401 || cid == 425) && (m->costume == 5 || m->costume == 6)) || norm == 239);
        int is_blue_divine = (!is_dbs_branch_ui_ue && cid != 422 && cid != 377 && cid != 401 && cid != 425 &&
                              (norm == 83 || norm == 212 || norm == 226 || norm == 233 || norm == 234 || norm == 236 ||
                               norm == 246 || cid == 329 || cid == 344 || cid == 349 || cid == 358 ||
                               cid == 365 || cid == 366 || cid == 384 || cid == 407 ||
                               cid == 411 || cid == 430 || cid == 534));
        int is_unique_control = (cid == 443 || cid == 406 || cid == 354 || cid == 456 || cid == 461 || cid == 477 || cid == 505 ||
                                 cid == 518 || norm == 205 || norm == 213 || norm == 217 || cid == 378 || cid == 380 ||
                                 cid == 381 || cid == 382 || norm == 242 || cid == 532 || cid == 550 || cid == 556 ||
                                 cid == 561 || cid == 573 || cid == 574 || cid == 575 || cid == 597 ||
                                 cid == 609 || cid == 611);
        int is_muscle_100 = (norm == 67 || norm == 95 || norm == 24 || norm == 27 || norm == 119 ||
                             norm == 173 || norm == 191 || norm == 201 || norm == 209 ||
                             norm == 238 || norm == 252 || cid == 439 || cid == 515 || cid == 539);
        int is_dai_ni_dankai = (norm == 33);
        int is_golden = (norm == 185);
        int is_oozaru = (norm == 30 || norm == 124 || norm == 169 || norm == 174 || norm == 175 || norm == 176 ||
                         norm == 180 || norm == 188 || norm == 196 || norm == 228 || cid == 318 || cid == 326 || cid == 327 || cid == 328 || cid == 509 ||
                         cid == 592 || cid == 594);
        int is_cell_sp = (norm == 108 || norm == 251);
        int is_ssj2 = (norm == 5 || norm == 16 || norm == 19 || norm == 36 || norm == 163 || norm == 166 || norm == 182 || norm == 189 ||
                       norm == 221 || cid == 312 || cid == 420 || cid == 424 || cid == 442 || cid == 417 ||
                       cid == 331 || cid == 431 ||
                       cid == 453 || cid == 459 || cid == 472 || cid == 476 || cid == 480 || cid == 494 || cid == 501 || cid == 508 ||
                       cid == 531 || cid == 549 || cid == 551 || cid == 552 || cid == 553 || cid == 554 ||
                       cid == 562 || cid == 563 || cid == 565 || cid == 566 || cid == 567 || cid == 303 || cid == 307 || cid == 622 || cid == 615 ||
                       (!Port_IsBeta25() && (cid == 226 || cid == 238 || cid == 236)));
        int is_ssj1 = (norm == 2 || norm == 4 || norm == 8 || norm == 15 || norm == 18 || norm == 23 || norm == 26 ||
                       norm == 32 || norm == 35 || norm == 45 || norm == 47 || norm == 49 || norm == 160 || norm == 181 ||
                       norm == 187 || norm == 203 || norm == 216 || cid == 302 || cid == 306 || cid == 621 || cid == 309 || cid == 311 || cid == 316 || cid == 314 || cid == 330 || cid == 346 ||
                       cid == 419 || cid == 441 || cid == 446 || cid == 448 || cid == 450 ||
                       cid == 452 || cid == 458 || cid == 466 || cid == 468 || cid == 471 || cid == 475 || cid == 479 || cid == 483 || cid == 485 ||
                       cid == 487 || cid == 493 || cid == 500 || cid == 507 || cid == 511 || cid == 517 || cid == 530 || cid == 372 ||
                       cid == 568 || cid == 569 || cid == 570 || cid == 572 || cid == 585 || cid == 587 ||
                       cid == 590 || cid == 591 || cid == 593 || cid == 595 || cid == 617 || cid == 619 ||
                       (!Port_IsBeta25() && (cid == 225 || cid == 235)));
        int is_dai_san_dankai = (norm == 24 || norm == 27 || cid == 589);
        int is_kaioken_heavy = (cid == 397 || cid == 363 || cid == 364 || norm == 198 || cid == 455 || cid == 464 || cid == 496 ||
                                cid == 557 || cid == 558 || cid == 559 || cid == 560 ||
                                cid == 581 || cid == 582 || cid == 583 || cid == 584 ||
                                (Port_IsBeta25() && cid == 232) ||
                                (!Port_IsBeta25() && cid >= 330 && norm == 232));
        int is_kaioken = (is_kaioken_heavy || cid == 396 || norm == 231);
        int is_hyper_divine = is_blue_divine;

        int is_experienced_ssj2 = (norm == 5 || norm == 19 || norm == 36 ||
                                   cid == 531 || cid == 501 || cid == 508 || cid == 549 ||
                                   cid == 420 || cid == 424 || cid == 453 || cid == 459 || cid == 476 ||
                                   ((cid == 562 || cid == 563) && m->costume >= 5) ||
                                   (cid >= 3 && cid <= 6 && m->costume == 2));
        int is_experienced_ssj1 = (cid == 4 || cid == 18 || cid == 35 || norm == 52 || norm == 53 ||
                                   cid == 419 || cid == 346 || cid == 441 || cid == 446 || cid == 448 || cid == 450 ||
                                   cid == 452 || cid == 458 || cid == 475 || cid == 530 || cid == 500 || cid == 507 ||
                                   ((cid == 483 || cid == 485) && m->costume >= 5) ||
                                   (cid == 487 && m->costume == 2));
        int is_experienced_ssj3 = (cid == 421 || cid == 432 || cid == 454 || cid == 460 || cid == 473 ||
                                   (cid == 488 && m->costume == 2) ||
                                   norm == 149 || norm == 222 || norm == 229 || cid == 598);
        int is_experienced_kaioken = (cid == 455 || cid == 363 || cid == 364 ||
                                      cid == 557 || cid == 558 || cid == 559);
        int is_full_control = (norm == 21 || cid == 405 || cid == 406 || cid == 443 || cid == 456 || cid == 461 ||
                               cid == 477 || cid == 532 || cid == 561 || cid == 354 || cid == 332 || cid == 347 ||
                               cid == 348 || cid == 433 || cid == 127 || cid == 588 ||
                               (cid >= 3 && cid <= 5 && m->costume == 2));
        int is_biological_form = ((cid >= 92 && cid <= 94) || (cid >= 436 && cid <= 438) ||
                                  (cid >= 536 && cid <= 538) || (cid >= 296 && cid <= 298) ||
                                  cid == 127 || cid == 588 || cid == 106 || cid == 107 ||
                                  cid == 576 || cid == 577 || cid == 139 || cid == 317 || cid == 136 || cid == 555 ||
                                  cid == 603 || cid == 604 || cid == 606 || cid == 608);
        int is_extreme_tier = (!is_biological_form && cid != 422 && cid != 377 && cid != 401 && cid != 425 && cid != 404 && fam > 0 && tier >= 3 && cid != 111 && cid != 164 && cid != 406 && cid != 438 && cid != 94 && cid != 443 && norm != 241 && norm != 21);
        sFormDrainActive[i] = (is_kaioken_heavy || is_dai_san_dankai || is_kaioken || is_muscle_100 || is_golden ||
                               is_oozaru || is_ssj3 || is_dai_ni_dankai || is_cell_sp || is_blue_divine) ? 1 :
                              is_biological_form ? 0 :
                              (is_full_control || is_ssj_god || is_dbs_branch_ui_ue || is_ssj2 || is_experienced_ssj2 ||
                               is_unique_control || is_extreme_tier || is_ssj1) ? 1 : 0;
        /* Nigh061tmare R133. Keep custom cross-family routes and unknown tiers.
           Check static costume routes, never temporary Ki, story or stun locks. */
        int noReturn = 0;
        if (sFormDrainActive[i]) {
            int ownBody = cid == 115 || cid == 116 ||
                (!Port_IsBeta25() && (cid == 294 || cid == 295 || cid == 299));
            int upper = cid == 95 || cid == 597 || cid == 439 || cid == 350 || cid == 404;
            noReturn = 1;
            for (int slot = 0; !ownBody && slot < 4; ++slot) {
                int dst = Port_Beta8FormSlotTargetForCostume(cid, m->costume, slot, BtlParam_GetSlotId(chr, slot));
                if (dst < 0 || dst == 255 || dst >= 1024 || dst == cid) continue;
                if (upper && ((dst >= 91 && dst <= 93) || (dst >= 435 && dst <= 437))) continue;
                int df = 0, dt = -1;
                ct_tier(dst, &df, &dt);
                if (fam > 0 && df == fam && dt >= tier) continue;
                noReturn = 0;
                break;
            }
            if (noReturn) sFormDrainActive[i] = 0;
        }





        if (!BtlChar_IsFrozen(chr) && !ChrCam_IsCutActive(chr)) {
            static int sDrainFrame[12];
            int step = 0, period = 1;
            if (is_kaioken_heavy || is_dai_san_dankai) { step = is_experienced_kaioken ? 8 : 10; period = 1; }
            else if (is_kaioken || is_muscle_100 || is_golden || is_oozaru) { step = 7; period = 1; }
            else if (is_ssj3 || is_dai_ni_dankai || is_cell_sp) { step = is_experienced_ssj3 ? 4 : 5; period = 1; }
            else if (is_blue_divine) { step = 4; period = 1; }
            else if (is_biological_form) { step = 0; period = 1; }
            else if (is_full_control) { step = 1; period = 4; }
            else if (is_ssj_god || is_dbs_branch_ui_ue) { step = 2; period = 1; }
            else if (is_ssj2 && !is_experienced_ssj2) { step = 3; period = 1; }
            else if (is_experienced_ssj2) { step = 1; period = 2; }
            else if (is_unique_control || is_extreme_tier) { step = 2; period = 1; }
            else if (is_ssj1) {
                if (is_experienced_ssj1) { step = 1; period = 3; }
                else { step = 3; period = 2; }
            }

            if (!noReturn && step > 0) {
                sDrainFrame[i]++;
                if ((sDrainFrame[i] % period) == 0) {
                    /* Full Power Roshi outfit 2: keep a full gauge usable for
                       the full-cost ultimate during Sparking. Never refill. */
                    if (ki > 0 && !(cid==191 && m->costume==1 && ki==ct_read(g,16) &&
                        BtlChar_TestFlag(chr,6) && BtlSuper_GetKiCost(chr,4)==ki)) {
                        ki -= step;
                        if (ki < 0) ki = 0;
                        *(int*)((unsigned char*)g + 12) = ki;
                    }
                    if (sFormStamina[i] > 0) {
                        sFormStamina[i] -= step * 10;
                        if (sFormStamina[i] < 0) sFormStamina[i] = 0;
                    }
                }
            }
        }


        if (sExhaustionPendingSlot[i] > 0) {
            if (noReturn || cid != sExhaustionPendingChara[i]) {
                sExhaustionPendingSlot[i] = 0;
                sExhaustionPendingChara[i] = -1;
            } else if (!BtlChar_IsFrozen(chr) && !ChrCam_IsCutActive(chr) && BtlChar_IsFree(chr) && !Port_ClashActorBusy(i)) {
                extern int Port_FormPresentationOwner(void);
                if (Port_FormPresentationOwner() < 0) {
                    int pSlot = sExhaustionPendingSlot[i] - 1;
                    if (!tryCollapse17(chr,i,cid,pSlot,0) && ++sExhaustionPendingRefusals[i] >= 90) {


                        battle_log("COLLAPSE-DROP actor=%d from=%d toSlot=%d refused", i, cid, pSlot);
                        sExhaustionPendingSlot[i] = 0;
                        sExhaustionPendingChara[i] = -1;
                        sExhaustionPendingRefusals[i] = 0;
                        sExhaustionRollCooldown[i] = 180;
                    }
                }
            }
        }


        int isTech = BtlAct_IsTechniqueId(act) ? 1 : 0;
        int justFinishedTech = (sWasTechnique[i] && !isTech) ? 1 : 0;
        if (isTech && !sWasTechnique[i]) {
            int techCost = 0, fusionCut = 0;
            if (is_kaioken_heavy || is_dai_san_dankai) { techCost = 24000; fusionCut = 20; }
            else if (is_kaioken || is_muscle_100 || is_golden || is_oozaru) { techCost = 18000; fusionCut = 18; }
            else if (is_ssj3 || is_dai_ni_dankai || is_cell_sp) { techCost = 15000; fusionCut = 18; }
            else if (is_blue_divine) { techCost = 12000; fusionCut = 15; }
            else if (is_full_control) { techCost = 3000; fusionCut = 4; }
            else if (is_ssj_god || is_ssj2 || is_dbs_branch_ui_ue) { techCost = 8000; fusionCut = 10; }
            else if (is_unique_control || is_ssj1 || is_extreme_tier) { techCost = 5000; fusionCut = 5; }
            if (!noReturn && techCost > 0) {
                sFormStamina[i] -= techCost;
                if (sFormStamina[i] < 0) sFormStamina[i] = 0;
            }
            if (fusionCut > 0) {
                extern int Port_FusionClockActive(int);
                extern void Port_FusionDrainSeconds(int, int);
                if (Port_FusionClockActive(i)) Port_FusionDrainSeconds(i, fusionCut);
            }
        }
        sWasTechnique[i] = isTech;
        if (noReturn) {
            sFormStamina[i] = 100000;
            sBigHitTrigger[i] = 0;
            continue;
        }


        int is_knockdown = (act >= 205 && act <= 222);
        int bigHit = sBigHitTrigger[i];
        if (!is_knockdown) {
            sExhaustionCollapsedInThisKnockdown[i] = 0;
        sExhaustionRollCooldown[i] = 0;
        }
        int bigHitThreshold = (is_full_control) ? 45 : (is_experienced_ssj1 || is_experienced_ssj2) ? 42 : 38;
        if (!is_knockdown && bigHit < bigHitThreshold && !(justFinishedTech && sFormStamina[i] < 20000)) {
            continue;
        }


        int hpPct = (maxHp > 0) ? (int)((long long)g->health * 100 / maxHp) : 100;
        if (sFormStamina[i] >= 65000 && hpPct >= 25) {
            sBigHitTrigger[i] = 0;
            continue;
        }
        int staminaThreshold = (is_experienced_ssj1 || is_experienced_ssj2) ? 35000 : (is_full_control) ? 30000 : 50000;
        int kiThreshold = (is_experienced_ssj1 || is_experienced_ssj2 || is_full_control) ? 1000 : 1500;
        int catastrophic = (bigHit >= bigHitThreshold || sRecentShock[i] >= 60);
        if (sExhaustionRollCooldown[i] > 0) sExhaustionRollCooldown[i]--;
        int unstable = (!is_biological_form && (ki < kiThreshold || sFormStamina[i] < staminaThreshold || catastrophic));
        if (unstable && sExhaustionRollCooldown[i] == 0 && !sExhaustionCollapsedInThisKnockdown[i] && sExhaustionPendingSlot[i] == 0 && !BtlChar_IsFrozen(chr) && !ChrCam_IsCutActive(chr) && !Port_ClashActorBusy(i)) {
            if (is_full_control && hpPct >= 55 && sFormStamina[i] > 15000 && bigHit < 45) {
                sBigHitTrigger[i] = 0;
                continue;
            }
            int guaranteed = (sFormStamina[i] <= 0 && ki < 500);
            int rollPass = guaranteed;
            int prob = 100;
            int rollVal = 0;
            if (!rollPass) {
                prob = (sFormStamina[i] < 50000) ? ((50000 - sFormStamina[i]) / 900) : 0;
                if (ki < 500) prob += 20;
                else if (ki < 1500) prob += 10;
                if (is_kaioken_heavy || is_dai_san_dankai) prob += 10;
                else if (is_kaioken || is_muscle_100 || is_golden || is_ssj3 || is_dai_ni_dankai) prob += 6;
                else if (is_blue_divine) prob += 3;
                else if (is_full_control) prob -= 18;
                else if (is_experienced_ssj1 || is_experienced_ssj2 || is_unique_control) prob -= 12;
                prob += sRecentShock[i] / 5;
                if (bigHit >= 30) prob += ((bigHit - 25) / 2);
                if (hpPct >= 60 || Port_CpuPrideActive(i)) prob -= 15;
                if (prob <= 0) {
                    sBigHitTrigger[i] = 0;
                    if (is_knockdown) sExhaustionCollapsedInThisKnockdown[i] = 1;
                    continue;
                }
                if (prob < 5) prob = 5;
                if (prob > 85) prob = 85;
                rollVal = Port_Rand() % 100;
                rollPass = (rollVal < prob);
            }
            battle_log("ROLL actor=%d chara=%d bigHit=%d stamina=%d ki=%d shock=%d prob=%d%% roll=%d -> %s",
                       i, cid, bigHit, sFormStamina[i], ki, sRecentShock[i], prob, rollVal, rollPass ? "COLLAPSE" : "RESISTED");
            sBigHitTrigger[i] = 0;
            if (!rollPass) {
                sExhaustionRollCooldown[i] = 180;
                if (is_knockdown) sExhaustionCollapsedInThisKnockdown[i] = 1;
                continue;
            }
            if (sRecentShock[i] >= 65) hpPct = 15;
            else if (sRecentShock[i] >= 40 && hpPct >= 55) hpPct = 40;
            int targetDest = -1;

            if (is_ssj3) {
                if (cid == 50) {
                    int cost = BtlMember_GetActive(chr)->costume;
                    if (cost == 0 || cost == 2) {
                        targetDest = (hpPct >= 50) ? 567 : (hpPct >= 25) ? 49 : 48;
                    } else {
                        targetDest = (hpPct >= 35) ? 49 : 48;
                    }
                } else if (cid == 6) {

                    if (hpPct >= 50) targetDest = 5;
                    else if (hpPct >= 20) targetDest = (Port_Rand() % 100 < 75) ? 5 : 4;
                    else targetDest = (Port_Rand() % 100 < 40) ? 4 : 3;
                } else if (cid == 9) {

                    targetDest = (hpPct >= 40) ? 8 : 7;
                } else if (cid == 237) {
                    extern int Port_IsBeta25(void);
                    if (Port_IsBeta25()) {

                        targetDest = (hpPct >= 50) ? 149 : 166;
                    } else {

                        targetDest = (hpPct >= 50) ? 36 : 34;
                    }
                } else if (cid == 598) {

                    targetDest = (hpPct >= 50) ? 331 : 448;
                } else if (cid == 149 || cid == 222) {

                    targetDest = (hpPct >= 50) ? 166 : 52;
                } else if (cid == 58 || cid == 229) {

                    targetDest = (hpPct >= 50) ? 59 : 53;
                } else if (cid == 454) { targetDest = (hpPct >= 40) ? 453 : 451;
                } else if (cid == 460) { targetDest = (hpPct >= 40) ? 459 : 457;
                } else if (cid == 473) { targetDest = (hpPct >= 40) ? 472 : 471;
                } else if (cid == 488) { targetDest = (hpPct >= 40) ? 487 : 486;
                } else if (cid == 502) { targetDest = (hpPct >= 40) ? 501 : 499;
                } else if (cid == 281) { targetDest = (hpPct >= 40) ? 163 : 159;
                } else if (cid == 310) { targetDest = (hpPct >= 40) ? 309 : 29;
                } else if (cid == 313) { targetDest = (hpPct >= 40) ? 312 : 39;
                } else if (cid == 315) { targetDest = (hpPct >= 40) ? 314 : 73;
                } else if (cid == 564) { targetDest = (hpPct >= 40) ? 19 : 17;
                }
            }
            else if (is_dbs_branch_ui_ue) {
                if (cid == 401) targetDest = (hpPct >= 40) ? 377 : 418;
                else if (cid == 377) targetDest = (hpPct >= 40) ? 422 : 418;
                else if (cid == 422) targetDest = (hpPct >= 40) ? ((m->costume == 5) ? 363 : 344) : 418;
                else if (cid == 425) targetDest = (hpPct >= 40) ? ((m->costume == 5) ? 366 : 349) : 423;
            }
            else if (is_hyper_divine) {
                if (cid == 212 || cid == 236) {

                    targetDest = (hpPct >= 40) ? 83 : 3;
                } else if (cid == 83) {

                    targetDest = 3;
                } else if (cid == 198) {

                    targetDest = (hpPct >= 40) ? 179 : 3;
                } else if (cid == 226) {

                    targetDest = (hpPct >= 40) ? 225 : 224;
                } else if (cid == 233) {

                    targetDest = (hpPct >= 40) ? 177 : 51;
                } else if (cid == 234) {

                    targetDest = (hpPct >= 40) ? 219 : 110;
                } else if (cid == 456) { targetDest = (hpPct >= 40) ? 454 : 451;
                } else if (cid == 461) { targetDest = (hpPct >= 40) ? 460 : 457;
                } else if (cid == 329) { targetDest = (hpPct >= 40) ? 315 : 73;
                } else if (cid == 496) { targetDest = 495;
                } else if (cid == 534) { targetDest = 533;
                }
            }
            else if (is_muscle_100) {
                if (cid == 67 || cid == 191) targetDest = 66;
                else if (cid == 95) targetDest = (BtlMember_GetActive(chr)->costume == 0) ? 597 : 94;
                else if (cid == 24) targetDest = 23;
                else if (cid == 27) targetDest = 26;
                else if (cid == 33) targetDest = 32;
                else if (cid == 136) targetDest = 135;
                else if (cid == 515) targetDest = 257;
                else if (cid == 119 || cid == 173) targetDest = 118;
                else if (cid == 213) targetDest = 158;
                else if (cid == 209) targetDest = 208;
                else if (norm == 217) targetDest = (hpPct >= 40) ? 216 : 214;
                else if (norm == 205) targetDest = (hpPct >= 40) ? 235 : 204;
                else if (norm == 201) targetDest = (hpPct >= 40) ? 184 : 34;
                else if (norm == 238) targetDest = 229;
                else if (norm == 239) targetDest = (cid == 404 && m->costume == 1) ? ((hpPct >= 50) ? 350 : (hpPct >= 25) ? 439 : 438) : 94;
                else if (norm == 252) targetDest = (hpPct >= 20) ? 195 : 194;
                else if (cid == 439) targetDest = 438;
                else if (cid == 539) targetDest = 538;
                else if (cid == 505) targetDest = 504;
                else if (cid == 518) targetDest = (hpPct >= 40) ? 517 : 516;
            }
            else if (is_golden) {
                if (cid == 350) targetDest = (hpPct >= 45) ? 439 : 438;
                else targetDest = 94;
            }
            else if (is_cell_sp) {

                if (norm == 251) targetDest = 245;
                else targetDest = (hpPct >= 40) ? 106 : 105;
            }
            else if (is_oozaru) {

                if (cid == 30) targetDest = 29;
                else if (cid == 176) targetDest = 73;
                else if (cid == 188) targetDest = 77;
                else if (cid == 175) targetDest = 80;
                else if (cid == 228) targetDest = 71;
                else if (cid == 180) targetDest = 11;
                else if (cid == 124) targetDest = 123;
                else if (cid == 169) targetDest = 7;
                else if (cid == 174) targetDest = 75;
                else if (cid == 196) targetDest = 79;
                else if (cid == 326) targetDest = 323;
                else if (cid == 592) targetDest = 195;
                else if (cid == 327) targetDest = 324;
                else if (cid == 594) targetDest = 197;
                else if (cid == 328) targetDest = 190;
                else if (cid == 318) targetDest = 29;
                else if (cid == 509) targetDest = 506;
            }
            else if (is_kaioken) {
                if (cid == 397) targetDest = (hpPct >= 35) ? 396 : 408;
                else if (cid == 396) targetDest = 408;
                else if (cid == 231) targetDest = 0;
                else if (cid == 455) targetDest = 451;
                else if (cid == 464) targetDest = 463;
                else if (cid == 496) targetDest = 495;
                else if (cid == 557) targetDest = 489;
                else if (cid == 558) targetDest = 490;
                else if (cid == 559) targetDest = 491;
                else if (cid == 560) targetDest = 3;
                else if (cid == 581) targetDest = 25;
                else if (cid == 582) targetDest = 27;
                else if (cid == 583) targetDest = 26;
                else if (cid == 584) targetDest = 28;
            }
            else if (is_unique_control) {
                if (cid == 518) targetDest = (hpPct >= 40) ? 517 : 516;
                else if (cid == 505) targetDest = 504;
                else if (cid == 456) targetDest = (hpPct >= 40) ? 454 : 451;
                else if (cid == 461) targetDest = (hpPct >= 40) ? 460 : 457;
                else if (cid == 443) targetDest = (hpPct >= 40) ? 442 : 440;
                else if (cid == 477) targetDest = (hpPct >= 40) ? 476 : 474;
                else if (cid == 406) targetDest = 444;
                else if (cid == 354) targetDest = 446;
                else if (cid == 532) targetDest = (hpPct >= 40) ? 531 : 529;
                else if (cid == 550) targetDest = (hpPct >= 40) ? 556 : 445;
                else if (cid == 556) targetDest = (hpPct >= 40) ? 549 : 445;
                else if (cid == 555) targetDest = 112;
                else if (cid == 561) targetDest = (hpPct >= 40) ? 281 : 159;
                else if (cid == 573) targetDest = (hpPct >= 40) ? 133 : 131;
                else if (cid == 574) targetDest = (hpPct >= 40) ? 573 : 131;
                else if (cid == 575) targetDest = (hpPct >= 40) ? 574 : 131;
                else if (cid == 577) targetDest = 576;
                else if (cid == 597) targetDest = (hpPct >= 40) ? 596 : 91;
                else if (cid == 609) targetDest = 407;
                else if (cid == 611) targetDest = 610;
            }
            else if (is_ssj2 && (hpPct < 45 || guaranteed || bigHit >= 18)) {

                int toSsj1 = -1, toBase = -1;
                if (cid == 5) { toSsj1 = 4; toBase = 3; }
                else if (cid == 19) { toSsj1 = 18; toBase = 17; }
                else if (cid == 36) { toSsj1 = 35; toBase = 34; }
                else if (cid == 16) { toSsj1 = 15; toBase = 14; }
                else if (cid == 163) { toSsj1 = 160; toBase = 159; }
                else if (cid == 182) { toSsj1 = 181; toBase = 34; }
                else if (cid == 312) { toSsj1 = 40; toBase = 39; }
                else if (cid == 453) { toSsj1 = 452; toBase = 451; }
                else if (cid == 459) { toSsj1 = 458; toBase = 457; }
                else if (cid == 472) { toSsj1 = 471; toBase = 470; }
                else if (cid == 476) { toSsj1 = 475; toBase = 474; }
                else if (cid == 562) { toSsj1 = 483; toBase = 482; }
                else if (cid == 563) { toSsj1 = 485; toBase = 484; }
                else if (cid == 565) { toSsj1 = 47; toBase = 46; }
                else if (cid == 566) { toSsj1 = 45; toBase = 44; }
                else if (cid == 567) { toSsj1 = 49; toBase = 48; }
                else if (cid == 480) { toSsj1 = 479; toBase = 478; }
                else if (cid == 494) { toSsj1 = 493; toBase = 492; }
                else if (cid == 501) { toSsj1 = 500; toBase = 499; }
                else if (cid == 508) { toSsj1 = 507; toBase = 506; }
                else if (cid == 531) { toSsj1 = 530; toBase = 529; }
                else if (cid == 549) { toSsj1 = 446; toBase = 445; }
                else if (cid == 551) { toSsj1 = 352; toBase = 351; }
                else if (cid == 552) { toSsj1 = 368; toBase = 367; }
                else if (cid == 553) { toSsj1 = 400; toBase = 369; }
                else if (cid == 554) { toSsj1 = 372; toBase = 371; }
                else if (cid == 615) { toSsj1 = 8; toBase = 7; }
                else if (cid == 622) { toSsj1 = 621; toBase = 620; }
                else if (!Port_IsBeta25() && cid == 236) { toSsj1 = 240; toBase = 122; }
                else if (!Port_IsBeta25() && cid == 307) { toSsj1 = 306; toBase = 170; }
                if (toSsj1 >= 0) targetDest = (Port_Rand() % 100 < 75) ? toSsj1 : toBase;
            }
            else if (is_ssj1 && (hpPct < 35 || guaranteed || bigHit >= 18)) {

                if (cid == 4) targetDest = 3;
                else if (cid == 18) targetDest = 17;
                else if (cid == 35) targetDest = 34;
                else if (cid == 2) targetDest = 1;
                else if (cid == 8) targetDest = 7;
                else if (cid == 15) targetDest = 14;
                else if (cid == 23) targetDest = 22;
                else if (cid == 26) targetDest = 25;
                else if (norm == 181) targetDest = 34;
                else if (norm == 187) targetDest = 186;
                else if (norm == 203) targetDest = 202;
                else if (norm == 216) targetDest = 214;
                else if (cid == 309) targetDest = 29;
                else if (cid == 316) targetDest = 12;
                else if (cid == 314) targetDest = 73;
                else if (cid == 419) targetDest = 418;
                else if (cid == 441) targetDest = 440;
                else if (cid == 446) targetDest = 445;
                else if (cid == 448) targetDest = 447;
                else if (cid == 450) targetDest = 449;
                else if (cid == 302) targetDest = 161;
                else if (cid == 306) targetDest = 170;
                else if (cid == 621) targetDest = 620;
                else if (cid == 452) targetDest = 451;
                else if (cid == 458) targetDest = 457;
                else if (cid == 466) targetDest = 465;
                else if (cid == 468) targetDest = 467;
                else if (cid == 471) targetDest = 470;
                else if (cid == 475) targetDest = 474;
                else if (cid == 479) targetDest = 478;
                else if (cid == 483) targetDest = 482;
                else if (cid == 485) targetDest = 484;
                else if (cid == 487) targetDest = 486;
                else if (cid == 493) targetDest = 492;
                else if (cid == 500) targetDest = 499;
                else if (cid == 507) targetDest = 506;
                else if (cid == 511) targetDest = 510;
                else if (cid == 517) targetDest = 516;
                else if (cid == 530) targetDest = 529;
                else if (cid == 372) targetDest = 371;
                else if (cid == 568) targetDest = 77;
                else if (cid == 569) targetDest = 80;
                else if (cid == 570) targetDest = 121;
                else if (cid == 572) targetDest = 571;
                else if (cid == 585) targetDest = 71;
                else if (cid == 587) targetDest = 586;
                else if (cid == 588) targetDest = 128;
                else if (cid == 589) targetDest = (hpPct >= 40) ? 33 : 31;
                else if (cid == 590) targetDest = 75;
                else if (cid == 591) targetDest = 190;
                else if (cid == 593) targetDest = 195;
                else if (cid == 595) targetDest = 197;

                else if (cid == 603) targetDest = 602;
                else if (cid == 604) targetDest = (hpPct >= 40) ? 603 : 602;
                else if (cid == 606) targetDest = 605;
                else if (cid == 608) targetDest = 607;
                else if (cid == 617) targetDest = 616;
                else if (cid == 619) targetDest = 618;
            }

            if (targetDest < 0) {
                if (cid == 613) targetDest = (hpPct >= 40) ? 564 : 17;
                else if (cid == 614) targetDest = 306;
                else if (cid == 589) targetDest = (hpPct >= 40) ? 33 : 31;
            }

            if (targetDest >= 0 || is_extreme_tier || is_unique_control || is_dai_ni_dankai || is_dbs_branch_ui_ue || ((is_ssj_god || is_ssj2) && hpPct < 40) || (fam > 0 && tier >= 1 && hpPct < 30)) {
                extern int Port_Beta8FormSlotTargetForCostume(int, int, int, int);
                int s, foundSlot = -1;
                int mappedNeed = 1;
                int curFam = fam, curTier = tier;
                int isFreezerUpper = (cid == 95 || cid == 597 || cid == 439 || cid == 350 || cid == 404);




                if (!isFreezerUpper && hpPct < 55 && curFam > 0 && curTier >= 2) {
                    int midSlot = -1, midTier = -1, baseSlot = -1, baseDest = -1;
                    for (s = 0; s < 4; s++) {
                        int dest = BtlParam_GetSlotId(chr, s);
                        if (mappedNeed) dest = Port_Beta8FormSlotTargetForCostume(cid, m->costume, s, dest);
                        if (dest >= 0 && dest != 255 && dest != cid) {
                            int df, dt;
                            ct_tier(dest, &df, &dt);
                            if (df == curFam && dt == 0) { baseSlot = s; baseDest = dest; }
                            else if (df == curFam && dt > 0 && dt < curTier - 1) {
                                if (midSlot < 0 || dt < midTier) { midSlot = s; midTier = dt; targetDest = dest; }
                            }
                        }
                    }
                    if (hpPct >= 20 && midSlot >= 0) foundSlot = midSlot;
                    else if (hpPct < 20 && baseSlot >= 0) { foundSlot = baseSlot; targetDest = baseDest; }
                }
                if (!Port_IsBeta25() && cid >= 330 && cid <= 417 && targetDest >= 165 && targetDest <= 252) {
                    targetDest = targetDest - 165 + 330;
                }
                if (foundSlot < 0 && targetDest >= 0) {
                    for (s = 0; s < 4; s++) {
                        int dest = BtlParam_GetSlotId(chr, s);
                        if (mappedNeed) dest = Port_Beta8FormSlotTargetForCostume(cid, m->costume, s, dest);
                        if (dest == targetDest) {
                            foundSlot = s;
                            break;
                        }
                    }
                }

                if (foundSlot < 0) {
                    int bestTier = -1;
                    int preferBase = (hpPct < 20);
                    int preferMid = (hpPct >= 20 && hpPct < 55);
                    for (s = 0; s < 4; s++) {
                        int dest = BtlParam_GetSlotId(chr, s);
                        if (mappedNeed) dest = Port_Beta8FormSlotTargetForCostume(cid, m->costume, s, dest);
                        if (dest >= 0 && dest != 255 && dest != cid) {
                            if (isFreezerUpper && ((dest >= 91 && dest <= 93) || (dest >= 435 && dest <= 437))) continue;
                            int df, dt;
                            ct_tier(dest, &df, &dt);
                            if (df == curFam && dt >= 0 && dt < curTier) {
                                if (preferBase) {
                                    if (bestTier < 0 || dt < bestTier) { bestTier = dt; foundSlot = s; targetDest = dest; }
                                } else if (preferMid && dt > 0 && dt < curTier - 1) {
                                    if (bestTier < 0 || dt < bestTier) { bestTier = dt; foundSlot = s; targetDest = dest; }
                                } else if (dt > bestTier) {
                                    bestTier = dt; foundSlot = s; targetDest = dest;
                                }
                            }
                        }
                    }
                }

                if (foundSlot < 0) {
                    int def = BtlParam_GetUnkAC(chr);
                    if (def >= 0 && def < 4) {
                        int dest = BtlParam_GetSlotId(chr, def);
                        if (mappedNeed) dest = Port_Beta8FormSlotTargetForCostume(cid, m->costume, def, dest);
                        int df2 = 0, dt2 = -1;
                        if (dest >= 0 && dest != 255) ct_tier(dest, &df2, &dt2);


                        if (dest >= 0 && dest != 255 && dest != cid &&
                            (curFam > 0 ? (df2 == curFam && dt2 >= 0 && dt2 < curTier) : (dt2 <= 0)) &&
                            !(isFreezerUpper && ((dest >= 91 && dest <= 93) || (dest >= 435 && dest <= 437)))) {
                            foundSlot = def;
                            targetDest = dest;
                        }
                    }
                }

                if (foundSlot >= 0) {
                    sExhaustionCollapsedInThisKnockdown[i] = 1;
                    sExhaustionPendingSlot[i] = foundSlot + 1;
                    sExhaustionPendingChara[i] = cid;
                    sExhaustionPendingRefusals[i] = 0;
                    fprintf((__acrt_iob_func(2)), "bt3: form exhaustion: actor%d (chara %d) queued collapse to slot %d (chara %d) [HP: %d%%]\n",
                            i, cid, foundSlot, targetDest, hpPct);
                } else {
                    sExhaustionRollCooldown[i] = 180;
                }
            } else {
                sExhaustionRollCooldown[i] = 180;
            }
        }
    }
}
# 1871 "/tmp/bt3-af-1213-gt/src/battle/btl_act_j.c" 2

static int Port_ExhaustionCollapseQueued(BtlActJChr *chr, s32 index) {
    int i = chr ? chr->player : -1;
    if (i < 0 || i >= 12 || sExhaustionPendingSlot[i] != index + 1) return 0;
    return sExhaustionPendingChara[i] == BtlMember_GetActive(chr)->chara;
}

static int tryCollapse17(BtlActJChr*chr,int i,int cid,int pSlot,int quiet){
                    if (BtlAct_QueueTransform(chr, pSlot)) {
                        if(quiet){quietDrop17[i]=chr;BtlAct_SetQueue(chr,0,0xEE);}
                        BtlAct_Request(chr, BtlAct_GetQueued(chr));
                        sExhaustionPendingRefusals[i] = 0;
                        sExhaustionCharaCooldown[cid] = 1800;
                        sExhaustedActor[i] = 1;
                        sExhaustedFrom[i] = cid;
                        sExhaustedLanded[i] = -1;
                        sExhaustionPendingSlot[i] = 0;
                        sExhaustionPendingChara[i] = -1;
                        fprintf((__acrt_iob_func(2)), "bt3: form exhaustion: actor%d (chara %d) executed collapse to slot %d\n", i, cid, pSlot);
                        battle_log("COLLAPSE actor=%d from=%d toSlot=%d", i, cid, pSlot);
                    return 1;
 }
 return 0;
}
static void *uiModel17[12];
extern int BtlChar_FrameMod(int);
static unsigned uiPause[12],meleeTick17[12];

typedef struct {unsigned stamp,last,start,dip;int lowSide,previousFlip,gesture;float y,vy,prev;int dir,flip,style37;unsigned avoidStart;int avoidKind,avoidSide;float press47,turn47,lag47,level47,longArm47,hazard47,staff48,stride49,stance50,lane50,speed50;int pick50;} Air21;
static Air21 air21[12];
void Shot21(int i,float y,float vy){
 if((unsigned)i<12){air21[i].stamp=BtlChar_FrameMod(0x7fffffff);air21[i].y=y;air21[i].vy=vy;}
}
int Flip21(int i){return air21[i].flip;}
int Gesture24(int i){
 Air21*a=air21+i;
 return a->lowSide && (unsigned)BtlChar_FrameMod(0x7fffffff)-a->dip<6?a->gesture:0;
}
int AirAge37(int i){
 Air21*a=air21+i;
 unsigned dt=(unsigned)BtlChar_FrameMod(0x7fffffff)-a->start;
 return a->dir&&!a->lowSide&&dt<=27?(int)dt:-1;
}
int AirStyle37(int i){return air21[i].style37;}
int Step35(int i){
 Air21*a=air21+i;
 unsigned t=BtlChar_FrameMod(0x7fffffff);
 if(a->lowSide&&a->gesture==2&&t-a->dip<6)return t-a->dip;
 if(!a->lowSide&&a->dir&&t-a->start>=15&&t-a->start<=27)return 6+(t-a->start-15)*7/12;
 return -1;
}
float Low23(int i){
 Air21*a=air21+i;unsigned dt=(unsigned)BtlChar_FrameMod(0x7fffffff)-a->dip;
 static const float w[]={.35f,.82f,1,.89f,.55f,.23f,.06f};
 unsigned landing=(unsigned)BtlChar_FrameMod(0x7fffffff)-a->start;
 if(a->dir&&!a->lowSide&&landing<2)return a->dir*(landing?.38f:.27f);
 if(a->dir&&landing>=15&&landing<=27&&!a->lowSide){
  static const float land[]={.14f,.43f,.68f,.79f,.76f,.65f,.49f,.33f,.20f,.12f,.08f,.05f,.02f};
  return a->dir*land[landing-15];
 }
 if(a->gesture){
  static const float ease[]={.47f,.92f,1.f,.70f,.26f,.05f};
  return dt<6?a->lowSide*ease[dt]:0;
 }
 return dt<7?a->lowSide*w[dt]:0;
}
float Phase21(int i){
 Air21*a=air21+i;unsigned dt=(unsigned)BtlChar_FrameMod(0x7fffffff)-a->start;
 return a->dir&&dt>=2&&dt<15?a->dir*((float)dt-1.f)/14.f:0;
}
static int uiAge[12];
static float calm17[12],bend17[12],hips17[12],lag17[12];
float UiRelax17(int i){return calm17[i];}
float UiLean17(int i){return bend17[i];}
float UiHips17(int i){return hips17[i];}
float UiLag17(int i){return lag17[i];}
enum { SLIP17=1, BACK17, DUCK17, SIDE17, LOW17 };
static int foot17[12];
static float lift17[12];
int UiFoot17(int i){return foot17[i];}
float UiLift17(int i){return lift17[i];}
static int side17[12];
static int style17[12],cycle17[12][6];
static float strikeX17[12],strikeZ17[12];
float UiFaceX17(int i){return Mathf_Sin(BtlChar_GetPos(BtlChar_Get(i))->rot.y);}
float UiFaceZ17(int i){return Mathf_Cos(BtlChar_GetPos(BtlChar_Get(i))->rot.y);}
float UiHitX17(int i){return strikeX17[i];}
float UiHitZ17(int i){return strikeZ17[i];}
static float neck17[12],back17[12],duck17[12];
float UiNeck17(int i){return neck17[i];}
float UiBack17(int i){return back17[i];}
float UiDuck17(int i){return duck17[i];}
static int choose17(int i,int type,int key){
 /* Indexed by strike, follow-up, heavy, grab, shot and technique.
    Cycle independently so the same input does not force the same response. */
 static const int choices[6][4]={
  {SLIP17,SIDE17,BACK17,SLIP17},{BACK17,SLIP17,DUCK17,SIDE17},
  {DUCK17,SIDE17,BACK17,DUCK17},{BACK17,DUCK17,SIDE17,BACK17},
  {SLIP17,DUCK17,SLIP17,SIDE17},{SIDE17,BACK17,SIDE17,DUCK17}};
 int f=type==1?3:type==2?(key>=2?5:4):key==85||key==86||key==181?3:key<5?(key&1):2;
 int k=cycle17[i][f],pick=choices[f][k];
 while(pick==style17[i]){k=(k+1)&3;pick=choices[f][k];}
 cycle17[i][f]=(k+1)&3;
 return pick;
}
static void uiFlow17(int i){
 int t=uiAge[i],mode=style17[i];
 if(!t){
  lift17[i]=0;neck17[i]=back17[i]=duck17[i]=calm17[i]=bend17[i]=hips17[i]=lag17[i]=0;
  return;
 }
 float w=t==12?.42f:t==11?.86f:t>=9?1.f:t==8?.94f:t==7?.79f:t==6?.59f:t==5?.38f:t==4?.20f:t==3?.075f:0;
 float sign=side17[i]?side17[i]:uiDir[i]?1.f:-1.f;
 float rate=t<=2?.78f:.65f;
 float last=bend17[i];
 lift17[i]+=(mode==LOW17?.64f:rate)*((mode==LOW17?w:0)-lift17[i]);
 neck17[i]+=rate*((mode==SLIP17?w*sign:0)-neck17[i]);
 back17[i]+=rate*((mode==BACK17?w:0)-back17[i]);
 duck17[i]+=rate*((mode==DUCK17?w:0)-duck17[i]);
 float lateral=mode==LOW17?.14f:mode==SIDE17?1.f:mode==DUCK17?.30f:mode==BACK17?.12f:0;
 if(uiForm[i]==343 || (!Port_IsBeta25()&&uiForm[i]==601) || (Port_IsBeta25()&&uiForm[i]==178))lateral=1;
 bend17[i]+=rate*(w*sign*lateral-last);
 hips17[i]+=(bend17[i]-hips17[i])*(t<4?.76f:.45f);
 lag17[i]+=(last-lag17[i])*.55f;
 float ease=mode==LOW17?.18f:mode==SLIP17?0:mode==DUCK17?.32f:1.f;
 calm17[i]+=rate*(w*ease-calm17[i]);
}
static int area17(int a,int key){
 if(key<2||key>4||a<0||a>=BtlChar_GetCount())return 0;
 extern void *BtlChar_GetObj(BtlActJChr*);
 unsigned char*o=BtlChar_GetObj(BtlChar_Get(a));
 if(!o)return 0;
 unsigned char * __ptr32 __uptr data=*(unsigned char * __ptr32 __uptr *)(o+0x92c);
 return data?data[0x138+key-2]:0;
}
typedef struct {int t,a,key;float x,z,r;} Zone17;
static Zone17 zones17[12];
static void follow56(int i,Zone17 h,int begin);
static int wide56(int i,int a,int key){
 Zone17 h=zones17[i];
 return h.t==BtlChar_FrameMod(0x7fffffff)&&h.a==a&&h.key==key&&h.r>=50&&area17(a,key)==4;
}
void UiZone17(int i,int a,int key,float*lo,float*hi){
 if((unsigned)i>=12||!uiModel17[i])return;
 int kind=area17(a,key);
 if(kind!=3&&kind!=4)return;
 float x=(hi[0]-lo[0])*.5f,z=(hi[2]-lo[2])*.5f;
 float r=x<z?x:z;
 if(!(r>0&&r<1000))return;
 if(kind==4&&(r<50||x>1.25f*z||z>1.25f*x))return;
 zones17[i]=(Zone17){BtlChar_FrameMod(0x7fffffff),a,key,(lo[0]+hi[0])*.5f,(lo[2]+hi[2])*.5f,r};
 if(kind==4)follow56(i,zones17[i],0);
}
typedef struct {float x,z,ox,oz;int tick,n;float dy;} Step17;
static Step17 travel17[12];
typedef struct {float x,z,nx,nz;int until;} Lane17;
static Lane17 lane17[12];
static void advance17(int i){
 Step17*s=travel17+i;
 int t=BtlChar_FrameMod(0x7fffffff);
 if(!s->n||s->tick==t)return;
 BtlActJChr*c=BtlChar_Get(i);
 if(t!=s->tick+1||!c||Port_ClashActorBusy(i)||BtlChar_IsFrozen(c)){s->n=0;return;}
 BtlActJPose*p=BtlChar_GetPos(c);
 float w=s->n==5?.29f:s->n==4?.32f:s->n==3?.22f:s->n==2?.12f:.05f;
 float q[4]={p->pos.x+w*s->x,p->pos.y+w*s->dy,p->pos.z+w*s->z,1};
 if(!Port_AssistSafePoint(i,q)||!Port_AssistCommitPosition(i,q,p->rot.y)){s->n=0;return;}
 s->tick=t;--s->n;
 if(getenv("BT3_UI17"))fprintf((__acrt_iob_func(2)),"step17 t%d p%d left%d dx%d dz%d\n",t,i,s->n,(int)((p->pos.x-s->ox)*100),(int)((p->pos.z-s->oz)*100));
}
enum { ANGEL_BURST47=1006 };
static void start17(int i,int key,float vx,float vz){
 BtlActJPose*p=BtlChar_GetPos(BtlChar_Get(i));
 float l=Port_sqrtf(vx*vx+vz*vz);
 if(!(l>.001f)){vx=strikeX17[i];vz=strikeZ17[i];l=Port_sqrtf(vx*vx+vz*vz);}
 if(!(l>.001f))return;
 float rise=0;
 if((key==2||key==3||key==4)&&BtlChar_GetCount()>2){
  float bx=strikeX17[i],bz=strikeZ17[i];
  for(int j=0;j<BtlChar_GetCount();j++){
   BtlActJChr*op=BtlChar_Get(j);
   if(j==i||!op||!Port_IsEnemy(i,j)||!BtlAct_IsTechniqueId(BtlAct_GetCurrent(op)))continue;
   BtlActJPose*r=BtlChar_GetPos(op);
   float x=r->pos.x-p->pos.x,z=r->pos.z-p->pos.z,dot=bx*x+bz*z;
   if(dot<0&&dot*dot>.75f*(x*x+z*z)*(bx*bx+bz*bz)){
    rise=-28.f;
    break;
   }
  }
 }
 float d=key==ANGEL_BURST47?14.f:key==5?74.f:key==4?36.f:key>=2?32.f:key<0?6.f:9.f;
 int tick=BtlChar_FrameMod(0x7fffffff);
 Lane17*old=lane17+i;
 float nx=vz/l,nz=-vx/l;
 int sign=nx*p->pos.x+nz*p->pos.z>0?-1:1;
 /* A second sidestep should not turn back into a beam we just cleared. */
 if(old->until>tick){
  float gap=(p->pos.x-old->x)*old->nx+(p->pos.z-old->z)*old->nz;
  float change=nx*old->nx+nz*old->nz;
  if(__builtin_fabsf(gap*change)>.01f)sign=gap*change>0?1:-1;
 }
 for(int k=0;k<4;k++){
  float r=(k>=2?.62f:1.f)*((k&1)?-1:1)*d*sign;
  float x=nx*r,z=nz*r;
  float q[4]={p->pos.x+x,p->pos.y+rise,p->pos.z+z,1};
  if(!Port_AssistSafePoint(i,q))continue;
  if(key>=2)*old=(Lane17){p->pos.x,p->pos.z,nx,nz,tick+36};
  travel17[i]=(Step17){x,z,p->pos.x,p->pos.z,tick-1,5,rise};
  if(rise&&getenv("BT3_UI17"))fprintf((__acrt_iob_func(2)),"cross17 t%d rise%d\n",tick,(int)rise);
  advance17(i);return;
 }
}


static void retreat17(int i,int a,int key){
 BtlActJPose*p=BtlChar_GetPos(BtlChar_Get(i));
 Zone17 h=zones17[i];
 int t=BtlChar_FrameMod(0x7fffffff);
 if(h.t!=t||h.a!=a||h.key!=key)h=(Zone17){t,a,key,p->pos.x+strikeX17[i],p->pos.z+strikeZ17[i],150};
 float x=p->pos.x-h.x,z=p->pos.z-h.z,l=Port_sqrtf(x*x+z*z);
 if(l<.01f){x=1;z=0;l=1;}
 /* The first shell can be smaller than the expanding blast. */
 float dist=(h.r<150.f?150.f:h.r)+28-l;
 if(dist<20)dist=20;
 if(dist>220)dist=220;
 for(int j=0;j<7;j++){
  float u=j==0?0:j==1?.6f:j==2?-.6f:j==3?1.f:j==4?-1.f:j==5?.8f:-.8f;
  float v=j==0?1.f:j<=2?.8f:j<=4?0:-.6f;
  float dx=(x*v-z*u)*(dist+l)/l-x,dz=(z*v+x*u)*(dist+l)/l-z;
  float q[4]={p->pos.x+dx,p->pos.y,p->pos.z+dz,1};
  if(!Port_AssistSafePoint(i,q))continue;
  travel17[i]=(Step17){dx,dz,p->pos.x,p->pos.z,t-1,5};
  if(getenv("BT3_UI17"))fprintf((__acrt_iob_func(2)),"zone17 t%d radius%d start%d end%d\n",t,(int)h.r,(int)l,(int)(dist+l));
  advance17(i);return;
 }
}

/* Keep following the measured footprint only while the paid contact
   and the same effect are live. Re-evaluate clearance after each step. */
typedef struct {int src,key,seen,start,count,last;float x,z,r,dx,dz;void *owner;} Wave56;
static Wave56 wave56[12];
/* Omega's column follows a single attack ticket. Fix the transverse
   axis at cast time. Recomputing it from each landing causes drift. */
typedef struct {
 float x,z,rx,rz,from,to;
 int dir,air,goku,next;
} Weave57;
static Weave57 weave57[12];

static int omega57(BtlActJChr*src,int key){
 BtlActJMember*m=BtlMember_GetActive(src);
 return m&&m->chara==147&&key==2;
}
static void cross57(int i,BtlActJChr*c,BtlActJPose*p,Wave56*w,Zone17 h,int begin){
 Weave57*u=weave57+i;
 int t=h.t;
 if(begin){
  float x=strikeX17[i],z=strikeZ17[i],d=Port_sqrtf(x*x+z*z);
  if(d<.01f){x=UiFaceX17(i);z=UiFaceZ17(i);d=1;}
  int goku=uiForm[i]==422||uiForm[i]==377||(Port_IsBeta25()&&(uiForm[i]==83||uiForm[i]==212));
  *u=(Weave57){p->pos.x,p->pos.z,z/d,-x/d,0,0,0,0,goku,t};
  travel17[i].n=0;
  air21[i]=(Air21){0};
 }
 float ex=p->pos.x-h.x,ez=p->pos.z-h.z;
 float px=p->pos.x-u->x,pz=p->pos.z-u->z;
 float along=px*u->rx+pz*u->rz,offset=px*u->rz-pz*u->rx;
 /* Yield to another action instead of snapping the actor back. */
 if(ex*ex+ez*ez>h.r*h.r||offset*offset>64.f||travel17[i].n||
    (!begin&&BtlAct_GetCurrent(c)!=11&&BtlAct_GetCurrent(c)!=67)){w->owner=0;return;}
 if(t>=u->next){
  int seq=w->count%6;
  int air=u->goku&&(seq==2||seq==5);
  int dir=u->dir?-u->dir:(w->dx*u->rx+w->dz*u->rz>0?1:-1);
  float limit=u->goku?(air?19.f:seq==0||seq==3?14.f:16.f):(seq%3==0?11.f:13.f);
  float goal=0;
  for(int j=0;j<4;j++){
   float v=dir*limit*(1.f-j*.23f);
   float dx=(v-along)*u->rx,dz=(v-along)*u->rz;
   float end[4]={p->pos.x+dx,p->pos.y,p->pos.z+dz,1};
   float mid[4]={p->pos.x+.5f*dx,p->pos.y,p->pos.z+.5f*dz,1};
   float x=end[0]-h.x,z=end[2]-h.z;
   if(x*x+z*z<h.r*h.r&&Port_AssistSafePoint(i,end)&&Port_AssistSafePoint(i,mid)){goal=v;break;}
  }
  if(!goal){w->owner=0;return;}
  u->from=along;u->to=goal;u->dir=dir;
  u->air=air?(seq==2?1:2):0;
  if(u->air&&uiForm[i]==(Port_IsBeta25()?212:377))u->air=3-u->air;
  int period=air?19:u->goku?(seq==0||seq==3?5:6):7+(seq&1);
  u->next=t+period;
  w->last=t;w->count++;
  style17[i]=SIDE17;side17[i]=dir;
  if(!begin){uiDir[i]^=1;uiAge[i]=12;uiFlow17(i);}
 }
 int k=t-w->last;
 float a=u->air?(k-1.f)/11.f:(k+1.f)/5.f;
 a=a<0?0:a>1?1:a;
 float desired=u->from+(u->to-u->from)*a*a*(3.f-2.f*a);
 float d=desired-along;
 if(d>11.f||d< -11.f){w->owner=0;return;}
 if(d>.001f||d<-.001f){
  float q[4]={p->pos.x+d*u->rx,p->pos.y,p->pos.z+d*u->rz,1};
  float mid[4]={p->pos.x+.5f*d*u->rx,p->pos.y,p->pos.z+.5f*d*u->rz,1};
  if(!Port_AssistSafePoint(i,mid)||!Port_AssistSafePoint(i,q)||!Port_AssistCommitPosition(i,q,p->rot.y)){w->owner=0;return;}
 }
 /* Leave a trace at the apex as well as at push-off. */
 if(u->air&&k==7){uiDir[i]^=1;uiAge[i]=12;uiFlow17(i);}
 /* TRACE57 */
}
static int active57(int i){
 Wave56*w=&wave56[i];
 return w->owner&&w->count&&weave57[i].dir&&
   (unsigned)BtlChar_FrameMod(0x7fffffff)-w->seen<=1;
}
int UiVault57(int i){
 if(!active57(i)||!weave57[i].air)return 0;
 int k=BtlChar_FrameMod(0x7fffffff)-wave56[i].last;
 static const int phase[]={0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,16,18,21,24};
 if((unsigned)k>=19)return 0;
 return (weave57[i].air<<6)|(weave57[i].dir>0?32:0)|phase[k];
}


static void follow56(int i,Zone17 h,int begin){
 Wave56 *w=&wave56[i];
 int a=h.a,t=h.t;
 if((unsigned)a>=12||a>=BtlChar_GetCount()||h.key<2||h.key>4)return;
 BtlActJChr*c=BtlChar_Get(i),*src=BtlChar_Get(a);
 if(!c||!src||Port_NetActive()||BattleReplay_IsActive()||Port_ClashActorBusy(i)||
    Port_ClashActorBusy(a)||BtlChar_IsFrozen(c)||!BtlMember_GetActiveGauge(c)||
    BtlMember_GetActiveGauge(c)->health<=0){w->owner=0;return;}
 BtlActJPose*p=BtlChar_GetPos(c);
 if(!p)return;
 if(begin){
  float x=strikeX17[i],z=strikeZ17[i],d=Port_sqrtf(x*x+z*z);
  if(d<.01f){x=UiFaceX17(i);z=UiFaceZ17(i);d=1;}
  float sign=(z*p->pos.x-x*p->pos.z)>0?-1:1;
  *w=(Wave56){a,h.key,t,t,0,t-6,h.x,h.z,h.r,sign*z/d,-sign*x/d,src};
 }else{
  if(!w->owner||w->src!=a||w->key!=h.key)return;
  if(w->seen==t)return;
  UiTrack*hit=&uiTrack[i][a][2];
  float mx=h.x-w->x,mz=h.z-w->z;
  if(w->owner!=src||t-w->seen!=1||t-w->start>90||uiPending[i]||
     mx*mx+mz*mz>64.f||h.r+1<w->r||hit->key!=h.key||!hit->ticket.avoided){
   w->owner=0;return;
  }
  w->seen=t;
 }
 if(begin)weave57[i]=(Weave57){0};
 if(omega57(src,h.key)){
  w->r=h.r;w->x=h.x;w->z=h.z;
  cross57(i,c,p,w,h,begin);
  return;
 }
 float growth=h.r-w->r;
 w->r=h.r;w->x=h.x;w->z=h.z;
 if(!begin&&(travel17[i].n||t-w->last<5||w->count>=6))return;
 float x=p->pos.x-h.x,z=p->pos.z-h.z;
 float gap=Port_sqrtf(x*x+z*z);
 if(!begin&&gap>h.r+20.f+growth*5.f)return;
 if(gap>10.f){w->dx=x/gap;w->dz=z/gap;}
 float stride=h.r-gap+54.f;
 if(stride<48.f)stride=48.f;
 if(stride>80.f)stride=80.f;
 /* Alternate the leading shoulder while preserving outward velocity.
    If a wall blocks the step, test the other angle and a shorter step. */
 for(int j=0;j<8;j++){
  float s=((j^w->count)&1)?-1.f:1.f;
  float cross=j&2?.71f:.31f,forward=j&2?.70f:.95f;
  float scale=j>=4?.61f:1;
  float dx=(forward*w->dx+s*cross*w->dz)*stride*scale;
  float dz=(forward*w->dz-s*cross*w->dx)*stride*scale;
  if(begin&&j>=4&&gap<10.f){dx=-dx;dz=-dz;}
  float end[4]={p->pos.x+dx,p->pos.y,p->pos.z+dz,1};
  float mid[4]={p->pos.x+dx*.5f,p->pos.y,p->pos.z+dz*.5f,1};
  if(!Port_AssistSafePoint(i,end)||!Port_AssistSafePoint(i,mid))continue;
  travel17[i]=(Step17){dx,dz,p->pos.x,p->pos.z,t-1,5,0};
  advance17(i);
  if(travel17[i].n!=4)continue;
  if(!begin)uiDir[i]^=1;
  w->count++;w->last=t;
  side17[i]=s>0?1:-1;
  style17[i]=SIDE17;
  if(!begin){uiAge[i]=12;uiFlow17(i);}
  return;
 }
}


/* One continuous slip around the rush, with three echo samples. Never drag the
   opponent or move a fighter through a wall to finish the arc. */
typedef struct {int src,dir,start,tick;float x,z,fx,fz,gap,radius;void *target;} Pass52;
static Pass52 pass52[12];
int UiRush52(int i){
 Pass52 *r=pass52+i;
 unsigned t=(unsigned)BtlChar_FrameMod(0x7fffffff)-r->start;
 if(r->dir&&t<12)return r->dir*((int)t+1);
 /* The arc and the expanding blast share the push-off pose only.
    The support side follows travel, independently of the echo. */
 Wave56*w=&wave56[i];
 unsigned step=(unsigned)BtlChar_FrameMod(0x7fffffff)-w->last;
 if(active57(i)){
  static const int beat[]={1,2,3,5,7,9,11};
  return !weave57[i].air&&step<7?weave57[i].dir*beat[step]:0;
 }
 if(w->owner&&w->count&&step<9){
  static const int beat[]={1,2,4,6,8,9,10,11,12};
  if(weave57[i].dir)return 0;
  float side=travel17[i].x*UiFaceZ17(i)-travel17[i].z*UiFaceX17(i);
  return side>0?beat[step]:-beat[step];
 }
 return 0;
}
int UiMaster52(int i){return uiForm[i]==(Port_IsBeta25()?212:377);}
static int point52(int i,Pass52*r,int k,float y,float *q){
 static const float lateral[]={.46f,.85f,.985f,.91f,.63f,.23f,.08f};
 static const float across[]={0,.052f,.235f,.52f,.79f,.955f,1};
 float d=(r->gap+r->radius)*across[k]-r->gap;
 float b=r->dir*r->radius*1.07f*lateral[k];
 q[0]=r->x+d*r->fx+b*r->fz;q[1]=y;q[2]=r->z+d*r->fz-b*r->fx;q[3]=1;
 return Port_AssistSafePoint(i,q);
}
static void move52(int i){
 Pass52*r=pass52+i;int t=BtlChar_FrameMod(0x7fffffff);
 if(!r->dir||r->tick==t)return;
 int k=t-r->start;
 BtlActJChr*c=BtlChar_Get(i),*a=r->src<BtlChar_GetCount()?BtlChar_Get(r->src):0;
 if(k<0||k>=12||r->tick+1!=t||!c||!a||a!=r->target||travel17[i].n||
    Port_ClashActorBusy(i)||Port_ClashActorBusy(r->src)||BtlChar_IsFrozen(c)||
    !BtlMember_GetActiveGauge(c)||BtlMember_GetActiveGauge(c)->health<=0){r->dir=0;return;}
 r->tick=t;if(k>=7)return;
 BtlActJPose*p=BtlChar_GetPos(c),*b=BtlChar_GetPos(a);float q[4];
 if(!p||!b||!point52(i,r,k,p->pos.y,q)){r->dir=0;return;}
 float dx=q[0]-p->pos.x,dz=q[2]-p->pos.z;
 float ax=q[0]-b->pos.x,az=q[2]-b->pos.z;
 /* Test the intervening ground too. Commit just once per simulation tick. */
 float mid[4]={q[0]-.5f*dx,q[1],q[2]-.5f*dz,1};
 float u=dx*dx+dz*dz;
 float f=u>.0001f?(ax*dx+az*dz)/u:0;
 if(f<0)f=0;
 if(f>1)f=1;
 float mx=ax-f*dx,mz=az-f*dz;
 if(u>121.f||ax*ax+az*az<36.f||(k&&mx*mx+mz*mz<36.f)||
    !Port_AssistSafePoint(i,mid)||!Port_AssistCommitPosition(i,q,Port_atan2f(-ax,-az))){r->dir=0;return;}
}
static void rush52(int i,int a){
 BtlActJChr*src=BtlChar_Get(a);if(!src||uiPending[i])return;
 BtlActJPose*b=BtlChar_GetPos(src),*p=BtlChar_GetPos(BtlChar_Get(i));
 if(!b||!p)return;
 float x=b->pos.x-p->pos.x,z=b->pos.z-p->pos.z,l=Port_sqrtf(x*x+z*z);
 if(l<.01f||l>24.f)return;
 int tick=BtlChar_FrameMod(0x7fffffff),side=(x*Mathf_Cos(p->rot.y)-z*Mathf_Sin(p->rot.y))>.25f?-1:1;
 for(int j=0;j<4;j++){
  Pass52 r={a,j&1?-side:side,tick,tick-1,b->pos.x,b->pos.z,x/l,z/l,l,j<2?13.6f:10.2f,src};
  float q[4];int k=0;
  for(;k<7;k++)if(!point52(i,&r,k,p->pos.y,q))break;
  if(k<7)continue;
  travel17[i].n=0;air21[i]=(Air21){0};pass52[i]=r;move52(i);return;
 }
}
static float reachLeg17[12];
float UiPivot17(int i){return reachLeg17[i];}
/* Smooth one shoulder roll per approaching limb, in simulation time. */
static float roll18[12],velocity18[12],trail18[12],hand18[12];
static float arc30[12],delay30[12];
float UiArc30(int i){return arc30[i];}
float UiDelay30(int i){return delay30[i];}
float UiRoll18(int i){return roll18[i];}
float UiTrail18(int i){return trail18[i];}
static void reset18(int i){roll18[i]=velocity18[i]=trail18[i]=hand18[i]=0;}
static float brace17[12],sweep17[12],waist17[12],high17[12];
float UiWaist17(int i){return waist17[i];}
float UiHigh17(int i){return high17[i];}
static int nearFoot17[12],cue17[12],hold17[12];
float UiBrace17(int i){return brace17[i];}
float UiPeak19(int i){
 float t=(hold17[i]-10)*.115f;
 return 1.f/(1.f+t*t*2.f);
}
float UiSweep17(int i){float x=sweep17[i];return x*x*(3-2*x);}
int UiNear17(int i){return nearFoot17[i];}
void UiClear17(int i){
 if((unsigned)i<12){pass52[i].dir=0;wave56[i].owner=0;}
 if((unsigned)i>=12)return;
 air21[i]=(Air21){0};reset18(i);reachLeg17[i]=0;cue17[i]=hold17[i]=0;waist17[i]=high17[i]=brace17[i]=sweep17[i]=0;travel17[i].n=0;uiAge[i]=style17[i]=0;uiFlow17(i);
}
int UiEcho17(int i){if(i>=0&&i==tsOwner&&tsForm==428)return tsLeft>=23?12:tsLeft>=16?-10:tsLeft>=10?12:tsLeft>=5?-10:0;
 if((unsigned)i<12&&pass52[i].dir){
  int t=(int)((unsigned)BtlChar_FrameMod(0x7fffffff)-pass52[i].start);
  if(t>=0&&t<12){
   static const int opacity[]={12,9,12,9,12,11,9,7,5,3,2,1};
   int reverse=t>=2&&t<4;
   return (uiDir[i]^reverse?1:-1)*opacity[t];
  }
 }
 return (unsigned)i<12 && uiAge[i]>0 ? uiDir[i]?uiAge[i]:-uiAge[i] : 0;
}

int UiActor17(void*obj){int a=hitEchoActor(obj);if(a>=0)return a;
 for(int i=0;i<12;i++)if(uiModel17[i]==obj)return i;
 return -1;
}
int UiPose17(void *obj){return UiEcho17(UiActor17(obj));}
static int uiSlot17(int id){
 if(Port_IsBeta25())return id==83||id==212||id==178?id:-1;
 return id==422?83:id==377?212:(id==343||id==601)?178:-1;
}
int UiPause17(int i){
 if((unsigned)i>=12 || !uiPause[i])return 0;
 BtlActJChr*c=BtlChar_Get(i);
 return c && BtlMember_GetActive(c) && uiForm[i]==BtlMember_GetActive(c)->chara &&
        (unsigned)BtlChar_FrameMod(0x7fffffff)<uiPause[i];
}
extern void BtlChar_SetHeldFlag(BtlActJChr*,int);
extern int BtlChar_FrameMod(int);
extern int BtlChar_TestFlag(BtlActJChr*,int);
int UiRoll46(int i){
 if((unsigned)i>=12)return 0;
 int r=uiSlot17(uiForm[i]);return r==83||r==212;
}
int UiRobe17(int i){return (unsigned)i<12 && uiSlot17(uiForm[i])==178;}
static void uiLog17(int i,int a,int type,int key,int move,int cost){
 static int trace=-1;
 if(trace<0)trace=getenv("BT3_UI17")!=0;
 if(!trace)return;
 BtlActJChr*c=BtlChar_Get(i);
 BtlActJGauge*g=BtlMember_GetActiveGauge(c);
 FILE*f=fopen("ui17.log","a");
 if(f){extern int Port_TargetHuman(int);fprintf(f,"%d p%d id%d suit%d a%d type%d key%d move%d cost%d hp%d ki%d act%d human%d pad%d\n",BtlChar_FrameMod(0x7fffffff),i,BtlMember_GetActive(c)->chara,BtlMember_GetActive(c)->costume,a,type,key,move,cost,g->health,ct_read(g,12),BtlAct_GetCurrent(c),Port_TargetHuman(i),c->pad);fclose(f);}
}
extern int UiVolume17(int,int,float*);
typedef struct {float p[13][3];int ok[13],obj,tick;} Sample17;
static Sample17 now17[12],prev17[12];
static void sample17(int i,BtlActJChr*c){
 static const int node[]={21,35,20,34,11,15,10,14,46,2,9,13,48};
 Sample17*s=&now17[i];int t=BtlChar_FrameMod(0x7fffffff);
 float f[3],r[3];
 if(s->tick!=t)prev17[i]=*s;
 s->obj=c->objId;s->tick=t;
 for(int k=0;k<13;k++)s->ok[k]=(unsigned)c->objId<32&&Port_DefuseNodeFrame(c->objId,node[k],s->p[k],f,r);
}
static int contact17(int i,int a){
 Sample17*d=now17+i,*s=now17+a,*old=prev17+a,*last=prev17+i;
 float p[3],best=1e9f,vx=0,vz=0;
 int limb=-1;
 if(!UiVolume17(s->obj,d->obj,p)||!d->ok[8]||!d->ok[9]||s->tick!=d->tick)return 0;
 float scale=d->p[9][1]-d->p[8][1];
 if(scale<.1f)return 0;
 for(int k=0;k<8;k++)if(s->ok[k]){
  float *q=s->p[k],x=p[0]-q[0],y=p[1]-q[1],z=p[2]-q[2],dx=0,dy=0,dz=0;
  if(old->tick+1==s->tick&&old->obj==s->obj&&old->ok[k]&&last->ok[9]&&last->obj==d->obj&&last->tick+1==d->tick){
   dx=q[0]-old->p[k][0]-d->p[9][0]+last->p[9][0];
   dy=q[1]-old->p[k][1]-d->p[9][1]+last->p[9][1];
   dz=q[2]-old->p[k][2]-d->p[9][2]+last->p[9][2];
  }
  float score=(x*x+y*y+z*z)/(1+.06f*(dx*dx+dy*dy+dz*dz));
  if(score<best){best=score;limb=k;vx=dx;vz=dz;}
 }
 if(limb<0)return 0;
 float h=(d->p[9][1]-p[1])/scale;
 if(vx*vx+vz*vz>.01f){strikeX17[i]=-vx;strikeZ17[i]=-vz;}
 if(d->ok[10]&&d->ok[11]){
  float x=d->p[11][0]-d->p[10][0],z=d->p[11][2]-d->p[10][2];
  float drift=x*vx+z*vz;
  if(__builtin_fabsf(drift)<.05f)drift=x*(p[0]-d->p[8][0])+z*(p[2]-d->p[8][2]);
  side17[i]=drift>0?-1:1;
 }
 if(getenv("BT3_UI17"))fprintf((__acrt_iob_func(2)),"contact17 t%d limb%d height%d dx%d dz%d side%d dist%d\n",s->tick,limb,(int)(100*h),(int)(100*vx),(int)(100*vz),side17[i],(int)(100*best));
 if((h<-.40f||BtlAtk_GetId(BtlChar_Get(a))==75)&&waist17[i]<.15f&&d->ok[4]&&d->ok[5]&&d->ok[6]&&d->ok[7]){
  float bestLeg=1e9f;
  for(int j=0;j<2;j++){
   float*ank=d->p[4+j],*knee=d->p[6+j];
   float den=ank[1]-knee[1],w=den>.01f?(p[1]-knee[1])/den:0;
   w=w<0?0:w>1?1:w;
   float x=knee[0]+w*(ank[0]-knee[0])-p[0],z=knee[2]+w*(ank[2]-knee[2])-p[2];
   if(x*x+z*z<bestLeg){bestLeg=x*x+z*z;foot17[i]=j;}
  }
  if(sweep17[i]>.05f)foot17[i]=nearFoot17[i];
  side17[i]=foot17[i]?-1:1;
  return LOW17;
 }
 return h>=.94f?(limb>=4?DUCK17:SLIP17):h>.35f?BACK17:SIDE17;
}

/* Piccolo's point-blank energy burst occupies a melee slot. */
static float longSweep17[12];
float UiLongSweep17(int i){return longSweep17[i];}
static int burst17(BtlActJChr*src,int k){
 if(!src||Port_IsBeta25()||!BtlMember_GetActive(src))return 0;
 /* The pulse train shares a single windup and one attack ticket.
    Key 46 is a separate palm attack in the original moveset. */
 if(k>=126&&k<=128&&BtlAct_GetCurrent(src)==102)return 1;
 return k==46&&BtlAct_GetCurrent(src)==97&&BtlMember_GetActive(src)->chara==22;
}
extern int UiVector17(int,int,int,int,float,float);
/* Only the close-range energy burst commits early through the contact handler. */
/* Predict the closest point of an approaching hand or foot in defender space. */
static int headLane25(int i,int a,BtlActJPose*to){
 Sample17*cur=now17+a,*prev=prev17+a,*d=now17+i;
 if(!d->ok[8]||!d->ok[9]||cur->tick!=prev->tick+1||cur->obj!=prev->obj)return 0;
 float neck=to->pos.y-d->p[8][1],trunk=d->p[9][1]-d->p[8][1];
 if(neck<3||trunk<1)return 0;
 for(int k=0;k<6;k++){
  if(k==2||k==3||!cur->ok[k]||!prev->ok[k])continue;
  float*q=cur->p[k],*r=prev->p[k];
  float x=q[0]-to->pos.x,z=q[2]-to->pos.z,dx=q[0]-r[0],dz=q[2]-r[2];
  float speed=dx*dx+dz*dz,closing=-(x*dx+z*dz);
  if(speed<.06f*trunk*trunk||closing<=0)continue;
  /* Steep downward arcs cross the lowered head. Keep a lateral exit. */
  if(q[1]-r[1]>.50f*trunk)continue;
  float t=closing/speed;
  if(t>2.3f)continue;
  x+=dx*t;z+=dz*t;
  float y=to->pos.y-q[1]-(q[1]-r[1])*t;
  if(x*x+z*z<.52f*trunk*trunk&&to->pos.y-q[1]>neck-.17f*trunk&&y>neck-.12f*trunk&&y<neck+.74f*trunk)return 1;
 }
 return 0;
}
static int oldClip32[12];
int UiPrevious32(int i){return oldClip32[i];}
static int clip31[12],age31[12];
static float retreat33[12];
float UiRetreat33(int i){return retreat33[i];}
int UiFrame33(void){return BtlChar_FrameMod(0x7fffffff);}
int UiKey31(int i){return clip31[i]*32+age31[i];}
/* Short physical dodges. No contact tickets, gauge writes or movement
   here. Cache one decision per windup so the dodge cannot feed back
   into its own incoming-height measurement. */
int UiPath46(int i){
 Air21 *a=&air21[i];
 unsigned age=(unsigned)BtlChar_FrameMod(0x7fffffff)-a->avoidStart;
 unsigned span=a->avoidKind==5||a->avoidKind==7||a->avoidKind==1?26:a->avoidKind==9?20:14;
 if(!a->avoidKind||age>=span||AirAge37(i)>=0||Low23(i)||travel17[i].n)return 0;
 return a->avoidKind*64+(a->avoidSide>0?32:0)+age;
}
/* Read a kick from the moving ankle and the preceding direction of
   travel. A rising foot in a close horizontal arc takes priority over
   a trailing wrist, but a slow step cannot start an acrobatic dodge. */
static void kick51(int i,int a,int key,BtlActJPose *to,int role,int age){
 Air21*g=air21+i;
 Sample17 *cur=now17+a,*prev=prev17+a;
 unsigned t=BtlChar_FrameMod(0x7fffffff),elapsed=t-g->avoidStart;
 if(!to||cur->obj!=prev->obj||cur->tick!=prev->tick+1||cur->tick!=now17[i].tick||
    AirAge37(i)>=0||Low23(i)||travel17[i].n)return;
 if((g->avoidKind==1&&elapsed<16)||(g->avoidKind==7&&elapsed<26)||(g->avoidKind==8&&elapsed<14)||(g->avoidKind==9&&elapsed<16))return;
 if(key==75||key==18||key==23||key==33)return;
 float sn=Mathf_Sin(to->rot.y),cs=Mathf_Cos(to->rot.y);
 float best=0,lane=0;
 int which=-1,low=0;
 for(int j=4;j<=5;j++){
  if(!cur->ok[j]||!prev->ok[j])continue;
  float *b=cur->p[j],*p=prev->p[j],dx=b[0]-p[0],dz=b[2]-p[2];
  float x=b[0]-to->pos.x,z=b[2]-to->pos.z;
  float depth=x*sn+z*cs,side=x*cs-z*sn,forward=-dx*sn-dz*cs,cross=dx*cs-dz*sn;
  float h=to->pos.y-b[1],rise=p[1]-b[1];
  if(depth<-.8f||depth>22.f||__builtin_fabsf(side)>13.f)continue;
  float top=role==212?11.8f:9.55f;
  int sweep=age>=1&&key>=3&&h<5.8f&&rise<1.f&&forward>2.4f&&depth<8.5f&&__builtin_fabsf(cross)>1.6f;
  if(!sweep && !(h+.85f*rise>top&&h>6.2f&&
       ((forward>1.1f&&h>top-.8f)||(rise>1.8f&&forward>-.7f)||(h>top&&depth<7&&rise>1.f))))continue;
  float score=forward+.55f*rise+.23f*__builtin_fabsf(cross)+.18f*(22-depth);
  if(score<=best)continue;
  best=score;which=j;lane=side-.78f*cross;low=sweep;
 }
 if(which<0)return;
 if(__builtin_fabsf(lane)<.42f)lane=which==4?-1.f:1.f;
 int chain=key==17||key==90;
 if(chain&&g->avoidKind==5&&elapsed<6)t=g->avoidStart;
 g->avoidKind=low?1:chain?7:key==72?9:8;
 g->avoidStart=t;g->avoidSide=lane>0?-1:1;
}
static void anticipate46(int i,int a,int key,BtlActJPose *to,int role){
 Sample17 *cur=&now17[a],*old=&prev17[a],*def=&now17[i];
 Air21 *path=&air21[i];
 unsigned now=BtlChar_FrameMod(0x7fffffff);
 if(!to||!def->ok[9]||!def->ok[8]||cur->obj!=old->obj||old->tick+1!=cur->tick||
    cur->tick!=def->tick||AirAge37(i)>=0||Low23(i)||travel17[i].n)return;
 float sn=Mathf_Sin(to->rot.y),cs=Mathf_Cos(to->rot.y);
 float unit=role==212?15.1f:11.3f;
 float best=1e8f,height=0,across=0,rise=0,offset=0,closing=0;
 int limb=-1;
 for(int j=0;j<6;j++){
  /* A planted foot in the chamber of a charged punch is not a sweep. */
  if((j>=4&&(key==23||key==33))||j==2||j==3||!cur->ok[j]||!old->ok[j])continue;
  float *p=cur->p[j],*q=old->p[j];
  float x=p[0]-to->pos.x,z=p[2]-to->pos.z;
  float dx=p[0]-q[0],dz=p[2]-q[2],dy=q[1]-p[1];
  float speed=dx*dx+dz*dz,approach=-x*dx-z*dz;
  float t=approach/(speed+.01f);t=t<0?0:t>1.65f?1.65f:t;
  float bx=x+dx*t,bz=z+dz*t;
  float score=bx*bx+bz*bz+.08f*(x*x+z*z)+(approach<=0?6.f:0);
  if(score>=best)continue;
  best=score;limb=j;offset=bx*cs-bz*sn;across=dx*cs-dz*sn;
  height=(to->pos.y-p[1]+dy*t)/unit;rise=dy/unit;closing=approach;
 }
 if(limb<0)return;
 int kind=0;
 /* The attack family describes the windup. New trajectories use the
    projected point and direction, not a character or costume id. */
 if(key==75)kind=1;
 else if(key==72)kind=2;
 else if(key==17||key==18||key==90)kind=5;
 else if(key==23||key==33||key==3||key==4||key==5||key==11||key==12){
  if(best<70.f&&closing>0){
   if(limb>=4&&height<.39f&&rise<.08f)kind=1;
   else if(rise>.13f&&height<1.35f)kind=2;
   else if(height>.89f&&rise>-.22f)kind=4;
   else kind=3;
  }
 }else if(key<3&&limb<2&&best<38.f&&closing>0&&height>.87f&&
           __builtin_fabsf(across)>1.9f&&rise>-.15f)kind=4;
 /* Keep moving under the return hook even while the fist chambers. */
 unsigned elapsed=now-path->avoidStart;
 if(key==3&&path->avoidKind==4&&elapsed>=5&&elapsed<=9&&!kind)kind=4;
 if(!kind&&(key==33||key==23))kind=3;
 if(!kind)return;
 if((path->avoidKind==1&&elapsed<16)||(path->avoidKind==7&&elapsed<26)||(path->avoidKind==8&&elapsed<12&&key!=75))return;
 if(path->avoidKind==5&&key==18&&now-path->avoidStart<26)return;
 if(path->avoidKind==4&&kind==4&&elapsed>=5&&elapsed<=10){
  path->avoidKind=6;path->avoidStart=now;
  return;
 }
 if(path->avoidKind&&now-path->avoidStart<9){
  if(key==18||kind==path->avoidKind||path->avoidKind==1)return;
 }
 path->avoidKind=kind;path->avoidStart=now;
 path->avoidSide=(__builtin_fabsf(offset)>.48f?offset:across)>0?-1:1;
 if(kind==1&&cur->ok[limb]){
  float *p=cur->p[limb],*q=old->p[limb];
  float origin=(p[0]-to->pos.x)*cs-(p[2]-to->pos.z)*sn-.6f*((p[0]-q[0])*cs-(p[2]-q[2])*sn);
  if(__builtin_fabsf(origin)>.35f)path->avoidSide=origin>0?-1:1;
 }
 /* When a high guard hand is retracting, slip into the space it
    leaves. The other fist is the one about to cross the midline. */
 if(key==23&&limb<2&&closing<0&&height>1.04f&&kind==3)
  path->avoidSide=offset>0?1:-1;
 if(getenv("BT3_UI17"))fprintf((__acrt_iob_func(2)),"path46 t%d p%d key%d limb%d h%d rise%d side%d kind%d\n",now,i,key,limb,(int)(100*height),(int)(100*rise),path->avoidSide,kind);
}
/* The floating guard pivots from the ankles. The hip trails the turn,
   and the eyes stay on the attacker. Sample once per combat step. */
float UiTall47(int i){return air21[i].longArm47;}
int UiBeat50(int i){return Gesture24(i)?(int)((unsigned)BtlChar_FrameMod(0x7fffffff)-air21[i].dip):0;}
float UiStance50(int i){return air21[i].stance50;}
float UiStride49(int i){return air21[i].stride49;}
float UiStaff48(int i){return air21[i].staff48;}
float UiLine47(int i){return air21[i].hazard47;}
float UiPressure47(int i){return air21[i].press47;}
float UiTurn47(int i){return air21[i].turn47;}
float UiFollow47(int i){return air21[i].lag47;}
float UiLevel47(int i){return air21[i].level47;}
static float arm47(int a){
 Sample17 *s=now17+a;
 if(!s->ok[0]||!s->ok[2])return 0;
 float d=0;
 for(int j=0;j<3;j++){float v=s->p[0][j]-s->p[2][j];d+=v*v;}
 return Port_sqrtf(d);
}
static void pressure47(int i,int role,int cue,int age,float dist,float closeGuard){
 Air21 *g=air21+i;
 int key=cue&255,src=(cue>>8)-1;
 float weight=0,side=0,level=0,clear=0;
 if(cue&&age<=13){
  Sample17 *a=now17+src;
  int arm=key==2||key==1?1:0;
  float length=arm47(src);
  int tall=length>4.f;
  if(!age){
   g->longArm47=(length-3.05f)*.62f;
   g->longArm47=g->longArm47<0?0:g->longArm47>1?1:g->longArm47;
   g->level47=0;
   if(a->ok[8]){
    BtlActJPose*to=BtlChar_GetPos(BtlChar_Get(i));
    if(to)g->level47=(to->pos.y-a->p[8][1])/20.f;
   }
  }
  level=g->level47;
  if(role==178){
   /* Tall strikers need more backward clearance. Small ones reach
      the skirt below the belt, so clear their line with the shins. */
   static const float entry[]={.24f,.56f,.83f,1,1,.98f,.93f,.83f,.71f,.53f,.34f,.18f,.08f,.02f};
   float v=entry[age];
   if(!tall&&age<2)v=age?.91f:.72f;
   if(key==17||key==18||key==90)v=age<3?v:age<10?1.f:v;
   if(key==75)v=0;
   weight=v*(tall?1.f:level<.70f?.84f:.90f);
   side=weight*(arm?1.f:-1.f);
  }else if(key==0||key==1||key==23||key==33){
   float near=dist<115.f?1.f:dist<145.f?(145.f-dist)/30.f:0;
   static const float pull[]={.84f,.96f,1,.99f,.92f,.75f,.50f,.28f,.12f,.04f,0,0,0,0};
   if(role==212&&age&&key==0&&dist>115.f&&dist<145.f){
    float extended=(145.f-dist)/21.f;
    near=extended<1.f?extended:1.f;
   }
   weight=near*pull[age];
  }
 }
 /* During recovery, watch the limb closest to the original guard.
    Base the release on the striker, never on the displaced defender. */
 if(cue&&age<=(key==90||(role==83&&key==11)?31:23)){
  BtlActJPose *p=BtlChar_GetPos(BtlChar_Get(i));
  Sample17 *a=now17+src,*b=prev17+src;
  if(p&&b->obj==a->obj&&b->tick+1==a->tick){
   for(int j=0;j<8;j++){
    if(!a->ok[j]||!b->ok[j])continue;
    float *l=a->p[j],*m=b->p[j];
    float y=p->pos.y-l[1];
    if(y<3||y>22)continue;
    float x=l[0]-p->pos.x,z=l[2]-p->pos.z;
    float dx=l[0]-m[0],dz=l[2]-m[2];
    float k=-(x*dx+z*dz)/(.1f+dx*dx+dz*dz);
    k=k<0?0:k>1.12f?1.12f:k;
    x+=k*dx;z+=k*dz;
    float radius=role==83&&(key==90||key==75||key==11)&&age>8?8.65f:6.6f;
    float risk=(radius-Port_sqrtf(x*x+z*z))*.31f;
    if(risk>clear)clear=risk>1.f?1.f:risk;
   }
  }
  if(role==178){
   float reserve=.81f*clear;
   if((key==17&&age<=19)||(key==18&&age<5)){
    if(age>=2||key==18)reserve=.96f;
    if(closeGuard<.95f)closeGuard=.95f;
   }
   if(key==75){
    /* Carry the hem through the returning elbow without a second nod. */
    static const float trim[]={.05f,.13f,.20f,.235f,.24f,.23f,.20f,.14f,.08f,.03f};
    reserve=age>=9&&age<19?trim[age-9]*g->longArm47:0;
   }
   if(weight<reserve)weight=reserve;
  }
 }
 /* Keep the front knee clear at point-blank range while the
    opponent is still in neutral. This changes posture only. */
 if(role==178){
  g->staff48+=(closeGuard>g->staff48?.43f:.18f)*(closeGuard-g->staff48);
  if(g->staff48<.003f)g->staff48=0;
 }
 /* The upright stance is nearly extended. Soften both knees before
    the incoming hand reaches the guard. The pose does not trigger a dodge. */
 if(role==212){
  if(!cue&&clear<.24f*closeGuard)clear=.24f*closeGuard;
  if(cue&&!age&&key==0&&g->press47<.22f){
   weight*=.61f;
   clear*=.68f;
  }
 }
 if(cue&&role==83&&key==23&&age>13&&clear<closeGuard)
  clear+=.44f*(closeGuard-clear);
 if(!cue&&role==83&&closeGuard>0&&g->hazard47<closeGuard)
  clear=g->hazard47+.50f*(closeGuard-g->hazard47);
 else if(!cue&&role==83&&clear<closeGuard)clear=closeGuard;
 g->hazard47+=(clear>g->hazard47?.72f:.28f)*(clear-g->hazard47);
 if(g->hazard47<.009f)g->hazard47=0;
 float rate=weight>g->press47?(role==178?.82f:1.f):.30f;
 g->press47+=rate*(weight-g->press47);
 /* Evaluate lateral origin in the defender's frame, before a hook
    crosses the center line. Ignore receding limbs, toes on the floor
    and estimates from a different actor. Latch the best approach. */
 if(cue && age<4){
  Sample17 *s=now17+src,*old=prev17+src;
  BtlActJPose *p=BtlChar_GetPos(BtlChar_Get(i));
  if(!age){g->speed50=0;g->pick50=-1;}
  if(p&&s->obj==old->obj&&old->tick+1==s->tick){
   float sn=Mathf_Sin(p->rot.y),cs=Mathf_Cos(p->rot.y);
   for(int j=0;j<=5;j++){
    if(j==2||j==3||!s->ok[j]||!old->ok[j])continue;
    float *b=s->p[j],*a=old->p[j];
    float x=b[0]-p->pos.x,z=b[2]-p->pos.z,dx=b[0]-a[0],dz=b[2]-a[2];
    float lateral=x*cs-z*sn,across=dx*cs-dz*sn,close=-dx*sn-dz*cs;
    float depth=x*sn+z*cs,height=p->pos.y-b[1];
    if(depth<-.5f||height<2.3f||height>30.f)continue;
    if(j>=4 && height<5.f && depth>6.f && close<5.f)continue;
    if(close<.24f && !(j<2 && close>0 && depth<5.f && __builtin_fabsf(across)>2.f))continue;
    float offset=lateral-.44f*across;
    if(__builtin_fabsf(offset)<.48f)continue;
    float score=close+.16f*__builtin_fabsf(across)-.09f*depth;
    if(score<.04f||score<=g->speed50*1.55f)continue;
    g->pick50=j;g->speed50=score;g->lane50=offset;
   }
  }
 }
 float desired50=g->lane50>0?1.f:g->lane50<0?-1.f:role==212?-1.f:1.f;
 if(g->stride49<.05f||(!age&&g->stride49<.2f))g->stance50=desired50;
 else{
  float change=desired50-g->stance50;
  g->stance50+=change>.31f?.31f:change<-.31f?-.31f:change;
 }
 /* Advance once per battle tick. Let the hips follow a change of side
    only once, independent of how many cameras draw this fighter. */
 int ground49=cue&&age<(role==178&&key==17?17:9)&&key!=75&&(role==178||key==0||key==1||key==23||key==33||key==2||key==3||key==4||key==5);
 float drive49=ground49?(role==178?.155f:.185f):-.124f;
 g->stride49+=drive49;
 if(g->stride49>1)g->stride49=1;
 if(g->stride49<0)g->stride49=0;
 g->lag47+=.40f*(g->turn47-g->lag47);
 g->turn47+=.42f*(side-g->turn47);
 if(g->press47<.005f)g->press47=0;
}
static void prepare17(int i,BtlActJChr*c,int role){
 extern int Port_IsEnemy(int,int);
 int lowArm33=0; int cue=0,window=10,longSweep=0; float turn=0;
 float closeGuard=0,pivot=0,waist=0,high=0,jab=0,sweep=0,best=484;
 BtlActJGauge*g=BtlMember_GetActiveGauge(c);
 Sample17*d=&now17[i];
 if(clip31[i]&&++age31[i]>=(clip31[i]==5?17:11))clip31[i]=age31[i]=0;
 if(!g||g->health<=0||uiPending[i]||travel17[i].n||BtlChar_TestFlag(c,0xBE)||
   (role!=178?ct_read(g,12)<=0:uiState[i].chain>=WHIS_LIMIT17&&(unsigned)BtlChar_FrameMod(0x7fffffff)-uiState[i].last<WHIS_OPEN17&&!uiAge[i])){
  air21[i].lane50=air21[i].stance50=air21[i].stride49=air21[i].staff48=air21[i].hazard47=air21[i].press47=air21[i].lag47=air21[i].turn47=0;air21[i].avoidKind=0;retreat33[i]=0;clip31[i]=age31[i]=0;longSweep17[i]=0;if(!travel17[i].n||!g||g->health<=0||uiPending[i])air21[i]=(Air21){0};reset18(i);reachLeg17[i]=0;cue17[i]=hold17[i]=0;waist17[i]=high17[i]=brace17[i]=sweep17[i]=0;return;
 }
 for(int a=0;a<BtlChar_GetCount()&&a<12;a++){
  BtlActJChr*src=BtlChar_Get(a);
  if(a==i||!src||!Port_IsEnemy(i,a))continue;
  int key=BtlAtk_GetId(src),act=BtlAct_GetCurrent(src);
  if((role==83||role==212)&&(key<0||key==23||key==33)&&(act==11||act==14||act==75)&&BtlAct_GetCurrent(c)==11){
   BtlActJPose *p=BtlChar_GetPos(c),*q=BtlChar_GetPos(src);
   if(p&&q){
    float x=q->pos.x-p->pos.x,z=q->pos.z-p->pos.z,y=q->pos.y-p->pos.y;
    float gap=Port_sqrtf(x*x+y*y+z*z);
    float proximity=(12.5f-gap)*.48f;
    if(proximity>closeGuard&&x*Mathf_Sin(p->rot.y)+z*Mathf_Cos(p->rot.y)>.82f*gap)
     closeGuard=proximity>.86f?.86f:proximity;
   }
  }
  /* Test the neutral grip line against the incoming arm, even before
     the hit flag goes live. Never chase the displaced hand itself. */
  if(role==178&&BtlAct_GetCurrent(c)==11){
   BtlActJPose *p=BtlChar_GetPos(c);
   Sample17 *s=now17+a;
   if(p){
    float sn=Mathf_Sin(p->rot.y),cs=Mathf_Cos(p->rot.y);
    for(int j=0;j<8;j++)if(s->ok[j]){
     float x=s->p[j][0]-p->pos.x,z=s->p[j][2]-p->pos.z,h=p->pos.y-s->p[j][1];
     float u=x*cs-z*sn-4.3f,v=x*sn+z*cs-4.4f;
     float w=(7.2f-Port_sqrtf(u*u+v*v))*.27f;
     if(h>2&&h<26&&w>closeGuard)closeGuard=w>1?1:w;
    }
   }
  }
  /* Palm wave winds up with 46 already set. Only anticipate on its release. */
  static unsigned palmStart[12][12],palmPrev[12][12];
  int palm=key==46&&burst17(src,key);
  unsigned now=BtlChar_FrameMod(0x7fffffff);
  if(palm){
   if(!now||now-palmPrev[i][a]>1)palmStart[i][a]=now;
   palmPrev[i][a]=now;
  }
  if((palm?now-palmStart[i][a]==8:key==127&&burst17(src,key))&&!BtlChar_IsFrozen(c)){
   BtlActJPose*f=BtlChar_GetPos(src),*p=BtlChar_GetPos(c);
   if(f&&p){
    float dx=p->pos.x-f->pos.x,dz=p->pos.z-f->pos.z,dy=p->pos.y-f->pos.y;
    float front=dx*Mathf_Sin(f->rot.y)+dz*Mathf_Cos(f->rot.y);
    if(front>0&&front*front>.81f*(dx*dx+dz*dz)&&dx*dx+dz*dz+dy*dy<(palm?169:324))
     UiVector17(i,a,0,key,dx,dz);
   }
   continue;
  }
  int pic= !Port_IsBeta25()&&BtlMember_GetActive(src)&&BtlMember_GetActive(src)->chara==22;
  if(!(((act==94&&key==72)||(act==96&&key==11))||(act==68&&key>=0&&key<=5)||(act==75&&(key==23||key==33))||(act==99&&(key==17||key==18))||(act==96&&key==12)||(act==95&&key==75)||(act==101&&key==90)))continue;
  BtlActJPose*from=BtlChar_GetPos(src),*to=BtlChar_GetPos(c);
  if(!from||!to)continue;
  float x=from->pos.x-to->pos.x,z=from->pos.z-to->pos.z,y=from->pos.y-to->pos.y;
  float dist=x*x+z*z+y*y;
  float reach47=arm47(a)*3.9f;
  if(reach47<15.f)reach47=15.f;
  if(dist>best||dist>reach47*reach47||x*Mathf_Sin(from->rot.y)+z*Mathf_Cos(from->rot.y)>-.55f*Port_sqrtf(dist))continue;
  /* During Whis recovery finish only the last gesture. Do not start
     another and then snap back at impact. */
  if(role==178&&uiState[i].chain>=WHIS_LIMIT17&&(unsigned)BtlChar_FrameMod(0x7fffffff)-uiState[i].last<WHIS_OPEN17&&cue17[i]!=(a+1)*256+key)continue;
  best=dist;
  cue=(a+1)*256+key;
  longSweep=pic&&key==75;
  window=longSweep?14:key==11?17:key==72?12:key==17?14:key==75?9:key==23?11:10;
  pivot=jab=sweep=high=waist=0;
  turn=0;
  if(role!=178 && ((act==68 && key<=3)||(act==75&&key==23))){
   if(cue17[i]!=cue){
    Sample17*att=&now17[a];
    hand18[i]=key==0||key==3?1.f:-1.f;
    if(att->ok[0]&&att->ok[1]){
     float reach=(att->p[0][0]-att->p[1][0])*x+(att->p[0][2]-att->p[1][2])*z;
     if(__builtin_fabsf(reach)>2)hand18[i]=reach<0?1.f:-1.f;
    }
   }
   turn=hand18[i];
  }
  if(key==75&&d->ok[4]&&d->ok[5]){
   if(sweep17[i]<.05f)nearFoot17[i]=x*(d->p[5][0]-d->p[4][0])+z*(d->p[5][2]-d->p[4][2])>0;
   sweep=1;
  }else{
   /* Long reach threatens the hip even with the neck clear. */
   Sample17*att=&now17[a];
   int hand=turn<0?1:0;
   lowArm33=att->ok[hand]&&d->ok[8]&&att->p[hand][1]>d->p[8][1]+2.f;
   float reach=0;
   if(att->ok[0]&&att->ok[2])for(int j=0;j<3;j++){
    float v=att->p[0][j]-att->p[2][j];reach+=v*v;
   }
   if(pic&&act==96&&key==11)waist=1;
   if(act==68&&key==4){waist=1;if(reach>6.4f)pivot=1;}
   if(role==178){if(act==68&&key==3&&reach>6.4f)high=1;}
   else if(high17[i]<.32f&&headLane25(i,a,to))high=1;
   jab=key>=4||reach>6.4f?1.f:(key&1)?1.f:(role==212?.52f:.91f);
  }
 }
 /* Attack ids linger through recovery. Let the body return once the
    striking limb has passed, even before the engine clears the id. */
 if(cue17[i]!=cue){cue17[i]=cue;hold17[i]=0;}
 if(cue&&(role==83||role==212)&&hold17[i]<2){
  int k=cue&255;
  if(!hold17[i]||!air21[i].avoidKind||(unsigned)BtlChar_FrameMod(0x7fffffff)-air21[i].avoidStart>10)
   anticipate46(i,(cue>>8)-1,k,BtlChar_GetPos(c),role);
 }
 if(cue&&(role==83||role==212)&&hold17[i]<7)
  kick51(i,(cue>>8)-1,cue&255,BtlChar_GetPos(c),role,hold17[i]);
 pressure47(i,role,cue,hold17[i],best,closeGuard);
 if(hold17[i]<32)hold17[i]++;
 if((role==83||role==212)&&UiPath46(i)){
  high=waist=pivot=jab=0;
  high17[i]=waist17[i]=brace17[i]=0;
 }
 if(role==83||role==212){
  if(sweep||waist||UiPath46(i))clip31[i]=age31[i]=0;
  else if((high&&clip31[i]!=5)||(jab&&hold17[i]==1&&(!clip31[i]||age31[i]>=5))){
   int key=cue&255;
   oldClip32[i]=clip31[i]*32+age31[i];
   clip31[i]=high?5:key==1||key==23?3:key==2?1:lowArm33?2:turn<0?4:2;
   age31[i]=0;
   if(getenv("BT3_UI17"))fprintf((__acrt_iob_func(2)),"psa31 t%d p%d clip%d key%d\n",BtlChar_FrameMod(0x7fffffff),i,clip31[i],key);
  }
 }
 /* Stay out of reach during the second extension of a chained punch. */
 float withdraw33=(cue&&((cue&255)==23)&&hold17[i]>=9&&hold17[i]<=16&&role==83)?1.f:0.f;
 retreat33[i]+=(withdraw33?.43f:.30f)*(withdraw33-retreat33[i]);
 if(retreat33[i]<.01f)retreat33[i]=0;
 if(hold17[i]>window)jab=sweep=waist=high=0;
 longSweep17[i]+=((longSweep&&sweep?1.f:0.f)-longSweep17[i])*.43f;
 reachLeg17[i]+=(pivot?.52f:.34f)*(pivot-reachLeg17[i]);
 waist17[i]+=(waist?.65f:.42f)*(waist-waist17[i]);
 if(role==178)high17[i]+=(high?.64f:.36f)*(high-high17[i]);
 else{
  static unsigned last[12];
  unsigned t=BtlChar_FrameMod(0x7fffffff);
  if(high){
   last[i]=t;
   if(getenv("BT3_UI17"))fprintf((__acrt_iob_func(2)),"duck25 t%d p%d\n",t,i);
  }
  if(!high17[i]&&!high)last[i]=~0u;
  /* Lead with the shoulder, pass through the low point, then unwind. */
  unsigned age=t-last[i];
  if(!high17[i])arc30[i]=delay30[i]=0;
  if(!high&&!high17[i])age=100;
  float depth=age<7?1.f:age==7?.86f:age==8?.60f:age==9?.30f:0.f;
  float pass=age<2?-.75f:age<7?-.75f+.35f*(age-1):age<10?1.f:0.f;
  if(waist||sweep)depth=pass=0;
  arc30[i]+=.52f*(pass-arc30[i]);
  delay30[i]+=.32f*(arc30[i]-delay30[i]);
  high17[i]+=(depth>high17[i]?.47f:waist||sweep?.75f:.46f)*(depth-high17[i]);
  if(high17[i]<.01f)high17[i]=0;
 }
 if(role==83||role==212){
  Air21 *q=&air21[i];
  if(q->avoidKind==1&&(unsigned)BtlChar_FrameMod(0x7fffffff)-q->avoidStart<19){
   sweep=0;sweep17[i]=0;longSweep17[i]=0;
  }
 }
 /* Unwind before the next strike, carry the remaining velocity across the combo. */
 float goal=turn*(hold17[i]<=4?1.f:hold17[i]==5?.8f:hold17[i]==6?.47f:hold17[i]==7?.2f:0.f);
 velocity18[i]=.39f*velocity18[i]+.29f*(goal-roll18[i]);
 roll18[i]+=velocity18[i];
 trail18[i]+=.42f*(roll18[i]-trail18[i]);
 if(!goal&&__builtin_fabsf(roll18[i])+__builtin_fabsf(velocity18[i])+__builtin_fabsf(trail18[i])<.003f)reset18(i);
 if(role!=178&&jab&&hold17[i]>5&&!waist&&!sweep){
  float release=(hold17[i]-5)*.16f;
  jab*=release<.84f?1-release:.16f;
 }
 brace17[i]+=(jab?.60f:.32f)*(jab-brace17[i]);
 /* Ease into a sweep over three simulation ticks, recover over five. */
 float phase=sweep17[i]+(sweep?.34f:-.2f);
 sweep17[i]=phase<0?0:phase>1?1:phase;
}
static unsigned char signPaid[12];
void UiTick17(int i){
 BtlActJChr*c=BtlChar_Get(i);
 if(!c){uiModel17[i]=0;UiClear17(i);return;}
 BtlActJMember*m=BtlMember_GetActive(c);
 if(!m){uiModel17[i]=0;UiClear17(i);return;}
 int id=m->chara;
 if(!BtlChar_FrameMod(0x7fffffff)||uiForm[i]!=id){
  pass52[i].dir=0;wave56[i].owner=0;
  retreat33[i]=0;clip31[i]=age31[i]=0;longSweep17[i]=0;air21[i]=(Air21){0};reset18(i);reachLeg17[i]=0;cue17[i]=hold17[i]=0;waist17[i]=high17[i]=brace17[i]=sweep17[i]=0;lane17[i]=(Lane17){0};lift17[i]=0;meleeTick17[i]=~0u;travel17[i].n=0;style17[i]=0;__builtin_memset(cycle17[i],0,sizeof cycle17[i]);neck17[i]=back17[i]=duck17[i]=0;
  calm17[i]=bend17[i]=hips17[i]=lag17[i]=0;uiAge[i]=0;uiPause[i]=0;signPaid[i]=0;uiForm[i]=id;uiState[i]=(UiState){0};uiPending[i]=uiDir[i]=0;
  __builtin_memset(uiTrack[i],0,sizeof uiTrack[i]);
  if(BtlChar_FrameMod(0x7fffffff))uiLog17(i,-1,-1,0,0,0);
 }
 sample17(i,c);
 if(uiPending[i])UiClear17(i);
 if(uiAge[i]>0)--uiAge[i];
 if(BtlChar_FrameMod(0x7fffffff)>0&&BtlChar_FrameMod(10)==0)uiLog17(i,-1,-2,0,0,0);
 int role=uiSlot17(id);
 extern void *BtlChar_GetObj(BtlActJChr*);
 uiModel17[i]=0;
 if(role>=0 && !Port_NetActive() && !BattleReplay_IsActive() && BtlSeq_GetState()==3){
  uiModel17[i]=BtlChar_GetObj(c);advance17(i);move52(i);prepare17(i,c,role);
  uiFlow17(i);
 }else{pass52[i].dir=0;wave56[i].owner=0;calm17[i]=bend17[i]=hips17[i]=lag17[i]=0;}
 if(role!=83&&role!=212)return;
 if(Port_NetActive()||BattleReplay_IsActive())return;
 BtlActJGauge*g=BtlMember_GetActiveGauge(c);
 if(!g||g->health<=0)return;
 if(BtlAct_GetCurrent(c)>=0xEC&&BtlAct_GetCurrent(c)<=0xF2)return;
 /* A full-cost Sign special can leave zero Ki until manual charging.
    Track that payment per actor until Ki returns. No refund or dodge
    at zero, and never cancel an exhaustion event from a real dodge. */
 if(id!=422 || ct_read(g,12)!=0 || uiPending[i] || BtlChar_TestFlag(c,0xBE) || BtlSeq_GetState()!=3)
  signPaid[i]=0;
 if(!BtlChar_TestFlag(c,0xBE)&&ct_read(g,12)<=0&&BtlSeq_GetState()==3){
  if(id==422 && !uiPending[i] && !signPaid[i] && ct_read(g,12)==0){
   int action=BtlAct_GetCurrent(c);
   for(int slot=2;slot<=4;slot++){
    if(action==BtlAct_GetTechniqueAction(c,slot) &&
       BtlSuper_GetKiCost(c,slot)==ct_read(g,16)){
     signPaid[i]=1;
     break;
    }
   }
  }
  if(!signPaid[i])uiPending[i]=1;
 }
 if(!uiPending[i]||!BtlChar_IsFree(c)||BtlChar_IsFrozen(c)||ChrCam_IsCutActive(c)||Port_ClashActorBusy(i))return;
 extern int Port_FormPresentationOwner(void);
 if(Port_FormPresentationOwner()>=0)return;
 uiPending[i]=0;
 for(int j=0;j<4;j++){
  int dest=Port_Beta8FormSlotTargetForCostume(id,m->costume,j,BtlParam_GetSlotId(c,j));
  uiLog17(i,-1,4,j,dest,0);
  if(dest==(Port_IsBeta25()?3:418)){
   sExhaustionPendingSlot[i]=j+1;
   sExhaustionPendingChara[i]=id;
   if(tryCollapse17(c,i,id,j,1))return;
   sExhaustionPendingSlot[i]=0;sExhaustionPendingChara[i]=-1;
   sExhaustionPendingRefusals[i]=0;
  }
 }
 BtlChar_SetHeldFlag(c,0xBE);BtlAct_Request(c,0xEA);
}
int UiVector17(int i,int a,int type,int key,float vx,float vz){
 if(tsCast&&a==tsOwner&&i!=a&&(unsigned)i<4&&type>0&&type<=2&&key>=2&&key<=4&&Port_IsEnemy(a,i))TimeSpecialEnd(i);
 if(i<0||i>=12||a<0||a>=12||a==i||Port_NetActive()||BattleReplay_IsActive()||Port_ClashActorBusy(i)||Port_ClashActorBusy(a))return 0;
 BtlActJChr*c=BtlChar_Get(i);
 if(!c||!BtlMember_GetActive(c))return 0;
 int id=BtlMember_GetActive(c)->chara;
 if(id==601 && type==2 && !wide56(i,a,key))return 0;
 int slot=uiSlot17(id);
 BtlActJGauge*g=BtlMember_GetActiveGauge(c);
 if(!g||g->health<=0)return 0;
 unsigned frame=BtlChar_FrameMod(0x7fffffff);
 int burst=type==0&&a<BtlChar_GetCount()&&burst17(BtlChar_Get(a),key);
 if(burst&&key!=46)key=126;
 UiTrack*t=&uiTrack[i][a][type];
 if(t->key!=key||frame-t->tick>(burst?24:type==2&&key>=2?18:type==0&&key==17?3:2))t->ticket=(UiTicket){0};
 t->tick=frame;t->key=key;
 int beam=(slot==83||slot==212)&&type==2&&key>=2&&key<=4&&area17(a,key)==0;
 if((type==0||beam)&&(slot==83||slot==212)&&uiForm[i]==id&&uiAge[i]>0&&
    (meleeTick17[i]==frame||lane17[i].until==frame+36)&&!t->ticket.resolved&&
    (beam||lane17[i].until==frame+36)){
  if(beam&&lane17[i].until!=frame+36){
   style17[i]=SIDE17;start17(i,key,vx,vz);
  }
  t->ticket=(UiTicket){1,1};t->zone=0;
  uiLog17(i,a,type,key,COVERED,0);return 1;
 }
 /* One body movement covers simultaneous melee from several attackers. */
 if(type==0&&(slot==83||slot==212)&&uiForm[i]==id&&meleeTick17[i]==frame&&uiAge[i]==12){
  t->ticket=(UiTicket){1,1};t->zone=0;
  uiLog17(i,a,type,key,COVERED,0);return 1;
 }
 int *ki=(int*)((unsigned char*)g+12);
 UiResult r=ui_contact(&uiState[i],&t->ticket,frame,slot,uiPending[i]||BtlChar_TestFlag(c,0xBE)?0:*ki,type==2&&key>=2,0,0);
 if(r.move==COVERED&&t->zone&&frame-t->zoneStart>=5){
  if((slot==83||slot==212)&&*ki>0&&!uiPending[i]){
   /* Escape the secondary wave as part of the same paid technique. */
   if(t->zone==1&&!travel17[i].n){
    t->zone=2;style17[i]=SIDE17;
    uiDir[i]^=1;side17[i]=0;
    start17(i,2,vx,vz);
    uiAge[i]=12;uiFlow17(i);
   }
   uiLog17(i,a,type,key,COVERED,0);return 1;
  }
  t->ticket.avoided=0;
  UiClear17(i);
  uiLog17(i,a,type,key,HIT,0);return 0;
 }
 if(r.move==COVERED){uiLog17(i,a,type,key,r.move,0);return 1;}
 if(r.move){
  wave56[i].owner=0;
  t->zone=type==2&&key>=2&&area17(a,key)==3;
  t->zoneStart=frame;
  if(type==0)meleeTick17[i]=frame;
  if(type!=2||key>=2)air21[i].lowSide=0;
  if(type!=0||burst||key==85||key==86||key==181)air21[i].avoidKind=0;
  *ki-=r.cost;
  if(r.cost)uiPause[i]=frame+60;
  if(r.fatigue)uiPending[i]=1;
  uiDir[i]^=1;side17[i]=0;
  strikeX17[i]=strikeZ17[i]=0;
  if(a<BtlChar_GetCount()){
   BtlActJChr*src=BtlChar_Get(a);
   if(src){
    BtlActJPose*from=BtlChar_GetPos(src),*here=BtlChar_GetPos(c);
    strikeX17[i]=from->pos.x-here->pos.x;
    strikeZ17[i]=from->pos.z-here->pos.z;
   }
  }
  int shape=type==0&&key!=85&&key!=86&&key!=181?contact17(i,a):0;
  style17[i]=shape?shape:choose17(i,type,key);
  if(type==2&&key<2){
   start17(i,-1,vx,vz);
   Air21*air=air21+i;
   if((slot==83||slot==212)&&air->stamp==frame&&travel17[i].n&& !uiPending[i]){
    BtlActJPose*p=BtlChar_GetPos(c);
    float height=p->pos.y-air->y;
    float dir=travel17[i].x*Mathf_Cos(p->rot.y)-travel17[i].z*Mathf_Sin(p->rot.y);
    if(!Phase21(i)&&(!air->dir||frame-air->start>27)){
     int follow=air->last&&frame-air->last<=14;
     int rising=air->vy<-.8f;
     int pose=0;
     if(height>=13.f||rising)pose=3;
     else if(!follow&&height>5.f)pose=height>=11.f?1:2;
     else if(follow&&dir*air->prev>0&&frame-air->start>15)
      pose=height>10.5f?3:height>7.f?2:0;
     style17[i]=SIDE17;
     /* A second shot along the same line calls for a low pass under
        the return, reserving the full roll for an actual crossover. */
     int cut50=follow&&dir*air->prev>0&&frame-air->dip>=5&&frame-air->dip<12&&height>6.f&&height<13.f;
     if(cut50)pose=4;
     if(pose==air->gesture&&frame-air->dip<13)pose=0;
     if(pose&&(!air->lowSide||frame-air->dip>=5)){
      air->gesture=pose;air->dip=frame;air->lowSide=(dir>0?1:-1)*(cut50?-1:1);
     }
     int reverse=dir*air->prev<0;
     int lowFollow=air->previousFlip&&height<11.6f&&air->vy>0.f;
     if((reverse||lowFollow)&&air->last&&frame-air->last<=14&&frame-air->start>24&&height<13.f&&height>0&&air->vy>=-.8f){
      /* MUI stands taller than Sign. Measure the crossing against the
         standing torso instead of applying the crouched guard cutoff. */
      float belt=slot==212?10.8f:9.f;
      int skim=slot==212&&height>=9.f&&height<10.25f&&air->vy<=.065f;
      air->flip=!air->previousFlip && !skim && (height<belt || air->vy>.20f);
      /* Low shot: roll. A descending cross shot gives room for a
         diagonal aerial. Flatter mid shots favour a scissor step. */
      air->style37=air->flip?1:height>=10.25f?0:air->vy>.065f?2:3;
      air->avoidKind=0;air->previousFlip=air->flip||air->style37==2;air->lowSide=0;air->start=frame;air->dir=dir>0?1:-1;
     }
    }
    air->prev=dir;air->last=frame;
    if(getenv("BT3_UI17"))fprintf((__acrt_iob_func(2)),"pose24 actor%d flip%d low%d gesture%d\n",i,air->flip,(int)(Low23(i)*100),Gesture24(i));
    if(getenv("BT3_UI17"))fprintf((__acrt_iob_func(2)),"air21 t%d h%d vy%d dir%d phase%d\n",frame,(int)(height*100),(int)(air->vy*100),(int)(dir*100),(int)(Phase21(i)*100));
   }
  }
  /* Physical strikes and grabs stay in place. */
  if(burst){style17[i]=SIDE17;start17(i,slot==178?ANGEL_BURST47:2,vx,vz);}
  if(type==1){
   style17[i]=SIDE17;
   if(slot==83||slot==212||slot==178)rush52(i,a);
  }else if(type==2||burst)pass52[i].dir=0;
  if(type==2&&key>=2){
   int kind=area17(a,key);
   if(getenv("BT3_UI17"))fprintf((__acrt_iob_func(2)),"kind17 t%d k%d range%d\n",frame,kind,(int)Port_sqrtf(strikeX17[i]*strikeX17[i]+strikeZ17[i]*strikeZ17[i]));
   style17[i]=SIDE17;
   if(kind==3)retreat17(i,a,key);else if(wide56(i,a,key))follow56(i,zones17[i],1);else start17(i,kind==4?5:key,vx,vz);
  }
  uiAge[i]=12;uiFlow17(i);
  if(getenv("BT3_UI17"))fprintf((__acrt_iob_func(2)),"variant17 frame%d actor%d key%d style%d\n",frame,i,key,style17[i]);
 }
 uiLog17(i,a,type,key,r.move,r.cost);
 return r.move!=0;
}



int Ui17(int i,int a,int type,int key){return UiVector17(i,a,type,key,0,0);}
int UiReady17(int i){
 return (unsigned)i<12&&uiModel17[i]&&(!travel17[i].n||meleeTick17[i]==BtlChar_FrameMod(0x7fffffff))&&uiSlot17(uiForm[i])>=0&&
 !uiPending[i]&&BtlMember_GetActive(BtlChar_Get(i))->chara==uiForm[i];
}


static float focusWeight17[12];
void UiDropFocus17(int i,int t,int release){
 if((unsigned)i>=12)return;
 float w=t<13?t/13.f:1.f;
 if(release>=2)w*=(10-release)/8.f;
 focusWeight17[i]=w*w*(3-2*w);
}
int UiGetFocus17(int id,float *o){
 extern int Port_IsEnemy(int,int);
 for(int i=0;i<12;i++)if(focusWeight17[i]>0 && i<BtlChar_GetCount()){
  BtlActJChr*c=BtlChar_Get(i);
  if(!c||BtlAct_GetCurrent(c)!=0xEE||Port_NetActive()||BattleReplay_IsActive())continue;
  BtlActJPose*g=BtlChar_GetPos(c);
  float best=900;
  int target=-1;
  if(!g)continue;
  for(int j=0;j<BtlChar_GetCount()&&j<12;j++){
   BtlActJChr*r=BtlChar_Get(j);
   if(!r||i==j||!Port_IsEnemy(i,j))continue;
   BtlActJPose*p=BtlChar_GetPos(r);
   if(!p)continue;
   float x=p->pos.x-g->pos.x,z=p->pos.z-g->pos.z,y=p->pos.y-g->pos.y,d=x*x+z*z+y*y;
   if(d<best && x*x+z*z>.1f){
    best=d;target=r->objId;
    o[1]=g->pos.x+.38f*x;o[2]=g->pos.y-10+.25f*y;o[3]=g->pos.z+.38f*z;o[4]=x;o[5]=z;
   }
  }
  if(target>=0&&(id==target||id==c->objId)){o[0]=focusWeight17[i];return 1;}
 }
 return 0;
}
/* Local PC SSJ Goku ultimate. Only replace the collapsed close camera. */
int FuryPose17(int id,float*o){
 if(Port_IsBeta25()||Port_NetActive()||BattleReplay_IsActive()||BtlSeq_GetState()!=3)return 0;
 for(int i=0;i<BtlChar_GetCount()&&i<12;i++){
  BtlActJChr*c=BtlChar_Get(i);
  if(!c||c->objId!=id||BtlAct_GetCurrent(c)!=0x108)continue;
  if(!BtlMember_GetActive(c)||BtlMember_GetActive(c)->chara!=2)return 0;
  BtlActJPose*p=BtlChar_GetPos(c);
  if(!p)return 0;
  o[0]=p->pos.x;o[1]=p->pos.y;o[2]=p->pos.z;o[3]=p->rot.y;
  o[4]=BtlChar_FrameMod(0x7fffffff);
  return 1;
 }
 return 0;
}





int UiAura52(int obj,int type){
 if(type!=0 || Port_NetActive() || BattleReplay_IsActive())return type;
 extern BtlActJChr *BtlChar_FindByObjId(int);
 BtlActJChr*c=BtlChar_FindByObjId(obj);
 BtlActJMember*m=c?BtlMember_GetActive(c):0;
 if(!m||uiSlot17(m->chara)!=212)return type;
 return BtlSeq_GetState()>=2?5:0;
}

# 1 "/src/src/battle/btl_act_j.c"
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
# 1 "/src/src/battle/btl_act_j.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/btl_act_j.c" 2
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
# 3 "/src/src/battle/btl_act_j.c" 2
# 17 "/src/src/battle/btl_act_j.c"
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
# 18 "/src/src/battle/btl_act_j.c" 2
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
# 19 "/src/src/battle/btl_act_j.c" 2






extern s32 BtlInput_GetFramesSincePress(BtlActJChr *chr, s32 n);
extern s32 BtlInput_GetNotHeldFrames(BtlActJChr *chr, s32 n);
extern int Port_FusionCostume(int source, int partner, int result);
extern int Port_Beta8FormSlotTargetForCostume(int,int,int,int);
extern int Port_Beta8TransformCostume(int,int,int);
extern int Port_Beta8FormTarget(int source, int target);
extern int Port_Beta8FormSlotTarget(int source, int slot, int target);
extern int Port_Beta8FusionResult(int source, int scost, int partner, int pcost, int result);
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
# 14 "port/include/mod_select.h"
typedef struct MsPick {int chara,costume,team,pad;int items[8];} MsPick;
int Port_RosterBrowse(int kind,MsPick *out,int count,int dp);
typedef struct MsView {
 int active,phase,mode,a,total,slot,cursor,costume,roster_count,stage,stage_count,error,pad,loading,form_cursor,form_count,preset;
 int disabled[302],formDisabled[7];
 int roster[302];
 int forms[7];
 MsPick pick[16];
 int human_team[4],result_team,player_count;
 int team_count;
} MsView;
typedef struct MsStageView {int active,music,cursor,count,bgmCursor,bgmCount,preview;int stages[192],songs[160];} MsStageView;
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
  if(s->pick[i].chara<0||s->pick[i].chara>=330||s->pick[i].costume<0||s->pick[i].costume>7||s->pick[i].team!=MS_Side(s,i)||s->pick[i].pad < -1||s->pick[i].pad>3)return 0;
  for(j=0;j<i;j++)if(s->pick[i].pad>=0&&s->pick[i].pad==s->pick[j].pad)return 0;
 }
 if(s->team_count>2&&seen!=((1u<<s->team_count)-1u))return 0;
 return 1;
}

static int MS_TournamentValid(const MsView *s){
 int i,j;if(!s||s->mode!=4||s->total<1||s->total>5||s->a!=s->total)return 0;
 for(i=0;i<s->total;i++){
  const MsPick*p=&s->pick[i];if(p->chara<0||p->chara>=330||p->costume<0||p->costume>7||p->team!=0||p->pad< -1||p->pad>3)return 0;
  for(j=0;j<i;j++)if(p->pad>=0&&s->pick[j].pad==p->pad)return 0;
 }return 1;
}
static int MS_Move(int cursor,int delta,int count){if(count<1)return 0;return (cursor+delta%count+count)%count;}
# 5 "port/include/mod_scenarios.h" 2


typedef struct ScRoute {int family,rank,player,achievement;const char *name[2],*brief[2];} ScRoute;
static const ScRoute scRoutes[18]={
 {0,0,-1,2,{"Protect the androids","Protege a los androides"},{"Cell hunts Androids 17 and 18 while you seek an opening. Three sides share one battlefield. Defeat Cell, even if he manages to become perfect.","Cell acecha a los androides 17 y 18 mientras buscas una oportunidad. Tres bandos comparten el campo de batalla. Derrota a Cell, aunque alcance la perfecci\303\263n."}},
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
 {5,3,21,17,{"Gohan's last stand","La \303\272ltima batalla de Gohan"},{"Goku and Vegeta have little strength left, but Gohan, Gotenks and Piccolo refuse to surrender. Lead them against Multiverse Buu and end his hunger for Saiyan power.","A Goku y Vegeta les quedan pocas fuerzas, pero Gohan, Gotenks y Piccoro no piensan rendirse. Gu\303\255alos contra Buu Multiverso y acaba con su hambre de poder Saiyan."}}
};
static const char *scFamilies[2][6]={{"Prevent Perfection","Android Assault","Stop Buu's Feast","Baby's Invasion","Seven Shadow Dragons","Multiverse Buu"},{"Impide la perfecci\303\263n","Asalto androide","Det\303\251n el fest\303\255n de Buu","La invasi\303\263n de Baby","Los siete dragones","Buu Multiverso"}};
static int SC_First(int family){int i;for(i=0;i<18;i++)if(scRoutes[i].family==family)return i;return 0;}
static int SC_DefaultStage(int route){static const int stages[6]={11,14,1,29,29,1};return route>=0&&route<18?stages[scRoutes[route].family]:-1;}
static int SC_Count(int family){int i,n=0;for(i=0;i<18;i++)if(scRoutes[i].family==family)n++;return n;}
static void SC_Add(MsView*v,int id,int costume,int team){MsPick*p=&v->pick[v->total++];MsPick empty={0};*p=empty;p->chara=id;p->costume=costume;p->team=team;p->pad=-1;}
static int SC_BuildDraft(MsView*v,int route,int variant,unsigned*weak){
 int i,slot,player;unsigned weakSlots=0;const ScRoute*r;if(route<0||route>=18||!v)return 0;r=&scRoutes[route];
 v->team_count=2;v->mode=1;v->phase=1;v->total=0;v->slot=0;v->error=0;player=r->player;
 if(route==16&&variant%2)player=122;
 if(route==14){static const int g[]={10,200,233};player=g[variant%3];}
 SC_Add(v,player,player==7?2:0,0);v->pick[0].pad=0;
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
# 246 "/src/src/battle/btl_act_j.c" 2


/* Juan: Frieza/Cell/Buu retain attained forms in combat. Saiyans keep manual return. */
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

s32 BtlAct_CanTransform(BtlActJChr *chr, u32 index, s32 needBlast, s32 needAllowed) {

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

    cost = BtlParam_GetSlotCost(chr, index);
if(Port_IrreversibleFormDrop(chr,chara))return 0;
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


        s32 costume = ({ __auto_type __r2l38 = (chara); __auto_type __r2l39 = (BtlMember_GetActive(chr)->costume); __auto_type __r2l40 = (BtlMember_GetActive(chr)->chara); Port_Beta8TransformCostume(__r2l40, __r2l39, __r2l38); });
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
    if(slot>=0){int result=BtlAct_QueueTransform(chr,slot);Port_CpuTacticsQueued(chr,slot,result);return result;}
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
                    ({ __auto_type __r2l41 = (BtlParam_GetSlotId(chr, n)); __auto_type __r2l42 = (n); __auto_type __r2l43 = (frame); Port_ThirdTransformTaken(__r2l43, __r2l42, __r2l41); });
                    return BtlAct_QueueTransform(chr, n);
                }
            }
        }
    }

    if (index < 0) {

        int slot=Port_CpuTransformSlot(chr);
        if(slot>=0){int result=BtlAct_QueueTransform(chr,slot);Port_CpuTacticsQueued(chr,slot,result);return result;}

        return 0;
    }
    if (BtlParam_CountSlots(chr) == 1 && def >= 0) {
        index = def;
    }
    if (({ __auto_type __r2l44 = (!BtlChar_TestFlag(chr, 0x10F)); __auto_type __r2l45 = (index); __auto_type __r2l46 = (chr); BtlAct_CanTransform(__r2l46, __r2l45, 1, __r2l44); })) {
        return BtlAct_QueueTransform(chr, index);
    }
    return 0;
}


s32 BtlAct_QueueTransform(BtlActJChr *chr, s32 index) {

    {extern int Port_FormPresentationOwner(void);int owner=Port_FormPresentationOwner();if(owner>=0&&owner!=chr->player)return 0;}

    s32 chara = BtlParam_GetSlotId(chr, index);
    s32 cost = BtlParam_GetSlotCost(chr, index);
    s32 seq = BtlParam_GetSlotA0(chr, index);
    s32 kind = BtlParam_GetSlotA4(chr, index);
    s32 unk24 = BtlParam_GetSlotA8(chr, index);
    s32 action;


    chara = ({ __auto_type __r2l47 = (chara); __auto_type __r2l48 = ((int)index); __auto_type __r2l49 = (BtlMember_GetActive(chr)->costume); __auto_type __r2l50 = (BtlMember_GetActive(chr)->chara); Port_Beta8FormSlotTargetForCostume(__r2l50, __r2l49, __r2l48, __r2l47); });


    if(Port_IrreversibleFormDrop(chr,chara))return 0;
    cost=eg_queue(chr,chara,cost);if(cost<0)return 0;

    chr->form.index = index;
    chr->form.chara = chara;

    chr->form.costume = ({ __auto_type __r2l51 = (chara); __auto_type __r2l52 = (BtlMember_GetActive(chr)->costume); __auto_type __r2l53 = (BtlMember_GetActive(chr)->chara); Port_Beta8TransformCostume(__r2l53, __r2l52, __r2l51); });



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






s32 BtlAct_CanFuse(BtlActJChr *chr, s32 index, s32 needBlast, s32 needAllowed, s32 *partner) {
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
    if (!BattleSide_IsCharaUsable(chr->player, chara)) {
        return 0;
    }
    if (needBlast && !BtlMember_HasBlast(chr, cost)) {
        return 0;
    }
    member = -1;
    i = 0;
    while (i < 4) {
        member = ({ __auto_type __r2l148 = (({ __auto_type __r2l54 = (i++); __auto_type __r2l55 = (index); __auto_type __r2l56 = (chr); BtlParam_GetUnkBA(__r2l56, __r2l55, __r2l54); })); __auto_type __r2l149 = (chr); BtlMember_FindPresentIndex(__r2l149, __r2l148); });
        if (member >= 0) {
            break;
        }
    }
    if (member < 0) {
        return 0;
    }

    {extern int Port_DanceCooldown(int),Port_FusionPartnerActor(int,int);
     if(BtlParam_GetUnkB1(chr,index)==1&&(Port_DanceCooldown(chr->player)||Port_DanceCooldown(Port_FusionPartnerActor(chr->player,member))))return 0;}

    if (BtlMember_GetGauge(chr, member)->unk30 != 0) {
        return 0;
    }
    if (BtlMember_GetGauge(chr, member)->health <= 0) {
        return 0;
    }

    {


        s32 res = BtlParam_GetUnkB4(chr, index);
        s32 rcost = ({ __auto_type __r2l57 = (res); __auto_type __r2l58 = (BtlMember_Get(chr, member)->chara); __auto_type __r2l59 = (BtlMember_GetActive(chr)->chara); Port_FusionCostume(__r2l59, __r2l58, __r2l57); });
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
    ({ __auto_type __r2l60 = (partner); __auto_type __r2l61 = (result); __auto_type __r2l62 = (obj); __auto_type __r2l63 = (loaded); __auto_type __r2l64 = (anim); __auto_type __r2l65 = (tick); __auto_type __r2l66 = (action); __auto_type __r2l67 = (p); __auto_type __r2l68 = (((void * __ptr64)(stage))); __auto_type __r2l69 = ("fusion-stage: %s player=%d action=%x frame=%d anim=%x loaded=%d object=%d result=%d partner=%d\n"); Port_FusionLog(__r2l69, __r2l68, __r2l67, __r2l66, __r2l65, __r2l64, __r2l63, __r2l62, __r2l61, __r2l60); });
}
void Port_FusionChangeLog(int player,int state,int kind,int id){
    ({ __auto_type __r2l70 = (id); __auto_type __r2l71 = (kind); __auto_type __r2l72 = (state); __auto_type __r2l73 = (player); __auto_type __r2l74 = ("fusion-change: player=%d state=%d kind=%d id=%d\n"); Port_FusionLog(__r2l74, __r2l73, __r2l72, __r2l71, __r2l70); });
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
# 617 "/src/src/battle/btl_act_j.c" 2


s32 BtlAct_CheckFusionInput(BtlActJChr *chr) {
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
            ({ __auto_type __r2l75 = (BtlInput_GetNotHeldFrames(chr, 15)); __auto_type __r2l76 = (BtlInput_GetFramesSincePress(chr, 13)); __auto_type __r2l77 = (BtlInput_IsHeld(chr, 0x00000080)); __auto_type __r2l78 = (BtlInput_IsHeld(chr, 0x00000010)); __auto_type __r2l79 = (BtlInput_IsHeld(chr, 0x00000040)); __auto_type __r2l80 = ("fusion: R3 held, dirs L=%d U=%d R=%d, gp13=%d nh15=%d, idx=-1\n"); Port_FusionLog(__r2l80, __r2l79, __r2l78, __r2l77, __r2l76, __r2l75); });
        }

        return 0;
    }

    {
        s32 chara = BtlParam_GetUnkB4(chr, index);
        s32 cost = BtlParam_GetCostAE(chr, index);
        s32 partner2 = -1;
        s32 can;

        can = ({ __auto_type __r2l81 = (&partner2); __auto_type __r2l82 = (!BtlChar_TestFlag(chr, 0x10F)); __auto_type __r2l83 = (index); __auto_type __r2l84 = (chr); BtlAct_CanFuse(__r2l84, __r2l83, 1, __r2l82, __r2l81); });

        ({ __auto_type __r2l85 = (BtlMember_CountAlive(chr)); __auto_type __r2l86 = (BtlMember_Get(chr, 4)->chara); __auto_type __r2l87 = (BtlMember_Get(chr, 3)->chara); __auto_type __r2l88 = (BtlMember_Get(chr, 2)->chara); __auto_type __r2l89 = (BtlMember_Get(chr, 1)->chara); __auto_type __r2l90 = (BtlMember_Get(chr, 0)->chara); __auto_type __r2l91 = (BtlParam_GetUnkBA(chr, index, 3)); __auto_type __r2l92 = (BtlParam_GetUnkBA(chr, index, 2)); __auto_type __r2l93 = (BtlParam_GetUnkBA(chr, index, 1)); __auto_type __r2l94 = (BtlParam_GetUnkBA(chr, index, 0)); __auto_type __r2l95 = (BtlParam_GetUnkB7(chr, index)); __auto_type __r2l96 = (BtlParam_GetUnkB1(chr, index)); __auto_type __r2l97 = (partner2); __auto_type __r2l98 = (cost); __auto_type __r2l99 = (BtlMember_HasBlast(chr, cost)); __auto_type __r2l100 = (BattleSide_IsCharaUsable(chr->player, chara)); __auto_type __r2l101 = (chara); __auto_type __r2l102 = (BtlChar_TestMemberUnk70(chr)); __auto_type __r2l103 = (BtlChar_TestFlag(chr, 0xAF)); __auto_type __r2l104 = (BtlMember_HasAbility(chr, 0x5E)); __auto_type __r2l105 = (chr->form.allowed); __auto_type __r2l106 = (BtlMember_GetActive(chr)->chara); __auto_type __r2l107 = (can); __auto_type __r2l108 = (index); __auto_type __r2l109 = ("fusion: idx=%d can=%d active=%d allowed=%d a5E=%d af=%d u70=%d res=%d usable=%d blast=%d cost=%d partner=%d seq=%d b7=%d ba=%d,%d,%d,%d mem=%d,%d,%d,%d,%d alive=%d\n"); Port_FusionLog(__r2l109, __r2l108, __r2l107, __r2l106, __r2l105, __r2l104, __r2l103, __r2l102, __r2l101, __r2l100, __r2l99, __r2l98, __r2l97, __r2l96, __r2l95, __r2l94, __r2l93, __r2l92, __r2l91, __r2l90, __r2l89, __r2l88, __r2l87, __r2l86, __r2l85); });
        if (can) {
            return BtlAct_QueueFusion(chr, index, partner2);
        }
    }
    return 0;






}





s32 BtlAct_QueueFusion(BtlActJChr *chr, s32 index, s32 partner) {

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
            partner = ({ __auto_type __r2l150 = (({ __auto_type __r2l110 = (i++); __auto_type __r2l111 = (index); __auto_type __r2l112 = (chr); BtlParam_GetUnkBA(__r2l112, __r2l111, __r2l110); })); __auto_type __r2l151 = (chr); BtlMember_FindPresentIndex(__r2l151, __r2l150); });
            if (partner >= 0) {
                break;
            }
        }
        if (partner < 0) {
            return 0;
        }
    }

    {extern int Port_DanceCooldown(int),Port_FusionPartnerActor(int,int);
     if(seq==1&&(Port_DanceCooldown(chr->player)||Port_DanceCooldown(Port_FusionPartnerActor(chr->player,partner))))return 0;}
    if(Port_FusionInvite(chr,index,partner))return 0;

    chr->form.index = index;
    chr->form.cost = cost;
    chr->form.kind = 5;
    chr->form.unk24 = unk24;



    if (BtlMember_GetActive(chr)->chara == 202 &&
        (BtlMember_Get(chr, partner)->chara == 10 || BtlMember_Get(chr, partner)->chara == 233))
        chr->form.unk24 = BtlMember_Get(chr, partner)->chara;

    chr->form.chara = chara;

    chr->form.costume = ({ __auto_type __r2l113 = (chara); __auto_type __r2l114 = (BtlMember_Get(chr, partner)->chara); __auto_type __r2l115 = (BtlMember_GetActive(chr)->chara); Port_FusionCostume(__r2l115, __r2l114, __r2l113); });


    chara = ({ __auto_type __r2l116 = (chara); __auto_type __r2l117 = (BtlMember_Get(chr, partner)->costume); __auto_type __r2l118 = (BtlMember_Get(chr, partner)->chara); __auto_type __r2l119 = (BtlMember_GetActive(chr)->costume); __auto_type __r2l120 = (BtlMember_GetActive(chr)->chara); Port_Beta8FusionResult(__r2l120, __r2l119, __r2l118, __r2l117, __r2l116); });
    chr->form.chara = chara;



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

    ({ __auto_type __r2l121 = (chr->form.variant); __auto_type __r2l122 = (chr->form.partner); __auto_type __r2l123 = (chr->form.unk28); __auto_type __r2l124 = (chr->form.unk24); __auto_type __r2l125 = (chr->form.costume); __auto_type __r2l126 = (chr->form.chara); __auto_type __r2l127 = (action); __auto_type __r2l128 = (chr->player); __auto_type __r2l129 = ("fusion-queued: player=%d action=%x result=%d costume=%d object=%d objectCostume=%d partner=%d variant=%d\n"); Port_FusionLog(__r2l129, __r2l128, __r2l127, __r2l126, __r2l125, __r2l124, __r2l123, __r2l122, __r2l121); });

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
    if (!({ __auto_type __r2l130 = (!BtlChar_TestFlag(chr, 0x10F)); __auto_type __r2l131 = (chr); BtlAct_CanSwitch(__r2l131, 1, __r2l130); })) {
        return 0;
    }
    return BtlAct_QueueSwitch(chr);
}


s32 BtlAct_QueueSwitch(BtlActJChr *chr) {



    { extern int Port_IsFusionMirror(const void *,int); extern s32 BtlMember_GetSwitchTarget(BtlActJChr *);
      if (({ __auto_type __r2l132 = (BtlMember_GetSwitchTarget(chr)); __auto_type __r2l133 = (chr); Port_IsFusionMirror(__r2l133, __r2l132); })) {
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
    if (!({ __auto_type __r2l134 = (BtlSuper_GetKiCost(chr, slot)); __auto_type __r2l135 = (chr); BtlMember_HasKi(__r2l135, __r2l134); })) {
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
        ({ __auto_type __r2l152 = (BtlChar_IsFree(chr)); __auto_type __r2l153 = (({ __auto_type __r2l136 = (BtlSuper_GetKiCost(chr, slot)); __auto_type __r2l137 = (chr); BtlMember_HasKi(__r2l137, __r2l136); })); __auto_type __r2l154 = (BtlChar_TestFlag(chr, 5)); __auto_type __r2l155 = (slot); __auto_type __r2l156 = ("third fighter asks for skill: slot / locked on / has the ki / free"); Port_Dbg3(__r2l156, __r2l155, __r2l154, __r2l153, __r2l152); });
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
        ({ __auto_type __r2l138 = (n++); __auto_type __r2l139 = (chr); BtlAct_SetQueue(__r2l139, __r2l138, 0x105); });
    }
    ({ __auto_type __r2l140 = (BtlAct_GetTechniqueAction(chr, slot)); __auto_type __r2l141 = (n++); __auto_type __r2l142 = (chr); BtlAct_SetQueue(__r2l142, __r2l141, __r2l140); });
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
    if (!({ __auto_type __r2l143 = (BtlSkill_GetBlastCost(chr, slot)); __auto_type __r2l144 = (chr); BtlMember_HasBlast(__r2l144, __r2l143); })) {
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
    ({ __auto_type __r2l145 = (BtlAct_GetSkillAction(chr, slot)); __auto_type __r2l146 = (chr); BtlAct_SetQueue(__r2l146, 0, __r2l145); });
    return 1;
}
# 1102 "/src/src/battle/btl_act_j.c"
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
        ({ __auto_type __r2l147 = (BtlOpp_GetPlayer(chr)); BtlEvent_Raise(__r2l147, 0x55); });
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
# 1416 "/src/src/battle/btl_act_j.c"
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
 int state,member,slot,remaining,total,kind,hp,hpMax,ki,blast;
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
void Port_FusionClockReset(void){extern void Port_FusionConsentReset(void);int i;Port_FusionConsentReset();for(i=0;i<12;i++){sFusionReceipts[i].state=0;sFusionControls[i].active=0;sDanceCooldown[i]=0;}pd_reset();}
int Port_FusionClockSeconds(int who){return who>=0&&who<12&&sFusionReceipts[who].state?((sFusionReceipts[who].remaining+65535)/65536+29)/30:0;}
int Port_FusionClockActive(int who){return who>=0&&who<12&&sFusionReceipts[who].state!=0;}
int Port_FusionClockProgress(int who){PortFusionReceipt*r;if(who<0||who>=12)return 0;r=&sFusionReceipts[who];return r->state&&r->total>0?(int)((long long)r->remaining*1000/r->total):0;}
void Port_FusionClockCapture(void *actor,int partner,int kind){
 BtlActJChr *c=(BtlActJChr*)actor;int who=c->player,sec;PortFusionReceipt *r;
 if(who<0||who>=12||kind!=0xF1||Port_NetActive()||BattleReplay_IsActive()||!Port_Setting("fusion_duration_enabled",1))return;
 r=&sFusionReceipts[who];if(r->state||partner<0||partner>=5)return;
 r->slot=pf_rd(c,0x994);if(r->slot<0||r->slot>=5||r->slot==partner)return;
 sec=Port_Setting("fusion_duration_seconds",100);if(sec<1)sec=1;if(sec>300)sec=300;
 pf_copy(r->leader,BtlMember_GetActive(c),0xA4);pf_copy(r->partner,BtlMember_Get(c,partner),0xA4);
 r->member=partner;r->kind=kind;r->remaining=r->total=sec*30*65536;r->state=1;
 fprintf((__acrt_iob_func(2)),"bt3: fusion timer: actor%d dance committed, %d combat seconds\n",who,sec);
}
static int pf_rate(int chara){
 int tier=0,preset=Port_Setting("fusion_form_drain_preset",1);
 static const int penalties[3][6]={{0,5,10,15,20,25},{0,10,20,30,40,50},{0,20,35,50,60,70}};
 if(!Port_Setting("fusion_time_by_form",1))return 65536;
 switch(chara){
 case 49:case 52:case 53:case 216:case 220:case 225:case 235:tier=1;break;
 case 166:case 249:case 218:case 221:case 226:case 238:tier=2;break;
 case 50:case 149:case 172:case 219:case 222:case 229:case 239:tier=3;break;
 case 54:case 59:case 223:case 230:case 241:tier=4;break;
 default:break;}

 if(preset<0||preset>2)preset=1;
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
# 1655 "/src/src/battle/btl_act_j.c" 2

# 1 "port/include/mod_cpu_tactics_native.inc" 1


# 1 "port/include/mod_cpu_form_tiers.inc" 1

static void ct_tier(int chara,int *family,int *tier){*family=0;*tier=-1;switch(chara){
case 0:*family=8;*tier=0;break;
case 1:*family=9;*tier=0;break;
case 2:*family=9;*tier=1;break;
case 3:*family=4;*tier=0;break;
case 4:*family=4;*tier=1;break;
case 5:*family=4;*tier=2;break;
case 6:*family=4;*tier=3;break;
case 7:*family=11;*tier=0;break;
case 8:*family=11;*tier=1;break;
case 9:*family=11;*tier=2;break;
case 10:*family=11;*tier=3;break;
case 11:*family=12;*tier=0;break;
case 14:*family=13;*tier=0;break;
case 15:*family=13;*tier=1;break;
case 16:*family=13;*tier=2;break;
case 17:*family=14;*tier=0;break;
case 18:*family=14;*tier=1;break;
case 19:*family=14;*tier=2;break;
case 20:*family=5;*tier=3;break;
case 21:*family=14;*tier=3;break;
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
case 57:*family=10;*tier=4;break;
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
case 78:*family=37;*tier=1;break;
case 80:*family=38;*tier=0;break;
case 81:*family=39;*tier=0;break;
case 82:*family=40;*tier=0;break;
case 91:*family=41;*tier=0;break;
case 92:*family=41;*tier=1;break;
case 93:*family=41;*tier=2;break;
case 94:*family=41;*tier=3;break;
case 95:*family=41;*tier=4;break;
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
case 200:*family=10;*tier=4;break;
case 201:*family=53;*tier=1;break;
case 202:*family=18;*tier=4;break;
case 211:*family=40;*tier=1;break;
case 217:*family=49;*tier=4;break;
case 227:*family=29;*tier=1;break;
case 228:*family=31;*tier=1;break;
case 231:*family=8;*tier=1;break;
case 232:*family=9;*tier=1;break;
case 236:*family=19;*tier=2;break;
case 237:*family=18;*tier=3;break;
case 240:*family=19;*tier=1;break;
case 243:*family=39;*tier=1;break;
case 246:*family=32;*tier=1;break;
case 248:*family=49;*tier=3;break;
case 249:*family=1;*tier=2;break;
case 250:*family=14;*tier=4;break;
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
case 295:*family=41;*tier=5;break;
case 97:*family=97;*tier=0;break;
case 296:*family=97;*tier=1;break;case 297:*family=97;*tier=2;break;case 298:*family=97;*tier=3;break;case 299:*family=97;*tier=4;break;
default:break;}}
# 4 "port/include/mod_cpu_tactics_native.inc" 2
# 1 "port/include/mod_power_ratio.h" 1



static int PU_AtLeastPercent(long long value,long long reference,int percent){
 unsigned long long threshold;
 if(value<0||reference<=0||percent<0||percent>150)return 0;
 threshold=(unsigned long long)(reference/100)*(unsigned)percent+
           ((unsigned long long)(reference%100)*(unsigned)percent+99)/100;
 return (unsigned long long)value>=threshold;
}
# 5 "port/include/mod_cpu_tactics_native.inc" 2
extern int Port_TargetHuman(int),Port_Team(int),Port_CamTarget(int),Battle_GetMode(void),Port_ModesFight(void);
typedef struct CpuTacticsState {int age,nextEval,nextTransform,lastHp,chara;int target,formAge,formChara,lastBaseSlot,reverts;unsigned triedSlot;} CpuTacticsState;
static CpuTacticsState sCpuTactics[12];
static unsigned sCpuPolicyLogged;
static int sCpuFusionEval[12],sCpuFusionChoice[12];


static int sCpuChain[12];
static int ct_read(const void *p,int o){return *(const int*)((const unsigned char*)p+o);}
void Port_CpuTacticsReset(void){int i;sCpuPolicyLogged=0;for(i=0;i<12;i++){sCpuTactics[i].age=sCpuTactics[i].nextEval=sCpuTactics[i].nextTransform=sCpuTactics[i].lastHp=0;sCpuTactics[i].chara=-1;sCpuTactics[i].target=-1;sCpuTactics[i].formAge=0;sCpuTactics[i].formChara=-1;sCpuTactics[i].lastBaseSlot=0;sCpuTactics[i].reverts=0;sCpuTactics[i].triedSlot=0;sCpuFusionEval[i]=sCpuFusionChoice[i]=sCpuChain[i]=0;}}
static int ct_gate(void){return !Port_NetActive()&&!BattleReplay_IsActive()&&BtlSeq_GetState()==3&&Battle_GetMode()!=1&&Battle_GetMode()!=5&&Battle_GetMode()!=6&&Port_ModesFight()!=3;}



static int Port_CpuTransformOverride(BtlActJChr *c){
 int who=c->player,scope;
 if(who<0||who>=12||!ct_gate()||Port_TargetHuman(who)||ct_read(c,0x1278)!=1)return 0;
 scope=Port_Setting(Port_ModesFight()!=2&&Port_Team(who)==Port_Team(0)?"cpu_transform_allies":"cpu_transform_enemies",0);
 {int scenario=Port_ScenarioCpuScope(who);if(scenario>=0)scope=scenario;}
 return scope==1||scope==2;
}
void Port_CpuTacticsTick(void){int i;if(!ct_gate())return;for(i=0;i<BtlChar_GetCount()&&i<12;i++){
 BtlActJChr *c=BtlChar_Get(i);if(!c||Port_TargetHuman(i)||ct_read(c,0x1278)!=1||BtlMember_GetActiveGauge(c)->health<=0||BtlChar_IsFrozen(c)||ChrCam_IsCutActive(c))continue;

 if(sCpuTactics[i].age>=1000000000){sCpuTactics[i].nextEval-=sCpuTactics[i].age;sCpuTactics[i].nextTransform-=sCpuTactics[i].age;sCpuTactics[i].age=0;}
 sCpuTactics[i].age++;
}}
static int ct_pressure(int hp,int max,int ki,int enemyHp,int enemyMax,int enemyKi,int lastHp,int tierBehind){
 int ownPct,enemyPct,score=0;if(hp<=0||max<=0||enemyHp<=0||enemyMax<=0)return -1;
 ownPct=(int)((long long)hp*100/max);enemyPct=(int)((long long)enemyHp*100/enemyMax);
 if(ownPct<=50)score++;if(enemyPct-ownPct>=25)score+=2;
 if((long long)enemyKi-ki>=20000)score++;if(lastHp>hp)score++;if(tierBehind)score+=2;return score;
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
/* Return to base only if this family still has a stronger branch to try.
   A terminal form does not become useful by abandoning it against a stronger foe. */
static int ct_has_stronger_branch(int current,int costume,long long power){
 int id,family,tier,f,t;ct_tier(current,&family,&tier);
 if(family<=0)return 0;
 for(id=0;id<330;id++){
  ct_tier(id,&f,&t);
  if(id!=current&&f==family&&t>0&&Port_CharaPowerValue(id,costume)>power)return 1;
 }
 return 0;
}
static int Port_CpuTransformSlot(BtlActJChr *c){
 static const int queues[]={0x94c,0x954,0x958,0x95c,0x960};
 CpuTacticsState *s;BtlActJChr *enemy;BtlActJMember *m,*em;BtlActJGauge *g,*eg;
 int who=c->player,target,scope,preset,action,k,current,family,tier;
 int ownHpMax,ownHp,enemyHp,need,jump,best=-1,bestTier=0,bestCost=0,bestDest=0;
 int haveFamily=0,haveAny=0;
 long long ownPow,enemyPow,bestPow=0;
 if(who<0||who>=12||!ct_gate()||Port_TargetHuman(who)||ct_read(c,0x1278)!=1)return -1;
 scope=Port_Setting(Port_ModesFight()!=2&&Port_Team(who)==Port_Team(0)?"cpu_transform_allies":"cpu_transform_enemies",0);
 {int scenario=Port_ScenarioCpuScope(who);if(scenario>=0)scope=scenario;}
 if(!(sCpuPolicyLogged&(1u<<who))){sCpuPolicyLogged|=1u<<who;fprintf((__acrt_iob_func(2)),"bt3: cpu policy: actor%d scope%d native_allowed%d effective_override%d mode%d mod%d\n",who,scope,ct_read(c,0x1300),Port_CpuTransformOverride(c),Battle_GetMode(),Port_ModesFight());}
 if(scope<1||scope>2)return -1;
 s=&sCpuTactics[who];if(s->age<s->nextEval)return -1;s->nextEval=s->age+10;
 m=BtlMember_GetActive(c);g=BtlMember_GetActiveGauge(c);current=m->chara;
 if(s->chara!=current){s->chara=current;s->lastHp=g->health;}
 target=Port_CamTarget(who);if(target<0||target>=BtlChar_GetCount()||target==who||Port_Team(target)==Port_Team(who))return -1;
 enemy=BtlChar_Get(target);if(!enemy)return -1;eg=BtlMember_GetActiveGauge(enemy);em=BtlMember_GetActive(enemy);
 ct_tier(current,&family,&tier);
 preset=Port_Setting("cpu_tactics_preset",0);if(preset<0||preset>2)preset=0;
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
   if(!Port_ScenarioCpuFormGoal(who,current,dest)||!BtlAct_CanTransform(c,k,1,1))continue;
   sCpuChain[who]=1;fprintf((__acrt_iob_func(2)),"bt3: cpu scenario progression: actor%d %d->%d slot%d native admitted\n",who,current,dest,k);return k;
  }
 }

 if(!PU_AtLeastPercent(enemyPow,ownPow,90))return -1;


 jump=PU_AtLeastPercent(enemyPow,ownPow,150);
 if(!jump){

  need=ct_deficit(ownHpMax,preset);
  if(enemyHp-ownHp<need)return -1;
 }
 if(!jump&&scope==2&&ownHp>=enemyHp)return -1;
 if(s->age<s->nextTransform)return -1;
 action=BtlAct_GetCurrent(c);if((action!=7&&action!=11&&action!=15)||BtlChar_IsFrozen(c)||ChrCam_IsCutActive(c))return -1;
 for(k=0;k<5;k++)if(ct_read(c,queues[k])!=-1)return -1;
 if(ct_read(c,0xd98)||ct_read(c,0xdac)||ct_read(c,0xdb8))return -1;

 if(s->target!=target){s->target=target;s->triedSlot=0;s->lastBaseSlot=0;s->reverts=0;s->formAge=0;s->formChara=current;}
 if(s->formChara!=current){s->formChara=current;s->formAge=0;}else if(s->formAge<1000000)s->formAge++;
 if(family>0&&tier>0){





  int spent=48;
  if(enemyHp-ownHp>=ownHpMax/3)spent=16;
  if(s->formAge>=spent&&s->reverts<3&&ct_has_stronger_branch(current,m->costume,ownPow)){
   for(k=0;k<4;k++){
    int dest=BtlParam_GetSlotId(c,k),df,dt;
    if((current>=291&&current<=299)||current==95||current==97)dest=Port_Beta8FormSlotTargetForCostume(current,BtlMember_GetActive(c)->costume,k,dest);
    if(dest<0||dest>=330||dest==255||dest==current)continue;ct_tier(dest,&df,&dt);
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
  if((current>=291&&current<=299)||current==95||current==97)dest=Port_Beta8FormSlotTargetForCostume(current,BtlMember_GetActive(c)->costume,k,dest);
  if(dest<0||dest>=330||dest==255||dest==current)continue;ct_tier(dest,&df,&dt);
  if(family&&family==df&&dt<=tier)continue;
  inFamily=(family&&family==df&&dt>tier);
  if(cost<=0&&!inFamily)continue;
  if(!BtlAct_CanTransform(c,k,1,1))continue;

  if(tier==0&&(s->triedSlot&(1u<<(k&3))))continue;
  pw=Port_CharaPowerValue(dest,BtlMember_GetActive(c)->costume);
  if(jump){
   if(best<0||pw>bestPow||(pw==bestPow&&cost>bestCost)){best=k;bestPow=pw;bestCost=cost;bestDest=dest;}
  }else if(inFamily){
   if(!haveFamily){haveFamily=1;best=k;bestTier=dt;bestDest=dest;}
   else if(dt<bestTier){best=k;bestTier=dt;bestDest=dest;}
  }else if(!haveFamily){
   if(!haveAny){haveAny=1;best=k;bestCost=cost;bestDest=dest;}
   else if(cost<bestCost){best=k;bestCost=cost;bestDest=dest;}
  }
 }

 if(best<0&&s->triedSlot){s->triedSlot=0;return -1;}
 if(best>=0){
  if(tier==0)s->lastBaseSlot=best;
  sCpuChain[who]=jump;
  fprintf((__acrt_iob_func(2)),"bt3: cpu transform: actor%d slot%d destino%d power %lld vs %lld, health %d vs %d, jump%d rama%d paso%d actual%d\n",who,best,bestDest,ownPow,enemyPow,ownHp,enemyHp,jump,family,tier,current);
 }
 return best;
}
static void Port_CpuTacticsQueued(BtlActJChr *c,int slot,int success){
 static const int cooldowns[]={240,150,90};int p=Port_Setting("cpu_tactics_preset",0),who=c->player,wait,chain;
 if(who>=0&&who<12){chain=sCpuChain[who];sCpuChain[who]=0;}else chain=0;
 if(!success||who<0||who>=12)return;if(p<0||p>2)p=0;



 wait=chain?10:cooldowns[p];
 sCpuTactics[who].nextTransform=sCpuTactics[who].age+wait;
 fprintf((__acrt_iob_func(2)),"bt3: cpu tactics: actor%d slot%d admitted through ordinary transform, cooldown%d ticks\n",who,slot,wait);
}



extern int Port_Beta8SizeClass(int,int),BtlChar_FrameMod(int);
static int Port_CpuFormAllowed(BtlActJChr*c,int slot){
 int who=c->player,cid,dest,policy,chance;unsigned seed;char key[48];
 if(Port_NetActive()||BattleReplay_IsActive()||who<0||who>=12||Port_TargetHuman(who)||ct_read(c,0x1278)!=1)return 1;
 cid=BtlMember_GetActive(c)->chara;dest=BtlParam_GetSlotId(c,slot);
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
 if(!Port_CpuTransformOverride(c)||Port_FormPresentationOwner()>=0)return 0;
 cid=BtlMember_GetActive(c)->chara;
 if(sCpuTactics[who].age<sCpuFusionEval[who])return 0;sCpuFusionEval[who]=sCpuTactics[who].age+10;
 action=BtlAct_GetCurrent(c);if((action!=7&&action!=11&&action!=15)||BtlChar_IsFrozen(c)||ChrCam_IsCutActive(c))return 0;
 for(k=0;k<5;k++){static const int queue[]={0x94c,0x954,0x958,0x95c,0x960};if(ct_read(c,queue[k])!=-1)return 0;}
 target=Port_CamTarget(who);if(target<0||target>=BtlChar_GetCount()||Port_Team(target)==Port_Team(who))return 0;
 enemy=BtlChar_Get(target);if(!enemy)return 0;g=BtlMember_GetActiveGauge(c);eg=BtlMember_GetActiveGauge(enemy);
 ct_tier(cid,&family,&tier);ct_tier(BtlMember_GetActive(enemy)->chara,&ef,&et);
 score=ct_pressure(g->health,ct_read(g,4),ct_read(g,12),eg->health,ct_read(eg,4),ct_read(eg,12),sCpuTactics[who].lastHp,et>tier||((Port_WorldFinalRank(who)||Port_WorldFinalRank(target))&&PU_AtLeastPercent(ct_battle_power(target,BtlMember_GetActive(enemy)->chara,BtlMember_GetActive(enemy)->costume),ct_battle_power(who,cid,BtlMember_GetActive(c)->costume),150)));
 if(score<1&&(long long)ct_read(eg,4)*2<=(long long)ct_read(g,4)*3)return 0;
 start=(who+sCpuFusionChoice[who]++)%3;
 for(k=0;k<3;k++){slot=(start+k)%3;if(!BtlAct_CanFuse(c,slot,1,0,&member))continue;
  partner=Port_FusionPartnerActor(who,member);if(partner<0||partner>=BtlChar_GetCount()||Port_TargetHuman(partner)||Port_FusionConsumedActor(partner))continue;
  ally=BtlChar_Get(partner);if(!ally||BtlMember_GetActiveGauge(ally)->health<=0||BtlChar_IsFrozen(ally)||ChrCam_IsCutActive(ally))continue;
  action=BtlAct_GetCurrent(ally);if(action!=7&&action!=11&&action!=15)continue;
  if(BtlAct_QueueFusion(c,slot,member)){sCpuFusionEval[who]=sCpuTactics[who].age+240;fprintf((__acrt_iob_func(2)),"bt3: cpu fusion: actor%d partner%d slot%d under pressure\n",who,partner,slot);return 1;}
 }return 0;
}
# 1657 "/src/src/battle/btl_act_j.c" 2


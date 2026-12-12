# 1 "/tmp/bt3/src/battle/hud_e_c.c"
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
# 1 "/tmp/bt3/src/battle/hud_e_c.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/tmp/bt3/src/battle/hud_e_c.c" 2
# 1 "include/battle/hud_e.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/hud_e.h" 2
# 1 "include/sys/ramp.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/ramp.h" 2
# 30 "include/sys/ramp.h"
typedef struct Ramp {
               s32 unk0;
               s32 state;
               f32 frames;
               f32 step;
               f32 value;
               f32 target;
} Ramp;

void Ramp_Stop(Ramp *ramp);
void Ramp_Start(Ramp *ramp, f32 seconds, f32 from, f32 to);
s32 Ramp_Step(Ramp *ramp);
# 6 "include/battle/hud_e.h" 2
# 19 "include/battle/hud_e.h"
typedef struct HudESprite {
               u32 flags;
               s16 tex;
               s16 texSub;
               s16 pos[4];
               s16 uv[4];
               u8 r, g, b, a;
} HudESprite;


typedef struct HudENode {
               union {
        u32 flags;
        struct {
            u32 hidden : 1;
            u32 mirror : 1;
        };
    };
               f32 rot;
               f32 unk8;
               f32 unkC;
               s32 x;
               s32 y;
               s32 ofsX;
               s32 ofsY;
               u32 sprCount;
               HudESprite * __ptr32 __uptr * __ptr32 __uptr sprList;
               u32 childCount;
               struct HudENode * __ptr32 __uptr * __ptr32 __uptr childList;
               void (* __ptr32 __uptr update)();
               void (* __ptr32 __uptr draw)();
} HudENode;


typedef struct HudETex {
               u8 unk0[0x28];
               s32 mark;
               u8 unk2C[0x14];
} HudETex;


typedef struct HudERes {
               s32 texCount;
               s32 unk4[3];
               HudETex * __ptr32 __uptr tex;
} HudERes;


typedef struct HudENotice {
               HudERes * __ptr32 __uptr res;
               HudESprite * __ptr32 __uptr spr;
               HudENode * __ptr32 __uptr node;

               s32 state;
               s32 unk10;
               Ramp rampA;
               Ramp rampB;
               f32 trail[12];
} HudENotice;
# 89 "include/battle/hud_e.h"
typedef struct HudPromptIconDef {
               u8 tex;

               u8 cell;
               u8 width;
               u8 pressed;
               u16 frames;
               s8 time[6];
} HudPromptIconDef;


typedef struct HudPromptIcon {
               s32 icon;

               s32 frame;
               s32 timer;
               s32 mode;
               s32 last;
               s32 restart;
} HudPromptIcon;


typedef struct HudPromptPos {
    s32 x;
    s32 y;
} HudPromptPos;

typedef struct HudPrompt {
                HudERes * __ptr32 __uptr res;
                HudESprite * __ptr32 __uptr spr;
                HudENode * __ptr32 __uptr node;
                HudERes * __ptr32 __uptr iconRes;
                HudPromptIconDef * __ptr32 __uptr iconDefs;
                s32 side;
                s32 btnState[2];
                Ramp btnPulse[2];
                Ramp btnRamp[2];
                struct {
        s32 value[2];
        HudPromptIcon icon[2];
        s32 flip[2];
        s32 kind[2];
    } btn;
                Ramp slide;
                struct {
        s32 on[2];
        s32 state[2];
    } cmd;
                Ramp cmdRamp[2];
                struct {
        s32 count[2];
        HudPromptIcon icon[2][4];
    } row;
                HudPromptPos namePos[2];
                s32 nameIdx[2];
                Ramp btnBlink[2];
                Ramp cmdBlink[2];
                Ramp nameFade[2];
                s32 cueState;
                Ramp cueRamp;
                Ramp cuePulse;
                s32 cueDim;
                s32 btnGroup[2];
} HudPrompt;
# 162 "include/battle/hud_e.h"
typedef struct HudTimer {
               HudERes * __ptr32 __uptr res;
               HudESprite * __ptr32 __uptr spr;

               HudENode * __ptr32 __uptr node;
               s32 value;
               s32 prev;
               Ramp pulse;
               Ramp slide;
               s32 isClock;
               s32 mark;
} HudTimer;


typedef struct BtlPause {
               s32 padCount;
               s32 pad;
} BtlPause;

extern HudPrompt * __ptr32 __uptr gHudPrompt;
extern HudTimer * __ptr32 __uptr gHudTimer;


s32 HudNotice_GetVoiceBase(void);
void HudNotice_Show(s32 id);
void HudNotice_ShowReplayMark(s32 on);
void HudNotice_Init(HudENode * __ptr32 __uptr *out, HudERes *res);
void HudNotice_Term(void);
void HudNotice_Reset(void);


void HudPrompt_SelectSide(s32 side);
void HudPrompt_ShowCue(void);
void HudPrompt_HideCue(void);
void HudPrompt_SetCueDim(s32 canAct);
void HudPrompt_SetButton(s32 side, s32 button, s32 group);
void HudPrompt_SetCommand(s32 side, s32 count, s32 *icons, s32 *modes, s32 nameIdx);
void HudPrompt_ClearCommand(s32 side);
void HudPrompt_AcceptCommand(s32 side);
void HudPrompt_SlideOut(f32 seconds);
void HudPrompt_SlideIn(f32 seconds);
void HudPrompt_ClearButton(s32 side);
void HudPrompt_DrawNames(void);
void HudPrompt_Init(HudENode * __ptr32 __uptr *out, HudERes *res);
void HudPrompt_Term(void);
void HudPrompt_Reset(void);


void HudTimer_SlideOut(f32 seconds);
void HudTimer_SlideIn(f32 seconds);
void HudTimer_Init(HudENode * __ptr32 __uptr *out, HudERes *res);
void HudTimer_Term(void);
void HudTimer_SetTime(s32 seconds);
void HudTimer_SetCount(s32 count);
void HudTimer_ShowMark(void);
void HudTimer_ShowMark2(void);
void HudTimer_Reset(void);


BtlPause *BtlPause_GetWork(void);
void BtlPause_Reset(void);
void BtlPause_Init(s32 padCount);
void BtlPause_Term(void);
s32 BtlPause_CheckOpen(void);
s32 BtlPause_CheckStart(void);
s32 BtlPause_GetPadCount(void);
void BtlPause_SetPad(s32 pad);
s32 BtlPause_GetMenuPad(void);
s32 BtlPause_GetPad(void);
# 3 "/tmp/bt3/src/battle/hud_e_c.c" 2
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
# 4 "/tmp/bt3/src/battle/hud_e_c.c" 2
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
# 5 "/tmp/bt3/src/battle/hud_e_c.c" 2

# 1 "/usr/x86_64-w64-mingw32/include/stdlib.h" 1 3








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
# 10 "/usr/x86_64-w64-mingw32/include/stdlib.h" 2 3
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



  void __cdecl perror(const char *_ErrMsg);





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


  __attribute__ ((__dllimport__)) void __cdecl _wperror(const wchar_t *_ErrMsg);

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
# 7 "/tmp/bt3/src/battle/hud_e_c.c" 2
# 18 "/tmp/bt3/src/battle/hud_e_c.c"
extern void HudSprite_Show(HudESprite *spr, s32 show);
extern void HudSprite_SetRect(HudESprite *spr, s32 x0, s32 x1, s32 y0, s32 y1);
extern void HudSprite_SetUv(HudESprite *spr, s32 u0, s32 u1, s32 v0, s32 v1);
extern void HudSprite_SetTex(HudESprite *spr, s32 tex, s32 sub);
extern void HudSprite_Move(HudESprite *spr, s32 dx, s32 dy);
extern void HudSprite_Scale(HudESprite *spr, f32 sx, f32 sy);
extern void HudSprite_Center(HudESprite *spr);
extern void HudSprite_InitTex(HudESprite *spr, HudERes *res, s32 tex, s32 sub);
extern void HudSprite_Draw(HudESprite *spr, HudERes *res, s32 additive);
extern void HudNode_SetPos(HudENode *node, s32 x, s32 y);
extern void *memset(void *dst, s32 c, u32 n);

HudTimer * __ptr32 __uptr gHudTimer = 0;


void HudTimer_UpdateRoot(HudENode *node) {
    if (!(Battle_GetWork()->flags & 0x100)) {
        Ramp_Step(&gHudTimer->slide);
    }
    HudNode_SetPos(node, gHudTimer->slide.value * 0x0p0f, gHudTimer->slide.value * (-0xe00000p-16f));
}
# 47 "/tmp/bt3/src/battle/hud_e_c.c"
void HudTimer_UpdateDigits(void) {
    s32 x = 0;
    Ramp * __ptr32 __uptr pulse = &gHudTimer->pulse;
    s32 value = gHudTimer->value;
    HudESprite * __ptr32 __uptr spr;
    s32 d;
    s32 w;

    if (value >= 1000) {
        value = 999;
    }
    if (value < 0) {
        spr = &gHudTimer->spr[1];
        HudSprite_Show(spr, 1);
        HudSprite_SetRect(spr, 0, 32, -32, 0);
        HudSprite_SetUv(spr, 96, 128, 64, 96);
        HudSprite_Move(spr, 1, 0);
        spr = &gHudTimer->spr[2];
        HudSprite_Show(spr, 1);
        HudSprite_SetRect(spr, -32, 0, -32, 0);
        HudSprite_SetUv(spr, 64, 96, 64, 96);
        HudSprite_Move(spr, 1, 0);
        HudSprite_Show(&gHudTimer->spr[3], 0);
    } else {
        spr = &gHudTimer->spr[3];
        {
            s32 hundred = 100;

            d = value / hundred;
        }
        if (d == 0) {
            HudSprite_Show(spr, 0);
        } else {
            HudSprite_Show(spr, 1);
            HudSprite_SetRect(spr, 0, 32, -32, 0);
            HudSprite_SetUv(spr, ((d) % 4) * 32, ((d) % 4) * 32 + 32, ((d) / 4) * 32, ((d) / 4) * 32 + 32);
            x = 11;
        }
        spr = &gHudTimer->spr[2];
        {
            s32 hundred = 100;
            s32 ten = 10;

            d = value % hundred / ten;
        }
        if (x == 0 && d == 0) {
            HudSprite_Show(spr, 0);
        } else {
            HudSprite_Show(spr, 1);
            HudSprite_SetRect(spr, x, x + 32, -32, 0);
            HudSprite_SetUv(spr, ((d) % 4) * 32, ((d) % 4) * 32 + 32, ((d) / 4) * 32, ((d) / 4) * 32 + 32);
            x += 11;
        }
        spr = &gHudTimer->spr[1];
        {
            s32 ten = 10;

            d = value % ten;
        }
        HudSprite_Show(spr, 1);
        HudSprite_SetRect(spr, x, x + 32, -32, 0);
        HudSprite_SetUv(spr, ((d) % 4) * 32, ((d) % 4) * 32 + 32, ((d) / 4) * 32, ((d) / 4) * 32 + 32);
        ({ __auto_type __r2l1 = (w = -(x + 32) / 2); __auto_type __r2l2 = (&gHudTimer->spr[1]); HudSprite_Move(__r2l2, __r2l1, 0); });
        HudSprite_Move(&gHudTimer->spr[2], w, 0);
        HudSprite_Move(&gHudTimer->spr[3], w, 0);
    }
    if (gHudTimer->isClock) {
        if ((u32)value < 4) {
            s32 ofs[2] = { 0, 16 };
            f32 scale;

            if (value != gHudTimer->prev) {
                Ramp_Start(pulse, 0x800000p-24f, 0x800000p-23f, 0x0p0f);
            }
            scale = pulse->value + 0x800000p-23f;
            spr = &gHudTimer->spr[1];
            HudSprite_SetTex(spr, 0, 2);
            HudSprite_Move(spr, ofs[0], ofs[1]);
            HudSprite_Scale(spr, scale, scale);
            HudSprite_Move(spr, -ofs[0], -ofs[1]);
            spr = &gHudTimer->spr[2];
            HudSprite_SetTex(spr, 0, 2);
            HudSprite_Move(spr, ofs[0], ofs[1]);
            HudSprite_Scale(spr, scale, scale);
            HudSprite_Move(spr, -ofs[0], -ofs[1]);
            spr = &gHudTimer->spr[3];
            HudSprite_SetTex(spr, 0, 2);
            HudSprite_Move(spr, ofs[0], ofs[1]);
            HudSprite_Scale(spr, scale, scale);
            HudSprite_Move(spr, -ofs[0], -ofs[1]);
            if (!(Battle_GetWork()->flags & 0x100)) {
                Ramp_Step(pulse);
            }
        } else if ((u32)value < 10) {
            HudSprite_SetTex(&gHudTimer->spr[1], 0, 1);
            HudSprite_SetTex(&gHudTimer->spr[2], 0, 1);
            HudSprite_SetTex(&gHudTimer->spr[3], 0, 1);
        } else {
            HudSprite_SetTex(&gHudTimer->spr[1], 0, 0);
            HudSprite_SetTex(&gHudTimer->spr[2], 0, 0);
            HudSprite_SetTex(&gHudTimer->spr[3], 0, 0);
        }
    } else {
        HudSprite_SetTex(&gHudTimer->spr[1], 0, 0);
        HudSprite_SetTex(&gHudTimer->spr[2], 0, 0);
        HudSprite_SetTex(&gHudTimer->spr[3], 0, 0);
    }
    HudSprite_Move(&gHudTimer->spr[1], -2, 4);
    HudSprite_Move(&gHudTimer->spr[2], -2, 4);
    HudSprite_Move(&gHudTimer->spr[3], -2, 4);
    HudSprite_Show(&gHudTimer->spr[5], gHudTimer->mark);
}


void HudTimer_Draw(HudENode *node) {
    u32 i;


    if (getenv("BT3_ESENCIA_INTERFACE")) {
        extern void Port_EsenciaClock(s32 seconds, s32 yOffset, s32 pulse, s32 opponents);
        s32 seconds = gHudTimer->value;
        s32 pulse = seconds >= 0 && seconds < 4 ? (s32)(gHudTimer->pulse.value * 0xff0000p-16f) : 0;
        Port_EsenciaClock(seconds, gHudTimer->node[0].y, pulse, !gHudTimer->isClock);
        for (i = 5; i < node->sprCount; i++) {
            HudSprite_Draw(node->sprList[i], gHudTimer->res, 0);
        }
        return;
    }

    for (i = 0; i < node->sprCount; i++) {
        HudSprite_Draw(node->sprList[i], gHudTimer->res, 0);
    }
}


void HudTimer_SlideOut(f32 seconds) {
    Ramp_Start(&gHudTimer->slide, seconds, 0x0p0f, 0x800000p-23f);
}


void HudTimer_SlideIn(f32 seconds) {
    Ramp_Start(&gHudTimer->slide, seconds, 0x800000p-23f, 0x0p0f);
}


void HudTimer_Init(HudENode * __ptr32 __uptr *out, HudERes *res) {
    HudESprite * __ptr32 __uptr spr;
    HudENode * __ptr32 __uptr node;

    gHudTimer = Heap_Alloc(sizeof(HudTimer), 0x20, 0, 2);
    memset(gHudTimer, 0, sizeof(HudTimer));
    gHudTimer->spr = Heap_Alloc(6 * sizeof(HudESprite), 0x20, 0, 2);
    memset(gHudTimer->spr, 0, 6 * sizeof(HudESprite));
    gHudTimer->node = Heap_Alloc(2 * sizeof(HudENode), 0x20, 0, 2);
    memset(gHudTimer->node, 0, 2 * sizeof(HudENode));
    gHudTimer->res = res;

    spr = &gHudTimer->spr[0];
    HudSprite_InitTex(spr, res, 3, 0);
    HudSprite_SetRect(spr, 0, 64, 0, 30);
    HudSprite_SetUv(spr, 0, 64, 0, 30);
    HudSprite_Center(spr);
    HudSprite_Move(spr, 0, -7);

    spr = &gHudTimer->spr[1];
    HudSprite_InitTex(spr, res, 0, 0);
    HudSprite_SetRect(spr, -10, 22, -16, 16);
    HudSprite_SetUv(spr, 0, 32, 0, 32);

    spr = &gHudTimer->spr[5];
    HudSprite_InitTex(spr, res, 5, 0);
    HudSprite_Center(spr);
    HudSprite_Move(spr, 0, 16);

    spr = &gHudTimer->spr[2];
    HudSprite_InitTex(spr, res, 0, 0);
    HudSprite_SetRect(spr, -22, 10, -16, 16);
    HudSprite_SetUv(spr, 0, 32, 0, 32);

    spr = &gHudTimer->spr[3];
    HudSprite_InitTex(spr, res, 0, 0);
    HudSprite_SetRect(spr, -22, 10, -16, 16);
    HudSprite_SetUv(spr, 0, 32, 0, 32);

    spr = &gHudTimer->spr[4];
    HudSprite_InitTex(spr, res, 4, 0);
    HudSprite_Center(spr);
    HudSprite_Show(spr, 0);
    HudSprite_Move(spr, 0, 26);

    node = &gHudTimer->node[1];
    node->x = 256;
    node->y = 37;
    node->sprCount = 6;
    node->sprList = Heap_Alloc(node->sprCount * sizeof(HudESprite * __ptr32 __uptr ), 0x20, 0, 2);
    memset(node->sprList, 0, node->sprCount * sizeof(HudESprite * __ptr32 __uptr ));
    node->sprList[0] = &gHudTimer->spr[0];
    node->sprList[1] = &gHudTimer->spr[1];
    node->sprList[2] = &gHudTimer->spr[2];
    node->sprList[3] = &gHudTimer->spr[3];
    node->sprList[4] = &gHudTimer->spr[4];
    node->sprList[5] = &gHudTimer->spr[5];
    node->update = HudTimer_UpdateDigits;
    node->draw = HudTimer_Draw;

    node = &gHudTimer->node[0];
    node->x = 0;
    node->y = 0;
    node->childCount = 1;
    node->childList = Heap_Alloc(node->childCount * sizeof(HudENode * __ptr32 __uptr ), 0x20, 0, 2);
    memset(node->childList, 0, node->childCount * sizeof(HudENode * __ptr32 __uptr ));
    node->childList[0] = &gHudTimer->node[1];
    node->update = HudTimer_UpdateRoot;
    node->draw = 0;

    *out = &gHudTimer->node[0];
}


void HudTimer_Term(void) {
    s32 i;

    if (gHudTimer->spr != 0) {
        Heap_Free(gHudTimer->spr);
    }
    for (i = 0; i < 2; i++) {
        if (gHudTimer->node[i].sprList != 0) {
            Heap_Free(gHudTimer->node[i].sprList);
        }
        if (gHudTimer->node[i].childList != 0) {
            Heap_Free(gHudTimer->node[i].childList);
        }
    }
    if (gHudTimer->node != 0) {
        Heap_Free(gHudTimer->node);
    }
    if (gHudTimer != 0) {
        Heap_Free(gHudTimer);
    }
}


void HudTimer_SetTime(s32 seconds) {
    HudESprite * __ptr32 __uptr spr;

    gHudTimer->prev = gHudTimer->value;
    gHudTimer->value = seconds;
    gHudTimer->isClock = 1;
    spr = &gHudTimer->spr[0];
    HudSprite_SetRect(spr, 0, 64, 0, 30);
    HudSprite_SetUv(spr, 0, 64, 0, 30);
    HudSprite_Center(spr);
    HudSprite_Move(spr, 0, -7);
    HudSprite_Show(&gHudTimer->spr[4], 0);
}



void HudTimer_SetCount(s32 count) {
    HudESprite * __ptr32 __uptr spr;

    gHudTimer->prev = count;
    gHudTimer->value = count;
    gHudTimer->isClock = 0;
    spr = &gHudTimer->spr[0];
    HudSprite_SetRect(spr, 0, 64, 0, 32);
    HudSprite_SetUv(spr, 0, 64, 32, 64);
    HudSprite_Center(spr);
    HudSprite_Move(spr, 0, -6);
    HudSprite_Show(&gHudTimer->spr[4], 1);
}


void HudTimer_ShowMark(void) {
    gHudTimer->mark = 1;
}


void HudTimer_ShowMark2(void) {
    gHudTimer->mark = 1;
}


void HudTimer_Reset(void) {
    gHudTimer->value = 0;
    gHudTimer->prev = 0;
    gHudTimer->mark = 0;
    memset(&gHudTimer->pulse, 0, sizeof(Ramp));
    memset(&gHudTimer->slide, 0, sizeof(Ramp));
}

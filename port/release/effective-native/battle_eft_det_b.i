# 1 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/eft_det_b.c"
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
# 1 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/eft_det_b.c" 2
# 30 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/eft_det_b.c"
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 31 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/eft_det_b.c" 2
# 1 "include/battle/eft_det_b.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/eft_det_b.h" 2
# 32 "include/battle/eft_det_b.h"
typedef struct StgColVec {
              f32 x;
              f32 y;
              f32 z;
              f32 w;
} __attribute__((aligned(16))) StgColVec;


typedef struct StgColBox {
               f32 min[3];
               f32 max[3];
} StgColBox;


typedef struct StgColSphere {
               StgColVec pos;
               f32 radius;
               f32 radiusSq;
               f32 unk18[2];
} StgColSphere;


typedef struct StgColSeg {
               StgColVec a;
               StgColVec b;
} StgColSeg;


typedef struct StgColRay {
               StgColVec origin;
               StgColVec dir;
} StgColRay;


typedef struct StgColSweep {
               StgColVec a;
               StgColVec b;
               f32 radius;
               f32 unk24[3];
} StgColSweep;


typedef struct StgColPoly {
               s32 flags;
               s32 unk4;
               s32 unk8[2];
               StgColVec nrm;
} StgColPoly;
# 92 "include/battle/eft_det_b.h"
typedef struct StgColTri {
               StgColVec v[3];
               StgColVec nrm;
} StgColTri;


typedef struct StgColNode {
               u8 unk0[0x18];
               s32 poly;
} StgColNode;


typedef struct StgColRec {
              s32 broken;
              s32 obj;
              void * __ptr32 __uptr mesh;
              s32 unkC;
} StgColRec;


typedef struct StgColZone {
               s32 mark;
               void * __ptr32 __uptr mesh;
               s32 nearCount;
               s32 * __ptr32 __uptr near;
               s32 unk10;
               s32 recCount;
               StgColRec * __ptr32 __uptr recs;
               s32 unk1C;
               StgColVec center;
               StgColVec half;
} StgColZone;


typedef struct StgColObj {
               s32 state;
               u8 unk4[0x4C];
} StgColObj;


typedef struct StgColStage {
               u8 unk0[0x3C];
               StgColZone * __ptr32 __uptr zones;
               void * __ptr32 __uptr bounds;
               u32 objCount;
               StgColObj * __ptr32 __uptr objs;
} StgColStage;


typedef struct StgColResult {
               s32 hit;
               s32 ground;
               s32 rec;
               s32 obj;
               u64 recMask;
               u64 objMask;
} StgColResult;

typedef s32 (* __ptr32 __uptr StgColCb)(StgColNode *node, void *ctx);


typedef struct StgColSweepCtx {
               StgColSweep seg;
               StgColSphere sphere;
               StgColVec delta;
               StgColVec dir;
               f32 length;
               f32 unk74[3];
               f32 dist;
               f32 unk84[3];
               StgColVec pos;
               StgColTri tri;
               s32 hit;
} StgColSweepCtx;


typedef struct StgColPushCtx {
               s32 hit;
               StgColSphere sphere;
               StgColBox box;
               StgColPoly poly;
} StgColPushCtx;


typedef struct StgColTriList {
               u32 count;
               StgColTri tris[0x40];
} StgColTriList;


typedef struct StgColCtx {
               StgColSphere sphere;
               StgColSeg seg;
               StgColBox box;
               StgColRay ray;
               f32 dist;
               f32 unk84[3];
               StgColVec pos;
               StgColPoly poly;
               StgColTriList * __ptr32 __uptr list;
               s32 obj;
               s32 hit;
} StgColCtx;


typedef struct StgColHit {
               s32 hit;
               StgColVec pos;
               StgColPoly poly;
               s32 obj;
} StgColHit;


typedef struct StgShadowCtx {
               s32 max;
               s32 count;
               StgColTri * __ptr32 __uptr buf;
               StgColVec pt;
               f32 groundY;
               f32 bottomY;
               StgColBox probe;
               StgColBox box;
} StgShadowCtx;


typedef struct StgShadowOut {
              f32 alpha;
              s32 count;
} StgShadowOut;


typedef struct StgColBody {
               u8 unk0[0x50];
               StgColSphere * __ptr32 __uptr cur;
               StgColSphere * __ptr32 __uptr prev;
               u8 unk58[8];
               StgColVec push;
               u8 unk70[0x44];
               f32 radius;
               f32 curRadius;
               s32 teleported;
} StgColBody;


typedef struct StgColPose {
               StgColVec pos;
               u8 unk10[0xC4];
               s32 zone;
} StgColPose;


typedef struct StgColObjWork {
                  u8 unk0[0x18020];
                  s32 flags;
                  u8 unk18024[0x3C];
                  StgColPoly contact;
} StgColObjWork;
# 259 "include/battle/eft_det_b.h"
typedef struct StgColFighter {
                 u8 unk0[0x10];
                 s32 objId;
                 u8 unk14[0x950 - 0x14];
                 StgColPose pose;
                 u8 unkA30[0xF50 - 0xA30];
                 StgColBody body;
                 u8 unk1010[0x1660 - 0x1010];
                 StgColObjWork * __ptr32 __uptr work;
} StgColFighter;




typedef struct StgNavNode {
               struct StgNavPoint { f32 v[4]; } pos;
               s32 flags;
               s32 obj;
               s32 unk18[2];
               s16 link[8];
} StgNavNode;






typedef struct StgNavData {
               s32 version;
               s32 count;
               s32 unk8;
               StgNavNode * __ptr32 __uptr nodes;
} StgNavData;


typedef struct StgNavEntry {
              s32 node;
              struct StgNavEntry * __ptr32 __uptr from;
              s32 steps;
} StgNavEntry;


typedef struct StgNav {
               StgNavData * __ptr32 __uptr data;
               s32 ready;
               s32 stage;
               StgNavEntry * __ptr32 __uptr open;
               StgNavEntry * __ptr32 __uptr closed;
} StgNav;


typedef struct StgNavPoint StgNavPoint;

typedef struct StgNavPath {
                StgNavPoint pts[16];
                s32 count;
} StgNavPath;



typedef struct DetAiSeqEntry {
              u32 id;
              s8 arg;
} DetAiSeqEntry;


typedef struct DetAiSeq {
               s32 flags;
               s32 depth;
               s32 phase;
               s32 stepCount;
               s32 step;
               DetAiSeqEntry stack[8];
               u8 unk54[0x1C];
               s32 skip;
               u8 unk74[0x24];
} DetAiSeq;


typedef struct DetAiPlan {
               u8 unk0[0xA4];
               s32 timerA4;
} DetAiPlan;


typedef struct DetAiWork {
                s32 objId;
                s32 type;
                s32 level;
                u8 unkC[0x1C];
                DetAiSeq seq;
                u8 unkC0[0x120];
                s32 pathCount;
                u8 unk1E4[0x104];
                u8 plan[0xA4];
                s32 planTimerA4;
} DetAiWork;


typedef struct DetAiRule {
               u8 unk0[4];
               u8 unk4[4];
               u8 unk8[4];
               u8 unkC[8];
               u8 act[4];
               u8 arg[4];
} DetAiRule;

void BtlAiSeq_Reset(DetAiSeq *seq);
void BtlAiSeq_PushRule(DetAiWork *ai, DetAiRule *rule);

extern StgColHit gStgColHit;
extern StgColCtx gStgColCtx;
extern StgShadowOut gStgShadow;
extern StgNav * __ptr32 __uptr gStgNav;


void StgCol_SetModeAll(void);
void StgCol_SetModeObjects(void);
s32 StgCol_QueryZone(StgColResult *res, StgColZone *zone, StgColBox *box, void *ctx, StgColCb cb);
s32 StgCol_FirstBit(u64 mask);
s32 StgCol_SweepCb(StgColNode *node, StgColSweepCtx *ctx);
s32 StgCol_TraceSphere(s32 zoneIdx, StgColSweep *seg, StgColVec *hitPos, f32 *frac, StgColTri *tri);
s32 StgCol_SplitStep(StgColVec *out, StgColVec *delta, f32 radius, f32 dist);
void StgCol_StepSphere(StgColSphere *sphere, StgColBox *box, StgColVec *step);
void StgCol_PushSphere(StgColSphere *sphere, StgColBox *box, StgColVec *point);
s32 StgCol_PushCb(StgColNode *node, StgColPushCtx *ctx);
s32 StgCol_MoveFighter(StgColFighter *obj, StgColPushCtx *ctx, s32 zoneIdx, s32 steps, StgColVec *step,
                       StgColVec *delta, s32 crossZones, s32 keepSphere);
void StgCol_UpdateFighter(StgColFighter *obj, s32 keepSphere, s32 grow);
void StgCol_FighterBreakObj(StgColFighter *obj, s32 idx, StgColVec *hitPos);
s32 StgCol_SegCb(StgColNode *node, StgColCtx *ctx);
s32 StgCol_CollectCb(StgColNode *node, StgColCtx *ctx);
void StgCol_InitSegCtx(StgColCtx *ctx, StgColSeg *seg);
void StgCol_InitSphereCtx(StgColCtx *ctx, StgColSphere *sphere, StgColTriList *list);
void StgCol_GetZoneBox(StgColBox *box, s32 zoneIdx);
void StgCol_ClipSegToZone(StgColBox *out, s32 cur, s32 from, s32 to, StgColCtx *ctx, StgColBox *zoneBox,
                          StgColVec *entry);
void StgCol_TraceZone(s32 cur, s32 from, s32 to, StgColCtx *ctx);
void StgCol_CollectZone(s32 zoneIdx, StgColCtx *ctx);
s32 StgCol_TraceSegment(StgColSeg *seg);
s32 StgCol_GetHitPos(StgColVec *out);
StgColHit *StgCol_GetHit(void);
s32 StgCol_CollectSphere(StgColSphere *sphere, StgColTriList *list);
void StgShadow_InitCtx(StgShadowCtx *ctx, StgColBox *box, s32 max, StgColTri *buf);
s32 StgShadow_ProbeTri(StgColVec *pt, StgColTri *tri, f32 *y);
s32 StgShadow_AddTri(StgShadowCtx *ctx, StgColTri *tri, s32 flags);
s32 StgShadow_Cb(StgColNode *node, StgShadowCtx *ctx);
f32 StgShadow_CalcAlpha(f32 height);
void StgShadow_Finish(StgShadowCtx *ctx);
s32 StgShadow_Collect(s32 zoneIdx, StgColBox *box, s32 max, StgColTri *buf);
StgShadowOut *StgShadow_GetOut(void);


s32 StgNav_IsReady(void);
s32 StgNav_Bind(void);
void StgNav_Term(void);
void StgNav_Rebind(void);
s32 StgNav_Init(void);
s32 StgNav_FindNearest(StgColVec *pos);
void StgNavNode_Clear(StgNavNode *node);
void StgNav_SwapEntries(StgNavEntry *a, StgNavEntry *b);
void StgNav_SortEntries(s32 lo, s32 hi, StgNavEntry *list);
void StgNav_FindPath(StgColVec *from, StgNavPoint *to, StgNavPath *path);
void StgNav_UnblockObj(s32 idx);
void StgNav_BlockObj(s32 idx);
# 32 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/eft_det_b.c" 2

# 1 "port/include/mod_terrain_bridge.h" 1


# 1 "port/include/mod_terrain_dynamic.h" 1
# 17 "port/include/mod_terrain_dynamic.h"
# 1 "/usr/x86_64-w64-mingw32/include/math.h" 1 3
# 11 "/usr/x86_64-w64-mingw32/include/math.h" 3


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
# 14 "/usr/x86_64-w64-mingw32/include/math.h" 2 3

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



  int __cdecl abs(int _X);
  long __cdecl labs(long _X);



  double __cdecl atof(const char *_String);
  double __cdecl _atof_l(const char *_String,_locale_t _Locale);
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
# 18 "port/include/mod_terrain_dynamic.h" 2








typedef struct {float ax,ay,az,bx,bz,r,depth,sx,sz;int kind,level,fx;} TdScar;
typedef struct {int enabled,count,serial,stage;TdScar scars[64];} TdState;
typedef struct {int kind,owner,fx,pad;float ax,ay,az,bx,bz,r,depth,sx,sz;} TdEvent;
typedef void (*TdEmit)(const float*,void*);

typedef struct {TdEmit cb;void*user;float rgb[3];} TdSoil;

static void td_copy(void*d,const void*s,int n){unsigned char*a=d;const unsigned char*b=s;while(n-->0)*a++=*b++;}
static float td_min(float a,float b){return a<b?a:b;}
static float td_max(float a,float b){return a>b?a:b;}
static float td_clamp(float a,float l,float h){return a<l?l:a>h?h:a;}
static int td_finite(float v){return ((__builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (v), double), __fpclassify(v), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (v), float), __fpclassifyf(v), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (v), long double), __fpclassifyl(v), (__builtin_trap(),0)))) & 0x0100) == 0)&&Port_fabsf(v)<0xf42400p-4f;}

static float td_dist2(const TdScar*s,float x,float z){
 float dx=s->bx-s->ax,dz=s->bz-s->az,l=dx*dx+dz*dz,t=l>0x83126ep-33f?td_clamp(((x-s->ax)*dx+(z-s->az)*dz)/l,0,1):0;
 x-=s->ax+t*dx;z-=s->az+t*dz;return x*x+z*z;
}
static void td_bounds(const TdScar*s,float*b){
 b[0]=td_min(s->ax,s->bx)-s->r;b[1]=td_min(s->az,s->bz)-s->r;b[2]=td_max(s->ax,s->bx)+s->r;b[3]=td_max(s->az,s->bz)+s->r;
}

static float td_spine_dist(const TdScar*p,const TdScar*q){
 float d=td_dist2(p,q->ax,q->az),e;
 e=td_dist2(p,q->bx,q->bz);if(e<d)d=e;e=td_dist2(q,p->ax,p->az);if(e<d)d=e;e=td_dist2(q,p->bx,p->bz);if(e<d)d=e;
 {float rx=p->bx-p->ax,rz=p->bz-p->az,sx=q->bx-q->ax,sz=q->bz-q->az,den=rx*sz-rz*sx;
  if(Port_fabsf(den)>0xd1b717p-37f){float t=((q->ax-p->ax)*sz-(q->az-p->az)*sx)/den,u=((q->ax-p->ax)*rz-(q->az-p->az)*rx)/den;if(t>=0&&t<=1&&u>=0&&u<=1)d=0;}}
 return Port_sqrtf(d);
}


static int TD_Add(TdState*t,const TdEvent*e){
 TdScar s;int i,small=0,large=0;
 if(!t->enabled||!e||!td_finite(e->ax)||!td_finite(e->ay)||!td_finite(e->az)||!td_finite(e->bx)||!td_finite(e->bz)||!((__builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->r), double), __fpclassify(e->r), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->r), float), __fpclassifyf(e->r), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->r), long double), __fpclassifyl(e->r), (__builtin_trap(),0)))) & 0x0100) == 0)
    ||!((__builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->depth), double), __fpclassify(e->depth), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->depth), float), __fpclassifyf(e->depth), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->depth), long double), __fpclassifyl(e->depth), (__builtin_trap(),0)))) & 0x0100) == 0)||e->r<3||e->r>600||e->depth<=0||e->depth>240||!((__builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->sx), double), __fpclassify(e->sx), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->sx), float), __fpclassifyf(e->sx), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->sx), long double), __fpclassifyl(e->sx), (__builtin_trap(),0)))) & 0x0100) == 0)||!((__builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->sz), double), __fpclassify(e->sz), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->sz), float), __fpclassifyf(e->sz), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->sz), long double), __fpclassifyl(e->sz), (__builtin_trap(),0)))) & 0x0100) == 0)||Port_fabsf(e->sx)>0xb33333p-24f||Port_fabsf(e->sz)>0xb33333p-24f)return 0;
 s=(TdScar){e->ax,e->ay,e->az,e->bx,e->bz,e->r,e->depth,e->sx,e->sz,e->kind,1,e->fx};
 if(e->kind==0){s.bx=s.ax;s.bz=s.az;}
 for(i=0;i<t->count;i++){
  TdScar*p=&t->scars[i];
  if(p->kind||p->r>60)large++;else small++;
  if(td_spine_dist(p,&s)<p->r+s.r+2&&Port_fabsf(p->ay-s.ay)<140){
   if(!s.kind&&!p->kind&&td_dist2(p,s.ax,s.az)<p->r*p->r*0x999999p-26f&&s.r<=p->r*0x866666p-23f&&p->level<3){
    p->depth=td_min(240,p->depth+s.depth*0xb33333p-25f);p->level++;t->serial++;return 2;
   }
   return 0;
  }
 }
 if(t->count>=64||((s.kind||s.r>60)?large>=32:small>=48))return 0;

 if(s.r>250){int big=0;for(i=0;i<t->count;i++)if(t->scars[i].r>250)big++;if(big>=2)return 0;}
 t->scars[t->count++]=s;t->serial++;return 1;
}

static float td_profile(const TdScar*s,float x,float z,float*shade,float*cover){
 float q=Port_sqrtf(td_dist2(s,x,z))/s->r,k=0xa99999p-21f/s->r,ph=s->ax*0xbd70a3p-25f+s->az*0x9c28f5p-24f,n,f,lip,scorch=0,p;
 if(shade)*shade=1;
 if(cover)*cover=0;
 if(q>=1)return 0;
 n=0x800000p-24f*Port_sinf(x*k+ph)+0x800000p-24f*Port_sinf(z*k*0xa7ae14p-23f+0xd99999p-23f*ph);
 q*=0x8f5c28p-23f+0xccccccp-27f*n;
 if(q>=1)return 0;
 if(cover)*cover=td_clamp((1-q)/0xccccccp-27f,0,1);
 if(q>0x999999p-24f)scorch=0xccccccp-26f*Port_sinf(0xc90fdap-22f*(q-0x999999p-24f)/0xccccccp-25f);
 if(q>=0xccccccp-24f){
  lip=(s->fx==6||s->fx==12)?0xa3d70ap-27f:0x8f5c28p-26f;f=-lip*Port_sinf(0xc90fdap-22f*(q-0xccccccp-24f)/0xccccccp-26f);
  if(shade)*shade=1-scorch;
  return s->depth*f;
 }
 q/=0xccccccp-24f;
 if(s->kind){float u=td_clamp((q-0x999999p-25f)/0xb33333p-24f,0,1);p=1-u*u*(3-2*u);}
 else if(s->fx==6||s->fx==12)p=Port_powf(1-q*q,0x999999p-24f);
 else p=1-q*q;
 if(shade)*shade=1-scorch-0x8cccccp-24f*p;
 return s->depth*p;
}
static float TD_Depth(const TdScar*s,float x,float z){return td_profile(s,x,z,0,0);}


static float td_weight(const TdScar*s,float x,float y,float z){
 float dy=y-(s->ay+s->sx*(x-s->ax)+s->sz*(z-s->az)),up=0xb33333p-25f*s->r+3,down=0x999999p-24f*s->r+3;
 if(dy<-up)return td_clamp(1-(-dy-up)/up,0,1);
 if(dy>down)return td_clamp(1-(dy-down)/down,0,1);
 return 1;
}
static void td_lerp(float*d,const float*a,const float*b,float t){int i;for(i=0;i<12;i++)d[i]=a[i]+(b[i]-a[i])*t;}

static int td_clip(float out[20][12],float in[20][12],int n,float ux,float uz,float cut,int keep){
 int i,m=0;
 for(i=0;i<n;i++){
  float*a=in[i],*b=in[(i+1)%n],da=(a[0]*ux+a[2]*uz-cut)*keep,db=(b[0]*ux+b[2]*uz-cut)*keep;int ia=da>=(-0xa7c5acp-40f),ib=db>=(-0xa7c5acp-40f);
  if(ia&&m<20)td_copy(out[m++],a,12*4);
  if(ia!=ib&&m<20)td_lerp(out[m++],a,b,td_clamp(da/(da-db),0,1));
 }
 return m;
}
static int td_poly_in_box(float p[20][12],int n,const float*box){
 int i;float x0=p[0][0],x1=x0,z0=p[0][2],z1=z0;
 if(!box)return 1;
 for(i=1;i<n;i++){x0=td_min(x0,p[i][0]);x1=td_max(x1,p[i][0]);z0=td_min(z0,p[i][2]);z1=td_max(z1,p[i][2]);}
 return x0<=box[2]&&x1>=box[0]&&z0<=box[3]&&z1>=box[1];
}


static void td_soil_uv(const TdScar*s,float x,float z,float*u,float*v){


 (void)s;*u=x/0xa00000p-18f;*v=z/0xa00000p-18f;
}


static void td_fan(float p[20][12],int n,const TdScar*s,const float*h,const float*shade,const float*cover,const float*box,const TdSoil*soil,TdEmit cb,void*user){
 float tri[3*12];int i,j;
 if(n<3||!td_poly_in_box(p,n,box))return;
 if(s)for(i=0;i<n;i++){
  float w=td_weight(s,p[i][0],p[i][1],p[i][2]),k=1-(1-shade[i])*w;
  p[i][1]+=h[i]*w;
  if(soil){float l=0x9eb851p-24f+0xc28f5cp-25f*k;p[i][4]=soil->rgb[0]*l;p[i][5]=soil->rgb[1]*l;p[i][6]=soil->rgb[2]*l;p[i][7]=128*cover[i]*w;td_soil_uv(s,p[i][0],p[i][2],&p[i][8],&p[i][9]);}
  else{p[i][4]*=k;p[i][5]*=k;p[i][6]*=k;}
 }
 if(s&&soil){for(i=0;i<n;i++)if(p[i][7]>0x800000p-24f)break;if(i==n)return;}
 for(i=1;i+1<n;i++){
  int ids[3]={0,i,i+1};
  float cx=(p[i][1]-p[0][1])*(p[i+1][2]-p[0][2])-(p[i][2]-p[0][2])*(p[i+1][1]-p[0][1]),cy=(p[i][2]-p[0][2])*(p[i+1][0]-p[0][0])-(p[i][0]-p[0][0])*(p[i+1][2]-p[0][2]),
        cz=(p[i][0]-p[0][0])*(p[i+1][1]-p[0][1])-(p[i][1]-p[0][1])*(p[i+1][0]-p[0][0]);
  if(cx*cx+cy*cy+cz*cz<0x8cbcccp-63f)continue;
  for(j=0;j<3;j++)td_copy(tri+j*12,p[ids[j]],12*4);
  if(s&&soil)soil->cb(tri,soil->user);else cb(tri,user);
 }
}



static void td_half(float p[20][12],int n,const TdScar*s,const float*f,const float*c,const float*box,const TdSoil*soil,TdEmit cb,void*user){
 float h[20],sh[20],cv[20];int i;

 for(i=0;i<n;i++){
  float a=td_clamp((p[i][0]*f[0]+p[i][2]*f[1]-f[4])*f[6],0,1)-c[0],b=td_clamp((p[i][0]*f[2]+p[i][2]*f[3]-f[5])*f[7],0,1)-c[1];
  h[i]=c[2]+a*c[3]+b*c[4];sh[i]=c[5]+a*c[6]+b*c[7];cv[i]=c[8]+a*c[9]+b*c[10];
 }
 td_fan(p,n,s,h,sh,cv,box,soil,cb,user);
}

static int td_remesh_one(const TdScar*s,const float*tri,const float*box,const TdSoil*soil,TdEmit cb,void*user){
 float rem[20][12],p[20][12],q[20][12],bb[4],x0,x1,z0,z1,wsum=0;
 float ux=s->bx-s->ax,uz=s->bz-s->az,len=Port_sqrtf(ux*ux+uz*uz),vx,vz,a0,c0,cuts[4],step_s,step_t,smin,smax,tmin,tmax;
 int i,j,k,n=3,ns,nt,i0,i1,j0,j1;
 x0=td_min(tri[0],td_min(tri[12],tri[24]));x1=td_max(tri[0],td_max(tri[12],tri[24]));z0=td_min(tri[2],td_min(tri[14],tri[26]));z1=td_max(tri[2],td_max(tri[14],tri[26]));
 td_bounds(s,bb);if(x0>=bb[2]||x1<=bb[0]||z0>=bb[3]||z1<=bb[1])return 0;
 for(i=0;i<3;i++){const float*v=tri+i*12;if(!td_finite(v[0])||!td_finite(v[1])||!td_finite(v[2]))return 0;wsum+=td_weight(s,v[0],v[1],v[2]);}
 if(wsum<=0){
  float d0=tri[1]-(s->ay+s->sx*(tri[0]-s->ax)+s->sz*(tri[2]-s->az)),d1=tri[13]-(s->ay+s->sx*(tri[12]-s->ax)+s->sz*(tri[14]-s->az)),d2=tri[25]-(s->ay+s->sx*(tri[24]-s->ax)+s->sz*(tri[26]-s->az));
  if((d0<0&&d1<0&&d2<0)||(d0>0&&d1>0&&d2>0))return 0;
 }
 if(len>0xf5c28fp-29f){ux/=len;uz/=len;}else{ux=1;uz=0;len=0;}
 vx=-uz;vz=ux;a0=s->ax*ux+s->az*uz;c0=s->ax*vx+s->az*vz;
 cuts[0]=a0-s->r;cuts[1]=a0+len+s->r;cuts[2]=c0-s->r;cuts[3]=c0+s->r;
 td_copy(rem,tri,3*12*4);
 for(k=0;k<4&&n>=3;k++){
  float lx=k<2?ux:vx,lz=k<2?uz:vz;int keep=(k&1)?-1:1,m=td_clip(p,rem,n,lx,lz,cuts[k],-keep);
  if(m>=3)td_fan(p,m,0,0,0,0,box,soil,cb,user);
  m=td_clip(q,rem,n,lx,lz,cuts[k],keep);td_copy(rem,q,m*12*4);n=m;
 }
 if(n<3)return 1;
 nt=(int)Port_ceilf(s->r/0x900000p-21f);if(nt<8)nt=8;if(nt>16)nt=16;
 ns=(int)Port_ceilf((len+2*s->r)/(s->r*2/nt));if(ns<nt)ns=nt;if(ns>48)ns=48;
 step_s=(len+2*s->r)/ns;step_t=2*s->r/nt;
 smin=smax=rem[0][0]*ux+rem[0][2]*uz;tmin=tmax=rem[0][0]*vx+rem[0][2]*vz;
 for(i=1;i<n;i++){float a=rem[i][0]*ux+rem[i][2]*uz,c=rem[i][0]*vx+rem[i][2]*vz;smin=td_min(smin,a);smax=td_max(smax,a);tmin=td_min(tmin,c);tmax=td_max(tmax,c);}
 i0=(int)Port_floorf((smin-cuts[0])/step_s);i1=(int)Port_floorf((smax-cuts[0])/step_s);j0=(int)Port_floorf((tmin-cuts[2])/step_t);j1=(int)Port_floorf((tmax-cuts[2])/step_t);
 if(i0<0)i0=0;
 if(j0<0)j0=0;
 if(i1>ns-1)i1=ns-1;
 if(j1>nt-1)j1=nt-1;
 if(box){
  float bs0=0xc9f2c9p76f,bs1=(-0xc9f2c9p76f),bt0=0xc9f2c9p76f,bt1=(-0xc9f2c9p76f);int e;
  for(e=0;e<4;e++){float x=box[(e&1)?2:0],z=box[(e&2)?3:1],a=x*ux+z*uz,c=x*vx+z*vz;bs0=td_min(bs0,a);bs1=td_max(bs1,a);bt0=td_min(bt0,c);bt1=td_max(bt1,c);}
  if(bs1<cuts[0]-step_s||bs0>cuts[1]+step_s||bt1<cuts[2]-step_t||bt0>cuts[3]+step_t)return 1;
  e=(int)Port_floorf((bs0-cuts[0])/step_s)-1;if(e>i0)i0=e;e=(int)Port_floorf((bs1-cuts[0])/step_s)+1;if(e<i1)i1=e;
  e=(int)Port_floorf((bt0-cuts[2])/step_t)-1;if(e>j0)j0=e;e=(int)Port_floorf((bt1-cuts[2])/step_t)+1;if(e<j1)j1=e;
  if(i0>i1||j0>j1)return 1;
 }
 for(i=i0;i<=i1;i++){
  int mi;float row[20][12],g[2][3][16 +1];
  float s0=cuts[0]+step_s*i,s1=i==ns-1?cuts[1]:cuts[0]+step_s*(i+1);
  mi=td_clip(q,rem,n,ux,uz,s0,1);mi=td_clip(row,q,mi,ux,uz,s1,-1);
  if(mi<3)continue;
  for(j=j0;j<=j1+1;j++){
   float tt=j==nt?cuts[3]:cuts[2]+step_t*j;
   g[0][0][j]=td_profile(s,ux*s0+vx*tt,uz*s0+vz*tt,&g[0][1][j],&g[0][2][j]);g[1][0][j]=td_profile(s,ux*s1+vx*tt,uz*s1+vz*tt,&g[1][1][j],&g[1][2][j]);
  }
  for(j=j0;j<=j1;j++){
   float t0=cuts[2]+step_t*j,t1=j==nt-1?cuts[3]:cuts[2]+step_t*(j+1),f[8]={ux,uz,vx,vz,s0,t0,1/(s1-s0),1/(t1-t0)},c[11];
   int m=td_clip(q,row,mi,vx,vz,t0,1),k2,e;m=td_clip(p,q,m,vx,vz,t1,-1);
   if(m<3)continue;
   if(g[0][0][j]==0&&g[1][0][j]==0&&g[0][0][j+1]==0&&g[1][0][j+1]==0&&g[0][1][j]==1&&g[1][1][j]==1&&g[0][1][j+1]==1&&g[1][1][j+1]==1){td_fan(p,m,0,0,0,0,box,soil,cb,user);continue;}

   if(Port_fabsf(g[0][0][j]-g[1][0][j+1])<=Port_fabsf(g[1][0][j]-g[0][0][j+1])){
    float nx=ux*f[6]-vx*f[7],nz=uz*f[6]-vz*f[7],cut=s0*f[6]-t0*f[7];
    k2=td_clip(q,p,m,nx,nz,cut,1);
    c[0]=0;c[1]=0;for(e=0;e<3;e++){c[2+e*3]=g[0][e][j];c[3+e*3]=g[1][e][j]-g[0][e][j];c[4+e*3]=g[1][e][j+1]-g[1][e][j];}
    if(k2>=3)td_half(q,k2,s,f,c,box,soil,cb,user);
    k2=td_clip(q,p,m,nx,nz,cut,-1);
    for(e=0;e<3;e++){c[3+e*3]=g[1][e][j+1]-g[0][e][j+1];c[4+e*3]=g[0][e][j+1]-g[0][e][j];}
    if(k2>=3)td_half(q,k2,s,f,c,box,soil,cb,user);
   }else{
    float nx=ux*f[6]+vx*f[7],nz=uz*f[6]+vz*f[7],cut=s0*f[6]+t0*f[7]+1;
    k2=td_clip(q,p,m,nx,nz,cut,-1);
    c[0]=0;c[1]=0;for(e=0;e<3;e++){c[2+e*3]=g[0][e][j];c[3+e*3]=g[1][e][j]-g[0][e][j];c[4+e*3]=g[0][e][j+1]-g[0][e][j];}
    if(k2>=3)td_half(q,k2,s,f,c,box,soil,cb,user);
    k2=td_clip(q,p,m,nx,nz,cut,1);
    c[0]=1;c[1]=1;for(e=0;e<3;e++){c[2+e*3]=g[1][e][j+1];c[3+e*3]=g[1][e][j+1]-g[0][e][j+1];c[4+e*3]=g[1][e][j+1]-g[1][e][j];}
    if(k2>=3)td_half(q,k2,s,f,c,box,soil,cb,user);
   }
  }
 }
 return 1;
}


typedef struct {const TdState*t;TdEmit cb;void*user;const float*box;int start;const TdSoil*soil;} TdNext;
static void td_next_emit(const float*,void*);
static void td_remesh_from(const TdState*t,const float*v,int start,const float*box,const TdSoil*soil,TdEmit cb,void*user){
 int i;
 for(i=start;i<t->count;i++){TdNext next={t,cb,user,box,i+1,soil};if(td_remesh_one(&t->scars[i],v,box,soil,td_next_emit,&next))return;}
 if(!soil)cb(v,user);
}
static void td_next_emit(const float*v,void*u){TdNext*n=u;td_remesh_from(n->t,v,n->start,n->box,n->soil,n->cb,n->user);}
static int td_remesh_top(const TdState*t,const float*v,const float*box,const TdSoil*soil,TdEmit cb,void*user){
 int i;float b[4],x0,x1,z0,z1;
 if(!t||!t->enabled||!t->count)return 0;
 x0=td_min(v[0],td_min(v[12],v[24]));x1=td_max(v[0],td_max(v[12],v[24]));z0=td_min(v[2],td_min(v[14],v[26]));z1=td_max(v[2],td_max(v[14],v[26]));
 for(i=0;i<t->count;i++){
  const TdScar*s=&t->scars[i];td_bounds(s,b);
  if(x0<b[2]&&x1>b[0]&&z0<b[3]&&z1>b[1]){
   float lo=td_min(v[1],td_min(v[13],v[25])),hi=td_max(v[1],td_max(v[13],v[25])),slack=(Port_fabsf(s->sx)+Port_fabsf(s->sz))*(s->r+td_max(x1-x0,z1-z0))+0x999999p-23f*s->r+8;
   if(hi>=s->ay-slack&&lo<=s->ay+slack){

    int j;for(j=0;j<t->count;j++){TdNext next={t,cb,user,box,j+1,soil};if(td_remesh_one(&t->scars[j],v,box,soil,td_next_emit,&next))return 1;}
    return 0;
   }
  }
 }
 return 0;
}



static int TD_RemeshBox(const TdState*t,const float*v,const float*box,TdEmit cb,void*user){return td_remesh_top(t,v,box,0,cb,user);}
static int TD_Remesh(const TdState*t,const float*v,TdEmit cb,void*user){return td_remesh_top(t,v,0,0,cb,user);}




static int TD_Soil(const TdState*t,const float*v,const float*rgb,TdEmit cb,void*user){
 TdSoil soil={cb,user,{rgb[0],rgb[1],rgb[2]}};return td_remesh_top(t,v,0,&soil,0,0);
}
# 4 "port/include/mod_terrain_bridge.h" 2
void Port_TerrainReset(void);
void Port_TerrainConfigure(int,int);
int Port_TerrainSnapshot(void*);
int Port_TerrainActive(void);
int Port_TerrainEnabled(void);
void Port_TerrainSetMaterial(int,int);
int Port_TerrainGetMaterial(int);
int Port_TerrainAdd(void*);
int Port_TerrainImpact(void*);
int Port_TerrainCharge(void*,int);
int Port_TerrainHasScar(void*);
int Port_TerrainRemeshBox(void*,const void*,const void*,void (*)(const float*,void*),void*);
int Port_TerrainRemesh(void*,const void*,void (*)(const float*,void*),void*);
void Port_TerrainCollectTriangle(void*,void*,const void*);
int Port_TerrainWalls(void*,const void*,void (*)(const float*,void*),void*);
# 34 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/eft_det_b.c" 2


extern void *memset(void *dst, s32 c, u32 n);
extern f32 Port_sqrtf(f32 x);
extern void *memcpy(void *dst, const void *src, u32 n);

extern void Vec4_Copy(StgColVec *dst, StgColVec *src);
extern void Vec4_Add(StgColVec *out, StgColVec *a, StgColVec *b);
extern void Vec3_Sub(StgColVec *out, StgColVec *a, StgColVec *b);
extern void Vec3_Scale(StgColVec *out, StgColVec *v, f32 s);
extern f32 Vec3_Dot(StgColVec *a, StgColVec *b);
extern f32 Vec3_Dist(StgColVec *a, StgColVec *b);


extern s32 ColMesh_WalkBox(void *mesh, StgColBox *box, void *ctx, StgColCb cb);
extern StgColPoly *ColMesh_GetPoly(void *mesh, s32 poly);
extern void ColMesh_GetPolyVerts(void *mesh, StgColPoly *poly, StgColVec *v0, StgColVec *v1, StgColVec *v2);
extern s32 ColNode_TestBox(StgColNode *node, StgColBox *box);


extern void StgAabb_SetEmpty(StgColBox *box);
extern void ColBox_SetCenterHalf(StgColBox *out, StgColVec *center, StgColVec *extent);
extern void ColBox_AddPoint(StgColBox *box, StgColVec *pt);
extern void ColBox_AddPointKeepW(StgColBox *box, StgColVec *pt);
extern void ColBox_GetCenter(StgColBox *box, StgColVec *center);
extern void ColBox_GetHalf(StgColBox *box, StgColVec *half);
extern s32 ColBox_ContainsPoint(StgColBox *box, StgColVec *pt);
extern s32 ColBox_Overlaps(StgColBox *a, StgColBox *b);
extern s32 ColBox_ClipRay(StgColBox *box, StgColRay *ray, StgColVec *out);


extern s32 ColSweep_TestTri(StgColSweepCtx *ctx, StgColTri *tri, StgColVec *pos, f32 *dist);
extern s32 ColSeg_TestTri(StgColSeg *seg, StgColTri *tri, StgColVec *pos, f32 *dist);
extern s32 ColSphere_TestTri(StgColVec *pos, StgColSphere *sphere, StgColTri *tri);
extern void ColBounds_OfCapsule(StgColBox *out, StgColSweep *seg);
extern void ColBounds_OfSphere(StgColBox *out, StgColSphere *sphere);
extern void ColRay_FromSeg(StgColRay *out, StgColSeg *seg);
extern void ColBounds_OfSeg(StgColBox *out, StgColSeg *seg);
extern void ColCapsule_GetLongSegDir(StgColVec *out, StgColVec *dir, StgColSweepCtx *ctx);


extern void BtlObjBody_Update(StgColFighter *obj, s32 arg);
extern void BtlObjBody_BeginFrame(StgColFighter *obj);
extern void BtlObjXf_Update(StgColFighter *obj);
extern void BtlObjPose_CalcMatrices(StgColFighter *obj);


extern s32 BtlStage_IsReady(void);
extern s32 BtlStage_FindZoneNear(s32 zone, StgColVec *pos);
extern StgColZone *BtlStage_GetZone(s32 zone);
extern void BtlStage_ClearZoneMarks(void);
extern s32 BtlStage_DestroyObj(s32 objId, s32 idx, StgColVec *hitPos);
extern s32 BtlStage_IsObjBroken(s32 idx);
extern s32 BtlStage_GetObjType(s32 idx);

extern s32 BtlCharApi_TestStageBreakA(s32 objId);
extern s32 BtlCharApi_TestStageBreakB(s32 objId);

extern StgColStage * __ptr32 __uptr gBtlStage;
extern s32 gStgColMode;
extern void * __ptr32 __uptr gStgColMesh;

extern int gPortTerrainStaticWalk;

extern s32 gStgColZoneMisses;
extern s32 gStgColZoneVisits;
extern f32 gStgColFar[];
extern StgColVec D_002EC2C0;
extern StgColVec D_002EC2E0;



void Port_TerrainCollectStatic(void*state,void*input){
 extern void Port_TerrainCollectMesh(void*,void*,void*);unsigned i,n;
 if(!gBtlStage)return;n=*((u32* __ptr32 __uptr )((u8* __ptr32 __uptr )gBtlStage+0x38));if(n>4096)return;
 for(i=0;i<n;i++)Port_TerrainCollectMesh(state,input,gBtlStage->zones[i].mesh);
}
extern s32 ColMesh_TerrainWalls(StgColBox*,void*,StgColCb);



void StgCol_SetModeAll(void) {
    gStgColMode = 0;
}


void StgCol_SetModeObjects(void) {
    gStgColMode = 1;
}



s32 StgCol_QueryZone(StgColResult *res, StgColZone *zone, StgColBox *box, void *ctx, StgColCb cb) {
    StgColObj * __ptr32 __uptr objs = gBtlStage->objs;
    StgColRec * __ptr32 __uptr recs = zone->recs;
    s32 i;

    memset(res, 0, sizeof(StgColResult));
    if (gStgColMode == 0) {
        gStgColMesh = zone->mesh;
        {s32 hit;

        gPortTerrainStaticWalk=1;

        hit=ColMesh_WalkBox(gStgColMesh, box, ctx, cb);

        gPortTerrainStaticWalk=0;
        hit|=ColMesh_TerrainWalls(box,ctx,cb);

        if (hit) {
            res->hit = 1;
            res->ground = 1;
        }}
    }
    for (i = 0; i < zone->recCount; i++) {
        StgColRec * __ptr32 __uptr rec = &recs[i];

        if (rec->broken) {
            if (!(objs[rec->obj].state & 1)) {
                continue;
            }
            if (gStgColMode == 1) {
                continue;
            }
        } else {
            if (objs[rec->obj].state & 1) {
                continue;
            }
        }
        gStgColMesh = rec->mesh;
        {s32 touched;



        gPortTerrainStaticWalk=rec->broken!=0;

        touched=ColMesh_WalkBox(gStgColMesh, box, ctx, cb);

        gPortTerrainStaticWalk=0;

        if (touched) {
            res->recMask |= 1LL << i;
            res->hit = 1;
            res->rec = 1;
            if (!rec->broken) {
                res->obj = 1;
                res->objMask |= 1LL << rec->obj;
            }
        }
        }
    }
    return res->hit;
}


s32 StgCol_FirstBit(u64 mask) {
    s32 i;

    for (i = 0; i < 64; i++) {
        if ((mask >> i) & 1) {
            return i;
        }
    }
    return -1;
}


s32 StgCol_SweepCb(StgColNode *node, StgColSweepCtx *ctx) {
    StgColTri tri;
    StgColVec pos;
    f32 dist;
    StgColPoly * __ptr32 __uptr poly;
    void * __ptr32 __uptr mesh;
    s32 idx;

    memset(&pos, 0, sizeof(pos));
    idx = node->poly;
    mesh = gStgColMesh;
    pos.w = 0x800000p-23f;
    poly = ColMesh_GetPoly(mesh, idx);
    if (poly->flags & (0x08000000 | 0x04000000 | 0x00000040 | 0x00000020)) {
        return 0;
    }
    ColMesh_GetPolyVerts(gStgColMesh, poly, &tri.v[0], &tri.v[1], &tri.v[2]);
    Vec4_Copy(&tri.nrm, &poly->nrm);
    if (ColSweep_TestTri(ctx, &tri, &pos, &dist)) {
        if (dist < ctx->dist) {
            ctx->dist = dist;
            ctx->hit = 1;
            Vec4_Copy(&ctx->pos, &pos);
            ctx->tri = tri;
            return 1;
        }
    }
    return 0;
}



s32 StgCol_TraceSphere(s32 zoneIdx, StgColSweep *seg, StgColVec *hitPos, f32 *frac, StgColTri *tri) {
    StgColBox box;
    StgColSweepCtx ctx;
    StgColResult res;
    StgColVec dir;
    StgColVec tmp[2];
    StgColZone * __ptr32 __uptr zone = BtlStage_GetZone(zoneIdx);

    ColBounds_OfCapsule(&box, seg);
    memset(&ctx, 0, sizeof(ctx));
    ctx.seg = *seg;
    ColCapsule_GetLongSegDir(tmp, &dir, &ctx);
    ctx.seg.a.x -= dir.x * seg->radius * 0x800000p-22f;
    ctx.seg.a.y -= dir.y * seg->radius * 0x800000p-22f;
    ctx.seg.a.z -= dir.z * seg->radius * 0x800000p-22f;
    Vec4_Copy(&ctx.sphere.pos, &ctx.seg.a);
    ctx.sphere.radius = ctx.seg.radius;
    ctx.sphere.radiusSq = ctx.seg.radius * ctx.seg.radius;
    Vec3_Sub(&ctx.delta, &ctx.seg.b, &ctx.seg.a);
    ctx.length = Port_sqrtf(Vec3_Dot(&ctx.delta, &ctx.delta));
    if (ctx.length > 0x0p0f) {
        Vec3_Scale(&ctx.dir, &ctx.delta, 0x800000p-23f / ctx.length);
    } else {
        Vec4_Copy(&ctx.dir, &D_002EC2C0);
    }
    ctx.dist = ctx.length;
    StgCol_SetModeAll();
    if (StgCol_QueryZone(&res, zone, &box, &ctx, (StgColCb)StgCol_SweepCb)) {
        if (frac != 0) {
            if (ctx.length > 0x0p0f) {
                *frac = ctx.dist / ctx.length;
            } else {
                *frac = 0x0p0f;
            }
        }
        if (tri != 0) {
            *tri = ctx.tri;
        }
        Vec4_Copy(hitPos, &ctx.pos);
        return 1;
    }
    return 0;
}




s32 StgCol_SplitStep(StgColVec *out, StgColVec *delta, f32 radius, f32 dist) {
    s32 n = dist / (radius * 0x800000p-24f);
    f32 scale = 0x800000p-23f;

    do {
        if (n == 0) {
            Vec4_Copy(out, delta);
            return 1;
        }
        n++;
        scale /= n;
        Vec3_Scale(out, delta, scale);
    } while (0);
    return n;
}


void StgCol_StepSphere(StgColSphere *sphere, StgColBox *box, StgColVec *step) {
    StgColVec ext;

    Vec4_Add(&sphere->pos, &sphere->pos, step);
    ext.z = ext.y = ext.x = sphere->radius + 0xccccccp-27f;
    ColBox_SetCenterHalf(box, &sphere->pos, &ext);
}


void StgCol_PushSphere(StgColSphere *sphere, StgColBox *box, StgColVec *point) {
    StgColVec d;
    StgColVec push;
    StgColVec ext;
    f32 len;

    Vec3_Sub(&d, &sphere->pos, point);
    len = Port_sqrtf(Vec3_Dot(&d, &d));
    Vec3_Scale(&push, &d, (sphere->radius - len) / len);
    Vec4_Add(&sphere->pos, &sphere->pos, &push);
    ext.z = ext.y = ext.x = sphere->radius + 0x8cccccp-23f;
    ColBox_SetCenterHalf(box, &sphere->pos, &ext);
}



s32 StgCol_PushCb(StgColNode *node, StgColPushCtx *ctx) {
    StgColTri tri;
    StgColVec pos;
    StgColPoly * __ptr32 __uptr poly;
    void * __ptr32 __uptr mesh;
    s32 idx;

    memset(&pos, 0, sizeof(pos));
    idx = node->poly;
    mesh = gStgColMesh;
    pos.w = 0x800000p-23f;
    poly = ColMesh_GetPoly(mesh, idx);
    if (poly->flags & 0x08000000) {
        return 0;
    }
    ColMesh_GetPolyVerts(gStgColMesh, poly, &tri.v[0], &tri.v[1], &tri.v[2]);
    Vec4_Copy(&tri.nrm, &poly->nrm);
    if (ColSphere_TestTri(&pos, &ctx->sphere, &tri)) {
        StgCol_PushSphere(&ctx->sphere, &ctx->box, &pos);
        ctx->poly = *poly;
        ctx->hit = 1;
        return 1;
    }
    return 0;
}






static int case06_slide_fixed(StgColPushCtx *resolved, const StgColPushCtx *before,
                              const StgColVec *step) {
    const StgColPoly contact = resolved->poly;
    const StgColVec normal = contact.nrm;
    const f32 horizontal = Port_sqrtf(step->x * step->x + step->z * step->z);
    const f32 normalXZ = Port_sqrtf(normal.x * normal.x + normal.z * normal.z);
    const f32 actualX = resolved->sphere.pos.x - before->sphere.pos.x;
    const f32 actualZ = resolved->sphere.pos.z - before->sphere.pos.z;
    f32 tx, tz, distance;
    int side;
    if (horizontal < 0x800000p-25f || normalXZ < 0x91eb85p-24f ||
        actualX * step->x + actualZ * step->z >= 0x800000p-24f * horizontal * horizontal)
        return 0;
    tx = -normal.z / normalXZ;
    tz = normal.x / normalXZ;
    if (tx * step->x + tz * step->z < (-0xccccccp-27f)) {
        tx = -tx;
        tz = -tz;
    }
    distance = horizontal < 0xc00000p-21f ? horizontal : 0xc00000p-21f;
    for (side = 0; side < 2; side++) {
        StgColPushCtx trial = *before;
        StgColResult result;
        StgColVec sideways = {tx * distance, step->y, tz * distance, 0x0p0f};
        s32 zone;
        StgCol_StepSphere(&trial.sphere, &trial.box, &sideways);
        zone = BtlStage_FindZoneNear(-1, &trial.sphere.pos);
        if (zone >= 0) {
            f32 dx, dz;
            StgCol_SetModeAll();
            ({ __auto_type __r2l1 = ((StgColCb)StgCol_PushCb); __auto_type __r2l2 = (&trial); __auto_type __r2l3 = (&trial.box); __auto_type __r2l4 = (BtlStage_GetZone(zone)); __auto_type __r2l5 = (&result); StgCol_QueryZone(__r2l5, __r2l4, __r2l3, __r2l2, __r2l1); });
            dx = trial.sphere.pos.x - before->sphere.pos.x;
            dz = trial.sphere.pos.z - before->sphere.pos.z;
            if (!result.obj && dx * tx + dz * tz >= 0xc00000p-24f * distance &&
                dx * dx + dz * dz <= (distance + 0x800000p-23f) * (distance + 0x800000p-23f)) {
                *resolved = trial;
                resolved->poly = contact;
                resolved->hit = 1;
                return 1;
            }
        }
        tx = -tx;
        tz = -tz;
    }
    return 0;
}



s32 StgCol_MoveFighter(StgColFighter *obj, StgColPushCtx *ctx, s32 zoneIdx, s32 steps, StgColVec *step,
                       StgColVec *delta, s32 crossZones, s32 keepSphere) {
    StgColResult res;
    StgColPose * __ptr32 __uptr pose = &obj->pose;
    StgColBody * __ptr32 __uptr body = &obj->body;
    StgColObjWork * __ptr32 __uptr work = obj->work;
    StgColSphere * __ptr32 __uptr sphere = body->cur;
    StgColZone * __ptr32 __uptr zone;
    s32 cur;

    extern int Port_Case06TurlesBodyContact(int);
    extern int Port_Case06BreakObject(int, const StgColVec *);
    extern unsigned int gGsFrame;
    extern void Port_Dbg3(const char *, int, int, int, int);
    const int cinematicBody = Port_Case06TurlesBodyContact(obj->objId);


    if (!crossZones) {
        zone = BtlStage_GetZone(zoneIdx);
        cur = zoneIdx;
    } else {
        cur = zoneIdx;
        zone = 0;
    }
    do {

        const StgColPushCtx before = *ctx;

        StgCol_StepSphere(&ctx->sphere, &ctx->box, step);
        if (crossZones) {
            cur = BtlStage_FindZoneNear(cur, &ctx->sphere.pos);
            zone = BtlStage_GetZone(cur);
        }

        if (cinematicBody) {
            const StgColPushCtx original = *ctx;
            int changed = 0;
            StgCol_SetModeAll();
            if (StgCol_QueryZone(&res, zone, &ctx->box, ctx, (StgColCb)StgCol_PushCb)) {
                u64 touched = res.objMask;
                int idx;
                for (idx = 0; touched; idx++, touched >>= 1) {
                    if (touched & 1)
                        changed |= Port_Case06BreakObject(idx, &original.sphere.pos);
                }
            }
            if (changed) {
                Port_Dbg3("case06 caster sweep break frame actor zone", gGsFrame, obj->objId, cur, 0);
                *ctx = original;
                StgCol_SetModeAll();
                StgCol_QueryZone(&res, zone, &ctx->box, ctx, (StgColCb)StgCol_PushCb);
            }
            if (ctx->hit && res.ground && !res.obj && ctx->poly.nrm.y >= (-0xd1eb85p-24f) &&
                case06_slide_fixed(ctx, &before, step))
                Port_Dbg3("case06 caster static slide frame actor zone", gGsFrame, obj->objId, cur, 0);
            else if (!original.hit && ctx->hit && res.ground && ctx->poly.nrm.y >= (-0xd1eb85p-24f))
                Port_Dbg3("case06 caster static push frame actor normalY100 zone",
                          gGsFrame, obj->objId, (int)(ctx->poly.nrm.y * 0xc80000p-17f), cur);
            continue;
        }

        StgCol_SetModeAll();
        if (StgCol_QueryZone(&res, zone, &ctx->box, ctx, (StgColCb)StgCol_PushCb)) {
            if (res.obj) {
                ({ __auto_type __r2l6 = (delta); __auto_type __r2l7 = (StgCol_FirstBit(res.objMask)); __auto_type __r2l8 = (obj); StgCol_FighterBreakObj(__r2l8, __r2l7, __r2l6); });
            }
        }
    } while (--steps > 0);
    if (ctx->hit) {
        work->flags |= 0x20;
        work->contact = ctx->poly;
        Vec3_Sub(&body->push, &sphere->pos, &ctx->sphere.pos);
        Vec3_Sub(&pose->pos, &pose->pos, &body->push);
        pose->pos.w = 0x800000p-23f;
        BtlObjXf_Update(obj);
        BtlObjPose_CalcMatrices(obj);
        if (keepSphere) {
            BtlObjBody_Update(obj, 0);
            return 1;
        }
        Vec4_Copy(&sphere->pos, &ctx->sphere.pos);
        return 1;
    }
    Vec4_Copy(&body->push, &D_002EC2C0);
    return 0;
}



void StgCol_UpdateFighter(StgColFighter *obj, s32 keepSphere, s32 grow) {
    StgColVec step;
    StgColVec delta;
    StgColPushCtx ctx;
    StgColPushCtx copy;
    StgColBody * __ptr32 __uptr body = &obj->body;
    StgColPose * __ptr32 __uptr pose = &obj->pose;
    StgColObjWork * __ptr32 __uptr work = obj->work;
    StgColSphere * __ptr32 __uptr cur;
    StgColSphere * __ptr32 __uptr prev;
    s32 zone;
    s32 steps;
    f32 dist;
    f32 r;

    if (work == 0) {
        return;
    }
    BtlObjBody_BeginFrame(obj);
    cur = body->cur;
    prev = body->prev;
    work->flags &= ~0x20;
    work->flags &= ~0x40;
    if (keepSphere) {
        BtlObjBody_Update(obj, 0);
    } else {
        r = body->radius;
        cur->radius = r;
        cur->radiusSq = r * r;
    }
    if (grow) {
        body->curRadius += 0x800000p-23f;
        if (body->radius < body->curRadius) {
            body->curRadius = body->radius;
        }
    }
    if (body->curRadius < 0x800000p-21f) {
        body->curRadius = 0x800000p-21f;
    }
    if (prev != 0) {
        prev->radius = body->curRadius;
        prev->radiusSq = body->curRadius * body->curRadius;
    }
    if (cur != 0) {
        cur->radius = body->curRadius;
        cur->radiusSq = body->curRadius * body->curRadius;
    }
    zone = BtlStage_FindZoneNear(pose->zone, &cur->pos);
    memset(&ctx, 0, sizeof(ctx));
    if (!body->teleported) {
        ctx.sphere = *prev;
        Vec3_Sub(&delta, &cur->pos, &prev->pos);
        dist = Port_sqrtf(Vec3_Dot(&delta, &delta));
    } else {
        ctx.sphere = *cur;
        Vec4_Copy(&delta, &D_002EC2C0);
        body->teleported = 0;
        dist = 0x0p0f;
    }
    steps = StgCol_SplitStep(&step, &delta, ctx.sphere.radius, dist);
    copy = ctx;
    if (prev != 0) {
        if (zone != pose->zone) {
            StgCol_MoveFighter(obj, &ctx, pose->zone, steps, &step, &delta, 1, keepSphere);
        } else {
            StgCol_MoveFighter(obj, &ctx, pose->zone, steps, &step, &delta, 0, keepSphere);
        }
    } else {
        StgCol_MoveFighter(obj, &ctx, zone, steps, &step, &delta, 0, keepSphere);
    }
    /* Trace only under diagnostics. Compare the resolved sphere center
       against both windings. A crossing is a lead, not a physics response. */
    {
        extern char *getenv(const char*);
        extern void Port_Dbg3(const char*,int,int,int,int);
        extern float CameraWallFraction(StgColVec*,StgColVec*);
        static int trace=-1, samples, contacts, crossings;
        if(trace<0)trace=getenv("BT3_HEAPCHK")!=0;
        if(trace && prev && dist>.1f && obj->objId>=0 && obj->objId<16){
            int mode=gStgColMode;
            StgColVec end=body->cur->pos;
            float hit=CameraWallFraction(&copy.sphere.pos,&end);
            gStgColMode=mode;
            if((work->flags&0x20) && __builtin_fabsf(ctx.poly.nrm.y)<.94f)contacts++;
            if(hit>.001f && hit<.999f && ++crossings<=32)
                Port_Dbg3("resolved crossing actor fraction1000 dist100 zone",obj->objId,(int)(hit*1000),(int)(dist*100),zone);
            if(++samples%100==0)Port_Dbg3("sphere audit samples contacts crossings zone",samples,contacts,crossings,zone);
        }
    }
    pose->zone = zone;

    {static int once[16];int id=obj->objId;int knock=BtlCharApi_TestStageBreakB(id);if(id>=0&&id<16){if(!knock)once[id]=0;else if(Port_TerrainEnabled()&&!once[id]&&(work->flags&0x20)&&dist>0xc00000p-22f&&ctx.poly.nrm.y<(-0xd1eb85p-24f)){extern float BtlCharApi_GetHeight(int);TdEvent e;float h=BtlCharApi_GetHeight(id);memset(&e,0,sizeof(e));if(h<1||h>100)h=20;e.owner=id;e.fx=1;e.ax=e.bx=ctx.sphere.pos.x;e.az=e.bz=ctx.sphere.pos.z;e.ay=(ctx.poly.nrm.w-ctx.poly.nrm.x*e.ax-ctx.poly.nrm.z*e.az)/ctx.poly.nrm.y;e.r=h*0xe66666p-24f;e.depth=e.r*0x999999p-25f;e.sx=-ctx.poly.nrm.x/ctx.poly.nrm.y;e.sz=-ctx.poly.nrm.z/ctx.poly.nrm.y;Port_TerrainAdd(&e);once[id]=1;}}}

}


void StgCol_FighterBreakObj(StgColFighter *obj, s32 idx, StgColVec *hitPos) {
    StgColObjWork * __ptr32 __uptr work = obj->work;
    s32 type;

    if (idx < 0) {
        return;
    }
    if (work == 0) {
        return;
    }
    type = BtlStage_GetObjType(idx);

    if (BtlCharApi_TestStageBreakA(obj->objId)) {
        if (type & 0x100) {
            BtlStage_DestroyObj(obj->objId, idx, hitPos);
            work->flags |= 0x40;
        }
    } else {
        if (BtlCharApi_TestStageBreakB(obj->objId)) {
            BtlStage_DestroyObj(obj->objId, idx, hitPos);
            work->flags |= 0x40;
        }
    }
    if (work->flags & 0x40) {
        if (type & 0x800) {
            work->flags |= 0x80;
        }
        if (type & 0x2000) {
            work->flags |= 0x100;
        }
        if (type & 0x1000) {
            work->flags |= 0x200;
        }
    }
}



extern s32 StgCol_FirstBit_(u64 mask) __asm__("StgCol_FirstBit");


s32 StgCol_SegCb(StgColNode *node, StgColCtx *ctx) {
    StgColTri tri;
    StgColVec pos;
    f32 dist;
    StgColPoly * __ptr32 __uptr poly;

    poly = ColMesh_GetPoly(gStgColMesh, node->poly);
    if (poly->flags & 0x08000000) {
        return 0;
    }
    ColMesh_GetPolyVerts(gStgColMesh, poly, &tri.v[0], &tri.v[1], &tri.v[2]);
    Vec4_Copy(&tri.nrm, &poly->nrm);
    if (ColSeg_TestTri(&ctx->seg, &tri, &pos, &dist)) {
        if (ctx->dist > dist) {
            ctx->poly = *poly;
            Vec4_Copy(&ctx->pos, &pos);
            ctx->hit = 1;
            ctx->dist = dist;
            return 1;
        }
    }
    return 0;
}


s32 StgCol_CollectCb(StgColNode *node, StgColCtx *ctx) {
    StgColTri tri;
    StgColVec pos;
    StgColPoly * __ptr32 __uptr poly;

    poly = ColMesh_GetPoly(gStgColMesh, node->poly);
    if (poly->flags & 0x08000000) {
        return 0;
    }
    ColMesh_GetPolyVerts(gStgColMesh, poly, &tri.v[0], &tri.v[1], &tri.v[2]);
    Vec4_Copy(&tri.nrm, &poly->nrm);
    if (ColSphere_TestTri(&pos, &ctx->sphere, &tri)) {
        if (ctx->list != 0) {
            if (ctx->list->count < 0x40) {
                *(StgColTri * __ptr32 __uptr )((u8 * __ptr32 __uptr )&((StgColTri * __ptr32 __uptr )ctx->list)[ctx->list->count] + 0x10) = tri;
                ctx->list->count++;
            }
        }
        ctx->hit = 1;
        return 1;
    }
    return 0;
}


void StgCol_InitSegCtx(StgColCtx *ctx, StgColSeg *seg) {
    f32 far;

    memset(ctx, 0, sizeof(StgColCtx));
    ctx->seg = *seg;
    ColBounds_OfSeg(&ctx->box, seg);
    ctx->dist = Vec3_Dist(&seg->a, &seg->b);
    ColRay_FromSeg(&ctx->ray, seg);
    far = gStgColFar[0];
    ctx->obj = -1;
    ctx->dist = far;
}


void StgCol_InitSphereCtx(StgColCtx *ctx, StgColSphere *sphere, StgColTriList *list) {
    memset(ctx, 0, sizeof(StgColCtx));
    ctx->sphere = *sphere;
    ColBounds_OfSphere(&ctx->box, sphere);
    ctx->list = list;
    if (list != 0) {
        list->count = 0;
    }
    ctx->obj = -1;
}


void StgCol_GetZoneBox(StgColBox *box, s32 zoneIdx) {
    StgColZone * __ptr32 __uptr zones = gBtlStage->zones;
    StgColVec lo = { 0x0p0f, (-0x9c4000p-10f), 0x0p0f, 0x800000p-23f };
    StgColVec hi = { 0x0p0f, 0x9c4000p-10f, 0x0p0f, 0x800000p-23f };

    StgAabb_SetEmpty(box);
    lo.x = zones[zoneIdx].center.x - zones[zoneIdx].half.x;
    lo.z = zones[zoneIdx].center.z - zones[zoneIdx].half.z;
    hi.x = zones[zoneIdx].center.x + zones[zoneIdx].half.x;
    hi.z = zones[zoneIdx].center.z + zones[zoneIdx].half.z;
    ColBox_AddPointKeepW(box, &lo);
    ColBox_AddPointKeepW(box, &hi);
}




void StgCol_ClipSegToZone(StgColBox *out, s32 cur, s32 from, s32 to, StgColCtx *ctx, StgColBox *zoneBox,
                          StgColVec *entry) {
    StgColRay back;

    StgAabb_SetEmpty(out);
    if (from == to) {
        *out = ctx->box;
        return;
    }
    if (cur == from) {
        ColBox_AddPoint(out, &ctx->seg.a);
        back = ctx->ray;
        Vec4_Copy(&back.origin, &ctx->seg.b);
        Vec3_Scale(&back.dir, &back.dir, (-0x800000p-23f));
        if (ColBox_ClipRay(zoneBox, &back, entry)) {
            ColBox_AddPoint(out, entry);
        }
    } else if (cur == to) {
        ColBox_AddPoint(out, &ctx->seg.b);
        ColBox_AddPoint(out, entry);
    } else {
        back = ctx->ray;
        Vec4_Copy(&back.origin, &ctx->seg.b);
        Vec3_Scale(&back.dir, &back.dir, (-0x800000p-23f));
        ColBox_AddPoint(out, entry);
        if (ColBox_ClipRay(zoneBox, &back, entry)) {
            ColBox_AddPoint(out, entry);
        }
    }
}




void StgCol_TraceZone(s32 cur, s32 from, s32 to, StgColCtx *ctx) {
    StgColResult res;
    StgColBox zoneBox;
    StgColBox box;
    StgColVec entry;
    StgColZone * __ptr32 __uptr zones = gBtlStage->zones;
    s32 last;
    s32 obj;
    s32 * __ptr32 __uptr near;
    s32 i;

    if (zones[cur].mark & 1) {
        return;
    }
    zones[cur].mark |= 1;
    last = to == cur;
    gStgColZoneVisits++;
    StgCol_GetZoneBox(&zoneBox, cur);
    if (!ColBox_Overlaps(&zoneBox, &ctx->box)) {
        return;
    }
    if (!ColBox_ClipRay(&zoneBox, &ctx->ray, &entry)) {
        return;
    }
    StgCol_ClipSegToZone(&box, cur, from, to, ctx, &zoneBox, &entry);
    StgCol_SetModeAll();
    if (StgCol_QueryZone(&res, &zones[cur], &box, ctx, (StgColCb)StgCol_SegCb)) {
        obj = StgCol_FirstBit_(res.objMask);
        if (obj >= 0) {
            if (!BtlStage_IsObjBroken(obj)) {
                ctx->obj = obj;
            }
        }
    } else {
        gStgColZoneMisses++;
        if (!last) {
            near = zones[cur].near;
            for (i = 0; i < zones[cur].nearCount; i++) {
                StgCol_GetZoneBox(&zoneBox, near[i]);
                if (ColBox_ContainsPoint(&zoneBox, &entry)) {
                    StgCol_TraceZone(near[i], from, to, ctx);
                }
            }
        }
    }
}


void StgCol_CollectZone(s32 zoneIdx, StgColCtx *ctx) {
    StgColResult res;
    StgColZone * __ptr32 __uptr zones = gBtlStage->zones;
    s32 obj;

    StgCol_SetModeAll();
    if (!StgCol_QueryZone(&res, &zones[zoneIdx], &ctx->box, ctx, (StgColCb)StgCol_CollectCb)) {
        return;
    }
    obj = StgCol_FirstBit_(res.objMask);
    if (obj >= 0) {
        if (!BtlStage_IsObjBroken(obj)) {
            ctx->obj = obj;
        }
    }
}



s32 StgCol_TraceSegment(StgColSeg *seg) {
    s32 from;
    s32 to;

    if (!BtlStage_IsReady()) {
        return 0;
    }
    memset(&gStgColHit, 0, sizeof(StgColHit));
    BtlStage_ClearZoneMarks();
    from = BtlStage_FindZoneNear(-1, &seg->a);
    to = BtlStage_FindZoneNear(-1, &seg->b);
    StgCol_InitSegCtx(&gStgColCtx, seg);
    gStgColZoneMisses = 0;
    gStgColZoneVisits = 0;
    StgCol_TraceZone(from, from, to, &gStgColCtx);
    if (gStgColCtx.hit) {
        gStgColHit.hit = 1;
        Vec4_Copy(&gStgColHit.pos, &gStgColCtx.pos);
        memcpy(&gStgColHit.poly, &gStgColCtx.poly, sizeof(StgColPoly));
        gStgColHit.obj = gStgColCtx.obj;
        return 1;
    }
    return 0;
}


s32 StgCol_GetHitPos(StgColVec *out) {
    if (gStgColCtx.hit) {
        Vec4_Copy(out, &gStgColCtx.pos);
        return 1;
    }
    return 0;
}


StgColHit *StgCol_GetHit(void) {
    return &gStgColHit;
}



int Port_Case06BreakObject(int object, const StgColVec *contact) {
    extern s32 BtlStage_DamageObj(s32, s32);
    extern unsigned int gGsFrame;
    extern void Port_Dbg3(const char *, int, int, int, int);
    StgColVec point = *contact;
    if (!BtlStage_IsReady() || (u32)object >= gBtlStage->objCount ||
        !BtlStage_DamageObj(object, 999999))
        return 0;
    BtlStage_DestroyObj(-1, object, &point);
    ({ __auto_type __r2l9 = (BtlStage_IsObjBroken(object)); __auto_type __r2l10 = ((int)(point.y * 0xc80000p-17f)); __auto_type __r2l11 = (object); __auto_type __r2l12 = (gGsFrame); __auto_type __r2l13 = ("case06 structure break frame object y100 state"); Port_Dbg3(__r2l13, __r2l12, __r2l11, __r2l10, __r2l9); });
    return BtlStage_IsObjBroken(object);
}

u64 Port_Case06SphereObjectMask(const StgColSphere *sphere) {
    StgColCtx ctx;
    StgColResult result;
    StgColSphere query = *sphere;
    u64 mask = 0;
    u32 index, count;
    const int mode = gStgColMode;
    void * __ptr32 __uptr const mesh = gStgColMesh;
    if (!BtlStage_IsReady())
        return 0;
    count = *((u32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )gBtlStage + 0x38));
    StgCol_InitSphereCtx(&ctx, &query, 0);
    StgCol_SetModeObjects();
    for (index = 0; index < count; index++) {
        StgColZone * __ptr32 __uptr zone = &gBtlStage->zones[index];
        if (query.pos.x + query.radius < zone->center.x - zone->half.x ||
            query.pos.x - query.radius > zone->center.x + zone->half.x ||
            query.pos.z + query.radius < zone->center.z - zone->half.z ||
            query.pos.z - query.radius > zone->center.z + zone->half.z)
            continue;
        if (StgCol_QueryZone(&result, zone, &ctx.box, &ctx, (StgColCb)StgCol_CollectCb))
            mask |= result.objMask;
    }
    gStgColMode = mode;
    gStgColMesh = mesh;
    return mask;
}

int Port_Case06BreakSphere(const StgColSphere *sphere) {
    u64 touching = Port_Case06SphereObjectMask(sphere);
    int object, broken = 0;
    for (object = 0; touching; object++, touching >>= 1) {
        if (touching & 1)
            broken += Port_Case06BreakObject(object, &sphere->pos);
    }
    return broken;
}


s32 StgCol_CollectSphere(StgColSphere *sphere, StgColTriList *list) {
    s32 zone;
    StgColCtx * __ptr32 __uptr ctx;

    memset(&gStgColHit, 0, sizeof(StgColHit));
    BtlStage_ClearZoneMarks();
    zone = BtlStage_FindZoneNear(-1, &sphere->pos);
    ctx = &gStgColCtx;
    StgCol_InitSphereCtx(ctx, sphere, list);
    gStgColZoneMisses = 0;
    gStgColZoneVisits = 0;
    StgCol_CollectZone(zone, ctx);
    return ctx->hit != 0;
}


void StgShadow_InitCtx(StgShadowCtx *ctx, StgColBox *box, s32 max, StgColTri *buf) {
    StgColVec center;
    StgColVec half;

    memset(ctx, 0, sizeof(StgShadowCtx));
    ctx->max = max;
    ctx->buf = buf;
    ColBox_GetCenter(box, &center);
    ColBox_GetHalf(box, &half);
    half.y = (half.y * 0x800000p-22f + 0xc80000p-18f) * 0x800000p-24f;
    center.y = box->min[1] + half.y;
    ColBox_SetCenterHalf(&ctx->box, &center, &half);
    half.z = half.x = 0xccccccp-27f;
    ColBox_SetCenterHalf(&ctx->probe, &center, &half);
    ctx->pt.x = center.x;
    ctx->pt.y = ctx->probe.min[1];
    ctx->pt.z = center.z;
    ctx->pt.w = 0x800000p-23f;
    ctx->groundY = ctx->probe.max[1];
    ctx->bottomY = box->max[1];
}


s32 StgShadow_ProbeTri(StgColVec *pt, StgColTri *tri, f32 *y) {
    s32 ret = 0;
    f32 x0 = tri->v[0].x;
    f32 z0 = tri->v[0].z;
    f32 pz = pt->z;
    f32 px = pt->x;
    f32 x2 = tri->v[2].x;
    f32 z2 = tri->v[2].z;
    f32 x1 = tri->v[1].x;
    f32 z1 = tri->v[1].z;
    f32 h;

    h = (x2 - x0) * (pz - z0) - (z2 - z0) * (px - x0);
    if (h <= 0x83126ep-33f) {
        if ((x1 - x2) * (pz - z2) - (z1 - z2) * (px - x2) <= 0x83126ep-33f) {
            if ((x0 - x1) * (pz - z1) - (z0 - z1) * (px - x1) <= 0x83126ep-33f) {
                h = (tri->nrm.w - tri->nrm.x * px - tri->nrm.z * pz) / tri->nrm.y;
                if (h < *y) {
                    *y = h;
                }
                ret = 1;
            }
        }
    }
    return ret;
}



s32 StgShadow_AddTri(StgShadowCtx *ctx, StgColTri *tri, s32 flags) {
    s32 * __ptr32 __uptr count;

    if (ctx->count >= ctx->max) {
        return 0;
    }
    if (flags & 0x01000000) {
        if (tri->nrm.y >= (-0xffbe76p-24f)) {
            return 0;
        }
    }
    count = &ctx->count;
    ctx->buf[(*count)++] = *tri;
    return 1;
}


s32 StgShadow_Cb(StgColNode *node, StgShadowCtx *ctx) {
    StgColTri tri;
    StgColPoly * __ptr32 __uptr poly;

    poly = ColMesh_GetPoly(gStgColMesh, node->poly);
    if (poly->flags & (0x08000000 | 0x02000000 | 0x00000040 | 0x00000020)) {
        return 0;
    }
    if (!(Vec3_Dot(&D_002EC2E0, &poly->nrm) < 0x0p0f)) {
        return 0;
    }
    ColMesh_GetPolyVerts(gStgColMesh, poly, &tri.v[0], &tri.v[1], &tri.v[2]);
    Vec4_Copy(&tri.nrm, &poly->nrm);
    if (ColNode_TestBox(node, &ctx->probe)) {
        StgShadow_ProbeTri(&ctx->pt, &tri, &ctx->groundY);
    }
    return StgShadow_AddTri(ctx, &tri, poly->flags) != 0;
}


f32 StgShadow_CalcAlpha(f32 height) {
    f32 alpha = 0x800000p-23f;

    if (height <= 0x0p0f) {
        return alpha;
    }
    if (height >= 0xc80000p-18f) {
        return 0x0p0f;
    }
    if (height > 0xa00000p-19f) {
        return alpha - (height - 0xa00000p-19f) / 0xf00000p-19f;
    }
    return alpha;
}


void StgShadow_Finish(StgShadowCtx *ctx) {
    f32 alpha;

    memset(&gStgShadow, 0, sizeof(StgShadowOut));
    alpha = StgShadow_CalcAlpha(ctx->groundY - ctx->bottomY);
    (&gStgShadow)->alpha = alpha;
    if (alpha <= 0x0p0f) {
        (&gStgShadow)->count = 0;
    } else {
        (&gStgShadow)->count = ctx->count;
    }
}



s32 StgShadow_Collect(s32 zoneIdx, StgColBox *box, s32 max, StgColTri *buf) {
    StgShadowCtx ctx;
    StgColResult res;
    StgColZone * __ptr32 __uptr zone;

    if (buf == 0) {
        return 0;
    }
    if (box == 0) {
        return 0;
    }
    if (!BtlStage_IsReady()) {
        return 0;
    }
    StgShadow_InitCtx(&ctx, box, max, buf);
    zone = BtlStage_GetZone(BtlStage_FindZoneNear(zoneIdx, &ctx.pt));
    StgCol_SetModeAll();
    StgCol_QueryZone(&res, zone, &ctx.box, &ctx, (StgColCb)StgShadow_Cb);
    StgShadow_Finish(&ctx);
    return ctx.count;
}


StgShadowOut *StgShadow_GetOut(void) {
    return &gStgShadow;
}

int Port_TerrainSegmentMaySkip(void*context,const void*tri,const void*bounds){
 extern int Port_TerrainRayReject(const void*,const void*,const void*);
 StgColCtx*ctx=context;return Port_TerrainRayReject(tri,&ctx->seg,bounds);
}

/* Camera only. The movement sweep rejects the back side of triangles.
   Measure the nearest obstruction in either winding, across both endpoint zones. */
typedef struct { StgColSeg ray; float fraction; } CameraRay;
static s32 cameraWallLeaf(StgColNode *node,void *raw){
    CameraRay *r=raw;
    StgColPoly *p=ColMesh_GetPoly(gStgColMesh,node->poly);
    if((p->flags & 0x0c000060) || __builtin_fabsf(p->nrm.y)>.94f)return 0;
    StgColTri tri; StgColVec point; float t;
    ColMesh_GetPolyVerts(gStgColMesh,p,tri.v,tri.v+1,tri.v+2);
    tri.nrm=p->nrm;
    if(!ColSeg_TestTri(&r->ray,&tri,&point,&t)){
        StgColVec swap=tri.v[1];tri.v[1]=tri.v[2];tri.v[2]=swap;
        if(!ColSeg_TestTri(&r->ray,&tri,&point,&t))return 0;
    }
    if(t>0.f && t<r->fraction)r->fraction=t;
    return 0;
}
float CameraWallFraction(StgColVec *a,StgColVec *b){
    CameraRay r={{*a,*b},1.f};
    StgColBox box; StgColResult result;
    int first=BtlStage_FindZoneNear(-1,a),last=BtlStage_FindZoneNear(-1,b);
    if(first<0 && last<0)return 1.f;
    if(first<0)first=last;
    if(last<0)last=first;
    ColBounds_OfSeg(&box,&r.ray);
    StgCol_SetModeAll();
    StgCol_QueryZone(&result,BtlStage_GetZone(first),&box,&r,cameraWallLeaf);
    if(first!=last)StgCol_QueryZone(&result,BtlStage_GetZone(last),&box,&r,cameraWallLeaf);
    return r.fraction;
}

/* GS world Y grows downward. Check for an eye or focus below a nearby
   crater lip, using its original sloped surface rather than world zero. */
float CameraRimLift(StgColVec *eye,StgColVec *target){
    TdState t;
    if(!Port_TerrainActive()||!Port_TerrainSnapshot(&t))return 0;
    float lift=0;
    for(int i=0;i<t.count && i<64;i++){
        TdScar *c=&t.scars[i];
        if(!(c->r>0 && c->depth>0))continue;
        float plane=c->ay+c->sx*(eye->x-c->ax)+c->sz*(eye->z-c->az);
        float dy=eye->y-plane;
        if(!(dy>-(c->depth*.14f+5.f) && dy<c->depth+6.f))continue;
        float ty=target->y-(c->ay+c->sx*(target->x-c->ax)+c->sz*(target->z-c->az));
        float r=c->r+2.f;
        int inside=td_dist2(c,eye->x,eye->z)<r*r;
        int low=ty>0.f && ty<c->depth+6.f && td_dist2(c,target->x,target->z)<r*r;
        if(!inside && !low)continue;
        float clearance=c->depth*.14f+2.f;
        if(clearance<5.f)clearance=5.f;
        if(c->depth>8.f){
            float floor=inside?TD_Depth(c,eye->x,eye->z):0.f;
            clearance=3.f-floor;
        }
        float amount=dy+clearance;
        if(amount>lift)lift=amount;
    }
    /* World craters reach depth 240. Limit by the local plane, not
       by a fixed 32-unit step that leaves the camera inside deep craters. */
    return lift>282.f?282.f:lift;
}

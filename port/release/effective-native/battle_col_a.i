# 1 "/src/port/build/gen/src/src/battle/col_a.c"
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
# 1 "/src/port/build/gen/src/src/battle/col_a.c" 2
# 26 "/src/port/build/gen/src/src/battle/col_a.c"
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 27 "/src/port/build/gen/src/src/battle/col_a.c" 2
# 1 "include/battle/col_a.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/col_a.h" 2
# 46 "include/battle/col_a.h"
typedef struct ColVec {
              f32 x;
              f32 y;
              f32 z;
              f32 w;
} __attribute__((aligned(16))) ColVec;


typedef struct ColVecA {
              f32 v[4];
} __attribute__((aligned(16))) ColVecA;


typedef struct ColBox {
               f32 min[3];
               f32 max[3];
} ColBox;


typedef struct ColRay {
               ColVecA origin;
               ColVecA dir;
} ColRay;


typedef struct ColSeg {
               ColVec a;
               ColVec b;
} ColSeg;


typedef struct ColNode {
               ColBox box;
               s32 left;
               s32 right;
} ColNode;


typedef struct ColPoly {
               s32 flags;
               s32 vtx[3];
               ColVec nrm;
} ColPoly;


typedef struct ColMesh {
               s32 nodeCount;
               s32 unk4;
               s32 unk8;
               s32 nodeOfs;
               s32 polyOfs;
               s32 vtxOfs;
} ColMesh;


typedef struct ColMat3 {
               f32 m[3][3];
} __attribute__((aligned(16))) ColMat3;


typedef s32 (* __ptr32 __uptr ColMeshCb)(ColNode *node, void *ctx);





typedef struct ColObb {
                ColVec center;
                ColVec half;
                ColVec axis[3];
                f32 mtx[4][4];
                ColVec local[8];

                ColVec world[8];
} ColObb;

extern s32 * __ptr32 __uptr gColMeshBase;
extern s32 gColWalkCount;
extern s32 gColWalkMax;
extern u16 * __ptr32 __uptr gColWalkBuf;
extern ColBox * __ptr32 __uptr gColWalkBox;
extern ColMeshCb gColWalkCb;
extern void * __ptr32 __uptr gColWalkCtx;

void ColBox_SetCenterHalf(ColBox *box, ColVec *center, ColVec *half);
void ColBox_AddPoint(ColBox *box, ColVec *pt);
void ColBox_AddPointKeepW(ColBox *box, ColVec *pt);
void ColBox_GetCenter(ColBox *box, ColVec *out);
void ColBox_GetHalf(ColBox *box, ColVec *out);
void ColBox_GetSize(ColBox *box, ColVec *out);
s32 ColBox_HasVolume(ColBox *box);
s32 ColBox_ContainsPoint(ColBox *box, ColVec *pt);
s32 ColNode_IsLeaf(ColNode *node);
s32 ColNode_IsEmptyLeaf(ColNode *node);
void ColMesh_GetPolyVerts(ColMesh *mesh, ColPoly *poly, ColVec *v0, ColVec *v1, ColVec *v2);
ColPoly *ColMesh_GetPoly(ColMesh *mesh, s32 idx);
void ColMesh_SetBase(s32 *base);
void ColObb_Init(ColObb *obb, ColVec *center, f32 hx, f32 hy, f32 hz);
void ColObb_Update(ColObb *obb, void *mtx);
s32 ColBox_Overlaps(ColBox *a, ColBox *b);
s32 ColBox_ClipRay(ColBox *box, ColRay *ray, ColVecA *out);
s32 ColBox_TestSegment(ColBox *box, ColSeg *seg);
s32 ColNode_TestBox(ColNode *node, ColBox *box);
void ColMesh_CollectNode(ColNode *nodes, ColBox *box, s32 idx);
s32 ColMesh_CollectBox(s32 max, u16 *buf, ColMesh *mesh, ColBox *box);
void ColMesh_WalkNode(ColNode *nodes, ColBox *box, s32 idx);
s32 ColMesh_WalkBox(ColMesh *mesh, ColBox *box, void *ctx, ColMeshCb cb);
s32 Col_NearEq(f32 a, f32 b, f32 eps);
void Col_LineLineParams(f32 *s, f32 *t, ColVec *p1, ColVec *d1, ColVec *p2, ColVec *d2);
s32 ColObb_Overlaps(ColObb *a, ColObb *b);
s32 ColObb_Contact(ColObb *a, ColObb *b, ColVec *normal, ColVec *point, f32 *depth);
# 28 "/src/port/build/gen/src/src/battle/col_a.c" 2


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
# 31 "/src/port/build/gen/src/src/battle/col_a.c" 2
static ColMesh sTdCollisionMesh;
static ColPoly sTdCollisionPoly;
static ColVec sTdCollisionVertices[3];
static TdState sTdCollisionState;
static ColMeshCb sTdCollisionCb;
static void* __ptr32 __uptr sTdCollisionCtx;
static int sTdCollisionHit;
static ColBox* __ptr32 __uptr sTdQueryBox;
extern void* __ptr32 __uptr gStgColMesh;
int gPortTerrainStaticWalk;

extern void Vec4_Copy(ColVec *dst, ColVec *src);
extern void Vec4_Sub(ColVec *dst, ColVec *a, ColVec *b);
extern void Mtx_MulVec4(ColVec *dst, void *mtx, ColVec *v);
extern f32 Vec3_Dot(ColVec *a, ColVec *b);
extern void Mtx_Copy(void *dst, void *src);
extern void Vec3_Copy(ColVec *dst, ColVec *src);
extern f32 Vec3_LengthSq(ColVec *v);
extern void ColSeg_GetMidpoint(ColSeg *seg, ColVec *out);


void ColBox_SetCenterHalf(ColBox *box, ColVec *center, ColVec *half) {
    box->min[0] = center->x - half->x;
    box->min[1] = center->y - half->y;
    box->min[2] = center->z - half->z;
    box->max[0] = center->x + half->x;
    box->max[1] = center->y + half->y;
    box->max[2] = center->z + half->z;
}


void ColBox_AddPoint(ColBox *box, ColVec *pt) {
    if (pt->x < box->min[0]) {
        box->min[0] = pt->x;
    }
    if (box->max[0] < pt->x) {
        box->max[0] = pt->x;
    }
    if (pt->y < box->min[1]) {
        box->min[1] = pt->y;
    }
    if (box->max[1] < pt->y) {
        box->max[1] = pt->y;
    }
    if (pt->z < box->min[2]) {
        box->min[2] = pt->z;
    }
    if (box->max[2] < pt->z) {
        box->max[2] = pt->z;
    }
    pt->w = 0x800000p-23f;
}


void ColBox_AddPointKeepW(ColBox *box, ColVec *pt) {
    if (pt->x < box->min[0]) {
        box->min[0] = pt->x;
    }
    if (box->max[0] < pt->x) {
        box->max[0] = pt->x;
    }
    if (pt->y < box->min[1]) {
        box->min[1] = pt->y;
    }
    if (box->max[1] < pt->y) {
        box->max[1] = pt->y;
    }
    if (pt->z < box->min[2]) {
        box->min[2] = pt->z;
    }
    if (box->max[2] < pt->z) {
        box->max[2] = pt->z;
    }
}


void ColBox_GetCenter(ColBox *box, ColVec *out) {
    out->x = (box->max[0] + box->min[0]) * 0x800000p-24f;
    out->y = (box->max[1] + box->min[1]) * 0x800000p-24f;
    out->z = (box->max[2] + box->min[2]) * 0x800000p-24f;
    out->w = 0x800000p-23f;
}


void ColBox_GetHalf(ColBox *box, ColVec *out) {
    out->x = (box->max[0] - box->min[0]) * 0x800000p-24f;
    out->y = (box->max[1] - box->min[1]) * 0x800000p-24f;
    out->z = (box->max[2] - box->min[2]) * 0x800000p-24f;
    out->w = 0x800000p-23f;
}


void ColBox_GetSize(ColBox *box, ColVec *out) {
    out->x = box->max[0] - box->min[0];
    out->y = box->max[1] - box->min[1];
    out->z = box->max[2] - box->min[2];
    out->w = 0x800000p-23f;
}


s32 ColBox_HasVolume(ColBox *box) {
    if (box->max[0] < box->min[0] + 0x8637bdp-43f || box->max[1] < box->min[1] + 0x8637bdp-43f ||
        box->max[2] < box->min[2] + 0x8637bdp-43f) {
        return 0;
    }
    return 1;
}


s32 ColBox_ContainsPoint(ColBox *box, ColVec *pt) {
    s32 ret = 0;

    if (!(box->max[0] < pt->x) && !(pt->x < box->min[0]) && !(box->max[1] < pt->y) && !(pt->y < box->min[1]) &&
        !(box->max[2] < pt->z) && !(pt->z < box->min[2])) {
        ret = 1;
    }
    return ret;
}


s32 ColNode_IsLeaf(ColNode *node) {
    return node->right == -1;
}


s32 ColNode_IsEmptyLeaf(ColNode *node) {
    s32 ret = 0;

    if (node->right == -1) {
        ret = node->left == -1;
    }
    return ret;
}


void ColMesh_GetPolyVerts(ColMesh *mesh, ColPoly *poly, ColVec *v0, ColVec *v1, ColVec *v2) {

    if(mesh==&sTdCollisionMesh){Vec4_Copy(v0,sTdCollisionVertices);Vec4_Copy(v1,sTdCollisionVertices+1);Vec4_Copy(v2,sTdCollisionVertices+2);return;}

    ColVec * __ptr32 __uptr vtx = (ColVec * __ptr32 __uptr )(gColMeshBase + mesh->vtxOfs);

    Vec4_Copy(v0, &vtx[poly->vtx[0]]);
    Vec4_Copy(v1, &vtx[poly->vtx[1]]);
    Vec4_Copy(v2, &vtx[poly->vtx[2]]);
}


ColPoly *ColMesh_GetPoly(ColMesh *mesh, s32 idx) {
    ColPoly * __ptr32 __uptr polys;


    if(mesh==&sTdCollisionMesh)return &sTdCollisionPoly;

    polys = (ColPoly * __ptr32 __uptr )(gColMeshBase + mesh->polyOfs);
    return polys + idx;
}


void ColMesh_SetBase(s32 *base) {
    gColMeshBase = base;
}


void ColObb_Init(ColObb *obb, ColVec *center, f32 hx, f32 hy, f32 hz) {
    obb->center.x = center->x;
    obb->center.y = center->y;
    obb->center.z = center->z;
    obb->center.w = 0x800000p-23f;
    obb->half.x = hx;
    obb->half.y = hy;
    obb->half.z = hz;
    obb->half.w = 0x800000p-23f;
    obb->local[0].x = hx;
    obb->local[0].y = hy;
    obb->local[0].z = hz;
    obb->local[0].w = 0x800000p-23f;
    obb->local[1].x = -hx;
    obb->local[1].y = hy;
    obb->local[1].z = hz;
    obb->local[1].w = 0x800000p-23f;
    obb->local[2].x = hx;
    obb->local[2].y = -hy;
    obb->local[2].z = hz;
    obb->local[2].w = 0x800000p-23f;
    obb->local[3].x = -hx;
    obb->local[3].y = -hy;
    obb->local[3].z = hz;
    obb->local[3].w = 0x800000p-23f;
    obb->local[4].x = hx;
    obb->local[4].y = hy;
    obb->local[4].z = -hz;
    obb->local[4].w = 0x800000p-23f;
    obb->local[5].x = -hx;
    obb->local[5].y = hy;
    obb->local[5].z = -hz;
    obb->local[5].w = 0x800000p-23f;
    obb->local[6].x = hx;
    obb->local[6].y = -hy;
    obb->local[6].z = -hz;
    obb->local[6].w = 0x800000p-23f;
    obb->local[7].x = -hx;
    obb->local[7].y = -hy;
    obb->local[7].z = -hz;
    obb->local[7].w = 0x800000p-23f;
}


void ColObb_Update(ColObb *obb, void *mtx) {
    Mtx_Copy(obb->mtx, mtx);
    obb->axis[0].x = obb->mtx[0][0];
    obb->axis[0].y = obb->mtx[0][1];
    obb->axis[0].z = obb->mtx[0][2];
    obb->axis[1].x = obb->mtx[1][0];
    obb->axis[1].y = obb->mtx[1][1];
    obb->axis[1].z = obb->mtx[1][2];
    obb->axis[2].x = obb->mtx[2][0];
    obb->axis[2].y = obb->mtx[2][1];
    obb->axis[2].z = obb->mtx[2][2];
    obb->center.x = obb->mtx[3][0];
    obb->center.y = obb->mtx[3][1];
    obb->center.z = obb->mtx[3][2];
    Mtx_MulVec4(&obb->world[0], obb->mtx, &obb->local[0]);
    Mtx_MulVec4(&obb->world[1], obb->mtx, &obb->local[1]);
    Mtx_MulVec4(&obb->world[2], obb->mtx, &obb->local[2]);
    Mtx_MulVec4(&obb->world[3], obb->mtx, &obb->local[3]);
    Mtx_MulVec4(&obb->world[4], obb->mtx, &obb->local[4]);
    Mtx_MulVec4(&obb->world[5], obb->mtx, &obb->local[5]);
    Mtx_MulVec4(&obb->world[6], obb->mtx, &obb->local[6]);
    Mtx_MulVec4(&obb->world[7], obb->mtx, &obb->local[7]);
}


s32 ColBox_Overlaps(ColBox *a, ColBox *b) {
    s32 ret = 0;

    if (!(a->min[0] > b->max[0]) && !(a->max[0] < b->min[0]) && !(a->min[1] > b->max[1]) &&
        !(a->max[1] < b->min[1]) && !(a->min[2] > b->max[2]) && !(a->max[2] < b->min[2])) {
        ret = 1;
    }
    return ret;
}
# 281 "/src/port/build/gen/src/src/battle/col_a.c"
s32 ColBox_ClipRay(ColBox *box, ColRay *ray, ColVecA *out) {
    s8 side[3];
    f32 t[3];
    f32 plane[3];
    s32 inside = 1;
    s32 i;
    s32 best;

    for (i = 0; i < 3; i++) {
        if (ray->origin.v[i] < box->min[i]) {
            side[i] = 1;
            plane[i] = box->min[i];
            inside = 0;
        } else if (box->max[i] < ray->origin.v[i]) {
            side[i] = 0;
            plane[i] = box->max[i];
            inside = 0;
        } else {
            side[i] = 2;
        }
    }
    if (inside) {
        out->v[0] = ray->origin.v[0];
        out->v[1] = ray->origin.v[1];
        out->v[2] = ray->origin.v[2];
        out->v[3] = 0x800000p-23f;
        return 1;
    }
    for (i = 0; i < 3; i++) {
        if (side[i] != 2 && ray->dir.v[i] != 0x0p0f) {
            t[i] = (plane[i] - ray->origin.v[i]) / ray->dir.v[i];
        } else {
            t[i] = (-0x800000p-23f);
        }
    }
    best = 0;
    for (i = 1; i < 3; i++) {
        if (t[best] < t[i]) {
            best = i;
        }
    }
    if (t[best] < 0x0p0f) {
        return 0;
    }
    for (i = 0; i < 3; i++) {
        if (best != i) {
            out->v[i] = ray->origin.v[i] + t[best] * ray->dir.v[i];
            if (out->v[i] < box->min[i] && __builtin_fabsf(box->min[i] - out->v[i]) > 0x83126ep-33f) {
                return 0;
            }
            if (out->v[i] > box->max[i] && __builtin_fabsf(out->v[i] - box->max[i]) > 0x83126ep-33f) {
                return 0;
            }
        } else {
            out->v[i] = plane[i];
        }
    }
    return 1;
}






s32 ColBox_TestSegment(ColBox *box, ColSeg *seg) {
    ColVec center;
    ColVec half;
    ColVec mid;
    ColVec dir;
    f32 ax, ay, az;

    ColBox_GetCenter(box, &center);
    ColBox_GetHalf(box, &half);
    ColSeg_GetMidpoint(seg, &mid);
    Vec4_Sub(&dir, &seg->b, &mid);
    Vec4_Sub(&mid, &mid, &center);
    ax = __builtin_fabsf(dir.x);
    if (__builtin_fabsf(mid.x) > half.x + ax) {
        return 0;
    }
    ay = __builtin_fabsf(dir.y);
    if (__builtin_fabsf(mid.y) > half.y + ay) {
        return 0;
    }
    az = __builtin_fabsf(dir.z);
    if (__builtin_fabsf(mid.z) > half.z + az) {
        return 0;
    }
    ax += 0xc80000p-143f;
    ay += 0xc80000p-143f;
    az += 0xc80000p-143f;
    if (__builtin_fabsf(mid.y * dir.z - mid.z * dir.y) > half.y * az + half.z * ay) {
        return 0;
    }
    if (__builtin_fabsf(mid.z * dir.x - mid.x * dir.z) > half.x * az + half.z * ax) {
        return 0;
    }
    if (__builtin_fabsf(mid.x * dir.y - mid.y * dir.x) > half.x * ay + half.y * ax) {
        return 0;
    }
    return 1;
}


s32 ColNode_TestBox(ColNode *node, ColBox *box) {
    return ColBox_Overlaps(box, &node->box) != 0;
}


void ColMesh_CollectNode(ColNode *nodes, ColBox *box, s32 idx) {
    ColNode * __ptr32 __uptr node = &nodes[idx];

    if (ColNode_TestBox(node, box)) {
        if (ColNode_IsLeaf(node)) {
            if (gColWalkBuf != 0) {
                if (gColWalkCount >= gColWalkMax) {
                    return;
                }
                gColWalkBuf[gColWalkCount] = node->left;
            }
            gColWalkCount++;
        } else {
            ColMesh_CollectNode(nodes, box, node->left);
            ColMesh_CollectNode(nodes, box, node->right);
        }
    }
}


s32 ColMesh_CollectBox(s32 max, u16 *buf, ColMesh *mesh, ColBox *box) {
    ColNode * __ptr32 __uptr nodes;

    if (mesh->nodeCount <= 0) {
        return 0;
    }
    nodes = (ColNode * __ptr32 __uptr )(gColMeshBase + mesh->nodeOfs);
    gColWalkMax = max;
    gColWalkBuf = buf;
    gColWalkCount = 0;
    ColMesh_CollectNode(nodes, box, 0);
    gColWalkBuf = 0;
    return gColWalkCount;
}


void ColMesh_WalkNode(ColNode *nodes, ColBox *box, s32 idx) {
    ColNode * __ptr32 __uptr node = &nodes[idx];

    if (ColNode_TestBox(node, box)) {
        if (ColNode_IsLeaf(node)) {
            s32 ret = ((__typeof__(*(gColWalkCb)) *)(gColWalkCb))(node, gColWalkCtx);

            gColWalkCount |= ret;
            return;
        }
        ColMesh_WalkNode(nodes, box, node->left);
        ColMesh_WalkNode(nodes, box, node->right);
    }
}



extern unsigned Port_TerrainProfNow(void);extern void Port_TerrainProfAdd(int,unsigned);

static void td_collision_emit(const float*v,void*user){
 ColNode node;ColVec* __ptr32 __uptr a=sTdCollisionVertices,* __ptr32 __uptr b=a+1,* __ptr32 __uptr c=a+2;void* __ptr32 __uptr old=gStgColMesh;float x,y,z,l;int j;

 extern int Port_TerrainPreparedGet(const void*,void*);extern void Port_TerrainPreparedPut(const void*,const void*,int);
 float prepared[10]={0};int preparedState;int skipRay;extern int StgCol_SegCb(void*,void*),Port_TerrainSegmentMaySkip(void*,const void*,const void*);
 for(j=0;j<3;j++){a[j].x=v[j*12];a[j].y=v[j*12+1];a[j].z=v[j*12+2];a[j].w=1;}

 int fastBox;float earlyBounds[6];extern int Port_TerrainNativeBoxAdmit(const void*,const void*,void*);fastBox=Port_TerrainNativeBoxAdmit(v,sTdQueryBox,earlyBounds);
 if(!fastBox)return;
 skipRay=fastBox&&((void*)sTdCollisionCb==(void*)StgCol_SegCb)&&Port_TerrainSegmentMaySkip(sTdCollisionCtx,v,earlyBounds);
 if(skipRay)return;
 preparedState=Port_TerrainPreparedGet(v,prepared);
 if(preparedState){for(j=0;j<3;j++){node.box.min[j]=prepared[j];node.box.max[j]=prepared[j+3];}}else{
 for(j=0;j<3;j++){node.box.min[j]=({ __auto_type __r2l1 = (td_min(((float* __ptr32 __uptr )b)[j],((float* __ptr32 __uptr )c)[j])); __auto_type __r2l2 = (((float* __ptr32 __uptr )a)[j]); td_min(__r2l2, __r2l1); });node.box.max[j]=({ __auto_type __r2l3 = (td_max(((float* __ptr32 __uptr )b)[j],((float* __ptr32 __uptr )c)[j])); __auto_type __r2l4 = (((float* __ptr32 __uptr )a)[j]); td_max(__r2l4, __r2l3); });}



 for(j=0;j<3;j++){prepared[j]=node.box.min[j];prepared[j+3]=node.box.max[j];}Port_TerrainPreparedPut(v,prepared,1);}
 if(sTdQueryBox&&!ColNode_TestBox(&node,sTdQueryBox))return;
 if(preparedState==3)return;
 if(preparedState==2)sTdCollisionPoly.nrm=(ColVec){prepared[6],prepared[7],prepared[8],prepared[9]};else{
 x=(b->y-a->y)*(c->z-a->z)-(b->z-a->z)*(c->y-a->y);y=(b->z-a->z)*(c->x-a->x)-(b->x-a->x)*(c->z-a->z);z=(b->x-a->x)*(c->y-a->y)-(b->y-a->y)*(c->x-a->x);l=Port_sqrtf(x*x+y*y+z*z);if(l<0x8637bdp-43f){Port_TerrainPreparedPut(v,prepared,3);return;}
 sTdCollisionPoly.nrm=(ColVec){x/l,y/l,z/l,(x*a->x+y*a->y+z*a->z)/l};
 prepared[6]=sTdCollisionPoly.nrm.x;prepared[7]=sTdCollisionPoly.nrm.y;prepared[8]=sTdCollisionPoly.nrm.z;prepared[9]=sTdCollisionPoly.nrm.w;Port_TerrainPreparedPut(v,prepared,2);}
 node.left=0;node.right=-1;
 gStgColMesh=&sTdCollisionMesh;{unsigned t0=Port_TerrainProfNow();sTdCollisionHit|=((__typeof__(*(sTdCollisionCb)) *)(sTdCollisionCb))(&node,sTdCollisionCtx);Port_TerrainProfAdd(8,t0);}gStgColMesh=old;
}


void Port_TerrainCollectMesh(void*state,void*input,void*ptr){
 ColMesh* __ptr32 __uptr mesh=ptr;int i,j;if(!mesh||mesh->nodeCount<=0||mesh->unk4<0||mesh->unk4>200000)return;
 for(i=0;i<mesh->unk4;i++){ColPoly* __ptr32 __uptr p=ColMesh_GetPoly(mesh,i);ColVec v[3];float tri[9];
 if(p->flags&0x08000000)continue;ColMesh_GetPolyVerts(mesh,p,v,v+1,v+2);
 for(j=0;j<3;j++){tri[j*3]=v[j].x;tri[j*3+1]=v[j].y;tri[j*3+2]=v[j].z;}Port_TerrainCollectTriangle(input,state,tri);}
}
# 1 "port/include/mod_terrain_structure.h" 1





static float ts_plane(const TdScar*s,const float*v){return v[1]-s->ay-s->sx*(v[0]-s->ax)-s->sz*(v[2]-s->az);}
static int ts_clip(float out[8][3],float in[8][3],int n,const TdScar*s,int lower){int i,k,m=0;for(i=0;i<n;i++){float*a=in[i],*b=in[(i+1)%n],da=lower?s->depth-ts_plane(s,a):ts_plane(s,a)+0x8f5c28p-26f*s->depth,db=lower?s->depth-ts_plane(s,b):ts_plane(s,b)+0x8f5c28p-26f*s->depth;int ia=da>=(-0xd1b717p-37f),ib=db>=(-0xd1b717p-37f);if(ia)td_copy(out[m++],a,12);if(ia!=ib){float t=td_clamp(da/(da-db),0,1);for(k=0;k<3;k++)out[m][k]=a[k]+t*(b[k]-a[k]);m++;}}return m;}
static int ts_inside(float p[8][3],int n,float x,float z){int i,pos=0,neg=0;float area=0;for(i=0;i<n;i++){float*a=p[i],*b=p[(i+1)%n],q=(b[0]-a[0])*(z-a[2])-(b[2]-a[2])*(x-a[0]);if(q>0xd1b717p-37f)pos=1;if(q<(-0xd1b717p-37f))neg=1;area+=a[0]*b[2]-b[0]*a[2];}return Port_fabsf(area)>0xd1b717p-37f&&!(pos&&neg);}
static int TS_Triangle(const TdState*t,const float*v){int i,j;if(!t||!t->enabled)return 0;for(i=0;i<t->count;i++){const TdScar*s=t->scars+i;float p[8][3],q[8][3],bounds[4];int n;td_bounds(s,bounds);if(td_min(v[0],td_min(v[3],v[6]))>bounds[2]||td_max(v[0],td_max(v[3],v[6]))<bounds[0]||td_min(v[2],td_min(v[5],v[8]))>bounds[3]||td_max(v[2],td_max(v[5],v[8]))<bounds[1])continue;td_copy(p,v,36);n=ts_clip(q,p,3,s,0);if(n<1)continue;n=ts_clip(p,q,n,s,1);if(n<1)continue;
 for(j=0;j<n;j++){TdScar edge={0};float*a=p[j],*b=p[(j+1)%n];if(td_dist2(s,a[0],a[2])<=s->r*s->r+0xd1b717p-37f)return 1;edge.ax=a[0];edge.az=a[2];edge.bx=b[0];edge.bz=b[2];if(td_spine_dist(s,&edge)<=s->r+0xd1b717p-37f)return 1;}
 if(ts_inside(p,n,s->ax,s->az)||ts_inside(p,n,s->bx,s->bz))return 1;
 }return 0;}


static int TS_Bounds(const TdState*t,float x,float y,float z,float radius){int i;if(!t||!t->enabled||!((__builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (radius), double), __fpclassify(radius), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (radius), float), __fpclassifyf(radius), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (radius), long double), __fpclassifyl(radius), (__builtin_trap(),0)))) & 0x0100) == 0)||radius<0||radius>100000)return 0;for(i=0;i<t->count;i++){const TdScar*s=t->scars+i;float point[3]={x,y,z},dy=ts_plane(s,point),slack=radius*(1+Port_fabsf(s->sx)+Port_fabsf(s->sz));if(dy+slack<-0x8f5c28p-26f*s->depth||dy-slack>s->depth)continue;if(td_dist2(s,x,z)<=(s->r+radius)*(s->r+radius))return 1;}return 0;}
# 466 "/src/port/build/gen/src/src/battle/col_a.c" 2
int Port_TerrainMeshIntersects(void*state,void*ptr){
 ColMesh* __ptr32 __uptr mesh=ptr;int i,j;if(!mesh||mesh->nodeCount<=0||mesh->unk4<0||mesh->unk4>200000)return 0;
 for(i=0;i<mesh->unk4;i++){ColPoly* __ptr32 __uptr p=ColMesh_GetPoly(mesh,i);ColVec v[3];float tri[9];if(p->flags&0x08000000)continue;ColMesh_GetPolyVerts(mesh,p,v,v+1,v+2);for(j=0;j<3;j++){tri[3*j]=v[j].x;tri[3*j+1]=v[j].y;tri[3*j+2]=v[j].z;}if(TS_Triangle(state,tri))return 1;}return 0;
}
extern void Port_TerrainProfValue(int,unsigned);extern int Port_TerrainProfOn(void);extern unsigned Port_TerrainProfNow(void);extern void Port_TerrainProfAdd(int,unsigned);extern void Port_TerrainProfCount(int);
s32 ColMesh_TerrainWalls(ColBox*box,void*ctx,ColMeshCb cb){
 float b[4]={box->min[0],box->min[2],box->max[0],box->max[2]};unsigned t0;
 if(!Port_TerrainSnapshot(&sTdCollisionState))return 0;
 sTdQueryBox=box;sTdCollisionCb=cb;sTdCollisionCtx=ctx;sTdCollisionHit=0;sTdCollisionPoly.flags=0x10;
 t0=Port_TerrainProfNow();Port_TerrainWalls(&sTdCollisionState,b,td_collision_emit,0);Port_TerrainProfAdd(3,t0);return sTdCollisionHit;
}
static s32 td_collision_leaf(ColNode*node,void*ctx){
 ColMesh* __ptr32 __uptr mesh=gStgColMesh;ColPoly* __ptr32 __uptr p=ColMesh_GetPoly(mesh,node->left);ColVec v[3];float tri[36]={0};int j;Port_TerrainProfCount(7);
 if(p->flags&0x08000000)return ((__typeof__(*(sTdCollisionCb)) *)(sTdCollisionCb))(node,sTdCollisionCtx);
 ColMesh_GetPolyVerts(mesh,p,v,v+1,v+2);for(j=0;j<3;j++){tri[j*12]=v[j].x;tri[j*12+1]=v[j].y;tri[j*12+2]=v[j].z;tri[j*12+3]=1;}
 sTdCollisionPoly.flags=p->flags;sTdCollisionHit=0;
 {float qb[4]={sTdQueryBox->min[0],sTdQueryBox->min[2],sTdQueryBox->max[0],sTdQueryBox->max[2]};unsigned t0=Port_TerrainProfNow();int r=Port_TerrainRemeshBox(&sTdCollisionState,tri,qb,td_collision_emit,0);Port_TerrainProfAdd(1,t0);if(r)return sTdCollisionHit;}
 return ((__typeof__(*(sTdCollisionCb)) *)(sTdCollisionCb))(node,sTdCollisionCtx);
}

s32 ColMesh_WalkBox(ColMesh *mesh, ColBox *box, void *ctx, ColMeshCb cb) {
    ColNode * __ptr32 __uptr nodes;

    if (mesh->nodeCount <= 0) {
        return 0;
    }
    if (cb == 0) {
        return 0;
    }
    nodes = (ColNode * __ptr32 __uptr )(gColMeshBase + mesh->nodeOfs);

    ColBox extended;unsigned profT0=0;int prof=0;
    if(gPortTerrainStaticWalk&&gStgColMesh==mesh&&Port_TerrainSnapshot(&sTdCollisionState)){
        int i;float depth=0;for(i=0;i<sTdCollisionState.count;i++)if(sTdCollisionState.scars[i].depth>depth)depth=sTdCollisionState.scars[i].depth;
        sTdQueryBox=box;extended=*box;extended.min[1]-=depth+2;extended.max[1]+=depth+2;box=&extended;
        sTdCollisionCb=cb;sTdCollisionCtx=ctx;cb=td_collision_leaf;prof=1;profT0=Port_TerrainProfNow();({ __auto_type __r2l5 = ((unsigned)td_max(sTdQueryBox->max[0]-sTdQueryBox->min[0],sTdQueryBox->max[2]-sTdQueryBox->min[2])); Port_TerrainProfValue(9, __r2l5); });
    }

    gColWalkBox = box;
    gColWalkCb = cb;
    gColWalkCtx = ctx;
    gColWalkCount = 0;
    ColMesh_WalkNode(nodes, box, 0);

    if(prof)Port_TerrainProfAdd(2,profT0);

    return gColWalkCount;
}


s32 Col_NearEq(f32 a, f32 b, f32 eps) {
    if (__builtin_fabsf(a - b) <= eps) {
        return 1;
    }
    return 0;
}







void Col_LineLineParams(f32 *s, f32 *t, ColVec *p1, ColVec *d1, ColVec *p2, ColVec *d2) {
    ColVec diff;
    f32 a;
    f32 b;
    f32 c;
    f32 den;
    f32 inv;

    if (({ __auto_type __r2l6 = (0x8637bdp-43f); __auto_type __r2l7 = (0x800000p-23f); __auto_type __r2l8 = (Vec3_LengthSq(d1)); Col_NearEq(__r2l8, __r2l7, __r2l6); })) {
        *s = 0x0p0f;
        *t = 0x0p0f;
        return;
    }
    if (({ __auto_type __r2l9 = (0x8637bdp-43f); __auto_type __r2l10 = (0x800000p-23f); __auto_type __r2l11 = (Vec3_LengthSq(d2)); Col_NearEq(__r2l11, __r2l10, __r2l9); })) {
        *s = 0x0p0f;
        *t = 0x0p0f;
        return;
    }
    Vec4_Sub(&diff, p2, p1);
    a = Vec3_Dot(&diff, d1);
    b = Vec3_Dot(&diff, d2);
    c = Vec3_Dot(d1, d2);
    den = c * c - 0x800000p-23f;
    if (den < (-0x8637bdp-43f)) {
        inv = 0x800000p-23f / den;
        *s = (c * b - a) * inv;
        *t = (b - c * a) * inv;
    } else {
        *s = 0x0p0f;
        *t = 0x0p0f;
    }
}


s32 ColObb_Overlaps(ColObb *a, ColObb *b) {
    ColVec ha;
    ColVec hb;
    ColVec diff;
    ColMat3 R;
    ColMat3 absR;
    ColVec d;
    f32 t;
    f32 rb;
    f32 sum;
    f32 ra;

    Vec3_Copy(&ha, &a->half);
    Vec3_Copy(&hb, &b->half);
    Vec4_Sub(&diff, &a->center, &b->center);
    R.m[0][0] = Vec3_Dot(&a->axis[0], &b->axis[0]);
    R.m[0][1] = Vec3_Dot(&a->axis[0], &b->axis[1]);
    R.m[0][2] = Vec3_Dot(&a->axis[0], &b->axis[2]);
    d.x = Vec3_Dot(&a->axis[0], &diff);
    absR.m[0][0] = __builtin_fabsf(R.m[0][0]);
    absR.m[0][1] = __builtin_fabsf(R.m[0][1]);
    absR.m[0][2] = __builtin_fabsf(R.m[0][2]);
    t = __builtin_fabsf(d.x);
    rb = hb.x * absR.m[0][0] + hb.y * absR.m[0][1] + hb.z * absR.m[0][2];
    sum = ha.x + rb;
    if (t > sum) {
        return 0;
    }
    R.m[1][0] = Vec3_Dot(&a->axis[1], &b->axis[0]);
    R.m[1][1] = Vec3_Dot(&a->axis[1], &b->axis[1]);
    R.m[1][2] = Vec3_Dot(&a->axis[1], &b->axis[2]);
    d.y = Vec3_Dot(&a->axis[1], &diff);
    absR.m[1][0] = __builtin_fabsf(R.m[1][0]);
    absR.m[1][1] = __builtin_fabsf(R.m[1][1]);
    absR.m[1][2] = __builtin_fabsf(R.m[1][2]);
    t = __builtin_fabsf(d.y);
    rb = hb.x * absR.m[1][0] + hb.y * absR.m[1][1] + hb.z * absR.m[1][2];
    sum = ha.y + rb;
    if (t > sum) {
        return 0;
    }
    R.m[2][0] = Vec3_Dot(&a->axis[2], &b->axis[0]);
    R.m[2][1] = Vec3_Dot(&a->axis[2], &b->axis[1]);
    R.m[2][2] = Vec3_Dot(&a->axis[2], &b->axis[2]);
    d.z = Vec3_Dot(&a->axis[2], &diff);
    absR.m[2][0] = __builtin_fabsf(R.m[2][0]);
    absR.m[2][1] = __builtin_fabsf(R.m[2][1]);
    absR.m[2][2] = __builtin_fabsf(R.m[2][2]);
    t = __builtin_fabsf(d.z);
    rb = hb.x * absR.m[2][0] + hb.y * absR.m[2][1] + hb.z * absR.m[2][2];
    sum = ha.z + rb;
    if (t > sum) {
        return 0;
    }
    t = __builtin_fabsf(Vec3_Dot(&b->axis[0], &diff));
    ra = ha.x * absR.m[0][0] + ha.y * absR.m[1][0] + ha.z * absR.m[2][0];
    sum = ra + hb.x;
    if (t > sum) {
        return 0;
    }
    t = __builtin_fabsf(Vec3_Dot(&b->axis[1], &diff));
    ra = ha.x * absR.m[0][1] + ha.y * absR.m[1][1] + ha.z * absR.m[2][1];
    sum = ra + hb.y;
    if (t > sum) {
        return 0;
    }
    t = __builtin_fabsf(Vec3_Dot(&b->axis[2], &diff));
    ra = ha.x * absR.m[0][2] + ha.y * absR.m[1][2] + ha.z * absR.m[2][2];
    sum = ra + hb.z;
    if (t > sum) {
        return 0;
    }
    t = __builtin_fabsf(d.z * R.m[1][0] - d.y * R.m[2][0]);
    ra = ha.y * absR.m[2][0] + ha.z * absR.m[1][0];
    rb = hb.y * absR.m[0][2] + hb.z * absR.m[0][1];
    sum = ra + rb;
    if (t > sum) {
        return 0;
    }
    t = __builtin_fabsf(d.z * R.m[1][1] - d.y * R.m[2][1]);
    ra = ha.y * absR.m[2][1] + ha.z * absR.m[1][1];
    rb = hb.x * absR.m[0][2] + hb.z * absR.m[0][0];
    sum = ra + rb;
    if (t > sum) {
        return 0;
    }
    t = __builtin_fabsf(d.z * R.m[1][2] - d.y * R.m[2][2]);
    ra = ha.y * absR.m[2][2] + ha.z * absR.m[1][2];
    rb = hb.x * absR.m[0][1] + hb.y * absR.m[0][0];
    sum = ra + rb;
    if (t > sum) {
        return 0;
    }
    t = __builtin_fabsf(d.x * R.m[2][0] - d.z * R.m[0][0]);
    ra = ha.x * absR.m[2][0] + ha.z * absR.m[0][0];
    rb = hb.y * absR.m[1][2] + hb.z * absR.m[1][1];
    sum = ra + rb;
    if (t > sum) {
        return 0;
    }
    t = __builtin_fabsf(d.x * R.m[2][1] - d.z * R.m[0][1]);
    ra = ha.x * absR.m[2][1] + ha.z * absR.m[0][1];
    rb = hb.x * absR.m[1][2] + hb.z * absR.m[1][0];
    sum = ra + rb;
    if (t > sum) {
        return 0;
    }
    t = __builtin_fabsf(d.x * R.m[2][2] - d.z * R.m[0][2]);
    ra = ha.x * absR.m[2][2] + ha.z * absR.m[0][2];
    rb = hb.x * absR.m[1][1] + hb.y * absR.m[1][0];
    sum = ra + rb;
    if (t > sum) {
        return 0;
    }
    t = __builtin_fabsf(d.y * R.m[0][0] - d.x * R.m[1][0]);
    ra = ha.x * absR.m[1][0] + ha.y * absR.m[0][0];
    rb = hb.y * absR.m[2][2] + hb.z * absR.m[2][1];
    sum = ra + rb;
    if (t > sum) {
        return 0;
    }
    t = __builtin_fabsf(d.y * R.m[0][1] - d.x * R.m[1][1]);
    ra = ha.x * absR.m[1][1] + ha.y * absR.m[0][1];
    rb = hb.x * absR.m[2][2] + hb.z * absR.m[2][0];
    sum = ra + rb;
    if (t > sum) {
        return 0;
    }
    t = __builtin_fabsf(d.y * R.m[0][2] - d.x * R.m[1][2]);
    ra = ha.x * absR.m[1][2] + ha.y * absR.m[0][2];
    rb = hb.x * absR.m[2][1] + hb.y * absR.m[2][0];
    sum = ra + rb;
    if (t > sum) {
        return 0;
    }
    return 1;
}
# 712 "/src/port/build/gen/src/src/battle/col_a.c"
extern f32 D_002FEBA8[];
extern f32 Port_sqrtf(f32 x);
extern void Vec3_Normalize(ColVec *dst, ColVec *src);
# 725 "/src/port/build/gen/src/src/battle/col_a.c"
s32 ColObb_Contact(ColObb *a, ColObb *b, ColVec *normal, ColVec *point, f32 *depth) {
    ColVec diff;
    ColMat3 R;
    ColMat3 absR;
    ColVecA dA;
    ColVecA dB;
    ColVecA pA;
    ColVecA pB;
    ColVec n;
    s32 sgn[3];
    f32 s;
    f32 u;
    f32 t;
    f32 ra;
    f32 rb;
    f32 sum;
    f32 d;
    f32 len;
    f32 w;
    f32 * __ptr32 __uptr ha = &a->half.x;
    f32 * __ptr32 __uptr hb = &b->half.x;
    s32 code = -1;
    s32 i;
    s32 j;
    s32 i1;
    s32 i2;
    s32 j1;
    s32 j2;
    s32 k;
    s32 m;
    s32 eq;

    *depth = D_002FEBA8[0];
    Vec4_Sub(&diff, &b->center, &a->center);


    for (i = 0; i < 3; i++) {
        R.m[i][0] = Vec3_Dot(&a->axis[i], &b->axis[0]);
        R.m[i][1] = Vec3_Dot(&a->axis[i], &b->axis[1]);
        R.m[i][2] = Vec3_Dot(&a->axis[i], &b->axis[2]);
        dA.v[i] = Vec3_Dot(&a->axis[i], &diff);
        absR.m[i][0] = __builtin_fabsf(R.m[i][0]);
        absR.m[i][1] = __builtin_fabsf(R.m[i][1]);
        absR.m[i][2] = __builtin_fabsf(R.m[i][2]);
        t = __builtin_fabsf(dA.v[i]);
        rb = hb[0] * absR.m[i][0] + hb[1] * absR.m[i][1] + hb[2] * absR.m[i][2];
        sum = ha[i] + rb;
        d = sum - t;
        if (d < 0x0p0f) { return 0; } if (d < *depth) { *depth = d; code = (i); }
    }

    for (j = 0; j < 3; j++) {
        dB.v[j] = Vec3_Dot(&b->axis[j], &diff);
        t = __builtin_fabsf(dB.v[j]);
        ra = ha[0] * absR.m[0][j] + ha[1] * absR.m[1][j] + ha[2] * absR.m[2][j];
        sum = ra + hb[j];
        d = sum - t;
        if (d < 0x0p0f) { return 0; } if (d < *depth) { *depth = d; code = (j + 3); }
    }

    for (i = 0; i < 3; i++) {
        i1 = (i == 0) ? 1 : 0;
        i2 = (i == 2) ? 1 : 2;
        for (j = 0; j < 3; j++) {
            j1 = (j == 0) ? 1 : 0;
            j2 = (j == 2) ? 1 : 2;

            if (i == 0 && j == 0) {
                len = Port_sqrtf(R.m[0][2] * R.m[0][2] + R.m[0][1] * R.m[0][1]);
            } else {
                len = Port_sqrtf(R.m[i2][j] * R.m[i2][j] + R.m[i1][j] * R.m[i1][j]);
            }
            t = __builtin_fabsf(dA.v[i2] * R.m[i1][j] - dA.v[i1] * R.m[i2][j]);

            eq = ({ __auto_type __r2l12 = (0x8637bdp-43f); __auto_type __r2l13 = (t); __auto_type __r2l14 = (__builtin_fabsf(dB.v[j1] * R.m[i][j2] - dB.v[j2] * R.m[i][j1])); Col_NearEq(__r2l14, __r2l13, __r2l12); });
            eq |= ({ __auto_type __r2l15 = (0x8637bdp-43f); __auto_type __r2l16 = (Port_sqrtf(R.m[i][j2] * R.m[i][j2] + R.m[i][j1] * R.m[i][j1])); __auto_type __r2l17 = (len); Col_NearEq(__r2l17, __r2l16, __r2l15); });
            if (eq == 0) {
                ra = ha[i1] * absR.m[i2][j] + ha[i2] * absR.m[i1][j];
                rb = hb[j1] * absR.m[i][j2] + hb[j2] * absR.m[i][j1];
                sum = ra + rb;
                if (len == 0x0p0f) {
                    len = 0x8637bdp-43f;
                }
                d = (sum - t) / len;
                if (d != 0x0p0f) {
                    if (d < 0x0p0f) { return 0; } if (d < *depth) { *depth = d; code = (6 + i * 3 + j); }
                }
            }
        }
    }

    if (code < 3) {

        sgn[0] = (R.m[code][0] > (-0xa7c5acp-40f)) ? 1 : -1;
        sgn[1] = (R.m[code][1] > (-0xa7c5acp-40f)) ? 1 : -1;
        sgn[2] = (R.m[code][2] > (-0xa7c5acp-40f)) ? 1 : -1;
        if (!(dA.v[code] > 0x0p0f)) {
            normal->x = a->axis[code].x;
            normal->y = a->axis[code].y;
            normal->z = a->axis[code].z;
            point->x = b->center.x + sgn[0] * b->axis[0].x * hb[0] + sgn[1] * b->axis[1].x * hb[1] +
                       sgn[2] * b->axis[2].x * hb[2];
            point->y = b->center.y + sgn[0] * b->axis[0].y * hb[0] + sgn[1] * b->axis[1].y * hb[1] +
                       sgn[2] * b->axis[2].y * hb[2];
            point->z = b->center.z + sgn[0] * b->axis[0].z * hb[0] + sgn[1] * b->axis[1].z * hb[1] +
                       sgn[2] * b->axis[2].z * hb[2];
        } else {
            normal->x = -a->axis[code].x;
            normal->y = -a->axis[code].y;
            normal->z = -a->axis[code].z;
            point->x = b->center.x - sgn[0] * b->axis[0].x * hb[0] - sgn[1] * b->axis[1].x * hb[1] -
                       sgn[2] * b->axis[2].x * hb[2];
            point->y = b->center.y - sgn[0] * b->axis[0].y * hb[0] - sgn[1] * b->axis[1].y * hb[1] -
                       sgn[2] * b->axis[2].y * hb[2];
            point->z = b->center.z - sgn[0] * b->axis[0].z * hb[0] - sgn[1] * b->axis[1].z * hb[1] -
                       sgn[2] * b->axis[2].z * hb[2];
        }
    } else if (code < 6) {

        k = code - 3;
        sgn[0] = (R.m[0][k] > (-0xa7c5acp-40f)) ? 1 : -1;
        sgn[1] = (R.m[1][k] > (-0xa7c5acp-40f)) ? 1 : -1;
        sgn[2] = (R.m[2][k] > (-0xa7c5acp-40f)) ? 1 : -1;
        if (!(Vec3_Dot(&b->axis[k], &diff) > 0x0p0f)) {
            normal->x = b->axis[k].x;
            normal->y = b->axis[k].y;
            normal->z = b->axis[k].z;
            point->x = a->center.x - sgn[0] * a->axis[0].x * ha[0] - sgn[1] * a->axis[1].x * ha[1] -
                       sgn[2] * a->axis[2].x * ha[2];
            point->y = a->center.y - sgn[0] * a->axis[0].y * ha[0] - sgn[1] * a->axis[1].y * ha[1] -
                       sgn[2] * a->axis[2].y * ha[2];
            point->z = a->center.z - sgn[0] * a->axis[0].z * ha[0] - sgn[1] * a->axis[1].z * ha[1] -
                       sgn[2] * a->axis[2].z * ha[2];
        } else {
            normal->x = -b->axis[k].x;
            normal->y = -b->axis[k].y;
            normal->z = -b->axis[k].z;
            point->x = a->center.x + sgn[0] * a->axis[0].x * ha[0] + sgn[1] * a->axis[1].x * ha[1] +
                       sgn[2] * a->axis[2].x * ha[2];
            point->y = a->center.y + sgn[0] * a->axis[0].y * ha[0] + sgn[1] * a->axis[1].y * ha[1] +
                       sgn[2] * a->axis[2].y * ha[2];
            point->z = a->center.z + sgn[0] * a->axis[0].z * ha[0] + sgn[1] * a->axis[1].z * ha[1] +
                       sgn[2] * a->axis[2].z * ha[2];
        }
    } else if ((u32)(code - 6) < 9) {

        f32 sa1;
        f32 sa2;
        f32 sb1;
        f32 sb2;

        i = (code - 6) / 3;
        j = (code - 6) % 3;
        i1 = (i + 1) % 3;
        i2 = (i + 2) % 3;
        j1 = (j + 1) % 3;
        j2 = (j + 2) % 3;
        sa1 = (R.m[i2][j] < 0x0p0f) ? 1 : -1;
        sa2 = (0x0p0f < R.m[i1][j]) ? 1 : -1;
        sb1 = (R.m[i][j2] < 0x0p0f) ? 1 : -1;
        sb2 = (0x0p0f < R.m[i][j1]) ? 1 : -1;

        w = -R.m[i2][j] * dA.v[i1] + R.m[i1][j] * dA.v[i2];
        if (ha[i1] * sa1 * (-R.m[i2][j] * w) + ha[i2] * sa2 * (R.m[i1][j] * w) > (-0xa7c5acp-40f)) {
            for (m = 0; m < 3; m++) {
                pA.v[m] = (&a->center.x)[m] + -(&a->axis[i].x)[m] * ha[i] + (&a->axis[i1].x)[m] * ha[i1] * sa1 +
                          (&a->axis[i2].x)[m] * ha[i2] * sa2;
            }
        } else {
            for (m = 0; m < 3; m++) {
                pA.v[m] = (&a->center.x)[m] + -(&a->axis[i].x)[m] * ha[i] + -(&a->axis[i1].x)[m] * ha[i1] * sa1 +
                          -(&a->axis[i2].x)[m] * ha[i2] * sa2;
            }
        }

        w = -R.m[i][j2] * dB.v[j1] + R.m[i][j1] * dB.v[j2];
        if (hb[j1] * sb1 * (-R.m[i][j2] * w) + hb[j2] * sb2 * (R.m[i][j1] * w) > (-0xa7c5acp-40f)) {
            for (m = 0; m < 3; m++) {
                pB.v[m] = (&b->center.x)[m] + -(&b->axis[j].x)[m] * hb[j] + -(&b->axis[j1].x)[m] * hb[j1] * sb1 +
                          -(&b->axis[j2].x)[m] * hb[j2] * sb2;
            }
        } else {
            for (m = 0; m < 3; m++) {
                pB.v[m] = (&b->center.x)[m] + -(&b->axis[j].x)[m] * hb[j] + (&b->axis[j1].x)[m] * hb[j1] * sb1 +
                          (&b->axis[j2].x)[m] * hb[j2] * sb2;
            }
        }
        Col_LineLineParams(&s, &u, (ColVec * __ptr32 __uptr )&pA, &a->axis[i], (ColVec * __ptr32 __uptr )&pB, &b->axis[j]);
        point->x = pA.v[0] + a->axis[i].x * s;
        point->y = pA.v[1] + a->axis[i].y * s;
        point->z = pA.v[2] + a->axis[i].z * s;
        n.x = pB.v[0] + b->axis[j].x * u - point->x;
        n.y = pB.v[1] + b->axis[j].y * u - point->y;
        n.z = pB.v[2] + b->axis[j].z * u - point->z;
        Vec3_Normalize(normal, &n);
    }
    return 1;
}

                                                            ;

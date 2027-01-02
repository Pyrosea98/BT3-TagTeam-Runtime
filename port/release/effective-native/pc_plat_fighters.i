# 1 "/tmp/bt3-af-1213-gt/port/src/plat_fighters.c"
# 1 "<built-in>" 1
# 1 "<built-in>" 3
# 396 "<built-in>" 3
# 1 "<command line>" 1
# 1 "<built-in>" 2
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
  double __cdecl pow(double _X,double _Y);
  double __cdecl sqrt(double _X);
  double __cdecl ceil(double _X);
  double __cdecl floor(double _X);


  extern float __cdecl fabsf (float x);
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
  extern float __cdecl sinf(float _X);
  extern long double __cdecl sinl(long double);

  extern float __cdecl cosf(float _X);
  extern long double __cdecl cosl(long double);

  extern float __cdecl tanf(float _X);
  extern long double __cdecl tanl(long double);
  extern float __cdecl asinf(float _X);
  extern long double __cdecl asinl(long double);

  extern float __cdecl acosf (float);
  extern long double __cdecl acosl (long double);

  extern float __cdecl atanf (float);
  extern long double __cdecl atanl (long double);

  extern float __cdecl atan2f (float, float);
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



  extern float __cdecl expf(float _X);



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


  extern float __cdecl logf (float);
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


  extern float __cdecl powf(float _X,float _Y);



  extern long double __cdecl powl (long double, long double);


  extern float __cdecl sqrtf (float);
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


  extern float __cdecl ceilf (float);
  extern long double __cdecl ceill (long double);


  extern float __cdecl floorf (float);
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


  extern float __cdecl fmodf (float, float);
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
# 2 "<built-in>" 2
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







  __extension__ long long __cdecl _abs64(long long);

  extern __inline__ __attribute__((__always_inline__,__gnu_inline__)) long long __cdecl _abs64(long long x) {
    return __builtin_llabs(x);
  }


  int __cdecl atexit(void (__cdecl *)(void));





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
  int __cdecl rand(void);
  __attribute__ ((__dllimport__)) int __cdecl _set_error_mode(int _Mode);
  void __cdecl srand(unsigned int _Seed);
# 477 "/usr/x86_64-w64-mingw32/include/stdlib.h" 3
static __attribute__ ((__unused__)) __inline__ __cdecl
double __cdecl __attribute__ ((__nothrow__)) strtod(const char * __restrict__ _Str,char ** __restrict__ _EndPtr)
{
  double __cdecl __mingw_strtod (const char * __restrict__, char ** __restrict__);
  return __mingw_strtod( _Str, _EndPtr);
}

static __attribute__ ((__unused__)) __inline__ __cdecl
float __cdecl __attribute__ ((__nothrow__)) strtof(const char * __restrict__ _Str,char ** __restrict__ _EndPtr)
{
  float __cdecl __mingw_strtof (const char * __restrict__, char ** __restrict__);
  return __mingw_strtof( _Str, _EndPtr);
}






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
  void *__cdecl malloc(size_t _Size);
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


  static __attribute__ ((__unused__)) __inline__ __cdecl
  double __cdecl wcstod(const wchar_t * __restrict__ _Str,wchar_t ** __restrict__ _EndPtr){
    return __mingw_wcstod(_Str,_EndPtr);
  }
  static __attribute__ ((__unused__)) __inline__ __cdecl
  float __cdecl wcstof(const wchar_t * __restrict__ _Str,wchar_t ** __restrict__ _EndPtr){
    return __mingw_wcstof(_Str,_EndPtr);
  }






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
# 3 "<built-in>" 2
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
# 4 "<built-in>" 2
# 1 "/tmp/bt3-af-1213-gt/port/src/plat_fighters.c" 2
# 1 "port/include/tag_tournament_port.h" 1


# 1 "port/include/tag_tournament_core.h" 1


# 1 "/usr/lib/llvm-22/lib/clang/22/include/stdint.h" 1 3
# 56 "/usr/lib/llvm-22/lib/clang/22/include/stdint.h" 3
# 1 "/usr/x86_64-w64-mingw32/include/stdint.h" 1 3
# 32 "/usr/x86_64-w64-mingw32/include/stdint.h" 3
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
 int active,draft[17],draft_count,draft_pos,ready,match_armed,side_team[2],pad_route[4],member_pad[2][5],watch_pending,watch_answer;
 struct TTConfig config;struct TTTeam team[17];
};
int TT_Begin(struct TTState*,const struct TTConfig*);
void TT_Cancel(struct TTState*);
int TT_DraftTeam(const struct TTState*);
int TT_DraftPos(const struct TTState*);
int TT_DraftCount(const struct TTState*);
void TT_DraftFinish(struct TTState*);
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
 int families[1024],forms[1024],nf=0,nt=0,i,j,family,form,cost[8],nc=0;
 if(!p||!out||!seed||n<1||n>(1024*8)||ne<0||ne>5||(!exclude&&ne))return 0;
 for(i=0;i<n;i++){
  int reject=0;for(j=0;j<ne;j++)if(p[i].family==exclude[j])reject=1;
  if(reject)continue;
  for(j=0;j<nf;j++)if(families[j]==p[i].family)break;
  if(j==nf&&nf<1024)families[nf++]=p[i].family;
 }
 if(!nf)return 0;
 family=families[TT_DrawNext(seed)%(unsigned)nf];
 for(i=0;i<n;i++)if(p[i].family==family){for(j=0;j<nt;j++)if(forms[j]==p[i].character)break;if(j==nt&&nt<1024)forms[nt++]=p[i].character;}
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
int Port_TagTourDraftPos(void);
int Port_TagTourDraftCount(void);
void Port_TagTourDraftFinish(void);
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
# 2 "/tmp/bt3-af-1213-gt/port/src/plat_fighters.c" 2
# 1 "port/include/plat_beta25.h" 1







int Port_IsBeta25(void);
int Port_HasBeta25DLC(void);
int Port_Beta25FileId(int chara, int costume, int damaged, int kind);
int Port_Beta25FileIdDirect(int chara, int costume, int damaged, int kind);
int Port_Beta25HasCharacter(int chara);
int Port_Beta25CostumeCount(int chara, int *costume);
int Port_Beta25CostumeCountDirect(int chara, int *costume);
const char *Port_Beta25CharaName(int chara);
const char *Port_Beta25CharaForm(int chara);
const char *Port_Beta25NameDirect(int chara);
const char *Port_Beta25FormDirect(int chara);
long Port_Beta25EntrySize(int entry);


__attribute__((weak)) int Port_IsBeta25(void) { return 0; }
__attribute__((weak)) int Port_HasBeta25DLC(void) { return 0; }
__attribute__((weak)) int Port_Beta25FileId(int chara, int costume, int damaged, int kind) { (void)chara; (void)costume; (void)damaged; (void)kind; return -1; }
__attribute__((weak)) int Port_Beta25FileIdDirect(int chara, int costume, int damaged, int kind) { (void)chara; (void)costume; (void)damaged; (void)kind; return -1; }
__attribute__((weak)) int Port_Beta25HasCharacter(int chara) { (void)chara; return 0; }
__attribute__((weak)) int Port_Beta25CostumeCount(int chara, int *costume) { (void)chara; (void)costume; return -1; }
__attribute__((weak)) int Port_Beta25CostumeCountDirect(int chara, int *costume) { (void)chara; (void)costume; return -1; }
__attribute__((weak)) const char *Port_Beta25CharaName(int chara) { (void)chara; return ""; }
__attribute__((weak)) const char *Port_Beta25CharaForm(int chara) { (void)chara; return ""; }
__attribute__((weak)) const char *Port_Beta25NameDirect(int chara) { (void)chara; return ""; }
__attribute__((weak)) const char *Port_Beta25FormDirect(int chara) { (void)chara; return ""; }
__attribute__((weak)) long Port_Beta25EntrySize(int entry) { (void)entry; return -1; }
# 3 "/tmp/bt3-af-1213-gt/port/src/plat_fighters.c" 2
# 1 "port/include/b8_selection_rules.h" 1



# 1 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 1 3
# 84 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 3
# 1 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_header_macro.h" 1 3
# 85 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 2 3



# 1 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_ptrdiff_t.h" 1 3
# 18 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_ptrdiff_t.h" 3
typedef long long int ptrdiff_t;
# 89 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 2 3




# 1 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_size_t.h" 1 3
# 18 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_size_t.h" 3
typedef long long unsigned int size_t;
# 94 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 2 3
# 103 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 3
# 1 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_wchar_t.h" 1 3
# 104 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 2 3




# 1 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_null.h" 1 3
# 109 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 2 3
# 128 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 3
# 1 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_offsetof.h" 1 3
# 129 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 2 3
# 5 "port/include/b8_selection_rules.h" 2

static int B8CostumeCountRule(int chara,int isAlias,int *costume) {
    int n=-1;
    switch(chara) {
    case 1:case 13:case 73:n=5;break;
    case 17:case 18:case 19:n=5;break;
    case 306:n=2;break;
    case 620:case 621:case 622:case 623:n=2;break;
    case 29:case 91:n=6;break;
    case 75:case 190:case 31:case 32:case 33:n=3;break;
    case 71:case 80:case 159:case 160:case 163:case 281:n=4;break;
    case 20:n=3;break;
    case 39:case 40:case 312:case 313:case 314:case 315:case 199:case 329:n=5;break;
    case 74:case 193:n=3;break;
    case 118:case 173:n=6;break;
    case 186:n=2;break;
    case 110:n=3;break;
    case 180:n=3;break;
    case 196:n=1;break;
    case 202:if(costume&&*costume==3)*costume=2;n=3;break;
    case 122:n=2;break;
    case 59:case 54:n=2;break;
    case 52:case 166:case 149:case 53:case 249:case 172:n=1;break;
    default:if(chara==210||chara==51||isAlias)n=1;break;
    }

    if(n>0&&costume&&(*costume<0||*costume>=n))*costume=0;
    return n;
}
typedef struct {int chara;const char *text;} B8PowerTextCandidate;
static const B8PowerTextCandidate b8PowerTextCandidate[]={

 {37,"10.000M"},{65,"400.000M"},{78,"12.000"},{83,"28.000"},{119,"371"},{158,"180"},
 {60,"5T"},{63,"15M"},{186,"15M-15M"},{255,"1.500M"},{329,"10.000M"},
 {79,"1.200-1.200-1M-1.200"},{285,"1M"},{326,"8K"},{327,"8K"},{328,"35K"},{323,"800"},{324,"800"},{164,"MAX"},{194,"100B"},{201,"50B"},
 {218,"48B"},{219,"120B"},{220,"1.000B"},{221,"2.000B"},{222,"8.000B"},{223,"80.000B"},
 {224,"58B"},{225,"2.900B"},{226,"5.800B"},{229,"23.200B"},{230,"232.000B"},
 {234,"116B"},{235,"5.800B"},{238,"11.600B"},{239,"46.400B"},{241,"464.000B"},{294,"30B"},
 {261,"5.4B"},{275,"5.4B"},{276,"5.4B"},{213,"3.5B"},{245,"7B"},{247,"40MM"},
 {51,"100.000M"},{52,"5B"},{166,"10B"},{149,"40B"},
 {59,"80.000B-80.000B"},{53,"2.25B"},{249,"4.5B"},{172,"18B"},
 {54,"40.000B-40.000B"},{29,"18K-18K-24K-30K-18K"},{244,"320M"},
 {155,"320-260-310-364"},
 {67,"132-30.000-132-180"},
 {335,"40"}
};



static const char *B8PowerText(int chara){
    unsigned i;
    for(i=0;i<sizeof(b8PowerTextCandidate)/sizeof(b8PowerTextCandidate[0]);i++)
        if(b8PowerTextCandidate[i].chara==chara)return b8PowerTextCandidate[i].text;
    return ((void*)0);
}



static int B8ExploradorFormsRule(int chara,int *forms,int *count,int capacity) {
    static const int wanted[]={29,30,244};
    int missing[3],need=0,i,j,found;
    if(chara!=29||!forms||!count||*count<0||*count>capacity||capacity<0)return 0;
    for(i=0;i<3;i++){
        found=0;for(j=0;j<*count;j++)if(forms[j]==wanted[i])found=1;
        if(!found)missing[need++]=wanted[i];
    }
    if(need>capacity-*count)return 0;
    for(i=0;i<need;i++)forms[(*count)++]=missing[i];
    return 1;
}
# 4 "/tmp/bt3-af-1213-gt/port/src/plat_fighters.c" 2
# 1 "port/include/mod_power_units.h" 1




# 1 "/usr/x86_64-w64-mingw32/include/stdio.h" 1 3








# 1 "/usr/x86_64-w64-mingw32/include/corecrt_stdio_config.h" 1 3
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
# 274 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
static __attribute__ ((__unused__)) __inline__ __cdecl
__attribute__((__format__ (gnu_scanf, 2, 3))) __attribute__ ((__nonnull__ (2)))
int sscanf(const char *__source, const char *__format, ...)
{
  int __retval;
  __builtin_va_list __local_argv; __builtin_va_start( __local_argv, __format );
  __retval = __mingw_vsscanf( __source, __format, __local_argv );
  __builtin_va_end( __local_argv );
  return __retval;
}

static __attribute__ ((__unused__)) __inline__ __cdecl
__attribute__((__format__ (gnu_scanf, 1, 2))) __attribute__ ((__nonnull__ (1)))
int scanf(const char *__format, ...)
{
  int __retval;
  __builtin_va_list __local_argv; __builtin_va_start( __local_argv, __format );
  __retval = __mingw_vfscanf( (__acrt_iob_func(0)), __format, __local_argv );
  __builtin_va_end( __local_argv );
  return __retval;
}

static __attribute__ ((__unused__)) __inline__ __cdecl
__attribute__((__format__ (gnu_scanf, 2, 3))) __attribute__ ((__nonnull__ (2)))
int fscanf(FILE *__stream, const char *__format, ...)
{
  int __retval;
  __builtin_va_list __local_argv; __builtin_va_start( __local_argv, __format );
  __retval = __mingw_vfscanf( __stream, __format, __local_argv );
  __builtin_va_end( __local_argv );
  return __retval;
}



#pragma GCC diagnostic push
#pragma GCC diagnostic ignored "-Wshadow"


static __attribute__ ((__unused__)) __inline__ __cdecl
__attribute__((__format__ (gnu_scanf, 2, 0))) __attribute__ ((__nonnull__ (2)))
int vsscanf (const char *__source, const char *__format, __builtin_va_list __local_argv)
{
  return __mingw_vsscanf( __source, __format, __local_argv );
}

static __attribute__ ((__unused__)) __inline__ __cdecl
__attribute__((__format__ (gnu_scanf, 1, 0))) __attribute__ ((__nonnull__ (1)))
int vscanf(const char *__format, __builtin_va_list __local_argv)
{
  return __mingw_vfscanf( (__acrt_iob_func(0)), __format, __local_argv );
}

static __attribute__ ((__unused__)) __inline__ __cdecl
__attribute__((__format__ (gnu_scanf, 2, 0))) __attribute__ ((__nonnull__ (2)))
int vfscanf (FILE *__stream, const char *__format, __builtin_va_list __local_argv)
{
  return __mingw_vfscanf( __stream, __format, __local_argv );
}


#pragma GCC diagnostic pop





static __attribute__ ((__unused__)) __inline__ __cdecl
__attribute__((__format__ (gnu_printf, 2, 3))) __attribute__ ((__nonnull__ (2)))
int fprintf (FILE *__stream, const char *__format, ...)
{
  int __retval;
  __builtin_va_list __local_argv; __builtin_va_start( __local_argv, __format );
  __retval = __mingw_vfprintf( __stream, __format, __local_argv );
  __builtin_va_end( __local_argv );
  return __retval;
}

static __attribute__ ((__unused__)) __inline__ __cdecl
__attribute__((__format__ (gnu_printf, 1, 2))) __attribute__ ((__nonnull__ (1)))
int printf (const char *__format, ...)
{
  int __retval;
  __builtin_va_list __local_argv; __builtin_va_start( __local_argv, __format );
  __retval = __mingw_vfprintf( (__acrt_iob_func(1)), __format, __local_argv );
  __builtin_va_end( __local_argv );
  return __retval;
}
# 380 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
static __attribute__ ((__unused__)) __inline__ __cdecl
__attribute__((__format__ (gnu_printf, 2, 3))) __attribute__ ((__nonnull__ (2)))
int sprintf (char *__stream, const char *__format, ...)
{
  int __retval;
  __builtin_va_list __local_argv; __builtin_va_start( __local_argv, __format );
  __retval = __mingw_vsprintf( __stream, __format, __local_argv );
  __builtin_va_end( __local_argv );
  return __retval;
}



static __attribute__ ((__unused__)) __inline__ __cdecl
__attribute__((__format__ (gnu_printf, 2, 0))) __attribute__ ((__nonnull__ (2)))
int vfprintf (FILE *__stream, const char *__format, __builtin_va_list __local_argv)
{
  return __mingw_vfprintf( __stream, __format, __local_argv );
}

static __attribute__ ((__unused__)) __inline__ __cdecl
__attribute__((__format__ (gnu_printf, 1, 0))) __attribute__ ((__nonnull__ (1)))
int vprintf (const char *__format, __builtin_va_list __local_argv)
{
  return __mingw_vfprintf( (__acrt_iob_func(1)), __format, __local_argv );
}

static __attribute__ ((__unused__)) __inline__ __cdecl
__attribute__((__format__ (gnu_printf, 2, 0))) __attribute__ ((__nonnull__ (2)))
int vsprintf (char *__stream, const char *__format, __builtin_va_list __local_argv)
{
# 419 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  return __mingw_vsprintf( __stream, __format, __local_argv );
}
# 435 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
static __attribute__ ((__unused__)) __inline__ __cdecl
__attribute__((__format__ (gnu_printf, 3, 4))) __attribute__ ((__nonnull__ (3)))
int snprintf (char *__stream, size_t __n, const char *__format, ...)
{
  int __retval;
  __builtin_va_list __local_argv; __builtin_va_start( __local_argv, __format );
  __retval = __mingw_vsnprintf( __stream, __n, __format, __local_argv );
  __builtin_va_end( __local_argv );
  return __retval;
}



static __attribute__ ((__unused__)) __inline__ __cdecl
__attribute__((__format__ (gnu_printf, 3, 0))) __attribute__ ((__nonnull__ (3)))
int vsnprintf (char *__stream, size_t __n, const char *__format, __builtin_va_list __local_argv)
{



  return __mingw_vsnprintf( __stream, __n, __format, __local_argv );
}
# 625 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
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
# 952 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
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
# 1022 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
static __attribute__ ((__unused__)) __inline__ __cdecl
                                                     __attribute__ ((__nonnull__ (2)))
int swscanf(const wchar_t *__source, const wchar_t *__format, ...)
{
  int __retval;
  __builtin_va_list __local_argv; __builtin_va_start( __local_argv, __format );
  __retval = __mingw_vswscanf( __source, __format, __local_argv );
  __builtin_va_end( __local_argv );
  return __retval;
}

static __attribute__ ((__unused__)) __inline__ __cdecl
                                                     __attribute__ ((__nonnull__ (1)))
int wscanf(const wchar_t *__format, ...)
{
  int __retval;
  __builtin_va_list __local_argv; __builtin_va_start( __local_argv, __format );
  __retval = __mingw_vfwscanf( (__acrt_iob_func(0)), __format, __local_argv );
  __builtin_va_end( __local_argv );
  return __retval;
}

static __attribute__ ((__unused__)) __inline__ __cdecl
                                                     __attribute__ ((__nonnull__ (2)))
int fwscanf(FILE *__stream, const wchar_t *__format, ...)
{
  int __retval;
  __builtin_va_list __local_argv; __builtin_va_start( __local_argv, __format );
  __retval = __mingw_vfwscanf( __stream, __format, __local_argv );
  __builtin_va_end( __local_argv );
  return __retval;
}


static __attribute__ ((__unused__)) __inline__ __cdecl
                                                     __attribute__ ((__nonnull__ (2)))
int vswscanf (const wchar_t * __restrict__ __source, const wchar_t * __restrict__ __format, __builtin_va_list __local_argv)
{
  return __mingw_vswscanf( __source, __format, __local_argv );
}

static __attribute__ ((__unused__)) __inline__ __cdecl
                                                     __attribute__ ((__nonnull__ (1)))
int vwscanf(const wchar_t *__format, __builtin_va_list __local_argv)
{
  return __mingw_vfwscanf( (__acrt_iob_func(0)), __format, __local_argv );
}

static __attribute__ ((__unused__)) __inline__ __cdecl
                                                     __attribute__ ((__nonnull__ (2)))
int vfwscanf (FILE *__stream, const wchar_t *__format, __builtin_va_list __local_argv)
{
  return __mingw_vfwscanf( __stream, __format, __local_argv );
}




static __attribute__ ((__unused__)) __inline__ __cdecl
                                                      __attribute__ ((__nonnull__ (2)))
int fwprintf (FILE *__stream, const wchar_t *__format, ...)
{
  int __retval;
  __builtin_va_list __local_argv; __builtin_va_start( __local_argv, __format );
  __retval = __mingw_vfwprintf( __stream, __format, __local_argv );
  __builtin_va_end( __local_argv );
  return __retval;
}

static __attribute__ ((__unused__)) __inline__ __cdecl
                                                      __attribute__ ((__nonnull__ (1)))
int wprintf (const wchar_t *__format, ...)
{
  int __retval;
  __builtin_va_list __local_argv; __builtin_va_start( __local_argv, __format );
  __retval = __mingw_vfwprintf( (__acrt_iob_func(1)), __format, __local_argv );
  __builtin_va_end( __local_argv );
  return __retval;
}

static __attribute__ ((__unused__)) __inline__ __cdecl
                                                      __attribute__ ((__nonnull__ (2)))
int vfwprintf (FILE *__stream, const wchar_t *__format, __builtin_va_list __local_argv)
{
  return __mingw_vfwprintf( __stream, __format, __local_argv );
}

static __attribute__ ((__unused__)) __inline__ __cdecl
                                                      __attribute__ ((__nonnull__ (1)))
int vwprintf (const wchar_t *__format, __builtin_va_list __local_argv)
{
  return __mingw_vfwprintf( (__acrt_iob_func(1)), __format, __local_argv );
}
# 1130 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
static __attribute__ ((__unused__)) __inline__ __cdecl
                                                      __attribute__ ((__nonnull__ (3)))
int snwprintf (wchar_t *__stream, size_t __n, const wchar_t *__format, ...)
{
  int __retval;
  __builtin_va_list __local_argv; __builtin_va_start( __local_argv, __format );
  __retval = __mingw_vsnwprintf( __stream, __n, __format, __local_argv );
  __builtin_va_end( __local_argv );
  return __retval;
}



static __attribute__ ((__unused__)) __inline__ __cdecl
                                                      __attribute__ ((__nonnull__ (3)))
int vsnwprintf (wchar_t *__stream, size_t __n, const wchar_t *__format, __builtin_va_list __local_argv)
{



  return __mingw_vsnwprintf( __stream, __n, __format, __local_argv );
}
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
# 1401 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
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
# 6 "port/include/mod_power_units.h" 2
# 1 "/usr/x86_64-w64-mingw32/include/string.h" 1 3
# 45 "/usr/x86_64-w64-mingw32/include/string.h" 3
  __attribute__ ((__dllimport__)) void *__cdecl _memccpy(void *_Dst,const void *_Src,int _Val,size_t _MaxCount);
                void *__cdecl memchr(const void *_Buf ,int _Val,size_t _MaxCount);
  __attribute__ ((__dllimport__)) int __cdecl _memicmp(const void *_Buf1,const void *_Buf2,size_t _Size);
  __attribute__ ((__dllimport__)) int __cdecl _memicmp_l(const void *_Buf1,const void *_Buf2,size_t _Size,_locale_t _Locale);
  int __cdecl memcmp(const void *_Buf1,const void *_Buf2,size_t _Size);
  void * __cdecl memcpy(void * __restrict__ _Dst,const void * __restrict__ _Src,size_t _Size) ;
  __declspec(dllimport) errno_t __cdecl memcpy_s (void *_dest,size_t _numberOfElements,const void *_src,size_t _count);
  void * __cdecl mempcpy (void *_Dst, const void *_Src, size_t _Size);
  void * __cdecl memset(void *_Dst,int _Val,size_t _Size);

  void * __cdecl memccpy(void *_Dst,const void *_Src,int _Val,size_t _Size) ;
  int __cdecl memicmp(const void *_Buf1,const void *_Buf2,size_t _Size) ;


  char * __cdecl _strset(char *_Str,int _Val) ;
  char * __cdecl _strset_l(char *_Str,int _Val,_locale_t _Locale) ;
  char * __cdecl strcpy(char * __restrict__ _Dest,const char * __restrict__ _Source);
  char * __cdecl strcat(char * __restrict__ _Dest,const char * __restrict__ _Source);
  int __cdecl strcmp(const char *_Str1,const char *_Str2);
  size_t __cdecl strlen(const char *_Str);
  size_t __cdecl strnlen(const char *_Str,size_t _MaxCount);
  void *__cdecl memmove(void *_Dst,const void *_Src,size_t _Size) ;
  __attribute__ ((__dllimport__)) char *__cdecl _strdup(const char *_Src);
                char *__cdecl strchr(const char *_Str,int _Val);
  __attribute__ ((__dllimport__)) int __cdecl _stricmp(const char *_Str1,const char *_Str2);
  __attribute__ ((__dllimport__)) int __cdecl _strcmpi(const char *_Str1,const char *_Str2);
  __attribute__ ((__dllimport__)) int __cdecl _stricmp_l(const char *_Str1,const char *_Str2,_locale_t _Locale);
  int __cdecl strcoll(const char *_Str1,const char *_Str2);
  __attribute__ ((__dllimport__)) int __cdecl _strcoll_l(const char *_Str1,const char *_Str2,_locale_t _Locale);
  __attribute__ ((__dllimport__)) int __cdecl _stricoll(const char *_Str1,const char *_Str2);
  __attribute__ ((__dllimport__)) int __cdecl _stricoll_l(const char *_Str1,const char *_Str2,_locale_t _Locale);
  __attribute__ ((__dllimport__)) int __cdecl _strncoll (const char *_Str1,const char *_Str2,size_t _MaxCount);
  __attribute__ ((__dllimport__)) int __cdecl _strncoll_l(const char *_Str1,const char *_Str2,size_t _MaxCount,_locale_t _Locale);
  __attribute__ ((__dllimport__)) int __cdecl _strnicoll (const char *_Str1,const char *_Str2,size_t _MaxCount);
  __attribute__ ((__dllimport__)) int __cdecl _strnicoll_l(const char *_Str1,const char *_Str2,size_t _MaxCount,_locale_t _Locale);
  size_t __cdecl strcspn(const char *_Str,const char *_Control);
  __attribute__ ((__dllimport__)) char *__cdecl _strerror(const char *_ErrMsg) ;
  char *__cdecl strerror(int) ;
  __attribute__ ((__dllimport__)) char *__cdecl _strlwr(char *_String) ;
  char *strlwr_l(char *_String,_locale_t _Locale) ;
  char *__cdecl strncat(char * __restrict__ _Dest,const char * __restrict__ _Source,size_t _Count) ;
  int __cdecl strncmp(const char *_Str1,const char *_Str2,size_t _MaxCount);
  __attribute__ ((__dllimport__)) int __cdecl _strnicmp(const char *_Str1,const char *_Str2,size_t _MaxCount);
  __attribute__ ((__dllimport__)) int __cdecl _strnicmp_l(const char *_Str1,const char *_Str2,size_t _MaxCount,_locale_t _Locale);
  char *strncpy(char * __restrict__ _Dest,const char * __restrict__ _Source,size_t _Count) ;
  __attribute__ ((__dllimport__)) char *__cdecl _strnset(char *_Str,int _Val,size_t _MaxCount) ;
  __attribute__ ((__dllimport__)) char *__cdecl _strnset_l(char *str,int c,size_t count,_locale_t _Locale) ;
                char *__cdecl strpbrk(const char *_Str,const char *_Control);
                char *__cdecl strrchr(const char *_Str,int _Ch);
  __attribute__ ((__dllimport__)) char *__cdecl _strrev(char *_Str);
  size_t __cdecl strspn(const char *_Str,const char *_Control);
                char *__cdecl strstr(const char *_Str,const char *_SubStr);
  char *__cdecl strtok(char * __restrict__ _Str,const char * __restrict__ _Delim) ;


  char *strtok_r(char * __restrict__ _Str, const char * __restrict__ _Delim, char ** __restrict__ __last);

  __attribute__ ((__dllimport__)) char *__cdecl _strupr(char *_String) ;
  __attribute__ ((__dllimport__)) char *_strupr_l(char *_String,_locale_t _Locale) ;
  size_t __cdecl strxfrm(char * __restrict__ _Dst,const char * __restrict__ _Src,size_t _MaxCount);
  __attribute__ ((__dllimport__)) size_t __cdecl _strxfrm_l(char * __restrict__ _Dst,const char * __restrict__ _Src,size_t _MaxCount,_locale_t _Locale);


  char *__cdecl strdup(const char *_Src) ;
  int __cdecl strcmpi(const char *_Str1,const char *_Str2) ;
  int __cdecl stricmp(const char *_Str1,const char *_Str2) ;
  char *__cdecl strlwr(char *_Str) ;
  int __cdecl strnicmp(const char *_Str1,const char *_Str,size_t _MaxCount) ;
  int __cdecl strncasecmp (const char *, const char *, size_t);
  int __cdecl strcasecmp (const char *, const char *);







  char *__cdecl strnset(char *_Str,int _Val,size_t _MaxCount) ;
  char *__cdecl strrev(char *_Str) ;
  char *__cdecl strset(char *_Str,int _Val) ;
  char *__cdecl strupr(char *_Str) ;





  __attribute__ ((__dllimport__)) wchar_t *__cdecl _wcsdup(const wchar_t *_Str);
  wchar_t *__cdecl wcscat(wchar_t * __restrict__ _Dest,const wchar_t * __restrict__ _Source) ;
                wchar_t *__cdecl wcschr(const wchar_t *_Str,wchar_t _Ch);
  int __cdecl wcscmp(const wchar_t *_Str1,const wchar_t *_Str2);
  wchar_t *__cdecl wcscpy(wchar_t * __restrict__ _Dest,const wchar_t * __restrict__ _Source) ;
  size_t __cdecl wcscspn(const wchar_t *_Str,const wchar_t *_Control);
  size_t __cdecl wcslen(const wchar_t *_Str);
  size_t __cdecl wcsnlen(const wchar_t *_Src,size_t _MaxCount);
  wchar_t *wcsncat(wchar_t * __restrict__ _Dest,const wchar_t * __restrict__ _Source,size_t _Count) ;
  int __cdecl wcsncmp(const wchar_t *_Str1,const wchar_t *_Str2,size_t _MaxCount);
  wchar_t *wcsncpy(wchar_t * __restrict__ _Dest,const wchar_t * __restrict__ _Source,size_t _Count) ;
  wchar_t *__cdecl _wcsncpy_l(wchar_t * __restrict__ _Dest,const wchar_t * __restrict__ _Source,size_t _Count,_locale_t _Locale) ;
                wchar_t *__cdecl wcspbrk(const wchar_t *_Str,const wchar_t *_Control);
                wchar_t *__cdecl wcsrchr(const wchar_t *_Str,wchar_t _Ch);
  size_t __cdecl wcsspn(const wchar_t *_Str,const wchar_t *_Control);
                wchar_t *__cdecl wcsstr(const wchar_t *_Str,const wchar_t *_SubStr);
  wchar_t *__cdecl wcstok(wchar_t * __restrict__ _Str,const wchar_t * __restrict__ _Delim) ;
  __attribute__ ((__dllimport__)) wchar_t *__cdecl _wcserror(int _ErrNum) ;
  __attribute__ ((__dllimport__)) wchar_t *__cdecl __wcserror(const wchar_t *_Str) ;
  __attribute__ ((__dllimport__)) int __cdecl _wcsicmp(const wchar_t *_Str1,const wchar_t *_Str2);
  __attribute__ ((__dllimport__)) int __cdecl _wcsicmp_l(const wchar_t *_Str1,const wchar_t *_Str2,_locale_t _Locale);
  __attribute__ ((__dllimport__)) int __cdecl _wcsnicmp(const wchar_t *_Str1,const wchar_t *_Str2,size_t _MaxCount);
  __attribute__ ((__dllimport__)) int __cdecl _wcsnicmp_l(const wchar_t *_Str1,const wchar_t *_Str2,size_t _MaxCount,_locale_t _Locale);
  __attribute__ ((__dllimport__)) wchar_t *__cdecl _wcsnset(wchar_t *_Str,wchar_t _Val,size_t _MaxCount) ;
  __attribute__ ((__dllimport__)) wchar_t *__cdecl _wcsrev(wchar_t *_Str);
  __attribute__ ((__dllimport__)) wchar_t *__cdecl _wcsset(wchar_t *_Str,wchar_t _Val) ;
  __attribute__ ((__dllimport__)) wchar_t *__cdecl _wcslwr(wchar_t *_String) ;
  __attribute__ ((__dllimport__)) wchar_t *_wcslwr_l(wchar_t *_String,_locale_t _Locale) ;
  __attribute__ ((__dllimport__)) wchar_t *__cdecl _wcsupr(wchar_t *_String) ;
  __attribute__ ((__dllimport__)) wchar_t *_wcsupr_l(wchar_t *_String,_locale_t _Locale) ;
  size_t __cdecl wcsxfrm(wchar_t * __restrict__ _Dst,const wchar_t * __restrict__ _Src,size_t _MaxCount);
  __attribute__ ((__dllimport__)) size_t __cdecl _wcsxfrm_l(wchar_t * __restrict__ _Dst,const wchar_t * __restrict__ _Src,size_t _MaxCount,_locale_t _Locale);
  int __cdecl wcscoll(const wchar_t *_Str1,const wchar_t *_Str2);
  __attribute__ ((__dllimport__)) int __cdecl _wcscoll_l(const wchar_t *_Str1,const wchar_t *_Str2,_locale_t _Locale);
  __attribute__ ((__dllimport__)) int __cdecl _wcsicoll(const wchar_t *_Str1,const wchar_t *_Str2);
  __attribute__ ((__dllimport__)) int __cdecl _wcsicoll_l(const wchar_t *_Str1,const wchar_t *_Str2,_locale_t _Locale);
  __attribute__ ((__dllimport__)) int __cdecl _wcsncoll(const wchar_t *_Str1,const wchar_t *_Str2,size_t _MaxCount);
  __attribute__ ((__dllimport__)) int __cdecl _wcsncoll_l(const wchar_t *_Str1,const wchar_t *_Str2,size_t _MaxCount,_locale_t _Locale);
  __attribute__ ((__dllimport__)) int __cdecl _wcsnicoll(const wchar_t *_Str1,const wchar_t *_Str2,size_t _MaxCount);
  __attribute__ ((__dllimport__)) int __cdecl _wcsnicoll_l(const wchar_t *_Str1,const wchar_t *_Str2,size_t _MaxCount,_locale_t _Locale);


  wchar_t *__cdecl wcsdup(const wchar_t *_Str) ;

  int __cdecl wcsicmp(const wchar_t *_Str1,const wchar_t *_Str2) ;
  int __cdecl wcsnicmp(const wchar_t *_Str1,const wchar_t *_Str2,size_t _MaxCount) ;
  wchar_t *__cdecl wcsnset(wchar_t *_Str,wchar_t _Val,size_t _MaxCount) ;
  wchar_t *__cdecl wcsrev(wchar_t *_Str) ;
  wchar_t *__cdecl wcsset(wchar_t *_Str,wchar_t _Val) ;
  wchar_t *__cdecl wcslwr(wchar_t *_Str) ;
  wchar_t *__cdecl wcsupr(wchar_t *_Str) ;
  int __cdecl wcsicoll(const wchar_t *_Str1,const wchar_t *_Str2) ;







# 1 "/usr/x86_64-w64-mingw32/include/sec_api/string_s.h" 1 3








# 1 "/usr/x86_64-w64-mingw32/include/string.h" 1 3
# 10 "/usr/x86_64-w64-mingw32/include/sec_api/string_s.h" 2 3
# 24 "/usr/x86_64-w64-mingw32/include/sec_api/string_s.h" 3
  __attribute__ ((__dllimport__)) errno_t __cdecl _strset_s(char *_Dst,size_t _DstSize,int _Value);
  __attribute__ ((__dllimport__)) errno_t __cdecl _strerror_s(char *_Buf,size_t _SizeInBytes,const char *_ErrMsg);
  __declspec(dllimport) errno_t __cdecl strerror_s(char *_Buf,size_t _SizeInBytes,int _ErrNum);
  __attribute__ ((__dllimport__)) errno_t __cdecl _strlwr_s(char *_Str,size_t _Size);
  __attribute__ ((__dllimport__)) errno_t __cdecl _strlwr_s_l(char *_Str,size_t _Size,_locale_t _Locale);
  __attribute__ ((__dllimport__)) errno_t __cdecl _strnset_s(char *_Str,size_t _Size,int _Val,size_t _MaxCount);
  __attribute__ ((__dllimport__)) errno_t __cdecl _strupr_s(char *_Str,size_t _Size);
  __attribute__ ((__dllimport__)) errno_t __cdecl _strupr_s_l(char *_Str,size_t _Size,_locale_t _Locale);

  __attribute__ ((__dllimport__)) errno_t __cdecl strncat_s(char *_Dst,size_t _DstSizeInChars,const char *_Src,size_t _MaxCount);
  __attribute__ ((__dllimport__)) errno_t __cdecl _strncat_s_l(char *_Dst,size_t _DstSizeInChars,const char *_Src,size_t _MaxCount,_locale_t _Locale);
  __attribute__ ((__dllimport__)) errno_t __cdecl strcpy_s(char *_Dst, rsize_t _SizeInBytes, const char *_Src);

  __attribute__ ((__dllimport__)) errno_t __cdecl strncpy_s(char *_Dst, size_t _DstSizeInChars, const char *_Src, size_t _MaxCount);

  __attribute__ ((__dllimport__)) errno_t __cdecl _strncpy_s_l(char *_Dst, size_t _DstSizeInChars, const char *_Src, size_t _MaxCount, _locale_t _Locale);
                                                                                                                                         ;
  __attribute__ ((__dllimport__)) char *__cdecl strtok_s(char *_Str,const char *_Delim,char **_Context);
  __attribute__ ((__dllimport__)) char *__cdecl _strtok_s_l(char *_Str,const char *_Delim,char **_Context,_locale_t _Locale);
  __attribute__ ((__dllimport__)) errno_t __cdecl strcat_s(char *_Dst, rsize_t _SizeInBytes, const char * _Src);


  __declspec(dllimport) errno_t __cdecl memmove_s(void *_dest,size_t _numberOfElements,const void *_src,size_t _count);


  __attribute__ ((__dllimport__)) wchar_t *__cdecl wcstok_s(wchar_t *_Str,const wchar_t *_Delim,wchar_t **_Context);
  __attribute__ ((__dllimport__)) errno_t __cdecl _wcserror_s(wchar_t *_Buf,size_t _SizeInWords,int _ErrNum);
  __attribute__ ((__dllimport__)) errno_t __cdecl __wcserror_s(wchar_t *_Buffer,size_t _SizeInWords,const wchar_t *_ErrMsg);
  __attribute__ ((__dllimport__)) errno_t __cdecl _wcsnset_s(wchar_t *_Dst,size_t _DstSizeInWords,wchar_t _Val,size_t _MaxCount);
  __attribute__ ((__dllimport__)) errno_t __cdecl _wcsset_s(wchar_t *_Str,size_t _SizeInWords,wchar_t _Val);
  __attribute__ ((__dllimport__)) errno_t __cdecl _wcslwr_s(wchar_t *_Str,size_t _SizeInWords);

  __attribute__ ((__dllimport__)) errno_t __cdecl _wcslwr_s_l(wchar_t *_Str,size_t _SizeInWords,_locale_t _Locale);

  __attribute__ ((__dllimport__)) errno_t __cdecl _wcsupr_s(wchar_t *_Str,size_t _Size);

  __attribute__ ((__dllimport__)) errno_t __cdecl _wcsupr_s_l(wchar_t *_Str,size_t _Size,_locale_t _Locale);


  __attribute__ ((__dllimport__)) errno_t __cdecl wcscpy_s(wchar_t *_Dst, rsize_t _SizeInWords, const wchar_t *_Src);

  __attribute__ ((__dllimport__)) errno_t __cdecl wcscat_s(wchar_t * _Dst, rsize_t _SizeInWords, const wchar_t *_Src);


  __attribute__ ((__dllimport__)) errno_t __cdecl wcsncat_s(wchar_t *_Dst,size_t _DstSizeInChars,const wchar_t *_Src,size_t _MaxCount);
  __attribute__ ((__dllimport__)) errno_t __cdecl _wcsncat_s_l(wchar_t *_Dst,size_t _DstSizeInChars,const wchar_t *_Src,size_t _MaxCount,_locale_t _Locale);
  __attribute__ ((__dllimport__)) errno_t __cdecl wcsncpy_s(wchar_t *_Dst, size_t _DstSizeInChars, const wchar_t *_Src, size_t _MaxCount);
                                                                                                                        ;
  __attribute__ ((__dllimport__)) errno_t __cdecl _wcsncpy_s_l(wchar_t *_Dst, size_t _DstSizeInChars, const wchar_t *_Src, size_t _MaxCount, _locale_t _Locale);
                                                                                                                                               ;
  __attribute__ ((__dllimport__)) wchar_t *__cdecl _wcstok_s_l(wchar_t *_Str,const wchar_t *_Delim,wchar_t **_Context,_locale_t _Locale);
  __attribute__ ((__dllimport__)) errno_t __cdecl _wcsset_s_l(wchar_t *_Str,size_t _SizeInChars,unsigned int _Val,_locale_t _Locale);
  __attribute__ ((__dllimport__)) errno_t __cdecl _wcsnset_s_l(wchar_t *_Str,size_t _SizeInChars,unsigned int _Val, size_t _Count,_locale_t _Locale);

  extern __inline__ __attribute__((__always_inline__,__gnu_inline__)) size_t __cdecl wcsnlen_s(const wchar_t * _src, size_t _count) {
    return _src ? wcsnlen(_src, _count) : 0;
  }
# 191 "/usr/x86_64-w64-mingw32/include/string.h" 2 3
# 7 "port/include/mod_power_units.h" 2

static long long PU_BUnit(int id,int costume){(void)id;(void)costume;return 1000000000000LL;}
static long long PU_Parse(const char*s,long long bunit){
 const char*p,*q;long long whole=0,fraction=0,scale=1,mult=1,answer;int digits=0,frac=0,k;char suffix[6];
 if(!s)return 0;while(*s==' ')s++;
 if(!strcmp(s,"\xe2\x88\x9e"))return 9223372036854775807LL;
 if((s[0]=='M'||s[0]=='m')&&(s[1]=='A'||s[1]=='a')&&(s[2]=='X'||s[2]=='x')){const char*t=s+3;while(*t==' ')t++;if(!*t)return 9223372036854775807LL;}
 for(p=s;*p;p++){
  if(*p>='0'&&*p<='9'){
   int v=*p-'0';digits++;
   if(frac){if(scale<1000000000LL){fraction=fraction*10+v;scale*=10;}}
   else {if(whole>(9223372036854775807LL -v)/10)return 0;whole=whole*10+v;}
  }else if(*p=='.'||*p==','){
   if(frac)return 0;
   for(q=p+1,k=0;q[k]>='0'&&q[k]<='9';k++){}
   if(k==3)continue;frac=1;
  }else break;
 }
 if(!digits)return 0;while(*p==' ')p++;
 for(k=0;k<5&&p[k];k++){char c=p[k];suffix[k]=(c>='A'&&c<='Z')?c-'A'+'a':c;}suffix[k]=0;
 if(!strcmp(suffix,"k")||!strcmp(suffix,"mil"))mult=1000LL;
 else if(!strcmp(suffix,"m"))mult=1000000LL;
 else if(!strcmp(suffix,"mm")||!strcmp(suffix,"g"))mult=1000000000LL;
 else if(!strcmp(suffix,"b"))mult=bunit;
 else if(!strcmp(suffix,"t"))mult=1000000000000000000LL;
 else if(!strcmp(suffix,"p"))mult=1000000000000000LL;
 else if(!strcmp(suffix,"e"))mult=1000000000000000000LL;
 else if(*suffix)return 0;
 if(whole>9223372036854775807LL/mult)return 0;answer=whole*mult;

 if(scale>1){long long f=(mult>=scale)?fraction*(mult/scale):fraction/(scale/mult);if(answer>9223372036854775807LL -f)return 0;answer+=f;}
 return answer;
}
# 1 "port/include/mod_power_ratio.h" 1



static int PU_AtLeastPercent(long long value,long long reference,int percent){
 unsigned long long threshold;
 if(value<0||reference<=0||percent<0||percent>150)return 0;
 threshold=(unsigned long long)(reference/100)*(unsigned)percent+
           ((unsigned long long)(reference%100)*(unsigned)percent+99)/100;
 return (unsigned long long)value>=threshold;
}
# 41 "port/include/mod_power_units.h" 2

static void PU_FormatInteger(long long value, char *out, size_t cap) {
    char digits[24], grouped[32];
    size_t i, n, at = 0;
    snprintf(digits, sizeof(digits), "%lld", value);
    n = strlen(digits);
    for (i = 0; i < n; i++) {
        if (i > (digits[0] == '-' ? 1u : 0u) && (n - i) % 3 == 0)
            grouped[at++] = ' ';
        grouped[at++] = digits[i];
    }
    grouped[at] = 0;
    snprintf(out, cap, "%s", grouped);
}



static void PU_Format(long long value, char *out, size_t cap, int spanish) {
    static const long long units[] = {
        1000000000000000000LL, 1000000000000LL, 1000000000LL, 1000000LL
    };
    static const char *const suffix[] = {"T", "B", "MM", "M"};
    size_t i;

    for (i = 0; i < sizeof(units) / sizeof(units[0]); i++) {
        long long unit = units[i];
        long long remainder;
        char whole[32];
        if (value < unit)
            continue;
        remainder = value % unit;
        if (remainder % (unit / 1000) != 0)
            break;
        PU_FormatInteger(value / unit, whole, sizeof(whole));
        if (remainder) {
            char fraction[8];
            size_t n;
            snprintf(fraction, sizeof(fraction), "%03d", (int)(remainder / (unit / 1000)));
            n = strlen(fraction);
            while (n > 0 && fraction[n - 1] == '0')
                fraction[--n] = 0;
            snprintf(out, cap, "%s%c%s %s", whole, spanish ? ',' : '.', fraction, suffix[i]);
        } else {
            snprintf(out, cap, "%s %s", whole, suffix[i]);
        }
        return;
    }
    PU_FormatInteger(value, out, cap);
}
# 5 "/tmp/bt3-af-1213-gt/port/src/plat_fighters.c" 2
# 1 "port/include/mod_power_display.h" 1



# 1 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 1 3
# 88 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 3
# 1 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_ptrdiff_t.h" 1 3
# 89 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 2 3




# 1 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_size_t.h" 1 3
# 94 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 2 3
# 103 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 3
# 1 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_wchar_t.h" 1 3
# 104 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 2 3
# 128 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 3
# 1 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_offsetof.h" 1 3
# 129 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 2 3
# 5 "port/include/mod_power_display.h" 2




const char *Port_CharaPower(int chara, int costume);
int Port_CharaPowerText(int chara, int costume, unsigned short *out, int cap);
void Port_FormatPowerInteger(long long value, char *out, size_t cap);

const char *Port_Beta8CostumeLabel(int chara, int costume, int es);
# 6 "/tmp/bt3-af-1213-gt/port/src/plat_fighters.c" 2
# 1 "port/include/mod_multiverse.h" 1







typedef struct {
    int id;
    int mtSlot;
    int voiceDonor;
    int costumes;
    const char *name;
    const char *power;
    int hp, ki, unk8, blast;
    int owner;
} MultiverseCharInfo;

static const MultiverseCharInfo kMultiverseChars[(522 - 451 + 1)] = {

    { 451, 3, 3, 5, "Goku (U.18)", "150M", 150000, 80000, 100000, 6, -1 },
    { 452, 4, 3, 5, "Goku (U.18) Super Saiyajin", "7.5MM", 270000, 80000, 100000, 6, 451 },
    { 453, 5, 3, 5, "Goku (U.18) Super Saiyajin 2", "15MM", 290000, 90000, 100000, 6, 451 },
    { 454, 6, 3, 5, "Goku (U.18) Super Saiyajin 3", "60MM", 380000, 100000, 100000, 7, 451 },
    { 455, 0, 3, 5, "Goku (U.18) Kaioken x20", "3MM", 240000, 100000, 100000, 7, 451 },
    { 456, 66, 3, 5, "Goku (U.18) Control Total", "250MM", 550000, 100000, 100000, 7, 451 },

    { 457, 34, 73, 5, "Vegeta (U.18)", "150M", 160000, 80000, 100000, 6, -1 },
    { 458, 35, 73, 5, "Vegeta (U.18) Super Saiyajin", "7.5MM", 270000, 80000, 100000, 6, 457 },
    { 459, 36, 73, 5, "Vegeta (U.18) Super Saiyajin 2", "15MM", 290000, 90000, 100000, 6, 457 },
    { 460, 79, 73, 5, "Vegeta (U.18) Super Saiyajin 3", "60MM", 380000, 100000, 100000, 7, 457 },
    { 461, 82, 73, 5, "Vegeta (U.18) Control Total", "250MM", 550000, 100000, 100000, 7, 457 },

    { 462, 23, 23, 3, "Piccolo (U.16/18)", "8MM", 270000, 90000, 100000, 6, -1 },

    { 463, 64, 64, 4, "Uub (U.18)", "100M", 150000, 80000, 100000, 6, -1 },
    { 464, 65, 64, 4, "Uub (U.18) Kaioken Trascendental","100MM", 440000, 100000, 100000, 7, 463 },

    { 465, 63, 63, 3, "Pan (U.18)", "15M", 120000, 60000, 100000, 5, -1 },
    { 466, 157, 63, 2, "Pan (U.18) Super Saiyajin", "750M", 195000, 80000, 100000, 6, 465 },
    { 467, 57, 63, 4, "Pan (U.16)", "15M", 120000, 60000, 100000, 5, -1 },
    { 468, 146, 63, 2, "Pan (U.16) Super Saiyajin", "750M", 195000, 80000, 100000, 6, 467 },

    { 469, 117, 117, 4, "Videl (U.16/18)", "140", 40000, 40000, 100000, 3, -1 },

    { 470, 51, 51, 4, "Vegetto (U.16)", "160MM", 495000, 100000, 100000, 7, -1 },
    { 471, 52, 51, 4, "Vegetto (U.16) Super Saiyajin", "8B", 875000, 100000, 100000, 7, 470 },
    { 472, 53, 51, 2, "Vegetto (U.16) Super Saiyajin 2", "16B", 910000, 100000, 100000, 7, 470 },
    { 473, 54, 51, 3, "Vegetto (U.16) Super Saiyajin 3", "64B", 980000, 100000, 100000, 7, 470 },

    { 474, 17, 17, 4, "Gohan (U.20)", "100M", 150000, 80000, 100000, 6, -1 },
    { 475, 18, 17, 4, "Gohan (U.20) Super Saiyajin", "5MM", 260000, 80000, 100000, 6, 474 },
    { 476, 19, 17, 4, "Gohan (U.20) Super Saiyajin 2", "10MM", 280000, 90000, 100000, 6, 474 },
    { 477, 21, 17, 4, "Gohan (U.20) Definitivo", "100MM", 440000, 100000, 100000, 7, 474 },

    { 478, 7, 63, 3, "Son Bra (U.16)", "40MM", 350000, 100000, 100000, 6, -1 },
    { 479, 8, 63, 3, "Son Bra (U.16) Super Saiyajin", "2B", 795000, 100000, 100000, 7, 478 },
    { 480, 9, 63, 2, "Son Bra (U.16) Super Saiyajin 2", "4B", 835000, 100000, 100000, 7, 478 },
    { 481, 10, 63, 3, "Majin Bra (U.16)", "5B", 850000, 100000, 100000, 7, -1 },

    { 482, 1, 46, 7, "Goten (U.16/18)", "2.4M", 110000, 80000, 100000, 5, -1 },
    { 483, 2, 46, 7, "Goten (U.16/18) Super Saiyajin", "120M", 160000, 80000, 100000, 6, 482 },
    { 484, 41, 44, 7, "Trunks (U.16/18)", "2.4M", 110000, 80000, 100000, 5, -1 },
    { 485, 42, 44, 7, "Trunks (U.16/18) Super Saiyajin", "120M", 160000, 80000, 100000, 6, 484 },
    { 486, 48, 48, 3, "Gotenks (U.16/18)", "240M", 170000, 90000, 100000, 6, -1 },
    { 487, 49, 48, 3, "Gotenks (U.16/18) Super Saiyajin","12MM", 280000, 100000, 100000, 6, 486 },
    { 488, 50, 48, 3, "Gotenks (U.16/18) Super Saiyajin 3","96MM", 435000, 100000, 100000, 7, 486 },

    { 489, 25, 12, 8, "Mestre Kuririn (U.9)", "1.5M", 100000, 60000, 100000, 5, -1 },
    { 490, 26, 11, 8, "Android Yamcha (U.9)", "3MM", 240000, 90000, 100000, 6, -1 },
    { 491, 27, 14, 8, "Tenshinhan (U.9)", "135M", 155000, 80000, 100000, 5, -1 },

    { 492, 73, 71, 4, "Bardock (U.3)", "15M", 120000, 70000, 100000, 5, -1 },
    { 493, 74, 71, 4, "Bardock (U.3) Super Saiyajin", "750M", 195000, 85000, 100000, 6, 492 },
    { 494, 86, 71, 2, "Bardock (U.3) Super Saiyajin 2", "1.5MM", 240000, 100000, 100000, 6, 492 },

    { 495, 62, 151, 4, "Tapion (U.3)", "1M", 140000, 60000, 100000, 5, -1 },
    { 496, 124, 151, 2, "Tapion (U.3) Modo Hildegarn", "85MM", 420000, 100000, 100000, 7, 495 },

    { 497, 155, 23, 4, "Piccolo Daimaoh (U.3)", "200M", 165000, 80000, 100000, 6, -1 },
    { 498, 22, 23, 4, "Piccolo Daimaoh (Kamisama Abs.)", "600M", 190000, 80000, 100000, 6, 497 },

    { 499, 31, 29, 3, "Principe Vegeta (U.13)", "70M", 150000, 80000, 100000, 5, -1 },
    { 500, 32, 29, 3, "Principe Vegeta (U.13) SSJ", "3.5MM", 245000, 90000, 100000, 6, 499 },
    { 501, 33, 29, 3, "Principe Vegeta (U.13) SSJ2", "7MM", 270000, 100000, 100000, 6, 499 },
    { 502, 38, 29, 3, "Principe Vegeta (U.13) SSJ3", "28MM", 320000, 100000, 100000, 7, 499 },
    { 503, 80, 75, 2, "Nappa (U.13)", "6M", 120000, 80000, 100000, 5, -1 },
    { 504, 77, 77, 3, "Raditz (U.13)", "5M", 110000, 70000, 100000, 5, -1 },
    { 505, 72, 77, 4, "Raditz (U.13) Potencial Liberado","5MM", 260000, 90000, 100000, 6, 504 },
    { 506, 121, 3, 5, "Kakarotto (U.13)", "50M", 150000, 80000, 100000, 5, -1 },
    { 507, 98, 3, 5, "Kakarotto (U.13) Super Saiyajin", "2.5MM", 235000, 90000, 100000, 6, 506 },
    { 508, 99, 3, 5, "Kakarotto (U.13) Super Saiyajin 2","5MM", 260000, 100000, 100000, 6, 506 },
    { 509, 122, 3, 5, "Kakarotto (U.13) Ozaru Dorado", "25MM", 310000, 100000, 100000, 7, 506 },

    { 510, 39, 39, 4, "Trunks (U.12)", "80M", 150000, 80000, 100000, 5, -1 },
    { 511, 40, 39, 4, "Trunks (U.12) Super Saiyajin", "4MM", 250000, 90000, 100000, 6, 510 },
    { 512, 108, 108, 3, "Cell (U.17)", "100MM", 440000, 100000, 100000, 7, -1 },
    { 513, 109, 109, 2, "Cell Jr. (U.17)", "8MM", 270000, 90000, 100000, 6, -1 },
    { 514, 118, 118, 3, "Kogu (U.6)", "1.8MM", 220000, 80000, 100000, 6, -1 },
    { 515, 119, 111, 2, "Kogu Full Power", "2.7MM", 235000, 90000, 100000, 6, 257 },
    { 516, 131, 131, 4, "Broly (U.20)", "250M", 170000, 85000, 100000, 6, -1 },
    { 517, 132, 131, 4, "Broly (U.20) Super Saiyajin", "12.5MM", 285000, 100000, 100000, 7, 516 },
    { 518, 133, 131, 4, "Broly (U.20) Legendario SSJ", "12B", 895000, 100000, 100000, 7, 516 },
    { 519, 112, 112, 4, "Majin Buu (U.20)", "12MM", 280000, 100000, 100000, 6, -1 },
    { 520, 59, 112, 4, "Majin Buu (U.20) Piccolo Abs.", "14MM", 280000, 100000, 100000, 6, 519 },
    { 521, 103, 112, 2, "Zen Buu (U.20)", "500MM", 720000, 100000, 100000, 7, 519 },
    { 522, 147, 23, 2, "Gast Carcolh (U.7)", "400MM", 640000, 100000, 100000, 7, -1 },
};

static inline const MultiverseCharInfo *mt_find(int chara) {
    if (chara < 451 || chara > 522) return ((void*)0);
    return &kMultiverseChars[chara - 451];
}

static inline int mt_file_id(int chara, int costume, int damaged, int kind) {
    const MultiverseCharInfo *info = mt_find(chara);
    int s, sub, c;
    if (info == ((void*)0)) return -1;
    s = info->mtSlot;
    c = (costume >= 0 && costume < 4) ? costume : 0;
    if (chara >= 451 && chara <= 461 && costume == 4) c = 0;
    if (chara >= 486 && chara <= 488 && costume == 2) c = 0;
    if (kind == 4) return (int)(0x43000000u + (unsigned)(7000 + s * 12 + 10));
    if (kind < 0 || kind > 3) return -1;
    sub = (kind == 0) ? (damaged ? 4 + c : c) : (kind == 1 ? 8 : 9);

    if (7000 + s * 12 + sub == 7924 || 7000 + s * 12 + sub == 7925) return (int)(0x43000000u + (unsigned)(8896 + (7000 + s * 12 + sub - 7924)));
    return (int)(0x43000000u + (unsigned)(7000 + s * 12 + sub));
}

static inline int mt_form_target(int source, int target) {
    if (source == 257 && target == 65) return 515;
    if (source == 515 && target == 254) return 257;
    if (target < 0 || target == 255 || mt_find(source) == ((void*)0)) return -1;
    if (target == 254) return 455;
    if (target == 253) return 456;
    if (target >= 163 && target <= 194) return 557 + (target - 163);
    if (target >= 1 && target <= (522 - 451 + 1)) return 451 + target - 1;
    return target;
}

static inline void mt_set_slots(unsigned char *p, const unsigned char tgt[4], const unsigned char cost[4], const unsigned char down[4], const unsigned char stock[4], unsigned char r3) {
    int j;
    for (j = 0; j < 4; j++) {
        p[0x98 + j] = tgt[j]; p[0x9c + j] = cost[j];
        p[0xa0 + j] = down[j]; p[0xa4 + j] = stock[j];
        p[0xa8 + j] = 255;
    }
    p[0xac] = r3;
}




static inline void mt_patch_forms(int source, int costume, unsigned char *p) {
    int j, k;
    if (source == 257) {
        const unsigned char t[4]={((unsigned char)((515) - 450)),255,255,255},c[4]={1,0,0,0},d[4]={0,0,0,0},s[4]={2,0,0,0};
        mt_set_slots(p,t,c,d,s,0);
        return;
    }
    if (mt_find(source) == ((void*)0)) return;
    for (j = 0; j < 3; j++) { p[0xB4 + j] = 255; p[0xAE + j] = 0; p[0xB1 + j] = 0; p[0xB7 + j] = 255; for (k = 0; k < 4; k++) p[0xBA + 4 * j + k] = 255; }
    if (costume == 4 && source >= 451 && source <= 461) {


        int prt = 255;
        p[0xB4] = 110; p[0xAE] = 4; p[0xB1] = 1; p[0xB7] = (unsigned char)prt; p[0xBA] = (unsigned char)prt;
    }
    switch (source) {

    case 451: { const unsigned char t[4]={((unsigned char)((455) - 450)),((unsigned char)((452) - 450)),((unsigned char)((453) - 450)),((unsigned char)((454) - 450))},c[4]={1,1,1,1},d[4]={0,0,0,0},s[4]={1,1,2,3}; mt_set_slots(p,t,c,d,s,0); break; }
    case 455: { const unsigned char t[4]={((unsigned char)((452) - 450)),((unsigned char)((453) - 450)),((unsigned char)((454) - 450)),((unsigned char)((451) - 450))},c[4]={1,1,1,0},d[4]={0,0,0,1},s[4]={1,2,3,1}; mt_set_slots(p,t,c,d,s,0); break; }
    case 452: { const unsigned char t[4]={((unsigned char)((453) - 450)),((unsigned char)((454) - 450)),((unsigned char)((456) - 450)),((unsigned char)((451) - 450))},c[4]={1,1,1,0},d[4]={0,0,0,1},s[4]={1,2,2,1}; mt_set_slots(p,t,c,d,s,0); break; }
    case 453: { const unsigned char t[4]={((unsigned char)((454) - 450)),((unsigned char)((456) - 450)),((unsigned char)((452) - 450)),((unsigned char)((451) - 450))},c[4]={1,1,0,0},d[4]={0,0,1,1},s[4]={2,2,1,1}; mt_set_slots(p,t,c,d,s,0); break; }
    case 454: { const unsigned char t[4]={((unsigned char)((456) - 450)),255,((unsigned char)((453) - 450)),((unsigned char)((451) - 450))},c[4]={1,0,0,0},d[4]={0,0,1,1},s[4]={2,0,1,1}; mt_set_slots(p,t,c,d,s,0); break; }
    case 456: { const unsigned char t[4]={255,255,((unsigned char)((454) - 450)),((unsigned char)((451) - 450))},c[4]={0,0,0,0},d[4]={0,0,1,1},s[4]={0,0,1,1}; mt_set_slots(p,t,c,d,s,255); break; }

    case 457: { const unsigned char t[4]={((unsigned char)((458) - 450)),((unsigned char)((459) - 450)),((unsigned char)((460) - 450)),((unsigned char)((461) - 450))},c[4]={1,1,1,1},d[4]={0,0,0,0},s[4]={1,2,3,2}; mt_set_slots(p,t,c,d,s,0); break; }
    case 458: { const unsigned char t[4]={((unsigned char)((459) - 450)),((unsigned char)((460) - 450)),((unsigned char)((461) - 450)),((unsigned char)((457) - 450))},c[4]={1,1,1,0},d[4]={0,0,0,1},s[4]={1,2,2,1}; mt_set_slots(p,t,c,d,s,0); break; }
    case 459: { const unsigned char t[4]={((unsigned char)((460) - 450)),((unsigned char)((461) - 450)),((unsigned char)((458) - 450)),((unsigned char)((457) - 450))},c[4]={1,1,0,0},d[4]={0,0,1,1},s[4]={2,2,1,1}; mt_set_slots(p,t,c,d,s,0); break; }
    case 460: { const unsigned char t[4]={((unsigned char)((461) - 450)),255,((unsigned char)((459) - 450)),((unsigned char)((457) - 450))},c[4]={1,0,0,0},d[4]={0,0,1,1},s[4]={2,0,1,1}; mt_set_slots(p,t,c,d,s,0); break; }
    case 461: { const unsigned char t[4]={255,255,((unsigned char)((460) - 450)),((unsigned char)((457) - 450))},c[4]={0,0,0,0},d[4]={0,0,1,1},s[4]={0,0,1,1}; mt_set_slots(p,t,c,d,s,255); break; }

    case 463: { const unsigned char t[4]={((unsigned char)((464) - 450)),255,255,255},c[4]={1,0,0,0},d[4]={0,0,0,0},s[4]={2,0,0,0}; mt_set_slots(p,t,c,d,s,0); break; }
    case 464: { const unsigned char t[4]={255,255,255,((unsigned char)((463) - 450))},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,1}; mt_set_slots(p,t,c,d,s,255); break; }

    case 465: { const unsigned char t[4]={((unsigned char)((466) - 450)),255,255,255},c[4]={1,0,0,0},d[4]={0,0,0,0},s[4]={1,0,0,0}; mt_set_slots(p,t,c,d,s,0); break; }
    case 466: { const unsigned char t[4]={255,255,255,((unsigned char)((465) - 450))},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,1}; mt_set_slots(p,t,c,d,s,255); break; }
    case 467: { const unsigned char t[4]={((unsigned char)((468) - 450)),255,255,255},c[4]={1,0,0,0},d[4]={0,0,0,0},s[4]={1,0,0,0}; mt_set_slots(p,t,c,d,s,0); break; }
    case 468: { const unsigned char t[4]={255,255,255,((unsigned char)((467) - 450))},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,1}; mt_set_slots(p,t,c,d,s,255); break; }

    case 470: { const unsigned char t[4]={((unsigned char)((471) - 450)),((unsigned char)((472) - 450)),((unsigned char)((473) - 450)),255},c[4]={1,1,1,0},d[4]={0,0,0,0},s[4]={1,2,3,0}; mt_set_slots(p,t,c,d,s,0); break; }
    case 471: { const unsigned char t[4]={((unsigned char)((472) - 450)),((unsigned char)((473) - 450)),255,((unsigned char)((470) - 450))},c[4]={1,1,0,0},d[4]={0,0,0,1},s[4]={1,2,0,1}; mt_set_slots(p,t,c,d,s,0); break; }
    case 472: { const unsigned char t[4]={((unsigned char)((473) - 450)),255,((unsigned char)((471) - 450)),((unsigned char)((470) - 450))},c[4]={1,0,0,0},d[4]={0,0,1,1},s[4]={2,0,1,1}; mt_set_slots(p,t,c,d,s,0); break; }
    case 473: { const unsigned char t[4]={255,255,((unsigned char)((472) - 450)),((unsigned char)((470) - 450))},c[4]={0,0,0,0},d[4]={0,0,1,1},s[4]={0,0,1,1}; mt_set_slots(p,t,c,d,s,255); break; }

    case 474: { const unsigned char t[4]={((unsigned char)((475) - 450)),((unsigned char)((476) - 450)),((unsigned char)((477) - 450)),255},c[4]={1,1,1,0},d[4]={0,0,0,0},s[4]={1,2,3,0}; mt_set_slots(p,t,c,d,s,0); break; }
    case 475: { const unsigned char t[4]={((unsigned char)((476) - 450)),((unsigned char)((477) - 450)),255,((unsigned char)((474) - 450))},c[4]={1,1,0,0},d[4]={0,0,0,1},s[4]={1,2,0,1}; mt_set_slots(p,t,c,d,s,0); break; }
    case 476: { const unsigned char t[4]={((unsigned char)((477) - 450)),255,((unsigned char)((475) - 450)),((unsigned char)((474) - 450))},c[4]={1,0,0,0},d[4]={0,0,1,1},s[4]={2,0,1,1}; mt_set_slots(p,t,c,d,s,0); break; }
    case 477: { const unsigned char t[4]={255,255,((unsigned char)((476) - 450)),((unsigned char)((474) - 450))},c[4]={0,0,0,0},d[4]={0,0,1,1},s[4]={0,0,1,1}; mt_set_slots(p,t,c,d,s,255); break; }

    case 478: { const unsigned char t[4]={((unsigned char)((479) - 450)),((unsigned char)((480) - 450)),255,255},c[4]={1,1,0,0},d[4]={0,0,0,0},s[4]={1,2,0,0}; mt_set_slots(p,t,c,d,s,0); break; }
    case 479: { const unsigned char t[4]={((unsigned char)((480) - 450)),255,255,((unsigned char)((478) - 450))},c[4]={1,0,0,0},d[4]={0,0,0,1},s[4]={1,0,0,1}; mt_set_slots(p,t,c,d,s,0); break; }
    case 480: { const unsigned char t[4]={255,255,((unsigned char)((479) - 450)),((unsigned char)((478) - 450))},c[4]={0,0,0,0},d[4]={0,0,1,1},s[4]={0,0,1,1}; mt_set_slots(p,t,c,d,s,255); break; }
    case 481: { const unsigned char t[4]={255,255,255,255},c[4]={0,0,0,0},d[4]={0,0,0,0},s[4]={0,0,0,0}; mt_set_slots(p,t,c,d,s,255); break; }

    case 482: { int s2=(costume>=5); const unsigned char t[4]={((unsigned char)((483) - 450)),s2?168:255,255,255},c[4]={1,s2?1:0,0,0},d[4]={0,0,0,0},s[4]={1,s2?2:0,0,0}; mt_set_slots(p,t,c,d,s,0); {const unsigned char f[3]={((unsigned char)((486) - 450)),((unsigned char)((487) - 450)),((unsigned char)((488) - 450))},fc[3]={3,3,4};for(j=0;j<3;j++){p[0xB4+j]=f[j];p[0xAE + j]=fc[j];p[0xB1+j]=1;p[0xB7+j]=((unsigned char)((484) - 450));p[0xBA+4*j]=((unsigned char)((484) - 450));p[0xBA+4*j+1]=((unsigned char)((485) - 450));}} break; }
    case 483: { int s2=(costume>=5); const unsigned char t[4]={s2?168:255,255,255,((unsigned char)((482) - 450))},c[4]={s2?1:0,0,0,0},d[4]={0,0,0,1},s[4]={s2?1:0,0,0,1}; mt_set_slots(p,t,c,d,s,s2?0:255); {const unsigned char f[3]={((unsigned char)((486) - 450)),((unsigned char)((487) - 450)),((unsigned char)((488) - 450))},fc[3]={3,3,4};for(j=0;j<3;j++){p[0xB4+j]=f[j];p[0xAE + j]=fc[j];p[0xB1+j]=1;p[0xB7+j]=((unsigned char)((484) - 450));p[0xBA+4*j]=((unsigned char)((484) - 450));p[0xBA+4*j+1]=((unsigned char)((485) - 450));}} break; }
    case 484: { int s2=(costume>=5); const unsigned char t[4]={((unsigned char)((485) - 450)),s2?169:255,255,255},c[4]={1,s2?1:0,0,0},d[4]={0,0,0,0},s[4]={1,s2?2:0,0,0}; mt_set_slots(p,t,c,d,s,0); {const unsigned char f[3]={((unsigned char)((486) - 450)),((unsigned char)((487) - 450)),((unsigned char)((488) - 450))},fc[3]={3,3,4};for(j=0;j<3;j++){p[0xB4+j]=f[j];p[0xAE + j]=fc[j];p[0xB1+j]=1;p[0xB7+j]=((unsigned char)((482) - 450));p[0xBA+4*j]=((unsigned char)((482) - 450));p[0xBA+4*j+1]=((unsigned char)((483) - 450));}} break; }
    case 485: { int s2=(costume>=5); const unsigned char t[4]={s2?169:255,255,255,((unsigned char)((484) - 450))},c[4]={s2?1:0,0,0,0},d[4]={0,0,0,1},s[4]={s2?1:0,0,0,1}; mt_set_slots(p,t,c,d,s,s2?0:255); {const unsigned char f[3]={((unsigned char)((486) - 450)),((unsigned char)((487) - 450)),((unsigned char)((488) - 450))},fc[3]={3,3,4};for(j=0;j<3;j++){p[0xB4+j]=f[j];p[0xAE + j]=fc[j];p[0xB1+j]=1;p[0xB7+j]=((unsigned char)((482) - 450));p[0xBA+4*j]=((unsigned char)((482) - 450));p[0xBA+4*j+1]=((unsigned char)((483) - 450));}} break; }
    case 486: { const unsigned char t[4]={((unsigned char)((487) - 450)),((unsigned char)((488) - 450)),255,255},c[4]={1,1,0,0},d[4]={0,0,0,0},s[4]={1,3,0,0}; mt_set_slots(p,t,c,d,s,0); break; }
    case 487: { const unsigned char t[4]={((unsigned char)((488) - 450)),255,255,((unsigned char)((486) - 450))},c[4]={1,0,0,0},d[4]={0,0,0,1},s[4]={2,0,0,1}; mt_set_slots(p,t,c,d,s,0); break; }
    case 488: { const unsigned char t[4]={255,255,((unsigned char)((487) - 450)),((unsigned char)((486) - 450))},c[4]={0,0,0,0},d[4]={0,0,1,1},s[4]={0,0,1,1}; mt_set_slots(p,t,c,d,s,255); break; }

    case 489: { if (costume >= 5) { const unsigned char t[4]={163,255,255,255},c[4]={1,0,0,0},d[4]={0,0,0,0},s[4]={1,0,0,0}; mt_set_slots(p,t,c,d,s,0); } break; }
    case 490: { if (costume >= 4) { const unsigned char t[4]={164,255,255,255},c[4]={1,0,0,0},d[4]={0,0,0,0},s[4]={1,0,0,0}; mt_set_slots(p,t,c,d,s,0); } break; }
    case 491: { if (costume >= 5) { const unsigned char t[4]={165,255,255,255},c[4]={1,0,0,0},d[4]={0,0,0,0},s[4]={1,0,0,0}; mt_set_slots(p,t,c,d,s,0); } break; }

    case 492: { const unsigned char t[4]={((unsigned char)((493) - 450)),((unsigned char)((494) - 450)),255,255},c[4]={1,1,0,0},d[4]={0,0,0,0},s[4]={1,2,0,0}; mt_set_slots(p,t,c,d,s,0); break; }
    case 493: { const unsigned char t[4]={((unsigned char)((494) - 450)),255,255,((unsigned char)((492) - 450))},c[4]={1,0,0,0},d[4]={0,0,0,1},s[4]={1,0,0,1}; mt_set_slots(p,t,c,d,s,0); break; }
    case 494: { const unsigned char t[4]={255,255,((unsigned char)((493) - 450)),((unsigned char)((492) - 450))},c[4]={0,0,0,0},d[4]={0,0,1,1},s[4]={0,0,1,1}; mt_set_slots(p,t,c,d,s,255); break; }

    case 495: { const unsigned char t[4]={((unsigned char)((496) - 450)),255,255,255},c[4]={1,0,0,0},d[4]={0,0,0,0},s[4]={2,0,0,0}; mt_set_slots(p,t,c,d,s,0); break; }
    case 496: { const unsigned char t[4]={255,255,255,((unsigned char)((495) - 450))},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,1}; mt_set_slots(p,t,c,d,s,255); p[2]=4; break; }

    case 497: { const unsigned char t[4]={((unsigned char)((498) - 450)),255,255,255},c[4]={1,0,0,0},d[4]={0,0,0,0},s[4]={1,0,0,0}; mt_set_slots(p,t,c,d,s,0); break; }
    case 498: { const unsigned char t[4]={255,255,255,((unsigned char)((497) - 450))},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,1}; mt_set_slots(p,t,c,d,s,255); break; }

    case 499: { const unsigned char t[4]={((unsigned char)((500) - 450)),((unsigned char)((501) - 450)),((unsigned char)((502) - 450)),255},c[4]={1,1,1,0},d[4]={0,0,0,0},s[4]={1,2,3,0}; mt_set_slots(p,t,c,d,s,0); break; }
    case 500: { const unsigned char t[4]={((unsigned char)((501) - 450)),((unsigned char)((502) - 450)),255,((unsigned char)((499) - 450))},c[4]={1,1,0,0},d[4]={0,0,0,1},s[4]={1,2,0,1}; mt_set_slots(p,t,c,d,s,0); break; }
    case 501: { const unsigned char t[4]={((unsigned char)((502) - 450)),255,((unsigned char)((500) - 450)),((unsigned char)((499) - 450))},c[4]={1,0,0,0},d[4]={0,0,1,1},s[4]={2,0,1,1}; mt_set_slots(p,t,c,d,s,0); break; }
    case 502: { const unsigned char t[4]={255,255,((unsigned char)((501) - 450)),((unsigned char)((499) - 450))},c[4]={0,0,0,0},d[4]={0,0,1,1},s[4]={0,0,1,1}; mt_set_slots(p,t,c,d,s,255); break; }

    case 504: { const unsigned char t[4]={((unsigned char)((505) - 450)),255,255,255},c[4]={1,0,0,0},d[4]={0,0,0,0},s[4]={2,0,0,0}; mt_set_slots(p,t,c,d,s,0); break; }
    case 505: { const unsigned char t[4]={255,255,255,((unsigned char)((504) - 450))},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,1}; mt_set_slots(p,t,c,d,s,255); break; }

    case 506: { int ooz = (costume == 4); const unsigned char t[4]={((unsigned char)((507) - 450)),((unsigned char)((508) - 450)),ooz?((unsigned char)((509) - 450)):255,255},c[4]={1,1,ooz?1:0,0},d[4]={0,0,0,0},s[4]={1,2,ooz?3:0,0}; mt_set_slots(p,t,c,d,s,0); break; }
    case 507: { int ooz = (costume == 4); const unsigned char t[4]={((unsigned char)((508) - 450)),ooz?((unsigned char)((509) - 450)):255,255,((unsigned char)((506) - 450))},c[4]={1,ooz?1:0,0,0},d[4]={0,0,0,1},s[4]={1,ooz?2:0,0,1}; mt_set_slots(p,t,c,d,s,0); break; }
    case 508: { int ooz = (costume == 4); const unsigned char t[4]={ooz?((unsigned char)((509) - 450)):255,255,((unsigned char)((507) - 450)),((unsigned char)((506) - 450))},c[4]={ooz?1:0,0,0,0},d[4]={0,0,1,1},s[4]={ooz?2:0,0,1,1}; mt_set_slots(p,t,c,d,s,ooz?0:255); break; }
    case 509: { const unsigned char t[4]={255,255,((unsigned char)((508) - 450)),((unsigned char)((506) - 450))},c[4]={0,0,0,0},d[4]={0,0,1,1},s[4]={0,0,1,1}; mt_set_slots(p,t,c,d,s,255); break; }

    case 510: { const unsigned char t[4]={((unsigned char)((511) - 450)),255,255,255},c[4]={1,0,0,0},d[4]={0,0,0,0},s[4]={1,0,0,0}; mt_set_slots(p,t,c,d,s,0); break; }
    case 511: { const unsigned char t[4]={255,255,255,((unsigned char)((510) - 450))},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,1}; mt_set_slots(p,t,c,d,s,255); break; }

    case 515: { const unsigned char t[4]={255,255,255,254},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,1}; mt_set_slots(p,t,c,d,s,255); break; }

    case 516: { const unsigned char t[4]={((unsigned char)((517) - 450)),((unsigned char)((518) - 450)),255,255},c[4]={1,1,0,0},d[4]={0,0,0,0},s[4]={1,3,0,0}; mt_set_slots(p,t,c,d,s,0); break; }
    case 517: { const unsigned char t[4]={((unsigned char)((518) - 450)),255,255,((unsigned char)((516) - 450))},c[4]={1,0,0,0},d[4]={0,0,0,1},s[4]={2,0,0,1}; mt_set_slots(p,t,c,d,s,0); break; }
    case 518: { const unsigned char t[4]={255,255,((unsigned char)((517) - 450)),((unsigned char)((516) - 450))},c[4]={0,0,0,0},d[4]={0,0,1,1},s[4]={0,0,1,1}; mt_set_slots(p,t,c,d,s,255); break; }

    case 519: { const unsigned char t[4]={((unsigned char)((520) - 450)),((unsigned char)((521) - 450)),255,255},c[4]={1,1,0,0},d[4]={0,0,0,0},s[4]={1,3,0,0}; mt_set_slots(p,t,c,d,s,0); break; }
    case 520: { const unsigned char t[4]={((unsigned char)((521) - 450)),255,255,((unsigned char)((519) - 450))},c[4]={1,0,0,0},d[4]={0,0,0,1},s[4]={2,0,0,1}; mt_set_slots(p,t,c,d,s,0); break; }
    case 521: { const unsigned char t[4]={255,255,((unsigned char)((520) - 450)),((unsigned char)((519) - 450))},c[4]={0,0,0,0},d[4]={0,0,1,1},s[4]={0,0,1,1}; mt_set_slots(p,t,c,d,s,255); break; }
    default: { const unsigned char t[4]={255,255,255,255},c[4]={0,0,0,0},d[4]={0,0,0,0},s[4]={0,0,0,0}; mt_set_slots(p,t,c,d,s,255); break; }
    }
}
# 7 "/tmp/bt3-af-1213-gt/port/src/plat_fighters.c" 2
# 1 "port/include/mod_super_exp.h" 1



# 1 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 1 3
# 88 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 3
# 1 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_ptrdiff_t.h" 1 3
# 89 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 2 3




# 1 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_size_t.h" 1 3
# 94 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 2 3
# 103 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 3
# 1 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_wchar_t.h" 1 3
# 104 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 2 3
# 128 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 3
# 1 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_offsetof.h" 1 3
# 129 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 2 3
# 5 "port/include/mod_super_exp.h" 2






typedef struct {
    int id;
    int voiceDonor;
    int costumes;
    const char *name;
    const char *power;
    int hp, ki, unk8, blast;
    int owner;
} SuperExpCharInfo;

static const SuperExpCharInfo kSuperExpChars[(619 - 523 + 1)] = {

    { 523, 101, 4, "Androide 17 (Super)", "60MM", 380000, 100000, 100000, 7, -1 },
    { 524, 77, 2, "Tagoma", "40MM", 350000, 100000, 100000, 7, -1 },
    { 525, 79, 4, "Shisame", "1.5MM", 220000, 90000, 100000, 6, -1 },
    { 526, 157, 2, "Jaco", "10.000", 60000, 50000, 100000, 4, -1 },
    { 527, 102, 3, "Androide 18 (Super)", "600M", 190000, 85000, 100000, 6, -1 },
    { 528, 13, 2, "Monaka", "20", 40000, 40000, 100000, 3, -1 },

    { 529, 17, 3, "Gohan (Fukkatsu No F)", "40M", 130000, 70000, 100000, 5, -1 },
    { 530, 18, 3, "Gohan (FnF) Super Saiyajin", "2MM", 220000, 90000, 100000, 6, 529 },
    { 531, 19, 3, "Gohan (FnF) Super Saiyajin 2", "4MM", 250000, 95000, 100000, 6, 529 },
    { 532, 21, 3, "Gohan (FnF) Potencial Unleashed", "60MM", 380000, 100000, 100000, 7, 529 },

    { 533, 34, 3, "Copy Vegeta", "110MM", 450000, 100000, 100000, 7, -1 },
    { 534, 34, 3, "Copy Vegeta Super Saiyan Blue", "550B", 1000000, 100000, 100000, 7, 533 },

    { 535, 91, 2, "Frost (U.6) 1a Forma", "57.4M", 140000, 75000, 100000, 5, -1 },
    { 536, 92, 2, "Frost (U.6) 2a Forma", "114.4M", 155000, 80000, 100000, 5, 535 },
    { 537, 93, 2, "Frost (U.6) 3a Forma", "230M", 170000, 85000, 100000, 6, 535 },
    { 538, 94, 2, "Frost (U.6) Forma Final", "6.5MM", 260000, 95000, 100000, 6, 535 },
    { 539, 95, 2, "Frost (U.6) 100% Poder", "13MM", 285000, 100000, 100000, 7, 535 },

    { 540, 83, 2, "Botamo (U.6)", "270M", 170000, 80000, 100000, 6, -1 },
    { 541, 84, 2, "Magetta (U.6)", "15MM", 290000, 100000, 100000, 7, -1 },
    { 542, 23, 4, "Saonel (U.6)", "57MM", 375000, 100000, 100000, 7, -1 },
    { 543, 23, 2, "Pirina (U.6)", "57MM", 375000, 100000, 100000, 7, -1 },
    { 544, 100, 2, "Dyspo (U.11)", "250B", 1000000, 100000, 100000, 7, -1 },
    { 545, 24, 7, "Seven Three", "4MM", 175000, 90000, 100000, 6, -1 },
    { 546, 86, 1, "Saganbo", "2B", 795000, 100000, 100000, 7, -1 },

    { 547, 101, 1, "Gamma 1", "400B", 1000000, 100000, 100000, 7, -1 },
    { 548, 101, 1, "Gamma 2", "400B", 1000000, 100000, 100000, 7, -1 },

    { 549, 39, 7, "Trunks (DBS) Super Saiyajin 2", "11MM", 280000, 100000, 100000, 7, 445 },
    { 550, 41, 7, "Trunks (DBS) Super Saiyajin Rage", "300MM", 585000, 100000, 100000, 7, 445 },
    { 551, 44, 2, "Cabba Super Saiyajin 2", "10MM", 280000, 95000, 100000, 6, 351 },
    { 552, 56, 2, "Caulifla Super Saiyajin 2", "11.5MM", 280000, 95000, 100000, 6, 367 },
    { 553, 56, 2, "Kale Super Saiyajin 2", "50B", 965000, 100000, 100000, 7, 369 },
    { 554, 56, 2, "Kefla Super Saiyajin 2", "10.000B", 780000, 100000, 100000, 7, 371 },
    { 555, 112, 1, "Skinny Majin Buu", "50MM", 365000, 100000, 100000, 7, 112 },
    { 556, 39, 7, "Trunks (DBS) Super Saiyajin 2 (Full Power)", "44MM", 355000, 100000, 100000, 7, 445 },

    { 557, 12, 8, "Mestre Kuririn (U.9) Kaioken x20", "30M", 125000, 75000, 100000, 5, 489 },
    { 558, 11, 8, "Android Yamcha (U.9) Kaioken x20", "60MM", 380000, 100000, 100000, 7, 490 },
    { 559, 14, 8, "Tenshinhan (U.9) Kaioken x20", "2.7MM", 235000, 90000, 100000, 6, 491 },
    { 560, 3, 6, "Goku (Fin) Kaioken x20", "1.6MM", 215000, 90000, 100000, 6, 3 },
    { 561, 21, 5, "Future Gohan Definitivo", "90MM", 430000, 100000, 100000, 7, 159 },
    { 562, 46, 7, "Goten (U.16/18) Super Saiyajin 2", "4.5MM", 255000, 95000, 100000, 6, 482 },
    { 563, 44, 7, "Trunks (U.16/18) Super Saiyajin 2", "4.5MM", 255000, 95000, 100000, 6, 484 },
    { 564, 19, 5, "Gohan (Adulto) Super Saiyajin 3", "40MM", 350000, 100000, 100000, 7, 17 },
    { 565, 47, 3, "Goten (Nino) Super Saiyajin 2", "2MM", 225000, 90000, 100000, 6, 46 },
    { 566, 45, 4, "Trunks (Nino) Super Saiyajin 2", "2MM", 225000, 90000, 100000, 6, 44 },
    { 567, 49, 3, "Gotenks (Nino) Super Saiyajin 2", "13MM", 285000, 100000, 100000, 7, 48 },
    { 568, 77, 5, "Raditz Super Saiyajin", "150M", 160000, 80000, 100000, 6, 77 },
    { 569, 80, 6, "Nappa Super Saiyajin", "200M", 165000, 80000, 100000, 6, 80 },
    { 570, 121, 5, "Turles Super Saiyajin", "150M", 160000, 80000, 100000, 6, 121 },
    { 571, 79, 4, "Paragus", "4.2K", 45000, 45000, 100000, 3, -1 },
    { 572, 79, 4, "Paragus Super Saiyajin", "350M", 175000, 85000, 100000, 6, 571 },
    { 573, 133, 5, "Broly Super Saiyajin Legendario 2", "400MM", 640000, 100000, 100000, 7, 131 },
    { 574, 133, 5, "Broly Super Saiyajin Legendario 3", "5B", 850000, 100000, 100000, 7, 131 },
    { 575, 133, 5, "Broly Super Saiyajin Legendario 4", "40B", 955000, 100000, 100000, 7, 131 },
    { 576, 153, 1, "Hildegarn (Primera Forma)", "42MM", 350000, 100000, 100000, 7, -1 },
    { 577, 139, 1, "Hildegarn (Forma Final)", "85MM", 420000, 100000, 100000, 7, 576 },
    { 578, 109, 1, "Abo", "1.2M", 90000, 65000, 100000, 5, -1 },
    { 579, 109, 1, "Kado", "1.2M", 90000, 65000, 100000, 5, -1 },
    { 580, 48, 1, "Abokado", "3.5MM", 245000, 95000, 100000, 6, -1 },

    { 581, 25, 4, "Krilin Kaioken x10", "75M", 145000, 75000, 100000, 5, 25 },
    { 582, 27, 4, "Tenshinhan Kaioken x10", "130M", 160000, 80000, 100000, 6, 27 },
    { 583, 26, 3, "Yamcha Kaioken x10", "65M", 140000, 75000, 100000, 5, 26 },
    { 584, 28, 4, "Chaoz Kaioken x10", "25M", 120000, 70000, 100000, 5, 28 },
    { 585, 71, 5, "Rey Vegeta Super Saiyajin", "500M", 190000, 85000, 100000, 6, 71 },
    { 586, 34, 2, "Tarble", "1.000", 60000, 50000, 100000, 4, -1 },
    { 587, 34, 2, "Tarble Super Saiyajin", "500M", 190000, 85000, 100000, 6, 586 },
    { 588, 128, 3, "Metal Cooler (5ta Forma)", "2.1MM", 230000, 90000, 100000, 6, 128 },

    { 589, 31, 3, "Vegeta (Cell) Dai San Dankai", "15.5MM", 290000, 100000, 100000, 7, 31 },
    { 590, 75, 3, "Fasha Super Saiyajin", "150M", 160000, 80000, 100000, 6, 75 },
    { 591, 71, 3, "Toma Super Saiyajin", "175M", 160000, 80000, 100000, 6, 190 },
    { 592, 174, 3, "Pumbukin Ozaru", "8K", 100000, 60000, 100000, 5, 195 },
    { 593, 77, 3, "Pumbukin Super Saiyajin", "135M", 155000, 80000, 100000, 6, 195 },
    { 594, 174, 3, "Tottepo Ozaru", "8K", 100000, 60000, 100000, 5, 197 },
    { 595, 71, 3, "Tottepo Super Saiyajin", "155M", 160000, 80000, 100000, 6, 197 },

    { 596, 94, 5, "Freezer (4a Forma)", "30M", 180000, 85000, 100000, 6, 91 },
    { 597, 94, 5, "Freezer (50% de Poder)", "60M", 210000, 90000, 100000, 6, 91 },

    { 598, 149, 4, "Vegetto (Super) Super Saiyajin 3", "480.000B", 1100000, 100000, 100000, 7, 447 },

    { 599, 62, 4, "Granolah", "150.000B", 1100000, 100000, 100000, 7, -1 },
    { 600, 60, 3, "Champa (U.6)", "4.5T", 1000000, 100000, 100000, 7, -1 },
    { 601, 102, 3, "Vados (U.6)", "7.5T", 1000000, 100000, 100000, 7, -1 },
    { 602, 102, 1, "Brianne de Chateau (U.2)", "150M", 160000, 100000, 100000, 7, -1 },
    { 603, 102, 2, "Ribrianne (U.2)", "450M", 280000, 100000, 100000, 7, 602 },
    { 604, 102, 2, "Ribrianne Gigante (U.2)", "30MM", 520000, 100000, 100000, 7, 602 },
    { 605, 62, 1, "Ganos (U.4)", "8M", 120000, 75000, 100000, 5, -1 },
    { 606, 62, 4, "Ganos Forma Verdadera (U.4)", "80MM", 330000, 100000, 100000, 7, 605 },
    { 607, 86, 1, "Bergamo (U.9)", "80MM", 300000, 100000, 100000, 7, -1 },
    { 608, 86, 3, "Bergamo Gigante (U.9)", "2B", 700000, 100000, 100000, 7, 607 },
    { 609, 23, 2, "Piccolo (Super) Orange Gigante", "7.500B", 900000, 100000, 100000, 7, 444 },
    { 610, 135, 2, "Gas", "8.000B", 900000, 100000, 100000, 7, -1 },
    { 611, 135, 1, "Gas (Potenciado por las Dragon Balls)", "100.000B", 1200000, 100000, 100000, 7, 610 },
    { 612, 157, 1, "Gine", "1.500", 50000, 40000, 100000, 3, -1 },


    { 613, 19, 5, "Gohan (AF) Super Saiyajin 4", "2.5B", 820000, 100000, 100000, 7, 17 },
    { 614, 38, 2, "Vegeta (Daima) Super Saiyajin 4", "280MM", 380000, 100000, 100000, 7, 170 },
    { 615, 8, 2, "Goku (GT) Super Saiyajin 2", "62.500M", 230000, 90000, 100000, 6, 7 },
    { 616, 34, 2, "Vegehan", "100MM", 440000, 100000, 100000, 7, -1 },
    { 617, 35, 2, "Vegehan Super Saiyajin", "5B", 850000, 100000, 100000, 7, 616 },
    { 618, 159, 1, "Gohanks (Futuro)", "400M", 180000, 90000, 100000, 6, -1 },
    { 619, 160, 1, "Gohanks (Futuro) Super Saiyajin", "20MM", 305000, 100000, 100000, 7, 618 },
};

static inline const SuperExpCharInfo *sx_find(int chara) {
    if (chara < 523 || chara > 619) return ((void*)0);
    return &kSuperExpChars[chara - 523];
}

static inline int sx_file_id(int chara, int costume, int damaged, int kind) {
    const SuperExpCharInfo *info = sx_find(chara);
    int c, k, base;
    if (info == ((void*)0) || chara == 598) return -1;
    c = (costume >= 0 && costume < info->costumes) ? costume : 0;
    if ((chara == 549 || chara == 550 || chara == 556) && c >= 4 && c <= 6) {
        c = (c == 4) ? 0 : (c == 5) ? 2 : 3;
    }
    if (chara >= 557 && c >= 4) {
        c = 0;
    }
    if (chara == 545) {
        c = (costume <= 3) ? 0 : (costume <= 6) ? (costume - 3) : 0;
    }
    if (chara == 586 || chara == 587 || chara == 588) {
        c = 0;
    }
    if (kind == 4) k = 10;
    else if (kind == 0) k = damaged ? (4 + c) : c;
    else if (kind == 1) k = 8;
    else if (kind == 2) k = 9;
    else return -1;
    base = (chara >= 557) ? (12000 + (chara - 557) * 12) : (9000 + (chara - 523) * 12);
    return 0x43000000 | (base + k);
}

static inline int sx_has_new_form(int source) {
    return source == 445 || source == 446 || source == 351 || source == 352 ||
           source == 367 || source == 368 || source == 369 || source == 370 ||
           source == 400 || source == 371 || source == 372 || source == 112 ||
           source == 489 || source == 490 || source == 491 || source == 3 ||
           source == 159 || source == 160 || source == 163 || source == 281 ||
           source == 482 || source == 483 || source == 484 || source == 485 ||
           source == 17 || source == 18 || source == 19 || source == 21 ||
           source == 46 || source == 47 || source == 44 || source == 45 ||
           source == 48 || source == 49 || source == 50 ||
           source == 77 || source == 80 || source == 121 ||
           source == 131 || source == 132 || source == 133 ||
           source == 25 || source == 26 || source == 27 || source == 28 || source == 71 ||
           source == 128 || source == 31 || source == 32 || source == 33 ||
           source == 75 || source == 190 || source == 323 || source == 324 || source == 195 || source == 197 ||
           source == 93 || source == 94 || source == 95 || source == 331 ||
           source == 7 || source == 8 || source == 306 || source == 407;
}

static inline int sx_resolve(int source, int target) {
    if (target < 0 || target == 255) return -1;
    if (sx_find(source) == ((void*)0)) {
        if (!sx_has_new_form(source)) return -1;


        if (source == 112 && target == ((unsigned char)(129 + ((555) - 523)))) return 555;
        if ((source == 445 || source == 446) && (target == ((unsigned char)(129 + ((549) - 523))) || target == ((unsigned char)(129 + ((550) - 523))) || target == ((unsigned char)(129 + ((556) - 523))))) return 523 + (target - 129);
        if ((source == 351 || source == 352) && target == ((unsigned char)(129 + ((551) - 523)))) return 551;
        if ((source == 367 || source == 368) && target == ((unsigned char)(129 + ((552) - 523)))) return 552;
        if ((source == 369 || source == 370 || source == 400) && target == ((unsigned char)(129 + ((553) - 523)))) return 553;
        if ((source == 371 || source == 372) && target == ((unsigned char)(129 + ((554) - 523)))) return 554;
        if (source == 489 && target == ((unsigned char)(129 + ((557) - 523)))) return 557;
        if (source == 490 && target == ((unsigned char)(129 + ((558) - 523)))) return 558;
        if (source == 491 && target == ((unsigned char)(129 + ((559) - 523)))) return 559;
        if (source == 3 && target == ((unsigned char)(129 + ((560) - 523)))) return 560;
        if ((source == 159 || source == 281) && target == ((unsigned char)(129 + ((561) - 523)))) return 561;
        if ((source == 482 || source == 483) && target == ((unsigned char)(129 + ((562) - 523)))) return 562;
        if ((source == 484 || source == 485) && target == ((unsigned char)(129 + ((563) - 523)))) return 563;
        if ((source == 17 || source == 18 || source == 19) && target == ((unsigned char)(129 + ((564) - 523)))) return 564;
        if ((source == 46 || source == 47) && target == ((unsigned char)(129 + ((565) - 523)))) return 565;
        if ((source == 44 || source == 45) && target == ((unsigned char)(129 + ((566) - 523)))) return 566;
        if ((source == 48 || source == 49) && target == ((unsigned char)(129 + ((567) - 523)))) return 567;
        if (source == 77 && target == ((unsigned char)(129 + ((568) - 523)))) return 568;
        if (source == 80 && target == ((unsigned char)(129 + ((569) - 523)))) return 569;
        if (source == 121 && target == ((unsigned char)(129 + ((570) - 523)))) return 570;
        if ((source == 131 || source == 132 || source == 133) && (target == ((unsigned char)(129 + ((573) - 523))) || target == ((unsigned char)(129 + ((574) - 523))))) return 523 + (target - 129);
        if (source == 25 && target == ((unsigned char)(129 + ((581) - 523)))) return 581;
        if (source == 27 && target == ((unsigned char)(129 + ((582) - 523)))) return 582;
        if (source == 26 && target == ((unsigned char)(129 + ((583) - 523)))) return 583;
        if (source == 28 && target == ((unsigned char)(129 + ((584) - 523)))) return 584;
        if (source == 71 && target == ((unsigned char)(129 + ((585) - 523)))) return 585;
        if (source == 128 && target == ((unsigned char)(129 + ((588) - 523)))) return 588;
        if ((source == 31 || source == 32 || source == 33) && target == ((unsigned char)(129 + ((589) - 523)))) return 589;
        if (source == 75 && target == ((unsigned char)(129 + ((590) - 523)))) return 590;
        if (source == 190 && target == ((unsigned char)(129 + ((591) - 523)))) return 591;
        if (source == 195 && (target == ((unsigned char)(129 + ((592) - 523))) || target == ((unsigned char)(129 + ((593) - 523))))) return 523 + (target - 129);
        if (source == 197 && (target == ((unsigned char)(129 + ((594) - 523))) || target == ((unsigned char)(129 + ((595) - 523))))) return 523 + (target - 129);
        if ((source == 93 || source == 94 || source == 95) && target == ((unsigned char)(129 + ((596) - 523)))) return 596;
        if ((source == 93 || source == 94 || source == 95) && target == ((unsigned char)(129 + ((597) - 523)))) return 597;
        if (source == 331 && target == ((unsigned char)(129 + ((598) - 523)))) return 598;

        if ((source == 17 || source == 18 || source == 19) && target == ((unsigned char)(129 + ((613) - 523)))) return 613;
        if ((source == 7 || source == 8) && target == ((unsigned char)(129 + ((615) - 523)))) return 615;
        if (source == 306 && target == ((unsigned char)(129 + ((614) - 523)))) return 614;
        if (source == 407 && target == ((unsigned char)(129 + ((609) - 523)))) return 609;
        return -1;
    }
    if (source == 555 && target == 112) return 112;


    if ((source == 573 || source == 574 || source == 575) && (target == 131 || target == 133)) return target;
    if (source == 561 && target == 159) return 159;
    if (source == 598 && target == 177) return 342;


    if (source == 609) { if (target == 254) return 407; if (target == 241) return 406; }
    if ((source == 610 || source == 611) && target == 229) return 394;
    if (source == 613 && target == 17) return 17;
    if (source == 614 && target == 254) return 306;
    if (source == 615 && (target == 7 || target == 8 || target == 9)) return target;
    if (target >= 129 && target < 129 + (619 - 523 + 1)) {
        return 523 + (target - 129);
    }
    if (sx_find(source) != ((void*)0)) {
        if (source == 549 || source == 550 || source == 556) {
            if (target == 39) return 445;
            if (target == 40) return 446;
            return target;
        }
        if (source == 551) return (target == 254) ? 351 : target;
        if (source == 552) return (target == 254) ? 367 : target;
        if (source == 553) return (target == 254) ? 369 : target;
        if (source == 554) return (target == 254) ? 371 : target;
        if (source == 557 && target == 254) return 489;
        if (source == 558 && target == 254) return 490;
        if (source == 559 && target == 254) return 491;
        if (source == 560) return target;
        if (source == 561) return (target == 254) ? 281 : target;
        if (source == 562) {
            if (target == 254) return 482; if (target == 253) return 483;
            if (target == 250) return 486; if (target == 251) return 487; if (target == 252) return 488;
            return target;
        }
        if (source == 563) {
            if (target == 254) return 484; if (target == 253) return 485;
            if (target == 250) return 486; if (target == 251) return 487; if (target == 252) return 488;
            return target;
        }
        if (source == 564 || source == 565 || source == 566 || source == 567 ||
            source == 568 || source == 569 || source == 570 ||
            source == 573 || source == 574 || source == 575 ||
            source == 581 || source == 582 || source == 583 || source == 584 || source == 585 ||
            source == 588 || source == 589 || source == 590) {
            return target;
        }
        if (source == 591) return (target == 254) ? 190 : target;
        if (source == 592 || source == 593) return (target == 254) ? 195 : target;
        if (source == 594 || source == 595) return (target == 254) ? 197 : target;
        if (source == 596 || source == 597) return (target == 254) ? 91 : target;
        if (source == 598) {
            if (target == 177) return 342;
            if (target == 122) return 430;
            if (target == 254) return 331;
            if (target == 51) return 447;
            return target;
        }
    }
    return -1;
}

static inline void sx_set_slots(unsigned char *p, const unsigned char t[4], const unsigned char c[4],
                                const unsigned char d[4], const unsigned char s[4], unsigned char def) {
    int j;
    (void)c;
    for (j = 0; j < 4; j++) {
        p[0x98 + j] = t[j];
        p[0x9C + j] = (d[j] || !c[j]) ? 0 : s[j];
        p[0xA0 + j] = d[j];
        p[0xA4 + j] = (t[j] == 255) ? 0 : (d[j] ? 1 : 2);
        p[0xA8 + j] = 255;
    }
    p[0xAC] = def;
}

static inline void sx_patch_param(int source, int costume, unsigned char *p) {
    int j, k;
    if (sx_find(source) == ((void*)0)) return;
    for (j = 0; j < 3; j++) {
        p[0xB4 + j] = 255; p[0xAE + j] = 0; p[0xB1 + j] = 0; p[0xB7 + j] = 255;
        for (k = 0; k < 4; k++) p[0xBA + 4 * j + k] = 255;
    }
    switch (source) {

    case 529: {
        int s2 = (costume >= 1), pu = (costume >= 2);
        const unsigned char t[4] = { ((unsigned char)(129 + ((530) - 523))), s2 ? ((unsigned char)(129 + ((531) - 523))) : 255, pu ? ((unsigned char)(129 + ((532) - 523))) : 255, 255 };
        const unsigned char c[4] = { 1, s2 ? 1 : 0, pu ? 1 : 0, 0 };
        const unsigned char d[4] = { 0, 0, 0, 0 };
        const unsigned char s[4] = { 1, s2 ? 2 : 0, pu ? 2 : 0, 0 };
        sx_set_slots(p, t, c, d, s, 0);
        break;
    }
    case 530: {
        int s2 = (costume >= 1), pu = (costume >= 2);
        const unsigned char t[4] = { s2 ? ((unsigned char)(129 + ((531) - 523))) : 255, pu ? ((unsigned char)(129 + ((532) - 523))) : 255, 255, ((unsigned char)(129 + ((529) - 523))) };
        const unsigned char c[4] = { s2 ? 1 : 0, pu ? 1 : 0, 0, 0 };
        const unsigned char d[4] = { 0, 0, 0, 1 };
        const unsigned char s[4] = { s2 ? 1 : 0, pu ? 2 : 0, 0, 1 };
        sx_set_slots(p, t, c, d, s, s2 ? 0 : 255);
        break;
    }
    case 531: {
        int pu = (costume >= 2);
        const unsigned char t[4] = { pu ? ((unsigned char)(129 + ((532) - 523))) : 255, 255, ((unsigned char)(129 + ((530) - 523))), ((unsigned char)(129 + ((529) - 523))) };
        const unsigned char c[4] = { pu ? 1 : 0, 0, 0, 0 };
        const unsigned char d[4] = { 0, 0, 1, 1 };
        const unsigned char s[4] = { pu ? 2 : 0, 0, 1, 1 };
        sx_set_slots(p, t, c, d, s, pu ? 0 : 255);
        break;
    }
    case 532: {
        const unsigned char t[4] = { 255, 255, ((unsigned char)(129 + ((531) - 523))), ((unsigned char)(129 + ((529) - 523))) };
        const unsigned char c[4] = { 0, 0, 0, 0 };
        const unsigned char d[4] = { 0, 0, 1, 1 };
        const unsigned char s[4] = { 0, 0, 1, 1 };
        sx_set_slots(p, t, c, d, s, 255);
        break;
    }

    case 533: { const unsigned char t[4]={((unsigned char)(129 + ((534) - 523))),255,255,255},c[4]={1,0,0,0},d[4]={0,0,0,0},s[4]={2,0,0,0}; sx_set_slots(p,t,c,d,s,0); break; }
    case 534: { const unsigned char t[4]={255,255,255,((unsigned char)(129 + ((533) - 523)))},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,1}; sx_set_slots(p,t,c,d,s,255); break; }

    case 535: { const unsigned char t[4]={((unsigned char)(129 + ((536) - 523))),((unsigned char)(129 + ((537) - 523))),((unsigned char)(129 + ((538) - 523))),255},c[4]={1,1,1,0},d[4]={0,0,0,0},s[4]={1,2,2,0}; sx_set_slots(p,t,c,d,s,0); break; }
    case 536: { const unsigned char t[4]={((unsigned char)(129 + ((537) - 523))),((unsigned char)(129 + ((538) - 523))),255,((unsigned char)(129 + ((535) - 523)))},c[4]={1,1,0,0},d[4]={0,0,0,1},s[4]={1,2,0,1}; sx_set_slots(p,t,c,d,s,0); break; }
    case 537: { const unsigned char t[4]={((unsigned char)(129 + ((538) - 523))),255,((unsigned char)(129 + ((536) - 523))),((unsigned char)(129 + ((535) - 523)))},c[4]={1,0,0,0},d[4]={0,0,1,1},s[4]={1,0,1,1}; sx_set_slots(p,t,c,d,s,0); break; }
    case 538: {
        int fp = (costume >= 1);
        const unsigned char t[4]={fp?((unsigned char)(129 + ((539) - 523))):255,255,((unsigned char)(129 + ((537) - 523))),((unsigned char)(129 + ((535) - 523)))},c[4]={fp?1:0,0,0,0},d[4]={0,0,1,1},s[4]={fp?2:0,0,1,1};
        sx_set_slots(p,t,c,d,s,fp?0:255); break;
    }
    case 539: { const unsigned char t[4]={255,255,((unsigned char)(129 + ((538) - 523))),((unsigned char)(129 + ((535) - 523)))},c[4]={0,0,0,0},d[4]={0,0,1,1},s[4]={0,0,1,1}; sx_set_slots(p,t,c,d,s,255); break; }

    case 549: {
        int rage = (costume < 4);
        const unsigned char t[4] = { ((unsigned char)(129 + ((556) - 523))), rage ? ((unsigned char)(129 + ((550) - 523))) : 255, 40, 39 };
        const unsigned char c[4] = { 1, rage ? 1 : 0, 0, 0 };
        const unsigned char d[4] = { 0, 0, 1, 1 };
        const unsigned char s[4] = { 1, rage ? 2 : 0, 0, 0 };
        sx_set_slots(p, t, c, d, s, 0);
        break;
    }
    case 556: {
        int rage = (costume < 4);
        const unsigned char t[4] = { rage ? ((unsigned char)(129 + ((550) - 523))) : 255, 255, ((unsigned char)(129 + ((549) - 523))), 39 };
        const unsigned char c[4] = { rage ? 1 : 0, 0, 0, 0 };
        const unsigned char d[4] = { 0, 0, 1, 1 };
        const unsigned char s[4] = { rage ? 2 : 0, 0, 0, 0 };
        sx_set_slots(p, t, c, d, s, rage ? 0 : 255);
        break;
    }
    case 550: {
        const unsigned char t[4] = { 255, 255, ((unsigned char)(129 + ((556) - 523))), 39 };
        const unsigned char c[4] = { 0, 0, 0, 0 };
        const unsigned char d[4] = { 0, 0, 1, 1 };
        const unsigned char s[4] = { 0, 0, 0, 0 };
        sx_set_slots(p, t, c, d, s, 255);
        break;
    }
    case 551: { const unsigned char t[4]={255,255,254,254},c[4]={0,0,0,0},d[4]={0,0,1,1},s[4]={0,0,1,1}; sx_set_slots(p,t,c,d,s,255); break; }
    case 552: { const unsigned char t[4]={255,255,254,254},c[4]={0,0,0,0},d[4]={0,0,1,1},s[4]={0,0,1,1}; sx_set_slots(p,t,c,d,s,255); p[0xB4]=206;p[0xAE]=3;p[0xB1]=2;p[0xB7]=204;p[0xBA]=204; break; }
    case 553: { const unsigned char t[4]={255,255,254,254},c[4]={0,0,0,0},d[4]={0,0,1,1},s[4]={0,0,1,1}; sx_set_slots(p,t,c,d,s,255); p[0xB4]=206;p[0xAE]=3;p[0xB1]=2;p[0xB7]=202;p[0xBA]=202; break; }
    case 554: { const unsigned char t[4]={255,255,254,254},c[4]={0,0,0,0},d[4]={0,0,1,1},s[4]={0,0,1,1}; sx_set_slots(p,t,c,d,s,255); break; }
    case 555: { const unsigned char t[4]={255,255,255,112},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,0}; sx_set_slots(p,t,c,d,s,255); break; }

    case 557: case 558: case 559: {
        const unsigned char t[4]={255,255,255,254},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,1};
        sx_set_slots(p,t,c,d,s,255); break;
    }
    case 560: {
        const unsigned char t[4]={4,5,6,3},c[4]={1,1,1,0},d[4]={0,0,0,1},s[4]={1,2,3,1};
        sx_set_slots(p,t,c,d,s,0); break;
    }
    case 561: {
        const unsigned char t[4]={255,255,254,159},c[4]={0,0,0,0},d[4]={0,0,1,1},s[4]={0,0,1,1};
        sx_set_slots(p,t,c,d,s,255); break;
    }
    case 562: {
        const unsigned char t[4]={255,255,253,254},c[4]={0,0,0,0},d[4]={0,0,1,1},s[4]={0,0,1,1};
        sx_set_slots(p,t,c,d,s,255);



        {int j;const unsigned char f[3]={250,251,252},fc[3]={3,3,4};for(j=0;j<3;j++){p[0xB4+j]=f[j];p[0xAE + j]=fc[j];p[0xB1+j]=1;p[0xB7+j]=255;p[0xBA+4*j]=255;p[0xBA+4*j+1]=255;}}
        break;
    }
    case 563: {
        const unsigned char t[4]={255,255,253,254},c[4]={0,0,0,0},d[4]={0,0,1,1},s[4]={0,0,1,1};
        sx_set_slots(p,t,c,d,s,255);
        {int j;const unsigned char f[3]={250,251,252},fc[3]={3,3,4};for(j=0;j<3;j++){p[0xB4+j]=f[j];p[0xAE + j]=fc[j];p[0xB1+j]=1;p[0xB7+j]=255;p[0xBA+4*j]=255;p[0xBA+4*j+1]=255;}}
        break;
    }
    case 564: {
        if (costume == 4) {
            const unsigned char t[4]={((unsigned char)(129 + ((613) - 523))),255,19,17},c[4]={1,0,0,0},d[4]={0,0,1,1},s[4]={2,0,1,1}; sx_set_slots(p,t,c,d,s,0);
        } else {
            const unsigned char t[4]={255,255,19,17},c[4]={0,0,0,0},d[4]={0,0,1,1},s[4]={0,0,1,1}; sx_set_slots(p,t,c,d,s,255);
        }
        break;
    }
    case 565: {
        const unsigned char t[4]={255,255,47,46},c[4]={0,0,0,0},d[4]={0,0,1,1},s[4]={0,0,1,1};
        sx_set_slots(p,t,c,d,s,255);
        {int j;const unsigned char f[3]={48,49,50},fc[3]={3,3,4};for(j=0;j<3;j++){p[0xB4+j]=f[j];p[0xAE + j]=fc[j];p[0xB1+j]=1;p[0xB7+j]=44;p[0xBA+4*j]=44;p[0xBA+4*j+1]=45;p[0xBA+4*j+2]=((unsigned char)(129 + ((566) - 523)));}}
        break;
    }
    case 566: {
        const unsigned char t[4]={255,255,45,44},c[4]={0,0,0,0},d[4]={0,0,1,1},s[4]={0,0,1,1};
        sx_set_slots(p,t,c,d,s,255);
        {int j;const unsigned char f[3]={48,49,50},fc[3]={3,3,4};for(j=0;j<3;j++){p[0xB4+j]=f[j];p[0xAE + j]=fc[j];p[0xB1+j]=1;p[0xB7+j]=46;p[0xBA+4*j]=46;p[0xBA+4*j+1]=47;p[0xBA+4*j+2]=((unsigned char)(129 + ((565) - 523)));}}
        break;
    }
    case 567: { const unsigned char t[4]={50,255,49,48},c[4]={1,0,0,0},d[4]={0,0,1,1},s[4]={2,0,1,1}; sx_set_slots(p,t,c,d,s,0); break; }
    case 568: { const unsigned char t[4]={255,255,255,77},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,1}; sx_set_slots(p,t,c,d,s,255); break; }
    case 569: { const unsigned char t[4]={255,255,255,80},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,1}; sx_set_slots(p,t,c,d,s,255); break; }
    case 570: { const unsigned char t[4]={255,255,255,121},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,1}; sx_set_slots(p,t,c,d,s,255); break; }
    case 571: { int ssj=(costume>=2); const unsigned char t[4]={ssj?((unsigned char)(129 + ((572) - 523))):255,255,255,255},c[4]={ssj?1:0,0,0,0},d[4]={0,0,0,0},s[4]={ssj?1:0,0,0,0}; sx_set_slots(p,t,c,d,s,ssj?0:255); break; }
    case 572: { const unsigned char t[4]={255,255,255,((unsigned char)(129 + ((571) - 523)))},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,1}; sx_set_slots(p,t,c,d,s,255); break; }
    case 573: { const unsigned char t[4]={((unsigned char)(129 + ((574) - 523))),255,133,131},c[4]={1,0,0,0},d[4]={0,0,1,1},s[4]={2,0,1,1}; sx_set_slots(p,t,c,d,s,0); break; }
    case 574: { int ssj4=(costume>=4); const unsigned char t[4]={ssj4?((unsigned char)(129 + ((575) - 523))):255,255,((unsigned char)(129 + ((573) - 523))),131},c[4]={ssj4?1:0,0,0,0},d[4]={0,0,1,1},s[4]={ssj4?2:0,0,1,1}; sx_set_slots(p,t,c,d,s,ssj4?0:255); break; }
    case 575: { const unsigned char t[4]={255,255,((unsigned char)(129 + ((574) - 523))),131},c[4]={0,0,0,0},d[4]={0,0,1,1},s[4]={0,0,1,1}; sx_set_slots(p,t,c,d,s,255); break; }
    case 576: { const unsigned char t[4]={((unsigned char)(129 + ((577) - 523))),255,255,255},c[4]={1,0,0,0},d[4]={0,0,0,0},s[4]={2,0,0,0}; sx_set_slots(p,t,c,d,s,0); break; }
    case 577: { const unsigned char t[4]={255,255,255,((unsigned char)(129 + ((576) - 523)))},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,1}; sx_set_slots(p,t,c,d,s,255); break; }
    case 578: {
        const unsigned char t[4]={255,255,255,255},c[4]={0,0,0,0},d[4]={0,0,0,0},s[4]={0,0,0,0};
        sx_set_slots(p,t,c,d,s,255);
        p[0xB4]=((unsigned char)(129 + ((580) - 523)));p[0xAE]=3;p[0xB1]=1;p[0xB7]=((unsigned char)(129 + ((579) - 523)));p[0xBA]=((unsigned char)(129 + ((579) - 523)));
        break;
    }
    case 579: {
        const unsigned char t[4]={255,255,255,255},c[4]={0,0,0,0},d[4]={0,0,0,0},s[4]={0,0,0,0};
        sx_set_slots(p,t,c,d,s,255);
        p[0xB4]=((unsigned char)(129 + ((580) - 523)));p[0xAE]=3;p[0xB1]=1;p[0xB7]=((unsigned char)(129 + ((578) - 523)));p[0xBA]=((unsigned char)(129 + ((578) - 523)));
        break;
    }
    case 580: { const unsigned char t[4]={255,255,255,255},c[4]={0,0,0,0},d[4]={0,0,0,0},s[4]={0,0,0,0}; sx_set_slots(p,t,c,d,s,255); break; }
    case 581: { const unsigned char t[4]={255,255,255,25},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,1}; sx_set_slots(p,t,c,d,s,255); break; }
    case 582: { const unsigned char t[4]={255,255,255,27},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,1}; sx_set_slots(p,t,c,d,s,255); break; }
    case 583: { const unsigned char t[4]={255,255,255,26},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,1}; sx_set_slots(p,t,c,d,s,255); break; }
    case 584: { const unsigned char t[4]={255,255,255,28},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,1}; sx_set_slots(p,t,c,d,s,255); break; }
    case 585: { const unsigned char t[4]={255,255,255,71},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,1}; sx_set_slots(p,t,c,d,s,255); break; }
    case 586: { int ssj=(costume==1); const unsigned char t[4]={ssj?((unsigned char)(129 + ((587) - 523))):255,255,255,255},c[4]={ssj?1:0,0,0,0},d[4]={0,0,0,0},s[4]={ssj?1:0,0,0,0}; sx_set_slots(p,t,c,d,s,ssj?0:255); break; }
    case 587: { const unsigned char t[4]={255,255,255,((unsigned char)(129 + ((586) - 523)))},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,1}; sx_set_slots(p,t,c,d,s,255); break; }
    case 588: { const unsigned char t[4]={255,255,255,128},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,1}; sx_set_slots(p,t,c,d,s,255); break; }
    case 589: { const unsigned char t[4]={255,255,33,31},c[4]={0,0,0,0},d[4]={0,0,1,1},s[4]={0,0,1,1}; sx_set_slots(p,t,c,d,s,255); break; }
    case 590: { const unsigned char t[4]={255,255,255,75},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,1}; sx_set_slots(p,t,c,d,s,255); break; }
    case 591: { const unsigned char t[4]={255,255,255,254},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,1}; sx_set_slots(p,t,c,d,s,255); break; }
    case 592: case 593: case 594: case 595: { const unsigned char t[4]={255,255,255,254},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,1}; sx_set_slots(p,t,c,d,s,255); break; }
    case 596: { int fp=(costume==0); int fifth=(costume==4); const unsigned char t[4]={((unsigned char)(129 + ((597) - 523))),fp?95:(fifth?96:255),255,254},c[4]={1,(fp||fifth)?1:0,0,0},d[4]={0,0,0,1},s[4]={2,(fp||fifth)?2:0,0,1}; sx_set_slots(p,t,c,d,s,255); break; }
    case 597: { int fp=(costume==0); int fifth=(costume==4); const unsigned char t[4]={fp?95:(fifth?96:255),255,255,254},c[4]={(fp||fifth)?1:0,0,0,0},d[4]={0,0,0,1},s[4]={(fp||fifth)?2:0,0,0,1}; sx_set_slots(p,t,c,d,s,255); break; }
    case 598: { const unsigned char t[4]={177,122,254,51},c[4]={1,1,0,0},d[4]={0,0,1,1},s[4]={2,3,1,1}; sx_set_slots(p,t,c,d,s,0); break; }

    case 602: { const unsigned char t[4]={((unsigned char)(129 + ((603) - 523))),((unsigned char)(129 + ((604) - 523))),255,255},c[4]={1,1,0,0},d[4]={0,0,0,0},s[4]={1,2,0,0}; sx_set_slots(p,t,c,d,s,0); break; }
    case 603: { const unsigned char t[4]={((unsigned char)(129 + ((604) - 523))),255,255,((unsigned char)(129 + ((602) - 523)))},c[4]={1,0,0,0},d[4]={0,0,0,1},s[4]={2,0,0,1}; sx_set_slots(p,t,c,d,s,0); break; }
    case 604: { const unsigned char t[4]={255,255,((unsigned char)(129 + ((603) - 523))),((unsigned char)(129 + ((602) - 523)))},c[4]={0,0,0,0},d[4]={0,0,1,1},s[4]={0,0,1,1}; sx_set_slots(p,t,c,d,s,255); p[2]=4; break; }
    case 605: { const unsigned char t[4]={((unsigned char)(129 + ((606) - 523))),255,255,255},c[4]={1,0,0,0},d[4]={0,0,0,0},s[4]={2,0,0,0}; sx_set_slots(p,t,c,d,s,0); break; }
    case 606: { const unsigned char t[4]={255,255,255,((unsigned char)(129 + ((605) - 523)))},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,1}; sx_set_slots(p,t,c,d,s,255); break; }
    case 607: { const unsigned char t[4]={((unsigned char)(129 + ((608) - 523))),255,255,255},c[4]={1,0,0,0},d[4]={0,0,0,0},s[4]={2,0,0,0}; sx_set_slots(p,t,c,d,s,0); break; }
    case 608: { const unsigned char t[4]={255,255,255,((unsigned char)(129 + ((607) - 523)))},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,1}; sx_set_slots(p,t,c,d,s,255); p[2]=4; break; }
    case 609: { const unsigned char t[4]={255,255,241,254},c[4]={0,0,0,0},d[4]={0,0,1,1},s[4]={0,0,1,1}; sx_set_slots(p,t,c,d,s,255); p[2]=4; break; }
    case 610: { const unsigned char t[4]={((unsigned char)(129 + ((611) - 523))),229,255,255},c[4]={1,1,0,0},d[4]={0,0,0,0},s[4]={1,3,0,0}; sx_set_slots(p,t,c,d,s,0); break; }
    case 611: { const unsigned char t[4]={229,255,255,((unsigned char)(129 + ((610) - 523)))},c[4]={1,0,0,0},d[4]={0,0,0,1},s[4]={2,0,0,1}; sx_set_slots(p,t,c,d,s,0); break; }
    case 613: { const unsigned char t[4]={255,255,((unsigned char)(129 + ((564) - 523))),17},c[4]={0,0,0,0},d[4]={0,0,1,1},s[4]={0,0,1,1}; sx_set_slots(p,t,c,d,s,255); break; }
    case 614: { const unsigned char t[4]={255,255,255,254},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,1}; sx_set_slots(p,t,c,d,s,255); break; }
    case 615: { const unsigned char t[4]={9,255,8,7},c[4]={1,0,0,0},d[4]={0,0,1,1},s[4]={2,0,1,1}; sx_set_slots(p,t,c,d,s,0); break; }
    case 616: { const unsigned char t[4]={((unsigned char)(129 + ((617) - 523))),255,255,255},c[4]={1,0,0,0},d[4]={0,0,0,0},s[4]={2,0,0,0}; sx_set_slots(p,t,c,d,s,0); break; }
    case 617: { const unsigned char t[4]={255,255,255,((unsigned char)(129 + ((616) - 523)))},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,1}; sx_set_slots(p,t,c,d,s,255); break; }
    case 618: { const unsigned char t[4]={((unsigned char)(129 + ((619) - 523))),255,255,255},c[4]={1,0,0,0},d[4]={0,0,0,0},s[4]={2,0,0,0}; sx_set_slots(p,t,c,d,s,0); break; }
    case 619: { const unsigned char t[4]={255,255,255,((unsigned char)(129 + ((618) - 523)))},c[4]={0,0,0,0},d[4]={0,0,0,1},s[4]={0,0,0,1}; sx_set_slots(p,t,c,d,s,255); break; }
    default: { const unsigned char t[4]={255,255,255,255},c[4]={0,0,0,0},d[4]={0,0,0,0},s[4]={0,0,0,0}; sx_set_slots(p,t,c,d,s,255); break; }
    }
}
# 8 "/tmp/bt3-af-1213-gt/port/src/plat_fighters.c" 2
# 1 "port/include/mod_costume_variants.h" 1



typedef struct {
    int chara;
    int costume;
    int variantIdx;
    const char *powerOverride;
    int hpOverride;
} CostumeVariantEntry;

static const CostumeVariantEntry kCostumeVariants[] = {

    { 445, 0, 0, "110M", 150000 },
    { 445, 1, 1, "110M", 150000 },
    { 445, 2, 2, "110M", 150000 },
    { 445, 3, 3, "110M", 150000 },
    { 446, 0, 4, "5.5MM", 260000 },
    { 446, 1, 5, "5.5MM", 260000 },
    { 446, 2, 6, "5.5MM", 260000 },
    { 446, 3, 7, "5.5MM", 260000 },

    { 444, 2, 8, ((void*)0), 0 },
    { 444, 3, 9, ((void*)0), 0 },

    { 66, 1, 10, "5.000", 60000 },
    { 191, 1, 11, "30.000", 80000 },

    { 491, 4, 12, ((void*)0), 0 },
    { 489, 4, 13, ((void*)0), 0 },

    { 351, 1, 14, ((void*)0), 0 },
    { 352, 1, 15, ((void*)0), 0 },
    { 367, 1, 16, ((void*)0), 0 },
    { 368, 1, 17, ((void*)0), 0 },
    { 369, 1, 18, ((void*)0), 0 },
    { 400, 1, 19, ((void*)0), 0 },
    { 370, 1, 20, ((void*)0), 0 },
    { 371, 1, 21, ((void*)0), 0 },
    { 372, 1, 22, ((void*)0), 0 },

    { 482, 4, 23, ((void*)0), 0 },
    { 483, 4, 24, ((void*)0), 0 },
    { 484, 4, 25, ((void*)0), 0 },
    { 485, 4, 26, ((void*)0), 0 },

    { 112, 3, 27, "25MM", 310000 },


    { 489, 5, 79, ((void*)0), 0 },
    { 490, 4, 80, ((void*)0), 0 },
    { 491, 5, 81, ((void*)0), 0 },
    { 159, 4, -1, "85M", 150000 },
    { 160, 4, -1, "4.25MM", 255000 },
    { 163, 4, -1, "8.5MM", 275000 },
    { 281, 4, -1, "34MM", 310000 },
    { 482, 5, 37, "45M", 120000 },
    { 482, 6, 38, "45M", 120000 },
    { 483, 5, 39, "2.25MM", 220000 },
    { 484, 5, 40, "45M", 120000 },
    { 484, 6, 68, "45M", 120000 },
    { 485, 5, 41, "2.25MM", 220000 },
    { 485, 6, 69, "2.25MM", 220000 },
    { 563, 5, 70, "4.5MM", 235000 },
    { 563, 6, 71, "4.5MM", 235000 },
    { 17, 3, 42, "100M", 150000 },
    { 18, 3, 43, "5MM", 260000 },
    { 19, 3, 44, "10MM", 280000 },
    { 46, 2, 45, "20M", 120000 },
    { 47, 2, 46, "1MM", 205000 },
    { 44, 3, 47, "20M", 120000 },
    { 45, 3, 48, "1MM", 205000 },
    { 77, 2, 49, ((void*)0), 0 },
    { 77, 3, 50, ((void*)0), 0 },
    { 77, 4, -1, "3M", 100000 },
    { 80, 3, 53, ((void*)0), 0 },
    { 80, 4, 54, ((void*)0), 0 },
    { 80, 5, -1, "4M", 105000 },
    { 121, 4, 57, "3M", 100000 },
    { 131, 3, 58, "150M", 160000 },
    { 132, 3, 59, "7.5MM",270000 },
    { 133, 3, 60, "200MM",405000 },
    { 131, 4, 58, "1MM", 205000 },
    { 132, 4, 59, "50MM", 365000 },
    { 133, 4, 60, "2.5B", 560000 },
    { 573, 4, -1, "5B", 620000 },
    { 574, 4, -1, "10B", 680000 },
    { 489, 6, 61, ((void*)0), 0 },
    { 489, 7, 62, ((void*)0), 0 },
    { 490, 5, 63, ((void*)0), 0 },
    { 490, 6, 64, ((void*)0), 0 },
    { 490, 7, 65, ((void*)0), 0 },
    { 491, 6, 66, ((void*)0), 0 },
    { 491, 7, 67, ((void*)0), 0 },
    { 175, 0, 72, ((void*)0), 0 },
    { 188, 0, 73, ((void*)0), 0 },
    { 25, 3, -1, "7.5M", 110000 },
    { 27, 3, -1, "13M", 120000 },
    { 26, 2, -1, "6.5M", 105000 },
    { 28, 3, -1, "2.5M", 100000 },
    { 71, 4, -1, "10M", 115000 },
    { 586, 1, -1, "10M", 115000 },
    { 128, 2, 74, "350M", 175000 },
    { 31, 2, -1, "30M", 125000 },
    { 32, 2, -1, "1.5MM", 215000 },
    { 33, 2, -1, "3MM", 240000 },
    { 75, 2, 75, "3M", 100000 },
    { 190, 2, 76, "3.5M", 105000 },

    { 155, 0, -1, "320", 80000 },
    { 155, 1, -1, "260", 70000 },

    { 118, 4, -1, "1M", 90000 },
    { 118, 5, -1, "1M", 90000 },
    { 173, 4, -1, "3M", 0 },
    { 173, 5, -1, "3M", 0 },
    { 173, 2, -1, "371", 0 },
    { 323, 2, 77, "2.7M", 100000 },
    { 324, 2, 78, "3.1M", 100000 },

    { 389, 2, 28, "22.000M", 340000 },
    { 389, 3, 28, "100MM", 440000 },
    { 389, 4, 28, "2B", 520000 },
    { 389, 5, 28, "20B", 620000 },
    { 389, 6, 28, "450B", 850000 },
    { 389, 7, 29, "1.100B", 950000 },

    { 420, 2, 30, ((void*)0), 0 },
    { 421, 2, 31, ((void*)0), 0 },



    { 425, 6, 82, ((void*)0), 0 },

    { 406, 1, 86, ((void*)0), 0 },
    { 406, 2, 87, ((void*)0), 0 },
    { 406, 3, 88, ((void*)0), 0 },


    { 17, 4, -1, "101M", 150000 },
    { 18, 4, -1, "5.060M", 260000 },
    { 19, 4, -1, "10.125M", 280000 },

    { 62, 3, -1, "1MM", 140000 },
    { 27, 2, -1, "90M", 150000 },
    { 110, 1, -1, "45MM", 0 },
    { 66, 3, -1, "139", 0 },
    { 191, 3, -1, "180", 0 },
    { 260, 0, -1, "28MM", 0 },
    { 211, 3, -1, "30.000", 0 },
    { 113, 0, -1, "25MM", 0 },
    { 113, 1, -1, "25MM", 0 },
    { 113, 2, -1, "100MM", 440000 },
    { 13, 4, -1, ((void*)0), 90000 },
    { 167, 2, -1, ((void*)0), 155000 },
    { 167, 3, -1, ((void*)0), 155000 },
    { 409, 2, -1, ((void*)0), 155000 },
    { 3, 2, -1, ((void*)0), 150000 },
    { 7, 2, -1, ((void*)0), 150000 },
    { 7, 3, -1, ((void*)0), 150000 },
};

static inline const CostumeVariantEntry *cv_find(int chara, int costume) {
    unsigned i;
    if ((chara == 445 || chara == 446) && costume >= 4 && costume <= 6) {
        costume = (costume == 4) ? 0 : (costume == 5) ? 2 : 3;
    }
    if ((chara == 160 || chara == 163 || chara == 281) && costume >= 4 && costume <= 6) {
        costume = 4;
    }
    if ((chara == 483) && costume == 6) {
        costume = 5;
    }
    for (i = 0; i < sizeof(kCostumeVariants) / sizeof(kCostumeVariants[0]); i++) {
        if (kCostumeVariants[i].chara == chara && kCostumeVariants[i].costume == costume) {
            return &kCostumeVariants[i];
        }
    }
    return ((void*)0);
}

static inline const char *cv_power_override(int chara, int costume) {
    const CostumeVariantEntry *v = cv_find(chara, costume);
    if (v && v->powerOverride) return v->powerOverride;
    if (chara == 486 && costume == 2) return "9MM";
    if (chara == 487 && costume == 2) return "450MM";
    if (chara == 488 && costume == 2) return "3.6B";
    if (chara == 48 && costume == 2) return "4MM";
    if (chara == 49 && costume == 2) return "200MM";
    if (chara == 50 && costume == 2) return "1.6B";
    if (chara == 567 && costume == 2) return "400MM";
    if (chara == 571 && costume >= 2) return "7M";
    if (chara == 572 && costume >= 2) return "350M";
    if (chara == 573 && costume == 4) return "1B";
    if (chara == 574 && costume == 4) return "20B";
    if (chara == 564 && costume == 4) return "54MM";
    return ((void*)0);
}

static inline int cv_hp_override(int chara, int costume) {
    const CostumeVariantEntry *v = cv_find(chara, costume);
    if (v && v->hpOverride > 0) return v->hpOverride;
    if (chara == 486 && costume == 2) return 275000;
    if (chara == 487 && costume == 2) return 665000;
    if (chara == 488 && costume == 2) return 830000;
    if (chara == 48 && costume == 2) return 250000;
    if (chara == 49 && costume == 2) return 525000;
    if (chara == 50 && costume == 2) return 780000;
    if (chara == 567 && costume == 2) return 640000;
    if (chara == 571 && costume >= 2) return 110000;
    if (chara == 572 && costume >= 2) return 175000;
    if (chara == 573 && costume == 4) return 750000;
    if (chara == 574 && costume == 4) return 920000;
    if (chara == 564 && costume == 4) return 360000;
    return 0;
}

static inline int cv_file_id(int chara, int costume, int damaged, int kind) {
    const CostumeVariantEntry *v = cv_find(chara, costume);
    int base;
    if (v == ((void*)0) || v->variantIdx < 0) return -1;
    if (chara == 389 && (v->variantIdx == 28 || v->variantIdx == 29) && (kind == 1 || kind == 2)) {
        return 0x43000000 | (11400 + (v->variantIdx - 28) * 2 + (kind == 2 ? 1 : 0));
    }
    base = 11000 + v->variantIdx * 4;
    if (kind == 0) return 0x43000000 | (base + (damaged ? 1 : 0));
    if (kind == 4) return 0x43000000 | (base + 2);
    return -1;
}
# 9 "/tmp/bt3-af-1213-gt/port/src/plat_fighters.c" 2
# 51 "/tmp/bt3-af-1213-gt/port/src/plat_fighters.c"
# 1 "/tmp/bt3-af-1213-gt/port/src/gs/menu_labels.h" 1



# 1 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 1 3
# 88 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 3
# 1 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_ptrdiff_t.h" 1 3
# 89 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 2 3




# 1 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_size_t.h" 1 3
# 94 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 2 3
# 103 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 3
# 1 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_wchar_t.h" 1 3
# 104 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 2 3
# 128 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 3
# 1 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_offsetof.h" 1 3
# 129 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 2 3
# 5 "/tmp/bt3-af-1213-gt/port/src/gs/menu_labels.h" 2







enum { MENU_LABELS_MADE = 0, MENU_LABELS_OTHER_DISC = 1, MENU_LABELS_FAILED = -1 };






int MenuLabels_Make(const char *dataDir, const char *outDir, int anyDisc, char *why, size_t whyLen);



long MenuLabels_Unpack(const unsigned char *data, size_t len, unsigned char *out, size_t size);






int MenuLabels_MainItem(const char *dataDir, unsigned char *out[2]);



void MenuLabels_ItemPixels(const unsigned char *pic, const unsigned char *table, unsigned char *out);
# 52 "/tmp/bt3-af-1213-gt/port/src/plat_fighters.c" 2
# 1 "port/include/plat_beta8.h" 1






int Port_Beta8CostumeSelectable(int,int);
int Port_Beta8NextCostume(int,int,int,int);
int Port_Beta8CostumeCount(int chara,int *costume);
int Port_Beta8FileId(int chara, int costume, int damaged, int kind);

int Port_Beta8VoiceFileId(int chara,int language);
int Port_Beta8ResolveFile(int chara,int costume,int damaged,int kind,int stock_id);
int Port_Beta8CharacterForModel(int file_id);
int Port_Beta8PortraitFileId(int chara,int costume);
int Port_Beta8PortraitResolve(int chara,int costume,int legacy_id);
int Port_Beta8HasCharacter(int chara);
int Port_Beta8HasEntry(int chara);
int Port_Beta8SizeClass(int chara,int costume);
int Port_Beta8HasParam(int chara);
int Port_Beta8IsTransform(int source, int target);
int Port_Beta8IsAnyTransform(int target);
int Port_Beta8MemberFileId(int chara,int side);
void *Port_Beta8LoadSmallPortrait(int chara,int costume);
void Port_Beta8FreeSmallPortrait(void *data);
void *Port_Beta8LoadChipBundle(int chara);
void Port_Beta8FreeChipBundle(void *data);
int Port_Beta8StockAlias(int chara);
void Port_Beta8PowerIdentity(int *chara,int *costume);
int Port_Beta8FormAllowed(int base,int costume,int target);
int Port_Beta8FormList(int id, int *out, int max);
int Port_Beta8PatchFormParam(int chara, void *param);
int Port_Beta8FormTarget(int source, int target);
int Port_Beta8FormSlotTarget(int source, int slot, int target);
int Port_Beta8FusionResult(int source, int scost, int partner, int pcost, int result);
int Port_Beta8FusionStockId(int chara);
int Port_Beta8FusionPartnerAlias(int stock);
int Port_Beta8AppendSelectForms(int chara,int *forms,int count,int capacity);
void Port_Beta8PatchPowerText(void *section);
void Port_Beta8ApplyMemberStats(void *rows,int count);
int Port_Beta8UsesMemberStats(int chara);
int Port_Beta8EffectTier(int chara);
float Port_Beta8AuraMultiplier(int chara);
void Port_Beta8ChargeReset(void);
float Port_Beta8ChargeUpdate(int player,int obj,int chara,int charging);
float Port_Beta8ChargeScale(int obj);
int Port_Beta8Ssj4Object(int obj);
void Port_Beta8Ssj4Load(int obj,int chara,void*param);
void Port_Beta8Ssj4TraceAura(int obj,int flags);
int Port_Beta8CostumeIdentity(int,int);
int Port_Beta8SelectFormOwner(int);
int Port_Beta8HasFormPolicy(int,int);
void Port_Beta8PatchCostumeFormParam(int,int,void*);
int Port_Beta8CostumeFormTarget(int,int,int);
int Port_Beta8FormSlotTargetForCostume(int,int,int,int);
int Port_Beta8TransformCostume(int,int,int);

const char *Port_Beta8DragonName(int);
void Port_Beta8PatchDragonNames(void*);
int Port_Beta8ExtraFormField(int,int,int,int);
# 53 "/tmp/bt3-af-1213-gt/port/src/plat_fighters.c" 2
# 1 "port/include/v05_roster_rules.h" 1



static void V05GokoroRecipes(int chara,unsigned char *p){
 int k,j,found=0,slot=-1;
 if(!p)return;
 if(chara==3){
  if(p[0xB6]==255){
   p[0xB0]=1;p[0xB3]=2;p[0xB6]=247;p[0xB9]=23;
   for(k=0;k<4;k++)p[0xC2+k]=23;
   return;
  }
  for(k=0;k<4;k++)if(p[0xBA + k]==23)found=1;
  if(!found){
   for(k=0;k<4;k++)if(p[0xBA + k]==255){slot=k;break;}
   if(slot<0)for(k=1;k<4&&slot<0;k++)for(j=0;j<k;j++)if(p[0xBA + k]==p[0xBA + j]){slot=k;break;}
   if(slot>=0)p[0xBA + slot]=23;
  }
 }else if(chara==23){
  p[0xB0]=1;p[0xB3]=2;p[0xB6]=247;p[0xB9]=3;
  for(k=0;k<4;k++)p[0xC2+k]=3;
 }else if(chara==247){
  for(k=0;k<4;k++)p[0x98+k]=255;
  p[0xAC]=255;for(k=0;k<3;k++)p[0xB4+k]=255;
  for(k=0;k<12;k++)p[0xBA+k]=255;
 }
}
# 54 "/tmp/bt3-af-1213-gt/port/src/plat_fighters.c" 2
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

{215,2800},{214,2801},{224,2802},{234,2803},{616,2804},{247,2805},{680,2806},{681,2807},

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
# 55 "/tmp/bt3-af-1213-gt/port/src/plat_fighters.c" 2
# 1 "/tmp/bt3-af-1213-gt/port/src/plat_fighters.h" 1
# 11 "/tmp/bt3-af-1213-gt/port/src/plat_fighters.h"
# 1 "/tmp/bt3-af-1213-gt/port/src/../include/port_fighters.h" 1
# 19 "/tmp/bt3-af-1213-gt/port/src/../include/port_fighters.h"
int Port_FightExtras(void);
int Port_FightChara(int k);
int Port_FightCostume(int k);
int Port_FightTeam(int k);
int Port_FightLevel(int k);
int Port_FightMember(int k);
int Port_FightRoster(void);



extern int gPortExtraSlot[(16 - 2)], gPortExtraObj[(16 - 2)];
extern int gPortExtraObjs;
int Port_IsFormAllowed(int currentChara, int costume, int targetChara);
# 12 "/tmp/bt3-af-1213-gt/port/src/plat_fighters.h" 2


int Port_ExtraCount(void);
int Port_LocalPlayers(void);
void Port_LocalPlayersSet(int n);
int Port_LocalPlayersPreference(void);
void Port_LocalPlayersMatchSet(int n);
int Port_ExtraChara(int index);
int Port_ExtraTeam(int index);
int Port_ExtraLevel(int index);
void Port_ExtraSet(int count, int index, int chara, int team, int level);
void Port_ExtraSetFighter(int index, int chara, int team, int level);
int Port_ExtraCharaOk(int chara, char *why, int size);
int Port_ExtraLast(void);
int Port_ExtraSetup(int mode, int members0, int members1, int split, int replay, int script);
int Port_ExtraAdd(int side, int index, int chara, int costume, int level);
void Port_ExtraDone(void);
int Port_TestRoster(int side, int index);
const char *Port_CharaName(int chara);


enum { PORT_MODE_NONE, PORT_MODE_TEAM, PORT_MODE_FFA, PORT_MODE_TRAINING, PORT_MODE_COUNT };

typedef struct PortModesView {
    int hint;
    int set;
    int cursor;
    int players;
} PortModesView;

void Port_ModesView(PortModesView *out);
int Port_ModesFight(void);
int Port_ModesCount(void);
const char *Port_ModesName(int mode);
const char *Port_ModesPlayersName(int n);
# 56 "/tmp/bt3-af-1213-gt/port/src/plat_fighters.c" 2
# 67 "/tmp/bt3-af-1213-gt/port/src/plat_fighters.c"
struct PortProgressStub { int unk0, baseFile; };
extern struct PortProgressStub *__ptr32 __uptr gProgress;
__attribute__((weak)) struct PortProgressStub *__ptr32 __uptr gProgress = ((void*)0);






extern int Port_Setting(const char *name, int def);
extern void Port_SettingSave(const char *name, int value);
extern void Port_SettingsWrite(void);
__attribute__((weak)) int Battle_GetMode(void) { return 0; }
extern int Port_FilePath(int ptid, int flid, const char *fname, char *out, int size);
extern int Port_NetActive(void);
extern int PortA11y_Utf8(char *out, int cap, const uint16_t *str);


typedef struct FightExtra {
    int chara, costume, team, level;
    int member;
    int pad;
    int consumed;
} FightExtra;
static FightExtra sFight[(16 - 2)];
static int sFightCount;
static int sFightRoster;
static const char *sFightFrom = "";
static int sFightSplit;

enum { EXTRA_NONE, EXTRA_IN, EXTRA_MODE, EXTRA_TEAMS, EXTRA_SPLIT, EXTRA_REPLAY, EXTRA_SCRIPT, EXTRA_ONLINE, EXTRA_FILES };
static volatile int sLast = EXTRA_NONE;



typedef char SettingName[24];
static const char *setting_name(SettingName out, int index, const char *what) {
    snprintf(out, sizeof(SettingName), "extra%d_%s", index, what);
    return out;
}


int Port_ExtraCount(void) {
    int n = Port_Setting("extra_fighters", 0);
    return n < 0 ? 0 : n > (16 - 2) ? (16 - 2) : n;
}




# 1 "port/include/mod_coop_native.inc" 1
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
# 2 "port/include/mod_coop_native.inc" 2
static struct CoopSetup sCoop;
static int sCoopActive,sCoopTraining;
int Port_CoopActive(void){return sCoopActive&&!Port_NetActive();}
void Port_CoopConfigure(int n,int a,int b,int c,int d,int training){int i,t[4]={a,b,c,d};sCoopActive=0;if(n<2||n>4)return;CS_Init(&sCoop,n);for(i=0;i<n;i++){if(t[i]<0||t[i]>1)return;sCoop.team[i]=t[i];}sCoopTraining=training!=0;sCoopActive=1;}
void Port_CoopReset(void){sCoopActive=0;sCoopTraining=0;}
int Port_CoopTraining(void){return Port_CoopActive()&&sCoopTraining;}
int Port_CoopLeader(int side){return Port_CoopActive()&&side>=0&&side<2?CS_Leader(&sCoop,side):-1;}
int Port_CoopMemberPad(int side,int member){return Port_CoopActive()&&side>=0&&side<2&&member>=0&&member<5?CS_Member(&sCoop,side,member):-1;}
extern int PortInput_PlayerAvailable(int player);
int Port_CoopSelectionPad(int side,int member,int selecting){
 int p,i;
 if(!Port_CoopActive())return -1;
 p=selecting?Port_CoopMemberPad(side,member):-1;
 if(p>=0&&PortInput_PlayerAvailable(p))return p;
 p=Port_CoopLeader(side);
 if(p>=0&&PortInput_PlayerAvailable(p))return p;
 for(i=0;i<sCoop.players;i++)if(sCoop.team[i]==side&&PortInput_PlayerAvailable(i))return i;
 for(i=0;i<sCoop.players;i++)if(PortInput_PlayerAvailable(i))return i;
 return 0;
}

int Port_CoopPlayerViews(void){extern int Port_FusionViews(int);int n=Port_FusionViews(-1);return Port_CoopActive()?(n>0?n:sCoop.players):0;}
# 118 "/tmp/bt3-af-1213-gt/port/src/plat_fighters.c" 2
static int sMatchPlayers;

int Port_LocalPlayersPreference(void) {
    int n=Port_Setting("local_players",2);return n<2?2:n>4?4:n;
}
void Port_LocalPlayersMatchSet(int n) {
    __atomic_store_n(&sMatchPlayers,n<=0?0:n<2?2:n>4?4:n,0);
}
int Port_LocalPlayers(void) {
    int match=__atomic_load_n(&sMatchPlayers,0);
    int n=Port_TagTourActive()?Port_TagTourConfig(0):match?match:Port_LocalPlayersPreference();
    return n<2?2:n>4?4:n;
}





static int fight_mode(int *forced);
int Port_LocalQuadFight(int mode, int members0, int members1, int replay, int script) {
    int forced = 0, page = fight_mode(&forced);

    if(Port_ModSelectPlanCount()&&!replay&&!script&&(mode==0||mode==6)&&Port_LocalPlayers()>=3)return 1;
    return !Port_TagTourActive() && !Port_NetActive() && Port_LocalPlayers() >= 3 && (page == PORT_MODE_TEAM || page == PORT_MODE_FFA || Port_CoopTraining()) &&
           members0 + members1 > 2 && (forced || mode == 0 || (mode == 6 && Port_CoopTraining())) && !replay && !script;
}
void Port_LocalPlayersSet(int n) {
    Port_SettingSave("local_players", n < 2 ? 2 : n > 4 ? 4 : n);
    Port_SettingsWrite();
}
int Port_ExtraChara(int index) {
    SettingName name;
    int c = index >= 0 && index < (16 - 2) ? Port_Setting(setting_name(name, index, "chara"), 0) : 0;
    return c < 0 || c >= 1024 ? 0 : c;
}
int Port_ExtraTeam(int index) {
    SettingName name;
    int t = index >= 0 && index < (16 - 2) ? Port_Setting(setting_name(name, index, "team"), 1) : 1;
    return t < -1 || t > 1 ? 1 : t;
}
int Port_ExtraLevel(int index) {
    SettingName name;
    int v = index >= 0 && index < (16 - 2) ? Port_Setting(setting_name(name, index, "level"), 13) : 13;
    return v < 0 ? 0 : v > 29 ? 29 : v;
}
void Port_ExtraSetFighter(int index, int chara, int team, int level) {
    SettingName name;

    if (index < 0 || index >= (16 - 2)) {
        return;
    }
    Port_SettingSave(setting_name(name, index, "chara"), chara);
    Port_SettingSave(setting_name(name, index, "team"), team);
    Port_SettingSave(setting_name(name, index, "level"), level);
}
void Port_ExtraSet(int count, int index, int chara, int team, int level) {
    if (index < 0 || index >= (16 - 2)) {
        return;
    }
    Port_SettingSave("extra_fighters", count);
    Port_ExtraSetFighter(index, chara, team, level);
    Port_SettingsWrite();
}



static int extra_costume_ok(int chara,int costume,char *why,int size) {
    static const int kFiles[3] = {0, 8, 9};
    char path[1024];
    int i;

    if (chara < 0 || chara >= 1024 || (chara>=161&&chara<=164&&Port_Beta8StockAlias(chara)<0)) {
        snprintf(why, (size_t)size, "there is no character %d (0..%d)", chara, 1024 - 1);
        return 0;
    }
    for (i = 0; i < 3; i++) {
        int id = chara * 10 + 0x590 + kFiles[i];
        int volume=1,entry=id-1;
        {int routed=Port_Beta8FileId(chara,costume,0,i);if(routed>=0){volume=(routed>>24)&63;entry=routed&0xffffff;}else if(chara>160){snprintf(why,(size_t)size,"no verified bundle for character %d costume %d",chara,costume);return 0;}}
        FILE *fp = Port_FilePath(volume, entry, ((void*)0), path, sizeof(path)) ? fopen(path, "rb") : ((void*)0);
        long bytes = 0;
        if (fp != ((void*)0)) {
            fseek(fp, 0, 2);
            bytes = ftell(fp);
            fclose(fp);
        }
        if (bytes <= 0) {
            snprintf(why, (size_t)size, "its %s file (%05d.bin) is %s the game data", i == 0 ? "model" : "animation", id - 1,
                     fp != ((void*)0) ? "empty in" : "not in");
            return 0;
        }
    }
    return 1;
}



int Port_ExtraCharaOk(int chara,char *why,int size){return extra_costume_ok(chara,0,why,size);}

static int fight_add(int chara, int costume, int team, int level, int member) {
    char why[160];
    FightExtra *f;

    if (sFightCount >= (16 - 2)) {
        fprintf((__acrt_iob_func(2)), "bt3: extra fighter: character %d is left out (a fight has %d fighters at most)\n", chara, 16);
        return 0;
    }
    if (!extra_costume_ok(chara,costume,why,sizeof(why))) {
        fprintf((__acrt_iob_func(2)), "bt3: extra fighter: character %d is left out (%s)\n", chara, why);
        sLast = EXTRA_FILES;
        return 0;
    }
    f = &sFight[sFightCount++];
    f->chara = chara;
    f->costume = costume < 0 ? 0 : costume;
    f->team = team < 0 ? 0 : team >= 16 ? 16 - 1 : team;
    f->level = level > 29 ? 29 : level;
    f->member = member;
    f->consumed = 0;
    return 1;
}

# 1 "port/include/mod_select_runtime.inc" 1


extern int Port_ScenarioActive(void);
extern int Port_ScenarioStage(void);
extern int Port_ScenarioBgm(void);
extern void Battle_SetStartStage(int stage);
extern void Battle_SetBgm(int bgm);
static void fight_log(void);
static MsView sMsPlan;
static int sMsReady,sMsPlayers=1,sMsFight;
void Port_ModSelectPlayers(int n){sMsPlayers=n<0?1:n>4?4:n;}
int Port_ModSelectPlayerCount(void){return sMsPlayers;}
void Port_ModSelectClear(void){sMsReady=0;sMsPlan.result_team=0;}
int Port_ModSelectMulti(void){return sMsReady&&sMsPlan.team_count>2&&!Port_ScenarioActive();}
void Port_ModSelectResult(int team){MsView view;sMsPlan.result_team=team+1;view=sMsPlan;view.active=0;Port_ModSelectPublish(&view);}
int Port_ModSelectWinnerPad(void){int i,t=sMsPlan.result_team-1;for(i=0;i<sMsPlan.total;i++)if(MS_Side(&sMsPlan,i)==t&&sMsPlan.pick[i].pad>=0)return sMsPlan.pick[i].pad;return 0;}
int Port_ModSelectPlayerWin(void){int i;for(i=0;i<sMsPlan.total;i++)if(sMsPlan.pick[i].pad==0)return MS_Side(&sMsPlan,i)==sMsPlan.result_team-1;return 0;}
int Port_ModSelectEnabled(void){return !Port_NetActive()&&!Port_TagTourActive()&&Port_ModesFight()>0&&Port_ModesFight()<4;}
int Port_ModSelectCostumeOk(int chara,int costume){
 char why[160],path[1024];int id,volume=1,entry;long size;FILE *f;
 if(!Port_Beta8CostumeSelectable(chara,costume)||costume<0||costume>7||!extra_costume_ok(chara,costume,why,sizeof(why)))return 0;
 id=Port_Beta8ResolveFile(chara,costume,0,0,chara*10+0x590 +costume);
 if(id<0)return 0;
 if((unsigned)id&0x40000000u){volume=(id>>24)&63;entry=id&0xffffff;}else entry=id-1;
 if(!Port_FilePath(volume,entry,((void*)0),path,sizeof(path)))return 0;
 f=fopen(path,"rb");if(!f)return 0;fseek(f,0,2);size=ftell(f);fclose(f);
 return size>128;
}
int Port_ModSelectCommit(const MsView *v){
 int i;if(!Port_ModSelectEnabled()||!MS_Valid(v))return 0;
 for(i=0;i<v->total;i++)if(!Port_ModSelectCostumeOk(v->pick[i].chara,v->pick[i].costume))return 0;
 sMsPlan=*v;sMsReady=1;return 1;
}
int Port_ModSelectPlanCount(void){return sMsReady&&Port_ModSelectEnabled()?sMsPlan.total:0;}
int Port_ModSelectItems(int actor,unsigned short *out){MsPick p;int i;if(!out||!Port_ModSelectPlan(&p,actor))return 0;for(i=0;i<8;i++)out[i]=(unsigned short)p.items[i];return 1;}
int Port_ModSelectPlan(MsPick *out,int actor){int slot;if(!out||!Port_ModSelectPlanCount())return 0;slot=MS_RootSlot(&sMsPlan,actor);if(slot<0)return 0;*out=sMsPlan.pick[slot];return 1;}
int Port_DummyActor(int actor){
 int slot;
 if(!sMsFight||actor<0||actor>=Port_ModSelectPlanCount())return 0;
 slot=MS_RootSlot(&sMsPlan,actor);
 return slot>=0&&slot<sMsPlan.total&&sMsPlan.dummy[slot];
}
static int ms_fight_setup(int mode,int replay,int script){
 int i,stage,bgm;MsPick p;
 if(!Port_ModSelectPlanCount()||replay||script||((mode!=0)&&(mode!=6||sMsPlan.mode!=3)))return 0;

 for(i=0;i<sMsPlan.total;i++)if(!Port_ModSelectPlan(&p,i)||!Port_ModSelectCostumeOk(p.chara,p.costume))return 0;
 sFightRoster=sMsPlan.mode;sFightFrom="modern modded select";
 for(i=2;i<sMsPlan.total;i++){
  Port_ModSelectPlan(&p,i);
  if(!fight_add(p.chara,p.costume,p.team,-1,-1)){sFightCount=0;sFightRoster=0;return 0;}
  sFight[sFightCount-1].pad=p.pad;
 }


 if(Port_ScenarioActive()){
  stage=Port_ScenarioStage();bgm=Port_ScenarioBgm();
  if(stage>=0)Battle_SetStartStage(stage);
  if(bgm>=0)Battle_SetBgm(bgm);
  if(stage>=0||bgm>=0)fprintf((__acrt_iob_func(2)),"bt3: scenario rules route stage=%d bgm=%d\n",stage,bgm);
 }
 sMsFight=1;sLast=EXTRA_IN;fight_log();return 1;
}

void Port_ModSelectTrace(int event,int a,int b){static const char *names[]={"begin","viewer initialized","preview character/costume","committed","cancelled","preview camera fitted (character/distance x100)","preview ground lift (character/offset x100)"};if(event>=0&&event<7)fprintf((__acrt_iob_func(2)),"bt3: modern select: %s %d %d\n",names[event],a,b);}

int Port_ModSelectWinningTeam(void){return sMsPlan.result_team-1;}
# 241 "/tmp/bt3-af-1213-gt/port/src/plat_fighters.c" 2


static void fight_from_list(const char *p) {
    while (*p != '\0') {
        char *end;
        long chara = strtol(p, &end, 10), team = 1, level = -1;

        if (end == p) {
            break;
        }
        if (*end == ':') {
            team = strtol(end + 1, &end, 10);
            if (*end == ':') {
                level = strtol(end + 1, &end, 10);
            }
        }
        fight_add((int)chara, 0, (int)team, (int)level, -1);
        p = end;
        while (*p == ',' || *p == ' ') {
            p++;
        }
    }
}



static int fight_mode(int *forced) {
    const char *e = getenv("BT3_MODES_FIGHT");

    *forced = e != ((void*)0);
    if (e != ((void*)0)) {
        int m = atoi(e);
        return m > PORT_MODE_NONE && m < PORT_MODE_COUNT ? m : PORT_MODE_NONE;
    }
    if (Port_TagTourActive()) return PORT_MODE_TEAM;
    if (Port_Setting("duel_team_battle", 0) && Battle_GetMode() == 0) {
        int battleType = gProgress != ((void*)0) ? ((int *__ptr32 __uptr)gProgress)[393] : 0;
        if (battleType != 0) return PORT_MODE_TEAM;
    }
    return Port_ModesFight();
}

static void fight_log(void) {
    int i;

    for (i = 0; i < sFightCount; i++) {
        fprintf((__acrt_iob_func(2)), "bt3: extra fighter: character %d, team %d, level %d (%s)\n", sFight[i].chara, sFight[i].team, sFight[i].level,
                sFightFrom);
    }
    if (sFightCount > 1) {
        fprintf((__acrt_iob_func(2)), "bt3: extra fighters: %d, so %d in the fight\n", sFightCount, sFightCount + 2);
    }
}







int Port_ExtraSetup(int mode, int members0, int members1, int split, int replay, int script) {
    static const char *const kWhy[] = {"", "", "this mode's fights are left as the game's own", "a side has more than one member",
                                       "the picture is split for two players", "a replay is being played",
                                       "the fight has a script", "an online match", ""};
    const char *list = getenv("BT3_EXTRA_FIGHTERS"), *env = getenv("BT3_THIRD_FIGHTER"), *e;
    int asked = 0, last = EXTRA_NONE, forced = 0, i;
    int page = fight_mode(&forced);
    int roster = page == PORT_MODE_TEAM || page == PORT_MODE_FFA || page == PORT_MODE_TRAINING;

    if(sMsReady)Port_ModSelectResult(-1);
    sMsFight=0;
    sFightCount = 0;
    sFightRoster = 0;
    sFightFrom = "";
    sFightSplit = split;
    sLast = EXTRA_NONE;
    if (Port_NetActive()) {

        if (list != ((void*)0) || env != ((void*)0) || (roster ? members0 + members1 > 2 : page != PORT_MODE_NONE ? Port_ModesCount() > 0 : Port_ExtraCount() > 0)) {
            sLast = EXTRA_ONLINE;
            fprintf((__acrt_iob_func(2)), "bt3: extra fighter: not in this fight (%s)\n", kWhy[EXTRA_ONLINE]);
        }
        return 0;
    }
    if (list == ((void*)0) && env == ((void*)0) && ms_fight_setup(mode,replay,script)) return 0;
    if (list != ((void*)0)) {
        sFightFrom = "BT3_EXTRA_FIGHTERS";
        fight_from_list(list);
        asked = 1;
    } else if (env != ((void*)0)) {
        int team = 1, level = -1;

        sFightFrom = "BT3_THIRD_FIGHTER";
        if ((e = getenv("BT3_THIRD_TEAM")) != ((void*)0)) {
            team = atoi(e) < 0 || atoi(e) > 2 ? 1 : atoi(e);
        }
        if ((e = getenv("BT3_THIRD_LEVEL")) != ((void*)0)) {
            level = atoi(e);
        }
        if (atoi(env) >= 0) {
            fight_add(atoi(env), 0, team, level, -1);
            asked = 1;
        }
    } else if (roster) {

        if (members0 + members1 > 2) {
            asked = 1;
            if (!forced && mode != 0 && !(mode==4&&Port_TagTourActive()) && !(mode==6&&page==PORT_MODE_TRAINING)) {
                last = EXTRA_MODE;
            } else if (script) {
                last = EXTRA_SCRIPT;
            } else if (replay) {
                last = EXTRA_REPLAY;
            } else {
                sFightRoster = page;
                sFightFrom = Port_ModesName(page);
                return page;
            }
        }
    } else if (page != PORT_MODE_NONE ? Port_ModesCount() > 0 : Port_ExtraCount() > 0) {
        int count = page != PORT_MODE_NONE ? Port_ModesCount() : Port_ExtraCount();

        asked = 1;
        if (!forced && (page != PORT_MODE_NONE ? mode != 6 : mode != 0 && mode != 6)) {
            last = EXTRA_MODE;
        } else if (script) {
            last = EXTRA_SCRIPT;
        } else if (members0 != 1 || members1 != 1) {
            last = EXTRA_TEAMS;
        } else if (split) {
            last = EXTRA_SPLIT;
        } else if (replay) {
            last = EXTRA_REPLAY;
        } else {
            sFightFrom = page != PORT_MODE_NONE ? "the modes page: Training" : "the settings";
            for (i = 0; i < count; i++) {
                int team = Port_ExtraTeam(i);

                fight_add(Port_ExtraChara(i), 0, team < 0 ? 2 + i : team, Port_ExtraLevel(i), -1);
            }
        }
    }
    if (sFightCount > 0) {
        last = EXTRA_IN;
        fight_log();
    } else if (asked) {
        if (sLast == EXTRA_FILES) {
            last = EXTRA_FILES;
        } else {
            fprintf((__acrt_iob_func(2)), "bt3: extra fighter: not in this fight (%s)\n", kWhy[last]);
        }
    }
    sLast = last;
    if (getenv("BT3_EXTRA_FLIP") != ((void*)0)) {



        Port_SettingSave("extra_fighters", Port_ExtraCount() > 0 ? 0 : 1);
    }
    return 0;
}




int Port_ExtraAdd(int side, int index, int chara, int costume, int level) {
    if (sFightRoster == 0) {
        return 0;
    }
    return fight_add(chara, costume, sFightRoster == PORT_MODE_FFA ? 2 + sFightCount : side != 0, level < 0 ? -1 : level,
                     side * 8 + index);
}
void Port_ExtraDone(void) {
    int local = Port_LocalPlayers(), pad, k, pass;
    if(sMsFight)return;



    for (k = 0; k < sFightCount; k++) {
        sFight[k].pad = -1;
    }
    for (pad = 2; sFightSplit && sFightRoster != 0 && pad < local; pad++) {
        for (pass = 0; pass < 2; pass++) {
            for (k = 0; k < sFightCount; k++) {
                int m = sFight[k].member;
                if (sFight[k].pad < 0 && (pass == 1 || m == (pad - 2) * 8 + 1)) {
                    sFight[k].pad = pad;
                    break;
                }
            }
            if (k < sFightCount) {
                break;
            }
        }
    }
    if(Port_CoopActive())for(k=0;k<sFightCount;k++){int m=sFight[k].member;sFight[k].pad=Port_CoopMemberPad(m/8,m%8);}
    if(Port_TagTourActive())for(k=0;k<sFightCount;k++){int m=sFight[k].member;sFight[k].pad=Port_TagTourMemberPad(m/8,m%8);}
    if (sFightCount > 0) {
        sLast = EXTRA_IN;
        fight_log();
    }
}


int Port_ExtraLast(void) {
    return sLast;
}


int Port_FightExtras(void) {
    return sFightCount;
}
int Port_FightChara(int k) {
    return k >= 0 && k < sFightCount ? sFight[k].chara : -1;
}
int Port_FightCostume(int k) {
    return k >= 0 && k < sFightCount ? sFight[k].costume : 0;
}
int Port_FightTeam(int k) {
    return k >= 0 && k < sFightCount ? sFight[k].team : 1;
}
int Port_FightLevel(int k) {
    return k >= 0 && k < sFightCount ? sFight[k].level : -1;
}
int Port_FightMember(int k) {
    return k >= 0 && k < sFightCount ? sFight[k].member : -1;
}
int Port_FightRoster(void) {
    return sFightCount > 0 ? sFightRoster : 0;
}



int Port_FightPad(int k) {
    const char *p = getenv("BT3_HUMAN_PADS");

    if (k < 0 || k >= sFightCount) {
        return -1;
    }
    if (p == ((void*)0)) {
        return sFight[k].pad;
    }
    while (*p != '\0') {
        int f = atoi(p), pad = -1;
        const char *c = strchr(p, ':');
        if (c != ((void*)0)) {
            pad = atoi(c + 1) - 1;
        }
        if (f == k + 2 && pad >= 0 && pad < 4) {
            return pad;
        }
        p = strchr(p, ',');
        if (p == ((void*)0)) {
            break;
        }
        p++;
    }
    return -1;
}


void Port_PlayerLog(int fighter, int pad, int cpu) {
    if (sFightCount > 0 && !cpu) {
        fprintf((__acrt_iob_func(2)), "bt3: fighter %d is played on controller %d\n", fighter, pad + 1);
    }
}


int Port_ExtraPadsOn(void) {
    int k;
    if (Port_LocalPlayers() >= 3 || Port_Setting("all_controllers_character_select", 0)) return 1;



    for (k = 0; k < sFightCount; k++) {
        if (Port_FightPad(k) >= 2) {
            return 1;
        }
    }
    return 0;
}


int Port_ThirdFighter(void) {
    return Port_FightChara(0);
}
int Port_ThirdLevel(void) {
    return Port_FightLevel(0);
}
int Port_ThirdTeam(void) {
    return Port_FightTeam(0);
}


int Port_TestDemoMode(void) {
    const char *e = getenv("BT3_DEMO_MODE");

    return e != ((void*)0) && atoi(e) >= 0 && atoi(e) <= 9 ? atoi(e) : -1;
}




int Port_TestRoster(int side, int index) {
    const char *p = getenv("BT3_TEAM_ROSTER");
    int i;

    if (p == ((void*)0) || side < 0 || side > 1 || index < 0 || index >= 5) {
        return -1;
    }
    if (side == 1) {
        p = strchr(p, '/');
        if (p == ((void*)0)) {
            return -1;
        }
        p++;
    }
    for (i = 0; i < index; i++) {
        while (*p != ',' && *p != '/' && *p != '\0') {
            p++;
        }
        if (*p != ',') {
            return -1;
        }
        p++;
    }
    if (*p < '0' || *p > '9') {
        return -1;
    }
    i = atoi(p);
    return i >= 0 && i < 1024 ? i : -1;
}
# 590 "/tmp/bt3-af-1213-gt/port/src/plat_fighters.c"
static char sNames[1024][72];
static char sPowerLabels[1024][96];
static int sNamesState;


static long long power_field_value(const char *value, int chara, int costume) {
    const char *end;
    char field[96];
    size_t n;
    int i;

    if (!value || !*value)
        return 0;
    for (i = 0; i < costume; i++) {
        const char *next = strchr(value, '-');
        if (!next)
            break;
        value = next + 1;
    }
    end = strchr(value, '-');
    n = end ? (size_t)(end - value) : strlen(value);
    if (n >= sizeof(field))
        return 0;
    memcpy(field, value, n);
    field[n] = 0;
    return PU_Parse(field, PU_BUnit(chara, costume));
}

static int get32(const uint8_t *p, size_t n, size_t at, uint32_t *v) {
    if (at > n || n - at < 4) {
        return 0;
    }
    *v = (uint32_t)p[at] | (uint32_t)p[at + 1] << 8 | (uint32_t)p[at + 2] << 16 | (uint32_t)p[at + 3] << 24;
    return 1;
}


static int text_line(const uint8_t *p, size_t n, int line, char *out, int cap) {
    uint16_t str[96];
    uint32_t first, off;
    size_t i;

    out[0] = '\0';
    if (!get32(p, n, 4, &first) || (uint32_t)line + 1 >= first >> 2 || !get32(p, n, ((size_t)line + 1) * 4, &off)) {
        return 0;
    }
    off &= ~3u;
    for (i = 0; i < sizeof(str) / sizeof(str[0]) - 1; i++) {
        if (off + i * 2 + 2 > n) {
            return 0;
        }
        str[i] = (uint16_t)(p[off + i * 2] | p[off + i * 2 + 1] << 8);
        if (str[i] == 0) {
            break;
        }
    }
    str[i] = 0;
    if (off == 0 || str[0] != 0xFEFF) {
        return 0;
    }
    return PortA11y_Utf8(out, cap, str);
}

static void names_read(void) {
    char path[1024], form[64];
    uint8_t *file = ((void*)0), *res = ((void*)0);
    uint32_t member, size, packed, name, formAt;
    long bytes = 0;
    FILE *fp;
    int id = gProgress != ((void*)0) ? gProgress->baseFile : 0, c;

    if (id < 1 || id >= 0xD48) {
        id = 449;
    }
    if (!Port_FilePath(1, id - 1, ((void*)0), path, sizeof(path)) || (fp = fopen(path, "rb")) == ((void*)0)) {
        return;
    }
    sNamesState = -1;
    fseek(fp, 0, 2);
    bytes = ftell(fp);
    fseek(fp, 0, 0);
    if (bytes > 0 && bytes < (long)(64u * 1024 * 1024) && (file = malloc((size_t)bytes)) != ((void*)0) &&
        fread(file, 1, (size_t)bytes, fp) == (size_t)bytes && get32(file, (size_t)bytes, 2 * 4, &member) &&
        (member &= ~3u) < (uint32_t)bytes && get32(file, (size_t)bytes, member, &size) && get32(file, (size_t)bytes, member + 4, &packed) &&
        size > 0 && size <= (64u * 1024 * 1024) && (res = malloc(size)) != ((void*)0) &&
        MenuLabels_Unpack(file + member, (size_t)bytes - member, res, size) == (long)size && get32(res, size, 43 * 4, &name) &&
        get32(res, size, 44 * 4, &formAt) && (name &= ~3u) < size && (formAt &= ~3u) < size) {
        for (c = 0; c < 1024; c++) {
            text_line(res + formAt, size - formAt, c, sPowerLabels[c], sizeof(sPowerLabels[c]));
            if (text_line(res + name, size - name, c, sNames[c], 40) > 0) {
                if (c == 94 && strcmp(sNames[94], "Freezer Forma Fina[7]") == 0) {
                    snprintf(sNames[94], sizeof(sNames[94]), "Freezer Forma Final[7]");
                }

                if (!power_field_value(sPowerLabels[c], c, 0) &&
                    text_line(res + formAt, size - formAt, c, form, 24) > 0 && strcmp(form, sNames[c]) != 0) {
                    size_t len = strlen(sNames[c]);
                    snprintf(sNames[c] + len, sizeof(sNames[c]) - len, ", %s", form);
                }
                sNamesState = 1;
            }
        }
    }
    fclose(fp);
    free(file);
    free(res);
    if (sNamesState < 0) {
        fprintf((__acrt_iob_func(2)), "bt3: extra fighter: the characters' names could not be read from %s (numbers are shown)\n", path);
    }
}



const char *Port_CharaName(int chara) {
 switch(chara){
  case 641:return "Goku (AF)";
  case 642:return "Goku (AF) SSJ";
  case 643:return "Goku (AF) SSJ2";
  case 644:return "Goku (AF) SSJ3";
  case 645:return "Goku (AF) SSJ4";
  case 646:return "Goku (AF) SSJ5";
  case 647:return "Vegeta (AF)";
  case 648:return "Vegeta (AF) SSJ";
  case 649:return "Vegeta (AF) SSJ2";
  case 650:return "Vegeta (AF) SSJ3";
  case 651:return "Vegeta (AF) SSJ4";
  case 652:return "Vegeta (AF) SSJ5";
  case 653:return "Zeel";
  case 654:return "Zeel (segunda forma)";
  case 655:return "Zeel (forma final)";
  case 656:return "Lyra (Kaioshin del Oeste)";
  case 657:return "Xicor (Full Power)";
  case 658:return "Gotenks (GT)";
  case 659:return "Gotenks (GT) SSJ";
  case 660:return "Gotenks (GT) SSJ3";
  case 661:return "Bacteria";
  case 662:return "Ranfan";
  case 663:return "Coronel Silver";
  case 664:return "Sargento Metalico";
  case 665:return "Ninja Murasaki";
  case 666:return "Buyon";
  case 667:return "General White";
  case 668:return "Hombre Invisible";
  case 670:return "Momia";
  case 671:return "Cymbal";
  case 672:return "Bora";
  case 674:return "Gogeta (AF)";
  case 675:return "Gogeta (AF) SSJ4";
  case 676:return "Gogeta (AF) SSJ5";
  case 677:return "Vegetto (AF)";
  case 678:return "Vegetto (AF) SSJ4";
  case 679:return "Vegetto (AF) SSJ5";
 case 680:return "Vegeta Black";case 681:return "Vegeta Black Ros\303\251";
 }

    if(chara==329)return "Bardock Super Saiyajin Dios";
    static int tries;
if (Port_IsBeta25()) { const char *n25 = Port_Beta25CharaName(chara); if (n25 && n25[0]) return n25; }
if (chara >= 330 && chara <= 417) { const char *n25 = Port_Beta25NameDirect(chara - 330 + 165); if (n25 && n25[0]) return n25; }
if (chara >= 418 && chara <= 450) {
    static const char *const kB25StockNames[] = {
        "Goku (Super)[7]", "Goku Super Saiyajin[15]", "Goku Super Saiyajin 2[20]", "Goku Super Saiyajin 3[25]",
        "Goku Ultra Instinto Señal[80]", "Vegeta (Super)[7]", "Vegeta Super Saiyajin 2[20]", "Vegeta Mega Instinto[160]",
        "Black Goku[7]", "Jiren[80]", "Hit[55]", "Bills[160]",
        "Vegetto Blue[160]", "Gogeta Super Saiyajin 2[45]", "Gogeta Super Saiyajin 3[45]",
        "Gogeta Super Saiyajin Dios[80]", "Vegeta Super Saiyajin 3[25]",
        "Freezer 1ª Forma (Super)[7]", "Freezer 2ª Forma (Super)[7]", "Freezer 3ª Forma (Super)[7]",
        "Freezer Forma Final (Super)[7]", "Freezer 100% De Poder (Super)[7]",
        "Gohan (Dragon Ball Super)[7]", "Gohan (DBS) Super Saiyajin[15]", "Gohan (DBS) Super Saiyajin 2[15]", "Gohan (DBS) Definitivo[35]",
        "Piccolo (Super)[7]", "Trunks (DBS)[7]", "Trunks (DBS) Super Saiyajin[15]",
        "Vegetto (Super)[35]", "Super Vegetto (Super)[45]", "Gogeta (Super)[25]", "Super Gogeta (Super)[45]"
    };
    return kB25StockNames[chara - 418];
}
    const char *dragon=Port_Beta8DragonName(chara);if(dragon)return dragon;
    if(chara==291)return "Super Buu (Multiverse)";
    if(chara==292)return "Buu (Vegeta absorbed)";
    if(chara==293)return "Buu (Goku absorbed)";
    if(chara==294)return "Buu (Full Power)";
    if(chara==295)return "Mecha Freezer (forma mejorada)";
    if(chara==296)return "King Cold (Segunda forma)";
    if(chara==297)return "King Cold (Tercera forma)";
    if(chara==298)return "King Cold (Forma final)";
    if(chara==299)return "King Cold (Forma gigante)";
    if(chara==300)return "Mucchi";
    if(chara==301)return "Yajirobe";
    if(chara==317)return "Hildegarn (Primera forma)";
    if(chara==318)return "Vegeta Explorador Gran Mono Dorado";
    if(chara==319)return "Luud";
    if(chara==326)return "Shorty Great Ape";
    if(chara==327)return "Scarface Great Ape";
    if(chara==328)return "Toma Great Ape";
    if(chara==323)return "Shorty";
    if(chara==324)return "Scarface";
    if(chara==325)return "Cacao";
    if(chara==320)return "Supremo Kaio del Norte";
    if(chara==321)return "Androide 17 (GT - Tierra)";
    if(chara==322)return "Androide 17 (GT - Infierno)";
    if(chara==316)return "Vegeta (Inicio) Super Saiyajin";
    if(chara==312)return "Trunks (Espada) Super Saiyajin 2";
    if(chara==313)return "Trunks (Espada) Super Saiyajin 3";
    if(chara==314)return "Bardock Super Saiyajin";
    if(chara==315)return "Bardock Super Saiyajin 3";
    if(chara==309)return "Vegeta Explorador Super Saiyajin";
    if(chara==310)return "Vegeta Explorador Super Saiyajin 3";
    if(chara==311)return "Baby Vegeta (Explorador)";
    if(chara==302)return "Goku (Daima) Super Saiyajin";
    if(chara==303)return "Goku (Daima) Super Saiyajin 2";
    if(chara==304)return "Goku (Daima) Super Saiyajin 3";
    if(chara==305)return "Goku (Daima) Super Saiyajin 4";
    if(chara==306)return "Vegeta (Daima) Super Saiyajin";
    if(chara==307)return "Vegeta (Daima) Super Saiyajin 2";
    if(chara==308)return "Vegeta (Daima) Super Saiyajin 3";
    if(chara==620)return "Vegeta Majin";
    if(chara==621)return "Vegeta Majin Super Saiyajin";
    if(chara==622)return "Vegeta Majin Super Saiyajin 2";
    if(chara==623)return "Vegeta Majin Super Saiyajin 3";
    if (chara == 247) return "Gokoro";
    if (chara == 210) {
        return "Spopovich";
    }
    if (chara == 212) {
        return "Yamu";
    }
    if (chara == 214) {
        return "Gokhan";
    }
    if (chara == 215) {
        return "Vegetto GT";
    }
    if (chara == 216) {
        return Port_Setting("mod_language",1)==1 ? "Gokhan Super Saiyajin" : "Gokhan Super Saiyan";
    }
    if (chara == 218) {
        return Port_Setting("mod_language",1)==1 ? "Gokhan Super Saiyajin 3" : "Gokhan Super Saiyan 3";
    }
    if (chara == 219) {
        return Port_Setting("mod_language",1)==1 ? "Gokhan Definitivo" : "Ultimate Gokhan";
    }
    if (chara == 220) {
        return "Vegetto GT Super Saiyajin";
    }
    if (chara == 221) {
        return "Vegetto GT Super Saiyajin 2";
    }
    if (chara == 222) {
        return "Vegetto GT Super Saiyajin 3";
    }
    if (chara == 223) {
        return "Vegetto GT Super Saiyajin 4";
    }
    if (chara == 224) {
        return "Gogetto";
    }
    if (chara == 225) {
        return "Gogetto SSJ";
    }
    if (chara == 226) {
        return "Gogetto SSJ2";
    }
    if (chara == 229) {
        return "Gogetto SSJ3";
    }
    if (chara == 230) {
        return "Gogetto SSJ4";
    }
    if (chara == 234) {
        return "Gogetto Potara";
    }
    if (chara == 235) {
        return "Gogetto Potara SSJ";
    }
    if (chara == 238) {
        return "Gogetto Potara SSJ2";
    }
    if (chara == 239) {
        return "Gogetto Potara SSJ3";
    }
    if (chara == 241) {
        return "Gogetto Potara SSJ4";
    }
    if (chara == 244) {
        return "Vegeta Explorador SSJ4";
    }
    if (chara == 161) return "Daima Goku";
    if (chara == 163) return "Future Gohan Super Saiyajin 2";
    if (chara == 164) return "Zeno";
    if (chara == 170) return "Daima Vegeta";
    if (chara == 177) return "Glorio";
    if (chara == 178) return "Shallot";
    if (chara == 179) return "Minotia";
    if (chara == 181) return "Uub (end of Z)";
    if (chara == 182) return "Gohan nino";
    if (chara == 183) return "Mucchi Mocchi";
    if (chara == 184) return "Grand Kaioshin";
    if (chara == 185) return "Tamagami 2";
    if (chara == 186) return "Pan";
    if (chara == 187) return "Mr. Popo";
    if (chara == 189) return "Mutaito";
    if (chara == 190) return "Toma";
    if (chara == 192) return "Ebifurya";
    if (chara == 194) return "Xicor";
    if (chara == 195) return "Pumbukin";
    if (chara == 197) return "Tottepo";
    if (chara == 198) return "Amond";
    if (chara == 199) return "Bardock SSJ4";
    if (chara == 203) return "Angila";
    if (chara == 204) return "Dorodabo";
    if (chara == 205) return "Pui-Pui";
    if (chara == 206) return "Dore";
    if (chara == 207) return "Neiz";
    if (chara == 208) return "King Kai";
    if (chara == 209) return "Rasin";
    if (chara == 242) return "Kishime";
    if (chara == 251) return "Daiz";
    if (chara == 252) return "Android 14";
    if (chara == 253) return "Android 15";
    if (chara == 254) return "Bujin";
    if (chara == 255) return "Baby";
    if (chara == 256) return "Majin Kuu";
    if (chara == 257) return "Kogu";
    if (chara == 258) return "Super Sigma";
    if (chara == 259) return "Majin Duu";
    if (chara == 260) return "Gomah";
    if (chara == 262) return "Yakon";
    if (chara == 263) return "Cooler robot";
    if (chara == 264) return "Redict";
    if (chara == 265) return "Bido";
    if (chara == 266) return "Luud (Poder completo)";
    if (chara == 267) return "Bio Broly";
    if (chara == 268) return "Towa";
    if (chara == 269) return "General Rilld";
    if (chara == 270) return "South Kai";
    if (chara == 271) return "Tamagami 1";
    if (chara == 272) return "Baby Goku";
    if (chara == 273) return "Mira";
    if (chara == 274) return "Cellbuzer";
    if (chara == 277) return "Dr. Lychee";
    if (chara == 278) return "Tamagami 3";
    if (chara == 279) return "Drum";
    if (chara == 280) return "Kami";
    if (chara == 281) return "Future Gohan Super Saiyajin 3";
    if (chara == 282) return "Shallot (SSJ)";
    if (chara == 283) return "Shallot SSJ3";
    if (chara == 284) return "Gohan nino Super Saiyajin";
    if (chara == 285) return "Baby (1st stage)";
    if (chara == 286) return "Metal Rilld";
    if (chara == 287) return "Super Gomah";
    if (chara == 288) return "Giant Gomah";
    if (chara == 289) return "Super Gomah (giant)";
    if (chara == 290) return "Rilld (Final Form)";
    {
        const MultiverseCharInfo *mt = mt_find(chara);
        if (mt != ((void*)0)) return mt->name;
    }
    {
        const SuperExpCharInfo *sx = sx_find(chara);
        if (sx != ((void*)0)) return sx->name;
    }
    if (sNamesState == 0 && tries++ % 60 == 0) {
        names_read();
    }
    return chara >= 0 && chara < 1024 ? sNames[chara] : "";
}



static const char *const kB25StockPowers[] = {
    "110.000M", "5.5B", "11B", "44B",
    "50.000B", "110.000M", "11B", "200.000B",
    "100.000M", "45.000B", "450B", "5T",
    "2.5T", "110.000B", "440.000B",
    "800.000B", "34.000M",
    "12.000M", "24.000M", "48.000M", "110.000M", "150.000M",
    "75M", "3.750M", "7.500M", "80.000M",
    "8MM", "400M", "20.000M", "1.200B", "60.000B", "1.100B", "55.000B"
};

static const char *costume_power_override(int chara, int costume) {
    const CostumeVariantEntry *cv = cv_find(chara, costume);
    if (cv != ((void*)0) && cv->powerOverride) return cv->powerOverride;
    if (chara == 443 && costume == 2) return "400B";
    if (chara == 60 && costume == 1) return "60B";
    if (chara == 60 && costume == 2) return "200B";
    if (chara == 528 && costume == 1) return "12.000B";
    if (chara == 390) {
        if (costume == 2) return "24MM";
        if (costume == 3) return "104MM";
        if (costume == 4) return "2B";
        if (costume == 5) return "20B";
        if (costume == 6) return "450B";
    }
    if (chara == 445) return "110M";
    if (chara == 446) return "5.5MM";
    if (chara == 545) {
        if (costume == 1) return "20MM";
        if (costume == 2) return "50MM";
        if (costume >= 3 && costume <= 6) return "88MM";
    }

    if (costume == 2) {
        if (chara == 73) return "50.000";
        if (chara == 314) return "2.5M";
        if (chara == 112) return "100MM";
        if (chara == 159) return "10M";
        if (chara == 160) return "500M";
        if (chara == 163) return "1MM";
        if (chara == 39) return "30M";
        if (chara == 40) return "1.5MM";
        if (chara == 312) return "3MM";
        if (chara == 74) return "45M";
        if (chara == 193) return "2.25MM";
    } else if (costume == 3 || costume == 4) {
        if (chara == 39) return "80M";
        if (chara == 40) return "4MM";
        if (chara == 312) return "8MM";
        if (chara == 313) return "32MM";
    }
    if (costume == 3) {
        if (chara == 73) return "70M";
        if (chara == 81) return "45M";
        if (chara == 243) return "2.25MM";
        if (chara == 110) return "500MM";
        if (chara == 53) return "25B";
        if (chara == 249) return "50B";
        if (chara == 172) return "200B";
        if (chara == 314) return "3.5MM";
        if (chara == 315) return "28MM";
        if (chara == 159) return "85M";
        if (chara == 160) return "4.25MM";
        if (chara == 163) return "8.5MM";
        if (chara == 281) return "34MM";
    } else if (costume == 4) {
        if (chara == 73) return "70M";
        if (chara == 314) return "3.5MM";
        if (chara == 315) return "28MM";
        if (chara == 199) return "280MM";
        if (chara == 329) return "560MM";
    }
    {
        const char *cvp = cv_power_override(chara, costume);
        if (cvp != ((void*)0)) return cvp;
    }
    return ((void*)0);
}

static int port_ref_health_max(int cid);

int Port_CostumeHealthMax(int chara, int costume, int baseHp) {
    {
        int cvhp = cv_hp_override(chara, costume);
        if (cvhp > 0) return cvhp;
    }
    if (chara == 443 && costume == 2) return 650000;
    if (chara == 60 && costume == 1) return 650000;
    if (chara == 60 && costume == 2) return 750000;
    if (chara == 528 && costume == 1) return 550000;
    if (chara == 390) {
        if (costume == 2) return 310000;
        if (costume == 3) return 445000;
        if (costume == 4) return 680000;
        if (costume == 5) return 915000;
        if (costume == 6) return 1200000;
    }
    if (chara == 66 && costume == 1) return 60000;
    if (chara == 191 && costume == 1) return 80000;
    if (chara == 445) return 150000;
    if (chara == 446) return 260000;
    if (chara == 359 && (costume == 1 || costume == 3)) return 200000;
    if (chara == 545) {
        if (costume == 1) return 225000;
        if (costume == 2) return 280000;
        if (costume >= 3 && costume <= 6) return 340000;
        return 175000;
    }
    if (costume == 2) {
        if (chara == 73) return 60000;
        if (chara == 314) return 100000;
        if (chara == 112) return 440000;
        if (chara == 159) return 115000;
        if (chara == 160) return 185000;
        if (chara == 163) return 205000;
        if (chara == 39) return 130000;
        if (chara == 40) return 220000;
        if (chara == 312) return 240000;
        if (chara == 74) return 145000;
        if (chara == 193) return 230000;
    } else if (costume == 3 || costume == 4) {
        if (chara == 39) return 150000;
        if (chara == 40) return 255000;
        if (chara == 312) return 275000;
        if (chara == 313) return 310000;
    }
    if (costume == 1 && (chara == 74 || chara == 193)) {
        int refHp = port_ref_health_max((chara == 74) ? 81 : 243);
        if (refHp > 0) return refHp;
    }
    if (costume == 3) {
        if (chara == 73) return 140000;
        if (chara == 81) return 145000;
        if (chara == 243) return 230000;
        if (chara == 110) return 600000;
        if (chara == 53) return 920000;
        if (chara == 249) return 960000;
        if (chara == 172) return 1050000;
        if (chara == 314) return 245000;
        if (chara == 315) return 320000;
        if (chara == 112) return 310000;
        if (chara == 159) return 150000;
        if (chara == 160) return 255000;
        if (chara == 163) return 275000;
        if (chara == 281) return 310000;
    } else if (costume == 4) {
        if (chara == 73) return 140000;
        if (chara == 314) return 245000;
        if (chara == 315) return 320000;
        if (chara == 199) return 570000;
        if (chara == 329) return 710000;
    }
    return baseHp;
}

static long long chara_power_value(int chara, int costume) {
 if(chara==680||chara==681)return chara_power_value(chara==680?426:357,0);
    switch (chara) {
    case 641: return 1000000000LL;
    case 642: return 50000000000LL;
    case 643: return 100000000000LL;
    case 644: return 400000000000LL;
    case 645: return 10000000000000LL;
    case 646: return 160000000000000LL;
    case 647: return 900000000LL;
    case 648: return 45000000000LL;
    case 649: return 90000000000LL;
    case 650: return 360000000000LL;
    case 651: return 9000000000000LL;
    case 652: return 140000000000000LL;
    case 656: return 2000000000LL;
    case 657: return 180000000000000LL;
    case 658: case 659: case 660: {

        static const int factors[]={1,50,400};
        long long goten=chara_power_value(243,0),trunks=chara_power_value(193,0);
        long long partner=goten<trunks?goten:trunks;
        long long mult=2LL*factors[chara-658];
        return partner>9223372036854775807LL/mult?9223372036854775807LL:partner*mult;
    }
    case 653: return 120000000000000LL;
    case 654: return 400000000000000LL;
    case 655: return 1400000000000000000LL;
    case 661: return 45LL;
    case 662: return 55LL;
    case 663: return 60LL;
    case 664: return 95LL;
    case 665: return 75LL;
    case 666: return 100LL;
    case 667: return 50LL;
    case 668: return 40LL;
    case 670: return 105LL;
    case 671: return 125LL;
    case 672: return 85LL;
    default: break;
    }
if(chara>=674&&chara<=679){static const int mult[]={1,4000,20000};long long g=chara_power_value(646,0),v=chara_power_value(652,0),b=chara<677?(v<g?v:g):(v>g?v:g),f=2LL*mult[(chara-674)%3];return b>9223372036854775807LL/f?9223372036854775807LL:b*f;}if(chara>=641&&chara<=679){chara=Port_Beta8StockAlias(chara);costume=0;}
    {
        const char *ov = costume_power_override(chara, costume);
        if (ov != ((void*)0)) return power_field_value(ov, chara, costume);
    }
    {
        const MultiverseCharInfo *mt = mt_find(chara);
        if (mt != ((void*)0)) return power_field_value(mt->power, chara, costume);
    }
    {
        const SuperExpCharInfo *sx = sx_find(chara);
        if (sx != ((void*)0)) return power_field_value(sx->power, chara, costume);
    }
    if (chara >= 330 && chara <= 417) {
        const char *f25 = Port_Beta25FormDirect(chara - 330 + 165);
        if (f25 && f25[0]) return power_field_value(f25, chara, costume);
    }
    if (chara >= 418 && chara <= 450) {
        return power_field_value(kB25StockPowers[chara - 418], chara, costume);
    }
    const char *value = B8PowerText(chara);
    if (chara == 301)
        return 970;
    if (!value) {
        Port_Beta8PowerIdentity(&chara, &costume);
        if (!sNamesState)
            names_read();
        value = chara >= 0 && chara < 1024 ? sPowerLabels[chara] : ((void*)0);
    }
    return power_field_value(value, chara, costume);
}

long long Port_CharaPowerValue(int chara, int costume) {
    return chara_power_value(chara, costume);
}

static int chara_power_format(int chara, int costume, char *out, size_t cap) {
    {
        const char *ov = costume_power_override(chara, costume);
        if (ov != ((void*)0)) {
            if (chara == 389 && costume >= 2 && costume <= 6)
                snprintf(out, cap, "%s (Moro Envejecido)", ov);
            else
                snprintf(out, cap, "%s", ov);
            return 1;
        }
    }
    {
        const MultiverseCharInfo *mt = mt_find(chara);
        if (mt != ((void*)0)) {
            snprintf(out, cap, "%s", mt->power);
            return 1;
        }
    }
    {
        const SuperExpCharInfo *sx = sx_find(chara);
        if (sx != ((void*)0)) {
            snprintf(out, cap, "%s", sx->power);
            return 1;
        }
    }
    if (chara >= 330 && chara <= 417) {
        const char *f25 = Port_Beta25FormDirect(chara - 330 + 165);
        if (f25 && f25[0]) {
            if (chara == 359 && costume == 0) {
                snprintf(out, cap, "%s (Inmortal)", f25);
                return 1;
            }
            if (chara == 359 && costume == 2) {
                snprintf(out, cap, "%s (Inmortal - No FS)", f25);
                return 1;
            }
            if (chara == 359 && costume == 3) {
                snprintf(out, cap, "%s (No FS)", f25);
                return 1;
            }


            if ((chara == 332 || chara == 344 || chara == 363 || chara == 364) &&
                (costume == 5 || costume == 6)) {
                snprintf(out, cap, "%s (UI)", f25);
                return 1;
            }
            if ((chara == 346 || chara == 348 || chara == 349 || chara == 366) &&
                (costume == 5 || costume == 6)) {
                snprintf(out, cap, "%s (%s)", f25, costume == 5 ? "PFE" : "PFE + UE");
                return 1;
            }
            if ((chara == 355 || chara == 357) && costume >= 4) {
                snprintf(out, cap, "%s (%s)", f25, costume == 5 ? "Zenkai Max - No FS" : "No FS");
                return 1;
            }
            snprintf(out, cap, "%s", f25);
            return 1;
        }
    }
    if (chara >= 418 && chara <= 450) {
        if ((chara == 418 || chara == 419 || chara == 420 || chara == 421) &&
            (costume == 5 || costume == 6)) {
            snprintf(out, cap, "%s (UI)", kB25StockPowers[chara - 418]);
            return 1;
        }
        if ((chara == 423 || chara == 424) &&
            (costume == 5 || costume == 6)) {
            snprintf(out, cap, "%s (%s)", kB25StockPowers[chara - 418], costume == 5 ? "PFE" : "PFE + UE");
            return 1;
        }
        if (chara == 426 && costume >= 4) {
            snprintf(out, cap, "%s (%s)", kB25StockPowers[chara - 418], costume == 5 ? "Zenkai Max - No FS" : "No FS");
            return 1;
        }
        snprintf(out, cap, "%s", kB25StockPowers[chara - 418]);
        return 1;
    }
    long long power = Port_CharaPowerValue(chara, costume);
    if (power <= 0)
        return 0;

    if (power >= 9223372036854775807LL) {
        snprintf(out, cap, "%s", "MAX");
        return 1;
    }
    PU_Format(power, out, cap, Port_Setting("mod_language", 1) == 1);
    return 1;
}

const char *Port_CharaPower(int chara, int costume) {
    static char out[48];
    return chara_power_format(chara, costume, out, sizeof(out)) ? out : ((void*)0);
}

void Port_FormatPowerInteger(long long value, char *out, size_t cap) {
    PU_FormatInteger(value, out, cap);
}







static int sFusionMirror[16][5],sFusionOwner[16],sFusionLink[16][5];
int Port_IsFusionMirror(const void *chr,int slot){int side=*(const int*)chr;return side>=0&&side<16&&slot>0&&slot<5&&sFusionMirror[side][slot]!=0;}



int Port_TagBenchAlive(const void *chr){const unsigned char *b=(const unsigned char *)chr;int side=*(const int*)b,i,count,n=0;
 if(side<0||side>=16)return 0;
 count=*(const int*)(b+0x998);
 for(i=0;i<count&&i<5;i++){const unsigned char*m=b+0x9A4+i*0xA4;
  if(sFusionMirror[side][i])continue;
  if(*(const int*)(m+8)&&*(const int*)(m+0x40)>0)n++;}
 return n;}
void Port_TeamFillFusion(void *chr) {
    int side = *(int *)chr;
    int *count = (int *)((unsigned char *)chr + 0x998);
    int i;

    if(side>=0&&side<16&&(side>=2||sMsFight)){
        extern int BtlChar_GetCount(void),Port_Team(int);extern void*BtlChar_Get(int),*BtlMember_GetActive(void*);
        int k,slot=1;memset(sFusionMirror[side],0,sizeof(sFusionMirror[side]));
        for(k=1;k<5;k++)memset((unsigned char*)chr+0x9a4+k*0xa4,0,0xa4);
        for(k=0;k<BtlChar_GetCount()&&slot<5;k++)if(k!=side&&Port_Team(k)==Port_Team(side)&&!sFusionOwner[k]){
            void*c=BtlChar_Get(k);unsigned char*m=c?(unsigned char*)BtlMember_GetActive(c):((void*)0);
            if(m&&*(int*)(m+8)&&*(int*)(m+0x40)>0){memcpy((unsigned char*)chr+0x9a4+slot*0xa4,m,0xa4);sFusionMirror[side][slot++]=k+1;}
        }*count=slot;return;
    }
    for (i = 0; i < sFightCount; i++) {
        FightExtra *f = &sFight[i];
        int idx;
        unsigned char *m;

        if (f->member < 0 || f->member / 8 != side) {
            continue;
        }
        idx = f->member % 8;
        if (idx <= 0 || idx >= 5) {
            continue;
        }
        m = (unsigned char *)chr + 0x9A4 + idx * 0xA4;
        if (f->consumed) {
            memset(m, 0, 0xA4);
            sFusionMirror[side][idx] = 0;
            continue;
        }
        { extern void *BtlChar_Get(int);extern void *BtlMember_GetActive(void*);
          void *ally=BtlChar_Get(i+2);void *live=ally?BtlMember_GetActive(ally):((void*)0);
          if(!live||*(int*)((unsigned char*)live+0x40)<=0){
              memset(m,0,0xA4);
              sFusionMirror[side][idx]=0;
              continue;
          }
          memcpy(m,live,0xA4);
          sFusionMirror[side][idx]=i+3;
        }
        if (*count <= idx) {
            *count = idx + 1;
        }
    }
}







int Port_ModelFileOk(int id) {
    static struct {
        int id, ok;
    } cache[64];
    static int cacheCount;
    unsigned char hdr[0x50];
    unsigned w[0x14];
    char path[1024];
    FILE *fp;
    size_t got;
    int pt, flid, i, ok;

    for (i = 0; i < cacheCount; i++) {
        if (cache[i].id == id) {
            return cache[i].ok;
        }
    }
    if (((unsigned)id & 0xF0000000u) == 0x40000000u) {
        pt = (id >> 24) & 0x0F;
        flid = id & 0xFFFFFF;
    } else if (id < 0xD48) {
        pt = 1;
        flid = id <= 0 ? 0 : id - 1;
    } else {
        pt = 2;
        flid = id - 0xD48;
    }
    ok = 0;
    if (Port_FilePath(pt, flid, ((void*)0), path, sizeof(path)) && (fp = fopen(path, "rb")) != ((void*)0)) {
        got = fread(hdr, 1, sizeof(hdr), fp);
        fclose(fp);
        if (got >= sizeof(hdr)) {
            memcpy(w, hdr, sizeof(w));
            ok = w[3] != w[4] && w[0xC] != w[0xD];
        }
    }
    if (cacheCount < 64) {
        cache[cacheCount].id = id;
        cache[cacheCount].ok = ok;
        cacheCount++;
    }
    return ok;
}



int Port_ModelUsable(int chara, int costume, int variant) {
    int model;

    if (chara < 0 || costume < 0) {
        return 0;
    }
    if (Port_IsBeta25() && chara >= 165 && chara <= 252) { model = Port_Beta25FileId(chara, costume, variant != 0, 0); if (model >= 0) return Port_ModelFileOk(model); }
    model=Port_Beta8FileId(chara,costume,variant!=0,0);
    if(model>=0)return Port_ModelFileOk(model);
    if(chara>160)return 0;
    return Port_ModelFileOk(chara*10+costume+0x590 +(variant!=0?4:0));
}


int Port_FusionPartnerActor(int who,int member){int k;if(who<0||who>=16||member<0||member>=5)return -1;
 if(sFusionLink[who][member])return sFusionLink[who][member]-1;
 if(who>=2||sMsFight)return sFusionMirror[who][member]-1;
 for(k=0;k<sFightCount;k++)if(sFight[k].member==who*8+member)return k+2;return -1;}

extern int Port_StorySceneParked(int actor);
int Port_FusionConsumedActor(int who){return who>=0&&who<16&&(sFusionOwner[who]!=0||Port_StorySceneParked(who));}
int Port_FusionViewOwner(int who){int n=0;while(who>=0&&who<16&&sFusionOwner[who]&&n++<16)who=sFusionOwner[who]-1;return who;}
int Port_FusionViews(int q){extern int BtlChar_GetCount(void),Port_TargetHuman(int);extern void*BtlChar_Get(int);
 int slots[4]={-1,-1,-1,-1},out[4],i,j,n=0,merged=0;extern int Port_FusionRosterReady(void);
 for(i=0;i<16;i++)if(sFusionOwner[i])break;if(i==16||!Port_FusionRosterReady())return -1;
 for(i=0;i<BtlChar_GetCount()&&i<16;i++)if(Port_TargetHuman(i)){
  void*c=BtlChar_Get(i);int pad=c?*(int*)((unsigned char*)c+4):-1,owner=Port_FusionViewOwner(i);
  if(owner!=i)merged=1;if(pad>=0&&pad<4)slots[pad]=owner;}
 if(!merged)return -1;
 for(i=0;i<4;i++)if(slots[i]>=0){for(j=0;j<n&&out[j]!=slots[i];j++);if(j==n)out[n++]=slots[i];}
 return q<0?n:q<n?out[q]:n?out[0]:0;
}
void Port_ExtraRoundReset(void){int k;memset(sFusionMirror,0,sizeof(sFusionMirror));memset(sFusionLink,0,sizeof(sFusionLink));memset(sFusionOwner,0,sizeof(sFusionOwner));for(k=0;k<sFightCount;k++)sFight[k].consumed=0;}

int Port_FusionPartnerInfo(void *actor,int *source,int *object,int *member){
 extern int BtlAct_GetCurrent(void*);int k,action=BtlAct_GetCurrent(actor),side=*(int*)actor;
 unsigned char *c=(unsigned char*)actor;
 if((action!=0xF1&&action!=0xF2)||!*(int*)(c+0x1330))return 0;
 *member=*(int*)(c+0x12F8);*object=*(int*)(c+0x1338);*source=-1;
 if(*member<0||*member>=5||*object<0)return 0;
 {extern int Port_FusionPartnerActor(int,int);*source=Port_FusionPartnerActor(side,*member);}
 return 1;
}




void Port_ExtraFusionConsume(int who,int member){
 extern void*BtlChar_Get(int),*BtlMember_GetActive(void*);int target=Port_FusionPartnerActor(who,member);void*c,*m;
 if(target<0||target==who)return;sFusionOwner[target]=who+1;sFusionLink[who][member]=target+1;if(target>=2)sFight[target-2].consumed=1;
 c=BtlChar_Get(target);m=c?BtlMember_GetActive(c):((void*)0);if(m)*(int*)((unsigned char*)m+0x40)=0;
 fprintf((__acrt_iob_func(2)),"bt3: fusion: actor%d consumed by actor%d member%d\n",target,who,member);
}


void Port_EggConsumeActor(int source,int target){
 extern void *BtlChar_Get(int),*BtlMember_GetActive(void*);void*c,*m;if(source<0||source>=16||target<0||target>=16||source==target)return;
 sFusionOwner[target]=source+1;if(target>=2&&target-2<sFightCount)sFight[target-2].consumed=1;c=BtlChar_Get(target);m=c?BtlMember_GetActive(c):((void*)0);
 if(m){*(int*)((unsigned char*)m+0x40)=0;*(int*)((unsigned char*)m+0x70)=1;*(int*)((unsigned char*)m+0x08)=0;}
}


int Port_DefusePreviewLink(int who,int member,int target){
 if(who<0||who>=2||member<0||member>=5||target<2||target-2>=sFightCount)return 0;
 sFight[target-2].member=who*8+member;Port_ExtraFusionConsume(who,member);
 return Port_FusionPartnerActor(who,member)==target;
}


int Port_FightConsumed(int k) {
    return k >= 0 && k < sFightCount ? sFight[k].consumed || Port_StorySceneParked(k + 2) : 0;
}




void Port_ExtraConsumedUpdate(void){
 extern int BtlChar_GetCount(void),Port_FighterObjId(int);extern void*BtlChar_Get(int),*BtlChar_GetPos(void*),*BtlMember_GetActive(void*),*BtlObj_Get(int);
 extern void BtlObj_SetPartVisible(void*,unsigned,int);int i;
 for(i=0;i<BtlChar_GetCount()&&i<16;i++)if(Port_FusionConsumedActor(i)){
  void*c=BtlChar_Get(i),*m=c?BtlMember_GetActive(c):((void*)0);float*p=c?(float*)BtlChar_GetPos(c):((void*)0);int id=Port_FighterObjId(i);void*o=id>=0?BtlObj_Get(id):((void*)0);
  if(o)BtlObj_SetPartVisible(o,0,0);if(m)*(int*)((unsigned char*)m+0x40)=0;if(p){p[0]=0;p[1]=-100000;p[2]=0;}
 }
}



extern unsigned Port_BattleTextAlloc(int size);


static int skill_name_units(uint16_t *out, int cap, const char *s) {
    int n = 0;

    while (*s != '\0' && n < cap) {
        unsigned c = (unsigned char)*s++;

        if (c < 0x80) {
            out[n++] = (uint16_t)c;
        } else if ((c & 0xE0) == 0xC0 && *s != '\0') {
            out[n++] = (uint16_t)(((c & 0x1F) << 6) | ((unsigned char)*s++ & 0x3F));
        } else if ((c & 0xF0) == 0xE0 && s[0] != '\0' && s[1] != '\0') {
            out[n++] = (uint16_t)(((c & 0x0F) << 12) | (((unsigned char)s[0] & 0x3F) << 6) | ((unsigned char)s[1] & 0x3F));
            s += 2;
        } else if ((c & 0xF8) == 0xF0 && s[0] != '\0' && s[1] != '\0' && s[2] != '\0') {
            unsigned cp = ((c & 0x07) << 18) | (((unsigned char)s[0] & 0x3F) << 12) |
                          (((unsigned char)s[1] & 0x3F) << 6) | ((unsigned char)s[2] & 0x3F);

            s += 3;
            if (cp >= 0x10000 && n + 1 < cap) {
                cp -= 0x10000;
                out[n++] = (uint16_t)(0xD800 + (cp >> 10));
                out[n++] = (uint16_t)(0xDC00 + (cp & 0x3FF));
            }
        } else {
            out[n++] = '?';
        }
    }
    return n;
}


int Port_CharaPowerText(int chara, int costume, unsigned short *out, int cap) {
    char label[48];
    int n;
    if (cap < 2 || !chara_power_format(chara, costume, label, sizeof(label)))
        return 0;
    out[0] = 0xFEFF;
    n = skill_name_units(out + 1, cap - 2, label);
    out[n + 1] = 0;
    return 1;
}

int Port_CharaNameString(int chara, unsigned short *out, int cap) {
    const char *name = Port_CharaName(chara);
    int n;
    if (cap < 2 || name == ((void*)0) || name[0] == '\0')
        return 0;
    out[0] = 0xFEFF;
    n = skill_name_units(out + 1, cap - 2, name);
    out[n + 1] = 0;
    return 1;
}
# 1557 "/tmp/bt3-af-1213-gt/port/src/plat_fighters.c"
static int skill_has(const uint16_t *s, int n, const char *needle) {
    int i, j;

    for (i = 0; i < n; i++) {
        for (j = 0; needle[j] != '\0' && i + j < n; j++) {
            if (s[i + j] != (uint16_t)(unsigned char)needle[j]) {
                break;
            }
        }
        if (needle[j] == '\0') {
            return 1;
        }
    }
    return 0;
}


static int skill_partners(const unsigned char *p, int idx, int *out) {
    int n = 0, j, k;

    for (j = 0; j < 4; j++) {
        int id = p[0xBA + 4 * idx + j];

        if (id == 0xFF) {
            continue;
        }
        for (k = 0; k < n; k++) {
            if (out[k] == id) {
                break;
            }
        }
        if (k == n) {
            out[n++] = id;
        }
    }
    return n;
}


static int skill_emit_entry(uint16_t *out, int cap, int icon, int cost, const char *name) {
    int n = 0;

    if (cap < 8) {
        return 0;
    }
    out[n++] = '!';
    out[n++] = 'F';
    out[n++] = '*';
    out[n++] = (uint16_t)('0' + (icon / 10) % 10);
    out[n++] = (uint16_t)('0' + icon % 10);
    out[n++] = (uint16_t)('0' + cost % 10);
    n += skill_name_units(out + n, cap - n - 1, name);
    return n;
}

/* General Blue only. Keep the original script immutable. The local ES page
   lacks the rocket entry present in its other locales. Five bars = 100000. */
static void skill_blue_ultimate(void *textSlot) {
    uint32_t addr = 0;
    const uint16_t *src;
    uint16_t *out, row[160];
    int i, len, insert = -1, fourth = -1, fifth = -1, entries = 0, extra = 0;
    if (!textSlot) return;
    memcpy(&addr, textSlot, sizeof(addr));
    if (!addr) return;
    src = (const uint16_t *)(uintptr_t)addr;
    for (len = 0; len < 0x8000 && src[len]; len++) {}
    if (len < 12 || len == 0x8000) return;
    for (i = 0; i + 6 < len; i++) {
        if (i && src[i-1] != '\n' && src[i-1] != 0xfeff) continue;
        if (src[i] != '!' || src[i+1] != 'F') continue;
        if (src[i+2] == '$' && src[i+3] != '0') {
            if (src[i+3] == '1') insert = i;
            break;
        }
        if (src[i+2] != '*') continue;
        entries++;
        if (entries == 4) fourth = i;
        if (entries == 5 && src[i+3] == '1' && src[i+4] == '4' && src[i+5] == '0')
            fifth = i;
    }
    if (insert < 0) return;
    if (entries == 4 && fourth >= 0 &&
        skill_has(src, fourth, "Ataque Especial") &&
        skill_has(src + fourth, insert - fourth, "Skewer!")) {
        extra = skill_name_units(row, 160,
            "!F*150Â¡Chispa de motor cohete!\n!1#<PAD=ï¼¬ï¼’ï¼‹â†“ï¼‹â–³>\n!2#<PAD=â€ ä¸‹ï¼‹â…¡å¿…ï¼‘>\n"
            "!8#<PAD=ï¼²ï¼‘ï¼‹â†“ï¼‹â–³>\n!4#<PAD=ï¼¬ï¼‘ï¼‹â†“ï¼‹â–³>\n");
        if (extra <= 0 || extra >= 160) return;
    } else if (entries != 5 || fifth < 0) return;
    out = (uint16_t *)(uintptr_t)Port_BattleTextAlloc((len + extra + 1) * 2);
    if (!out) return;
    memcpy(out, src, insert * 2);
    if (extra) memcpy(out + insert, row, extra * 2);
    else out[fifth+4] = '5';
    memcpy(out + insert + extra, src + insert, (len + 1 - insert) * 2);
    addr = (uint32_t)(uintptr_t)out;
    memcpy(textSlot, &addr, sizeof(addr));
}

void Port_PatchSkillText(int chara, int costume, void *param, void *textSlot) {
    unsigned char *p = (unsigned char *)param;
    uint16_t *src;
    uint16_t *out;
    int eStart[64], ePage[64], eFusion[64], eSlot[64];
    int transformPage[10];
    int entryCount = 0, overflow = 0, page = -1, pages = 0, lastPage = -1;
    int endLine = -1, prevEntry = -1;
    int liveTrans = 0, liveFusion = 0, tp = -1;
    int formSlots[4], recipeSlots[3], newFormPage = 0;
    int transOnPage = 0, fusionOnPage = 0, firstFusion = -1;
    int injectTrans = -1, injectFusion = -1, prevSlot = -1, tail = -1;
    int transRenamed = 0, transIndex = 0;
    int rewriteForms=Port_Beta8HasFormPolicy(chara,costume),skipFormDetails=0;
    int len, cap, at, i, j, k, lineStart;

    for (i = 0; i < 10; i++) {
        transformPage[i] = 0;
    }
    if (chara < 0 || param == ((void*)0)) {
        return;
    }
    Port_Beta8PatchCostumeFormParam(chara,costume,p);
    if (chara == 224 || chara == 234) {

        p[0] = 1;
        p[3] = 5;
        p[0xAD] = 0;
    }
    {
        FILE *lg = fopen("bt3_fusion.log", "a");
        if (lg != ((void*)0)) {
            fprintf(lg, "form patch: chara=%d costume=%d targets=%d,%d,%d,%d default=%d\n",
                    chara, costume, p[0x98], p[0x99], p[0x9A], p[0x9B], p[0xAC]);
            fclose(lg);
        }
    }
if (chara == 29 && costume == 4) {

        for (i = 0; i < 4; i++) {
            if ((p[0x98 + i] == 30 || p[0x98 + i] == 244)) {
                p[0x98 + i] = 244;
                p[0x9C + i] = 1;
                p[0xA0 + i] = 2;
                p[0xA4 + i] = 4;
                p[0xA8 + i] = 255;
                p[0xAC] = (unsigned char)i;
            }
        }
        {
            FILE *lg = fopen("bt3_fusion.log", "a");
            if (lg != ((void*)0)) {
                fprintf(lg, "costume5: chara=29 costume=%d target0=%d target3=%d default=%d\n",
                        costume, p[0x98], p[0x9B], p[0xAC]);
                fclose(lg);
            }
        }
    }

    if (Port_Setting("goku_vegeta_form_limits", 0) || Port_IsBeta25()) {
        extern int Port_Beta8FormSlotTarget(int, int, int);
        for (i = 0; i < 4; i++) {
            int t = p[0x98 + i];
            int mapped = Port_Beta8FormSlotTarget(chara, i, t);
            if (mapped != 0xFF && !Port_IsFormAllowed(chara, costume, mapped)) {
                p[0x98 + i] = 0xFF;
            }
        }
    }


    {static const int hybrid[]={214,215,216,218,219,220,221,222,223,224,225,226,229,230,234,235,238,239,241};
     int n,j;for(n=0;n<(int)(sizeof(hybrid)/sizeof(hybrid[0]));n++)if(chara==hybrid[n]){
      for(j=0;j<3;j++){p[0xB4+j]=p[0xAE + j]=p[0xB1+j]=p[0xB7+j]=255;for(i=0;i<4;i++)p[0xBA+4*j+i]=255;}break;
     }}


    {
        static const int pairs[][4]={{3,34,110,51},{4,35,53,52},{5,36,249,166},{6,237,172,149},{200,202,54,59}};
        int n,j,other,fch=Port_Beta8FusionStockId(chara);
        for(n=0;n<5;n++){
            other=fch==pairs[n][0]?pairs[n][1]:fch==pairs[n][1]?pairs[n][0]:-1;
            if(other<0)continue;
            for(j=0;j<3;j++){
                p[0xB4+j]=p[0xAE + j]=p[0xB1+j]=p[0xB7+j]=255;
                for(i=0;i<4;i++)p[0xBA+j*4+i]=255;
            }
            for(j=0;j<2;j++){
                p[0xB4+j]=(unsigned char)pairs[n][j==0?3:2];p[0xAE + j]=1;p[0xB1+j]=(unsigned char)(2-j);p[0xB7+j]=(unsigned char)other;
                for(i=0;i<4;i++)p[0xBA+j*4+i]=(unsigned char)other;
            }

            if(chara==202){p[0xBA+1]=10;p[0xBA+2]=233;p[0xBA+5]=10;p[0xBA+6]=233;}

            if(chara==3&&costume==2){p[0xB4+2]=214;p[0xAE + 2]=1;p[0xB1+2]=2;p[0xB7+2]=21;for(i=0;i<4;i++)p[0xBA+8+i]=21;}
        }



        if(fch==34&&p[0xB4 + 2]==255){p[0xB4 + 2]=((unsigned char)(129 + ((616) - 523)));p[0xAE + 2]=3;p[0xB1 + 2]=2;p[0xB7 + 2]=17;p[0xBA + 8]=17;p[0xBA + 9]=p[0xBA + 10]=p[0xBA + 11]=255;}
        if(chara==21){
            p[0xB4]=214;p[0xAE]=1;p[0xB1]=2;p[0xB7]=3;for(i=0;i<4;i++)p[0xBA+i]=3;
        }
    }


    if ((chara == 7 || chara == 122) && !(chara == 122 && costume == 2)) {
        int wantPartner = chara == 7 ? 122 : 7;
        int have = -1, freeSlot = -1;

        for (i = 0; i < 3; i++) {
            if (p[0xB4 + i] == 215) {
                have = i;
            }
            if (p[0xB4 + i] == 0xFF && freeSlot < 0) {
                freeSlot = i;
            }
        }
        if (have >= 0) p[0xB7 + have] = (unsigned char)wantPartner;
        if (have < 0 && freeSlot >= 0) {
            p[0xB4 + freeSlot] = 215;
            p[0xAE + freeSlot] = 1;
            p[0xB1 + freeSlot] = 2;
            p[0xB7 + freeSlot] = (unsigned char)wantPartner;
            for (i = 0; i < 4; i++) {
                p[0xBA + 4 * freeSlot + i] = (unsigned char)wantPartner;
            }
        }
    }
    V05GokoroRecipes(chara,p);


    {
        static const int pairs[][4]={{7,122,110,215},{8,240,53,220},{10,38,54,223},{233,38,54,223}};
        int k,j;
        for(k=0;k<4;k++){
            int g=pairs[k][0],v=pairs[k][1],other=-1;
            if(chara==g&&(costume==2||g==10||g==233))other=v;
            if(chara==v&&costume<=1)other=g;
            if(other<0)continue;
            for(j=0;j<2;j++){
                p[0xB4+j]=(unsigned char)pairs[k][j+2];p[0xAE + j]=1;p[0xB1+j]=(unsigned char)(j+1);
                p[0xB7+j]=(unsigned char)other;
                for(i=0;i<4;i++)p[0xBA+j*4+i]=(unsigned char)other;
                if(chara==38){p[0xB7+j]=10;for(i=0;i<4;i++)p[0xBA+j*4+i]=10;p[0xBA+j*4+1]=233;}
            }
        }
    }


    {
        static const struct {
            int a, b, dance, potara;
        } sGogettoPairs[] = {
            { 51, 110, 224, 234 },
            { 52, 53, 225, 235 },
            { 166, 249, 226, 238 },
            { 149, 172, 229, 239 },
            { 59, 54, 230, 241 }
        };
        int pidx;

        for (pidx = 0; pidx < (int)(sizeof(sGogettoPairs) / sizeof(sGogettoPairs[0])); pidx++) {
            int other = -1;

            if (chara == sGogettoPairs[pidx].a) {
                other = sGogettoPairs[pidx].b;
            } else if (chara == sGogettoPairs[pidx].b) {
                other = sGogettoPairs[pidx].a;
            }
            if (other < 0 || costume != 0) {
                continue;
            }
            p[0xB4 + 0] = (unsigned char)sGogettoPairs[pidx].dance;
            p[0xAE + 0] = 1;
            p[0xB1 + 0] = 1;
            p[0xB7 + 0] = (unsigned char)other;
            p[0xB4 + 1] = (unsigned char)sGogettoPairs[pidx].potara;
            p[0xAE + 1] = 1;
            p[0xB1 + 1] = 2;
            p[0xB7 + 1] = (unsigned char)other;
            for (i = 0; i < 4; i++) {
                p[0xBA + 4 * 0 + i] = (unsigned char)other;
                p[0xBA + 4 * 1 + i] = (unsigned char)other;
            }
        }
    }
    for (i = 0; i < 4; i++) {
        if (p[0x98 + i] != 0xFF) {
            formSlots[liveTrans++] = i;
        }
    }
    for (i = 0; i < 3; i++) {
        if (p[0xB4 + i] != 0xFF && p[0xBA + 4 * i] != 0xFF) {
            recipeSlots[liveFusion++] = i;
        }
    }
    if (chara == 150) skill_blue_ultimate(textSlot);
    if (!rewriteForms && liveTrans == 0 && liveFusion == 0) {
        return;
    }

    uint32_t textAddress = 0;
    if (textSlot != ((void*)0)) memcpy(&textAddress, textSlot, sizeof(textAddress));
    if (textSlot == ((void*)0) || (src = (uint16_t *)(uintptr_t)textAddress) == ((void*)0)) {
        return;
    }
    for (len = 0; len < 0x8000 && src[len] != 0; len++) {
    }
    if (len <= 0 || len >= 0x8000) {
        return;
    }


    lineStart = 0;
    for (i = 0; i <= len; i++) {
        int end, tag = 0;

        if (i != len && src[i] != '\n') {
            continue;
        }
        end = i;
        if (end - lineStart >= 3 && src[lineStart] == '!' && src[lineStart + 1] == 'F') {
            tag = src[lineStart + 2];
        }
        if (tag == '$') {
            if (end - lineStart >= 4) {
                int d = src[lineStart + 3] - '0';

                if (d >= 0 && d <= 8) {
                    page = d;
                } else {
                    page++;
                }
                lastPage = page;
                if (page >= 0 && page < 10 &&
                    (skill_has(src + lineStart + 4, end - lineStart - 4, "ransform") ||
                     skill_has(src + lineStart + 4, end - lineStart - 4, "RANSFORM"))) {
                    transformPage[page] = 1;
                }
            }
            pages = 1;
            prevEntry = -1;
        } else if (tag == '@') {
            if (endLine < 0) {
                endLine = lineStart;
            }
            prevEntry = -1;
        } else if (tag == '*') {
            if (entryCount < 64) {
                eStart[entryCount] = lineStart;
                ePage[entryCount] = page;
                eFusion[entryCount] = 0;
                prevEntry = entryCount;
                entryCount++;
            } else {
                overflow = 1;
            }
        } else if (tag == '%') {
            if (prevEntry >= 0 && skill_has(src + lineStart + 3, end - lineStart - 3, "Pareja:")) {
                eFusion[prevEntry] = 1;
            }
            prevEntry = -1;
        } else {
            prevEntry = -1;
        }
        lineStart = i + 1;
    }
    if (overflow) {
        return;
    }


    if (pages) {
        for (i = 0; i < entryCount; i++) {
            if (eFusion[i] && ePage[i] >= 0) {
                tp = ePage[i];
                break;
            }
        }
        if (tp < 0) {
            for (i = 0; i <= lastPage && i < 10; i++) {
                if (transformPage[i]) {
                    tp = i;
                }
            }
            if (tp < 0 && (liveTrans || liveFusion || rewriteForms) && lastPage < 9) {
                tp = lastPage + 1;
                newFormPage = 1;
            }
        }
        for (i = 0; i < entryCount; i++) {
            eSlot[i] = -1;
            if (ePage[i] != tp) {
                continue;
            }
            if (eFusion[i]) {
                eSlot[i] = fusionOnPage++;
                if (firstFusion < 0) {
                    firstFusion = i;
                }
            } else {
                transOnPage++;
            }
        }
    } else {

        for (i = 0; i < entryCount; i++) {
            eSlot[i] = -1;
            if (eFusion[i]) {
                eSlot[i] = fusionOnPage++;
            }
        }
    }

    tail = endLine >= 0 ? endLine : (src[len - 1] == '\n' ? len : -1);
    if (tp >= 0) {
        if (liveTrans > transOnPage) {
            injectTrans = firstFusion >= 0 ? eStart[firstFusion] : tail;
        }
        if (liveFusion > fusionOnPage) {
            injectFusion = tail;
        }
        if (newFormPage && injectTrans < 0 && injectFusion >= 0) {
            injectTrans = tail;
        }
    }


    if(pages==0&&liveFusion>fusionOnPage)injectFusion=tail;
    if(rewriteForms&&tp>=0){
        injectTrans=firstFusion>=0?eStart[firstFusion]:tail;
        for(i=0;i<entryCount;i++)if(!eFusion[i]&&ePage[i]==tp){injectTrans=eStart[i];break;}
    }
    cap = len + 4096;
    out = (uint16_t *)Port_BattleTextAlloc(cap * 2);
    if (out == ((void*)0)) {
        return;
    }


    at = 0;
    lineStart = 0;
    for (i = 0; i <= len; i++) {
        int end, idx = -1, slot = -1;

        if (i != len && src[i] != '\n') {
            continue;
        }
        end = i;
        if (lineStart == injectTrans) {
            if (newFormPage) {
                at += skill_name_units(out+at, cap-at-2, "!F$");
                out[at++] = (uint16_t)('0' + tp);
                at += skill_name_units(out+at, cap-at-2,
                    Port_Setting("mod_language", 1) == 1 ? "Transformaci\xC3\xB3n y fusi\xC3\xB3n" : "Transformation and fusion");
                out[at++] = '\n';
            }
            if(rewriteForms){
                static const char*dirs[]={"←＋Ｒ３","↑＋Ｒ３","→＋Ｒ３","↓＋Ｒ３"};
                for(j=0;j<5&&at+1024<cap;j++){
                    int raw=j<4?p[0x98+j]:Port_Beta8ExtraFormField(chara,costume,j,0),cost=j<4?p[0x9c+j]:Port_Beta8ExtraFormField(chara,costume,j,1);
                    int target=Port_Beta8CostumeFormTarget(chara,costume,raw);const char*nm;const char*glyph;
                    if(raw<0||raw==255)continue;nm=Port_CharaName(target);glyph=j==4||p[0xac]==j?"Ｒ３":dirs[j];
                    if(!nm[0]||cost>9)continue;
                    at+=skill_emit_entry(out+at,cap-at-2,0,cost,nm);out[at++]='\n';
                    at+=skill_name_units(out+at,cap-at-2,(target==214 && (chara==216||chara==218||chara==219))
                      ? (Port_Setting("mod_language",1)==1?"!F%0Volver a la base - ":"!F%0Return to base - ")
                      : (Port_Setting("mod_language",1)==1?"!F%0Transformación: ":"!F%0Transformation: "));at+=skill_name_units(out+at,cap-at-2,nm);out[at++]='\n';
                    at+=skill_name_units(out+at,cap-at-2,"!D#<PAD=");at+=skill_name_units(out+at,cap-at-2,glyph);out[at++]='>';out[at++]='\n';
                    if(j<4&&p[0xa4+j]==3){at+=skill_name_units(out+at,cap-at-2,Port_Setting("mod_language",1)==1?"!D#Requiere luna llena.":"!D#Requires a full moon.");out[at++]='\n';}
                }
            }else
            for (j = transOnPage; j < liveTrans && at + 1024 < cap; j++) {
                int formSlot = formSlots[j];
                int cost = p[0x9C + formSlot];
                int target = Port_Beta8CostumeFormTarget(chara,costume, p[0x98 + formSlot]);
                const char *nm = Port_CharaName(target);

                if (nm[0] != '\0' && cost <= 9) {
                    at += skill_emit_entry(out + at, cap - at - 2, 0, cost, nm);
                    {
                        static const char *hint[] = { " (R3 + \xE2\x86\x90)", " (R3 + \xE2\x86\x91)",
                                                      " (R3 + \xE2\x86\x92)", " (R3 + \xE2\x86\x93)" };
                        at += skill_name_units(out+at, cap-at-2, p[0xAC] == formSlot ? " (R3)" : hint[formSlot]);
                    }
                    out[at++] = '\n';
                }
            }
            injectTrans = -1;
        }
        if (lineStart == injectFusion) {
            int ordinal;
            for (ordinal = fusionOnPage; ordinal < liveFusion && at + 1024 < cap; ordinal++) {
                int j = recipeSlots[ordinal];
                int cost = p[0xAE + j];
                int ids[4];
                int n = skill_partners(p, j, ids);
                int first = 1;
                const char *nm = Port_CharaName(p[0xB4 + j]);

                if (chara == 3 && p[0xBA + 4 * j] == 21 && p[0xB4 + j] == 51) {
                    nm = "Gokhan";
                }
                if (chara == 7 && p[0xBA + 4 * j] == 122 && p[0xB4 + j] == 51) {
                    nm = "Vegetto GT";
                }
                if ((chara == 52 || chara == 53) && p[0xB4 + j] == 54) {
                    nm = "Gogetto SSJ";
                }
                if ((chara == 52 || chara == 53) && p[0xB4 + j] == 59) {
                    nm = "Gogetto Potara SSJ";
                }
                if (nm[0] == '\0' || cost > 9) {
                    continue;
                }
                out[at++] = '!';
                out[at++] = 'F';
                out[at++] = '*';
                out[at++] = '0';
                out[at++] = '0';
                out[at++] = (uint16_t)('0' + cost);
                at += skill_name_units(out + at, cap - at - 2,
                    p[0xB1 + j] == 2 ? "Potara [" :
                    Port_Setting("mod_language", 1) == 1 ? "Fusi\xC3\xB3n [" : "Fusion [");
                at += skill_name_units(out + at, cap - at - 2, nm);
                out[at++] = ']';
                out[at++] = '\n';
                if (n > 0) {
                    out[at++] = '!';
                    out[at++] = 'F';
                    out[at++] = '%';
                    out[at++] = '0';
                    at += skill_name_units(out + at, cap - at - 2, "Pareja: ");
                    for (k = 0; k < n; k++) {
                        const char *pn = Port_CharaName(ids[k]);

                        if (pn[0] == '\0') {
                            continue;
                        }
                        if (!first) {
                            out[at++] = ' ';
                            out[at++] = '/';
                            out[at++] = ' ';
                        }
                        at += skill_name_units(out + at, cap - at - 2, pn);
                        first = 0;
                    }
                    out[at++] = '\n';
                }
            }
            injectFusion = -1;
        }
        for (j = 0; j < entryCount; j++) {
            if (eStart[j] == lineStart) {
                idx = j;
                break;
            }
        }
        if (idx >= 0) {
            int ordinal = eSlot[idx];
            if (ordinal >= 0 && ordinal < liveFusion) slot = recipeSlots[ordinal];
        }
        if(rewriteForms&&tp>=0){
            if(idx>=0){skipFormDetails=!eFusion[idx]&&ePage[idx]==tp;}
            else if(end-lineStart>=3&&src[lineStart]=='!'&&src[lineStart+1]=='F'&&(src[lineStart+2]=='$'||src[lineStart+2]=='@'))skipFormDetails=0;
            if(skipFormDetails){lineStart=i+1;prevSlot=-1;continue;}
        }
        if (slot >= 0 && slot < 3 && p[0xB4 + slot] != 0xFF && at + 2048 < cap) {
            const char *nm = Port_CharaName(p[0xB4 + slot]);
            int outStart = at;
            int lb = -1, rb = -1;


            if (chara == 3 && p[0xBA + 4 * slot] == 21 && p[0xB4 + slot] == 51) {
                nm = "Gokhan";
            }
            if (chara == 7 && p[0xBA + 4 * slot] == 122 && p[0xB4 + slot] == 51) {
                nm = "Vegetto GT";
            }
            if ((chara == 52 || chara == 53) && p[0xB4 + slot] == 54) {
                nm = "Gogetto SSJ";
            }
            if ((chara == 52 || chara == 53) && p[0xB4 + slot] == 59) {
                nm = "Gogetto Potara SSJ";
            }
            for (k = lineStart + 3; k < end; k++) {
                if (src[k] == '[' && lb < 0) {
                    lb = k;
                }
                if (src[k] == ']') {
                    rb = k;
                }
            }
            if (nm[0] != '\0' && lb >= 0 && rb > lb) {
                int kind = p[0xB1 + slot];
                if (kind == 1 || kind == 2) {
                    for (k = lineStart; k < lineStart + 6; k++) out[at++] = src[k];
                    at += skill_name_units(out + at, cap - at - 2,
                        kind == 2 ? "Potara [" :
                        Port_Setting("mod_language", 1) == 1 ? "Fusi\xC3\xB3n [" : "Fusion [");
                } else {
                    for (k = lineStart; k <= lb; k++) out[at++] = src[k];
                }
                at += skill_name_units(out + at, cap - at - 2, nm);
                for (k = rb; k < end; k++) {
                    out[at++] = src[k];
                }
            } else if (nm[0] != '\0' && lb < 0) {
                for (k = lineStart; k < lineStart + 6 && k < end; k++) {
                    out[at++] = src[k];
                }
                at += skill_name_units(out + at, cap - at - 2, nm);
            } else {
                for (k = lineStart; k < end; k++) {
                    out[at++] = src[k];
                }
            }
            if (i < len) {
                out[at++] = '\n';
            }


            if (p[0xAE + slot] <= 9 && at - outStart >= 6) {
                out[outStart + 5] = (uint16_t)('0' + p[0xAE + slot]);
            }
        } else if (idx < 0 && prevSlot >= 0 && end - lineStart >= 4 && src[lineStart] == '!' &&
                   src[lineStart + 1] == 'F' && src[lineStart + 2] == '%' && at + 2048 < cap) {
            uint16_t joined[512];
            int found = -1, jn = 0, ids[4], n, first = 1;

            for (k = lineStart + 3; k + 7 < end; k++) {
                if (src[k] == 'P' && src[k + 1] == 'a' && src[k + 2] == 'r' && src[k + 3] == 'e' &&
                    src[k + 4] == 'j' && src[k + 5] == 'a' && src[k + 6] == ':' && src[k + 7] == ' ') {
                    found = k + 7;
                    break;
                }
            }
            if (found >= 0) {
                while (found < end && src[found] == ' ') {
                    found++;
                }
                n = skill_partners(p, prevSlot, ids);
                for (j = 0; j < n; j++) {
                    const char *pn = Port_CharaName(ids[j]);

                    if (pn[0] == '\0') {
                        continue;
                    }
                    if (!first) {
                        joined[jn++] = ' ';
                        joined[jn++] = '/';
                        joined[jn++] = ' ';
                    }
                    jn += skill_name_units(joined + jn, 512 - jn - 2, pn);
                    first = 0;
                }
                if (jn != 0) {
                    for (k = lineStart; k < found; k++) {
                        out[at++] = src[k];
                    }
                    for (k = 0; k < jn; k++) {
                        out[at++] = joined[k];
                    }
                } else {
                    for (k = lineStart; k < end; k++) {
                        out[at++] = src[k];
                    }
                }
            } else {
                for (k = lineStart; k < end; k++) {
                    out[at++] = src[k];
                }
            }
            if (i < len) {
                out[at++] = '\n';
            }
        } else if (idx >= 0 && !eFusion[idx] && ePage[idx] == tp &&
                   (chara == 225 || chara == 226 || chara == 229 || chara == 230 ||
                    chara == 235 || chara == 238 || chara == 239 || chara == 241 || chara == 244) &&
                   transIndex < liveTrans) {
            int formSlot = formSlots[transIndex];
            int t = p[0x98 + formSlot];
            int icon = end - lineStart >= 5 ? (src[lineStart+3]-'0')*10+src[lineStart+4]-'0' : 0;
            at += skill_emit_entry(out+at, cap-at-2, icon, p[0x9C+formSlot], Port_CharaName(t));
            if(t == 224 || t == 234 || (chara == 244 && t == 29)) {
                static const char *hint[] = { " (R3 + \xE2\x86\x90)", " (R3 + \xE2\x86\x91)",
                                              " (R3 + \xE2\x86\x92)", " (R3 + \xE2\x86\x93)" };
                at += skill_name_units(out+at, cap-at-2, hint[formSlot]);
            }
            transIndex++;
            if(i < len)out[at++]='\n';
        } else if (chara == 29 && costume == 4 && !transRenamed && idx >= 0 && !eFusion[idx] && ePage[idx] == tp) {

            transRenamed = 1;
            if (end - lineStart >= 6) {
                for (k = lineStart; k < lineStart + 5; k++) {
                    out[at++] = src[k];
                }
                out[at++] = '1';
                at += skill_name_units(out + at, cap - at - 2, "Vegeta Explorador SSJ4");
            } else {
                for (k = lineStart; k < end; k++) {
                    out[at++] = src[k];
                }
            }
            if (i < len) {
                out[at++] = '\n';
            }
        } else {
            for (k = lineStart; k < end; k++) {
                out[at++] = src[k];
            }
            if (i < len) {
                out[at++] = '\n';
            }
        }
        prevSlot = (slot >= 0 && slot < 3) ? slot : -1;
        lineStart = i + 1;
    }
    if (injectTrans >= 0 || injectFusion >= 0) {
        return;
    }
    if (at >= cap) {
        return;
    }
    out[at] = 0;
    textAddress = (uint32_t)(uintptr_t)out;
    memcpy(textSlot, &textAddress, sizeof(textAddress));
}



typedef struct {
    int id, formCount, form[7];
} PortAuditCell;

void Port_DlcAudit(void *cellsv, int count, int mode) {
    PortAuditCell *cells = (PortAuditCell *)cellsv;
    FILE *fp;
    int i, j;

    if (cells == ((void*)0)) {
        return;
    }
    fp = fopen("bt3_dlc.log", "a");
    if (fp == ((void*)0)) {
        return;
    }
    fprintf(fp, "=== select: mode %d, %d cells ===\n", mode, count);
    for (i = 0; i < count; i++) {
        fprintf(fp, "cell %3d: %3d (%-38s) forms %d:", i, cells[i].id, Port_CharaName(cells[i].id),
                cells[i].formCount);
        for (j = 0; j < cells[i].formCount && j < 7; j++) {
            fprintf(fp, " %3d (%s)", cells[i].form[j], Port_CharaName(cells[i].form[j]));
        }
        fprintf(fp, "\n");
    }
    fclose(fp);
}




void Port_DlcLog(int base, int candidate, int isForm) {
    static int seen[512][2];
    static int count;
    FILE *fp;
    int i;

    for (i = 0; i < count; i++) {
        if (seen[i][0] == base && seen[i][1] == candidate) {
            return;
        }
    }
    if (count < 512) {
        seen[count][0] = base;
        seen[count][1] = candidate;
        count++;
    }
    fp = fopen("bt3_dlc.log", "a");
    if (fp == ((void*)0)) {
        return;
    }
    fprintf(fp, "base %d (%s) + %d (%s): %s\n", base, Port_CharaName(base), candidate, Port_CharaName(candidate),
            isForm ? "transformation (stays in the form reel)" : "DLC character (own select cell)");
    fclose(fp);
}



void Port_TextPatch(void *section, int line, const char *utf8) {
    if (utf8 && ((line==216 && !strcmp(utf8,"Gokhan Super Saiyajin")) ||
                 (line==218 && !strcmp(utf8,"Gokhan Super Saiyajin 2")) ||
                 (line==219 && !strcmp(utf8,"Gokhan Super Saiyajin 3"))))
        utf8=Port_CharaName(line);
    unsigned char *p = (unsigned char *)section;
    unsigned int first, off, next = 0, lines, i;
    unsigned short *s;
    unsigned short tmp[128];
    int cap, n;

    if (p == ((void*)0) || line < 0) {
        return;
    }
    memcpy(&first, p + 4, 4);
    lines = first >> 2;
    if ((unsigned)(line + 1) >= lines) {
        return;
    }
    memcpy(&off, p + (size_t)(line + 1) * 4, 4);
    off &= ~3u;


    for (i = (unsigned)line + 2; i < lines; i++) {
        unsigned int o2;

        memcpy(&o2, p + (size_t)i * 4, 4);
        o2 &= ~3u;
        if (o2 > off && (next == 0 || o2 < next)) {
            next = o2;
        }
    }
    cap = next != 0 ? (int)((next - off) / 2) : 32;
    if (cap > 32) {
        cap = 32;
    }
    if (cap < 2) {
        return;
    }
    s = (unsigned short *)(p + off);
    n = skill_name_units(tmp, 127, utf8);
    if (n > cap - 1) {
        n = cap - 1;
    }
    s[0] = 0xFEFF;
    for (i = 0; i < (unsigned)n; i++) {
        s[1 + i] = tmp[i];
    }
    s[1 + n] = 0;
}


int Port_ExtraFusionRelease(int who,int member,const void*saved,const void*leader){
 extern void*BtlChar_Get(int),*BtlMember_GetActive(void*),*BtlChar_GetPos(void*),*BtlObj_Get(int);
 extern void Port_ReviveSpectator(int),BtlObj_SetPartVisible(void*,unsigned,int),BtlAct_Request(void*,int);extern int Port_FighterObjId(int);
 int target=Port_FusionPartnerActor(who,member),id;void*c,*m;float*p,*l;
 if(target<0||sFusionOwner[target]!=who+1)return 0;c=BtlChar_Get(target);m=c?BtlMember_GetActive(c):((void*)0);if(!m)return 0;
 memcpy(m,saved,0xA4);sFusionOwner[target]=0;sFusionLink[who][member]=0;if(target>=2)sFight[target-2].consumed=0;
 p=(float*)BtlChar_GetPos(c);l=(float*)BtlChar_GetPos((void*)leader);
 if(p&&l){
  extern float BtlCharApi_GetRadius(int),Port_cosf(float),Port_sinf(float);
  extern int Port_AssistSafePoint(int,float*),Port_AssistCommitPosition(int,const float*,float);
  extern void BtlChar_ClearFlag(void*,int);
  float point[4],distance=BtlCharApi_GetRadius(Port_FighterObjId(who))+BtlCharApi_GetRadius(Port_FighterObjId(target))+2;
  int attempt,j,placed=0;memcpy(p+4,l+4,4*sizeof(float));memset(p+8,0,12*sizeof(float));p[0x94/4]=l[5];if(distance<6)distance=6;if(distance>60)distance=60;
  for(j=0xF3;j<=0xF8;j++)BtlChar_ClearFlag(c,j);BtlChar_ClearFlag(c,0xFC);BtlChar_ClearFlag(c,0xFD);
  for(attempt=0;attempt<4&&!placed;attempt++){
   float angle=l[5]+(attempt/2)*0xc90fdap-23f,sign=(attempt&1)?(-0x800000p-23f):0x800000p-23f;
   point[0]=l[0]+Port_cosf(angle)*distance*sign;point[1]=l[1];point[2]=l[2]-Port_sinf(angle)*distance*sign;point[3]=1;
   if(Port_AssistSafePoint(target,point))placed=Port_AssistCommitPosition(target,point,l[5]);
  }
  if(!placed){memcpy(point,l,4*sizeof(float));if(!Port_AssistSafePoint(target,point))memcpy(point,l,4*sizeof(float));Port_AssistCommitPosition(target,point,l[5]);}
 }
 id=Port_FighterObjId(target);if(id>=0){void*o=BtlObj_Get(id);if(o){extern void BtlObjBody_Warp(void*,void*);BtlObjBody_Warp(o,p);BtlObj_SetPartVisible(o,0,1);}}
 {extern void Port_DefusionBurst(int);Port_DefusionBurst(who);Port_DefusionBurst(target);}
 Port_ReviveSpectator(target);BtlAct_Request(c,0xB);return 1;
}
int Port_FusionPartnerPad(int who,int member){extern void*BtlChar_Get(int);extern int Port_TargetHuman(int);int target=Port_FusionPartnerActor(who,member);void*c;
 if(target<0||Port_FusionConsumedActor(target)||!Port_TargetHuman(target))return -1;c=BtlChar_Get(target);return c?*(int*)((unsigned char*)c+4):-1;}

# 1 "/tmp/bt3-af-1213-gt/port/src/mod_revive_native.inc" 1

extern void *BtlChar_Get(int),*BtlMember_GetActive(void*),*BtlChar_GetPos(void*);
extern int BtlChar_GetCount(void),BtlAct_GetCurrent(void*),BtlChar_IsFrozen(void*),ChrCam_IsCutActive(void*);
extern int Port_TargetHuman(int),Port_Team(int),BattleReplay_IsActive(void),BtlSeq_GetState(void);
extern void *Battle_GetWork(void);
extern void Port_ReviveSpectator(int),BtlAct_Request(void*,int);
typedef struct NativeRevive {int target,ticks,hp,lock,recovering,recovery,insufficient;} NativeRevive;
static NativeRevive sRevive[16];
static int rv_read(const void *p,int off){return *(const int*)((const unsigned char*)p+off);}
extern int Port_TagTourActive(void),BtlCtrl_TestFlag7(int);
static int rv_ringout(int who){return Port_TagTourActive()&&BtlCtrl_TestFlag7(who);}
static int rv_gate(void){void *w=Battle_GetWork();return !Port_NetActive()&&!BattleReplay_IsActive()&&Port_Setting("revive_enabled",1)&&BtlChar_GetCount()>2&&BtlSeq_GetState()==3&&w&&!(rv_read(w,0x19f0)&0x100);}
void Port_ReviveReset(void){memset(sRevive,0,sizeof(sRevive));}


int Port_StoryReviveActor(int who,int hp){void*c,*m;if(who<0||who>=16)return 0;c=BtlChar_Get(who);m=c?BtlMember_GetActive(c):0;if(!m)return 0;
 if(hp<=0||hp>rv_read(m,0x44))hp=rv_read(m,0x44);*(int*)((unsigned char*)m+0x40)=hp;
 if(BtlAct_GetCurrent(c)==0xEB)BtlAct_Request(c,0xE1);else *(int*)((unsigned char*)c+0x964)=91;
 memset(&sRevive[who],0,sizeof(sRevive[who]));fprintf((__acrt_iob_func(2)),"bt3: story fighter%d joins hp%d\n",who,hp);return 1;}
int Port_ReviveProtected(int who){return who>=0&&who<16&&sRevive[who].recovering&&!Port_NetActive()&&!BattleReplay_IsActive();}
void Port_ReviveHud(int who,int *target,int *progress,int *recovering,int *insufficient){
 int ms=Port_Setting("revive_channel_ms",1500),ticks;if(ms<250)ms=250;if(ms>10000)ms=10000;ticks=(ms*30+999)/1000;
 *target=-1;*progress=*recovering=*insufficient=0;if(who<0||who>=16)return;
 *target=sRevive[who].target-1;*progress=sRevive[who].ticks*1000/ticks;*recovering=sRevive[who].recovering;*insufficient=sRevive[who].insufficient;
}
static int rv_eligible(void *c,int dead){
 static const int queues[]={0x94c,0x954,0x958,0x95c,0x960};int i,a=BtlAct_GetCurrent(c);
 if(BtlChar_IsFrozen(c)||ChrCam_IsCutActive(c))return 0;
 if(dead){if(a!=216&&a!=0xEB)return 0;}else if(!(a==7||(a>=11&&a<=26)||a==67))return 0;
 for(i=0;i<5;i++){int q=rv_read(c,queues[i]);if(q!=-1&&!( !dead&&(q==7||(q>=11&&q<=26)||q==67)))return 0;}
 if(rv_read(c,0xd98)||rv_read(c,0xdac)||rv_read(c,0xdb8)||rv_read(c,0xfe0))return 0;
 return 1;
}
void Port_ReviveTick(void){
 int i,j,n=BtlChar_GetCount(),cost,channel,recovery,health,radius;
 if(!rv_gate()){void *w=Battle_GetWork();if(Port_NetActive()||BattleReplay_IsActive()||!w||BtlSeq_GetState()!=3||!Port_Setting("revive_enabled",1))Port_ReviveReset();return;}
 if(n>16)n=16;cost=Port_Setting("revive_stock_cost",1);if(cost<0)cost=0;if(cost>10)cost=10;cost*=100000;
 channel=Port_Setting("revive_channel_ms",1500);if(channel<250)channel=250;if(channel>10000)channel=10000;channel=(channel*30+999)/1000;
 recovery=Port_Setting("revive_recovery_ms",1000);if(recovery<250)recovery=250;if(recovery>10000)recovery=10000;recovery=(recovery*30+999)/1000;
 health=Port_Setting("revive_health_quarters",8);if(health<1)health=1;if(health>40)health=40;health*=2500;
 radius=Port_Setting("revive_radius",80);if(radius<5)radius=5;if(radius>400)radius=400;
 for(i=0;i<n;i++){
  NativeRevive *r=&sRevive[i];void *c=BtlChar_Get(i),*m=c?BtlMember_GetActive(c):0;int target=-1;float *pos;
  if(!m||rv_read(m,0x40)<=0||(i>=2&&Port_FightConsumed(i-2))){memset(r,0,sizeof(*r));continue;}
  if(r->recovering){int a=BtlAct_GetCurrent(c);if(r->recovery>0)r->recovery--;if(!r->recovery&&a!=216&&a!=225&&a!=230)r->recovering=0;continue;}
  if(!rv_eligible(c,0)){memset(r,0,sizeof(*r));continue;}
  pos=(float*)BtlChar_GetPos(c);if(!pos){memset(r,0,sizeof(*r));continue;}
  for(j=0;j<n;j++)if(j!=i&&Port_Team(i)==Port_Team(j)&&!(j>=2&&Port_FightConsumed(j-2))){
   void *t=BtlChar_Get(j),*tm=t?BtlMember_GetActive(t):0;float *p;float d=0;int k;
   {extern int Port_StoryNoRevive(int);if(Port_StoryNoRevive(j)||rv_ringout(j)||!tm||rv_read(tm,0x40)>0||rv_read(tm,0x44)<=0||!rv_read(tm,8)||!rv_eligible(t,1))continue;}
   p=(float*)BtlChar_GetPos(t);if(!p)continue;for(k=0;k<3;k++){float v=pos[k]-p[k];d+=v*v;}if(!(d>=0&&d<=(float)radius*radius))continue;
   target=j;break;
  }
  if(target<0){memset(r,0,sizeof(*r));continue;}
  if(rv_read(m,0x54)<cost){r->target=target+1;r->ticks=0;r->insufficient=1;continue;}
  r->insufficient=0;
  if(r->target!=target+1||r->hp!=rv_read(m,0x40)){r->target=target+1;r->ticks=0;r->hp=rv_read(m,0x40);}
  if(++r->ticks>=channel){
   void *t=BtlChar_Get(target),*tm=BtlMember_GetActive(t);int hp=rv_read(tm,0x44);if(hp>health)hp=health;

   if(rv_read(tm,0x40)<=0&&rv_read(m,0x54)>=cost){
    *(int*)((unsigned char*)m+0x54)-=cost;*(int*)((unsigned char*)tm+0x40)=hp;
    if(BtlAct_GetCurrent(t)==0xEB)BtlAct_Request(t,0xE1);
    else *(int*)((unsigned char*)t+0x964)=91;
    memset(&sRevive[target],0,sizeof(sRevive[target]));sRevive[target].recovering=1;sRevive[target].recovery=recovery;
    Port_ReviveSpectator(target);fprintf((__acrt_iob_func(2)),"bt3: revive: fighter%d restored fighter%d hp%d cost%d stocks\n",i,target,hp,cost/100000);
   }
   memset(r,0,sizeof(*r));
  }
 }
}

int Port_ReviveCpuHold(int who){
 void*c,*m;float*pos;int j,n=BtlChar_GetCount(),radius,cost;
 if(who<0||who>=n||who>=16||!rv_gate()||Port_TargetHuman(who))return 0;
 c=BtlChar_Get(who);m=c?BtlMember_GetActive(c):0;
 if(!m||rv_read(c,0x1278)!=1||rv_read(m,0x40)<=0||!rv_eligible(c,0)||(who>=2&&Port_FightConsumed(who-2)))return 0;
 cost=Port_Setting("revive_stock_cost",1);if(cost<0)cost=0;if(cost>10)cost=10;
 if(rv_read(m,0x54)<cost*100000)return 0;
 radius=Port_Setting("revive_radius",80);if(radius<5)radius=5;if(radius>400)radius=400;
 pos=(float*)BtlChar_GetPos(c);if(!pos)return 0;
 for(j=0;j<n&&j<16;j++)if(j!=who&&Port_Team(who)==Port_Team(j)&&!(j>=2&&Port_FightConsumed(j-2))){
  void*t=BtlChar_Get(j),*tm=t?BtlMember_GetActive(t):0;float*p,d=0;int k;
  {extern int Port_StoryNoRevive(int);if(Port_StoryNoRevive(j)||rv_ringout(j)||!tm||rv_read(tm,0x40)>0||rv_read(tm,0x44)<=0||!rv_read(tm,8)||!rv_eligible(t,1))continue;}
  p=(float*)BtlChar_GetPos(t);if(!p)continue;for(k=0;k<3;k++){float v=pos[k]-p[k];d+=v*v;}
  if(d>=0&&d<=(float)radius*radius)return 1;
 }return 0;
}

int Port_ReviveGetActive(int team, int *outReviver, float outPos[3]){
 int i;
 for(i=0;i<BtlChar_GetCount()&&i<12;i++){
  if(Port_Team(i)==team&&sRevive[i].target>0&&!sRevive[i].recovering){
   void *c=BtlChar_Get(i);float *p=c?(float*)BtlChar_GetPos(c):0;
   if(p){
    if(outReviver)*outReviver=i;
    if(outPos){outPos[0]=p[0];outPos[1]=p[1];outPos[2]=p[2];}
    return 1;
   }
  }
 }
 return 0;
}
# 2377 "/tmp/bt3-af-1213-gt/port/src/plat_fighters.c" 2
# 1 "port/include/mod_cpu_threat_native.inc" 1




# 1 "port/include/mod_cpu_form_tiers.inc" 1





static void ct_tier(int chara,int *family,int *tier){
    *family=0;*tier=-1;
# 172 "port/include/mod_cpu_form_tiers.inc"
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
# 6 "port/include/mod_cpu_threat_native.inc" 2

extern int Port_ReviveGetActive(int team, int *outReviver, float outPos[3]);
extern int Port_Setting(const char *name, int def);
extern int Port_Team(int i);
extern int Port_IsEnemy(int a, int b);
extern int Port_TargetHuman(int i);
extern int BtlChar_GetCount(void);
extern void *BtlChar_Get(int i);
extern void *BtlChar_GetPos(void *chr);
extern void *BtlMember_GetActive(void *chr);
extern void *BtlMember_GetActiveGauge(void *chr);
extern int BtlChar_IsDead(void *chr);
extern int BtlAct_GetCurrent(void *chr);
extern int BtlAct_IsTechniqueId(int act);
extern float Port_sqrtf(float);
extern int Port_IsBeta25(void);

extern int Port_ActorBergamoStacks(int), Port_ActorGanosGrowth(int);




static int ct_read32(const void *p, int o) {
    return *(const int*)((const unsigned char*)p + o);
}


int Port_CpuThreatTarget(int who, int cur) {
    if (!Port_Setting("cpu_threat_bodyguard", 1)) return -1;
    if (who < 0 || who >= BtlChar_GetCount() || Port_TargetHuman(who)) return -1;

    void *me = BtlChar_Get(who);
    if (!me || BtlChar_IsDead(me)) return -1;
    float *myPos = (float*)BtlChar_GetPos(me);
    if (!myPos) return -1;

    void *myMem = BtlMember_GetActive(me);
    int myCid = myMem ? *(const int*)myMem : 0;
    int myFamily = 0, myTier = 0;
    ct_tier(myCid, &myFamily, &myTier);

    int team = Port_Team(who);
    int reviver = -1;
    float revPos[3] = {0x0p0f, 0x0p0f, 0x0p0f};
    int isReviving = Port_ReviveGetActive(team, &reviver, revPos);


    int isBodyguard = 0;
    if (isReviving && who != reviver) {
        int j, bestHp = -1, bestAlly = -1;
        for (j = 0; j < BtlChar_GetCount() && j < 16; j++) {
            if (j == reviver || Port_Team(j) != team) continue;
            void *ally = BtlChar_Get(j);
            if (!ally || BtlChar_IsDead(ally)) continue;
            void *am = BtlMember_GetActive(ally);
            void *ag = am ? BtlMember_GetActiveGauge(ally) : ((void*)0);
            int hp = ag ? *(const int*)ag : 0;
            if (hp > bestHp) {
                bestHp = hp;
                bestAlly = j;
            }
        }
        if (who == bestAlly) isBodyguard = 1;
    }

    int count = BtlChar_GetCount();
    int k, bestTarget = -1;
    float bestScore = (-0x800000p-23f), curScore = (-0x800000p-23f);

    for (k = 0; k < count; k++) {
        if (!Port_IsEnemy(who, k)) continue;
        void *enemy = BtlChar_Get(k);
        if (!enemy || BtlChar_IsDead(enemy)) continue;

        float *ePos = (float*)BtlChar_GetPos(enemy);
        if (!ePos) continue;

        float dx = ePos[0] - myPos[0];
        float dy = ePos[1] - myPos[1];
        float dz = ePos[2] - myPos[2];
        float dist = Port_sqrtf(dx * dx + dy * dy + dz * dz);
        if (dist < 0x800000p-23f) dist = 0x800000p-23f;


        float score = 0xc80000p-17f / dist;

        void *eMem = BtlMember_GetActive(enemy);
        void *eGauge = eMem ? BtlMember_GetActiveGauge(enemy) : ((void*)0);
        int eKi = eGauge ? ct_read32(eGauge, 12) : 0;
        int eCid = eMem ? *(const int*)eMem : 0;
        int eAct = BtlAct_GetCurrent(enemy);


        if (eKi >= 40000) score += 0xc80000p-18f;


        if (BtlAct_IsTechniqueId(eAct) || eAct >= 300) score += 0xc80000p-17f;


        int eFam = 0, eTier = 0;
        ct_tier(eCid, &eFam, &eTier);
        if (eTier > myTier) score += 0xc80000p-19f * (float)(eTier - myTier);



        if (Port_Setting("cpu_character_ai", 1) && !Port_IsBeta25()) {
            if (eCid == 607 || eCid == 608) {
                int st = Port_ActorBergamoStacks(k);
                if (st < 0) st = 0;
                if (st > 200) st = 200;
                score += 0xa00000p-19f + 0x800000p-25f * (float)st;
            } else if (eCid == 606) {
                int gr = Port_ActorGanosGrowth(k);
                if (gr < 60) score += 0xf00000p-19f;
            }
        }


        if (isReviving) {
            float rdx = ePos[0] - revPos[0];
            float rdy = ePos[1] - revPos[1];
            float rdz = ePos[2] - revPos[2];
            float rdist = Port_sqrtf(rdx * rdx + rdy * rdy + rdz * rdz);
            if (rdist < 0x800000p-23f) rdist = 0x800000p-23f;
            score += 0x960000p-16f / rdist;


            if (isBodyguard) score += 0xc80000p-17f / rdist;
        }

        if (k == cur) curScore = score;
        if (score > bestScore) {
            bestScore = score;
            bestTarget = k;
        }
    }

    if (bestTarget < 0) return -1;
    if (cur < 0 || bestScore > curScore * 0xa00000p-23f) return bestTarget;
    return cur;
}
# 2378 "/tmp/bt3-af-1213-gt/port/src/plat_fighters.c" 2
# 1 "/tmp/bt3-af-1213-gt/port/src/mod_assists_native.inc" 1

extern void BtlAct_Request(void*,int),BtlChar_SetHeldFlag(void*,int);
extern int Port_ClashBusy(void);
extern int gPortClash[2];






extern void *__ptr32 __uptr gBtlSeq;
typedef struct NativeAssist {int target,kind,state,age,hp,action,paid,blocked,forming,slot,placeTicks,poseTicks;float start[3];} NativeAssist;
static NativeAssist sAssist[16];
static unsigned sAssistHeld[16];


static int sAssistPaidCount[16][4];
static unsigned sAssistPaidMask[16][4];
typedef struct AssistRushOutcome{int state,winner,participants,count,damage;unsigned victims;}AssistRushOutcome;
static AssistRushOutcome sRushOutcome[16];
extern void Port_AssistRushVictim(int,int,int);
static void as_credit(int target,int kind){if(target>=0&&target<16&&kind>=1&&kind<=3&&sAssistPaidCount[target][kind]<100)sAssistPaidCount[target][kind]++;}
static void as_credit_for(int target,int kind,int helper){if(target>=0&&target<16&&kind>=1&&kind<=3&&helper>=0&&helper<16&&!(sAssistPaidMask[target][kind]&(1u<<helper))){sAssistPaidMask[target][kind]|=1u<<helper;as_credit(target,kind);}}
static int as_contributions(int target,int kind){return target>=0&&target<16&&kind>=1&&kind<=3?sAssistPaidCount[target][kind]:0;}

static int sBeamPendingWinner, sBeamPendingLoser, sBeamPendingMult;
static int sBeamQueueTarget[16], sBeamQueueMult[16];
static int as_read(const void*p,int o){return *(const int*)((const unsigned char*)p+o);}
static int as_bound(const char*k,int d,int lo,int hi){int v=Port_Setting(k,d);return v<lo?lo:v>hi?hi:v;}
static int as_local(void){void*w=Battle_GetWork();return w&&gBtlSeq!=((void*)0)&&!Port_NetActive()&&!BattleReplay_IsActive()&&BtlSeq_GetState()==3&&BtlChar_GetCount()>2;}
static int as_paused(void){void*w=Battle_GetWork();return !w||(as_read(w,0x19f0)&0x100);}

static int as_ultimate(int a){return a==261||(a>=264&&a<=312&&(a-264)%3==0);}
static int as_kind(int who){void*c=BtlChar_Get(who);int a;if(!c)return 0;a=BtlAct_GetCurrent(c);
 if(Port_ClashBusy()&&(who==gPortClash[0]||who==gPortClash[1])){if(a>=304&&a<=306)return 1;if(a>=250&&a<=252)return 2;}
 if(a>=304&&a<=306)return 0;return as_ultimate(a)?3:0;
}
static const char*as_enabled(int k){return k==1?"beam_assist_enabled":k==2?"rush_assist_enabled":"ultimate_boost_enabled";}
static const char*as_cpu(int k){return k==1?"beam_assist_cpu":k==2?"rush_assist_cpu":"ultimate_boost_cpu";}
static int as_range(int k){return as_bound(k==1?"beam_assist_range":k==2?"rush_assist_range":"ultimate_boost_range",1500,10,10000);}
static int as_max(int k){return as_bound(k==1?"beam_assist_max_helpers":k==2?"rush_assist_max_helpers":"ultimate_boost_max_helpers",4,1,10);}
static int as_consumed(int i){return i>=2&&Port_FightConsumed(i-2);}
static int as_alive(int i){void*c=BtlChar_Get(i),*m=c?BtlMember_GetActive(c):0;return m&&as_read(m,8)&&as_read(m,0x40)>0&&!as_consumed(i);}
static int as_near(int a,int b,int range){float*x=(float*)BtlChar_GetPos(BtlChar_Get(a)),*y=(float*)BtlChar_GetPos(BtlChar_Get(b)),d=0;int k;if(!x||!y)return 0;for(k=0;k<3;k++){float v=x[k]-y[k];d+=v*v;}return d>=0&&d<=(float)range*range;}
static int as_free(int i){static const int q[]={0x94c,0x954,0x958,0x95c,0x960};void*c=BtlChar_Get(i);int a,k;
 if(!as_alive(i)||BtlChar_IsFrozen(c)||ChrCam_IsCutActive(c)||Port_ReviveProtected(i))return 0;a=BtlAct_GetCurrent(c);if(!((a>=11&&a<=26)||a==67))return 0;
 for(k=0;k<5;k++)if(as_read(c,q[k])!=-1)return 0;
 return !as_read(c,0xd98)&&!as_read(c,0xdac)&&!as_read(c,0xdb8)&&!as_read(c,0xfe0);
}
static int as_cost(int i,int k){void*m=BtlMember_GetActive(BtlChar_Get(i));int max,p;
 if(k==3)return 100000;max=as_read(m,0x50);if(max<0)max=0;p=as_bound(k==1?"beam_assist_ki_cost_percent":"rush_assist_ki_cost_percent",10,0,100);
 return (int)(((long long)max*p+99)/100);
}
static int as_canpay(int i,int k){void*m=BtlMember_GetActive(BtlChar_Get(i));return as_read(m,k==3?0x54:0x4c)>=as_cost(i,k);}
static int as_count(int target,int kind,int pending){int j,n=0;for(j=0;j<16;j++)if(sAssist[j].target==target+1&&sAssist[j].kind==kind&&sAssist[j].state>=(pending?1:2))n++;return n;}
extern int Port_StoryAssistBlocked(void);
static int as_find(int who){int j,n=BtlChar_GetCount();if(!as_local()||as_paused()||Port_StoryAssistBlocked()||who<0||who>=n||who>=16||!as_free(who))return -1;
 for(j=0;j<n&&j<16;j++)if(j!=who&&Port_Team(j)==Port_Team(who)&&as_alive(j)){
  int k=as_kind(j);if(k&&Port_Setting(as_enabled(k),1)&&as_count(j,k,1)<as_max(k)&&!(sAssistPaidMask[j][k]&(1u<<who))&&as_near(who,j,as_range(k))&&as_canpay(who,k))return j;
 }return -1;
}
static void as_release(int i){NativeAssist*s=&sAssist[i];void*c=BtlChar_Get(i);

 if(c&&s->state&&(BtlAct_GetCurrent(c)==7||BtlAct_GetCurrent(c)==15))BtlAct_Request(c,11);{int blocked=s->blocked||sAssistHeld[i];memset(s,0,sizeof(*s));s->blocked=blocked;}
}
void Port_AssistReset(void){memset(sRushOutcome,0,sizeof(sRushOutcome));memset(sAssistPaidCount,0,sizeof(sAssistPaidCount));memset(sAssistPaidMask,0,sizeof(sAssistPaidMask));memset(sAssist,0,sizeof(sAssist));memset(sAssistHeld,0,sizeof(sAssistHeld));memset(sBeamQueueTarget,0,sizeof(sBeamQueueTarget));memset(sBeamQueueMult,0,sizeof(sBeamQueueMult));sBeamPendingWinner=sBeamPendingLoser=sBeamPendingMult=0;}
extern int Port_AssistSafePoint(int,float*),Port_AssistCommitPosition(int,const float*,float),Port_CamTarget(int);
extern int Port_AssistPathBlocked(const float*,const float*);
extern float BtlCharApi_GetRadius(int);
/* Inspired by Nigh061tmare R193 combo_moves.h. Only placement in a native
   ultimate assist. Do not enqueue a move, change the caster, pay or award here. */
static int mn_role(int id){
 switch(id){
 case 0:case 1:case 2:case 3:case 4:case 5:case 6:case 20:
 case 408:case 397:case 330:case 418:case 419:case 420:case 421:case 332:
 case 344:case 363:case 364:case 422:case 377:case 401:return 1;
 case 13:case 14:case 15:case 16:case 17:case 18:case 19:case 21:return 2;
 case 46:case 47:return 3;
 case 12:case 29:case 31:case 32:case 33:case 34:case 35:case 36:
 case 423:case 346:case 424:case 348:case 349:case 366:case 425:return 4;
 case 39:case 40:case 41:case 42:case 43:
 case 445:case 446:case 549:case 556:case 550:return 5;
 case 86:case 87:case 88:case 89:case 90:return id-80;
 default:return 0;
 }
}
/* mask includes the leader. Reject duplicate roles and unrelated helpers.
   The two sons must never share an offset when their father leads. */
static int mn_layout(unsigned mask,int lead,int role,float gap,float *depth,float *side){
 if(!role||!lead||role==lead||!(mask&(1u<<lead))||!(mask&(1u<<role)))return 0;
 if(mask==14){
  int left=lead==1?2:1;
  *depth=role==3?2:0;
  *side=(role==left?-1:1)*(gap>8?gap:8);
  return 1;
 }
 if(mask==6){
  *depth=1;*side=(role==1?1:-1)*(gap>5?gap:5);
  return 2;
 }
 if(mask==48){
  *depth=0;*side=(role==4?1:-1)*(gap>7?gap:7);
  return 3;
 }
 if(!(mask&~1984u)){
  /* Two wings on each side of the captain. Keep the whole squad on the
     caster side of the arena, including when another member takes point. */
  int rank=0,count=0;
  for(int r=6;r<=10;r++)if(r!=lead&&(mask&(1u<<r))){count++;if(r<role)rank++;}
  if(count<2)return 0;
  float step=gap>8?gap:8;
  *depth=rank<2?step:2*step;
  *side=(rank&1?-1:1)*(rank<2?step:2*step);
  return 4;
 }
 return 0;
}
#ifndef MN_LAYOUT_ONLY
static int mn_place(int who,int target,float gap,float *depth,float *side){
 int n=BtlChar_GetCount(),role=0,lead=0;
 unsigned mask=0;
 for(int j=0;j<n&&j<16;j++){
  NativeAssist *s=&sAssist[j];
  if(j!=target&&(!s->state||s->target!=target+1||s->kind!=3))continue;
  if(!as_alive(j)||Port_Team(j)!=Port_Team(target))return 0;
  void *m=BtlMember_GetActive(BtlChar_Get(j));
  int id=as_read(m,0),co=as_read(m,4),r=mn_role(id);
  if(!r||(mask&(1u<<r))||((id==13||id==39||id==17||id==18||id==19)&&co==4))return 0;
  mask|=1u<<r;
  if(j==who)role=r;
  if(j==target)lead=r;
 }
 return mn_layout(mask,lead,role,gap,depth,side);
}
#endif

static int as_place(int who){
 NativeAssist*s=&sAssist[who];int target=s->target-1,enemy,j,row=s->slot/2;float*leader,*opp,point[4],dx,dz,len,ux,uz,behind,side,progress,ease,ownRadius,casterRadius;
 if(!s->forming&&!(s->kind==2&&s->state))return 1;if(target<0||target>=BtlChar_GetCount())return 0;
 leader=(float*)BtlChar_GetPos(BtlChar_Get(target));if(!leader)return 0;
 enemy=(s->kind==1||s->kind==2)?(target==gPortClash[0]?gPortClash[1]:gPortClash[0]):Port_CamTarget(target);
 opp=enemy>=0&&enemy<BtlChar_GetCount()?(float*)BtlChar_GetPos(BtlChar_Get(enemy)):0;
 dx=opp?opp[0]-leader[0]:0;dz=opp?opp[2]-leader[2]:1;len=Port_sqrtf(dx*dx+dz*dz);
 if(!(len>=0&&len<1000000))return 0;if(len<0xa3d70ap-30f){ux=0;uz=1;}else{ux=dx/len;uz=dz/len;}
 ownRadius=BtlCharApi_GetRadius(as_read(BtlChar_Get(who),12));casterRadius=BtlCharApi_GetRadius(as_read(BtlChar_Get(target),12));
 if(!(ownRadius>0&&ownRadius<1000&&casterRadius>0&&casterRadius<1000))return 0;


 if(s->kind==2){



  behind=-fminf(len*0x800000p-25f,(ownRadius+casterRadius)*0x800000p-24f);
  side=ownRadius+casterRadius+1+row*(2*ownRadius+1);
  if(target==gPortClash[1])side=-side;
 }
 else {behind=4+row*6;side=7+row*7;if(behind<ownRadius+casterRadius+2)behind=ownRadius+casterRadius+2;if(side<ownRadius+2)side=ownRadius+2;}
 if(s->slot&1)side=-side;
 if(s->kind==3&&s->forming)mn_place(who,target,ownRadius+casterRadius+2,&behind,&side);
 point[0]=leader[0]-ux*behind+uz*side;point[1]=leader[1];point[2]=leader[2]-uz*behind-ux*side;point[3]=1;
 if(!Port_AssistSafePoint(who,point))return 0;

 if(s->placeTicks<15&&Port_AssistPathBlocked(s->start,point))s->placeTicks=15;
 progress=s->placeTicks>=15?1:(s->placeTicks+1)/0xf00000p-20f;ease=progress*progress*(3-2*progress);
 if(s->placeTicks<15)for(j=0;j<3;j++)point[j]=s->start[j]+(point[j]-s->start[j])*ease;

 if(!Port_AssistSafePoint(who,point)||!Port_AssistCommitPosition(who,point,leader[5]))return 0;
 if(s->placeTicks<15)s->placeTicks++;return 1;
}
static void as_begin(int i,int target){NativeAssist*s=&sAssist[i];void*c=BtlChar_Get(i);float*p=(float*)BtlChar_GetPos(c);unsigned used=0;int j;
 memset(s,0,sizeof(*s));s->target=target+1;s->kind=as_kind(target);s->state=1;s->hp=as_read(BtlMember_GetActive(c),0x40);s->action=BtlAct_GetCurrent(BtlChar_Get(target));
 s->forming=Port_Setting("assist_formation_enabled",1)!=0;
 for(j=0;j<16;j++)if(j!=i&&sAssist[j].state&&sAssist[j].target==target+1)used|=1u<<sAssist[j].slot;
 while(s->slot<11&&(used&(1u<<s->slot)))s->slot++;
 if(p)for(j=0;j<3;j++)s->start[j]=p[j];
 BtlChar_SetHeldFlag(c,0xAF);BtlChar_SetHeldFlag(c,0xB0);BtlAct_Request(c,(s->kind==2||s->forming)?15:7);
}


unsigned Port_AssistInput(int who,unsigned raw,unsigned r3){int press;if(who<0||who>=16)return raw;
 if(!as_local()||as_paused()){sAssistHeld[who]=raw&r3;return raw;}
 press=(raw&r3)&&!sAssistHeld[who];sAssistHeld[who]=raw&r3;
 if(sAssist[who].blocked){if(!(raw&r3))sAssist[who].blocked=0;return raw&~r3;}
 if(sAssist[who].state){sAssist[who].blocked=1;return 0;}
 if(press&&!(raw&0xFF00u)&&Port_TargetHuman(who)){int t=as_find(who);if(t>=0){as_begin(who,t);sAssist[who].blocked=1;return raw&~r3;}else {extern int Port_StoryActive(void);if(Port_StoryActive())fprintf((__acrt_iob_func(2)),"bt3: story assist unavailable: actor%d action%d free%d (check nearby active clash, Ki, helper limit)\n",who,BtlAct_GetCurrent(BtlChar_Get(who)),as_free(who));}}
 return raw;
}
void Port_AssistTick(void){int i,n=BtlChar_GetCount();if(!as_local()||Port_StoryAssistBlocked()){for(i=0;i<n&&i<16;i++)as_release(i);Port_AssistReset();return;}if(as_paused())return;if(n>16)n=16;
 for(i=0;i<n;i++)if(!as_kind(i)){memset(sAssistPaidCount[i],0,sizeof(sAssistPaidCount[i]));memset(sAssistPaidMask[i],0,sizeof(sAssistPaidMask[i]));}
 for(i=0;i<n;i++){
  NativeAssist*s=&sAssist[i];void*c=BtlChar_Get(i),*m;int t,k,a,want;
  if(!s->state){if(!Port_TargetHuman(i)){t=as_find(i);if(t>=0&&Port_Setting(as_cpu(as_kind(t)),1))as_begin(i,t);}continue;}
  t=s->target-1;k=s->kind;a=BtlAct_GetCurrent(c);m=BtlMember_GetActive(c);


  want=7;
  if(t<0||t>=n||!as_alive(i)||!as_alive(t)||as_kind(t)!=k||!Port_Setting(as_enabled(k),1)||Port_Team(i)!=Port_Team(t)||!as_near(i,t,as_range(k))||as_read(m,0x40)<s->hp||as_read(c,0xd98)||as_read(c,0xdac)||as_read(c,0xdb8)||as_read(c,0xfe0)){as_release(i);continue;}
  if(s->forming&&(BtlChar_IsFrozen(c)||ChrCam_IsCutActive(c))){as_release(i);continue;}
  if(s->state==1){
   if(s->forming){
    if(!((a>=11&&a<=26)||a==67||a==7)||!as_place(i)){as_release(i);continue;}
    BtlChar_SetHeldFlag(c,0xAF);BtlChar_SetHeldFlag(c,0xB0);
    if(s->placeTicks<15)continue;
    if(a!=want){BtlAct_Request(c,want);if(++s->age>6)as_release(i);continue;}
   }
   if(a!=want){BtlAct_Request(c,want);if(++s->age>6||!((a>=11&&a<=26)||a==67))as_release(i);continue;}
   if(!as_canpay(i,k)){as_release(i);continue;}
   *(int*)((unsigned char*)m+(k==3?0x54:0x4c))-=as_cost(i,k);s->paid=1;s->state=2;as_credit_for(t,k,i);
   if(k==3&&s->forming){float d=0,z=0;int move=mn_place(i,t,0,&d,&z);
    if(move)fprintf((__acrt_iob_func(2)),"bt3: mn-team %d helper%d caster%d\n",move,i,t);
   }
   fprintf((__acrt_iob_func(2)),"bt3: assist confirmed: helper%d caster%d kind%d cost%d %s\n",i,t,k,as_cost(i,k),k==3?"stocks":"Ki");
  }else if(a!=want||(s->forming&&!as_place(i))){as_release(i);continue;}


  if(s->poseTicks<1000000)s->poseTicks++;
  BtlChar_SetHeldFlag(c,0xAF);BtlChar_SetHeldFlag(c,0xB0);
  if(k==1||k==2){int*counter=(int*)((unsigned char*)BtlChar_Get(t)+(k==1?0xE4C:0xE50));if(*counter>=0&&*counter<=2147483643)*counter+=4;}
 }
}
int Port_AssistScore(int who,int count,int beam){int k=beam?1:2,n,percent;long long v;
 if(!as_local()||who<0||who>=16||as_kind(who)!=k||count<=0)return count;n=as_contributions(who,k);if(!n)return count;
 percent=as_bound(beam?"beam_assist_multiplier_percent":"rush_assist_multiplier_percent",300,100,1000);
 {long long mult=100+(long long)n*(percent-100);if(beam&&mult>300)mult=300;v=(long long)count*mult/100;}return v>2147483647?2147483647:(int)v;
}


static int as_damage_multiplier(int who,int kind){
 int n=as_contributions(who,kind),mode=as_bound(kind==1?"beam_assist_damage_mode":"ultimate_boost_damage_mode",0,0,2),bonus,cap;long long p;
 if(!n)return 100;
 if(mode==1){p=100LL*(1+n);return p>1000?1000:(int)p;}
 if(mode==2)return as_bound(kind==1?"beam_assist_damage_fixed_percent":"ultimate_boost_fixed_percent",200,100,1000);
 bonus=kind==1?as_bound("beam_assist_damage_bonus_percent",as_bound("beam_assist_multiplier_percent",300,100,1000)-100,0,900):as_bound("ultimate_boost_percent",50,0,500);
 cap=as_bound(kind==1?"beam_assist_damage_cap_percent":"ultimate_boost_total_cap",300,100,1000);
 p=100+(long long)n*bonus;return p>cap?cap:(int)p;
}
int Port_AssistDamage(int who,int slot,int damage){long long v;
 if(slot!=4||damage<=0||who<0||who>=16||!as_local()||as_kind(who)!=3)return damage;
 v=(long long)damage*as_damage_multiplier(who,3)/100;return v>2147483647?2147483647:(int)v;
}
void Port_AssistHud(int who,int*kind,int*state,int*helpers){int t;*kind=*state=*helpers=0;if(who<0||who>=16||!as_local())return;
 if(sAssist[who].state){*kind=sAssist[who].kind;*state=sAssist[who].state+1;return;}
 *kind=as_kind(who);if(*kind){*helpers=as_contributions(who,*kind);return;}
 if(Port_TargetHuman(who)&&(t=as_find(who))>=0){*kind=as_kind(t);*state=1;}
}

int Port_AssistHolding(int who){return who>=0&&who<16&&as_local()&&sAssist[who].state;}

static int as_beam_multiplier(int winner){return as_damage_multiplier(winner,1);}
static int as_beam_scale(int damage,int mult){if(mult==100)return damage;long long v=(long long)damage*mult/100;return v>2147483647?2147483647:(int)v;}
void Port_AssistClashThrow(int winner,int loser){sBeamPendingWinner=winner;sBeamPendingLoser=loser;sBeamPendingMult=as_beam_multiplier(winner);}
void Port_AssistRushSetup(int who,int cls,int fromAnim){
 if(who<0||who>=16)return;

 if(fromAnim){if(BtlAct_GetCurrent(BtlChar_Get(who))==cls+0x128&&sBeamQueueMult[who])return;sBeamQueueTarget[who]=0;sBeamQueueMult[who]=0;return;}
 sBeamQueueTarget[who]=0;sBeamQueueMult[who]=0;

 if(sBeamPendingMult&&who==sBeamPendingWinner&&BtlAct_GetCurrent(BtlChar_Get(who))==cls+0x12B){
  sBeamQueueTarget[who]=sBeamPendingLoser;sBeamQueueMult[who]=sBeamPendingMult;sBeamPendingMult=0;
 }
}
int Port_AssistBeamQueuedDamage(int who,int target,int damage){int mult,a;
 if(damage<=0||who<0||who>=16||target<0||target>=BtlChar_GetCount()||!as_local())return damage;mult=sBeamQueueMult[who];
 a=BtlAct_GetCurrent(BtlChar_Get(target));if(!mult||target!=sBeamQueueTarget[who]||a<313||a>315)return damage;
 return as_beam_scale(damage,mult);
}
void Port_AssistQueueDone(int who){if(who>=0&&who<16){sBeamQueueTarget[who]=0;sBeamQueueMult[who]=0;}}
int Port_AssistBeamClashDamage(int winner,int damage){
 if(!as_local()||damage<=0||winner<0||winner>=16)return damage;
 return as_beam_scale(damage,as_beam_multiplier(winner));
}

int Port_AssistClashDamage(int damage){return Port_AssistBeamClashDamage(gPortClash[0],damage);}

int Port_AssistRushLocal(void){return Battle_GetWork()&&gBtlSeq!=((void*)0)&&!Port_NetActive()&&!BattleReplay_IsActive()&&BtlSeq_GetState()==3&&BtlChar_GetCount()>=2;}
void Port_AssistRushOutcome(int winner,int loser){int i;AssistRushOutcome*r;
 if(!Port_AssistRushLocal()||winner<0||winner>=16||loser<0||loser>=16||winner==loser)return;
 r=&sRushOutcome[loser];r->state=1;r->winner=winner;r->participants=1+as_contributions(winner,2);r->count=as_read(BtlChar_Get(winner),0xE50);r->victims=0;
 for(i=0;i<BtlChar_GetCount()&&i<16;i++)if(i!=loser&&i!=winner&&(sAssistPaidMask[loser][2]&(1u<<i))&&Port_Team(i)==Port_Team(loser))r->victims|=1u<<i;
}


int Port_AssistRushFinish(int loser,int count,int unit){AssistRushOutcome*r;long long value;int damage,i;
 if(!Port_AssistRushLocal()||loser<0||loser>=16)return 0;r=&sRushOutcome[loser];
 if(r->state>=2)return 0;
 if(r->state==1)count=r->count;
 value=(long long)(count>0?count:0)*(unit==600?600:60)*(r->state==1?r->participants:1);damage=value>10000?10000:(int)value;
 if(r->state!=1)return damage;r->state=2;
 r->damage=damage;
 fprintf((__acrt_iob_func(2)),"bt3: rush finisher: winner%d loser%d participants%d damage%d maximum10000 per fighter\n",r->winner,loser,r->participants,damage);
 return damage;
}



void Port_AssistRushLaunch(int loser){AssistRushOutcome*r;int i;
 if(!Port_AssistRushLocal()||loser<0||loser>=16)return;r=&sRushOutcome[loser];if(r->state!=2)return;r->state=3;
 for(i=0;i<BtlChar_GetCount()&&i<16;i++)if(r->victims&(1u<<i)){
  int a=BtlAct_GetCurrent(BtlChar_Get(i));
  if(!as_alive(i)||Port_ReviveProtected(i)||(a>=0xEC&&a<=0xF8)||(a>=0xFD&&a<=0x13B))continue;
  if(sAssist[i].state&&sAssist[i].target==loser+1)as_release(i);
  Port_AssistRushVictim(i,r->winner,r->damage);
 }
}


int Port_AssistView(int who){NativeAssist*s;if(who<0||who>=16||who>=BtlChar_GetCount()||!as_local()||!Port_Setting("assist_follow_camera",1)||!Port_TargetHuman(who))return -1;
 s=&sAssist[who];if(s->state!=2||s->target<=0||s->target>BtlChar_GetCount()||!as_alive(who)||!as_alive(s->target-1)||as_kind(s->target-1)!=s->kind||BtlAct_GetCurrent(BtlChar_Get(who))!=7)return -1;
 return s->target-1;
}


int Port_AssistVisual(int objectId,int*ticks){int i,n=BtlChar_GetCount();
 if(!as_local())return 0;
 for(i=0;i<n&&i<16;i++){NativeAssist*s=&sAssist[i];void*c;
  if(s->state!=2||!s->paid)continue;c=BtlChar_Get(i);
  if(c&&as_read(c,12)==objectId&&BtlAct_GetCurrent(c)==7&&as_alive(i)){
   *ticks=s->poseTicks;return s->kind;
  }
 }return 0;
}


int Port_AssistRushMotion(int objectId){int i,n=BtlChar_GetCount();
 if(!as_local())return 371;
 for(i=0;i<n&&i<16;i++)if(sAssist[i].state==2&&sAssist[i].kind==2&&sAssist[i].paid){
  void*c=BtlChar_Get(i);if(c&&as_read(c,12)==objectId)return sAssist[i].target-1==gPortClash[0]?371:372;
 }return 371;
}


int Port_AssistQteLeader(int objectId){int i,n=BtlChar_GetCount();
 if(!as_local()||!Port_ClashBusy())return -1;
 for(i=0;i<n&&i<16;i++){NativeAssist*s=&sAssist[i];void*c;int t,a;
  if(s->state!=2||s->kind!=2||!s->paid)continue;
  t=s->target-1;if(t<0||t>=n||!as_alive(i)||!as_alive(t))continue;
  c=BtlChar_Get(i);if(!c||as_read(c,12)!=objectId||BtlAct_GetCurrent(c)!=7)continue;
  if(t!=gPortClash[0]&&t!=gPortClash[1])continue;
  a=BtlAct_GetCurrent(BtlChar_Get(t));if(a==0xFB||a==0xFC)return t;
 }return -1;
}
# 2379 "/tmp/bt3-af-1213-gt/port/src/plat_fighters.c" 2
# 1 "/tmp/bt3-af-1213-gt/port/src/mod_training_health_native.inc" 1

extern int Battle_GetMode(void),Port_ModesFight(void);
static int sPracticeHp[12],sPracticeDelay[12],sPracticeCid[12];
static int th_scope(void){int m=Battle_GetMode();return !Port_NetActive()&&!BattleReplay_IsActive()&&(m==5||m==6||Port_ModesFight()==3);}
void Port_TrainingHealthReset(void){memset(sPracticeHp,0,sizeof(sPracticeHp));memset(sPracticeDelay,0,sizeof(sPracticeDelay));memset(sPracticeCid,0,sizeof(sPracticeCid));}
int Port_TrainingNoKO(int who){return who>=0&&who<BtlChar_GetCount()&&th_scope()&&Port_Setting("training_refill_health",1)&&as_alive(who);}
void Port_TrainingHealthTick(void){int i,n=BtlChar_GetCount(),delay;if(!th_scope()){Port_TrainingHealthReset();return;}if(as_paused()||BtlSeq_GetState()!=3)return;if(n>12)n=12;
 delay=as_bound("training_health_delay_ms",2000,0,30000);delay=(delay*30+999)/1000;
 for(i=0;i<n;i++){void*c=BtlChar_Get(i),*m=c?BtlMember_GetActive(c):0;int hp,cid;if(!m||!as_alive(i)){sPracticeHp[i]=sPracticeDelay[i]=0;continue;}
  hp=as_read(m,0x40);cid=as_read(m,0)+1;
  if(Port_Setting("training_refill_health",1)){
   if(sPracticeCid[i]!=cid||!sPracticeHp[i]||hp<sPracticeHp[i])sPracticeDelay[i]=delay;
   if(sPracticeDelay[i]>0)sPracticeDelay[i]--;else if(as_read(m,0x44)>hp)*(int*)((unsigned char*)m+0x40)=as_read(m,0x44);
  }else sPracticeDelay[i]=0;
  sPracticeHp[i]=as_read(m,0x40);sPracticeCid[i]=cid;
  if(Port_Setting("training_refill_ki",0)&&!(as_read(c,0x1278)==1&&Port_Setting("training_cpu_behavior",1)==4))*(int*)((unsigned char*)m+0x4c)=as_read(m,0x50);
  if(Port_Setting("training_refill_stocks",0))*(int*)((unsigned char*)m+0x54)=as_read(m,0x58);
 }
}
# 2380 "/tmp/bt3-af-1213-gt/port/src/plat_fighters.c" 2



static int b25_vegeta_ultra_ego(int chara) {
    static signed char known[300];
    const char *n;
    char low[96];
    int i;

    if (chara < 0 || chara >= 300) {
        return 0;
    }
    if (chara == 72 || chara == 233 || chara == 234) {
        return 1;
    }
    if (known[chara] == 0) {
        n = Port_CharaName(chara);
        for (i = 0; n != ((void*)0) && n[i] != '\0' && i < 95; i++) {
            low[i] = (char)((n[i] >= 'A' && n[i] <= 'Z') ? n[i] + 32 : n[i]);
        }
        low[i] = '\0';
        known[chara] = (strstr(low, "vegeta") && !strstr(low, "vegetto") && !strstr(low, "vegito") &&
                        strstr(low, "ego")) ? 1 : -1;
        if (known[chara] > 0) {
            fprintf((__acrt_iob_func(2)), "bt3: beta25: %d (%s) is Vegeta Ultra Ego: not reached by transforming\n", chara, n);
        }
    }
    return known[chara] > 0;
}

int Port_IsFormAllowed(int currentChara, int costume, int targetChara) {
    extern int Port_Setting(const char *key, int def);
    extern int Port_IsBeta25(void);
    extern int Port_IsFormExhausted(int targetChara);
    if (Port_IsFormExhausted(targetChara)) {
        return 0;
    }
    if ((currentChara == 79 || currentChara == 121) && (costume == 0 || costume == 1) && targetChara == 196) {
        return 0;
    }
    if (currentChara == 123 && costume == 0 && targetChara == 124) {
        return 0;
    }
    if (currentChara == 267 || (currentChara >= 291 && currentChara <= 294) || currentChara == 60) {
        return 0;
    }
    if (currentChara == 444 && costume == 1 && (targetChara == 406 || targetChara == 407 || targetChara == 241 || targetChara == 242)) {
        return 0;
    }
    if (currentChara == 73 && costume == 1 && (targetChara == 314 || targetChara == 315 || targetChara == 199 || targetChara == 329)) {
        return 0;
    }
    if ((currentChara >= 506 && currentChara <= 508) && costume != 4 && targetChara == 509) {
        return 0;
    }
    if (currentChara >= 529 && currentChara <= 531 && costume == 0 && (targetChara == 531 || targetChara == 532)) {
        return 0;
    }
    if (currentChara >= 529 && currentChara <= 531 && costume == 1 && targetChara == 532) {
        return 0;
    }
    if (currentChara >= 535 && currentChara <= 538 && costume == 0 && targetChara == 539) {
        return 0;
    }
    if (currentChara == 112 && costume != 3 && targetChara == 555) {
        return 0;
    }
    if (currentChara == 112 && costume == 3 && targetChara != 555) {
        return 0;
    }
    if ((currentChara == 445 || currentChara == 446 || currentChara == 549 || currentChara == 556) && costume >= 4 && targetChara == 550) {
        return 0;
    }
    if ((currentChara == 445 || currentChara == 446) && (targetChara == 354 || targetChara == 358)) {
        return 0;
    }

    if (currentChara == 489 && targetChara == 557 && costume < 5) return 0;
    if (currentChara == 490 && targetChara == 558 && costume < 4) return 0;
    if (currentChara == 491 && targetChara == 559 && costume < 5) return 0;
    if ((currentChara >= 3 && currentChara <= 6) && targetChara == 560 && costume != 5) return 0;
    if ((currentChara == 159 || currentChara == 160 || currentChara == 163 || currentChara == 281) && targetChara == 561 && costume < 4) return 0;
    if ((currentChara == 482 || currentChara == 483) && targetChara == 562 && costume < 5) return 0;
    if ((currentChara == 484 || currentChara == 485) && targetChara == 563 && costume < 5) return 0;
    if ((currentChara == 17 || currentChara == 18 || currentChara == 19) && targetChara == 564 && costume != 3 && costume != 4) return 0;
    if (currentChara == 17 && targetChara == 21 && costume == 3) return 0;


    if ((currentChara == 17 || currentChara == 18 || currentChara == 19 || currentChara == 564) && targetChara == 613 && costume != 4) return 0;
    if ((currentChara == 17 || currentChara == 18 || currentChara == 19) && costume == 4 && targetChara == 21) return 0;
    if (targetChara == 615 || currentChara == 615) return 0;
    if ((currentChara == 66 || currentChara == 191) && targetChara == 67) return 0;
    if ((currentChara == 260 || currentChara == 287) && targetChara == 289 && costume == 1) return 0;
    if (currentChara == 407 && targetChara == 609 && costume != 1) return 0;
    if (currentChara == 306 && targetChara == 614 && costume != 1) return 0;
    if (currentChara >= 620 && currentChara <= 622 && targetChara == 623 && costume != 1) return 0;
    if (((currentChara == 323 && targetChara == 326) || (currentChara == 324 && targetChara == 327)) && costume != 1) return 0;
    if ((currentChara == 118 || currentChara == 173) && targetChara == 119 && costume >= 4) return 0;
    if ((currentChara == 46 || currentChara == 47) && targetChara == 565 && costume != 2) return 0;
    if ((currentChara == 44 || currentChara == 45) && targetChara == 566 && costume != 3) return 0;
    if ((currentChara == 48 || currentChara == 49 || currentChara == 50) && targetChara == 567 && costume != 0 && costume != 2) return 0;
    if (currentChara == 77) {
        if (costume < 2) return 0;
        if (costume <= 3 && targetChara == 568) return 0;
        if (costume >= 4 && targetChara == 188) return 0;
    }
    if (currentChara == 80) {
        if (costume <= 2) return 0;
        if (costume <= 4 && targetChara == 569) return 0;
        if (costume >= 5 && targetChara == 175) return 0;
    }
    if (currentChara == 121 && targetChara == 570 && costume != 4) return 0;
    if (currentChara == 571 && targetChara == 572 && costume < 2) return 0;
    if ((currentChara == 131 || currentChara == 132 || currentChara == 133) && (targetChara == 573 || targetChara == 574) && costume < 3) return 0;
    if ((currentChara == 131 || currentChara == 132 || currentChara == 133 || currentChara == 573 || currentChara == 574) && targetChara == 575 && costume != 4) return 0;
    if (currentChara == 25 && targetChara == 581 && costume != 3) return 0;
    if (currentChara == 27 && targetChara == 582 && costume != 3) return 0;
    if (currentChara == 26 && targetChara == 583 && costume != 2) return 0;
    if (currentChara == 28 && targetChara == 584 && costume != 3) return 0;
    if (currentChara == 71) {
        if (costume == 4 && targetChara != 585) return 0;
        if (costume != 4 && targetChara == 585) return 0;
    }
    if (currentChara == 586 && targetChara == 587 && costume != 1) return 0;
    if (currentChara == 128 && targetChara == 588 && costume != 2) return 0;
    if (currentChara == 128 && costume == 2 && targetChara != 588) return 0;
    if ((currentChara == 418 || currentChara == 419 || currentChara == 420 || currentChara == 421 ||
         currentChara == 332 || currentChara == 344 || currentChara == 363 || currentChara == 364)) {
        if ((costume == 1 || costume == 2 || costume == 6 || costume == 7) && targetChara == 363) return 0;
        if (costume < 6 && targetChara == 364) return 0;
        if ((costume < 5 || costume == 7) && (targetChara == 422 || targetChara == 377 || targetChara == 401)) return 0;
    }
    if ((currentChara == 423 || currentChara == 346 || currentChara == 424 || currentChara == 348 ||
         currentChara == 349 || currentChara == 366)) {
        if (targetChara == 365 || targetChara == 347) return 0;
        if ((costume == 1 || costume == 2) && targetChara == 366) return 0;
        if (costume != 6 && targetChara == 425) return 0;
    }
    if (currentChara == 360 && (costume == 0 || costume == 2) && targetChara == 417) return 0;
    if (currentChara == 359 && costume >= 2 && (targetChara == 360 || targetChara == 417)) return 0;
    if ((currentChara == 426 || currentChara == 355 || currentChara == 357) && costume >= 4 &&
        (targetChara == 360 || targetChara == 417)) return 0;
    if ((currentChara == 122 || currentChara == 240 || currentChara == 236) && costume == 2 && targetChara == 38) return 0;
    if (currentChara == 389 && costume >= 1) return 0;
    if (currentChara == 390 && costume >= 1 && targetChara == 391) return 0;
    if ((currentChara >= 31 && currentChara <= 33) && targetChara == 589 && costume != 2) return 0;
    if (currentChara == 75) {
        if (costume == 0) return 0;
        if (costume == 1 && targetChara != 174) return 0;
        if (costume == 2 && targetChara != 590) return 0;
    }
    if (currentChara == 190) {
        if (costume == 0) return 0;
        if (costume == 1 && targetChara != 328) return 0;
        if (costume == 2 && targetChara != 591) return 0;
    }
    if (Port_IsBeta25()) {


        extern int Port_Beta25HasCostume(int chara, int costume);
        if (currentChara >= 112 && currentChara <= 117) {
            return 0;
        }

        if (targetChara == 72 || targetChara == 233 || targetChara == 234) {
            return 0;
        }

        if (currentChara >= 17 && currentChara <= 21) {
            if (targetChara == 246 || (targetChara > 21 && targetChara != 255)) {
                return 0;
            }
        }

        if (targetChara == 246 && currentChara != 246) {
            return 0;
        }

        if (currentChara == 201) {
            if (targetChara != 201 && targetChara != 184 && targetChara != 183 && targetChara != 63 && targetChara != 181 && targetChara != 60) {
                return 0;
            }
        }
        {

            extern int Port_Beta25Tier(int chara, int *family, int *tier);
            int ef = 0, et = -1, tf = 0, tt = -1;
            if (Port_Beta25Tier(201, &ef, &et) && Port_Beta25Tier(targetChara, &tf, &tt) && tf == ef && tt > et) {
                return 0;
            }
        }
        if (targetChara != currentChara && b25_vegeta_ultra_ego(targetChara)) {
            return 0;
        }
        if (((currentChara == 51 || currentChara == 52) && (targetChara == 53 || targetChara == 54)) ||
            ((currentChara == 53 || currentChara == 54) && (targetChara == 51 || targetChara == 52))) {
            return 0;
        }
        if (Port_Setting("goku_vegeta_form_limits", 0) && costume == 0) {
            if (currentChara == 51 || currentChara == 52 || currentChara == 166 || currentChara == 149) {
                if (targetChara != 51 && targetChara != 52 && targetChara != 166 && targetChara != 149) {
                    return 0;
                }
            }
            if (currentChara == 53 || currentChara == 110 || currentChara == 59 || currentChara == 58 || currentChara == 249 || currentChara == 172) {
                if (targetChara != 110 && targetChara != 53 && targetChara != 249 && targetChara != 172 && targetChara != 58 && targetChara != 229) {
                    return 0;
                }
            }
            if (currentChara == 131 || currentChara == 132 || currentChara == 133) {
                int allow_lssj_ext = ((costume >= 3 && (targetChara == 573 || targetChara == 574)) ||
                                      (costume == 4 && targetChara == 575));
                if (targetChara != 131 && targetChara != 132 && targetChara != 133 && !allow_lssj_ext) {
                    return 0;
                }
            }
        }
        if (costume == 2 && (currentChara == 94 || currentChara == 95) && targetChara == 185) {
            return 1;
        }
        if (targetChara >= 0 && targetChara != 255 && !Port_Beta25HasCostume(targetChara, costume)) {
            return 0;
        }





        if (targetChara == 239 && ((currentChara >= 91 && currentChara <= 95) || currentChara == 185)) {
            return 0;
        }
        if ((currentChara >= 91 && currentChara <= 95) || currentChara == 185) {
            if ((costume == 0 || costume == 1) && (targetChara == 185 || targetChara == 239)) {
                return 0;
            }
            if (costume == 2 && currentChara == 185 && targetChara == 239) {
                return 0;
            }
        }
        return 1;
    }
    if (currentChara == 93 && (costume == 0 || costume == 4) && targetChara == 94) {
        return 0;
    }
    if (((currentChara >= 91 && currentChara <= 95) || currentChara == 596 || currentChara == 597) && costume != 0 && targetChara == 95) {
        return 0;
    }
    if (((currentChara >= 91 && currentChara <= 95) || currentChara == 596 || currentChara == 597) && costume != 0 && costume != 4 && (targetChara == 596 || targetChara == 597)) {
        return 0;
    }
    if ((currentChara >= 105 && currentChara <= 108) && costume == 3 && targetChara == 108) {
        return 0;
    }
    if (!Port_Setting("goku_vegeta_form_limits", 0)) {
        return 1;
    }
    if (targetChara < 0 || targetChara == 255) {
        return 0;
    }
    if (currentChara >= 112 && currentChara <= 117) {
        return 0;
    }

    int is_b25 = Port_IsBeta25();
    int g_ssj4 = is_b25 ? -1 : 200;
    int v_ssj3 = is_b25 ? -1 : 237;
    int v_ssj4 = is_b25 ? -1 : 202;
    int gohan_ssj4 = is_b25 ? -1 : 250;
    int broly_ssj3 = is_b25 ? -1 : 248;
    int broly_ssj4 = is_b25 ? -1 : 217;

    int is_goku = (currentChara == 3 || currentChara == 4 || currentChara == 5 || currentChara == 6 || (g_ssj4 > 0 && currentChara == g_ssj4));
    int is_vegeta = (currentChara == 34 || currentChara == 35 || currentChara == 36 || (v_ssj3 > 0 && currentChara == v_ssj3) || (v_ssj4 > 0 && currentChara == v_ssj4));
    int is_gohan = (currentChara == 17 || currentChara == 18 || currentChara == 19 || currentChara == 20 || currentChara == 21);
    int is_vegetto = (currentChara == 51 || currentChara == 52 || currentChara == 166 || currentChara == 149 || currentChara == 59 ||
                      currentChara == 215 || currentChara == 220 || currentChara == 221 || currentChara == 222);
    int is_gogeta = (currentChara == 53 || currentChara == 110 || currentChara == 172 || currentChara == 249 || currentChara == 58 ||
                     currentChara == 224 || currentChara == 225 || currentChara == 226 || currentChara == 229);
    int is_broly_classic = (currentChara == 131 || currentChara == 132 || currentChara == 133);
    int is_broly_ssj3 = (broly_ssj3 > 0 && currentChara == broly_ssj3);
    int is_broly_ssj4 = (broly_ssj4 > 0 && currentChara == broly_ssj4);

    if (is_vegetto) {


        if (costume == 0) {
            if (targetChara != 51 && targetChara != 52 && targetChara != 166 && targetChara != 149) {
                return 0;
            }
        }
    }
    else if (is_gogeta) {


        if (costume == 0) {
            if (targetChara != 110 && targetChara != 53 && targetChara != 249 && targetChara != 172 && targetChara != 58 && targetChara != 229) {
                return 0;
            }
        }
    }

    if (is_broly_classic) {




        int allow_lssj_ext = ((costume >= 3 && (targetChara == 573 || targetChara == 574)) ||
                              (costume == 4 && targetChara == 575));
        if (targetChara != 131 && targetChara != 132 && targetChara != 133 && !allow_lssj_ext) {
            return 0;
        }
    }
    else if (is_broly_ssj3) {

        if (broly_ssj4 > 0 && targetChara == broly_ssj4) {
            return 0;
        }
    }
    else if (is_broly_ssj4) {

        if (targetChara != currentChara && targetChara != 133 && targetChara != 132 && targetChara != 131) {
            return 0;
        }
    }

    if (is_gohan) {

        if (gohan_ssj4 > 0 && targetChara == gohan_ssj4) {
            return 0;
        }

        if (targetChara > 21 && targetChara != 255 && targetChara != 564 && targetChara != 613) {
            return 0;
        }
    }

    if (is_goku) {


        if (costume == 0 || costume == 2) {
            if (targetChara != 3 && targetChara != 4 && targetChara != 5 && targetChara != 6) {
                return 0;
            }
        }
    }
    else if (is_vegeta) {


        if (costume == 0) {
            if (targetChara != 34 && targetChara != 35 && targetChara != 36) {
                return 0;
            }
        }


        else if (costume == 3) {
            if (targetChara != 34 && targetChara != 35 && targetChara != 36 && targetChara != 237) {
                return 0;
            }
        }
    }

    return 1;
}

static unsigned int sExtendedParamTbl[1024 * 4];
static int port_ref_health_max(int cid) {
    return (cid >= 0 && cid < 1024) ? (int)sExtendedParamTbl[cid * 4 + 0] : 0;
}

static const struct {
    int hp;
    int ki;
    int unk8;
    int blast;
} sBeta25DlcStats[88] = {
                                   { 80000, 50000, 100000, 4 },
                                   { 1050000, 100000, 100000, 7 },
                                   { 550000, 100000, 100000, 7 },
                                   { 30000, 80000, 100000, 2 },
                                   { 350000, 60000, 100000, 4 },
                                   { 30000, 20000, 100000, 2 },
                                   { 150000, 100000, 100000, 6 },
                                   { 150000, 60000, 100000, 6 },
                                   { 40000, 40000, 100000, 4 },
                                   { 50000, 40000, 100000, 4 },
                                   { 60000, 40000, 100000, 4 },
                                   { 60000, 40000, 100000, 4 },
                                   { 1150000, 100000, 100000, 7 },
                                   { 1000000, 100000, 100000, 7 },
                                   { 600000, 100000, 100000, 7 },
                                   { 40000, 40000, 100000, 3 },
                                   { 200000, 80000, 100000, 6 },
                                   { 250000, 90000, 100000, 7 },
                                   { 550000, 100000, 100000, 7 },
                                   { 600000, 100000, 100000, 7 },
                                   { 550000, 100000, 100000, 7 },
                                   { 140000, 80000, 100000, 6 },
                                   { 150000, 80000, 100000, 5 },
                                   { 40000, 40000, 100000, 3 },
                                   { 250000, 100000, 100000, 6 },
                                   { 250000, 90000, 100000, 7 },
                                   { 30000, 0, 100000, 2 },
                                   { 550000, 100000, 100000, 7 },
                                   { 550000, 100000, 100000, 7 },
                                   { 550000, 100000, 100000, 7 },
                                   { 1200000, 100000, 100000, 7 },
                                   { 80000, 40000, 100000, 4 },
                                   { 1600000, 100000, 100000, 7 },
                                   { 800000, 100000, 100000, 7 },
                                   { 550000, 100000, 100000, 7 },
                                   { 550000, 100000, 100000, 7 },
                                   { 800000, 100000, 100000, 7 },
                                   { 140000, 80000, 100000, 6 },
                                   { 150000, 80000, 100000, 6 },
                                   { 150000, 100000, 100000, 7 },
                                   { 550000, 100000, 100000, 7 },
                                   { 550000, 100000, 100000, 7 },
                                   { 650000, 100000, 100000, 7 },
                                   { 600000, 100000, 100000, 6 },
                                   { 800000, 100000, 100000, 7 },
                                   { 30000, 20000, 100000, 2 },
                                   { 50000, 40000, 100000, 4 },
                                   { 1400000, 100000, 100000, 7 },
                                   { 1000000, 100000, 100000, 7 },
                                   { 300000, 100000, 100000, 6 },
                                   { 600000, 100000, 100000, 6 },
                                   { 1000000, 100000, 100000, 6 },
                                   { 1400000, 100000, 100000, 7 },
                                   { 100000, 40000, 100000, 5 },
                                   { 1600000, 100000, 100000, 7 },
                                   { 600000, 100000, 100000, 7 },
                                   { 800000, 100000, 100000, 7 },
                                   { 1400000, 100000, 100000, 7 },
                                   { 1400000, 100000, 100000, 7 },
                                   { 800000, 100000, 100000, 7 },
                                   { 1000000, 100000, 100000, 7 },
                                   { 1600000, 100000, 100000, 7 },
                                   { 20000, 0, 100000, 2 },
                                   { 60000, 40000, 100000, 4 },
                                   { 1400000, 100000, 100000, 7 },
                                   { 1400000, 100000, 100000, 7 },
                                   { 50000, 40000, 100000, 4 },
                                   { 80000, 60000, 100000, 5 },
                                   { 1000000, 100000, 100000, 7 },
                                   { 1600000, 100000, 100000, 7 },
                                   { 350000, 100000, 100000, 7 },
                                   { 1400000, 100000, 100000, 7 },
                                   { 800000, 100000, 100000, 7 },
                                   { 1600000, 100000, 100000, 7 },
                                   { 1400000, 100000, 100000, 7 },
                                   { 1600000, 100000, 100000, 7 },
                                   { 600000, 100000, 100000, 6 },
                                   { 800000, 100000, 100000, 7 },
                                   { 60000, 60000, 100000, 4 },
                                   { 80000, 60000, 100000, 5 },
                                   { 800000, 100000, 100000, 7 },
                                   { 800000, 100000, 100000, 7 },
                                   { 80000, 60000, 100000, 5 },
                                   { 800000, 100000, 100000, 7 },
                                   { 1000000, 100000, 100000, 7 },
                                   { 800000, 100000, 100000, 7 },
                                   { 1400000, 100000, 100000, 7 },
                                   { 1300000, 100000, 100000, 8 }
};

static int sBeta25StatsLoaded = 0;
static struct {
    int hp;
    int ki;
    int unk8;
    int blast;
} sBeta25DlcRuntimeStats[88];

static void b25_load_dlc_stats(void) {
    if (sBeta25StatsLoaded) return;
    extern const char *Port_FileRoot(void);
    int c;
    for (c = 0; c < 88; c++) {
        sBeta25DlcRuntimeStats[c].hp = sBeta25DlcStats[c].hp;
        sBeta25DlcRuntimeStats[c].ki = sBeta25DlcStats[c].ki;
        sBeta25DlcRuntimeStats[c].unk8 = sBeta25DlcStats[c].unk8;
        sBeta25DlcRuntimeStats[c].blast = sBeta25DlcStats[c].blast;
        char path[512];
        snprintf(path, sizeof(path), "%s/dlc/%05d.bin", Port_FileRoot(), c * 26 + 24);
        FILE *fp = fopen(path, "rb");
        if (fp != ((void*)0)) {
            int buf[4];
            if (fread(buf, 4, 4, fp) == 4 && buf[0] > 0) {
                sBeta25DlcRuntimeStats[c].hp = buf[0];
                sBeta25DlcRuntimeStats[c].ki = buf[1];
                sBeta25DlcRuntimeStats[c].unk8 = buf[2];
                sBeta25DlcRuntimeStats[c].blast = buf[3];
            }
            fclose(fp);
        }
    }

    {
        static const int kFixedCids[] = { 167, 169, 179, 181, 182, 184, 185, 186, 190, 195, 199, 202, 204, 205, 206, 207, 214, 235, 237, 242 };
        int k;
        for (k = 0; k < (int)(sizeof(kFixedCids) / sizeof(kFixedCids[0])); k++) {
            int idx = kFixedCids[k] - 165;
            sBeta25DlcRuntimeStats[idx].hp = sBeta25DlcStats[idx].hp;
            sBeta25DlcRuntimeStats[idx].ki = sBeta25DlcStats[idx].ki;
            sBeta25DlcRuntimeStats[idx].unk8 = sBeta25DlcStats[idx].unk8;
            sBeta25DlcRuntimeStats[idx].blast = sBeta25DlcStats[idx].blast;
        }
    }
    sBeta25StatsLoaded = 1;
}

void Port_InitMemberStats(void **tbl4_out, void *origTbl4, int origCount) {
    extern int Port_IsBeta25(void);
    extern void Port_Beta8ApplyMemberStats(void *rows, int count);
    int count = (origCount > 0 && origCount <= 320) ? origCount : 164;

    if (origTbl4 != ((void*)0)) {
        memcpy(sExtendedParamTbl, origTbl4, (size_t)count * 16);
    }

    if (!Port_IsBeta25()) {
        static const struct { int cid, hp, ki, blast; } kVanillaBarUpgrades[] = {
            { 0, 60000, 40000, 4 },
            { 1, 100000, 70000, 5 },
            { 2, 120000, 80000, 5 },
            { 3, 120000, 80000, 6 },
            { 4, 180000, 80000, 6 },
            { 5, 220000, 90000, 6 },
            { 6, 300000, 100000, 7 },
            { 7, 120000, 80000, 6 },
            { 8, 180000, 80000, 6 },
            { 9, 300000, 100000, 7 },
            { 10, 450000, 100000, 7 },
            { 12, 100000, 70000, 5 },
            { 13, 60000, 40000, 4 },
            { 14, 100000, 70000, 5 },
            { 15, 140000, 80000, 6 },
            { 16, 200000, 90000, 6 },
            { 17, 100000, 80000, 6 },
            { 18, 160000, 80000, 6 },
            { 19, 200000, 90000, 6 },
            { 20, 120000, 80000, 5 },
            { 21, 350000, 100000, 7 },
            { 22, 70000, 50000, 5 },
            { 23, 180000, 80000, 6 },
            { 24, 80000, 60000, 5 },
            { 25, 80000, 60000, 5 },
            { 26, 80000, 60000, 5 },
            { 27, 90000, 60000, 5 },
            { 28, 50000, 40000, 4 },
            { 29, 70000, 50000, 4 },
            { 30, 100000, 60000, 5 },
            { 31, 100000, 70000, 5 },
            { 32, 140000, 80000, 6 },
            { 33, 180000, 90000, 6 },
            { 34, 120000, 80000, 6 },
            { 35, 180000, 80000, 6 },
            { 36, 220000, 90000, 6 },
            { 37, 220000, 100000, 6 },
            { 38, 450000, 100000, 7 },
            { 39, 100000, 80000, 5 },
            { 40, 140000, 80000, 6 },
            { 41, 100000, 80000, 5 },
            { 42, 160000, 80000, 6 },
            { 43, 180000, 100000, 6 },
            { 44, 100000, 80000, 5 },
            { 45, 140000, 80000, 6 },
            { 46, 100000, 80000, 5 },
            { 47, 140000, 80000, 6 },
            { 48, 220000, 90000, 6 },
            { 49, 280000, 100000, 6 },
            { 50, 360000, 100000, 7 },
            { 51, 350000, 100000, 7 },
            { 52, 450000, 100000, 7 },
            { 53, 320000, 100000, 7 },
            { 54, 550000, 100000, 7 },
            { 56, 40000, 40000, 3 },
            { 57, 650000, 100000, 7 },
            { 58, 200000, 90000, 6 },
            { 59, 650000, 100000, 7 },
            { 60,1000000, 100000, 7 },
            { 61, 220000, 90000, 6 },
            { 62, 140000, 60000, 5 },
            { 63, 100000, 60000, 5 },
            { 64, 240000, 90000, 6 },
            { 66, 50000, 40000, 4 },
            { 68, 50000, 40000, 4 },
            { 71, 70000, 50000, 4 },
            { 72, 120000, 80000, 5 },
            { 73, 80000, 60000, 5 },
            { 74, 120000, 80000, 5 },
            { 75, 70000, 50000, 4 },
            { 76, 420000, 100000, 7 },
            { 77, 70000, 50000, 4 },
            { 79, 50000, 40000, 3 },
            { 80, 80000, 60000, 4 },
            { 81, 110000, 70000, 5 },
            { 82, 80000, 60000, 5 },
            { 84, 80000, 60000, 4 },
            { 85, 80000, 60000, 4 },
            { 86, 90000, 60000, 5 },
            { 87, 80000, 60000, 5 },
            { 88, 80000, 60000, 5 },
            { 89, 80000, 60000, 5 },
            { 90, 60000, 40000, 4 },
            { 91, 120000, 80000, 5 },
            { 92, 140000, 80000, 5 },
            { 93, 160000, 80000, 5 },
            { 94, 200000, 90000, 6 },
            { 95, 240000, 100000, 6 },
            { 96, 200000, 90000, 6 },
            { 97, 180000, 80000, 6 },
            { 100, 160000, 80000, 6 },
            { 101, 150000, 80000, 6 },
            { 102, 150000, 80000, 6 },
            { 103, 100000, 100000, 5 },
            { 104, 100000, 100000, 5 },
            { 105, 140000, 80000, 5 },
            { 106, 180000, 80000, 6 },
            { 107, 240000, 90000, 6 },
            { 108, 320000, 100000, 7 },
            { 109, 160000, 80000, 6 },
            { 110, 280000, 100000, 6 },
            { 111, 220000, 90000, 6 },
            { 112, 260000, 90000, 6 },
            { 113, 240000, 90000, 6 },
            { 114, 280000, 100000, 7 },
            { 115, 340000, 100000, 7 },
            { 116, 380000, 100000, 7 },
            { 117, 320000, 100000, 7 },
            { 118, 80000, 60000, 5 },
            { 119, 120000, 80000, 7 },
            { 120, 100000, 60000, 5 },
            { 121, 80000, 60000, 5 },
            { 122, 120000, 80000, 6 },
            { 123, 120000, 80000, 5 },
            { 124, 160000, 80000, 6 },
            { 125, 90000, 60000, 5 },
            { 126, 120000, 80000, 5 },
            { 127, 180000, 80000, 6 },
            { 128, 200000, 90000, 6 },
            { 129, 140000, 80000, 6 },
            { 130, 200000, 90000, 6 },
            { 131, 120000, 80000, 5 },
            { 132, 180000, 80000, 6 },
            { 133, 280000, 100000, 7 },
            { 134, 100000, 60000, 5 },
            { 135, 160000, 80000, 6 },
            { 136, 200000, 90000, 6 },
            { 137, 260000, 90000, 6 },
            { 138, 340000, 100000, 7 },
            { 139, 380000, 100000, 7 },
            { 140, 260000, 90000, 6 },
            { 141, 300000, 100000, 6 },
            { 142, 350000, 100000, 7 },
            { 143, 420000, 100000, 7 },
            { 144, 450000, 100000, 7 },
            { 145, 450000, 100000, 7 },
            { 146, 450000, 100000, 7 },
            { 147, 550000, 100000, 7 },
            { 149, 550000, 100000, 7 },
            { 153, 300000, 100000, 7 },
            { 155, 80000, 50000, 5 },
            { 159, 120000, 80000, 5 },
            { 160, 160000, 80000, 6 },
        };
        int v;
        for (v = 0; v < (int)(sizeof(kVanillaBarUpgrades) / sizeof(kVanillaBarUpgrades[0])); v++) {
            int cid = kVanillaBarUpgrades[v].cid;
            if ((int)sExtendedParamTbl[cid * 4 + 0] < kVanillaBarUpgrades[v].hp) {
                sExtendedParamTbl[cid * 4 + 0] = (unsigned int)kVanillaBarUpgrades[v].hp;
                sExtendedParamTbl[cid * 4 + 1] = (unsigned int)kVanillaBarUpgrades[v].ki;
                if ((int)sExtendedParamTbl[cid * 4 + 3] < kVanillaBarUpgrades[v].blast) {
                    sExtendedParamTbl[cid * 4 + 3] = (unsigned int)kVanillaBarUpgrades[v].blast;
                }
            }
        }
    }

    if (Port_IsBeta25()) {
        b25_load_dlc_stats();
        if (sExtendedParamTbl[164 * 4 + 0] == 0) {
            sExtendedParamTbl[164 * 4 + 0] = 30000;
            sExtendedParamTbl[164 * 4 + 1] = 100000;
            sExtendedParamTbl[164 * 4 + 2] = 100000;
            sExtendedParamTbl[164 * 4 + 3] = 2;
        }
        int c;
        for (c = 0; c < 88; c++) {
            int cid = 165 + c;
            sExtendedParamTbl[cid * 4 + 0] = (unsigned int)sBeta25DlcRuntimeStats[c].hp;
            sExtendedParamTbl[cid * 4 + 1] = (unsigned int)sBeta25DlcRuntimeStats[c].ki;
            sExtendedParamTbl[cid * 4 + 2] = (unsigned int)sBeta25DlcRuntimeStats[c].unk8;
            sExtendedParamTbl[cid * 4 + 3] = (unsigned int)sBeta25DlcRuntimeStats[c].blast;
        }
    } else {
        Port_Beta8ApplyMemberStats(sExtendedParamTbl, 1024);
        if (Port_HasBeta25DLC()) {
            int c;
            b25_load_dlc_stats();
            for (c = 0; c < 88; c++) {
                int cid = 330 + c;
                sExtendedParamTbl[cid * 4 + 0] = (unsigned int)sBeta25DlcRuntimeStats[c].hp;
                sExtendedParamTbl[cid * 4 + 1] = (unsigned int)sBeta25DlcRuntimeStats[c].ki;
                sExtendedParamTbl[cid * 4 + 2] = (unsigned int)sBeta25DlcRuntimeStats[c].unk8;
                sExtendedParamTbl[cid * 4 + 3] = (unsigned int)sBeta25DlcRuntimeStats[c].blast;
            }
            {
                static const int kB25StockStats[33][4] = {
                    { 150000, 80000, 100000, 6 }, { 200000, 80000, 100000, 6 }, { 250000, 90000, 100000, 7 }, { 300000, 100000, 100000, 7 },
                    { 900000, 100000, 100000, 7 }, { 150000, 80000, 100000, 6 }, { 250000, 90000, 100000, 7 }, { 1400000, 100000, 100000, 7 },
                    { 150000, 80000, 100000, 6 }, { 800000, 100000, 100000, 7 }, { 550000, 100000, 100000, 7 }, { 1000000, 100000, 100000, 7 },
                    { 1200000, 100000, 100000, 7 }, { 1050000, 100000, 100000, 7 }, { 1150000, 100000, 100000, 7 },
                    { 1300000, 100000, 100000, 7 }, { 250000, 100000, 100000, 6 },
                    { 240000, 90000, 100000, 6 }, { 280000, 100000, 100000, 6 }, { 320000, 100000, 100000, 6 },
                    { 380000, 100000, 100000, 7 }, { 430000, 100000, 100000, 7 },
                    { 140000, 80000, 100000, 5 }, { 160000, 80000, 100000, 6 }, { 200000, 90000, 100000, 6 }, { 350000, 100000, 100000, 6 },
                    { 180000, 80000, 100000, 6 }, { 180000, 80000, 100000, 5 }, { 220000, 90000, 100000, 6 },
                    { 750000, 100000, 100000, 7 }, { 950000, 100000, 100000, 7 }, { 700000, 100000, 100000, 7 }, { 950000, 100000, 100000, 7 }
                };
                for (c = 0; c < 33; c++) {
                    int cid = 418 + c;
                    sExtendedParamTbl[cid * 4 + 0] = (unsigned int)kB25StockStats[c][0];
                    sExtendedParamTbl[cid * 4 + 1] = (unsigned int)kB25StockStats[c][1];
                    sExtendedParamTbl[cid * 4 + 2] = (unsigned int)kB25StockStats[c][2];
                    sExtendedParamTbl[cid * 4 + 3] = (unsigned int)kB25StockStats[c][3];
                }
            }

            Port_Beta8ApplyMemberStats(sExtendedParamTbl, 1024);
        }
        {
            int m;
            for (m = 0; m < (522 - 451 + 1); m++) {
                int cid = 451 + m;
                sExtendedParamTbl[cid * 4 + 0] = (unsigned int)kMultiverseChars[m].hp;
                sExtendedParamTbl[cid * 4 + 1] = (unsigned int)kMultiverseChars[m].ki;
                sExtendedParamTbl[cid * 4 + 2] = (unsigned int)kMultiverseChars[m].unk8;
                sExtendedParamTbl[cid * 4 + 3] = (unsigned int)kMultiverseChars[m].blast;
            }
            for (m = 0; m < (619 - 523 + 1); m++) {
                int cid = 523 + m;
                sExtendedParamTbl[cid * 4 + 0] = (unsigned int)kSuperExpChars[m].hp;
                sExtendedParamTbl[cid * 4 + 1] = (unsigned int)kSuperExpChars[m].ki;
                sExtendedParamTbl[cid * 4 + 2] = (unsigned int)kSuperExpChars[m].unk8;
                sExtendedParamTbl[cid * 4 + 3] = (unsigned int)kSuperExpChars[m].blast;
            }
        }
    }

    if (tbl4_out != ((void*)0)) {
        *tbl4_out = sExtendedParamTbl;
    }
}


int Port_MatchTransformsAllowed(int actor){
 extern int Port_Team(int),Port_StoryActive(void),Port_ScenarioActive(void);char key[64];int team;
 if(Port_NetActive()||BattleReplay_IsActive()||Port_StoryActive()||Port_ScenarioActive())return 1;
 team=Port_Team(actor);if(team<0||team>=16)return 1;
 snprintf(key,sizeof(key),"match_team_%d_transformations",team);return Port_Setting(key,1)!=0;
}

# 1 "/src/port/src/plat_eggs.c"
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
# 1 "/src/port/src/plat_eggs.c" 2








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
# 10 "/src/port/src/plat_eggs.c" 2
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
# 11 "/src/port/src/plat_eggs.c" 2
# 1 "port/include/mod_scenarios_runtime.inc" 1

# 1 "port/include/mod_scenarios.h" 1



# 1 "port/include/mod_select.h" 1
# 14 "port/include/mod_select.h"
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
 int saga,sagaMenu,sagaFocus,sagaCount[15];
 int dummy[16];
} MsView;
_Static_assert(sizeof(MsView)==0x1448 && __builtin_offsetof(MsView,pick)==0x1094 && __builtin_offsetof(MsView,team_count)==0x13ac,"MsView layout mismatch");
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
# 3 "port/include/mod_scenarios_runtime.inc" 2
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
# 4 "port/include/mod_scenarios_runtime.inc" 2

# 1 "port/include/plat_songs.h" 1
# 22 "port/include/plat_songs.h"
void PortSongs_Init(void);
int PortSongs_StoryBattleBgm(const char *chapter);
int PortSongs_StoryDurationMs(const char *chapter,int saga,int title);
int PortSongs_StoryBgm(const char *chapter,int saga,int title);
void PortSongs_Refresh(void);
int PortSongs_Count(void);
int PortSongs_Offset(int index);


extern char gPortSongNames[256][64];
extern int gPortSongCount;
extern int gPortSongOffsets[256];


int PortSongs_Alias(const char *rel, char *out, unsigned n);
int PortSongs_IsFile(const char *path);
# 6 "port/include/mod_scenarios_runtime.inc" 2

extern int Port_Setting(const char *name,int def);
# 1 "port/include/mod_story_runtime.inc" 1



# 1 "port/include/mod_story.h" 1
# 21 "port/include/mod_story.h"
enum { ST_NONE, ST_CANON, ST_ALT, ST_FAIL };



typedef struct StLine {const char *speaker,*text[2];} StLine;
typedef struct StChapter {
 const char *id;int saga,sequence;
 const char *title[2],*recap[2],*objective[2];
 int player,playerCostume,rival,rivalCostume,stage;const char *music;
 int introCount,canonCount,altCount;
 StLine intro[8],canon[8],alt[8];
 int zeniCanonFirst,zeniCanonRepeat,zeniAltFirst,zeniAltRepeat;
} StChapter;

static const StChapter stChapters[22]={
 {"saiyan_01_raditz_wasteland",0,1,
  {"An unfamiliar presence","Una presencia desconocida"},
  {"An unfamiliar power has reached Earth. Piccolo confronts its source.","Una energ\303\255a desconocida acaba de llegar a la Tierra. Piccoro se interpone en su camino."},
  {"Test his strength.","Mide su fuerza."},
  22,1,77,0,0,"Saga de los Saiyajin",
  3,3,2,
  {{"Piccolo",{"I haven't seen you before. Explain what you're looking for.","No te he visto antes. Ser\303\241 mejor que expliques qu\303\251 buscas."}},
   {"Raditz",{"I'm looking for someone. You're barely worth stopping for.","Busco a alguien. T\303\272 apenas mereces que me detenga."}},
   {"Piccolo",{"Then you'll have to get past me.","Entonces tendr\303\241s que pasar por encima de m\303\255."}}},
  {{"Piccolo",{"I hit him clean... and he didn't even move!","\302\241Le di de lleno... y ni siquiera retrocedi\303\263!"}},
   {"Raditz",{"That power... At last, I found you, Kakarot.","Esa energ\303\255a... Por fin te encontr\303\251, Kakarotto."}},
   {"Piccolo",{"So he wasn't here for me. He's after Goku.","As\303\255 que no vino por m\303\255. Busca a Goku."}}},
  {{"Piccolo",{"Was that your idea of looking down on Earthlings? Judge your opponent better next time.","\302\277Eso era despreciar a los terr\303\255colas? La pr\303\263xima vez, mide mejor a tu rival."}},
   {"Raditz",{"This isn't over. I still have someone to find.","Esto no ha terminado. Todav\303\255a tengo a qui\303\251n buscar."}}},
  1000,200,3000,500},
 {"saiyan_02_kame_house",0,2,
  {"The visitor at Kame House","El visitante de Kame House"},

  {"A stranger lands at Kame House and calls Goku by another name.","Un desconocido llega a Kame House y llama a Goku por otro nombre."},
  {"Protect Gohan.","Protege a Gohan."},
  0,2,77,0,12,"Saga de los Saiyajin",
  8,4,2,
  {{"Goku",{"Say hello, Gohan. You don't have to hide behind me.","Gohan, saluda. No tienes que esconderte detr\303\241s de m\303\255."}},
   {"Gohan",{"Hello...","Hola..."}},
   {"Raditz",{"Kakarot. You've grown far too comfortable on this planet.","Kakarotto. Te has acostumbrado demasiado a este planeta."}},
   {"Goku",{"My name is Goku. Where did you hear that name?","Me llamo Goku. \302\277De d\303\263nde has sacado ese nombre?"}},
   {"Raditz",{"I'm Raditz, your brother. We're both Saiyans.","Soy Raditz, tu hermano. Los dos somos Saiyajin."}},
   {"Goku",{"My brother...? I don't know anything about that.","\302\277Mi hermano...? No s\303\251 nada de eso."}},
   {"Raditz",{"You were sent to conquer this world, not start a family.","Te enviaron a conquistar este mundo, no a formar una familia."}},
   {"Goku",{"Then they chose the wrong person. I'm not hurting anyone.","Pues se equivocaron conmigo. No voy a hacerle da\303\261o a nadie."}}},
  {{"Gohan",{"Dad!","\302\241Pap\303\241!"}},
   {"Raditz",{"Kill a hundred Earthlings and join us. Refuse, and you lose your son.","Mata a cien terr\303\255colas y \303\272nete a nosotros. Si te niegas, perder\303\241s a tu hijo."}},
   {"Goku",{"Gohan! Wait!","\302\241Gohan! \302\241Espera!"}},
   {"Krillin",{"You can't go after him alone.","No puedes ir detr\303\241s de \303\251l t\303\272 solo."}}},
  {{"Krillin",{"Goku, hold on! He can't keep fighting!","\302\241Goku, aguanta! \302\241Ya no puede seguir!"}},

   {"Raditz",{"This isn't over, Kakarot. I'll be back for you.","Esto no ha terminado, Kakarotto. Volver\303\251 por ti."}}},
  1000,200,3000,500},
 {"saiyan_03_unlikely_alliance",0,3,
  {"An unlikely alliance","Una alianza imposible"},
  {"Goku and Piccolo put their rivalry aside. Gohan is still a prisoner, and Raditz is waiting.","Goku y Piccoro dejan su rivalidad a un lado. Gohan sigue prisionero y Raditz los espera."},
  {"Rescue Gohan.","Rescata a Gohan."},
  0,3,77,0,0,"Saga de los Saiyajin",
  3,5,2,
  {{"Raditz",{"So you brought Piccolo. It won't save you.","As\303\255 que trajiste a Piccoro. No te servir\303\241."}},
   {"Goku",{"Let my son go. Then you can fight me.","Suelta a mi hijo. Despu\303\251s podr\303\241s pelear conmigo."}},
   {"Piccolo",{"He won't listen. Keep him busy.","No va a escuchar. Mantenlo ocupado."}}, },
  {{"Piccolo",{"Goku can come back. The Dragon Balls can bring him back.","Goku puede volver. Las Esferas del Drag\303\263n pueden revivirlo."}},
   {"Raditz",{"My scouter... they heard everything.","Mi rastreador... lo han o\303\255do todo."}},
   {"Piccolo",{"Who did?","\302\277Qui\303\251nes?"}},
   {"Raditz",{"Two Saiyans will arrive in a year. I'm nothing compared to them.","Dos Saiyajin llegar\303\241n dentro de un a\303\261o. Yo no soy nada a su lado."}},
   {"Goku",{"Krillin... look after Gohan until I return.","Krilin... cuida de Gohan hasta que vuelva."}}, },
  {{"Goku",{"Gohan's safe... and this time we're going home together.","Gohan est\303\241 a salvo... y esta vez volvemos juntos."}},
   {"Piccolo",{"Don't get used to everything going well. What he said about the other Saiyans worries me.","No te acostumbres a que todo salga bien. Lo que dijo de los otros Saiyajin me preocupa."}}, },
  1000,200,3000,500},
 {"saiyan_04_gohans_power",0,4,
  {"Gohan's hidden power","El poder de Gohan"},
  {"Goku is dead. Piccolo has seen Gohan's hidden power and decides to prepare him for what is coming.","Goku ha muerto. Piccoro ha visto el poder que esconde Gohan y decide prepararlo para lo que viene."},
  {"Stop his rampage.","Det\303\251n su furia."},
  22,1,13,0,24,"Saga de los Saiyajin",
  4,1,1,
  {{"Gohan",{"I want my mom. I don't know how to fight.","Quiero ir con mi mam\303\241. No s\303\251 pelear."}} ,
   {"Piccolo",{"That's why you're here. What's coming won't wait until you're ready.","Por eso est\303\241s aqu\303\255. Lo que viene no va a esperar a que est\303\251s preparado."}} ,
   {"Gohan",{"You're leaving me alone?","\302\277Me vas a dejar solo?"}} ,
   {"Piccolo",{"Learn to stand on your own. I'll be closer than you think.","Aprende a mantenerte en pie. Yo estar\303\251 m\303\241s cerca de lo que crees."}} },
  {{"Piccolo",{"Sleep, kid. We continue tomorrow.","Duerme, chico. Ma\303\261ana seguimos."}} },
  {{"Piccolo",{"It's over, Gohan. I won't let this happen to you again.","Ya est\303\241, Gohan. No voy a dejar que esto vuelva a pasarte."}} },
  1000,200,3000,500},
 {"saiyan_05_one_year",0,5,
  {"One year to prepare","Un a\303\261o para cambiarlo todo"},
  {"Piccolo trains Gohan in the wilderness while Goku races toward King Kai.","Piccoro entrena a Gohan en las tierras salvajes mientras Goku corre hacia Kaio-sama."},
  {"Keep training.","Sigue entrenando."},
  13,0,22,1,1,"Saga de los Saiyajin",
  2,2,0,
  {{"Piccolo",{"Eyes forward. Don't close them when I strike.","Mira al frente. No cierres los ojos cuando ataque."}} ,
   {"Gohan",{"I saw it that time... but I was still too slow.","Esta vez lo vi... pero todav\303\255a fui muy lento."}} },
  {{"Piccolo",{"You've stopped running away. Tomorrow, we push further.","Ya no huyes de cada golpe. Ma\303\261ana iremos m\303\241s lejos."}},
   {"Gohan",{"I'll get stronger. I want to protect everyone too.","Me har\303\251 m\303\241s fuerte. Yo tambi\303\251n quiero proteger a los dem\303\241s."}}},
  {{0,{0,0}}},
  1000,200,3000,500},
 {"saiyan_06_lookout",0,6,
  {"Kami's Lookout","El Templo de Kami"},
  {"Krillin, Yamcha, Tien, Chiaotzu and Yajirobe train with Mr. Popo. Gameplay adaptation: they face their own doubles.","Krilin, Yamcha, Tenshinhan, Chaozu y Yajirobe entrenan con Mr. Popo. Adaptaci\303\263n jugable: se enfrentan a sus dobles."},
  {"Face your doubts.","Enfrenta tus dudas."},
  25,0,25,0,5,"Saga de los Saiyajin",
  5,1,0,
  {{"Krillin",{"If we've all come this far, we'd better make it count.","Si todos hemos venido hasta aqu\303\255, ser\303\241 mejor que lo aprovechemos."}} ,
   {"Yamcha",{"For once, I don't mind ending the day completely exhausted.","Por una vez, no me importa terminar el d\303\255a hecho polvo."}} ,
   {"Tenshinhan",{"We're not training to win a tournament. This time, Earth is at stake.","No entrenamos para ganar un torneo. Esta vez nos jugamos la Tierra."}} ,
   {"Chaozu",{"Then we'll train together.","Entonces entrenaremos juntos."}} ,
   {"Mr. Popo",{"Strength is useless if fear makes your decisions.","La fuerza no sirve si el miedo decide por ustedes."}} },
  {{"Mr. Popo",{"That's it. Fight as a team.","Eso es. Peleen como un equipo."}} ,
   {"Roshi",{"Shenron, restore Goku to life. Earth needs him.","Shenlong, devuelve la vida a Goku. La Tierra lo necesita."}} ,
   {"King Kai",{"They've arrived sooner than expected. Hurry!","Han llegado antes de lo previsto. \302\241Apres\303\272rate!"}} ,
   {"Goku",{"Hold on a little longer! I'm coming!","\302\241Resistan un poco m\303\241s! \302\241Ya voy!"}} },
  {{0,{0,0}}},
  1000,200,3000,500},
 {"saiyan_07_saiyans_arrive",0,8,
  {"Earth's last defense","La \303\272ltima defensa de la Tierra"},
  {"The year of preparation is over. Two pods cross the sky, and Goku is still far away.","El a\303\261o de preparaci\303\263n ha terminado. Dos c\303\241psulas atraviesan el cielo y Goku a\303\272n est\303\241 lejos."},
  {"Hold the line until Goku arrives.","Resiste hasta que llegue Goku."},
  27,0,79,0,0,"Saga de los Saiyajin",
  8,4,1,
  {{"Nappa",{"So this is the planet Raditz died for.","As\303\255 que este es el planeta por el que muri\303\263 Raditz."}} ,
   {"Vegeta",{"Find the ones who beat him. The balls can wait.","Encuentra a los que lo vencieron. Las esferas vendr\303\241n despu\303\251s."}} ,
   {"Krillin",{"It's them. There's no mistaking that energy.","Son ellos. No hay forma de confundir esa energ\303\255a."}} ,
   {"Gohan",{"Mr. Piccolo...","Se\303\261or Piccoro..."}} ,
   {"Piccolo",{"Breathe. Remember what you learned.","Respira. Recuerda lo que aprendiste."}} ,
   {"Vegeta",{"A Namekian. That explains a few things.","Un namekiano. Eso explica algunas cosas."}} ,
   {"Piccolo",{"I'm here to stop you, not answer questions.","He venido a detenerte, no a responder preguntas."}} ,
   {"Nappa",{"First, let's see how long they last against something smaller.","Primero veremos cu\303\241nto duran con algo m\303\241s peque\303\261o."}} },
  {{"Nappa",{"Vegeta... help me.","Vegeta... ay\303\272dame."}} ,
   {"Vegeta",{"I have no use for someone who can no longer fight.","No necesito a alguien que ya no puede luchar."}} ,
   {"Goku",{"He was your partner.","Era tu compa\303\261ero."}} ,
   {"Vegeta",{"And now I'm your problem.","Y ahora tu problema soy yo."}} },
  {{"Narrator",{"Alternate victory. This outcome changes what happened in this encounter.","Victoria alternativa. Este desenlace cambia lo ocurrido en este encuentro."}} },
  1000,200,3000,500},
 {"saiyan_08_six_seeds",99,8,
  {"Six seeds","Seis semillas"},
  {"Tien has won the first round. Yamcha steps forward for the next Saibaman.","Tenshinhan gan\303\263 el primer combate. Yamcha da un paso al frente para el siguiente Saibaiman."},
  {"Defeat the Saibaman.","Derrota al Saibaiman."},
  26,0,79,0,0,"Saga de los Saiyajin",
  3,2,2,
  {{"Yamcha",{"Stay back, Krillin. I've got this one.","Krilin, qu\303\251date atr\303\241s. Yo me encargo."}} ,
   {"Krillin",{"Don't let your guard down!","\302\241No te conf\303\255es!"}} ,
   {"Yamcha",{"I can handle one Saibaiman.","Puedo con un Saibaiman."}} },
  {{"Gohan",{"I didn't see it coming...","No lo vi venir..."}} ,
   {"Piccolo",{"That's why you keep your eyes on it.","Por eso no debes apartar la mirada."}} },
  {{"Yamcha",{"I almost let my guard down. Thanks for the warning.","Casi me conf\303\255o. Gracias por avisarme."}} ,
   {"Krillin",{"Next time, we celebrate after it stops moving.","La pr\303\263xima vez, lo celebramos cuando deje de moverse."}} },
  1000,200,3000,500},
 {"saiyan_09_nappa",99,9,
  {"The wall called Nappa","El muro llamado Nappa"},
  {"The Saibamen are gone, but so is Yamcha. Nappa is done watching.","Los Saibaiman han ca\303\255do, pero Yamcha tambi\303\251n. Nappa ya no tiene intenci\303\263n de seguir mirando."},
  {"Hold the line.","Resiste."},
  27,0,80,0,0,"Saga de los Saiyajin",
  3,1,2,
  {{"Nappa",{"Is that all you can do?","\302\277Eso es todo lo que pueden hacer?"}} ,
   {"Tenshinhan",{"Stay together. Don't let him split us up.","Mant\303\251nganse juntos. No dejen que nos separe."}} ,
   {"Chaozu",{"Tenshinhan!","\302\241Tenshinhan!"}} },
  {{"Nappa",{"Even that couldn't bring me down.","Ni siquiera eso pudo derribarme."}} },
  {{"Tenshinhan",{"We did it! Chiaotzu, stay with me.","\302\241Lo conseguimos! Chaozu, qu\303\251date conmigo."}} ,
   {"Nappa",{"No... I couldn't have lost to them.","No... No puedo haber perdido contra ellos."}} },
  1000,200,3000,500},
 {"saiyan_10_three_hours",99,10,
  {"Three hours of hope","Tres horas de esperanza"},
  {"Vegeta gives Kakarot three hours. Piccolo, Krillin and Gohan face Nappa again.","Vegeta le da tres horas a Kakarotto. Piccoro, Krilin y Gohan vuelven a enfrentarse a Nappa."},
  {"Protect Gohan.","Protege a Gohan."},
  22,1,80,0,0,"Saga de los Saiyajin",
  5,2,2,
  {{"Krillin",{"Goku will come. We just have to hold on a little longer.","Goku vendr\303\241. Solo tenemos que resistir un poco m\303\241s."}} ,
   {"Vegeta",{"Kakarot... Very well. I'll give him three hours.","Kakarotto... Muy bien. Le dar\303\251 tres horas."}} ,
   {"Nappa",{"And if he doesn't come?","\302\277Y si no aparece?"}} ,
   {"Vegeta",{"Then finish them. I won't wait any longer.","Entonces acaba con ellos. No esperar\303\251 m\303\241s."}} ,
   {"Narrator",{"Three hours later...","Tres horas despu\303\251s..."}} },
  {{"Krillin",{"Without Piccolo, the Dragon Balls are gone too.","Sin Piccoro, las Esferas del Drag\303\263n tambi\303\251n desaparecen."}} ,
   {"Gohan",{"I'll never forgive you!","\302\241No te lo perdonar\303\251!"}} },
  {{"Gohan",{"Mr. Piccolo! We're still here!","\302\241Se\303\261or Piccoro! \302\241Seguimos aqu\303\255!"}} ,
   {"Piccolo",{"And we will be if we keep our guard up.","Y seguiremos si no bajamos la guardia."}} },
  1000,200,3000,500},
 {"saiyan_11_goku_returns",99,11,
  {"Goku returns","Goku regresa"},
  {"Goku arrives too late for several of his friends. Gohan and Krillin still need him.","Goku llega demasiado tarde para varios de sus amigos. Gohan y Krilin todav\303\255a lo necesitan."},
  {"Defeat Nappa.","Derrota a Nappa."},
  0,3,80,0,0,"Saga de los Saiyajin",
  4,4,0,
  {{"Goku",{"Gohan... Krillin... tell me who else fell.","Gohan... Krilin... d\303\255ganme qui\303\251nes m\303\241s cayeron."}} ,
   {"Krillin",{"Yamcha, Tien, Chiaotzu... Piccolo saved Gohan.","Yamcha, Tenshinhan, Chaozu... Piccoro salv\303\263 a Gohan."}} ,
   {"Goku",{"I'm sorry. I'm here now.","Perd\303\263nenme. Ya estoy aqu\303\255."}} ,
   {"Nappa",{"So you're Kakarot. Let's see what you can do.","As\303\255 que t\303\272 eres Kakarotto. Veamos qu\303\251 sabes hacer."}} },
  {{"Nappa",{"Vegeta... help me.","Vegeta... ay\303\272dame."}} ,
   {"Vegeta",{"I have no use for someone who can no longer fight.","No necesito a alguien que ya no puede luchar."}} ,
   {"Goku",{"He was your partner.","Era tu compa\303\261ero."}} ,
   {"Vegeta",{"And now I'm your problem.","Y ahora tu problema soy yo."}} },
  {{0,{0,0}}},
  1000,200,3000,500},
 {"saiyan_12_kaioken",0,9,
  {"The battle for Earth","La batalla por la Tierra"},
  {"With Nappa gone, Vegeta stops watching. Goku must push his new power beyond its limits.","Sin Nappa, Vegeta deja de observar. Goku tendr\303\241 que superar los l\303\255mites de su nuevo poder."},
  {"Stop Vegeta.","Det\303\251n a Vegeta."},
  0,3,29,0,1,"Saga de los Saiyajin",
  3,5,1,
  {{"Vegeta",{"A low-class warrior can't match a Saiyan prince.","Un guerrero de clase baja no puede igualar a un pr\303\255ncipe Saiyajin."}} ,
   {"Goku",{"I don't mind being born low-class. Earth taught me your birth doesn't decide how far you can go.","No me importa haber nacido de clase baja. En la Tierra aprend\303\255 que tu origen no decide hasta d\303\263nde puedes llegar."}} ,
   {"Goku",{"I can still surpass you!","\302\241Todav\303\255a puedo superarte!"}} },
  {{"Gohan",{"Mr. Piccolo came from another planet. Vegeta called him a Namekian.","El se\303\261or Piccoro era de otro planeta. Vegeta lo llam\303\263 namekiano."}} ,
   {"Krillin",{"If they have Dragon Balls there too... maybe we can bring everyone back.","Si all\303\255 tambi\303\251n hay Esferas del Drag\303\263n... quiz\303\241 podamos traerlos de vuelta."}} ,
   {"Bulma",{"First we'll find that planet. Then we'll work out how to get there.","Primero encontraremos ese planeta. Despu\303\251s veremos c\303\263mo llegar."}} ,
   {"Gohan",{"Then I'm coming with you. I'm not giving up now.","Entonces voy con ustedes. No pienso rendirme ahora."}} ,
   {"Narrator",{"Earth still stands. The hope of bringing their friends back now lies on Namek.","La Tierra sigue en pie. La esperanza de recuperar a sus amigos apunta ahora hacia Namek."}} },
  {{"Narrator",{"Alternate victory. This outcome changes what happened in this encounter.","Victoria alternativa. Este desenlace cambia lo ocurrido en este encuentro."}} },
  1000,200,3000,500},
 {"saiyan_13_artificial_moon",99,9,
  {"An artificial moon","Una luna artificial"},
  {"Vegeta has found another way to fight: the power of a Saiyan under the moon.","Vegeta ha encontrado otra forma de pelear: el poder de un Saiyajin bajo la luna."},
  {"Find an opening.","Busca una oportunidad."},
  0,3,30,0,26,"Saga de los Saiyajin",
  3,1,2,
  {{"Vegeta",{"The moon is gone. I'll make another.","La luna ya no est\303\241. Har\303\251 otra."}} ,
   {"Goku",{"What are you doing?","\302\277Qu\303\251 est\303\241s haciendo?"}} ,
   {"Vegeta",{"Now you'll see a Saiyan's true power.","Ahora conocer\303\241s el verdadero poder Saiyajin."}} },
  {{"Vegeta",{"I won't give you time!","\302\241No te dar\303\251 tiempo!"}} },
  {{"Goku",{"Enough, Vegeta. You can still leave.","Ya basta, Vegeta. Todav\303\255a puedes irte."}} ,
   {"Vegeta",{"Don't think I'll forget this humiliation.","No creas que voy a olvidar esta humillaci\303\263n."}} },
  1000,200,3000,500},
 {"saiyan_14_yajirobe",99,10,
  {"Yajirobe's courage","El valor de Yajirobe"},
  {"Goku can fight no longer. His friends return, though none can overpower the giant.","Goku ya no puede continuar. Sus amigos regresan, aunque ninguno puede vencer al gigante por la fuerza."},
  {"Distract Vegeta.","Distrae a Vegeta."},
  13,0,30,0,26,"Saga de los Saiyajin",
  3,1,1,
  {{"Gohan",{"Let go of my dad!","\302\241Suelta a mi pap\303\241!"}} ,
   {"Krillin",{"Gohan, stay clear of his tail!","Gohan, \302\241al\303\251jate de su cola!"}} ,
   {"Yajirobe",{"I came to watch... not fight a giant ape!","Yo ven\303\255a a mirar... \302\241no a pelear con un mono gigante!"}} },
  {{"Yajirobe",{"Don't shout! Now he's after me!","\302\241No grites! \302\241Ahora viene por m\303\255!"}} },
  {{"Krillin",{"Goku, hold on! He can't keep fighting!","\302\241Goku, aguanta! \302\241Ya no puede seguir!"}} },
  1000,200,3000,500},
 {"saiyan_15_last_energy",99,11,
  {"The last of our energy","La \303\272ltima energ\303\255a"},
  {"Vegeta has his tail no more, but he is still far stronger. Goku has one gift left to give.","Vegeta ya no tiene cola, pero sigue siendo mucho m\303\241s fuerte. A Goku le queda algo que entregar."},
  {"Buy time.","Gana tiempo."},
  13,0,29,0,26,"Saga de los Saiyajin",
  3,3,1,
  {{"Gohan",{"Get to Dad! I'll keep Vegeta busy.","\302\241Ve por pap\303\241! Yo distraer\303\251 a Vegeta."}} ,
   {"Krillin",{"Goku, save your strength. I'll take the Spirit Bomb.","Goku, guarda tus fuerzas. Yo me encargo de la Genkidama."}} ,
   {"Goku",{"There's still energy in it. Krillin, throw it when you see an opening!","A\303\272n queda energ\303\255a. Krilin, \302\241l\303\241nzala cuando veas una abertura!"}} },
  {{"Krillin",{"It hit him!","\302\241Le dio!"}} ,
   {"Gohan",{"Did we get him...?","\302\277Lo derrotamos...?"}} ,
   {"Vegeta",{"Not... yet.","Todav\303\255a... no."}} },
  {{"Gohan",{"This time, we made it in time.","Esta vez llegamos a tiempo."}} },
  1000,200,3000,500},
 {"saiyan_16_last_giant",99,12,
  {"The last giant","El \303\272ltimo gigante"},
  {"Vegeta survives the Spirit Bomb. But the artificial moon still shines, and Gohan's tail has grown back.","Vegeta sobrevive a la Genkidama. Pero la luna artificial a\303\272n brilla, y la cola de Gohan ha vuelto a crecer."},
  {"Survive both giants' fury.","Sobrevive."},
  25,0,29,0,26,"Saga de los Saiyajin",
  3,2,1,
  {{"Vegeta",{"His tail... Gohan, look out!","Su cola... \302\241Gohan, cuidado!"}} ,
   {"Goku",{"Gohan... look up.","Gohan... mira hacia arriba."}} ,
   {"Krillin",{"The artificial moon is still there!","\302\241La luna artificial sigue ah\303\255!"}} },
  {{"Krillin",{"Gohan... he's breathing. He's alive.","Gohan... respira. Sigue vivo."}} ,
   {"Vegeta",{"I... can't get up.","No... puedo levantarme."}} },
  {{"Gohan",{"This time, we made it in time.","Esta vez llegamos a tiempo."}} },
  1000,200,3000,500},
 {"saiyan_17_let_him_live",99,13,
  {"Let him live","Dejarlo vivir"},
  {"Vegeta can barely move. Krillin holds Yajirobe's sword.","Vegeta apenas puede moverse. Krilin sostiene la espada de Yajirobe."},
  {"Let him go.","D\303\251jalo ir."},
  25,0,29,0,26,"Saga de los Saiyajin",
  7,5,0,
  {{"Krillin",{"After everything he did... we should finish this!","Despu\303\251s de todo lo que hizo... \302\241debemos acabar con esto!"}} ,
   {"Goku",{"Krillin... wait. Let him go.","Krilin... espera. D\303\251jalo ir."}} ,
   {"Krillin",{"Goku, think of Yamcha. Think of the others.","Goku, piensa en Yamcha. Piensa en los dem\303\241s."}} ,
   {"Goku",{"I haven't forgotten them. I'll face Vegeta again when we're stronger.","No los he olvidado. Volver\303\251 a enfrentarme a Vegeta cuando seamos m\303\241s fuertes."}} ,
   {"Krillin",{"You're asking a lot of us.","Nos est\303\241s pidiendo mucho."}} ,
   {"Goku",{"I know. This time, I'm asking for myself.","Lo s\303\251. Esta vez te lo pido por m\303\255."}} ,
   {"Krillin",{"All right. But be ready when he comes back.","Est\303\241 bien. Pero prep\303\241rate cuando vuelva."}} },
  {{"Gohan",{"Mr. Piccolo came from another planet. Vegeta called him a Namekian.","El se\303\261or Piccoro era de otro planeta. Vegeta lo llam\303\263 namekiano."}} ,
   {"Krillin",{"If they have Dragon Balls there too... maybe we can bring everyone back.","Si all\303\255 tambi\303\251n hay Esferas del Drag\303\263n... quiz\303\241 podamos traerlos de vuelta."}} ,
   {"Bulma",{"First we'll find that planet. Then we'll work out how to get there.","Primero encontraremos ese planeta. Despu\303\251s veremos c\303\263mo llegar."}} ,
   {"Gohan",{"Then I'm coming with you. I'm not giving up now.","Entonces voy con ustedes. No pienso rendirme ahora."}} ,
   {"Narrator",{"Earth still stands. The hope of bringing their friends back now lies on Namek.","La Tierra sigue en pie. La esperanza de recuperar a sus amigos apunta ahora hacia Namek."}} },
  {{0,{0,0}}},
  1000,200,3000,500},
 {"saiyan_05b_lookout_training",98,5,
  {"Meanwhile, at Kami's Lookout","Mientras tanto, en el Templo de Kami"},
  {"Earth's warriors gather at Kami's Lookout to prepare for the Saiyans.","Los guerreros de la Tierra se re\303\272nen en el Templo de Kami para prepararse contra los Saiyajin."},
  {"",""},
  25,0,27,0,5,"Saga de los Saiyajin",
  4,0,0,
  {{"Narrator",{"One year. That is all the time Earth has left before the Saiyans arrive.","Un a\303\261o. Es todo el tiempo que le queda a la Tierra antes de que lleguen los Saiyajin."}} ,
   {"Narrator",{"High above the world, at Kami's Lookout, Earth's warriors have gathered to train.","En lo alto del mundo, en el Templo de Kami, los guerreros de la Tierra se han reunido para entrenar."}} ,
   {"Narrator",{"Krillin, Yamcha, Tien, Chiaotzu and Yajirobe push past their limits under Kami and Mr. Popo.","Krilin, Yamcha, Tenshinhan, Chaozu y Yajirobe superan sus l\303\255mites bajo la gu\303\255a de Kami y Mr. Popo."}} ,
   {"Narrator",{"Meanwhile, at the end of Snake Way, Goku's own training has only just begun...","Mientras tanto, al final del Camino de la Serpiente, el entrenamiento de Goku apenas ha comenzado..."}} },
  {{0,{0,0}}},
  {{0,{0,0}}},
  0,0,0,0},
 {"saiyan_05c_king_kai",98,5,
  {"King Kai's planet","El planeta de Kaio-sama"},
  {"Goku trains with King Kai at the end of Snake Way.","Goku entrena con Kaio-sama al final del Camino de la Serpiente."},
  {"",""},
  0,3,208,0,7,"Saga de los Saiyajin",
  6,0,0,
  {{"Narrator",{"On a tiny planet in the Other World, where gravity is ten times Earth's, Goku trains with King Kai.","En un peque\303\261o planeta del Otro Mundo, con diez veces la gravedad de la Tierra, Goku entrena con Kaio-sama."}} ,
   {"Goku",{"Every step feels so heavy... Good. I can get stronger here.","Cada paso pesa much\303\255simo... Perfecto. Aqu\303\255 puedo hacerme m\303\241s fuerte."}} ,
   {"King Kai",{"Kaioken demands more from your body than you think. Don't push it recklessly.","El Kaioken exige m\303\241s de tu cuerpo de lo que crees. No lo fuerces sin pensar."}} ,
   {"Goku",{"I'll use it when I need it. What about the other technique?","Lo usar\303\251 cuando haga falta. \302\277Y esa otra t\303\251cnica?"}} ,
   {"King Kai",{"The Spirit Bomb gathers energy from the life around you. You need time and calm.","La Genkidama re\303\272ne energ\303\255a de la vida que te rodea. Necesitas tiempo y calma."}} ,
   {"Goku",{"Then I'll learn to find both in the middle of a fight.","Entonces aprender\303\251 a conseguir ambas cosas en plena pelea."}} },
  {{0,{0,0}}},
  {{0,{0,0}}},
  0,0,0,0},
 {"saiyan_06b_wish",98,6,
  {"A wish for Earth","Un deseo por la Tierra"},{"",""},{"",""},66,0,0,0,12,"Saga de los Saiyajin",1,0,0,
  {{"Roshi",{"Shenron, restore Goku to life. Earth needs him.","Shenlong, devuelve la vida a Goku. La Tierra lo necesita."}}},{{0}},{{0}},0,0,0,0},
 {"saiyan_06c_hurry",98,6,
  {"Hurry, Goku!","\302\241Apres\303\272rate, Goku!"},{"",""},{"",""},0,0,208,0,7,"Saga de los Saiyajin",2,0,0,
  {{"King Kai",{"They've arrived sooner than expected. Hurry!","Han llegado antes de lo previsto. \302\241Apres\303\272rate!"}},
   {"Goku",{"Hold on a little longer! I'm coming!","\302\241Resistan un poco m\303\241s! \302\241Ya voy!"}}},{{0}},{{0}},0,0,0,0}

,
 {"saiyan_06d_pendulum_saiyans",0,7,
 {"Saiyans from the past","Los Saiyajin del pasado"},
 {"Kami's next trial takes the warriors to the ruins of a distant world. Two Saiyans are waiting, and this time teamwork is their only way home.","La siguiente prueba de Kami lleva a los guerreros a las ruinas de un mundo lejano. Dos Saiyajin los esperan; solo luchando juntos podr\303\241n regresar."},
 {"Defeat Shorty and Scarface. Protect your teammates.","Derrota a Shorty y Scarface. Protege a tus compa\303\261eros."},
 25,0,323,0,15,"Saga de los Saiyajin",5,3,0,
 {{"Krillin",{"Where did the Lookout go? Is this really another planet?","\302\277D\303\263nde est\303\241 el Templo? \302\277De verdad estamos en otro planeta?"}},
  {"Yamcha",{"Stay together. I don't like those two watching us.","Sigamos juntos. No me gusta c\303\263mo nos miran esos dos."}},
  {"Shorty",{"Look at this! Weaklings came all this way to die.","\302\241Mira esto! Unos debiluchos vinieron hasta aqu\303\255 para morir."}},
  {"Scarface",{"Don't finish them too quickly. Let them fight back.","No acabes con ellos tan deprisa. Deja que se defiendan."}},
  {"Tenshinhan",{"Cover each other. We didn't come here to run away!","Cubramos nuestras espaldas. \302\241No vinimos a huir!"}}},
 {{"Krillin",{"We did it... but I could barely keep up with them!","Lo logramos... \302\241pero apenas pod\303\255a seguirles el ritmo!"}},
  {"Tenshinhan",{"Remember that feeling. The Saiyans coming to Earth will be stronger.","Recuerden esta sensaci\303\263n. Los Saiyajin que vienen a la Tierra ser\303\241n m\303\241s fuertes."}},
  {"Yamcha",{"Then we keep training. Next time, none of us fights alone.","Entonces seguiremos entrenando. La pr\303\263xima vez, nadie luchar\303\241 solo."}}},
 {{0}},1500,300,3500,600}
};



static const unsigned char stSagaFinalized[8]={1,0,0,0,0,0,0,0};
static int ST_SagaFirst(int saga){int i;for(i=0;i<22;i++)if(stChapters[i].saga==saga)return i;return -1;}
static int ST_SagaChapterCount(int saga){int i,n=0;for(i=0;i<22;i++)if(stChapters[i].saga==saga)n++;return n;}
static int ST_SagaCanOpen(int saga,unsigned completed){unsigned need;if(saga<0||saga>=8)return 0;need=(1u<<saga)-1u;return (completed&need)==need;}
static int ST_SagaCleared(int saga,int finalized,const unsigned*progress){int i,n=0;if(!finalized||!progress)return 0;for(i=0;i<22;i++)if(stChapters[i].saga==saga){n++;if(!progress[i])return 0;}return n>0;}
static int ST_SagaNextChapter(int chapter,int delta){int i,best=-1,wrap=-1,seq;if(chapter<0||chapter>=22)return 0;seq=stChapters[chapter].sequence;for(i=0;i<22;i++)if(stChapters[i].saga==stChapters[chapter].saga){int n=stChapters[i].sequence;if(wrap<0||(delta>0?n<stChapters[wrap].sequence:n>stChapters[wrap].sequence))wrap=i;if((delta>0?n>seq:n<seq)&&(best<0||(delta>0?n<stChapters[best].sequence:n>stChapters[best].sequence)))best=i;}return best>=0?best:wrap>=0?wrap:chapter;}
# 372 "port/include/mod_story.h"
typedef struct StActor {const char *name;int chara,costume,team,flags;} StActor;
typedef struct StCast {
 int count;StActor actor[16];
 int carried,carrier;
 int bridgeCount;StLine bridge[2];
 int arriving;
 const char *leavesCanon[2];
 int noIntroCompanion;
 int noLeaves;
 int canonLeadDown;
 unsigned introShow,canonShow,altShow;
 unsigned showDown;
 unsigned endDown;
 int canonRivalUp;
 unsigned endHide;
 unsigned departMask;
} StCast;
static const StCast stCasts[22]={


 {2,{{"Piccolo",22,1,0,0},{"Raditz",77,0,1,0}},-1,-1,0,{{0,{0,0}}},-1,{"Raditz leaves.","Raditz se marcha."}},
 {5,{{"Goku",0,2,0,0},{"Krillin",25,1,0,0},{"Raditz",77,0,1,0},{"Gohan",13,3,1,1},{"Piccolo",22,1,1,1}},
  3,2,2,
  {{"Piccolo",{"For once, your problem is mine too. We'll need two against one.","Por una vez, tu problema tambi\303\251n es el m\303\255o. Vamos a necesitar dos contra uno."}},
   {"Goku",{"We get Gohan back first. Everything else can wait.","Recuperamos a Gohan primero. Lo dem\303\241s puede esperar."}}},
  4,

  {"Raditz takes Gohan away.","Raditz se lleva a Gohan."}},


 {5,{{"Goku",0,3,0,0},{"Piccolo",22,0,0,0},{"Raditz",77,0,1,0},{"Gohan",13,3,1,1},{"Krillin",25,1,0,1}},
  3,-1,0,{{0,{0,0}}},-1,{0,0},1,1,1,0,0x10u},


 {3,{{"Piccolo",22,1,0,0},{"Gohan",13,0,1,0},{"Sleeping Gohan",13,0,0,1}},
  -1,-1,0,{{0,{0,0}}},-1,{0,0},1,1,0,0x0u,0x4u,0x4u,0x0u,0x4u,0,0x2u} ,
 {2,{{"Gohan",13,0,0,0},{"Piccolo",22,1,1,0}},
  -1,-1,0,{{0,{0,0}}},-1,{0,0},1,1,0,0x0u,0x0u,0x0u,0x0u,0x0u,0,0x0u} ,

 {13,{{"Krillin",25,1,0,0},{"Yamcha",26,1,0,0},{"Tenshinhan",27,1,0,0},{"Chaozu",28,1,0,0},{"Yajirobe",301,0,0,0},{"Krillin's double",25,1,1,0},{"Yamcha's double",26,1,1,0},{"Tien's double",27,1,1,0},{"Chiaotzu's double",28,1,1,0},{"Yajirobe's double",301,0,1,0},{"Roshi",66,0,0,1},{"Kami",280,0,0,1},{"Mr. Popo",187,0,0,1}},
  -1,-1,0,{{0,{0,0}}},-1,{0,0},1,1,0,0x1800u,0x1800u,0x1800u,0x0u,0x0u,0,0x0u} ,



 {15,{{"Tenshinhan",27,1,0,0},{"Yamcha",26,1,0,1|2},{"Krillin",25,1,0,1|2},{"Piccolo",22,0,0,1|2},{"Gohan",13,0,0,1|2},{"Chaozu",28,1,0,1|2},{"Goku",0,0,0,1|2},{"Saibaman",79,0,1,0},{"Nappa",80,0,1,1|2},{"Vegeta",29,0,1,1},
  {"Saibaman 2",79,0,1,1|2},{"Saibaman 3",79,0,1,1|2},{"Saibaman 4",79,0,1,1|2},{"Yamcha Saibaman",79,0,1,1|2},{"Saibaman 5",79,0,1,1|2}},
  -1,-1,0,{{0,{0,0}}},-1,{"Goku and Vegeta leave for a place where no one else will get caught in their fight.","Goku y Vegeta se alejan hacia un lugar donde nadie m\303\241s quede atrapado en su pelea."},1,0,0,0x33eu,0x214u,0x0u,0x0u,0x0u,0,0x0u,0x240u} ,
 {7,{{"Yamcha",26,1,0,0},{"Krillin",25,1,0,1},{"Piccolo",22,1,0,1},{"Gohan",13,0,0,1},{"Saibaman",79,0,1,0},{"Vegeta",29,0,1,1},{"Nappa",80,0,1,1}},
  -1,-1,0,{{0,{0,0}}},-1,{0,0},1,1,0,0x6eu,0xeu,0x2u,0x0u,0x0u,0,0x0u} ,
 {7,{{"Tenshinhan",27,0,0,0},{"Chaozu",28,0,0,0},{"Krillin",25,1,0,0},{"Piccolo",22,1,0,0},{"Gohan",13,0,0,0},{"Nappa",80,0,1,0},{"Vegeta",29,0,1,1}},
  -1,-1,0,{{0,{0,0}}},-1,{0,0},1,1,0,0x40u,0x0u,0x0u,0x0u,0x0u,1,0x0u} ,
 {5,{{"Piccolo",22,1,0,0},{"Krillin",25,1,0,0},{"Gohan",13,0,0,0},{"Nappa",80,0,1,0},{"Vegeta",29,0,1,1}},
  -1,-1,0,{{0,{0,0}}},-1,{0,0},1,1,0,0x10u,0x0u,0x0u,0x0u,0x0u,1,0x0u} ,
 {5,{{"Goku",0,0,0,0},{"Gohan",13,0,0,1},{"Krillin",25,1,0,1},{"Nappa",80,0,1,0},{"Vegeta",29,0,1,1}},
  -1,-1,0,{{0,{0,0}}},-1,{0,0},1,1,0,0x16u,0x10u,0x0u,0x0u,0x0u,0,0x0u} ,



 {5,{{"Goku",0,0,0,0},{"Gohan",13,0,0,1|2},{"Krillin",25,1,0,1|2},{"Yajirobe",301,0,0,1},{"Vegeta",29,0,1,0}},
  -1,-1,0,{{0,{0,0}}},-1,{0,0},1,1,0,0x0u,0xeu,0x0u,0x0u,0x0u,0,0x0u} ,
 {2,{{"Goku",0,0,0,0},{"Vegeta",30,0,1,0}},
  -1,-1,0,{{0,{0,0}}},-1,{0,0},1,1,1,0x0u,0x0u,0x0u,0x0u,0x0u,1,0x0u} ,
 {5,{{"Gohan",13,0,0,0},{"Krillin",25,1,0,0},{"Goku",0,0,0,1},{"Yajirobe",301,0,0,1},{"Vegeta",30,0,1,0}},
  -1,-1,0,{{0,{0,0}}},-1,{0,0},1,1,0,0xcu,0xcu,0x4u,0x4u,0x0u,1,0x0u} ,
 {4,{{"Gohan",13,0,0,0},{"Krillin",25,1,0,1},{"Goku",0,0,0,1},{"Vegeta",29,0,1,0}},
  -1,-1,0,{{0,{0,0}}},-1,{0,0},1,1,0,0x6u,0x2u,0x2u,0x4u,0x0u,1,0x0u} ,
 {5,{{"Krillin",25,1,0,0},{"Vegeta",29,0,1,0},{"Great Ape Gohan",180,0,1,0},{"Goku",0,0,0,1},{"Gohan",13,0,0,1}},
  -1,-1,0,{{0,{0,0}}},-1,{0,0},1,1,0,0x8u,0x10u,0x10u,0x18u,0x0u,0,0x4u} ,
 {4,{{"Krillin",25,1,0,0},{"Vegeta",29,0,1,0},{"Goku",0,0,0,1},{"Gohan",13,0,0,1}},
  -1,-1,0,{{0,{0,0}}},-1,{0,0},1,1,0,0x4u,0xcu,0x0u,0x4u,0x0u,1,0x0u} ,
 {7,{{"Krillin",25,1,0,0},{"Yamcha",26,1,0,0},{"Tenshinhan",27,1,1,0},{"Chaozu",28,1,1,0},{"Yajirobe",301,0,1,0},{"Kami",280,0,0,1},{"Mr. Popo",187,0,0,1}},
  -1,-1,0,{{0,{0,0}}},-1,{0,0},1,1,0,0x60u,0x60u,0x60u,0x0u,0x0u,0,0x0u,0x0u} ,
 {2,{{"Goku",0,0,0,0},{"King Kai",208,0,1,0}},
  -1,-1,0,{{0,{0,0}}},-1,{0,0},1,1,0,0x0u,0x0u,0x0u,0x0u,0x0u,0,0x0u,0x0u} ,
 {2,{{"Roshi",66,0,0,0},{"Offscreen",0,0,1,1}},-1,-1,0,{{0}},-1,{0,0},1,1},
 {2,{{"Goku",0,0,0,0},{"King Kai",208,0,1,0}},-1,-1,0,{{0}},-1,{0,0},1,1}

,
 {7,{{"Krillin",25,1,0,0},{"Yamcha",26,1,0,0},{"Tenshinhan",27,1,0,0},{"Chaozu",28,1,0,0},{"Yajirobe",301,0,0,0},{"Shorty",323,0,1,0},{"Scarface",324,0,1,0}},
 -1,-1,0,{{0}},-1,{0,0},1,1}
};




static const int stChapterPower[22][16]={
 {322,1500,-1,-1,-1},
 {334,206,1500,-1,-1},
 {416,408,1500,-1,-1},




 {408,-1,-1,-1,-1,-1,-1,-1,-1,-1},
 {981,3500,-1,-1,-1,-1,-1,-1,-1,-1},
 {1770,1480,1830,610,970,1770,1480,1830,610,970},
 {1830,1480,1770,3500,981,610,8000,1200,4000,18000,1200,1200,1200,1200,1200},
 {-1,-1,-1,-1,-1,-1,-1,-1,-1,-1},
 {-1,-1,-1,-1,-1,-1,-1,-1,-1,-1},
 {-1,-1,-1,-1,-1,-1,-1,-1,-1,-1},
 {-1,-1,-1,-1,-1,-1,-1,-1,-1,-1},
 {8000,981,1770,970,18000,-1,-1,-1,-1,-1},
 {-1,-1,-1,-1,-1,-1,-1,-1,-1,-1},
 {-1,-1,-1,-1,-1,-1,-1,-1,-1,-1},
 {-1,-1,-1,-1,-1,-1,-1,-1,-1,-1},
 {-1,-1,-1,-1,-1,-1,-1,-1,-1,-1},
 {-1,-1,-1,-1,-1,-1,-1,-1,-1,-1},
 {1770,1480,1830,610,970,-1,-1,-1,-1,-1},
 {-1,-1,-1,-1,-1,-1,-1,-1,-1,-1}

,
{0},
{0},
 {1770,1480,1830,610,970,800,800}
};





typedef struct StPunchArmor {int chapter;unsigned attackers,rivals;} StPunchArmor;
static const StPunchArmor stPunchArmor[]={
 {0,0x1u,0x2u},
 {1,0x3u,0x4u},
 {2,0x3u,0x4u},
 {3,0x1u,0x2u},
 {4,0x1u,0x2u},
 {6,0x3fu,0x100u},
 {11,0xeu,0x10u}
};

static int ST_PunchArmorForm(int chapter,int byChara){return !(chapter==11&&byChara==180);}
static int ST_PunchArmor(int chapter,int byCast,int atCast){
 unsigned i;
 if(byCast<0||byCast>=16||atCast<0||atCast>=16)return 0;
 for(i=0;i<sizeof(stPunchArmor)/sizeof(stPunchArmor[0]);i++)
  if(stPunchArmor[i].chapter==chapter)return (stPunchArmor[i].attackers>>byCast&1u)&&(stPunchArmor[i].rivals>>atCast&1u);
 return 0;
}

static const char *const stFailText[2][2]={{"Earth still needs you. Try again.","La Tierra a\303\272n te necesita. Vuelve a intentarlo."},{"Retry chapter.","Reintentar el cap\303\255tulo."}};
static const char *const stLeaves[2]={"Raditz leaves.","Raditz se marcha."};




enum { ST_SET_INTRO, ST_SET_CANON, ST_SET_ALT, ST_SET_COMBAT, ST_SET_LEAVES, ST_SET_BRIDGE, ST_SET_LEAVES_ALT,
       ST_SET_EVENT0 };
# 528 "port/include/mod_story.h"
enum { ST_CUE_TIME, ST_CUE_RIVAL_HP, ST_CUE_PLAYER_HP };

typedef struct StCue {int kind,value;StLine line;} StCue;
typedef struct StScene {const char *rivalSpeaker;int canonFirst,cueCount;StCue cue[8];} StScene;
static const StScene stScenes[22]={
 {"Raditz",1,2,{

  {ST_CUE_TIME,6,{"Raditz",{"You're wasting my time. I'm looking for Kakarot.","No me hagas perder el tiempo. Estoy buscando a Kakarotto."}}},

  {ST_CUE_PLAYER_HP,50,{"Raditz",{"You can't stop me with attacks like that.","No vas a detenerme con ataques as\303\255."}}},
                                                                                 }},
 {"Raditz",0,4,{

  {ST_CUE_TIME,5,{"Raditz",{"You brought a friend, Kakarot? It won't help.","\302\277Trajiste a un amigo, Kakarotto? No les servir\303\241."}}},
  {ST_CUE_RIVAL_HP,60,{"Krillin",{"Goku, we need to catch his tail!","\302\241Goku, tenemos que agarrarle la cola!"}}},
  {ST_CUE_PLAYER_HP,50,{"Raditz",{"You would rather die than stand with your own people?","\302\277Prefieres morir antes que unirte a los tuyos?"}}},
  {ST_CUE_RIVAL_HP,30,{"Goku",{"Krillin, now! Don't let him get away!","\302\241Krilin, ahora! No dejes que escape!"}}}}},
 {"Raditz",0,3,{

  {ST_CUE_TIME,8,{"Piccolo",{"His armor is tough. Keep him busy while I line up the shot.","Su armadura es resistente. Distr\303\241elo mientras apunto."}}},
  {ST_CUE_TIME,16,{"Goku",{"I'll hold him still. Take your shot when you're ready.","Yo lo sujetar\303\251. Dispara cuando tengas una oportunidad."}}},
  {ST_CUE_RIVAL_HP,70,{"Raditz",{"You think I'll let you aim that attack at me?","\302\277Crees que voy a dejar que apuntes ese ataque contra m\303\255?"}}},}},
 {"Gohan",0,1,{
  {ST_CUE_TIME,12,{"Piccolo",{"Gohan, come back to your senses!","\302\241Gohan, vuelve en ti!"}} }}},
 {"Piccolo",0,2,{
  {ST_CUE_TIME,6,{"Piccolo",{"Good. Now dodge the next one.","Bien. Ahora esquiva el siguiente."}} },
  {ST_CUE_RIVAL_HP,60,{"Gohan",{"I did it!","\302\241Lo logr\303\251!"}} }}},
 {"Krillin's double",0,0,{{0}}},
 {"Nappa",0,4,{
  {ST_CUE_TIME,1,{"Tenshinhan",{"I'll take the first one!","\302\241Yo me encargo del primero!"}} },
  {ST_CUE_RIVAL_HP,90,{"Chaozu",{"Tien, I can't hold him much longer!","\302\241Tenshinhan, no podr\303\251 aguantarlo mucho m\303\241s!"}} },
  {ST_CUE_RIVAL_HP,85,{"Piccolo",{"Gohan, stay behind me!","\302\241Gohan, qu\303\251date detr\303\241s de m\303\255!"}} },
  {ST_CUE_RIVAL_HP,45,{"Gohan",{"Dad made it! He's here!","\302\241Pap\303\241 lleg\303\263! \302\241Est\303\241 aqu\303\255!"}} }}},
 {"Saibaman",0,0,{{0}}},
 {"Nappa",0,2,{
  {ST_CUE_RIVAL_HP,90,{"Chaozu",{"Tien, I can't hold him much longer!","\302\241Tenshinhan, no podr\303\251 aguantarlo mucho m\303\241s!"}} },
  {ST_CUE_RIVAL_HP,85,{"Piccolo",{"Gohan, stay behind me!","\302\241Gohan, qu\303\251date detr\303\241s de m\303\255!"}} }}},
 {"Nappa",0,2,{
  {ST_CUE_RIVAL_HP,55,{"Gohan",{"Dad made it! He's here!","\302\241Pap\303\241 lleg\303\263! \302\241Est\303\241 aqu\303\255!"}} },
  {ST_CUE_RIVAL_HP,50,{"Nappa",{"He won't make it in time.","No llegar\303\241 a tiempo."}} }}},
 {"Nappa",0,0,{{0}}},
 {"Vegeta",0,0,{{0}}},
 {"Vegeta",0,0,{{0}}},
 {"Vegeta",0,0,{{0}}},
 {"Vegeta",0,0,{{0}}},
 {"Vegeta",0,0,{{0}}},
 {"Vegeta",0,0,{{0}}},
 {"Tenshinhan",0,0,{{0}}},
 {"King Kai",0,0,{{0}}}

,
{0},
{0},
 {"Shorty",0,3,{
 {ST_CUE_TIME,8,{"Shorty",{"You call that a team? You're getting in each other's way!","\302\277Eso es un equipo? \302\241No hacen m\303\241s que estorbarse!"}}},
 {ST_CUE_RIVAL_HP,50,{"Tenshinhan",{"They can be hurt. Keep the pressure on together!","Podemos herirlos. \302\241Mantengamos la presi\303\263n entre todos!"}}},
 {ST_CUE_PLAYER_HP,40,{"Yamcha",{"Don't let them separate us! Cover Krillin!","\302\241No dejen que nos separen! \302\241Cubran a Krilin!"}}}}}
};






enum { ST_EVENT_GOHAN = 1, ST_EVENT_BEAM = 2, ST_EVENT_SCENE = 3, ST_EVENT_MOON = 4 };





enum { ST_TRIG_RIVAL_HP, ST_TRIG_RIVAL_PCT, ST_TRIG_TIME, ST_TRIG_AFTER };
# 607 "port/include/mod_story.h"
typedef struct StEvent {int threshold,kind,lineCount,switchCast;StLine line[6];
 int trigger,autoStart,damage;unsigned killMask,removeMask,showMask;int canon,switchToLead;
 int transformCast,transformTo;

 unsigned enterMask,exitMask;
 int handTo;
 int refill;
 int koAlt;


 int altCount;StLine alt[2];
 int attackCast,attackTech,attackTarget,counterCast,counterTech,chargeCast;

 int checkpoint;
 int choreo;
 int helperCast;
} StEvent;






typedef struct StEvents {int count;StEvent event[16];} StEvents;
static const StEvents stEvents[22]={


 {1,{{60,ST_EVENT_SCENE,2,-1,
   {{"Piccolo",{"I only need one opening. I'll find it.","Solo necesito una abertura. La encontrar\303\251."}},
   {"Piccolo",{"I hit him clean... and he barely moved.","\302\241Le di de lleno... y apenas retrocedi\303\263!"}}},
   ST_TRIG_RIVAL_PCT,0,0,0x0u,0x0u,0x0u,0,0,0,0,0x0u,0x0u,0,0,0,0,{{0,{0,0}}},1,2,2,0,0,1}}},
 {0},
 {3,{{20000,ST_EVENT_GOHAN,4,-1,
   {{"Gohan",{"Get away from my dad!","\302\241Al\303\251jate de mi pap\303\241!"}},
   {"Raditz",{"What...? That power came from the boy?","\302\277Qu\303\251...? \302\277Ese poder sali\303\263 del ni\303\261o?"}},
   {"Goku",{"Gohan, get back to safety!","\302\241Gohan, ponte a salvo!"}},
   {"Piccolo",{"He got him! Goku, don't let him recover.","\302\241Lo alcanz\303\263! Goku, no le des tiempo para recuperarse."}}, }},
     {10000,ST_EVENT_BEAM,4,0,
   {{"Goku",{"Piccolo, now!","\302\241Piccoro, ahora!"}},
   {"Piccolo",{"The shot will go through you too!","\302\241El ataque te atravesar\303\241 tambi\303\251n!"}},
   {"Goku",{"Do it! I'm not letting him go.","\302\241Hazlo! No voy a soltarlo."}},
   {"Raditz",{"Kakarot! You'll die with me!","\302\241Kakarotto! \302\241Vas a morir conmigo!"}}, },
   ST_TRIG_RIVAL_HP,0,0,0,0,0,1},
 {80,ST_EVENT_SCENE,6,-1,
  {{"Goku",{"I've got your tail! Piccolo, get ready!","Tengo tu cola. Piccoro, preparate."}},
   {"Raditz",{"Please, Kakarot! I'll leave this planet. I swear!","Por favor, Kakarotto. Dejare este planeta. Lo juro."}},
   {"Goku",{"You promise you won't hurt anyone else?","Prometes no hacerle dano a nadie mas?"}},
   {"Piccolo",{"Don't let go! He's lying to you!","No lo sueltes. Te esta mintiendo."}},
   {"Raditz",{"You fool! You should never have trusted me!","Necio. Nunca debiste confiar en mi."}},
   {"Goku",{"Gohan... stay back!","Gohan... alejate."}}},
  ST_TRIG_RIVAL_PCT}}}
,

 {2,{{1,ST_EVENT_SCENE,1,-1,
   {{"Piccolo",{"Gohan...? The moon is making him transform!","\302\277Gohan...? \302\241La luna lo est\303\241 transformando!"}} },
   ST_TRIG_TIME,1,0,0x0u,0x0u,0x0u,0,0,1,180},
  {45,ST_EVENT_MOON,2,-1,
   {{"Piccolo",{"I have to stop this before he hurts himself.","Tengo que detenerlo antes de que se haga da\303\261o."}} ,
   {"Piccolo",{"I won't let that tail put anyone in danger again.","No dejar\303\251 que esa cola vuelva a poner a nadie en peligro."}} },
   ST_TRIG_RIVAL_PCT,0,0,0x0u,0x0u,0x0u,1,0}}},
 {1,{{30,ST_EVENT_SCENE,2,-1,
   {{"Piccolo",{"Enough holding back. Show me what this year has made of you!","Basta de contenerte. \302\241Mu\303\251strame en qu\303\251 te ha convertido este a\303\261o!"}} ,
   {"Gohan",{"Here I come, Mr. Piccolo!","\302\241All\303\241 voy, se\303\261or Piccoro!"}} },
   ST_TRIG_RIVAL_PCT,1,0,0x0u,0x0u,0x0u,1,0,0,0,0x0u,0x0u,0,0,0,0,{{0,{0,0}}},1,-1,2,0,0,0,0,6,0}}},
 {1,{{10,ST_EVENT_SCENE,4,-1,
   {{"Mr. Popo",{"Don't chase your double. Cover the fighter beside you.","No persigan a su doble. Protejan a quien tienen al lado."}} ,
   {"Krillin",{"Mine already knows what I'm about to do!","\302\241El m\303\255o ya sabe lo que voy a hacer!"}} ,
   {"Yamcha",{"Then let's change the rhythm.","Entonces cambiemos el ritmo."}} ,
   {"Tenshinhan",{"Together, now!","\302\241Ahora, juntos!"}} },
   ST_TRIG_TIME,0,0,0x0u,0x0u,0x0u,0,0}}},


 {11,{{40,ST_EVENT_SCENE,5,-1,
   {{"Vegeta",{"Stay down.","No te levantes."}} ,
   {"Krillin",{"Vegeta just killed one of his own...","Vegeta acaba de matar a uno de los suyos..."}} ,
   {"Yamcha",{"Stay back, Krillin. I've got this one.","Krilin, qu\303\251date atr\303\241s. Yo me encargo."}} ,
   {"Krillin",{"Don't let your guard down!","\302\241No te conf\303\255es!"}} ,
   {"Yamcha",{"I can handle one Saibaiman.","Puedo con un Saibaiman."}} },
   ST_TRIG_RIVAL_PCT,0,0,0x0u,0x80u,0x206u,0,0,0,0,0x2002u,0x1u,2,0,0,0,{{0}},10,2,8,0,0,10,0,5},
  {25,ST_EVENT_SCENE,4,-1,
   {{"Yamcha",{"Was that all?","\302\277Eso era todo?"}} ,
   {"Krillin",{"Yamcha, let go! It's going to blow!","\302\241Yamcha, su\303\251ltalo! \302\241Va a explotar!"}} ,
   {"Krillin",{"Yamcha! Everyone, get back!","\302\241Yamcha! \302\241Al\303\251jense todos!"}} ,
   {"Piccolo",{"Gohan, behind me!","\302\241Gohan, detr\303\241s de m\303\255!"}} },
   ST_TRIG_RIVAL_PCT,0,0,0x2u,0x2000u,0x1cu,0,0,0,0,0x5c0cu,0x0u,3,0,1,2,{{"Yamcha",{"I almost let my guard down. Thanks for the warning.","Casi me conf\303\255o. Gracias por avisarme."}} ,{"Krillin",{"Next time, we celebrate after it stops moving.","La pr\303\263xima vez, lo celebramos cuando deje de moverse."}} },14,4,2,0,0,0,0,1},
  {30,ST_EVENT_SCENE,5,-1,
   {{"Gohan",{"I didn't see it coming...","No lo vi venir..."}} ,
   {"Piccolo",{"That's why you keep your eyes on it.","Por eso no debes apartar la mirada."}} ,
   {"Nappa",{"Is that all you can do?","\302\277Eso es todo lo que pueden hacer?"}} ,
   {"Tenshinhan",{"My arm...! Chiaotzu, stay back!","Mi brazo...! Chaozu, no te acerques!"}} ,
   {"Chaozu",{"Tenshinhan!","\302\241Tenshinhan!"}} },
   ST_TRIG_RIVAL_PCT,0,0,0x0u,0x7c80u,0x130u,0,0,0,0,0x131u,0x0u,1,0},
  {80,ST_EVENT_SCENE,4,-1,
   {{"Chaozu",{"I'm holding him, Tien. Do it now!","\302\241Lo tengo sujeto, Tenshinhan! \302\241Hazlo ahora!"}} ,
   {"Tenshinhan",{"Chiaotzu, no! Let him go!","\302\241Chaozu, no! \302\241Su\303\251ltalo!"}} ,
   {"Chaozu",{"Thank you for always standing by me.","Gracias por estar siempre a mi lado."}} ,
   {"Krillin",{"He's still standing...","Sigue en pie..."}} },
   ST_TRIG_RIVAL_PCT,0,3000,0x0u,0x20u,0x0u,0,0,0,0,0x0u,0x0u,0,0,2,2,{{"Tenshinhan",{"We did it! Chiaotzu, stay with me.","\302\241Lo conseguimos! Chaozu, qu\303\251date conmigo."}} ,{"Nappa",{"No... I couldn't have lost to them.","No... No puedo haber perdido contra ellos."}} },6,4,9,0,0,0,1,1},
  {60,ST_EVENT_SCENE,4,-1,
   {{"Tenshinhan",{"I won't let this end here!","\302\241No dejar\303\251 que esto termine aqu\303\255!"}} ,
   {"Piccolo",{"Tien, don't use all your strength!","\302\241Tenshinhan, no uses toda tu fuerza!"}} ,
   {"Tenshinhan",{"This is for Chiaotzu... and everyone still standing!","\302\241Esto es por Chaozu... y por todos los que siguen en pie!"}} ,
   {"Nappa",{"Even that couldn't bring me down.","Ni siquiera eso pudo derribarme."}} },
   ST_TRIG_RIVAL_PCT,0,6000,0x1u,0x0u,0x0u,0,0,0,0,0x0u,0x0u,4,0,2,2,{{"Nappa",{"No... I couldn't have lost to them.","No... No puedo haber perdido contra ellos."}} ,{"Narrator",{"Alternate victory. This outcome changes what happened in this encounter.","Victoria alternativa. Este desenlace cambia lo ocurrido en este encuentro."}} },1,4,9,0,0,0},
  {2,ST_EVENT_SCENE,5,-1,
   {{"Krillin",{"Goku will come. We just have to hold on a little longer.","Goku vendr\303\241. Solo tenemos que resistir un poco m\303\241s."}} ,
   {"Vegeta",{"Kakarot... Very well. I'll give him three hours.","Kakarotto... Muy bien. Le dar\303\251 tres horas."}} ,
   {"Nappa",{"And if he doesn't come?","\302\277Y si no aparece?"}} ,
   {"Vegeta",{"Then finish them. I won't wait any longer.","Entonces acaba con ellos. No esperar\303\251 m\303\241s."}} ,
   {"Narrator",{"Three hours later...","Tres horas despu\303\251s..."}} },
   ST_TRIG_AFTER,1,0,0x0u,0x0u,0x200u,0,0,0,0,0x0u,0x0u,0,0},
  {50,ST_EVENT_SCENE,4,-1,
   {{"Piccolo",{"Krillin, distract him. Gohan, wait for my signal.","Krilin, distr\303\241elo. Gohan, espera mi se\303\261al."}} ,
   {"Gohan",{"I...","Yo..."}} ,
   {"Nappa",{"You thought I'd leave my tail unguarded?","\302\277Cre\303\255an que dejar\303\255a mi cola desprotegida?"}} ,
   {"Piccolo",{"Fall back!","\302\241Retrocedan!"}} },
   ST_TRIG_RIVAL_PCT,0,0,0x0u,0x0u,0x0u,0,0,0,0,0x0u,0x0u,0,0,2,2,{{"Gohan",{"Mr. Piccolo! We're still here!","\302\241Se\303\261or Piccoro! \302\241Seguimos aqu\303\255!"}} ,{"Piccolo",{"And we will be if we keep our guard up.","Y seguiremos si no bajamos la guardia."}} }},
  {40,ST_EVENT_SCENE,5,-1,
   {{"Gohan",{"Mr. Piccolo! Why...?","\302\241Se\303\261or Piccoro! \302\277Por qu\303\251...?"}} ,
   {"Piccolo",{"Because I wasn't going to let it hit you.","Porque no iba a dejar que te alcanzara."}} ,
   {"Gohan",{"Don't go...","No se vaya..."}} ,
   {"Piccolo",{"Keep going, Gohan.","Sigue adelante, Gohan."}} ,
   {"Gohan",{"Mr. Piccolo!","\302\241Se\303\261or Piccoro!"}} },
   ST_TRIG_RIVAL_PCT,0,0,0x8u,0x0u,0x0u,0,0,0,0,0x0u,0x0u,5,0,2,2,{{"Gohan",{"Mr. Piccolo! We're still here!","\302\241Se\303\261or Piccoro! \302\241Seguimos aqu\303\255!"}} ,{"Piccolo",{"And we will be if we keep our guard up.","Y seguiremos si no bajamos la guardia."}} },9,2,5,0,0,0},
  {2,ST_EVENT_SCENE,6,-1,
   {{"Krillin",{"Without Piccolo, the Dragon Balls are gone too.","Sin Piccoro, las Esferas del Drag\303\263n tambi\303\251n desaparecen."}} ,
   {"Gohan",{"I'll never forgive you!","\302\241No te lo perdonar\303\251!"}} ,
   {"Goku",{"Gohan... Krillin... tell me who else fell.","Gohan... Krilin... d\303\255ganme qui\303\251nes m\303\241s cayeron."}} ,
   {"Krillin",{"Yamcha, Tien, Chiaotzu... Piccolo saved Gohan.","Yamcha, Tenshinhan, Chaozu... Piccoro salv\303\263 a Gohan."}} ,
   {"Goku",{"I'm sorry. I'm here now.","Perd\303\263nenme. Ya estoy aqu\303\255."}} ,
   {"Nappa",{"So you're Kakarot. Let's see what you can do.","As\303\255 que t\303\272 eres Kakarotto. Veamos qu\303\251 sabes hacer."}} },
   ST_TRIG_AFTER,1,0,0x0u,0x0u,0x0u,0,0,0,0,0x40u,0x14u,7,0,0,0,{{0,{0,0}}},5,4,9,0,0,5,1},
  {75,ST_EVENT_SCENE,1,-1,
   {{"Vegeta",{"Over eight thousand...!","\302\241M\303\241s de ocho mil...!"}}},
   ST_TRIG_RIVAL_PCT,0,0,0x0u,0x0u,0x214u,0,0,0,0,0x0u,0x0u,0,0},
  {10000,ST_EVENT_SCENE,3,-1,
   {{"Vegeta",{"Nappa, stop! You're no match for him!","\302\241Nappa, detente! \302\241No puedes con \303\251l!"}} ,
   {"Nappa",{"Then I'll finish those two first!","\302\241Entonces acabar\303\251 primero con esos dos!"}} ,
   {"Goku",{"You won't touch them! Kaioken!","\302\241No les pondr\303\241s una mano encima! \302\241Kaioken!"}} },
   ST_TRIG_RIVAL_HP,1,1000000,0x0u,0x0u,0x0u,1,0,0,0,0x0u,0x0u,0,0,0,0,{{0,{0,0}}},7,3,9,0,0,0}}},
 {1,{{25,ST_EVENT_SCENE,4,-1,
   {{"Yamcha",{"Was that all?","\302\277Eso era todo?"}} ,
   {"Krillin",{"Yamcha, let go! It's going to blow!","\302\241Yamcha, su\303\251ltalo! \302\241Va a explotar!"}} ,
   {"Krillin",{"Yamcha! Everyone, get back!","\302\241Yamcha! \302\241Al\303\251jense todos!"}} ,
   {"Piccolo",{"Gohan, behind me!","\302\241Gohan, detr\303\241s de m\303\255!"}} },
   ST_TRIG_RIVAL_PCT,0,0,0x1u,0x10u,0xeu,1,0}}},
 {2,{{75,ST_EVENT_SCENE,4,-1,
   {{"Chaozu",{"I'm holding him, Tien. Do it now!","\302\241Lo tengo sujeto, Tenshinhan! \302\241Hazlo ahora!"}} ,
   {"Tenshinhan",{"Chiaotzu, no! Let him go!","\302\241Chaozu, no! \302\241Su\303\251ltalo!"}} ,
   {"Chaozu",{"Thank you for always standing by me.","Gracias por estar siempre a mi lado."}} ,
   {"Krillin",{"He's still standing...","Sigue en pie..."}} },
   ST_TRIG_RIVAL_PCT,0,8000,0x0u,0x2u,0x0u,0,0},
  {50,ST_EVENT_SCENE,3,-1,
   {{"Tenshinhan",{"I won't let this end here!","\302\241No dejar\303\251 que esto termine aqu\303\255!"}} ,
   {"Piccolo",{"Tien, don't use all your strength!","\302\241Tenshinhan, no uses toda tu fuerza!"}} ,
   {"Tenshinhan",{"This is for Chiaotzu... and everyone still standing!","\302\241Esto es por Chaozu... y por todos los que siguen en pie!"}} },
   ST_TRIG_RIVAL_PCT,0,6000,0x1u,0x0u,0x0u,1,0}}},
 {2,{{80,ST_EVENT_SCENE,4,-1,
   {{"Piccolo",{"Krillin, distract him. Gohan, wait for my signal.","Krilin, distr\303\241elo. Gohan, espera mi se\303\261al."}} ,
   {"Gohan",{"I...","Yo..."}} ,
   {"Nappa",{"You thought I'd leave my tail unguarded?","\302\277Cre\303\255an que dejar\303\255a mi cola desprotegida?"}} ,
   {"Piccolo",{"Fall back!","\302\241Retrocedan!"}} },
   ST_TRIG_RIVAL_PCT,0,0,0x0u,0x0u,0x0u,0,0},
  {45,ST_EVENT_SCENE,5,-1,
   {{"Gohan",{"Mr. Piccolo! Why...?","\302\241Se\303\261or Piccoro! \302\277Por qu\303\251...?"}} ,
   {"Piccolo",{"Because I wasn't going to let it hit you.","Porque no iba a dejar que te alcanzara."}} ,
   {"Gohan",{"Don't go...","No se vaya..."}} ,
   {"Piccolo",{"Keep going, Gohan.","Sigue adelante, Gohan."}} ,
   {"Gohan",{"Mr. Piccolo!","\302\241Se\303\261or Piccoro!"}} },
   ST_TRIG_RIVAL_PCT,0,0,0x1u,0x0u,0x0u,1,0}}},
 {1,{{40,ST_EVENT_SCENE,3,-1,
   {{"Vegeta",{"Get up, Nappa.","Lev\303\241ntate, Nappa."}} ,
   {"Nappa",{"Vegeta... help me.","Vegeta... ay\303\272dame."}} ,
   {"Goku",{"He was your partner.","Era tu compa\303\261ero."}} },
   ST_TRIG_RIVAL_PCT,0,1000000,0x0u,0x0u,0x16u,1,0}}},


 {16,{{80,ST_EVENT_SCENE,3,-1,
   {{"Goku",{"Kaioken isn't enough. I have to push it further.","El Kaioken no basta. Tengo que llevarlo m\303\241s lejos."}} ,
   {"King Kai",{"Goku, your body can't take much more!","\302\241Goku, tu cuerpo no soportar\303\241 mucho m\303\241s!"}} ,
   {"Goku",{"I know. I have to finish this before I collapse.","Lo s\303\251. Tengo que terminar antes de caer."}} },
   ST_TRIG_RIVAL_PCT,0,0,0x0u,0x0u,0x0u,0,0,0,231,0x0u,0x0u,0,0,2,2,{{"Goku",{"Enough, Vegeta. You can still leave.","Ya basta, Vegeta. Todav\303\255a puedes irte."}} ,{"Vegeta",{"Don't think I'll forget this humiliation.","No creas que voy a olvidar esta humillaci\303\263n."}} }},
  {60,ST_EVENT_SCENE,3,-1,
   {{"Vegeta",{"You want to save this planet? Then stop my attack!","\302\277Quieres salvar este planeta? \302\241Entonces det\303\251n mi ataque!"}} ,
   {"Goku",{"I won't let you destroy Earth!","\302\241No dejar\303\251 que destruyas la Tierra!"}} ,
   {"Goku",{"Kaioken... times four!","\302\241Kaioken... por cuatro!"}} },
   ST_TRIG_RIVAL_PCT,0,8000,0x0u,0x0u,0x0u,0,0,0,0,0x0u,0x0u,0,0,2,2,{{"Goku",{"Enough, Vegeta. You can still leave.","Ya basta, Vegeta. Todav\303\255a puedes irte."}} ,{"Vegeta",{"Don't think I'll forget this humiliation.","No creas que voy a olvidar esta humillaci\303\263n."}} },1,4,5,5,4,0},
  {1,ST_EVENT_SCENE,5,-1,
   {{"Goku",{"My body can't take that power again.","Mi cuerpo no soportar\303\241 otra vez ese poder."}} ,
   {"Vegeta",{"That still won't be enough to defeat me, Kakarot.","Eso a\303\272n no bastar\303\241 para derrotarme, Kakarotto."}} ,
   {"Vegeta",{"The moon is gone. I'll make another.","La luna ya no est\303\241. Har\303\251 otra."}} ,
   {"Goku",{"What are you doing?","\302\277Qu\303\251 est\303\241s haciendo?"}} ,
   {"Vegeta",{"Now you'll see a Saiyan's true power.","Ahora conocer\303\241s el verdadero poder Saiyajin."}} },
   ST_TRIG_AFTER,1,0,0x0u,0x0u,0x0u,0,0,4,30,0x0u,0x0u,0,0,0,0,{{0,{0,0}}},0,0,0,0,0,0,1},
  {3,ST_EVENT_SCENE,2,-1,
   {{"Goku",{"So that's what my tail was for...","As\303\255 que para eso serv\303\255a mi cola..."}} ,
   {"Vegeta",{"Now you understand what it means to be a Saiyan.","Ahora entiendes lo que significa ser un Saiyajin."}} },
   ST_TRIG_AFTER,1,0,0x0u,0x0u,0x0u,0,0,0,0,0x0u,0x0u,0,0},
  {75,ST_EVENT_SCENE,3,-1,
   {{"Goku",{"I need a few seconds... don't let him get close!","Necesito unos segundos... \302\241no dejes que se acerque!"}} ,
   {"Goku",{"Earth... lend me your energy.","Tierra... pr\303\251stame tu energ\303\255a."}} ,
   {"Vegeta",{"I won't give you time!","\302\241No te dar\303\251 tiempo!"}} },
   ST_TRIG_RIVAL_PCT,0,0,0x1u,0x0u,0x0u,0,0,0,0,0x6u,0x0u,2,0,2,1,{{"Krillin",{"Goku, hold on! He can't keep fighting!","\302\241Goku, aguanta! \302\241Ya no puede seguir!"}} },0,0,0,0,0,1},
  {1,ST_EVENT_SCENE,3,-1,
   {{"Gohan",{"Let go of my dad!","\302\241Suelta a mi pap\303\241!"}} ,
   {"Krillin",{"Gohan, stay clear of his tail!","Gohan, \302\241al\303\251jate de su cola!"}} ,
   {"Yajirobe",{"I came to watch... not fight a giant ape!","Yo ven\303\255a a mirar... \302\241no a pelear con un mono gigante!"}} },
   ST_TRIG_AFTER,1,0,0x0u,0x0u,0x8u,0,0,0,0,0x0u,0x0u,0,0},
  {55,ST_EVENT_SCENE,3,-1,
   {{"Krillin",{"Yajirobe, get his tail! Now!","\302\241Yajirobe, ve por su cola! \302\241Ahora!"}} ,
   {"Krillin",{"Watch out! He's turning around!","\302\241Cuidado! \302\241Se est\303\241 dando la vuelta!"}} ,
   {"Yajirobe",{"When did I agree to this? Fine... I'm going!","\302\277Cu\303\241ndo acept\303\251 esto? Est\303\241 bien... \302\241Ya voy!"}} },
   ST_TRIG_RIVAL_PCT,0,0,0x0u,0x0u,0x8u,0,0,4,29,0x0u,0x0u,0,0,2,1,{{"Krillin",{"Goku, hold on! He can't keep fighting!","\302\241Goku, aguanta! \302\241Ya no puede seguir!"}} },4,-1,5,0,0,0,0,2},
  {1,ST_EVENT_SCENE,3,-1,
   {{"Vegeta",{"My tail!","\302\241Mi cola!"}} ,
   {"Krillin",{"Yajirobe, you cut his tail!","\302\241Yajirobe, le cortaste la cola!"}} ,
   {"Yajirobe",{"Don't shout! Now he's after me!","\302\241No grites! \302\241Ahora viene por m\303\255!"}} },
   ST_TRIG_AFTER,1,0,0x0u,0x0u,0x8u,0,0,0,0,0x0u,0x0u,0,0},
  {1,ST_EVENT_SCENE,3,-1,
   {{"Gohan",{"Get to Dad! I'll keep Vegeta busy.","\302\241Ve por pap\303\241! Yo distraer\303\251 a Vegeta."}} ,
   {"Krillin",{"Goku, save your strength. I'll take the Spirit Bomb.","Goku, guarda tus fuerzas. Yo me encargo de la Genkidama."}} ,
   {"Goku",{"There's still energy in it. Krillin, throw it when you see an opening!","A\303\272n queda energ\303\255a. Krilin, \302\241l\303\241nzala cuando veas una abertura!"}} },
   ST_TRIG_AFTER,1,0,0x0u,0x0u,0x0u,0,0,0,0,0x0u,0x0u,0,0,0,0,{{0,{0,0}}},3,-1,1,0,0,0,0,3},
  {30,ST_EVENT_SCENE,3,-1,
   {{"Krillin",{"You want me to throw it?","\302\277Quieres que la lance yo?"}} ,
   {"Goku",{"Yes. Wait for an opening. Gohan can't hold him much longer.","S\303\255. Espera una abertura. Gohan no podr\303\241 contenerlo mucho m\303\241s."}} ,
   {"Krillin",{"All right. I won't let you down.","De acuerdo. No voy a fallarles."}} },
   ST_TRIG_RIVAL_PCT,0,0,0x0u,0x0u,0x0u,0,0,0,0,0x0u,0x0u,0,0,2,1,{{"Gohan",{"This time, we made it in time.","Esta vez llegamos a tiempo."}} },0,0,0,0,0,0,1},
  {20,ST_EVENT_SCENE,4,-1,
   {{"Krillin",{"Now!","\302\241Ahora!"}} ,
   {"Vegeta",{"That attack won't reach me!","\302\241Ese ataque no me alcanzar\303\241!"}} ,
   {"Gohan",{"It's coming this way!","\302\241Viene hacia aqu\303\255!"}} ,
   {"Goku",{"Gohan, send it back!","\302\241Gohan, devu\303\251lvela!"}} },
   ST_TRIG_RIVAL_PCT,0,1000000,0x0u,0x0u,0x0u,0,0,0,0,0x0u,0x0u,0,0,2,1,{{"Gohan",{"This time, we made it in time.","Esta vez llegamos a tiempo."}} },3,4,5,0,0,3,0,4,0},
  {1,ST_EVENT_SCENE,6,1,
   {{"Krillin",{"It hit him!","\302\241Le dio!"}} ,
   {"Gohan",{"Did we get him...?","\302\277Lo derrotamos...?"}} ,
   {"Vegeta",{"Not... yet.","Todav\303\255a... no."}} ,
   {"Vegeta",{"His tail... Gohan, look out!","Su cola... \302\241Gohan, cuidado!"}} ,
   {"Goku",{"Gohan... look up.","Gohan... mira hacia arriba."}} ,
   {"Krillin",{"The artificial moon is still there!","\302\241La luna artificial sigue ah\303\255!"}} },
   ST_TRIG_AFTER,1,0,0x0u,0x0u,0x0u,0,0,1,180,0x0u,0x0u,3,0},
  {8,ST_EVENT_SCENE,3,1,
   {{"Krillin",{"Gohan, it's me! Can you hear me?","\302\241Gohan, soy yo! \302\277Puedes o\303\255rme?"}} ,
   {"Goku",{"Listen to me! Vegeta is right in front of you!","\302\241Esc\303\272chame! \302\241Vegeta est\303\241 justo delante de ti!"}} ,
   {"Vegeta",{"A child won't defeat me!","\302\241Un ni\303\261o no va a derrotarme!"}} },
   ST_TRIG_AFTER,1,0,0x0u,0x0u,0x0u,0,1,0,0,0x0u,0x0u,0,0},
  {10,ST_EVENT_SCENE,2,-1,
   {{"Krillin",{"Gohan... he's breathing. He's alive.","Gohan... respira. Sigue vivo."}} ,
   {"Vegeta",{"I... can't get up.","No... puedo levantarme."}} },
   ST_TRIG_AFTER,0,1000000,0x0u,0x0u,0x0u,0,0,1,13,0x0u,0x0u,0,0,0,0,{{0,{0,0}}},5,-1,2,0,0,0},
  {2,ST_EVENT_SCENE,6,-1,
   {{"Krillin",{"After everything he did... we should finish this!","Despu\303\251s de todo lo que hizo... \302\241debemos acabar con esto!"}} ,
   {"Goku",{"Krillin... wait. Let him go.","Krilin... espera. D\303\251jalo ir."}} ,
   {"Krillin",{"Goku, think of Yamcha. Think of the others.","Goku, piensa en Yamcha. Piensa en los dem\303\241s."}} ,
   {"Goku",{"I haven't forgotten them. I'll face Vegeta again when we're stronger.","No los he olvidado. Volver\303\251 a enfrentarme a Vegeta cuando seamos m\303\241s fuertes."}} ,
   {"Krillin",{"You're asking a lot of us.","Nos est\303\241s pidiendo mucho."}} ,
   {"Goku",{"I know. This time, I'm asking for myself.","Lo s\303\251. Esta vez te lo pido por m\303\255."}} },
   ST_TRIG_AFTER,1,0,0x0u,0x0u,0x0u,0,0,0,0,0x0u,0x0u,0,0},
  {1,ST_EVENT_SCENE,3,-1,
   {{"Krillin",{"All right. But be ready when he comes back.","Est\303\241 bien. Pero prep\303\241rate cuando vuelva."}} ,
   {"Vegeta",{"Don't expect gratitude. I'll remember this day.","No esperes que te lo agradezca. Recordar\303\251 este d\303\255a."}} ,
   {"Krillin",{"We will too.","Nosotros tambi\303\251n."}} },
   ST_TRIG_AFTER,1,0,0x0u,0x0u,0x0u,1,0,0,0,0x0u,0x0u,0,0}}},
 {2,{{3,ST_EVENT_SCENE,2,-1,
   {{"Goku",{"So that's what my tail was for...","As\303\255 que para eso serv\303\255a mi cola..."}} ,
   {"Vegeta",{"Now you understand what it means to be a Saiyan.","Ahora entiendes lo que significa ser un Saiyajin."}} },
   ST_TRIG_TIME,0,0,0x0u,0x0u,0x0u,0,0},
  {70,ST_EVENT_SCENE,2,-1,
   {{"Goku",{"I need a few seconds... don't let him get close!","Necesito unos segundos... \302\241no dejes que se acerque!"}} ,
   {"Goku",{"Earth... lend me your energy.","Tierra... pr\303\251stame tu energ\303\255a."}} },
   ST_TRIG_RIVAL_PCT,0,0,0x1u,0x0u,0x0u,1,0}}},
 {2,{{75,ST_EVENT_SCENE,3,-1,
   {{"Krillin",{"Yajirobe, get his tail! Now!","\302\241Yajirobe, ve por su cola! \302\241Ahora!"}} ,
   {"Krillin",{"Watch out! He's turning around!","\302\241Cuidado! \302\241Se est\303\241 dando la vuelta!"}} ,
   {"Yajirobe",{"When did I agree to this? Fine... I'm going!","\302\277Cu\303\241ndo acept\303\251 esto? Est\303\241 bien... \302\241Ya voy!"}} },
   ST_TRIG_RIVAL_PCT,0,0,0x0u,0x0u,0x8u,0,0},
  {50,ST_EVENT_SCENE,2,-1,
   {{"Vegeta",{"My tail!","\302\241Mi cola!"}} ,
   {"Krillin",{"Yajirobe, you cut his tail!","\302\241Yajirobe, le cortaste la cola!"}} },
   ST_TRIG_RIVAL_PCT,0,0,0x0u,0x0u,0xcu,1,0}}},
 {2,{{75,ST_EVENT_SCENE,3,-1,
   {{"Krillin",{"You want me to throw it?","\302\277Quieres que la lance yo?"}} ,
   {"Goku",{"Yes. Wait for an opening. Gohan can't hold him much longer.","S\303\255. Espera una abertura. Gohan no podr\303\241 contenerlo mucho m\303\241s."}} ,
   {"Krillin",{"All right. I won't let you down.","De acuerdo. No voy a fallarles."}} },
   ST_TRIG_RIVAL_PCT,0,0,0x0u,0x0u,0x6u,0,0},
  {50,ST_EVENT_SCENE,4,-1,
   {{"Krillin",{"Now!","\302\241Ahora!"}} ,
   {"Vegeta",{"That attack won't reach me!","\302\241Ese ataque no me alcanzar\303\241!"}} ,
   {"Gohan",{"It's coming this way!","\302\241Viene hacia aqu\303\255!"}} ,
   {"Goku",{"Gohan, send it back!","\302\241Gohan, devu\303\251lvela!"}} },
   ST_TRIG_RIVAL_PCT,0,1000000,0x0u,0x0u,0x6u,1,0}}},
 {2,{{12,ST_EVENT_SCENE,2,2,
   {{"Krillin",{"Gohan, it's me! Can you hear me?","\302\241Gohan, soy yo! \302\277Puedes o\303\255rme?"}} ,
   {"Goku",{"Listen to me! Vegeta is right in front of you!","\302\241Esc\303\272chame! \302\241Vegeta est\303\241 justo delante de ti!"}} },
   ST_TRIG_TIME,0,0,0x0u,0x0u,0x8u,0,1},
  {45,ST_EVENT_SCENE,1,-1,
   {{"Vegeta",{"A child won't defeat me!","\302\241Un ni\303\261o no va a derrotarme!"}} },
   ST_TRIG_RIVAL_PCT,0,1000000,0x0u,0x4u,0x0u,1,0}}},
 {1,{{0,ST_EVENT_SCENE,2,-1,
   {{"Vegeta",{"Don't expect gratitude. I'll remember this day.","No esperes que te lo agradezca. Recordar\303\251 este d\303\255a."}} ,
   {"Krillin",{"We will too.","Nosotros tambi\303\251n."}} },
   ST_TRIG_TIME,1,0,0x0u,0x0u,0x0u,1,0}}},
 {0},{0}

,
{0},
{0},
 {0}
};




enum { ST_POL_LEGACY, ST_POL_EVENT, ST_POL_WIN };


static int ST_Phased(int chapter);
static const unsigned char stPolicy[22]={ST_POL_LEGACY,ST_POL_LEGACY,ST_POL_EVENT,ST_POL_EVENT,ST_POL_WIN,ST_POL_WIN,ST_POL_EVENT,ST_POL_EVENT,ST_POL_EVENT,ST_POL_EVENT,ST_POL_WIN,ST_POL_EVENT,ST_POL_EVENT,ST_POL_EVENT,ST_POL_EVENT,ST_POL_EVENT,ST_POL_EVENT,ST_POL_WIN,ST_POL_WIN,ST_POL_WIN,ST_POL_WIN
,
 ST_POL_WIN
};


static const signed char stInterludeNext[22]={-1,-1,-1,-1,17,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,18,-1,20,-1
,
 19
};



static const char *const stAddedStage[22]={0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,"King Kai Planet",0,"King Kai Planet"
,
 0
};
static int ST_Interlude(int ch){return ch>=0&&ch<22&&stChapters[ch].saga==98;}

static int ST_StrEq(const char*a,const char*b){if(!a||!b)return 0;while(*a&&*a==*b){a++;b++;}return *a==*b;}
static int ST_StrLen(const char*s){int n=0;if(s)while(s[n])n++;return n;}

static int ST_LineCast(int chapter,const StLine*l){int i;if(chapter<0||chapter>=22||!l)return -1;for(i=0;i<stCasts[chapter].count;i++)if(ST_StrEq(l->speaker,stCasts[chapter].actor[i].name))return i;return -1;}

static const char*ST_LeavesText(int chapter,int set,int lang){if(chapter<0||chapter>=22||lang<0||lang>1)return 0;return set==ST_SET_LEAVES?stCasts[chapter].leavesCanon[lang]:stLeaves[lang];}

static int ST_LineSide(int chapter,const StLine*l){return chapter>=0&&chapter<22&&l&&ST_StrEq(l->speaker,stScenes[chapter].rivalSpeaker);}

static const StLine*ST_SceneLine(int chapter,int set,int line){
 static const StLine warning={"Vegeta",{"Nappa, dodge that disc!","\302\241Nappa, esquiva ese disco!"}};
 static const StLine power={"Vegeta",{"Over eight thousand...!","\302\241M\303\241s de ocho mil...!"}};
 if(chapter==6&&set==101)return line==0?&warning:0;
 if(chapter==6&&set==102)return line==0?&power:0;
 static const StLine survived={"Krillin",{"We held out until you got here. Nappa never let up.","Resistimos hasta que llegaste. Nappa no nos dio tregua."}};
 if(set==100)return line==0?&survived:0;

 const StChapter*c;if(chapter<0||chapter>=22||line<0)return 0;c=&stChapters[chapter];
 switch(set){case ST_SET_INTRO:return line<c->introCount?&c->intro[line]:0;case ST_SET_CANON:return line<c->canonCount?&c->canon[line]:0;
 case ST_SET_ALT:return line<c->altCount?&c->alt[line]:0;case ST_SET_COMBAT:return line<stScenes[chapter].cueCount?&stScenes[chapter].cue[line].line:0;
 case ST_SET_BRIDGE:return line<stCasts[chapter].bridgeCount?&stCasts[chapter].bridge[line]:0;
 default:if(set>=(ST_SET_EVENT0 + 16)&&set<(ST_SET_EVENT0 + 16)+16){int e=set-(ST_SET_EVENT0 + 16);return e<stEvents[chapter].count&&line<stEvents[chapter].event[e].altCount?&stEvents[chapter].event[e].alt[line]:0;}
  if(set>=ST_SET_EVENT0&&set<ST_SET_EVENT0+16){int e=set-ST_SET_EVENT0;return e<stEvents[chapter].count&&line<stEvents[chapter].event[e].lineCount?&stEvents[chapter].event[e].line[line]:0;}}return 0;
}

static float ST_LineSeconds(const char*text){float s=0xccccccp-23f+(float)ST_StrLen(text)*0xe147aep-28f;return s<0xa00000p-22f?0xa00000p-22f:s>0xe00000p-21f?0xe00000p-21f:s;}
static int ST_CueDue(const StCue*c,int seconds,int rivalPercent,int playerPercent){
 if(!c)return 0;switch(c->kind){case ST_CUE_TIME:return seconds>=c->value;case ST_CUE_RIVAL_HP:return rivalPercent<=c->value;case ST_CUE_PLAYER_HP:return playerPercent<=c->value;}return 0;
}
static void ST_Add(MsView*v,int id,int costume,int team){MsPick*p=&v->pick[v->total++];MsPick empty={0};*p=empty;p->chara=id;p->costume=costume;p->team=team;p->pad=-1;}


static int ST_BuildDraftEx(MsView*v,int chapter,int dense){
 const StCast*c;int team,i;if(!v||chapter<0||chapter>=22)return 0;c=&stCasts[chapter];
 v->team_count=2;v->mode=1;v->phase=1;v->total=0;v->slot=0;v->error=0;
 for(team=0;team<2;team++){if(team==1)v->a=v->total;for(i=0;i<c->count;i++)if(c->actor[i].team==team&&(!(c->actor[i].flags&4)||dense))ST_Add(v,c->actor[i].chara,c->actor[i].costume,team);}
 v->pick[0].pad=0;v->slot=-1;return 2;
}

static int ST_BuildDraft(MsView*v,int chapter){return ST_BuildDraftEx(v,chapter,0);}


static int ST_Outcome(int winner,int reason){
 if(reason&0x18000)return ST_NONE;
 if(!(reason&1))return ST_FAIL;
 if(winner==0)return ST_ALT;
 return winner==1?ST_CANON:ST_FAIL;
}

static int ST_Phased(int chapter){return chapter==6||chapter==11;}

static int ST_NextVisible(int chapter){int i,best=-1;if(chapter<0||chapter>=22)return -1;for(i=0;i<22;i++)if(stChapters[i].saga==stChapters[chapter].saga&&stChapters[i].sequence>stChapters[chapter].sequence&&(best<0||stChapters[i].sequence<stChapters[best].sequence))best=i;return best;}
static int ST_CanonIsWin(int chapter){return chapter>=0&&chapter<22&&stPolicy[chapter]!=ST_POL_LEGACY;}

static unsigned ST_CanonMask(int chapter){unsigned m=0;int k;if(chapter<0||chapter>=22)return 0;for(k=0;k<stEvents[chapter].count;k++)if(stEvents[chapter].event[k].canon)m|=1u<<k;return m;}



static int ST_OutcomeFor(int chapter,int winner,int reason,unsigned events){
 if(!ST_CanonIsWin(chapter))return ST_Outcome(winner,reason);
 if(reason&0x18000)return ST_NONE;
 if(!(reason&1)||winner!=0)return ST_FAIL;
 if(stPolicy[chapter]==ST_POL_WIN||stChapters[chapter].altCount<=0)return ST_CANON;
 return (events&ST_CanonMask(chapter))?ST_CANON:ST_ALT;
}


static unsigned ST_WinBits(int chapter){return ST_CanonIsWin(chapter)?(1u|2u):2u;}


static int ST_Reward(int chapter,int outcome,unsigned *progress){
 const StChapter*c;unsigned old;if(chapter<0||chapter>=22||!progress)return 0;c=&stChapters[chapter];old=*progress;
 if(outcome==ST_CANON){*progress|=1u;return old&1u?c->zeniCanonRepeat:c->zeniCanonFirst;}
 if(outcome==ST_ALT){*progress|=1u|2u;return old&2u?c->zeniAltRepeat:c->zeniAltFirst;}
 return 0;
}



typedef struct StDifficulty {int hpPercent[3],attack[3];} StDifficulty;
static const StDifficulty stDifficulty[22]={
 {{85,100,130},{-2,0,3}},
 {{85,100,130},{-2,0,3}},
 {{90,100,140},{-1,0,4}},
 {{90,100,140},{-1,0,4}},
 {{90,100,140},{-1,0,4}},
 {{90,100,140},{-1,0,4}},
 {{85,100,120},{-1,0,1}},
 {{90,100,140},{-1,0,4}},
 {{90,100,140},{-1,0,4}},
 {{90,100,140},{-1,0,4}},
 {{90,100,140},{-1,0,4}},
 {{85,100,120},{-1,0,1}},
 {{90,100,140},{-1,0,4}},
 {{90,100,140},{-1,0,4}},
 {{90,100,140},{-1,0,4}},
 {{90,100,140},{-1,0,4}},
 {{90,100,140},{-1,0,4}},
 {{100,100,100},{0,0,0}},
 {{100,100,100},{0,0,0}}

,
{0},
{0},
 {{85,100,120},{-1,0,1}}
};



typedef struct StTune {int hpPercent,attack,defence;} StTune;
static const StTune stTunes[22][16]={
 {{100,0,0},{150,8,6}},
 {{100,0,0},{25,-20,-20},{150,8,6},{100,0,0},{100,0,0}},
 {{100,0,0},{100,0,0},{150,8,6},{100,0,0}},
 {{100,0,0},{130,6,6},{100,0,0}} ,
 {{100,0,0},{100,0,0},{100,0,0}} ,
 {{100,0,0},{100,0,0},{100,0,0},{100,0,0},{100,0,0},{60,-2,0},{60,-2,0},{60,-2,0},{60,-2,0},{60,-2,0}} ,


 {{100,0,0},{100,0,0},{100,0,0},{100,0,0},{100,0,0},{100,0,0},{100,0,0},{60,0,0},{350,0,6},{100,0,0},{60,0,0},{60,0,0},{60,0,0}} ,
 {{100,0,0},{100,0,0},{100,0,0},{100,0,0},{70,2,0},{100,0,0},{100,0,0}} ,
 {{100,0,0},{100,0,0},{100,0,0},{100,0,0},{100,0,0},{170,10,8},{100,0,0}} ,
 {{100,0,0},{100,0,0},{100,0,0},{170,10,8},{100,0,0}} ,
 {{100,0,0},{100,0,0},{100,0,0},{150,6,6},{100,0,0}} ,

 {{100,0,0},{100,0,0},{100,0,0},{100,0,0},{160,6,4},{100,0,0}} ,
 {{100,0,0},{150,10,10}} ,
 {{100,0,0},{100,0,0},{100,0,0},{100,0,0},{130,8,8}} ,
 {{100,0,0},{100,0,0},{100,0,0},{120,8,6}} ,
 {{100,0,0},{110,6,4},{90,4,4},{100,0,0},{100,0,0}} ,
 {{100,0,0},{30,-10,-10},{100,0,0},{100,0,0}} ,
 {{100,0,0},{100,0,0},{100,0,0},{100,0,0},{100,0,0}} ,
 {{100,0,0},{100,0,0}}

,
{0},
{0},
 {{100,0,0},{100,0,0},{100,0,0},{100,0,0},{100,0,0},{140,0,2},{140,0,2}}
};

static int ST_ScaleHealth(int chapter,int difficulty,int base){
 long long v;if(chapter<0||chapter>=22||difficulty<0||difficulty>2||base<=0)return base;
 v=(long long)base*stDifficulty[chapter].hpPercent[difficulty]/100;v=(v+500)/1000*1000;if(v<10000)v=10000;if(v>2000000000)v=2000000000;return (int)v;
}

static int ST_ScaleAttack(int chapter,int difficulty,int level){
 int v;if(chapter<0||chapter>=22||difficulty<0||difficulty>2)return level;v=level+stDifficulty[chapter].attack[difficulty];return v<-20?-20:v>40?40:v;
}

static int ST_FormAllowed(int chapter,int chara,int target){(void)chapter;return target==chara;}


static int ST_StoryFormFor(int chapter,int source){int k,form[16],i;const StEvents*e;if(chapter<0||chapter>=22)return -1;e=&stEvents[chapter];
 for(i=0;i<stCasts[chapter].count&&i<16;i++)form[i]=stCasts[chapter].actor[i].chara;
 for(k=0;k<e->count;k++){int w=e->event[k].transformCast;if(e->event[k].transformTo<=0||w<0||w>=stCasts[chapter].count)continue;
  if(form[w]==source)return e->event[k].transformTo;form[w]=e->event[k].transformTo;}return -1;}




void Port_StoryChoose(int),Port_StoryClear(void),Port_StoryAcknowledge(void),Port_StoryFightStarted(void);
int Port_StoryActive(void),Port_StoryChapter(void),Port_StoryStage(void),Port_StoryBgm(void),Port_StoryDraft(MsView*);
int Port_StoryLastOutcome(int *chapter,int *zeni);
unsigned Port_StoryProgress(int chapter);
int Port_StoryClearRank(int chapter);
int Port_StorySagaState(int saga);


int Port_StoryGrantedBall(void),Port_StoryUnlockedChapter(void),Port_StoryUnlockedSaga(void);


static unsigned ST_CampaignTrophies(const int *ranks,int count,int finalized){
 int i,min=3;if(!finalized||!ranks||count<1||count>72)return 0;
 for(i=0;i<count;i++){if(ranks[i]<1||ranks[i]>3)return 0;if(ranks[i]<min)min=ranks[i];}
 return (1u<<20)|(min>=2?(1u<<21):0)|(min>=3?(1u<<22):0);
}

static unsigned ST_SaiyanTrophies(const int *ranks,int count){
 int i,min=3;if(!ranks||count<1||count>72)return 0;
 for(i=0;i<count;i++){if(ranks[i]<1||ranks[i]>3)return 0;if(ranks[i]<min)min=ranks[i];}
 return (1u<<23)|(min>=2?(1u<<24):0)|(min>=3?(1u<<25):0);
}
unsigned Port_StoryResult(int winner,int reason,int eligible);
int Port_StoryTakeReturn(void),Port_StoryCpuLevel(void),Port_StoryBalanceBefore(void),Port_StoryBalanceAfter(void);
void Port_StorySubtitle(int chapter,int set,int line);
int Port_StoryCastActor(int cast);
int Port_StorySceneActor(int actor);
void Port_StorySceneShow(int actor,int on);
int Port_StorySceneParked(int actor);
int Port_StoryDifficulty(void);
int Port_StoryLegacyClear(int chapter);
int Port_StoryHasCheckpoint(void);void Port_StoryRestartCheckpoint(void);void Port_StoryRequestCheckpoint(void);

int Port_StoryTune(int actor,int *hpPercent,int *attack,int *defence);
int Port_StorySubtitleView(int *chapter,int *set,int *line);
void Port_StoryPrompt(int visible);
int Port_StoryPromptView(void);
void Port_StoryPresentation(int chapter,int phase,int progress);
int Port_StoryPresentationView(int *chapter,int *phase,int *progress);




static const char*ST_SpeakerName(const char*name,int lang){return lang==1&&ST_StrEq(name,"Piccolo")?"Piccoro":name;}
# 5 "port/include/mod_story_runtime.inc" 2

extern void Save_AddMoney(int amount);
extern int Save_GetStoryBits(void);
extern void Save_OrStoryBits(int bits);
extern int Save_GetStoryBitsGroup(int group);
extern void Save_OrStoryBitsGroup(int group,int bits);
extern int Save_GetMoney(void);
extern int Save_GetStoryRank(int chapter);
extern void Save_RaiseStoryRank(int chapter,int rank);
extern void Save_ClearStoryRank(int chapter);
extern int Save_GrantDragonBall(int ball);
extern int BattleReplay_IsActive(void),Port_NetActive(void);



static int sStFoundBall,sStGrantedBall=-1,sStNewChapter=-1,sStNewSaga=-1;
int Port_StoryDragonBallSearch(void);
int Port_StoryDragonBallAlways(void){return Port_StoryDragonBallSearch()&&Port_Setting("story_dragonball_always",0)!=0;}
int Port_StoryDragonBallSearch(void){return Port_StoryActive()&&!BattleReplay_IsActive()&&!Port_NetActive();}
void Port_StoryFoundBall(int ball){if(Port_StoryActive())sStFoundBall=ball>=1&&ball<=7?ball:0;}
int Port_StoryGrantedBall(void){return sStGrantedBall;}
int Port_StoryFoundBallValue(void){return sStFoundBall;}

int Port_StoryRewardText(int chapter,int line,unsigned short*out,int capacity){
 const unsigned char*p;int n=0;unsigned c;
 if(!out||capacity<1||chapter<0||chapter>=22)return 0;
 p=(const unsigned char*)(line==0?(Port_Setting("mod_language",1)==1?"Historia Drag\303\263n":"Dragon History"):stChapters[chapter].title[Port_Setting("mod_language",1)==1?1:0]);
 while(*p&&n<capacity-1){c=*p++;if(c>=0xc0&&c<0xe0&&p[0]){c=((c&31)<<6)|(p[0]&63);p++;}else if(c>=0xe0&&c<0xf0&&p[0]&&p[1]){c=((c&15)<<12)|((p[0]&63)<<6)|(p[1]&63);p+=2;}out[n++]=(unsigned short)c;}
 out[n]=0;return 1;
}
int Port_StoryUnlockedChapter(void){return sStNewChapter;}
int Port_StoryUnlockedSaga(void){return sStNewSaga;}
void Port_StoryLogBallSearch(int chapter,int holders){if(chapter>=0&&chapter<22)fprintf((__acrt_iob_func(2)),"bt3: story dragon ball search chapter %s item holders %d\n",stChapters[chapter].id,holders);}
static int sStChapter=-1,sStLaunched=-1,sStOutcome,sStOutcomeChapter=-1,sStZeni;
static int sStDifficulty=1,sStInterludeShown,sStWishShown;
void Port_StoryInterludeShow(int on){sStInterludeShown=on!=0;}
int Port_StoryInterludeLoading(void){return ST_Interlude(sStChapter)&&!sStInterludeShown;}
int Port_StoryDifficulty(void){return sStDifficulty;}
static int sStCommitted,sStReturn,sStBalanceBefore,sStBalanceAfter;
static unsigned sStEvents;

static int sStCheckChapter=-1,sStCheckEvent,sStResume,sStCheckFailed,sStCheckDifficulty,sStCheckDensity,sStRetryRequested;
int Port_StoryHasCheckpoint(void){return sStCheckChapter>=0&&sStCheckFailed&&sStCheckDifficulty==Port_Setting("story_difficulty",1)&&sStCheckDensity==Port_Setting("story_density_full",0);}
void Port_StoryRequestCheckpoint(void){sStRetryRequested=Port_StoryHasCheckpoint();}
void Port_StoryRestartCheckpoint(void){sStRetryRequested=0;sStCheckChapter=-1;sStCheckEvent=sStResume=sStCheckFailed=0;}
void Port_StoryCheckpoint(int event){if(Port_StoryActive()&&event>0){sStCheckChapter=sStChapter;sStCheckEvent=event;sStCheckDifficulty=sStDifficulty;sStCheckDensity=Port_Setting("story_density_full",0);}}

int Port_StoryResumeEvent(void){return Port_StoryActive()&&sStResume&&sStCheckChapter==sStChapter?sStCheckEvent:0;}

static int sStSubtitle;
void Port_StorySubtitle(int chapter,int set,int line){__atomic_store_n(&sStSubtitle,chapter<0||chapter>=22?0:((chapter<<16)|((set&255)<<8)|(line&255))+1,3);}
void Port_StoryLogStats(int chapter,int side,int obj,int health,int healthMax){if(chapter>=0&&chapter<22)fprintf((__acrt_iob_func(2)),"bt3: story stats chapter %s side %d obj %d health %d / %d\n",stChapters[chapter].id,side,obj,health,healthMax);}
int Port_StorySubtitleView(int *chapter,int *set,int *line){int v=__atomic_load_n(&sStSubtitle,2)-1;if(v<0)return 0;if(chapter)*chapter=v>>16;if(set)*set=(v>>8)&255;if(line)*line=v&255;return 1;}
static int sStPromptView;
void Port_StoryPrompt(int on){__atomic_store_n(&sStPromptView,on!=0,3);}
int Port_StoryPromptView(void){return __atomic_load_n(&sStPromptView,2);}
static unsigned sStPreludeView;
void Port_StoryPresentation(int chapter,int phase,int progress){unsigned v=0;if(chapter>=0&&chapter<22&&phase>=1&&phase<=2){if(progress<0)progress=0;if(progress>65535)progress=65535;v=((unsigned)phase<<24)|((unsigned)chapter<<16)|(unsigned)progress;}__atomic_store_n(&sStPreludeView,v,3);}
int Port_StoryPresentationView(int*chapter,int*phase,int*progress){unsigned v=__atomic_load_n(&sStPreludeView,2);if(!v)return 0;if(chapter)*chapter=(v>>16)&255;if(phase)*phase=v>>24;if(progress)*progress=v&65535;return 1;}
int Port_StoryBalanceBefore(void){return sStBalanceBefore;}
int Port_StoryBalanceAfter(void){return sStBalanceAfter;}
int Port_StoryCpuLevel(void){int level=sStChapter>=0?sStDifficulty:Port_Setting("story_difficulty",1);return level<=0?6:level>=2?21:13;}
int Port_StoryTakeReturn(void){
 if(!sStReturn&&sStLaunched<0)return 0;
 if(sStOutcome==ST_NONE){if(sStCheckChapter==sStLaunched)sStCheckFailed=1;sStOutcome=ST_FAIL;sStOutcomeChapter=sStLaunched;sStBalanceBefore=sStBalanceAfter=Save_GetMoney();sStZeni=0;}
 sStReturn=0;sStLaunched=-1;return 1;
}




static unsigned st_group_bits(int group){return group==0?(unsigned)Save_GetStoryBits():(unsigned)Save_GetStoryBitsGroup(group);}
static void st_group_or(int group,int bits){if(group==0)Save_OrStoryBits(bits);else Save_OrStoryBitsGroup(group,bits);}


static int st_save_index(int ch){return ch==6?32:ch==11?33:ch>=32?ch+2:ch;}
static unsigned st_raw_progress(int ch){return ch>=0&&ch<4*9?(st_group_bits(ch/4)>>(2*(ch%4)))&3u:0;}
static unsigned st_progress(int chapter){return chapter>=0&&chapter<22?st_raw_progress(st_save_index(chapter)):0;}
int Port_StoryLegacyClear(int ch){int i,first=ch==6?6:ch==11?11:-1,last=ch==6?10:16;if(first<0)return 0;for(i=first;i<=last;i++)if(!st_raw_progress(i))return 0;return 1;}

int Port_StoryActive(void){return sStChapter>=0&&sStChapter<22;}
int Port_StoryChapter(void){return Port_StoryActive()?sStChapter:-1;}


void Port_StoryClear(void){Port_StoryPrompt(0);sStChapter=-1;Port_StoryPresentation(-1,0,0);}
void Port_StoryChoose(int chapter){sStWishShown=0;sStInterludeShown=0;sStResume=sStRetryRequested&&chapter==sStCheckChapter&&sStCheckFailed&&sStCheckDifficulty==Port_Setting("story_difficulty",1)&&sStCheckDensity==Port_Setting("story_density_full",0);sStRetryRequested=0;sStCheckFailed=0;if(!sStResume)sStCheckChapter=-1;int d=Port_Setting("story_difficulty",1);sStDifficulty=d<0?0:d>2?2:d;Port_StorySubtitle(-1,0,0);Port_StoryClear();sStOutcome=ST_NONE;sStOutcomeChapter=-1;sStZeni=0;sStLaunched=-1;sStCommitted=sStReturn=0;sStFoundBall=0;sStEvents=0;sStGrantedBall=sStNewChapter=sStNewSaga=-1;if(chapter>=0&&chapter<22)sStChapter=chapter;}

void Port_StoryFightStarted(void){

 if(getenv("BT3_STORY_COMPLETION_PROBE")&&sStChapter==11){int ch;for(ch=0;ch<22;ch++)if(stChapters[ch].saga==0&&ch!=11){int k=st_save_index(ch);st_group_or(k/4,3<<(2*(k%4)));Save_RaiseStoryRank(k,3);}fprintf((__acrt_iob_func(2)),"bt3: isolated completion fixture seeded preceding victories\n");}
 if(Port_StoryActive()){sStLaunched=sStChapter;sStCommitted=0;sStFoundBall=0;sStEvents=0;sStGrantedBall=sStNewChapter=sStNewSaga=-1;}}
unsigned Port_StoryProgress(int chapter){return st_progress(chapter);}
int Port_StorySagaState(int saga){
 unsigned progress[22],completed=0;int i,state=0;
 if(saga<0||saga>=8)return 0;
 for(i=0;i<22;i++)progress[i]=st_progress(i);
 for(i=0;i<8;i++)if(ST_SagaCleared(i,stSagaFinalized[i],progress))completed|=1u<<i;
 if(st_group_bits(8)&16u)completed|=1u;
 if(ST_SagaFirst(saga)>=0)state|=1;
 if(ST_SagaCanOpen(saga,completed))state|=2;
 if(completed&(1u<<saga))state|=4;
 return state;
}
int Port_StoryClearRank(int chapter){return chapter>=0&&chapter<22?((st_progress(chapter)&ST_WinBits(chapter))?Save_GetStoryRank(st_save_index(chapter)):0):0;}

void Port_StoryEventDone(int event){if(Port_StoryActive()&&event>=0&&event<16)sStEvents|=1u<<event;}
unsigned Port_StoryEvents(void){return sStEvents;}
extern int PortStages_Find(const char*);
int Port_StoryStage(void){char key[40];int stage;if(!Port_StoryActive())return -1;stage=stChapters[sStChapter].stage;
 if(stAddedStage[sStChapter]&&PortStages_Find(stAddedStage[sStChapter])>=0)stage=PortStages_Find(stAddedStage[sStChapter]);
 snprintf(key,sizeof(key),"story_stage_%d",sStChapter);stage=Port_Setting(key,stage);
 {static int lastChapter=-1,lastStage=-1;extern char*getenv(const char*);
  if(getenv("BT3_STORY_SCENE_LOG")&&(lastChapter!=sStChapter||lastStage!=stage)){fprintf((__acrt_iob_func(2)),"bt3: story selected stage chapter%d stage%d\n",sStChapter,stage);lastChapter=sStChapter;lastStage=stage;}}
 return stage;}
int Port_StoryBgm(void){char key[40];int i,bgm=-1;if(!Port_StoryActive())return -1;PortSongs_Init();bgm=PortSongs_StoryBattleBgm(stChapters[sStChapter].id);for(i=0;bgm<0&&i<gPortSongCount;i++)if(!strcmp(gPortSongNames[i],stChapters[sStChapter].music)){bgm=gPortSongOffsets[i];break;}snprintf(key,sizeof(key),"story_bgm_%d",sStChapter);return Port_Setting(key,bgm);}
int Port_StoryDense(void);
int Port_StoryDraft(MsView*v){return Port_StoryActive()?ST_BuildDraftEx(v,sStChapter,Port_StoryDense()):0;}

unsigned Port_StoryResult(int winner,int reason,int eligible){
 int outcome,i,ranks[22];unsigned oldProgress,bits,awards=0;if(!Port_StoryActive()||sStCommitted)return 0;outcome=ST_OutcomeFor(sStChapter,winner,reason,sStEvents);
 if(outcome==ST_NONE)return 0;
 sStCommitted=1;sStReturn=1;sStBalanceBefore=Save_GetMoney();
 if(ST_Interlude(sStChapter)){
  sStBalanceAfter=sStBalanceBefore;sStZeni=0;sStOutcome=outcome;sStOutcomeChapter=sStChapter;sStLaunched=-1;
  fprintf((__acrt_iob_func(2)),"bt3: story interlude %s played\n",stChapters[sStChapter].id);return 0;}
 oldProgress=bits=st_progress(sStChapter);




 if(eligible&&(outcome==ST_CANON||outcome==ST_ALT)&&ST_NextVisible(sStChapter)>=0&&
    st_progress(ST_NextVisible(sStChapter))==0&&(bits==0||(winner==0&&!(bits&ST_WinBits(sStChapter)))))sStNewChapter=ST_NextVisible(sStChapter);
 if(eligible&&Port_StoryLegacyClear(sStChapter)&&!bits){unsigned legacy=1u;sStZeni=ST_Reward(sStChapter,outcome,&legacy);bits=legacy;}else sStZeni=eligible?ST_Reward(sStChapter,outcome,&bits):0;
 if(eligible&&bits!=st_progress(sStChapter)){int k=st_save_index(sStChapter);st_group_or(k/4,(int)(bits<<(2*(k%4))));}
 if(eligible&&(outcome==ST_CANON||outcome==ST_ALT)){
  if(winner==0){
   if(!(oldProgress&ST_WinBits(sStChapter)))Save_ClearStoryRank(st_save_index(sStChapter));
   Save_RaiseStoryRank(st_save_index(sStChapter),sStDifficulty+1);
  }
  {int n=0;for(i=0;i<22;i++)if(stChapters[i].saga!=99&&!ST_Interlude(i))ranks[n++]=Port_StoryClearRank(i);
  awards=ST_CampaignTrophies(ranks,n,0);
  n=0;for(i=0;i<22;i++)if(stChapters[i].saga==0&&!ST_Interlude(i))ranks[n++]=Port_StoryClearRank(i);
  awards|=ST_SaiyanTrophies(ranks,n);}
  if(sStFoundBall>0&&Save_GrantDragonBall(sStFoundBall))sStGrantedBall=sStFoundBall-1;
 }

 if(eligible&&(outcome==ST_CANON||outcome==ST_ALT)&&sStChapter==11&&(Port_StorySagaState(0)&4)&&!(Save_GetStoryBitsGroup(8)&16)){
  Save_OrStoryBitsGroup(8,16);sStNewSaga=1;fprintf((__acrt_iob_func(2)),"bt3: story saga unlocked 1 after Saiyan completion\n");
 }
 if(sStZeni>0)Save_AddMoney(sStZeni);
 sStBalanceAfter=Save_GetMoney();sStZeni=sStBalanceAfter-sStBalanceBefore;
 if(outcome==ST_CANON||outcome==ST_ALT)sStCheckChapter=-1;
 else if(outcome==ST_FAIL&&sStCheckChapter==sStChapter)sStCheckFailed=1;
 sStOutcome=outcome;sStOutcomeChapter=sStChapter;sStLaunched=-1;
 fprintf((__acrt_iob_func(2)),"bt3: story result chapter %s winner%d reason%x eligible%d outcome%d zeni%d progress%x difficulty%d best_rank%d ball%d\n",stChapters[sStChapter].id,winner,reason,eligible,outcome,sStZeni,st_progress(sStChapter),sStDifficulty,Port_StoryClearRank(sStChapter),sStGrantedBall+1);

 return !eligible||winner!=0||outcome==ST_FAIL?0:(sStChapter==0?((1u<<18)|(outcome==ST_ALT?(1u<<19):0)):0)|awards;
}


int Port_StoryLastOutcome(int *chapter,int *zeni){
 if(chapter)*chapter=sStOutcomeChapter>=0?sStOutcomeChapter:sStLaunched>=0?sStLaunched:sStChapter;if(zeni)*zeni=sStZeni;
 if(sStOutcome!=ST_NONE)return sStOutcome;
 return sStLaunched>=0?ST_FAIL:ST_NONE;
}
extern void Port_StoryMusicEnd(void);
void Port_StoryAcknowledge(void){Port_StoryMusicEnd();Port_StoryClear();sStGrantedBall=sStNewChapter=sStNewSaga=-1;sStOutcome=ST_NONE;sStOutcomeChapter=-1;sStZeni=0;sStLaunched=-1;sStReturn=0;}


static int sStChainSaved,sStChainReceipt[8];
int Port_StoryInterludeAdvance(void){
 int next=-1;
 if(!sStChainSaved&&(sStOutcomeChapter==4||sStOutcomeChapter==21)&&(sStOutcome==ST_CANON||sStOutcome==ST_ALT)){
  sStChainReceipt[0]=sStOutcome;sStChainReceipt[1]=sStZeni;sStChainReceipt[2]=sStBalanceBefore;sStChainReceipt[3]=sStBalanceAfter;
  sStChainReceipt[4]=sStGrantedBall;sStChainReceipt[5]=sStNewChapter;sStChainReceipt[6]=sStDifficulty;sStChainReceipt[7]=sStChapter;sStChainSaved=1;next=sStOutcomeChapter==4?17:19;
 }else if(sStChainSaved&&sStOutcomeChapter==17)next=18;
 else if(sStChainSaved&&sStOutcomeChapter==19)next=20;
 else if(sStChainSaved&&(sStOutcomeChapter==18||sStOutcomeChapter==20)){
  Port_StoryMusicEnd();
  sStOutcome=sStChainReceipt[0];sStZeni=sStChainReceipt[1];sStBalanceBefore=sStChainReceipt[2];sStBalanceAfter=sStChainReceipt[3];
  sStGrantedBall=sStChainReceipt[4];sStNewChapter=sStChainReceipt[5];sStDifficulty=sStChainReceipt[6];sStChapter=sStOutcomeChapter=sStChainReceipt[7];sStReturn=1;sStChainSaved=0;
 }
 if(next>=0){Port_StoryChoose(next);return 1;}return 0;
}

int Port_StoryWishPending(void){if(sStOutcomeChapter==19&&!sStWishShown&&(sStOutcome==ST_CANON||sStOutcome==ST_ALT)){sStWishShown=1;return 1;}return 0;}
# 9 "port/include/mod_scenarios_runtime.inc" 2
static int sScRoute=-1,sScVariant,sScLive,sScN,sScIds[16],sScTeams[16],sScForms[16],sScFinalHp[16],sScFinalHpN;
static unsigned sScWeak,sScConsumed,sScSummoned;static int sScAbsorptions,sScFullPower;


static int sc_route(void){return sScRoute>=0&&sScRoute<22;}
int Port_ScenarioActive(void){return sc_route()||Port_StoryActive();}






static const char *const scDefaultMusic[7]={
 "Saga de Cell","Saga de los Androides","Saga Majin-Buu",
 "Saga de Dragon Ball GT","Saga de Dragon Ball GT 2","Saga Majin-Buu",""
};
int Port_ScenarioStage(void){char key[40];if(Port_StoryActive())return Port_StoryStage();if(!sc_route())return -1;snprintf(key,sizeof(key),"scenario_stage_%d",sScRoute);return Port_Setting(key,SC_DefaultStage(sScRoute));}
int Port_ScenarioBgm(void){char key[40];int i,bgm=-1;if(Port_StoryActive())return Port_StoryBgm();if(!sc_route())return -1;PortSongs_Init();for(i=0;i<gPortSongCount;i++)if(!strcmp(gPortSongNames[i],scDefaultMusic[scRoutes[sScRoute].family])){bgm=gPortSongOffsets[i];break;}snprintf(key,sizeof(key),"scenario_bgm_%d",sScRoute);return Port_Setting(key,bgm);}
static unsigned sStSceneMask,sStSceneShown;
void Port_ScenarioClear(void){sStSceneMask=sStSceneShown=0;Port_StoryClear();sScRoute=-1;sScLive=sScN=0;sScFinalHpN=0;sScWeak=sScConsumed=0;}
void Port_ScenarioChoose(int route,int variant){Port_ScenarioClear();if(route>=0&&route<22){sScRoute=route;sScVariant=variant<0?0:variant%3;}}
int Port_ScenarioDraft(MsView*v){
 unsigned weak=0;int i,slot,result;if(!Port_ScenarioActive())return 0;
 result=Port_StoryActive()?Port_StoryDraft(v):SC_BuildDraft(v,sScRoute,sScVariant,&weak);if(!result)return 0;
 sScN=v->total;sScWeak=0;
 for(i=0;i<sScN;i++){slot=MS_RootSlot(v,i);sScIds[i]=v->pick[slot].chara;sScTeams[i]=v->pick[slot].team;if(weak&(1u<<slot))sScWeak|=1u<<i;}
 sStSceneMask=sStSceneShown=0;
 if(Port_StoryActive()){const StCast*c=&stCasts[Port_StoryChapter()];int k,a;for(k=0;k<c->count;k++)if(c->actor[k].flags&1){a=Port_StoryCastActor(k);if(a>=0&&a<32)sStSceneMask|=1u<<a;}}
 return result;
}


int Port_StoryDense(void){return Port_Setting("story_density_full",0)==1;}
int Port_StoryCastActor(int cast){const StCast*c;int i,nth=0;if(!Port_StoryActive()||cast<0)return -1;c=&stCasts[Port_StoryChapter()];if(cast>=c->count)return -1;
 if((c->actor[cast].flags&4)&&!Port_StoryDense())return -1;
 for(i=0;i<cast;i++)if(c->actor[i].chara==c->actor[cast].chara&&c->actor[i].team==c->actor[cast].team&&(!(c->actor[i].flags&4)||Port_StoryDense()))nth++;
 for(i=0;i<sScN;i++)if(sScIds[i]==c->actor[cast].chara&&sScTeams[i]==c->actor[cast].team&&nth--==0)return i;return -1;}
int Port_StorySceneActor(int actor){return Port_StoryActive()&&actor>=0&&actor<32&&(sStSceneMask>>actor&1u);}


static int sStReserveHp[32];
int Port_StoryReserveHealth(int a){return a>=0&&a<32?sStReserveHp[a]:0;}
extern int Port_StoryReviveActor(int actor,int hp);
void Port_StoryEnterActor(int actor){if(!Port_StoryActive()||actor<0||actor>=32||!(sStSceneMask>>actor&1u))return;
 sStSceneMask&=~(1u<<actor);sStSceneShown&=~(1u<<actor);Port_StoryReviveActor(actor,sStReserveHp[actor]);{extern void Port_StoryReleaseActor(int);Port_StoryReleaseActor(actor);}}
void Port_StoryExitActor(int actor,int hp){if(!Port_StoryActive()||actor<0||actor>=32)return;sStReserveHp[actor]=hp;sStSceneMask|=1u<<actor;}
void Port_StorySceneShow(int actor,int on){if(actor<0||actor>=32)return;if(on&&Port_StorySceneActor(actor))sStSceneShown|=1u<<actor;else sStSceneShown&=~(1u<<actor);}





int Port_StoryActorPower(int actor,int form){int ch=Port_StoryChapter(),k,p;
 if(ch<0||ch>=22)return 0;
 for(k=0;k<stCasts[ch].count;k++)if(Port_StoryCastActor(k)==actor){p=stChapterPower[ch][k];
  if(p<=0&&ch==3&&k==1)p=1307;
  if(p<=0)return 0;
  if(form==231&&stCasts[ch].actor[k].chara==0)p*=2;
  if(form==30||form==180)p*=10;
  return p;}
 return 0;
}
int Port_StoryEraPower(int actor,int form){return Port_StoryActorPower(actor,form);}
int Port_StoryEraHealth(int actor,int base){int p=Port_StoryEraPower(actor,-1);float f;
 if(p<=0)return base;{float v=(float)p/0x960000p-13f;int i;f=v>1?v:1;for(i=0;i<12;i++)f=0x800000p-24f*(f+v/f);}if(f<0x800000p-24f)f=0x800000p-24f;if(f>5)f=5;
 return ((int)(0xea6000p-9f*f)+500)/1000*1000;
}
int Port_StoryTune(int actor,int *hpPercent,int *attack,int *defence){
 int ch=Port_StoryChapter(),k,d=Port_StoryDifficulty();const StTune*t=0;
 if(!Port_StoryActive()||actor<0||actor>=sScN||(ch<3&&Port_StorySceneActor(actor))||!hpPercent||!attack||!defence)return 0;
 for(k=0;k<stCasts[ch].count;k++)if(Port_StoryCastActor(k)==actor){t=&stTunes[ch][k];break;}
 *hpPercent=t&&t->hpPercent>0?t->hpPercent:100;*attack=t?t->attack:0;*defence=t?t->defence:0;
 if(sScTeams[actor]==1&&d>=0&&d<=2){*hpPercent=*hpPercent*stDifficulty[ch].hpPercent[d]/100;*attack+=stDifficulty[ch].attack[d];}
 return ch>=0||*hpPercent!=100||*attack||*defence;
}

static unsigned sStRemoved;

static int sStFormGrant[16];
void Port_StoryGrantForm(int actor,int target){if(Port_StoryActive()&&actor>=0&&actor<16)sStFormGrant[actor]=target;}
int Port_StoryFormGranted(int actor,int target){return Port_StoryActive()&&actor>=0&&actor<16&&sStFormGrant[actor]==target;}

int Port_StoryFormSlot(int source){if(!Port_StoryActive()||Port_NetActive()||BattleReplay_IsActive())return -1;if(source==231)return 0;if(Port_StoryChapter()==3&&source==180)return 13;return ST_StoryFormFor(Port_StoryChapter(),source);}
void Port_StoryRemoveActor(int actor){if(Port_StoryActive()&&actor>=0&&actor<32)sStRemoved|=1u<<actor;}
static int sc_daimao(void){
 return sScLive&&sc_route()&&scRoutes[sScRoute].family==6;
}
static int sc_daimao_son(int actor){
 return actor>=0&&actor<sScN&&sScTeams[actor]==1&&(sScIds[actor]==154||sScIds[actor]==279);
}
int Port_StorySceneParked(int actor){
 if(sc_daimao()&&sc_daimao_son(actor)&&!(sScSummoned&(1u<<actor)))return 1;
 return (Port_StorySceneActor(actor)&&!(sStSceneShown>>actor&1u))||(Port_StoryActive()&&actor>=0&&actor<32&&(sStRemoved>>actor&1u));}
void Port_ScenarioRoundReset(void){int i;sStSceneShown=0;sStRemoved=0;memset(sStReserveHp,0,sizeof(sStReserveHp));for(i=0;i<16;i++)sStFormGrant[i]=-1;sScLive=Port_ScenarioActive();Port_StoryFightStarted();sScConsumed=sScSummoned=0;sScAbsorptions=sScFullPower=0;sScFinalHpN=0;for(i=0;i<sScN;i++){sScForms[i]=sScIds[i];sScFinalHp[i]=-1;}}
void Port_ScenarioSetFinalHp(const int*hp,int count){int i;sScFinalHpN=0;if(!hp||count<0||count>16)return;for(i=0;i<count;i++)sScFinalHp[i]=hp[i];sScFinalHpN=count;}
int Port_ScenarioWeak(int actor){return sScLive&&actor>=0&&actor<sScN&&!!(sScWeak&(1u<<actor));}
void Port_ScenarioObserve(int actor,int chara){if(!sScLive||actor<0||actor>=sScN)return;if(sScIds[actor]<0)sScIds[actor]=chara;sScForms[actor]=chara;if(sScTeams[actor]==1&&chara==294)sScFullPower=1;}
int Port_ScenarioFormAllowed(int actor,int target){
 int id;if(!sScLive||actor<0||actor>=sScN)return 1;id=sScIds[actor];
 if(Port_StoryActive())return ST_FormAllowed(Port_StoryChapter(),sScForms[actor],target)||(sStFormGrant[actor]>=0&&sStFormGrant[actor]==target);
 if(sScWeak&(1u<<actor)){if(sScRoute==11&&id==122)return target==122||target==240||target==236;return 0;}


 if(scRoutes[sScRoute].family==0&&sScTeams[actor]==1&&
    (id==105||id==107||sScForms[actor]==105||sScForms[actor]==107))
  return target==105||target==106||target==107;
 if(sScTeams[actor]==0){if(id==21||sScRoute==3||sScRoute==16)return 0;if((sScRoute==5||sScRoute==6)&&actor==0)return target==2;}
 if(sScTeams[actor]==1){if(sScForms[actor]==272)return 0;if(scRoutes[sScRoute].family==3){if(sScRoute!=11&&sScForms[actor]>=140&&sScForms[actor]<=143)return 0;if(id==72||id==81||id==74)return 0;}}
 return 1;
}
int Port_ScenarioFusionAllowed(int actor,int result){
 if(!sScLive||actor<0||actor>=sScN)return 1;if(Port_StoryActive()||(sScWeak&(1u<<actor)))return 0;
 if(sScTeams[actor]==0)return sScRoute==16&&sScFullPower&&result==215;return 0;
}
int Port_ScenarioAbsorbAllowed(int actor,int target){
 if(!sScLive||actor<0||target<0||actor>=sScN||target>=sScN)return 1;
 if(sScTeams[actor]!=1||Port_StoryActive())return 1;
 if(scRoutes[sScRoute].family==3||scRoutes[sScRoute].family==5)return !!(sScWeak&(1u<<target));return 1;
}
void Port_ScenarioConsumed(int actor,int target){if(!sScLive||target<0||target>=sScN)return;sScConsumed|=1u<<target;if(actor>=0&&actor<sScN&&sScTeams[actor]==1)sScAbsorptions++;}


int Port_ScenarioCpuFormGoal(int actor,int source,int target){
 int f;if(!sScLive||!sc_route()||Port_StoryActive()||actor<0||actor>=sScN||sScTeams[actor]!=1)return 0;f=scRoutes[sScRoute].family;
 if(f==3)return source==255&&(target==140||target==272);
 if(f==5)return (source==291&&target==292)||(source==292&&target==293)||(source==293&&target==294);
 return 0;
}
int Port_ScenarioCpuScope(int actor){return sScLive&&actor>=0&&actor<sScN?1:-1;}

static int sc_initial_ally(int id){int i;for(i=0;i<sScN;i++)if(sScTeams[i]==0&&sScIds[i]==id)return 1;return 0;}
static int sc_initial_weak(int id){int i;for(i=0;i<sScN;i++)if((sScWeak&(1u<<i))&&sScIds[i]==id)return 1;return 0;}
static int sc_initial_present(int id){int i;for(i=0;i<sScN;i++)if(sScIds[i]==id)return 1;return 0;}
static int sc_final_alive(int id){int i;for(i=0;i<sScN;i++)if(sScIds[i]==id)return sScFinalHpN==sScN&&sScFinalHp[i]>0;return 0;}
static int sc_gt_goku(int id){return id==7||id==8||id==9||id==10||id==169||id==233;}
unsigned Port_ScenarioResult(int winner,int flags,int reason,const int*forms,int count,int eligible){
 int i,boss=-1,form=-1,hero=-1,allies=0;unsigned award=0;const ScRoute*r;
 if(!sScLive)return 0;if(Port_StoryActive())return Port_StoryResult(winner,reason,eligible);r=&scRoutes[sScRoute];
 if(eligible&&winner==0&&flags==1&&(reason&1)&&!(reason&0x18000)&&forms&&count==sScN&&!(sScConsumed&1u)){
  for(i=0;i<count;i++){sScForms[i]=forms[i];if(sScTeams[i]==1&&boss<0)boss=i;if(sScTeams[i]==0)allies++;}
  hero=forms[0];if(boss>=0)form=forms[boss];
  switch(r->family){
  case 0:
   if(sc_initial_present(101)&&sc_initial_present(102)){
    if(sScRoute!=0|| (sc_final_alive(101)&&sc_final_alive(102))) award|=1u<<2;
    if(hero==100&&sc_initial_ally(101)&&sc_initial_ally(102))award|=1u<<3;
    if(hero==23)award|=1u<<4;
    if(hero==33&&(form==107||form==108))award|=1u<<5;
   }break;
  case 1:
   award|=1u<<6;
   if(hero==2&&sc_initial_ally(33)&&sc_initial_ally(43))award|=1u<<7;
   if(hero==2&&allies==1&&form==130)award|=1u<<8;
   break;
  case 2:
   award|=1u<<9;
   if(!sScAbsorptions)award|=1u<<10;
   if(hero==21&&sScAbsorptions)award|=1u<<11;
   break;
  case 3:
   if((sScConsumed&sScWeak)==sScWeak){
    if(sc_initial_weak(7)&&sc_initial_weak(122))award|=1u<<12;
    if(sc_gt_goku(hero)&&sc_initial_ally(122))award|=1u<<13;
    if(hero==186&&sc_initial_ally(64)&&sc_initial_ally(7))award|=1u<<14;
   }break;
  case 4:
   award|=1u;
   if(hero==10||hero==200||hero==233)award|=2u;
   break;
  case 6:{
   unsigned sons=0;
   for(i=0;i<count;i++)if(sc_daimao_son(i))sons|=1u<<i;
   if(sons&&(sScSummoned&sons)==sons){
    award|=1u<<26;
    if(hero==11)award|=1u<<27;
    if(hero==189)award|=1u<<28;
    if(hero==66||hero==191)award|=1u<<29;
   }
   break;
  }
  case 5:
   if(sc_initial_ally(3)&&sc_initial_ally(34)){
    award|=1u<<15;
    if(hero==215&&sScFullPower&&sc_initial_ally(7)&&sc_initial_ally(122))award|=1u<<16;
    if(hero==21&&sc_initial_ally(48)&&sc_initial_ally(23))award|=1u<<17;
   }break;
  }
 }
 fprintf((__acrt_iob_func(2)),"bt3: scenario result route%d winner%d flags%x reason%x eligible%d hero%d boss%d absorptions%d fullpower%d award%x requested%x\n",sScRoute,winner,flags,reason,eligible,hero,form,sScAbsorptions,sScFullPower,award,1u<<r->achievement);
 return award;
}

void Port_ScenarioDaimaoTick(int hp,int hpMax){
 static const int sons[]={154,279};
 if(!sc_daimao()||hpMax<=0)return;
 for(int son=0;son<2;son++){
  for(int actor=2;actor<sScN;actor++){
   unsigned bit=1u<<actor;
   if(sScTeams[actor]!=1||sScIds[actor]!=sons[son]||(sScSummoned&bit))continue;
   if((long long)hp*3>(long long)hpMax*(2-son))return;
   if(Port_StoryReviveActor(actor,0)){
    extern void BtlAiMgr_ResetSide(int);
    sScSummoned|=bit;
    BtlAiMgr_ResetSide(actor);
    fprintf((__acrt_iob_func(2)),"bt3: scenario Daimao summoned %d (actor %d) at %d/%d HP\n",sons[son],actor,hp,hpMax);
   }
   return;
  }
 }
}
int Port_ScenarioDaimaoPending(void){
 if(!sc_daimao())return 0;
 for(int actor=2;actor<sScN;actor++)if(sc_daimao_son(actor)&&!(sScSummoned&(1u<<actor)))return 1;
 return 0;
}

int Port_ScenarioIndependentTeams(void){return sScLive&&sc_route()&&scRoutes[sScRoute].family==0&&sScRoute!=1;}
int Port_ScenarioObjectiveEnd(const int*hp,int count){if(!Port_ScenarioIndependentTeams()||!hp||count!=sScN)return 0;if(hp[0]<=0)return 2;return hp[1]<=0?1:0;}
int Port_ScenarioBossBuff(int actor){return sScLive&&sScRoute==1&&actor==1;}
int Port_ScenarioHealthMax(int actor,int base){long long value;if(Port_StoryActive())return Port_StoryEraHealth(actor,base); if(!Port_ScenarioBossBuff(actor))return base;value=(long long)base*3;return value>2147483647?2147483647:(int)value;}
# 12 "/src/port/src/plat_eggs.c" 2
# 24 "/src/port/src/plat_eggs.c"
static const EggRule sEggs[] = {
    { 291, 292, { 29, 31, 34, 122 }, 292, 0x01 | 0x04 },
    { 292, 293, { 0, 1, 3, 7 }, 293, 0x01 | 0x04 },

    { 105, 106, { 101, 255, 255, 255 }, 106,
      0x01 | 0x04 },

    { 106, 107, { 102, 255, 255, 255 }, 107,
      0x01 | 0x04 },

    { 114, 115, { 48, 49, 50, 255 }, 115,
      0x01 | 0x04 },


    { 115, 116, { 21, 255, 255, 255 }, 116,
      0x01 | 0x04 },

    { 114, 114, { 22, 23, 155, 167 }, 114 ,
      0x01 | 0x04 },

    { 255, 140, { 122, 38, 255, 255 }, 140,
      0x01 | 0x04 },
    { 255, 272, { 7, 8, 9, 10 }, 272,
      0x01 | 0x04 },

    { 114, 274, { 91, 92, 93, 94 }, 274,
      0x08 | 0x01 | 0x04 },
    { 114, 274, { 105, 106, 107, 108 }, 274,
      0x08 | 0x01 | 0x04 },

    { 129, 130, { 252, 253, 255, 255 }, 130,
      0x08 | 0x02 | 0x10 | 0x04 },
};





static const EggGate sGates[] = {
    { 146, 147, { 76, 145, 275, 276, 261, 213, 245, 255 }, 100000,
      0x01 },
};



static int sEggsOn = -1;

int Port_EggsEnabled(void) {
    if (sEggsOn < 0) {
        const char *v = getenv("BT3_EGGS");
        sEggsOn = (v != ((void *)0) && v[0] == '1') ? 1 : 0;
    }
    return sEggsOn;
}

void Port_EggsSetEnabled(int on) { sEggsOn = on ? 1 : 0; }

int Port_EggsCost(int targetHp) {
    if (targetHp <= 0) {
        return 0;
    }
    return 1 + (targetHp - 1) / 10000;
}

int Port_EggsCostSum(const int *hp, int count) {
    int i, sum = 0;

    if (hp == ((void *)0)) {
        return 0;
    }
    for (i = 0; i < count; i++) {
        sum += Port_EggsCost(hp[i]);
    }
    return sum;
}

int Port_EggsRuleCount(void) { return ((int)(sizeof(sEggs) / sizeof(sEggs[0]))); }

const EggRule *Port_EggsRuleAt(int index) {
    if (index < 0 || index >= ((int)(sizeof(sEggs) / sizeof(sEggs[0])))) {
        return ((void *)0);
    }
    return &sEggs[index];
}

int Port_EggsResult(int absorber, int targetChara, int trigger, int *ruleIndex) {
    int i, k, hit;

    if (!Port_EggsEnabled() || absorber <= 0 || targetChara <= 0) {
        return 0;
    }
    for (i = 0; i < ((int)(sizeof(sEggs) / sizeof(sEggs[0]))); i++) {
        const EggRule *r = &sEggs[i];
        if (r->absorber != absorber) {
            continue;
        }
        if (r->trigger >= 0 && r->trigger != trigger) {
            continue;
        }
        hit = 0;
        for (k = 0; k < 4; k++) {
            if (r->targets[k] == 255) {
                continue;
            }
            if (r->targets[k] == targetChara) {
                hit = 1;
                break;
            }
        }
        if (!hit) {
            continue;
        }
        if (ruleIndex != ((void *)0)) {
            *ruleIndex = i;
        }
        return r->result > 0 ? r->result : -1;
    }
    return 0;
}

int Port_EggsAndroid13Ready(const int *presentTargets, const int *targetHp, int count) {
    int i, need14 = 0, need15 = 0;

    if (presentTargets == ((void *)0) || targetHp == ((void *)0)) {
        return 0;
    }
    for (i = 0; i < count; i++) {
        if (presentTargets[i] == 252 && targetHp[i] <= 0) {
            need14 = 1;
        }
        if (presentTargets[i] == 253 && targetHp[i] <= 0) {
            need15 = 1;
        }
    }
    return need14 && need15;
}

int Port_EggsGateCount(void) { return ((int)(sizeof(sGates) / sizeof(sGates[0]))); }

const EggGate *Port_EggsGateAt(int index) {
    if (index < 0 || index >= ((int)(sizeof(sGates) / sizeof(sGates[0])))) {
        return ((void *)0);
    }
    return &sGates[index];
}

const EggGate *Port_EggsGate(int source, int target) {
    int i;

    for (i = 0; i < ((int)(sizeof(sGates) / sizeof(sGates[0]))); i++) {
        if (sGates[i].source == source && sGates[i].target == target) {
            return &sGates[i];
        }
    }
    return ((void *)0);
}

int Port_EggsGateCost(int source, int target, const int *presentIds, const int *hp, int count) {
    const EggGate *g = Port_EggsGate(source, target);
    int k, j, cost = 0;

    if (g == ((void *)0) || !Port_EggsEnabled()) {
        return -1;
    }
    if (g->hpPerStock <= 0) {
        return 0;
    }
    for (k = 0; k < 8; k++) {
        int want = g->others[k];
        if (want == 255) {
            break;
        }
        for (j = 0; presentIds != ((void *)0) && hp != ((void *)0) && j < count; j++) {
            if (presentIds[j] == want && hp[j] > 0) {
                cost += hp[j] / g->hpPerStock;
                break;
            }
        }
    }
    return cost;
}

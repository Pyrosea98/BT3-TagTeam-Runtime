# 1 "/src/port/src/a11y_game.c"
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
# 1 "/src/port/src/a11y_game.c" 2
# 13 "/src/port/src/a11y_game.c"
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
# 24 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_wchar_t.h" 3
typedef unsigned short wchar_t;
# 104 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 2 3




# 1 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_null.h" 1 3
# 109 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 2 3
# 128 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 3
# 1 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_offsetof.h" 1 3
# 129 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 2 3
# 14 "/src/port/src/a11y_game.c" 2
# 1 "/usr/lib/llvm-22/lib/clang/22/include/stdint.h" 1 3
# 56 "/usr/lib/llvm-22/lib/clang/22/include/stdint.h" 3
# 1 "/usr/x86_64-w64-mingw32/include/stdint.h" 1 3
# 32 "/usr/x86_64-w64-mingw32/include/stdint.h" 3
# 1 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 1 3
# 103 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 3
# 1 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_wchar_t.h" 1 3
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
# 15 "/src/port/src/a11y_game.c" 2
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
# 16 "/src/port/src/a11y_game.c" 2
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
# 17 "/src/port/src/a11y_game.c" 2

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
# 19 "/src/port/src/a11y_game.c" 2
# 1 "port/include/plat_stages.h" 1
# 13 "port/include/plat_stages.h"
void PortStages_Init(void);
int PortStages_Count(void);
const char *PortStages_Name(int index);


int Port_IsAddedStage(int id);


int PortStages_Alias(const char *rel, char *out, unsigned n);
int PortStages_Find(const char *name);


extern char gPortStageNames[128][64];
extern int gPortExtraStageCount;
extern int gPortExtraStages[128];
# 20 "/src/port/src/a11y_game.c" 2
# 31 "/src/port/src/a11y_game.c"
extern int PortA11y_Begin(void);
extern const char *PortA11y_Tr(const char *label) __attribute__((format_arg(1)));

extern const char *PortA11y_TrSense(const char *sense, const char *label) __attribute__((format_arg(2)));


extern void PortA11y_Say(const char *text, int flags);
extern void PortA11y_Note(const char *text);
extern int PortA11y_Utf8(char *out, int cap, const uint16_t *str);
extern int gPortResim;
extern int Port_Setting(const char *name, int def);
extern void Port_AudioRefresh(void);


extern struct { int unk0[2]; int loadPack, loadRes, loadSprites; int flags; int mode; } *__ptr32 __uptr gProgress;






typedef struct {
    char unk0[0xA8];
    int flags;
    int cursor;
    int timer;
    int itemCount;
    int state;
    int mcState;
} A11yTitle;
_Static_assert(__builtin_offsetof(A11yTitle, mcState) == 0xBC, "Title");
extern A11yTitle *__ptr32 __uptr gTitle;




typedef struct {
    uint32_t *__ptr32 __uptr titleTbl;
    uint32_t *__ptr32 __uptr msgTbl;
    char unk08[8];
    int windowFlags;
    char unk14[0x64 - 0x14];
    int flags;
    int cursor;
    int msgIdx;
    int defCursor;
    int size;
    int layout;
    int titleIdx;
    int unk80;
    int choices;
} A11yDialog;
_Static_assert(__builtin_offsetof(A11yDialog, choices) == 0x84, "Dialog");
extern A11yDialog *__ptr32 __uptr gDialog;




typedef struct {
    char unk0[0x108];
    int flags;
    int cursor;
    int timer;
    int unk114;
    int items[12];
    int itemCount;
    int top;
} A11yMainMenu;
_Static_assert(__builtin_offsetof(A11yMainMenu, top) == 0x14C, "MainMenu");
extern A11yMainMenu *__ptr32 __uptr gMainMenu;





typedef struct {
    void *__ptr32 __uptr text;
    char unk04[0x98 - 0x04];
    uint16_t *__ptr32 __uptr str;
} A11yMsgWin;
_Static_assert(__builtin_offsetof(A11yMsgWin, str) == 0x98, "MsgWin");
extern A11yMsgWin *__ptr32 __uptr gMsgWin;


typedef struct {
    int col;
    int row;
    int form;
    int customCol;
    int customRow;
    int customPlate;
    int colorPlate;
    char unk1C[0x68 - 0x1C];
    int flags;
    int chara;
    int state;
    char unk74[0xF0 - 0x74];
} A11yCharSide;
_Static_assert(__builtin_offsetof(A11yCharSide, chara) == 0x6C && __builtin_offsetof(A11yCharSide, state) == 0x70, "CharSelSide");
_Static_assert(sizeof(A11yCharSide) == 0xF0, "CharSelSide");
# 143 "/src/port/src/a11y_game.c"
typedef struct {
    int col;
    int row;
    char unk08[0x3C - 0x08];
    int stage;
    int state;
    char unk44[0x4C - 0x44];
    int bgm;
    int bgmPlaying;
} A11yCharStage;
_Static_assert(__builtin_offsetof(A11yCharStage, state) == 0x40 && __builtin_offsetof(A11yCharStage, bgmPlaying) == 0x50, "CharSelStage");


typedef struct {
    int id;
    int formCount;
    int form[7];
} A11yChrCell;
_Static_assert(sizeof(A11yChrCell) == 0x24, "MChrCell");



typedef struct {
    char unk0[0x28];
    uint32_t *__ptr32 __uptr nameText;
    uint32_t *__ptr32 __uptr formText;
    char unk30[0x2FC - 0x30];
    int flags;
    char unk300[0x4F8 - 0x300];
    A11yCharSide *__ptr32 __uptr side[2];
    char unk500[0x554 - 0x500];
    A11yCharStage *__ptr32 __uptr stage;
    char unk558[0x560 - 0x558];
    A11yChrCell *__ptr32 __uptr cells[2];
    int cellCount[2];
    char unk570[0x33D8 - 0x570];
    int customCount[2];
    char unk33E0[0x37D0 - 0x33E0];
    int rows[2];
    int customRows[2];
    int colorCount[2];
    int stageRows;
    int players;
    char unk37F0[0x3800 - 0x37F0];
    int turn;
    int unk3804;
    int *__ptr32 __uptr bgmIds;
    int stageCount;
    int bgmCount;
} A11yCharSel;
_Static_assert(__builtin_offsetof(A11yCharSel, flags) == 0x2FC && __builtin_offsetof(A11yCharSel, side) == 0x4F8, "CharSel");
_Static_assert(__builtin_offsetof(A11yCharSel, stage) == 0x554 && __builtin_offsetof(A11yCharSel, cells) == 0x560, "CharSel");
_Static_assert(__builtin_offsetof(A11yCharSel, customCount) == 0x33D8 && __builtin_offsetof(A11yCharSel, rows) == 0x37D0, "CharSel");
_Static_assert(__builtin_offsetof(A11yCharSel, players) == 0x37EC && __builtin_offsetof(A11yCharSel, turn) == 0x3800, "CharSel");
_Static_assert(__builtin_offsetof(A11yCharSel, bgmIds) == 0x3808 && __builtin_offsetof(A11yCharSel, bgmCount) == 0x3810, "CharSel");
extern A11yCharSel *__ptr32 __uptr gCharSel;







typedef struct {
    int col;
    int row;
    int form;
    int recCol, recRow;
    int custom;
    int costume;
    char unk1C[0x30 - 0x1C];
} A11ySelEntry;
_Static_assert(__builtin_offsetof(A11ySelEntry, custom) == 0x14 && sizeof(A11ySelEntry) == 0x30, "LSelEntry");
# 225 "/src/port/src/a11y_game.c"
typedef struct {
    char unk0[0x14];
    uint32_t *__ptr32 __uptr nameText;
    uint32_t *__ptr32 __uptr formText;
    char unk1C[0x18C - 0x1C];
    int flags;
    char unk190[0x1A4 - 0x190];
    A11ySelEntry entry;
    char unk1D4[0x210 - 0x1D4];
    int image;
    int step;
    char unk218[0x220 - 0x218];
    int gridCount;
    A11yChrCell *__ptr32 __uptr grid;
    char unk228[0x1960 - 0x228];
    int rows;
    int customCount;
    int colorCount;
} A11ySoloSel;
_Static_assert(__builtin_offsetof(A11ySoloSel, flags) == 0x18C && __builtin_offsetof(A11ySoloSel, entry) == 0x1A4, "SoloSel");
_Static_assert(__builtin_offsetof(A11ySoloSel, step) == 0x214 && __builtin_offsetof(A11ySoloSel, grid) == 0x224, "SoloSel");
_Static_assert(__builtin_offsetof(A11ySoloSel, colorCount) == 0x1968, "SoloSel");
extern A11ySoloSel *__ptr32 __uptr gSoloSel;




typedef struct {
    char unk0[0x14];
    uint32_t *__ptr32 __uptr nameText;
    uint32_t *__ptr32 __uptr formText;
    char unk1C[0x1D8 - 0x1C];
    int flags;
    char unk1DC[0x1F8 - 0x1DC];
    A11ySelEntry entry[8];
    char unk378[0x3B4 - 0x378];
    int image;
    int cur;
    int step;
    char unk3C0[0x3C8 - 0x3C0];
    int gridCount;
    A11yChrCell *__ptr32 __uptr grid;
    char unk3D0[0x1B08 - 0x3D0];
    int rows;
    int customCount;
    int colorCount;
} A11yEntrySel;
_Static_assert(__builtin_offsetof(A11yEntrySel, flags) == 0x1D8 && __builtin_offsetof(A11yEntrySel, entry) == 0x1F8, "ESel");
_Static_assert(__builtin_offsetof(A11yEntrySel, image) == 0x3B4 && __builtin_offsetof(A11yEntrySel, step) == 0x3BC, "ESel");
_Static_assert(__builtin_offsetof(A11yEntrySel, grid) == 0x3CC && __builtin_offsetof(A11yEntrySel, colorCount) == 0x1B10, "ESel");
extern A11yEntrySel *__ptr32 __uptr gEntrySel;






typedef struct {
    char unk0[0x10C];
    int flags;
    int sel[5];
    int timer;
    int level;
    char unk12C[0x138 - 0x12C];
    int column;
    int value[2];
    int valueCount;
    int startState;
    char unk14C[0x184 - 0x14C];
    int resetState;
} A11yDuelMenu;
_Static_assert(__builtin_offsetof(A11yDuelMenu, level) == 0x128 && __builtin_offsetof(A11yDuelMenu, valueCount) == 0x144, "DuelMenu");
_Static_assert(__builtin_offsetof(A11yDuelMenu, resetState) == 0x184, "DuelMenu");
extern A11yDuelMenu *__ptr32 __uptr gDuelMenu;
# 311 "/src/port/src/a11y_game.c"
typedef struct {
    unsigned char cleared;
    char unk1[0xC - 1];
} A11yMissionRecord;

typedef struct {
    int defeated;
    int score;
    unsigned char rank, hours, minutes, seconds;
} A11ySurvRecord;

typedef struct {
    int flags;
    int val[3];
} A11ySaveSlot;

typedef struct {
    int chara;
    int score;
    unsigned char cleared;
    unsigned char unk9[3];
} A11ySimRank;

typedef struct {
    char unk0[0xC];
    int histLevel;
    A11ySaveSlot slot[9];
    char unkA0[0x210 - 0xA0];
    A11ySimRank simRank[10];
    char unk288[0x28C - 0x288];
    A11yMissionRecord mission[100];
    A11ySurvRecord surv[5];
    char unk778[0xA08 - 0x778];
    int tourOpen;
    int tourHour;
    int tourLevel;
    char unkA14[0xC34 - 0xA14];
    int rule[6];
    char unkC4C[0xE0C - 0xC4C];
    int trainClear[3];
    char unkE18[0x16A8 - 0xE18];
    int bgmVolume;
    int seVolume;
    char unk16B0[0x2EC8 - 0x16B0];
    unsigned char item[350];
    char unk3026[0x3028 - 0x3026];
    int money;
} A11ySave;
_Static_assert(sizeof(A11yMissionRecord) == 0xC && sizeof(A11ySaveSlot) == 0x10 && __builtin_offsetof(A11ySave, slot) == 0x10 &&
                   __builtin_offsetof(A11ySave, mission) == 0x28C && sizeof(A11ySurvRecord) == 0xC &&
                   __builtin_offsetof(A11ySave, surv) == 0x73C && sizeof(A11ySimRank) == 0xC && __builtin_offsetof(A11ySave, simRank) == 0x210 &&
                   __builtin_offsetof(A11ySave, tourLevel) == 0xA10 && __builtin_offsetof(A11ySave, rule) == 0xC34 &&
                   __builtin_offsetof(A11ySave, trainClear) == 0xE0C &&
                   __builtin_offsetof(A11ySave, seVolume) == 0x16AC && __builtin_offsetof(A11ySave, item) == 0x2EC8 &&
                   __builtin_offsetof(A11ySave, money) == 0x3028, "SaveData");


extern A11ySave *__ptr32 __uptr gSaveData;




static const char *const kMainMenuItems[11] = {
    "Dragon History", "Ultimate Battle", "Dragon World Tour", "Duel", "Dragon Net Battle", "Evolution Z",
    "Ultimate Training", "Data Center", "Character Reference", "Options", "Shenron",
};
static const char *const kTitleItems[2] = {"New Game", "Continue"};
static const char *const kYesNo[2] = {"Yes", "No"};

static const char *const kStageNames[0x23 + 1] = {
    "Wasteland - Noon", "Rocky Area - Noon", "Planet Namek", "Dying Namek", "World Tournament Stage - Noon",
    "Kami's Lookout", "Cell Games Arena - Evening", "Supreme Kai's World", "Hyperbolic Time Chamber",
    "City Ruins - Noon", "Mountain Road - Noon", "Islands", "Kame House", "Planet - Night", "Glacier",
    "Ruined Earth", "Outer Space", "Penguin Village", "Hell", "Desert - Noon", "King's Castle", "Muscle Tower",
    "Mount Paozu", "Wasteland - Evening", "Wasteland - Night", "Rocky Area - Evening", "Rocky Area - Night",
    "World Tournament Stage - Evening", "Cell Game - Noon", "City Ruins - Evening", "City Ruins - Night",
    "Desert - Evening", "Desert - Night", "Mountain Road - Evening", "Planet - Evening", "Random",
};

static const char *const kSongNames[20] = {
    "The Meteor", "Vital Burner", "Innocent World", "After The Fire", "Sweet Vibration", "Survive", "Heat Capacity",
    "Overture", "Shine", "Power Scale", "Edge of Spirit", "Caution !", "Menace", "Hot Soul", "High and Scream",
    "Shootout In Meteor", "Dynamite Battle", "Burnin' Up", "Wild Rush", "Evolution",
};

static const char *const kCellMarks[4] = {
    "Random", "Locked", "Custom characters", "Empty",
};


static const char *const kDuelTop[4] = {
    "1P vs CPU", "1P vs 2P", "CPU vs CPU", "Battle Settings",
};
static const char *const kDuelType[3] = {
    "Single Battle", "Team Battle", "DP Battle",
};
static const char *const kDuelDp[3] = {"10 DP", "15 DP", "20 DP"};
static const char *const kDuelSettings[6] = {
    "Duel Time", "CPU Level", "Referee", "Transformation", "Stage Destruction", "Restore Defaults",
};
static const char *const kDuelTime[5] = {
    "60", "90", "180", "240", "Infinite",
};
static const char *const kDuelCpu[5] = {
    "Very Weak", "Weak", "Normal", "Strong", "Very Strong",
};
static const char *const kDuelReferee[7] = {
    "Ox-King", "Videl", "Supreme Kai", "Shenron", "Announcer 1", "Announcer 2", "Announcer 3",
};

static int sAfterHeading;


static void heading(const char *text) {
    PortA11y_Say(text, 1);
    sAfterHeading = 1;
}


static int follow(void) {
    int flags = sAfterHeading ? 0 : 1;

    sAfterHeading = 0;
    return flags;
}


static void add_position(char *text, int cap, int index, int count) {
    size_t len = strlen(text);

    if (count > 1 && index >= 0 && index < count) {
        snprintf(text + len, cap - len, PortA11y_Tr(", %d of %d"), index + 1, count);
    }
}


static void say_item(const char *label, int index, int count, int flags) {
    char text[256];

    snprintf(text, sizeof(text), "%s", label);
    add_position(text, sizeof(text), index, count);
    PortA11y_Say(text, flags);
}






static int text_line(char *out, int cap, uint32_t *__ptr32 __uptr file, int n) {
    uint32_t ofs;
    uint16_t *__ptr32 __uptr str;

    out[0] = '\0';
    if (file == ((void*)0) || n < 0 || n >= 0x1000 || (uint32_t)n + 1 >= file[1] >> 2) {
        return 0;
    }
    ofs = file[n + 1] >> 2 << 2;
    if (ofs == 0 || ofs >= 0x200000) {
        return 0;
    }
    str = (uint16_t *__ptr32 __uptr)((uint8_t *__ptr32 __uptr)file + ofs);
    if (str[0] != 0xFEFF) {
        return 0;
    }
    return PortA11y_Utf8(out, cap, (const uint16_t *)str);
}


static void dialog(void) {
    static char said[1024], seen[1024];
    static int cursor = -1;
    char text[1024], body[1024];
    A11yDialog *__ptr32 __uptr d = gDialog;

    if (d == ((void*)0) || !(d->flags & 4)) {
        said[0] = seen[0] = '\0';
        cursor = -1;
        return;
    }
    if (d->layout == 0) {
        text_line(text, sizeof(text), d->msgTbl, d->msgIdx);
    } else {
        text_line(text, sizeof(text), d->titleTbl, d->titleIdx);
        if (text_line(body, sizeof(body), d->titleTbl, d->msgIdx) > 0 && strcmp(body, text) != 0) {
            snprintf(text + strlen(text), sizeof(text) - strlen(text), "%s%s", text[0] != '\0' ? ". " : "", body);
        }
    }
    if (strcmp(text, seen) != 0) {
        memcpy(seen, text, sizeof(seen));
        return;
    }
    if (text[0] != '\0' && strcmp(text, said) != 0) {
        memcpy(said, text, sizeof(said));
        heading(text);
        cursor = -1;
    }
    if (d->choices != 0 && (d->windowFlags & 2) && d->cursor != cursor && (d->cursor & ~1) == 0) {
        say_item(PortA11y_Tr(kYesNo[d->cursor]), d->cursor, 2, follow());
        cursor = d->cursor;
    }
}


static void title(void) {
    static int state = -1, cursor = -1;
    A11yTitle *__ptr32 __uptr t = gTitle;

    if (gProgress->mode != 1 || t == ((void*)0)) {
        state = cursor = -1;
        return;
    }
    if (t->mcState != 0 || (t->flags & (1 | 2))) {
        cursor = -1;
        return;
    }
    if (t->state == 1 && state != 1) {
        heading(PortA11y_Tr("Press START button"));
    }
    if (t->state == 2 && t->cursor != cursor && t->cursor >= 0 && t->cursor < 2 && t->itemCount >= 1) {
        say_item(PortA11y_Tr(kTitleItems[t->cursor]), t->cursor, t->itemCount, follow());
        cursor = t->cursor;
    }
    state = t->state;
}



static void main_menu(void) {
    static int open, item = -1;
    A11yMainMenu *__ptr32 __uptr m = gMainMenu;
    int index, cur;

    if (gProgress->mode != 4 || m == ((void*)0)) {
        open = 0;
        item = -1;
        return;
    }
    if (m->itemCount < 1 || m->itemCount > 12 || m->top < 0 || m->cursor < 0 ||
        (m->flags & (1 | 2))) {
        return;
    }
    index = (m->top + m->cursor + 1) % m->itemCount;
    cur = m->items[index];
    if (cur < 0 || cur > 11) {
        return;
    }
    if (!open) {
        heading(PortA11y_Tr("Main Menu"));
        open = 1;
    }
    if (cur != item) {
        say_item(cur == 11 ? "Tenkaichi Budokai Online" : PortA11y_Tr(kMainMenuItems[cur]), index, m->itemCount, follow());
        item = cur;
    }
}




typedef struct {
    char unk0[0x84];
    int flags;
    int cur;
} A11yUbMenu;
_Static_assert(__builtin_offsetof(A11yUbMenu, cur) == 0x88, "UbMenu");
extern A11yUbMenu *__ptr32 __uptr gUbMenu;
extern int gUbMenuPlate3Open;






static const char *const kUbMenuItems[4] = {
    "Sim Dragon", "Mission 100", "Survival", "Disc Fusion",
};

static void ub_menu(void) {
    static int item = -1;
    A11yUbMenu *__ptr32 __uptr m = gUbMenu;
    int count = 4, index;

    if (m == ((void*)0)) {
        item = -1;
        return;
    }
    if (m->cur < 0 || m->cur >= 4 || (m->flags & (1 | 2))) {
        return;
    }
    index = m->cur;
    if (gUbMenuPlate3Open == 0) {
        count--;
        index -= index > 2;
    }
    if (m->cur != item) {
        say_item(PortA11y_Tr(kUbMenuItems[m->cur]), index, count, follow());
        item = m->cur;
    }
}




typedef struct {
    char unk0[0x10];
    uint32_t *__ptr32 __uptr text;
    char unk14[0x1E0 - 0x14];
    int flags;
    int cursor;
    char unk1E8[0x204 - 0x1E8];
    int dlgStep;
    char unk208[0x25C - 0x208];
    int have[2];
} A11yDiscFusion;
_Static_assert(__builtin_offsetof(A11yDiscFusion, cursor) == 0x1E4 && __builtin_offsetof(A11yDiscFusion, dlgStep) == 0x204 &&
                   __builtin_offsetof(A11yDiscFusion, have) == 0x25C, "DiscFusion");
extern A11yDiscFusion *__ptr32 __uptr gDiscFusion;







static void disc_fusion(void) {
    static int item = -1;
    A11yDiscFusion *__ptr32 __uptr d = gDiscFusion;
    char line[256];
    int cur;

    if (d == ((void*)0)) {
        item = -1;
        return;
    }
    cur = d->cursor;
    if (!(d->flags & 4) || (d->flags & (1 | 2)) || d->dlgStep != 0 ||
        cur < 0 || cur >= 2 || cur == item) {
        return;
    }
    if (text_line(line, sizeof(line), d->text, (d->have[cur] ? 0x15C : 0x15A) + cur) > 0) {
        say_item(line, cur, 2, follow());
    }
    item = cur;
}





typedef struct {
    char unk0[0x18];
    int kind;
    int rule;
    int opp[5];
} A11yMisDef;
_Static_assert(sizeof(A11yMisDef) == 0x34, "MisSelDef");

typedef struct {
    int chara;
    char unk4[0x2C - 4];
} A11yMisOpp;
_Static_assert(sizeof(A11yMisOpp) == 0x2C, "MisSelOpp");

typedef struct {
    char unk0[0xC];
    uint32_t *__ptr32 __uptr text;
    char unk10[0x3E8 - 0x10];
    A11yMisDef *__ptr32 __uptr missions;
    A11yMisOpp *__ptr32 __uptr opps;
    char unk3F0[0x4BC - 0x3F0];
    int flags;
    int row;
    char unk4C4[0x4DC - 0x4C4];
    int level;
    char unk4E0[0x4FC - 0x4E0];
    int pageCount;
    int page;
    int mission;
} A11yMisSel;
_Static_assert(__builtin_offsetof(A11yMisSel, flags) == 0x4BC && __builtin_offsetof(A11yMisSel, level) == 0x4DC &&
                   __builtin_offsetof(A11yMisSel, mission) == 0x504, "MisSel");
extern A11yMisSel *__ptr32 __uptr gMisSel;
# 706 "/src/port/src/a11y_game.c"
static void mission_select(void) {
    static int level = -1, mission = -1, page = -1;
    A11yMisSel *__ptr32 __uptr m = gMisSel;
    A11yMisDef *__ptr32 __uptr def;
    char text[512], line[256];
    int cur, n, i, opps = 0;

    if (m == ((void*)0)) {
        level = mission = page = -1;
        return;
    }
    if (!(m->flags & 4) || (m->flags & (1 | 2)) || m->row < 0 ||
        m->row >= 5 || m->page < 0 || m->page >= m->pageCount) {
        return;
    }
    cur = m->level == 0 ? m->page * 5 + m->row : m->mission;
    if ((m->level != 0 && m->level != 1) || cur < 0 || cur >= 100 || (m->level == level && cur == mission)) {
        return;
    }
    n = 0;
    if (m->level == 0) {
        if (m->page != page && m->pageCount > 1) {
            n = snprintf(text, sizeof(text), PortA11y_Tr("Page %d of %d: "), m->page + 1, m->pageCount);
        }
        n += snprintf(text + n, sizeof(text) - n, PortA11y_Tr("Mission %d"), cur + 1);
        if (text_line(line, sizeof(line), m->text, 0xD8 + cur) > 0) {
            n += snprintf(text + n, sizeof(text) - n, ", %s", line);
        }
        if (gSaveData != ((void*)0) && gSaveData->mission[cur].cleared) {
            snprintf(text + n, sizeof(text) - n, "%s", PortA11y_Tr(", cleared"));
        }
    } else {
        if (m->missions == ((void*)0) || m->opps == ((void*)0)) {
            return;
        }
        def = &m->missions[cur];
        if (text_line(line, sizeof(line), m->text, 0x148 + def->kind) > 0) {
            n += snprintf(text + n, sizeof(text) - n, "%s. ", line);
        }
        if (def->rule != 0 && text_line(line, sizeof(line), m->text, 0x156 + def->rule) > 0) {
            n += snprintf(text + n, sizeof(text) - n, "%s. ", line);
        }
        for (i = 0; i < 5 && (unsigned)def->opp[i] < 1024 && m->opps[def->opp[i]].chara != 0x3E7; i++) {
            opps++;
        }
        snprintf(text + n, sizeof(text) - n, "%d %s", opps,
                 PortA11y_Tr(opps == 1 ? "opponent" : "opponents"));
    }
    PortA11y_Say(text, follow());
    level = m->level;
    mission = cur;
    page = m->page;
}






typedef struct {
    char unk0[0x10];
    int prize[2][3];
    char unk28[0x64 - 0x28];
} A11yTourInfo;
_Static_assert(sizeof(A11yTourInfo) == 0x64, "TourInfo");

typedef struct {
    char unk0[0x108];
    int flags;
    int cursor[5];
    char unk120[0x12C - 0x120];
    int level;
    char unk130[0x144 - 0x130];
    A11yTourInfo *__ptr32 __uptr info;
} A11yTourMenu;
_Static_assert(__builtin_offsetof(A11yTourMenu, level) == 0x12C && __builtin_offsetof(A11yTourMenu, info) == 0x144, "TourMenu");
extern A11yTourMenu *__ptr32 __uptr gTourMenu;
# 795 "/src/port/src/a11y_game.c"
static const char *const kTourTop[2] = {
    "Open tournament", "Free play",
};
static const char *const kTourNames[5] = {
    "World Tournament", "Cell Games", "Other World Tournament", "Yamcha Game", "Tenkaichi Budokai",
};
static const char *const kTourLevels[3] = {
    "Novice", "Advanced", "Expert",
};

static void tour_menu(void) {
    static int level = -1, item = -1;
    A11yTourMenu *__ptr32 __uptr m = gTourMenu;
    char text[256];
    int cur, open, n;

    if (m == ((void*)0)) {
        level = item = -1;
        return;
    }
    if (!(m->flags & 4) || (m->flags & (1 | 2)) ||
        m->level < 0 || m->level > 4) {
        return;
    }
    cur = m->cursor[m->level];
    if (m->level == level && cur == item) {
        return;
    }
    level = m->level;
    item = cur;
    open = m->cursor[0] == 0;
    switch (m->level) {
    case 0:
        if (cur >= 0 && cur < 2) {
            say_item(PortA11y_Tr(kTourTop[cur]), cur, 2, follow());
        }
        break;
    case 1:
        if (cur < 0 || cur >= 5) {
            break;
        }
        n = snprintf(text, sizeof(text), "%s", PortA11y_Tr(kTourNames[cur]));
        if (open && gSaveData != ((void*)0) && !(gSaveData->tourOpen & (1 << cur))) {
            snprintf(text + n, sizeof(text) - n, "%s", PortA11y_Tr(", closed"));
        } else if (open && gSaveData != ((void*)0) && m->info != ((void*)0) && gSaveData->tourLevel >= 0 &&
                   gSaveData->tourLevel < 3) {
            snprintf(text + n, sizeof(text) - n, PortA11y_Tr(", prizes %d and %d"),
                     m->info[cur].prize[0][gSaveData->tourLevel], m->info[cur].prize[1][gSaveData->tourLevel]);
        }
        say_item(text, cur, 5, follow());
        break;
    case 3:
        if (cur >= 0 && cur < 3) {
            snprintf(text, sizeof(text), PortA11y_Tr("Level: %s"), PortA11y_Tr(kTourLevels[cur]));
            say_item(text, open ? -1 : cur, 3, follow());
        }
        break;
    case 4:
        if (cur >= 0 && cur < 8) {
            snprintf(text, sizeof(text), PortA11y_Tr("Entrants: %d"), cur + 1);
            say_item(text, -1, 1, follow());
        }
        break;
    default:
        break;
    }
}




typedef struct {
    char unk0[0x1CC];
    int flags;
    int cursor[3];
    char unk1DC[0x1EC - 0x1DC];
    int focus;
    int script;
    int items[9];
    int itemCount;
    char unk21C[0x228 - 0x21C];
    int percent;
} A11yHistSel;
_Static_assert(__builtin_offsetof(A11yHistSel, focus) == 0x1EC && __builtin_offsetof(A11yHistSel, percent) == 0x228, "HistSel");
extern A11yHistSel *__ptr32 __uptr gHistSel;
# 889 "/src/port/src/a11y_game.c"
static const int kHistEpisodes[8] = {3, 4, 7, 5, 16, 5, 4, 4};

static const char *const kHistMenu[2] = {
    "Choose a saga", "Level",
};
static const char *const kHistLevels[3] = {
    "Easy", "Normal", "Hard",
};

static int bit_count(unsigned v) {
    int n = 0;

    for (; v != 0; v &= v - 1) {
        n++;
    }
    return n;
}

static const char *hist_level(int level) {
    return level >= 0 && level < 3 ? PortA11y_Tr(kHistLevels[level]) : "";
}

static void hist_select(void) {
    static int focus = -1, item = -1, told = 0;
    A11yHistSel *__ptr32 __uptr m = gHistSel;
    char text[256];
    int cur, id, real, i, n;


    if (m == ((void*)0) || gProgress == ((void*)0) || gProgress->mode != 6) {
        focus = item = -1;
        told = 0;
        return;
    }
    if (!(m->flags & 4) || (m->flags & (1 | 2)) || m->script != 0 ||
        m->focus < 0 || m->focus > 2) {
        return;
    }
    cur = m->cursor[m->focus];
    if (m->focus == focus && cur == item) {
        return;
    }
    focus = m->focus;
    item = cur;
    switch (m->focus) {
    case 0:
        if (cur < 0 || cur > 1) {
            break;
        }
        n = snprintf(text, sizeof(text), "%s", PortA11y_Tr(kHistMenu[cur]));
        if (cur == 1 && gSaveData != ((void*)0)) {
            snprintf(text + n, sizeof(text) - n, ": %s", hist_level(gSaveData->histLevel));
        }
        say_item(text, cur, 2, follow());
        if (!told) {
            snprintf(text, sizeof(text), PortA11y_Tr("Completed: %d percent"), m->percent);
            PortA11y_Say(text, 0);
            told = 1;
        }
        break;
    case 1:
        if (cur < 0 || cur >= m->itemCount || cur >= 9) {
            break;
        }
        id = m->items[cur];
        for (real = 0, i = 0; i < m->itemCount && i < 9; i++) {
            real += m->items[i] != 9;
        }
        if (id == 9) {
            say_item(PortA11y_Tr("Empty"), -1, 1, follow());
            break;
        }
        if (id == 8) {
            say_item(PortA11y_Tr("Watch the ending"), cur, real, follow());
            break;
        }
        n = snprintf(text, sizeof(text), "Saga %d", id + 1);
        if (gSaveData != ((void*)0) && id >= 0 && id < 8) {
            if (gSaveData->slot[id].flags & 2) {
                n += snprintf(text + n, sizeof(text) - n, PortA11y_Tr(", new"));
            }
            snprintf(text + n, sizeof(text) - n, PortA11y_Tr(", %d of %d episodes cleared"),
                     bit_count((unsigned)gSaveData->slot[id].val[1]), kHistEpisodes[id]);
        }
        say_item(text, cur, real, follow());
        break;
    default:
        if (cur >= 0 && cur < 3) {
            snprintf(text, sizeof(text), PortA11y_Tr("Level: %s"), hist_level(cur));
            say_item(text, cur, 3, follow());
        }
        break;
    }
}




typedef struct {
    char unk0[0xF4];
    int flags;
    int cursor[2];
    char unk100[0x104 - 0x100];
    int focus;
    char unk108[0x114 - 0x108];
    int step;
    char unk118[0x128 - 0x118];
    int items[16];
    int itemCount;
    char unk16C[0x178 - 0x16C];
    int itemMax;
} A11yModeMenu;
_Static_assert(__builtin_offsetof(A11yModeMenu, step) == 0x114 && __builtin_offsetof(A11yModeMenu, itemMax) == 0x178, "ModeMenu");
extern A11yModeMenu *__ptr32 __uptr gModeMenu;





static void episode_list(void) {
    static int item = -1;
    A11yModeMenu *__ptr32 __uptr m = gModeMenu;
    char text[256];
    int cur, id, saga, real, i, n;

    if (m == ((void*)0) || gProgress == ((void*)0) || gProgress->mode != 7) {
        item = -1;
        return;
    }
    if (!(m->flags & 4) || (m->flags & (1 | 2)) || m->focus != 0 ||
        m->step != 0) {
        item = -1;
        return;
    }
    cur = m->cursor[0];
    if (cur == item || cur < 0 || cur >= m->itemCount || cur >= 16) {
        return;
    }
    item = cur;
    id = m->items[cur];
    if (id == m->itemMax) {
        return;
    }
    for (real = 0, i = 0; i < m->itemCount && i < 16; i++) {
        real += m->items[i] != m->itemMax;
    }
    n = snprintf(text, sizeof(text), PortA11y_Tr("Episode %d"), id + 1);
    saga = gProgress != ((void*)0) ? ((int *__ptr32 __uptr)gProgress)[(0x34 / 4)] : -1;
    if (gSaveData != ((void*)0) && saga >= 0 && saga < 9 && id >= 0 && id < 32) {
        if (gSaveData->slot[saga].val[2] & (1 << id)) {
            n += snprintf(text + n, sizeof(text) - n, PortA11y_TrSense("episode", ", new"));
        }
        if (gSaveData->slot[saga].val[1] & (1 << id)) {
            snprintf(text + n, sizeof(text) - n, PortA11y_TrSense("episode", ", cleared"));
        }
    }
    say_item(text, cur, real, follow());
}





typedef struct {
    char unk0[0x420];
    uint32_t *__ptr32 __uptr text;
    char unk424[0x444 - 0x424];
    int sel[2];
    char unk44C[0x458 - 0x44C];
    int level;
    int top;
    int row;
    char unk464[0x478 - 0x464];
    int flags;
    char unk47C[0x1994 - 0x47C];
    int nameLine[3][15];
    char unk1A48[0x1BB0 - 0x1A48];
    int count[3];
} A11yTrain;
_Static_assert(__builtin_offsetof(A11yTrain, level) == 0x458 && __builtin_offsetof(A11yTrain, nameLine) == 0x1994 &&
                   __builtin_offsetof(A11yTrain, count) == 0x1BB0, "Train");
extern A11yTrain *__ptr32 __uptr gTrain;







static const char *const kTrainTop[2] = {
    "Free practice, choose a character", "Lessons",
};

static void train_menu(void) {
    static int level = -1, item = -1;
    A11yTrain *__ptr32 __uptr m = gTrain;
    char text[256], name[200];
    int cur = -1, class, done, n;

    if (m == ((void*)0)) {
        level = item = -1;
        return;
    }
    if ((m->flags & 8) || m->level < 0 || m->level > 2) {
        level = -1;
        return;
    }
    class = m->sel[1];
    cur = m->level == 2 ? m->top + m->row : m->sel[m->level];
    if (m->level == level && cur == item) {
        return;
    }
    level = m->level;
    item = cur;
    switch (m->level) {
    case 0:
        if (cur >= 0 && cur < 2) {
            say_item(PortA11y_Tr(kTrainTop[cur]), cur, 2, follow());
        }
        break;
    case 1:
        if (cur < 0 || cur >= 3) {
            break;
        }
        n = snprintf(text, sizeof(text), PortA11y_Tr("Class %d"), cur + 1);
        if (gSaveData != ((void*)0) && m->count[cur] > 0 && m->count[cur] <= 15) {
            snprintf(text + n, sizeof(text) - n, PortA11y_Tr(", %d of %d lessons cleared"),
                     bit_count((unsigned)gSaveData->trainClear[cur] & ((1U << m->count[cur]) - 1)), m->count[cur]);
        }
        say_item(text, cur, 3, follow());
        break;
    default:
        if (class < 0 || class >= 3 || cur < 0 || cur >= m->count[class] || cur >= 15) {
            break;
        }
        if (!text_line(name, sizeof(name), m->text, m->nameLine[class][cur])) {
            snprintf(name, sizeof(name), PortA11y_Tr("Lesson %d"), cur + 1);
        }
        done = gSaveData != ((void*)0) && (gSaveData->trainClear[class] & (1 << cur));
        snprintf(text, sizeof(text), "%s%s", name, done ? PortA11y_Tr(", cleared") : "");
        say_item(text, cur, m->count[class], follow());
        break;
    }
}




typedef struct {
    char unk0[0x8];
    uint32_t *__ptr32 __uptr text;
    char unkC[0x2F0 - 0xC];
    int flags;
    int cur[2];
    char unk2FC[0x308 - 0x2FC];
    int level;
} A11ySurvSel;
_Static_assert(__builtin_offsetof(A11ySurvSel, flags) == 0x2F0 && __builtin_offsetof(A11ySurvSel, level) == 0x308, "SurvSel");
extern A11ySurvSel *__ptr32 __uptr gSurvSel;






static void survival_select(void) {
    static int level = -1, item = -1;
    A11ySurvSel *__ptr32 __uptr m = gSurvSel;
    A11ySurvRecord *__ptr32 __uptr r;
    char text[256], name[200];
    int cur, n;

    if (m == ((void*)0)) {
        level = item = -1;
        return;
    }
    cur = m->cur[0];
    if (!(m->flags & 4) || (m->flags & (1 | 2)) || cur < 0 ||
        cur >= 3 || (m->level == level && cur == item)) {
        return;
    }
    level = m->level;
    item = cur;
    if (!text_line(name, sizeof(name), m->text, 0x13C + cur)) {
        snprintf(name, sizeof(name), PortA11y_Tr("Course %d"), cur + 1);
    }
    if (m->level != 0) {
        snprintf(text, sizeof(text),
                 PortA11y_Tr("%s: X to start, triangle to go back"), name);
        PortA11y_Say(text, follow());
        return;
    }
    snprintf(text, sizeof(text), "%s", name);
    add_position(text, sizeof(text), cur, 3);
    n = (int)strlen(text);
    r = gSaveData != ((void*)0) ? &gSaveData->surv[cur] : ((void*)0);
    if (r != ((void*)0) && r->defeated > 0) {
        snprintf(text + n, sizeof(text) - n,
                 PortA11y_Tr(". Best: %d opponents beaten, time %d:%02d:%02d, score %d"),
                 r->defeated, r->hours, r->minutes, r->seconds, r->score * 100);
    }
    PortA11y_Say(text, follow());
}




typedef struct {
    char unk0[0xC];
    uint32_t *__ptr32 __uptr text;
    char unk10[0x170 - 0x10];
    int flags;
    int cur[6];
    char unk18C[0x190 - 0x18C];
    int level;
    char unk194[0x1B8 - 0x194];
    int top;
    int cursor;
    int page;
} A11ySimTop;
_Static_assert(__builtin_offsetof(A11ySimTop, flags) == 0x170 && __builtin_offsetof(A11ySimTop, level) == 0x190 &&
               __builtin_offsetof(A11ySimTop, top) == 0x1B8 && __builtin_offsetof(A11ySimTop, page) == 0x1C0, "SimTop");
extern A11ySimTop *__ptr32 __uptr gSimTop;
# 1224 "/src/port/src/a11y_game.c"
static const char *const kSimTopPlates[3] = {
    "Start", "Ranking", "How to play",
};


static void sim_rank_row(char *out, int cap, int row) {
    A11ySimRank *__ptr32 __uptr r = gSaveData != ((void*)0) ? &gSaveData->simRank[row] : ((void*)0);

    if (r == ((void*)0) || r->score <= 0) {
        snprintf(out, cap, PortA11y_Tr("Rank %d: no record"), row + 1);
        return;
    }
    snprintf(out, cap, PortA11y_Tr("Rank %d: %d points%s"), row + 1, r->score * 100,
             r->cleared ? PortA11y_TrSense("ranking", ", cleared") : "");
}

static void sim_top(void) {
    static int level = -1, item = -1, top = -1, page = -1;
    A11ySimTop *__ptr32 __uptr m = gSimTop;
    char text[1024];
    int i, n;

    if (m == ((void*)0)) {
        level = item = top = page = -1;
        return;
    }
    if (!(m->flags & 4) || (m->flags & (1 | 2))) {
        return;
    }
    switch (m->level) {
    case 0:
        if (m->cur[0] < 0 || m->cur[0] >= 3 || (level == 0 && m->cur[0] == item)) {
            return;
        }
        level = m->level;
        item = m->cur[0];
        say_item(PortA11y_Tr(kSimTopPlates[item]), item, 3, follow());
        break;
    case 1:
        if (m->top < 0 || m->top > 10 - 5 || (level == 1 && m->top == top)) {
            return;
        }
        if (level != 1) {

            n = 0;
            for (i = 0; i < 5 && n < (int)sizeof(text) - 2; i++) {
                sim_rank_row(text + n, (int)sizeof(text) - n - 2, m->top + i);
                n = (int)strlen(text);
                text[n++] = '.';
                text[n++] = ' ';
                text[n] = '\0';
            }
            PortA11y_Say(text, follow());
        } else {

            sim_rank_row(text, sizeof(text), m->top > top ? m->top + 5 - 1 : m->top);
            PortA11y_Say(text, 1);
        }
        level = m->level;
        top = m->top;
        break;
    case 2:
        if (m->page < 0 || m->page >= 11 || (level == 2 && m->page == page)) {
            return;
        }
        level = m->level;
        page = m->page;
        n = text_line(text, sizeof(text) - 40, m->text, page);
        snprintf(text + n, sizeof(text) - n, PortA11y_Tr("%sPage %d of %d"), n > 0 ? ". " : "",
                 page + 1, 11);
        PortA11y_Say(text, follow());
        break;
    }
}



static char sNameCache[0xA1][64];



static void chara_name(char *out, int cap, uint32_t *__ptr32 __uptr nameText, uint32_t *__ptr32 __uptr formText, int chara) {
    char form[256];
    size_t len;

    if (text_line(out, cap, nameText, chara) == 0) {
        if (chara >= 0xA1 && chara < 0xA1 + 4) {
            snprintf(out, cap, "%s", PortA11y_Tr(kCellMarks[chara - 0xA1]));
        } else {
            snprintf(out, cap, PortA11y_Tr("Character %d"), chara);
        }
        return;
    }
    if (text_line(form, sizeof(form), formText, chara) > 0 && strcmp(form, out) != 0) {
        len = strlen(out);
        snprintf(out + len, cap - len, ", %s", form);
    }
    if (chara >= 0 && chara < 0xA1) {
        snprintf(sNameCache[chara], sizeof(sNameCache[chara]), "%s", out);
    }
}


static void name_cache_fill(uint32_t *__ptr32 __uptr nameText, uint32_t *__ptr32 __uptr formText) {
    char name[1024];
    int chara, lines = 0xA1;

    if (nameText == ((void*)0)) {
        return;
    }

    if (nameText[1] >> 2 != 0 && (int)(nameText[1] >> 2) - 1 < lines) {
        lines = (int)(nameText[1] >> 2) - 1;
    }
    for (chara = 0; chara < lines; chara++) {
        chara_name(name, sizeof(name), nameText, formText, chara);
    }
}


static void cached_name(char *out, int cap, int chara) {
    if (chara >= 0 && chara < 0xA1 && sNameCache[chara][0] != '\0') {
        snprintf(out, cap, "%s", sNameCache[chara]);
    } else {
        snprintf(out, cap, PortA11y_Tr("Character %d"), chara);
    }
}

static void char_name(char *out, int cap, A11yCharSel *__ptr32 __uptr cs, int chara) {
    chara_name(out, cap, cs->nameText, cs->formText, chara);
}




typedef struct {
    unsigned short flags;
    unsigned short unk2;
    int chara;
    int costume;
    int player;
    char unk10[0x28 - 0x10];
} A11yBrkEntrant;

typedef struct {
    unsigned short flags;
    unsigned short ent[2];
    char unk6[0x10 - 0x6];
} A11yTourMatch;

typedef struct {
    char unk0[0x24];
    uint32_t *__ptr32 __uptr nameText;
    uint32_t *__ptr32 __uptr formText;
    char unk2C[0x2DC - 0x2C];
    int flags;
    int voiceLine;
    int winSide;
    char unk2E8[0x1A44 - 0x2E8];
    int round;
    int match;
    char unk1A4C[0x1A68 - 0x1A4C];
    A11yBrkEntrant ent[17];
    A11yTourMatch m[16];
} A11yBracket;
_Static_assert(sizeof(A11yBrkEntrant) == 0x28 && sizeof(A11yTourMatch) == 0x10, "Bracket");
_Static_assert(__builtin_offsetof(A11yBracket, flags) == 0x2DC && __builtin_offsetof(A11yBracket, round) == 0x1A44 &&
               __builtin_offsetof(A11yBracket, ent) == 0x1A68 && __builtin_offsetof(A11yBracket, m) == 0x1D10, "Bracket");
extern A11yBracket *__ptr32 __uptr gBracket;
# 1402 "/src/port/src/a11y_game.c"
static void brk_entrant(char *out, int cap, A11yBracket *__ptr32 __uptr b, int e) {
    A11yBrkEntrant *__ptr32 __uptr p;
    size_t len;

    if (e < 0 || e >= 17) {
        snprintf(out, cap, "%s", PortA11y_Tr("nobody"));
        return;
    }
    p = &b->ent[e];
    chara_name(out, cap, b->nameText, b->formText, (p->flags & 0x10) ? 0xA3 : p->chara);
    if (p->flags & 1) {
        len = strlen(out);
        snprintf(out + len, cap - len, PortA11y_Tr(" (player %d)"), p->player + 1);
    }
}

static void bracket(void) {
    static int input = 0, moving = 0, match = -1;
    A11yBracket *__ptr32 __uptr b = gBracket;
    A11yTourMatch *__ptr32 __uptr mt;
    char text[640], left[256], right[256];
    int n;

    if (b == ((void*)0)) {
        input = moving = 0;
        match = -1;
        return;
    }
    if (b->match < 0 || b->match >= 16) {
        return;
    }
    mt = &b->m[b->match];
    if ((b->flags & 0x20) && !moving && (b->winSide == 0 || b->winSide == 1)) {
        brk_entrant(left, sizeof(left), b, mt->ent[b->winSide]);
        snprintf(text, sizeof(text), PortA11y_Tr("%s wins"), left);
        PortA11y_Say(text, 1);
    }
    moving = (b->flags & 0x20) != 0;
    if (!(b->flags & 4)) {
        input = 0;
        return;
    }
    if (input && b->match == match) {
        return;
    }
    input = 1;
    match = b->match;
    brk_entrant(left, sizeof(left), b, mt->ent[0]);
    brk_entrant(right, sizeof(right), b, mt->ent[1]);
    if (mt->flags & 0x10) {
        n = snprintf(text, sizeof(text), "%s", "Final: ");
    } else {
        n = snprintf(text, sizeof(text), PortA11y_Tr("Round %d: "), b->round + 1);
    }
    snprintf(text + n, sizeof(text) - n, PortA11y_Tr("%s versus %s. X to go on"), left, right);
    PortA11y_Say(text, 0);
}


static struct { int state, pos, row, chara; } sSide[2];
static int sSideSaid;



static void char_side(A11yCharSel *__ptr32 __uptr cs, int i) {
    A11yCharSide *__ptr32 __uptr s = cs->side[i];
    A11yChrCell *__ptr32 __uptr cell;
    char text[1024], what[1024];
    int pos = 0, count = 0, cellIdx, newRow, flags;

    if (s == ((void*)0) || s->state < 0 || s->state > 7) {
        return;
    }
    newRow = s->state != sSide[i].state || s->row != sSide[i].row;
    what[0] = '\0';
    switch (s->state) {
    case 0:
        pos = s->col;
        char_name(what, sizeof(what), cs, s->chara);
        if (newRow && cs->rows[i] > 1) {
            snprintf(what + strlen(what), sizeof(what) - strlen(what), PortA11y_Tr(", row %d of %d"),
                     s->row + 1, cs->rows[i]);
        }
        break;
    case 1:
        pos = s->form;
        char_name(what, sizeof(what), cs, s->chara);
        cellIdx = s->col + s->row * 7;
        if (!(s->flags & 0x80) && cs->cells[i] != ((void*)0) && cellIdx >= 0 && cellIdx < cs->cellCount[i]) {
            cell = &cs->cells[i][cellIdx];
            count = cell->formCount >= 1 && cell->formCount <= 7 ? cell->formCount : 0;
        }
        break;
    case 2:
        pos = s->customPlate;
        count = cs->customRows[i];
        if (pos == 0) {
            snprintf(what, sizeof(what), "%s", PortA11y_Tr("No items"));
        } else {
            snprintf(what, sizeof(what), PortA11y_Tr("Item set %d"), pos);
        }
        break;
    case 3:
        snprintf(what, sizeof(what), "%s", PortA11y_Tr("Item panel"));
        break;
    case 4:
        sSide[i].state = s->state;
        return;
    case 5:
        pos = s->colorPlate;
        count = cs->colorCount[i];
        snprintf(what, sizeof(what), PortA11y_Tr("Costume %d"), pos + 1);
        break;
    case 6:
        pos = s->customCol + s->customRow * 7;
        count = cs->customCount[i];
        char_name(what, sizeof(what), cs, s->chara);
        break;
    case 7:
        snprintf(what, sizeof(what), "%s", PortA11y_Tr("Ready"));
        break;
    }
    if (s->state == sSide[i].state && pos == sSide[i].pos && s->row == sSide[i].row && s->chara == sSide[i].chara) {
        return;
    }
    sSide[i].state = s->state;
    sSide[i].pos = pos;
    sSide[i].row = s->row;
    sSide[i].chara = s->chara;
    add_position(what, sizeof(what), pos, count);
    flags = follow();
    if (i != sSideSaid) {
        snprintf(text, sizeof(text), PortA11y_Tr("Player %d: %s"), i + 1, what);
        if (sSideSaid != -1) {
            flags = 0;
        }
    } else {
        snprintf(text, sizeof(text), "%s", what);
    }
    sSideSaid = i;
    PortA11y_Say(text, flags);
}


static const char *stage_name(int id) {
    if (id >= 0 && id <= 0x23) {
        return PortA11y_Tr(kStageNames[id]);
    }
    if (id >= 0x2A && id - 0x2A < gPortExtraStageCount && id - 0x2A < 128) {
        return gPortStageNames[id - 0x2A];
    }
    return PortA11y_Tr("Locked");
}


static const char *song_name(int v) {
    if (v >= 0 && v < 20) {
        return kSongNames[v];
    }
    if (v == 0x18) {
        return PortA11y_TrSense("song", "Random");
    }
    if (v >= 0x1A && v - 0x1A < gPortSongCount && v - 0x1A < 256) {
        return gPortSongNames[v - 0x1A];
    }
    return PortA11y_TrSense("song", "Locked");
}





static void stage_pick(A11yCharStage *__ptr32 __uptr st, int *__ptr32 __uptr bgmIds, int bgmCount, int rows, int stStage,
                       int stBgm) {
    static int open, state, col, row, value;
    char text[1024];
    int v;

    if (st == ((void*)0)) {
        open = 0;
        state = -1;
        return;
    }
    if (bgmIds == ((void*)0) || bgmCount < 1 || bgmCount > 64) {
        return;
    }
    if (!open) {
        heading(PortA11y_Tr("Stage and music"));
        open = 1;
    }
    if (st->state == stStage && st->col == 6) {
        v = st->bgmPlaying >= 0 && st->bgmPlaying < bgmCount ? bgmIds[st->bgmPlaying] : -1;
        snprintf(text, sizeof(text), PortA11y_Tr("Music: %s"), song_name(v));
    } else if (st->state == stStage) {
        v = st->stage;
        snprintf(text, sizeof(text), "%s", stage_name(v));
        if ((st->row != row || state != stStage) && rows > 1) {
            snprintf(text + strlen(text), sizeof(text) - strlen(text), PortA11y_Tr(", row %d of %d"),
                     st->row + 1, rows);
        }
    } else if (st->state == stBgm && st->bgm >= 0 && st->bgm < bgmCount) {
        v = bgmIds[st->bgm];
        snprintf(text, sizeof(text), "%s", song_name(v));
        add_position(text, sizeof(text), st->bgm, bgmCount);
    } else {
        return;
    }
    if (st->state == state && st->col == col && st->row == row && v == value) {
        return;
    }
    state = st->state;
    col = st->col;
    row = st->row;
    value = v;
    PortA11y_Say(text, follow());
}



static void char_select(void) {
    static int open, stage;
    A11yCharSel *__ptr32 __uptr cs = gCharSel;
    int i;

    if (cs == ((void*)0) || !(cs->flags & 2)) {
        open = 0;
        return;
    }
    if (cs->flags & 8) {
        return;
    }
    if (!open) {
        heading(PortA11y_Tr("Character select"));
        name_cache_fill(cs->nameText, cs->formText);
        open = 1;
        stage = 0;
        sSideSaid = -1;
        for (i = 0; i < 2; i++) {
            sSide[i].state = sSide[i].pos = sSide[i].row = sSide[i].chara = -1;
        }
    }
    if (cs->flags & 4) {
        if (!stage) {
            stage = 1;
            stage_pick(((void*)0), ((void*)0), 0, 0, 0, 0);
        }
        if (cs->stage != ((void*)0)) {
            stage_pick(cs->stage, cs->bgmIds, cs->bgmCount, cs->stageRows, 8, 9);
        }
        return;
    }
    if (stage) {
        stage = 0;
        for (i = 0; i < 2; i++) {
            sSide[i].state = -1;
        }
    }
    for (i = 0; i < 2; i++) {
        if (cs->players == 1 || i <= cs->turn) {
            char_side(cs, i);
        }
    }
}


typedef struct {
    uint32_t *__ptr32 __uptr nameText;
    uint32_t *__ptr32 __uptr formText;
    A11ySelEntry *__ptr32 __uptr entry;
    A11yChrCell *__ptr32 __uptr grid;
    int gridCount, image, step, rows, customCount, colorCount;
} A11yPick;


static struct { int step, pos, row, image, entrant; } sPick;



static void fighter_pick(const A11yPick *p, int entrant, int entrants) {
    A11ySelEntry *__ptr32 __uptr e = p->entry;
    A11yChrCell *__ptr32 __uptr cell;
    char text[1024], what[1024];
    int pos = 0, count = 0, cellIdx;
    size_t len;

    switch (p->step) {
    case 0:
        pos = e->col;
        chara_name(what, sizeof(what), p->nameText, p->formText, p->image);
        if ((p->step != sPick.step || e->row != sPick.row) && p->rows > 1) {
            len = strlen(what);
            snprintf(what + len, sizeof(what) - len, PortA11y_Tr(", row %d of %d"), e->row + 1, p->rows);
        }
        break;
    case 1:
        pos = e->form;
        chara_name(what, sizeof(what), p->nameText, p->formText, p->image);
        cellIdx = e->col + e->row * 7;
        if (p->grid != ((void*)0) && cellIdx >= 0 && cellIdx < p->gridCount) {
            cell = &p->grid[cellIdx];
            count = cell->formCount >= 1 && cell->formCount <= 7 ? cell->formCount : 0;
        }
        break;
    case 2:
        pos = e->custom;
        count = p->customCount;
        if (pos == 0) {
            snprintf(what, sizeof(what), "%s", PortA11y_Tr("No items"));
        } else {
            snprintf(what, sizeof(what), PortA11y_Tr("Item set %d"), pos);
        }
        break;
    case 3:
        snprintf(what, sizeof(what), "%s", PortA11y_Tr("Item panel"));
        break;
    case 5:
        pos = e->costume;
        count = p->colorCount;
        snprintf(what, sizeof(what), PortA11y_Tr("Costume %d"), pos + 1);
        break;
    default:
        sPick.step = p->step;
        return;
    }
    if (p->step == sPick.step && pos == sPick.pos && e->row == sPick.row && p->image == sPick.image &&
        entrant == sPick.entrant) {
        return;
    }
    add_position(what, sizeof(what), pos, count);
    if (entrant != sPick.entrant && entrants > 1) {
        snprintf(text, sizeof(text), PortA11y_Tr("Entrant %d of %d: %s"), entrant + 1, entrants,
                 what);
    } else {
        snprintf(text, sizeof(text), "%s", what);
    }
    sPick.step = p->step;
    sPick.pos = pos;
    sPick.row = e->row;
    sPick.image = p->image;
    sPick.entrant = entrant;
    PortA11y_Say(text, follow());
}


static void pick_open(const char *name) {
    heading(PortA11y_Tr(name));
    sPick.step = sPick.pos = sPick.row = sPick.image = sPick.entrant = -1;
}


static void solo_select(void) {
    static int open;
    A11ySoloSel *__ptr32 __uptr s = gSoloSel;
    A11yPick p;

    if (s == ((void*)0) || !(s->flags & 2)) {
        open = 0;
        return;
    }
    if (s->flags & 0x10) {
        return;
    }
    if (!open) {
        pick_open("Choose your fighter");
        open = 1;
    }
    p.nameText = s->nameText;
    p.formText = s->formText;
    p.entry = &s->entry;
    p.grid = s->grid;
    p.gridCount = s->gridCount;
    p.image = s->image;
    p.step = s->step;
    p.rows = s->rows;
    p.customCount = s->customCount;
    p.colorCount = s->colorCount;
    fighter_pick(&p, 0, 1);
}


static void entry_select(void) {
    static int open;
    A11yEntrySel *__ptr32 __uptr s = gEntrySel;
    A11yPick p;
    int cur = s != ((void*)0) ? s->cur : -1;
    int entrants = gProgress != ((void*)0) ? ((int *__ptr32 __uptr)gProgress)[(0x8C / 4)] : 8;

    if (s == ((void*)0) || !(s->flags & 4)) {
        open = 0;
        return;
    }
    if ((s->flags & 2) || cur < 0 || cur >= 8 || cur >= entrants) {

        return;
    }
    if (!open) {
        pick_open("Tournament entry");
        open = 1;
    }
    p.nameText = s->nameText;
    p.formText = s->formText;
    p.entry = &s->entry[cur];
    p.grid = s->grid;
    p.gridCount = s->gridCount;
    p.image = s->image;
    p.step = s->step;
    p.rows = s->rows;
    p.customCount = s->customCount;
    p.colorCount = s->colorCount;
    fighter_pick(&p, cur, entrants);
}




typedef struct {
    int col;
    int row;
    int form;
    int customCol;
    int customRow;
    int plate;
    int color;
    int chara;
    char unk20[0x30 - 0x20];
} A11yTsMember;

typedef struct {
    A11yTsMember member[5];
    char unkF0[0x128 - 0xF0];
    int flags;
    int cur;
    int cost;
    int memberCount;
    int chara;
    int state;
} A11yTeamSide;
_Static_assert(sizeof(A11yTsMember) == 0x30 && __builtin_offsetof(A11yTeamSide, state) == 0x13C, "TeamSelSide");

typedef struct {
    char unk0[0x28];
    uint32_t *__ptr32 __uptr nameText;
    uint32_t *__ptr32 __uptr formText;
    char unk30[0x3BC - 0x30];
    int flags;
    char unk3C0[0x8E8 - 0x3C0];
    A11yTeamSide *__ptr32 __uptr side[2];
    char unk8F0[0x9A4 - 0x8F0];
    A11yCharStage *__ptr32 __uptr stage;
    char unk9A8[0x9B0 - 0x9A8];
    A11yChrCell *__ptr32 __uptr cells[2];
    int cellCount[2];
    char unk9C0[0x3828 - 0x9C0];
    int customCount[2];
    char unk3830[0x3C20 - 0x3830];
    int rows[2];
    int plateCount[2];
    int colorCount[2];
    int players;
    int battleType;
    int dpLevel;
    int dpMax;
    char unk3C48[0x3C58 - 0x3C48];
    int base;
    int *__ptr32 __uptr stageIds;
    int *__ptr32 __uptr bgmIds;
    int stageCount;
    int bgmCount;
} A11yTeamSel;
_Static_assert(__builtin_offsetof(A11yTeamSel, flags) == 0x3BC && __builtin_offsetof(A11yTeamSel, side) == 0x8E8 &&
               __builtin_offsetof(A11yTeamSel, stage) == 0x9A4 && __builtin_offsetof(A11yTeamSel, cells) == 0x9B0, "TeamSel");
_Static_assert(__builtin_offsetof(A11yTeamSel, customCount) == 0x3828 && __builtin_offsetof(A11yTeamSel, rows) == 0x3C20 &&
               __builtin_offsetof(A11yTeamSel, base) == 0x3C58 && __builtin_offsetof(A11yTeamSel, bgmCount) == 0x3C68, "TeamSel");
extern A11yTeamSel *__ptr32 __uptr gTeamSel;
# 1898 "/src/port/src/a11y_game.c"
static void team_side(A11yTeamSel *__ptr32 __uptr ts, int i) {
    static int cur[2] = {-1, -1};
    A11yTeamSide *__ptr32 __uptr s = ts->side[i];
    A11yTsMember *__ptr32 __uptr mb;
    A11yChrCell *__ptr32 __uptr cell;
    char text[1024], what[1024];
    int pos = 0, count = 0, cellIdx, newRow, flags, chara;
    size_t len;

    if (ts == ((void*)0)) {
        cur[0] = cur[1] = -1;
        return;
    }
    if (s == ((void*)0) || s->state < 0 || s->state > 8 || s->cur < 0 || s->cur > 5) {
        return;
    }
    mb = &s->member[s->cur < 5 ? s->cur : 0];
    newRow = s->state != sSide[i].state || mb->row != sSide[i].row;
    chara = s->chara;
    what[0] = '\0';
    switch (s->state) {
    case 0:
        pos = mb->col;
        chara_name(what, sizeof(what), ts->nameText, ts->formText, chara);
        if (newRow && ts->rows[i] > 1) {
            len = strlen(what);
            snprintf(what + len, sizeof(what) - len, PortA11y_Tr(", row %d of %d"), mb->row + 1,
                     ts->rows[i]);
        }
        break;
    case 1:
        pos = mb->form;
        chara_name(what, sizeof(what), ts->nameText, ts->formText, chara);
        cellIdx = mb->col + mb->row * 7;
        if (!(s->flags & 0x80) && ts->cells[i] != ((void*)0) && cellIdx >= 0 && cellIdx < ts->cellCount[i]) {
            cell = &ts->cells[i][cellIdx];
            count = cell->formCount >= 1 && cell->formCount <= 7 ? cell->formCount : 0;
        }
        break;
    case 2:
        pos = mb->plate;
        count = ts->plateCount[i];
        if (pos == 0) {
            snprintf(what, sizeof(what), "%s", PortA11y_Tr("No items"));
        } else {
            snprintf(what, sizeof(what), PortA11y_Tr("Item set %d"), pos);
        }
        break;
    case 3:
        snprintf(what, sizeof(what), "%s", PortA11y_Tr("Item panel"));
        break;
    case 4:
        sSide[i].state = s->state;
        return;
    case 5:
        pos = mb->color;
        count = ts->colorCount[i];
        snprintf(what, sizeof(what), PortA11y_Tr("Costume %d"), pos + 1);
        break;
    case 6:
        chara = -1;
        if (s->cur == 5) {
            snprintf(what, sizeof(what), "%s", PortA11y_Tr("Confirm the team"));
            pos = -1;
        } else {
            pos = s->cur;
            count = s->memberCount < 5 ? s->memberCount + 1 : 5;
            if (s->cur < s->memberCount && mb->chara >= 0) {
                chara = mb->chara;
                len = (size_t)snprintf(what, sizeof(what), PortA11y_Tr("Member %d: "), s->cur + 1);
                chara_name(what + len, sizeof(what) - len, ts->nameText, ts->formText, chara);
            } else {
                snprintf(what, sizeof(what), PortA11y_Tr("Member %d: empty"), s->cur + 1);
            }
        }
        break;
    case 7:
        pos = mb->customCol + mb->customRow * 7;
        count = ts->customCount[i];
        chara_name(what, sizeof(what), ts->nameText, ts->formText, chara);
        break;
    case 8:
        snprintf(what, sizeof(what), "%s", PortA11y_Tr("Team ready"));
        break;
    }
    if (s->state == sSide[i].state && pos == sSide[i].pos && mb->row == sSide[i].row && chara == sSide[i].chara &&
        s->cur == cur[i]) {
        return;
    }
    add_position(what, sizeof(what), pos, count);
    if (s->state == 6 && sSide[i].state != 6 && ts->battleType == 2) {
        len = strlen(what);
        snprintf(what + len, sizeof(what) - len, PortA11y_Tr(". Team DP: %d of %d"), s->cost,
                 ts->dpMax);
    }
    if (s->state != 6 && s->cur != cur[i] && s->cur < 5) {

        snprintf(text, sizeof(text), PortA11y_Tr("Member %d: %s"), s->cur + 1, what);
        snprintf(what, sizeof(what), "%s", text);
    }
    sSide[i].state = s->state;
    sSide[i].pos = pos;
    sSide[i].row = mb->row;
    sSide[i].chara = chara;
    cur[i] = s->cur;
    flags = follow();
    if (i != sSideSaid) {
        snprintf(text, sizeof(text), PortA11y_Tr("Team %d: %s"), i + 1, what);
        if (sSideSaid != -1) {
            flags = 0;
        }
    } else {
        snprintf(text, sizeof(text), "%s", what);
    }
    sSideSaid = i;
    PortA11y_Say(text, flags);
}



static void team_select(void) {
    static int open, stage;
    A11yTeamSel *__ptr32 __uptr ts = gTeamSel;
    int i, rows;

    if (ts == ((void*)0) || !(ts->flags & 2)) {
        open = 0;
        return;
    }
    if (ts->flags & 0x10) {
        return;
    }
    if (!open) {
        heading(PortA11y_Tr("Team select"));
        name_cache_fill(ts->nameText, ts->formText);
        open = 1;
        stage = 0;
        sSideSaid = -1;
        team_side(((void*)0), 0);
        for (i = 0; i < 2; i++) {
            sSide[i].state = sSide[i].pos = sSide[i].row = sSide[i].chara = -1;
        }
    }
    if (ts->flags & 4) {
        if (!stage) {
            stage = 1;
            stage_pick(((void*)0), ((void*)0), 0, 0, 0, 0);
        }

        rows = (ts->stageCount + 5) / 6;
        if (ts->stage != ((void*)0)) {
            stage_pick(ts->stage, ts->bgmIds, ts->bgmCount, rows < 6 ? 6 : rows, 9,
                       10);
        }
        return;
    }
    if (stage) {
        stage = 0;
        for (i = 0; i < 2; i++) {
            sSide[i].state = -1;
        }
    }
    if (ts->players == 1) {
        team_side(ts, 0);
        team_side(ts, 1);
    } else if (ts->base == 0 || ts->base == 1) {
        team_side(ts, ts->base);
    }
}




typedef struct {
    char unk0[0xE8];
    int busy;
    int unkEC;
    int cursor;
    int timer;
    int flags;
    int unkFC;
    int mcState;
} A11yReplayMenu;
_Static_assert(__builtin_offsetof(A11yReplayMenu, busy) == 0xE8 && __builtin_offsetof(A11yReplayMenu, mcState) == 0x100, "ReplayMenu");
extern A11yReplayMenu *__ptr32 __uptr gReplayMenu;

typedef struct {
    int flags;
    int chara[10];
} A11yReplaySlot;
typedef struct {
    char unk0[0x68C];
    int replayFlags;
    char unk690[0x69C - 0x690];
    A11yReplaySlot replay[7];
} A11yZaProgress;
_Static_assert(sizeof(A11yReplaySlot) == 0x2C && __builtin_offsetof(A11yZaProgress, replay) == 0x69C, "ZaProgress");
# 2105 "/src/port/src/a11y_game.c"
static void replay_menu(void) {
    static int open, cursor;
    A11yReplayMenu *__ptr32 __uptr r = gReplayMenu;
    A11yZaProgress *__ptr32 __uptr prog = (A11yZaProgress *__ptr32 __uptr)gProgress;
    A11yReplaySlot *__ptr32 __uptr slot;
    char text[1024], name[96];
    int team, i, n, len, chara;

    if (r == ((void*)0) || prog == ((void*)0) || !(r->flags & 4)) {
        open = 0;
        return;
    }
    if (r->flags & 1) {
        return;
    }
    if (!open) {
        heading(prog->replayFlags & 1
                    ? PortA11y_Tr("Save replay data")
                    : PortA11y_Tr("View replay data"));
        open = 1;
        cursor = -1;
    }
    if (r->busy != 0 || r->mcState != 0) {
        cursor = -1;
        return;
    }
    if (r->cursor == cursor || r->cursor < 0 || r->cursor >= 7) {
        return;
    }
    cursor = r->cursor;
    slot = &prog->replay[cursor];
    len = snprintf(text, sizeof(text), PortA11y_Tr("Replay %d of %d: "), cursor + 1,
                   7);
    if (!(slot->flags & 1)) {
        snprintf(text + len, sizeof(text) - len, "%s", PortA11y_Tr("empty"));
    } else {
        for (team = 0; team < 2; team++) {
            n = 0;
            for (i = 0; i < 5; i++) {
                chara = slot->chara[team * 5 + i];
                if (chara < 0 || chara >= 0xA1) {
                    continue;
                }
                cached_name(name, sizeof(name), chara);
                len += snprintf(text + len, sizeof(text) - len, "%s%s",
                                n > 0 ? ", " : team > 0 ? PortA11y_Tr(" versus ") : "", name);
                n++;
                if (len >= (int)sizeof(text)) {
                    len = (int)sizeof(text) - 1;
                }
            }
        }
    }
    PortA11y_Say(text, follow());
}




typedef struct {
    char unk0[8];
    int chara;
    int commentLine;
    int commentNum;
} A11yCharRefEntry;
typedef struct {
    char unk0[0x18];
    uint32_t *__ptr32 __uptr text[4];
    char unk28[0x190 - 0x28];
    A11yCharRefEntry entry[161];
    char unkE24[0x15DC - 0xE24];
    int cursor;
    int count;
    int total;
    int costume;
    char unk15EC[0x15FC - 0x15EC];
    int menuCursor;
    char unk1600[0x1628 - 0x1600];
    int state;
} A11yCharRef;
_Static_assert(sizeof(A11yCharRefEntry) == 0x14 && __builtin_offsetof(A11yCharRef, cursor) == 0x15DC, "CharRef");
_Static_assert(__builtin_offsetof(A11yCharRef, menuCursor) == 0x15FC && __builtin_offsetof(A11yCharRef, state) == 0x1628, "CharRef");
extern A11yCharRef *__ptr32 __uptr gCharRef;
# 2201 "/src/port/src/a11y_game.c"
static const char *const kCharRefItems[4] = {
    "Profile", "Voice", "Chi-Chi's comment", "Model",
};


static void say_long(const char *text, int flags) {
    char part[1024];
    size_t len = strlen(text), cut;

    if (len < sizeof(part)) {
        PortA11y_Say(text, flags);
        return;
    }
    cut = sizeof(part) - 1;
    while (cut > sizeof(part) / 2 && text[cut] != '.' && text[cut] != '\n') {
        cut--;
    }
    if (cut == sizeof(part) / 2) {
        for (cut = sizeof(part) - 1; cut > 0 && text[cut] != ' '; cut--) {
        }
    }
    if (cut == 0) {
        cut = sizeof(part) - 2;
    }
    snprintf(part, sizeof(part), "%.*s", (int)cut + 1, text);
    PortA11y_Say(part, flags);
    PortA11y_Say(text + cut + 1, 0);
}



static void char_ref(void) {
    static int open, state, cursor, item, costume;
    A11yCharRef *__ptr32 __uptr c = gCharRef;
    char text[2 * 1024], name[1024];
    int chara, len;

    if (c == ((void*)0)) {
        open = 0;
        return;
    }
    if (c->state < 1 || c->state > 8 || c->count <= 0 ||
        c->count > 161 || c->cursor < 0 || c->cursor >= c->count) {
        return;
    }
    if (!open) {
        heading(PortA11y_Tr("Character reference"));
        open = 1;
        state = cursor = item = costume = -1;
    }
    chara = c->entry[c->cursor].chara;
    switch (c->state) {
    case 1:
        if (state == 1 && cursor == c->cursor) {
            break;
        }
        chara_name(name, sizeof(name), c->text[0], c->text[1], chara);
        add_position(name, sizeof(name), c->cursor, c->count);
        PortA11y_Say(name, follow());
        break;
    case 2:
        if (c->menuCursor < 0 || c->menuCursor >= 4 ||
            (state == 2 && cursor == c->cursor && item == c->menuCursor)) {
            break;
        }
        text[0] = '\0';
        if (cursor != c->cursor) {
            chara_name(name, sizeof(name), c->text[0], c->text[1], chara);
            add_position(name, sizeof(name), c->cursor, c->count);
            snprintf(text, sizeof(text), "%s. ", name);
        }
        len = (int)strlen(text);
        snprintf(text + len, sizeof(text) - len, "%s", PortA11y_Tr(kCharRefItems[c->menuCursor]));
        add_position(text, sizeof(text), c->menuCursor, 4);
        PortA11y_Say(text, follow());
        break;
    case 3:
        if (state != 3 && text_line(text, sizeof(text), c->text[3], chara * 2 + 1) > 0) {
            say_long(text, follow());
        }
        break;
    case 4:
        if (state != 4) {
            len = text_line(text, sizeof(text) - 80, c->text[2], chara * 2);
            snprintf(text + len, sizeof(text) - len, PortA11y_Tr("%sX plays a line, triangle goes back"),
                     len > 0 ? ". " : "");
            PortA11y_Say(text, follow());
        }
        break;
    case 6:
        if (state != 6 || costume != c->costume) {
            snprintf(text, sizeof(text), PortA11y_Tr("Costume %d. X shows the model"),
                     c->costume + 1);
            PortA11y_Say(text, follow());
        }
        break;
    case 7:
        if (state != 7) {
            PortA11y_Say(PortA11y_Tr("Model shown. Triangle goes back"), follow());
        }
        break;
    }
    state = c->state;
    cursor = c->cursor;
    item = c->menuCursor;
    costume = c->costume;
}



typedef struct {
    uint32_t *__ptr32 __uptr nameText;
    uint32_t *__ptr32 __uptr descText;
} A11yItemHelp;
extern A11yItemHelp *__ptr32 __uptr gItemHelp;


static void item_help(int item) {
    char text[2 * 1024];
    int len;

    if (gItemHelp == ((void*)0) || item < 0 || item >= 350) {
        return;
    }
    len = text_line(text, sizeof(text) / 4, gItemHelp->nameText, item);
    if (len > 0) {
        text[len++] = '.';
        text[len++] = ' ';
        text[len] = '\0';
    }
    if (text_line(text + len, sizeof(text) - len, gItemHelp->descText, item) == 0 && len == 0) {
        return;
    }
    say_long(text, follow());
}




typedef struct {
    unsigned char type;
    unsigned char unk1;
    unsigned char picture;
    unsigned char slots;
    int price;
    char unk8[0x14 - 8];
    int flags;
    char unk18[0x28 - 0x18];
} A11yShopItem;
typedef struct {
    int cur[4];
    int tab;
    char unk14[0x20 - 0x14];
    int count[4];
    int ids[4][350];
    char unk1610[0x1630 - 0x1610];
} A11yShopList;
typedef struct {
    char unk0[0x10];
    uint32_t *__ptr32 __uptr itemText;
    char unk14[0x230 - 0x14];
    int flags;
    int cursor[6];
    int timer;
    int level;
    int seq;
    char unk258[0x26C - 0x258];
    int helpItem;
    int item;
    int total;
    int owned;
    int percent;
    char unk280[4];
    A11yShopList list[2];
    A11yShopItem *__ptr32 __uptr items;
} A11yShop;
_Static_assert(sizeof(A11yShopItem) == 0x28 && __builtin_offsetof(A11yShopItem, flags) == 0x14 && sizeof(A11yShopList) == 0x1630, "ShopList");
_Static_assert(__builtin_offsetof(A11yShop, flags) == 0x230 && __builtin_offsetof(A11yShop, level) == 0x250 &&
               __builtin_offsetof(A11yShop, list) == 0x284 && __builtin_offsetof(A11yShop, items) == 0x2EE4, "Shop");
extern A11yShop *__ptr32 __uptr gShop;
# 2392 "/src/port/src/a11y_game.c"
static const char *const kShopPlates[2] = {"Buy", "Collection"};
static const char *const kShopConfirm[3] = {"Buy", "Cancel", "Details"};



static void shop(void) {
    static int open, level, plate, tab, cur, row;
    A11yShop *__ptr32 __uptr s = gShop;
    A11yShopList *__ptr32 __uptr l;
    A11yShopItem *__ptr32 __uptr it;
    char text[1024], name[256];
    int k, item, owned, len, idx;

    if (s == ((void*)0)) {
        open = 0;
        return;
    }
    if (!(s->flags & 4) || s->seq != 0 || gSaveData == ((void*)0) || s->items == ((void*)0)) {
        return;
    }
    if (!open) {
        heading(PortA11y_Tr("Item shop"));
        open = 1;
        level = plate = tab = cur = row = -1;
    }
    switch (s->level) {
    case 0:
        if (s->cursor[0] < 0 || s->cursor[0] > 1 || (level == 0 && plate == s->cursor[0])) {
            break;
        }
        snprintf(text, sizeof(text), "%s", PortA11y_Tr(kShopPlates[s->cursor[0]]));
        add_position(text, sizeof(text), s->cursor[0], 2);
        if (level != 0) {
            len = (int)strlen(text);
            snprintf(text + len, sizeof(text) - len,
                     PortA11y_Tr(". Money: %d zeni. Collection: %d of %d, %d percent"),
                     gSaveData->money, s->owned, s->total, s->percent);
        }
        PortA11y_Say(text, follow());
        break;
    case 1:
    case 2:
        k = s->level == 1 ? 0 : 1;
        l = &s->list[k];
        if (l->tab < 0 || l->tab >= 4 || l->count[l->tab] <= 0 || l->count[l->tab] > 350) {
            break;
        }
        idx = l->cur[l->tab];
        if (idx < 0 || idx >= l->count[l->tab] || (level == s->level && tab == l->tab && cur == idx)) {
            break;
        }
        item = l->ids[l->tab][idx];
        if (item < 0 || item >= 350) {
            break;
        }
        it = &s->items[item];
        owned = gSaveData->item[item] & 1;
        text[0] = '\0';
        if (level != s->level || tab != l->tab) {
            snprintf(text, sizeof(text), PortA11y_Tr("Tab %d of %d%s. "), l->tab + 1, 4,
                     l->tab == 0 ? PortA11y_Tr(", all") : "");
        }
        len = (int)strlen(text);
        if (k == 1 && !owned) {
            snprintf(text + len, sizeof(text) - len, "%s", PortA11y_Tr("Not owned"));
        } else {
            if (text_line(name, sizeof(name), s->itemText, item) == 0) {
                snprintf(name, sizeof(name), PortA11y_Tr("Item %d"), item + 1);
            }
            if (k == 1) {
                snprintf(text + len, sizeof(text) - len, "%s", name);
            } else if (owned) {
                snprintf(text + len, sizeof(text) - len, PortA11y_Tr("%s, owned"), name);
            } else if (!(it->flags & 5) && (it->flags & 0x20)) {
                snprintf(text + len, sizeof(text) - len, PortA11y_Tr("%s, %d zeni"), name, it->price);
            } else {
                snprintf(text + len, sizeof(text) - len, "%s", name);
            }
        }
        add_position(text, sizeof(text), idx, l->count[l->tab]);
        PortA11y_Say(text, follow());
        tab = l->tab;
        cur = idx;
        break;
    case 4:
        if (s->cursor[4] < 0 || s->cursor[4] > 2 || (level == 4 && row == s->cursor[4])) {
            break;
        }
        text[0] = '\0';
        if (level != 4) {
            l = &s->list[0];
            item = l->tab >= 0 && l->tab < 4 && l->cur[l->tab] >= 0 && l->cur[l->tab] < 350
                       ? l->ids[l->tab][l->cur[l->tab]]
                       : -1;
            if (item >= 0 && item < 350 && text_line(name, sizeof(name), s->itemText, item) > 0) {
                snprintf(text, sizeof(text), PortA11y_Tr("Buy %s for %d zeni? You have %d. "),
                         name, s->items[item].price, gSaveData->money);
            }
        }
        len = (int)strlen(text);
        snprintf(text + len, sizeof(text) - len, "%s", PortA11y_Tr(kShopConfirm[s->cursor[4]]));
        add_position(text, sizeof(text), s->cursor[4], 3);
        PortA11y_Say(text, follow());
        row = s->cursor[4];
        break;
    case 5:
        if (level != 5 && s->item >= 0 && s->item < 350) {
            if (text_line(name, sizeof(name), s->itemText, s->item) == 0) {
                snprintf(name, sizeof(name), PortA11y_Tr("Item %d"), s->item + 1);
            }
            snprintf(text, sizeof(text), PortA11y_Tr("Bought %s. %d zeni left. X to go on"),
                     name, gSaveData->money);
            PortA11y_Say(text, follow());
        }
        break;
    case 3:
        if (level != 3) {
            item_help(s->helpItem);
        }
        break;
    }
    if (s->level != 4) {
        row = -1;
    }
    plate = s->cursor[0];
    level = s->level;
}


static const char *duel_value(int row, int v) {
    switch (row) {
    case 0:
        return v >= 0 && v < 5 ? PortA11y_Tr(kDuelTime[v]) : ((void*)0);
    case 1:
        return v >= 0 && v < 5 ? PortA11y_Tr(kDuelCpu[v]) : ((void*)0);
    case 2:
        return v >= 0 && v < 7 ? PortA11y_Tr(kDuelReferee[v]) : ((void*)0);
    case 3:
    case 4:
        return (v & ~1) == 0 ? PortA11y_Tr(kYesNo[v]) : ((void*)0);
    }
    return ((void*)0);
}


static void duel_setting(char *out, int cap, int row) {
    const char *a, *b;
    size_t len;

    snprintf(out, cap, "%s", PortA11y_Tr(kDuelSettings[row]));
    len = strlen(out);
    if (gSaveData == ((void*)0) || row >= 5) {
        return;
    }
    if (row == 3) {
        a = duel_value(3, gSaveData->rule[3]);
        b = duel_value(3, gSaveData->rule[4]);
        if (a != ((void*)0) && b != ((void*)0)) {
            snprintf(out + len, cap - len, PortA11y_Tr(": 1P %s, 2P %s"), a, b);
        }
    } else if ((a = duel_value(row, gSaveData->rule[row == 4 ? 5 : row])) != ((void*)0)) {
        snprintf(out + len, cap - len, ": %s", a);
    }
}




static void duel_menu(void) {
    static int open, level;
    static char said[256];
    A11yDuelMenu *__ptr32 __uptr m = gDuelMenu;
    char text[256];
    const char *label = ((void*)0);
    int lv, cur, count = 0;

    if (m == ((void*)0) || !(m->flags & 4)) {
        open = 0;
        return;
    }
    if ((m->flags & (1 | 2)) || m->startState != 0 || m->resetState != 0) {
        said[0] = '\0';
        return;
    }
    lv = m->level;
    if (lv < 0 || lv > 4) {
        return;
    }
    if (!open) {
        heading(PortA11y_TrSense("screen", "Duel"));
        open = 1;
        level = lv;
        said[0] = '\0';
    }
    if (lv == 3 && level == 0) {
        heading(PortA11y_Tr(kDuelTop[3]));
    }
    level = lv;
    text[0] = '\0';
    cur = m->sel[lv];
    switch (lv) {
    case 0:
        count = 4;
        label = cur >= 0 && cur < count ? PortA11y_Tr(kDuelTop[cur]) : ((void*)0);
        break;
    case 1:
        count = 3;
        label = cur >= 0 && cur < count ? PortA11y_Tr(kDuelType[cur]) : ((void*)0);
        break;
    case 2:
        count = 3;
        label = cur >= 0 && cur < count ? PortA11y_Tr(kDuelDp[cur]) : ((void*)0);
        break;
    case 3:
        count = 6;
        if (cur >= 0 && cur < count) {
            duel_setting(text, sizeof(text), cur);
        }
        break;
    case 4:
        if ((m->column & ~1) != 0 || m->valueCount < 1 || m->valueCount > 7) {
            return;
        }
        cur = m->value[m->column];
        count = m->valueCount;
        label = duel_value(m->sel[3], cur);
        if (label != ((void*)0) && m->sel[3] == 3) {
            snprintf(text, sizeof(text), PortA11y_Tr("%dP: %s"), m->column + 1, label);
        }
        break;
    }
    if (label != ((void*)0) && text[0] == '\0') {
        snprintf(text, sizeof(text), "%s", label);
    }
    if (text[0] == '\0') {
        return;
    }
    add_position(text, sizeof(text), cur, count);
    if (strcmp(text, said) != 0) {
        snprintf(said, sizeof(said), "%s", text);
        PortA11y_Say(text, follow());
    }
}





typedef struct {
    char unk0[0x10];
    uint32_t flags;
    char unk14[0xF0];
    int cursor;
    int state;
    char unk10C[4];
    int bgmVolume;
    int seVolume;
    int bgmCursor;
    char unk11C[0xC];
    int value;
    char unk12C[0xC];
    int pad;
    char unk13C[0x10];
    int type;
    char unk150[0x38];
    int mcBusy;
    char unk18C[0x10];
    int *__ptr32 __uptr bgmIds;
    int bgmCount;
} A11yOption;
_Static_assert(__builtin_offsetof(A11yOption, cursor) == 0x104 && __builtin_offsetof(A11yOption, value) == 0x128 &&
                   __builtin_offsetof(A11yOption, type) == 0x14C && __builtin_offsetof(A11yOption, bgmCount) == 0x1A0,
               "Option");
extern A11yOption *__ptr32 __uptr gOption;
# 2685 "/src/port/src/a11y_game.c"
static const char *const kOptionRows[20] = {
    ((void*)0), "Save / Load", "Screen", "Sound", "Controller", "Exit", ((void*)0), "Screen type", "Screen setting 2",
    "Screen position", "Default", ((void*)0), "Stereo / Mono", "Volume", "Sound test", "Voices", "Default",
    "Button setup", "Vibration", "Default",
};
static const char *const kOptionSave[2] = {"Save", "Load"};
static const char *const kOptionScreenType[3] = {"Type 1", "Type 2", "Type 3"};
static const char *const kOptionScreen2[2] = {"Choice 1", "Choice 2"};
static const char *const kOptionStereo[2] = {"Stereo", "Mono"};
static const char *const kOptionVoice[2] = {"English", "Japanese"};
static const char *const kOptionOnOff[2] = {"Off", "On"};
static const char *const kOptionKeys[2] = {"default buttons", "own buttons, X edits them"};


static int option_page(int row, int *count) {
    if (row >= 1 && row <= 5) {
        *count = 5;
        return 1;
    }
    if (row >= 7 && row <= 10) {
        *count = 4;
        return 7;
    }
    if (row >= 12 && row <= 16) {
        *count = 5;
        return 12;
    }
    if (row >= 17 && row <= 19) {
        *count = 3;
        return 17;
    }
    return -1;
}



static void option_open(char *text, int cap, A11yOption *__ptr32 __uptr o) {
    int v = o->value, two = (v & ~1) == 0;

    text[0] = '\0';
    switch (o->state) {
    case 1:
        if (two) {
            snprintf(text, cap, "%s", PortA11y_Tr(kOptionSave[v]));
            add_position(text, cap, v, 2);
        }
        break;
    case 7:
        if (o->type >= 0 && o->type < 3) {
            snprintf(text, cap, "%s", PortA11y_Tr(kOptionScreenType[o->type]));
            add_position(text, cap, o->type, 3);
        }
        break;
    case 8:
        if (two) {
            snprintf(text, cap, "%s", PortA11y_Tr(kOptionScreen2[v]));
            add_position(text, cap, v, 2);
        }
        break;
    case 12:
        if (two) {
            snprintf(text, cap, "%s", PortA11y_Tr(kOptionStereo[v]));
            add_position(text, cap, v, 2);
        }
        break;
    case 13:
        if (two && gSaveData != ((void*)0)) {

            snprintf(text, cap, PortA11y_Tr("%s, %d of 9"),
                     v ? PortA11y_Tr("Effects") : PortA11y_Tr("Music"),
                     v ? gSaveData->seVolume : gSaveData->bgmVolume);
        }
        break;
    case 14:
        if (o->bgmIds != ((void*)0) && o->bgmCount > 0 && o->bgmCount <= 64 && o->bgmCursor >= 0 && o->bgmCursor < o->bgmCount) {
            snprintf(text, cap, "%s", song_name(o->bgmIds[o->bgmCursor]));
            add_position(text, cap, o->bgmCursor, o->bgmCount);
        }
        break;
    case 15:
        if (two) {
            snprintf(text, cap, "%s", PortA11y_Tr(kOptionVoice[v]));
            add_position(text, cap, v, 2);
        }
        break;
    case 17:
    case 18:
        if (two) {
            snprintf(text, cap, PortA11y_Tr("Player %d"), v + 1);
            add_position(text, cap, v, 2);
        }
        break;
    case 21:
        if (two && (o->pad & ~1) == 0) {
            snprintf(text, cap, PortA11y_Tr("Player %d: %s"), o->pad + 1, PortA11y_Tr(kOptionKeys[v]));
        }
        break;
    case 20:
        if (two && (o->pad & ~1) == 0) {
            snprintf(text, cap, PortA11y_Tr("Player %d, vibration: %s"), o->pad + 1,
                     PortA11y_Tr(kOptionOnOff[v]));
        }
        break;
    }
}





static void options(void) {
    static int open, page, volume, hinted, kept[2], shown[2];
    static char said[256];
    A11yOption *__ptr32 __uptr o = gOption;
    char text[256];
    int first, count, st;

    if (o == ((void*)0) || !(o->flags & 2)) {
        open = 0;
        return;
    }
    if (!open) {
        heading(PortA11y_Tr("Options"));
        open = 1;
        page = 1;
        volume = 0;
        said[0] = '\0';
    }
    if (o->mcBusy) {
        said[0] = '\0';
        return;
    }
    st = o->state;
    if (volume && st != 13) {
        volume = 0;
        if (shown[0] != kept[0] || shown[1] != kept[1]) {
            heading(PortA11y_Tr("Volume change dropped, it was not kept with X"));
        }
    }
    text[0] = '\0';
    if (st == 0 || st == 2 || st == 3 || st == 4) {
        first = option_page(o->cursor, &count);
        if (first < 0 || o->cursor >= 20 || kOptionRows[o->cursor] == ((void*)0)) {
            return;
        }
        if (first != page) {
            heading(first == 1 ? PortA11y_Tr("Options") : PortA11y_Tr(kOptionRows[st]));
            page = first;
        }
        snprintf(text, sizeof(text), "%s", PortA11y_Tr(kOptionRows[o->cursor]));
        add_position(text, sizeof(text), o->cursor - first, count);
    } else {
        if (st == 13) {
            if (!volume) {
                volume = 1;
                kept[0] = o->bgmVolume;
                kept[1] = o->seVolume;
                if (!hinted) {
                    hinted = 1;
                    heading(PortA11y_Tr("Volume. Left and right change it, X keeps it, triangle leaves and undoes what was not kept"));
                }
            } else if (o->bgmVolume != kept[0] || o->seVolume != kept[1]) {
                kept[0] = o->bgmVolume;
                kept[1] = o->seVolume;
                PortA11y_Say(PortA11y_Tr("Kept"), 1);
            }
            if (gSaveData != ((void*)0)) {
                shown[0] = gSaveData->bgmVolume;
                shown[1] = gSaveData->seVolume;
            }
        }
        option_open(text, sizeof(text), o);
        if (text[0] == '\0') {
            said[0] = '\0';
        }
    }
    if (text[0] != '\0' && strcmp(text, said) != 0) {
        snprintf(said, sizeof(said), "%s", text);
        PortA11y_Say(text, follow());
    }
}





typedef struct {
    int16_t text[2];

    char unk4[4];
    void *__ptr32 __uptr sub;
    char unkC[8];
    int type;
    char unk18[4];
    int disabled;
    char unk20[0x10];
} A11yBtlMenuItem;
_Static_assert(sizeof(A11yBtlMenuItem) == 0x30, "BtlMenuItem");
typedef struct {
    A11yBtlMenuItem *__ptr32 __uptr items;
    int count;
    char unk8[0xC];
    int open;
    int cursor;
    int state;
} A11yBtlMenu;
_Static_assert(sizeof(A11yBtlMenu) == 0x20, "BtlMenu");
typedef struct {
    char unk0[8];
    int active;
    int pad;
    char unk10[4];
    A11yBtlMenu *__ptr32 __uptr top;
} A11yBtlMenuWork;
_Static_assert(sizeof(A11yBtlMenuWork) == 0x18, "BtlMenuWork");
extern A11yBtlMenuWork *__ptr32 __uptr gBtlMenu;
extern int gPauseMenuWhich;






extern struct { char unk0[0x28]; uint32_t *__ptr32 __uptr battle; } *__ptr32 __uptr gCommonRes;


extern struct { char unk0[0x19F0]; uint64_t flags; int running; } gBattleWork;




extern int Port_NetActive(void), Port_NetMe(void);
extern int BtlPause_GetMenuPad(void);





static A11yBtlMenu *__ptr32 __uptr btl_menu_shown(void) {
    A11yBtlMenuWork *__ptr32 __uptr w = gBtlMenu;
    A11yBtlMenu *__ptr32 __uptr m;
    int depth;

    if (w == ((void*)0) || !w->active || w->top == ((void*)0)) {
        return ((void*)0);
    }
    if (Port_NetActive() && gPauseMenuWhich == 0 && (gBattleWork.flags & 0x4000) &&
        BtlPause_GetMenuPad() != Port_NetMe()) {
        return ((void*)0);
    }
    m = w->top;
    for (depth = 0; depth < 8 && m->open >= 0 && m->open < m->count && m->items[m->open].sub != ((void*)0); depth++) {
        m = (A11yBtlMenu *__ptr32 __uptr)m->items[m->open].sub;
    }
    return m->count > 0 && m->count < 64 ? m : ((void*)0);
}


static int btl_menu_page(A11yBtlMenu *__ptr32 __uptr m) {
    return m->items[0].type == 3 || m->items[0].type == 4;
}


static void btl_menu_item(char *out, int cap, A11yBtlMenu *__ptr32 __uptr m, int i) {
    uint32_t *__ptr32 __uptr file = gCommonRes != ((void*)0) ? gCommonRes->battle : ((void*)0);
    uint32_t ofs;
    int pad = gBtlMenu->pad < 0 || gBtlMenu->pad > 1 ? 0 : gBtlMenu->pad, n = m->items[i].text[pad];

    out[0] = '\0';
    if (file != ((void*)0) && n >= 0 && n < 0x1000) {
        ofs = file[n + 8] >> 2 << 2;
        if (ofs != 0 && ofs < 0x200000) {
            PortA11y_Utf8(out, cap, (const uint16_t *)(uint16_t *__ptr32 __uptr)((uint8_t *__ptr32 __uptr)file + ofs));
        }
    }
    if (out[0] == '\0') {
        snprintf(out, cap, PortA11y_TrSense("menu", "Item %d"), i + 1);
    }
}



static void btl_menu(void) {
    static A11yBtlMenu *__ptr32 __uptr said;
    static int saidCursor, named;
    A11yBtlMenu *__ptr32 __uptr m = btl_menu_shown();
    char text[256];
    int i, pos = 0, count = 0;

    if (m == ((void*)0)) {
        said = ((void*)0);
        named = 0;
        return;
    }
    if (btl_menu_page(m)) {
        said = m;
        return;
    }
    if (m->state != 4 || m->cursor < 0 || m->cursor >= m->count) {
        return;
    }
    if (!named) {
        heading(gPauseMenuWhich ? PortA11y_Tr("Fight over") : PortA11y_Tr("Pause"));
        named = 1;
    }
    if (m != said || m->cursor != saidCursor) {
        for (i = 0; i < m->count; i++) {
            if (!m->items[i].disabled) {
                pos += i < m->cursor;
                count++;
            }
        }
        btl_menu_item(text, sizeof(text), m, m->cursor);
        say_item(text, pos, count, follow());
        said = m;
        saidCursor = m->cursor;
    }
}
# 3013 "/src/port/src/a11y_game.c"
extern void *__ptr32 __uptr gBtlChars;
extern void *__ptr32 __uptr gBtlSeq;

static int sInBattle;
static int sRosterSeen;





static void battle_watch(void) {
    int running = gBattleWork.running != 0, roster = gBtlChars != ((void*)0);

    if (!sInBattle) {
        sInBattle = running || roster;
        sRosterSeen = roster;
    } else if (roster) {
        sRosterSeen = 1;
    } else if (sRosterSeen && !running) {
        sInBattle = 0;
    }
}

static int in_battle(void) {
    return sInBattle;
}



typedef struct {
    char unk0[0x30];
    uint32_t flags;
} A11yHud;
extern A11yHud *__ptr32 __uptr gHud;






static int fighting(void) {
    A11yHud *__ptr32 __uptr h = gBtlChars != ((void*)0) && gBtlSeq != ((void*)0) ? gHud : ((void*)0);

    return h != ((void*)0) && (h->flags & 0x01);
}



typedef struct {
    char unk0[0x10];
    void *__ptr32 __uptr adxt;
} A11yAdxPlayer;
_Static_assert(sizeof(A11yAdxPlayer) == 0x14, "AdxPlayer");
extern A11yAdxPlayer gAdxPlayerTbl[6];
# 3081 "/src/port/src/a11y_game.c"
static int sOn;
static int sBlank;
static int sVoiceBlank = -1000;
static int sMenuVoices = 100;
static int sFightVoices = 100;


void PortA11y_StreamStart(const char *path) {
    const char *dir;
    char note[64];
    int id;

    if (!sOn || gPortResim || path == ((void*)0) || (dir = strstr(path, "pzs3us2/")) == ((void*)0) ||
        sscanf(dir + 8, "%d.bin", &id) != 1) {
        return;
    }
    id += 0xD48;
    if (id >= 0xD48 && id < 0x8D4E) {
        sVoiceBlank = sBlank;
        snprintf(note, sizeof(note), "voice %#x", id);
        PortA11y_Note(note);
    }
}






int PortA11y_VoicePercent(const void *player) {
    if (!sOn || player == ((void*)0)) {
        return -1;
    }
    if (player == (const void *)gAdxPlayerTbl[4].adxt ||
        player == (const void *)gAdxPlayerTbl[5].adxt) {
        return in_battle() ? sFightVoices : sMenuVoices;
    }
    return -1;
}


static int subtitle(int first) {
    return sVoiceBlank >= first - 10;
}



static void msg_window(void) {
    static uint16_t *__ptr32 __uptr shown;
    static int first, done;
    A11yMsgWin *__ptr32 __uptr w = gMsgWin;
    uint16_t *__ptr32 __uptr str = w != ((void*)0) && w->text != ((void*)0) ? w->str : ((void*)0);
    char text[1024];

    if (str != shown) {
        shown = str;
        first = sBlank;
        done = 0;
        return;
    }
    if (done || shown == ((void*)0) || sBlank - first < 20) {
        return;
    }
    done = 1;
    if (shown[0] != 0xFEFF) {
        return;
    }
    if (subtitle(first)) {
        PortA11y_Note("message window: a voice says it");
    } else if (PortA11y_Utf8(text, sizeof(text), (const uint16_t *)shown) > 0) {
        PortA11y_Say(text, 0);
    }
}





static const struct {
    int mode, item;
    const char *text;
} kModeNames[] = {
    {6, 0, "choose a saga"},
    {7, -1, "Episode list"},
    {8, -1, "Episode result"},
    {9, -1, "Saga ending"},
    {10, -1, "Save"},
    {13, 1, ((void*)0)},
    {14, -1, "Choose a mission"},
    {15, -1, "Choose your fighters, not read yet"},
    {16, -1, "Mission result"},
    {17, -1, "Survival"},
    {19, -1, "Survival result"},
    {20, -1, "Sim Dragon"},
    {22, -1, "Sim Dragon, the day"},
    {23, -1, "Day result"},
    {24, -1, "Disc Fusion"},
    {26, -1, "Ranking"},
    {27, -1, "Result"},
    {28, -1, "Choose a course"},
    {30, -1, "Result"},
    {33, 2, ((void*)0)},
    {35, -1, "Tournament bracket"},
    {40, -1, "Team select, not read yet"},
    {44, 6, ((void*)0)},
    {48, 5, ((void*)0)},
    {53, 7, ((void*)0)},
    {60, 8, ((void*)0)},
    {62, 9, ((void*)0)},
    {70, 10, ((void*)0)},
};
# 3200 "/src/port/src/a11y_game.c"
static int after_fight(int mode) {
    return mode == 8 || mode == 16 || mode == 19 || mode == 23 || mode == 27 || mode == 30;
}


static int mode_text(char *out, int cap, int mode) {
    size_t i;
    int n;

    if (mode == 15 && gProgress != ((void*)0) && ((int *__ptr32 __uptr)gProgress)[(0x644 / 4)] < 2) {
        return 0;
    }
    for (i = 0; i < sizeof(kModeNames) / sizeof(kModeNames[0]); i++) {
        if (kModeNames[i].mode != mode) {
            continue;
        }
        n = snprintf(out, cap, "%s", kModeNames[i].item >= 0 ? PortA11y_Tr(kMainMenuItems[kModeNames[i].item]) : "");
        if (kModeNames[i].text != ((void*)0)) {
            snprintf(out + n, cap - n, "%s%s", n > 0 ? ", " : "", PortA11y_Tr(kModeNames[i].text));
        }
        return 1;
    }
    return 0;
}



static void screen_change(void) {
    static int mode = -1, fight = -1;
    char text[256];
    int m = gProgress != ((void*)0) ? gProgress->mode : -1, f = in_battle();

    if (f != fight) {
        if (fight != -1) {
            PortA11y_Note(f ? "fight" : "fight over");
            Port_AudioRefresh();
            if (!f && mode_text(text, sizeof(text), m)) {
                heading(text);
            }
        }
        fight = f;
    }
    if (m != mode) {
        snprintf(text, sizeof(text), "mode %d", m);
        PortA11y_Note(text);
        mode = m;
        if (!f && !after_fight(m) && mode_text(text, sizeof(text), m)) {
            heading(text);
        }
    }
}


static int own_screen(void) {
    A11yBtlMenu *__ptr32 __uptr btl = btl_menu_shown();
    int m;

    if (gDialog != ((void*)0) && (gDialog->flags & 4)) {
        return 1;
    }
    if (btl != ((void*)0)) {
        return !btl_menu_page(btl);
    }
    if (in_battle() || gProgress == ((void*)0)) {
        return 0;
    }
    if (gSoloSel != ((void*)0) || gEntrySel != ((void*)0) || gUbMenu != ((void*)0) || gMisSel != ((void*)0) || gTourMenu != ((void*)0) ||
        gDiscFusion != ((void*)0) || gTrain != ((void*)0) || gSurvSel != ((void*)0) || gSimTop != ((void*)0) ||
        gBracket != ((void*)0) || gTeamSel != ((void*)0) || gReplayMenu != ((void*)0) ||
        gCharRef != ((void*)0) || gShop != ((void*)0)) {
        return 1;
    }
    m = gProgress->mode;
    return m == 1 || m == 4 || m == 38 || m == 39 ||
           m == 45 || m == 62 || m == 6 || m == 7 || m == 80;
}


typedef struct {
    uint64_t hash;
    uint32_t str;
    int len;
    int oneLine;
    int first, last;
    int order;
    int done;
} A11yShown;
static A11yShown sShown[64];
static int sShownOrder;


static int is_letter(uint32_t c) {
    return (c >= 'A' && c <= 'Z') || (c >= 'a' && c <= 'z') || (c >= 0xC0 && c < 0x2000 && c != 0xD7 && c != 0xF7) ||
           (c >= 0x3040 && c < 0xA000) || (c >= 0xAC00 && c < 0xD7A4);
}



static uint64_t string_hash(const uint16_t *s, int oneLine, int *len, int *letters) {
    uint64_t h = 0xCBF29CE484222325ULL;
    int n;

    *letters = 0;
    for (n = 0; n < 1024 && s[n] != 0 && !(oneLine && (s[n] == '\n' || s[n] == '\r')); n++) {
        h = (h ^ s[n]) * 0x100000001B3ULL;
        *letters |= is_letter(s[n]);
    }
    *len = n;
    return h;
}



void PortA11y_FontText(int kind, int arg, int flags) {
    A11yShown *e, *old = ((void*)0);
    uint64_t h;
    int i, len, letters;

    if (!sOn || gPortResim || kind != 0 || arg == 0) {
        return;
    }
    h = string_hash((const uint16_t *)(uintptr_t)(uint32_t)arg, flags & 1, &len, &letters);
    if (!letters) {
        return;
    }
    for (i = 0; i < 64; i++) {
        e = &sShown[i];
        if (e->hash == h && e->last >= sBlank - 30) {
            e->str = (uint32_t)arg;
            e->last = sBlank;
            return;
        }
        if (old == ((void*)0) || e->last < old->last) {
            old = e;
        }
    }
    old->hash = h;
    old->str = (uint32_t)arg;
    old->len = len;
    old->oneLine = flags & 1;
    old->first = old->last = sBlank;
    old->order = sShownOrder++;
    old->done = 0;
}





static void shown_text(void) {
    A11yMsgWin *__ptr32 __uptr w = gMsgWin;
    uint32_t skip = w != ((void*)0) ? (uint32_t)(uintptr_t)w->str : 0;
    uint16_t buf[1025];
    char text[1024], line[1024], note[1024 + 32];
    int idx[64], n = 0, own = own_screen(), quiet = !own && btl_menu_shown() == ((void*)0) && fighting(), i, j, k,
        len, letters;
    A11yShown *e;
    const uint16_t *s;
    size_t used;

    for (i = 0; i < 64; i++) {
        e = &sShown[i];
        if (e->hash == 0 || e->done || e->last < sBlank - 2) {
            continue;
        }
        if (own || e->str == skip) {
            e->done = 1;
            continue;
        }
        if (sBlank - e->first < 20) {
            continue;
        }
        e->done = 1;
        if (subtitle(e->first)) {
            PortA11y_Note("text: a voice says it");
            continue;
        }
        for (j = n++; j > 0 && sShown[idx[j - 1]].order > e->order; j--) {
            idx[j] = idx[j - 1];
        }
        idx[j] = i;
    }
    text[0] = '\0';
    used = 0;
    for (k = 0; k < n; k++) {
        e = &sShown[idx[k]];
        s = (const uint16_t *)(uintptr_t)e->str;
        if (string_hash(s, e->oneLine, &len, &letters) != e->hash) {
            continue;
        }
        for (i = j = 0; i < e->len && j < 1024; i++) {
            if (s[i] < 0xE000 || s[i] >= 0xF900) {
                buf[j++] = s[i];
            }
        }
        buf[j] = 0;
        if (PortA11y_Utf8(line, sizeof(line), buf) > 0 && used + strlen(line) + 3 < sizeof(text)) {
            used += snprintf(text + used, sizeof(text) - used, "%s%s", used > 0 && strchr(".!?:", text[used - 1]) == ((void*)0) ? ". " : used > 0 ? " " : "", line);
        }
    }
    if (text[0] != '\0' && quiet) {
        snprintf(note, sizeof(note), "in a fight, not said: %s", text);
        PortA11y_Note(note);
    } else if (text[0] != '\0') {
        PortA11y_Say(text, follow());
    }
}





extern int BtlCharApi_GetHp(int objId), BtlCharApi_GetHpMax(int objId), BtlCharApi_GetKi(int objId),
    BtlCharApi_GetBlast(int objId), BtlCharApi_GetBlastMax(int objId);
extern int BtlSide_IsPoweredUp(int side), BtlSide_CountAlive(int side);
extern int PortA11y_GaugesAsked(int fight);







static void gauge_units(char *out, int cap, int value, int per) {
    int tenths = value <= 0 ? 0 : (int)((int64_t)value * 10 / per);

    if (value > 0 && tenths == 0) {
        tenths = 1;
    }
    if (tenths % 10 == 0) {
        snprintf(out, cap, "%d", tenths / 10);
    } else {
        snprintf(out, cap, PortA11y_Tr("%d.%d"), tenths / 10, tenths % 10);
    }
}



static void fight_gauges(void) {
    static int shown;
    int fight = fighting(), ask = PortA11y_GaugesAsked(fight && btl_menu_shown() == ((void*)0)), side = ask - 1, alive;
    char hp[16], hpMax[16], ki[16], text[256];
    size_t n;

    if (fight != shown) {
        shown = fight;
        PortA11y_Note(fight ? "gauges on screen" : "gauges gone");
    }
    if (ask == 0) {
        return;
    }
    if (!fight) {
        PortA11y_Note("gauges asked for outside a fight");
        return;
    }
    gauge_units(hp, sizeof(hp), BtlCharApi_GetHp(side), 10000);
    gauge_units(hpMax, sizeof(hpMax), BtlCharApi_GetHpMax(side), 10000);
    gauge_units(ki, sizeof(ki), BtlCharApi_GetKi(side), 20000);
    n = (size_t)snprintf(text, sizeof(text),
                         PortA11y_Tr("Player %d: health %s of %s bars, ki %s of %d, blast %d of %d"),
                         side + 1, hp, hpMax, ki, 5, BtlCharApi_GetBlast(side) / 100000,
                         BtlCharApi_GetBlastMax(side) / 100000);
    if (BtlSide_IsPoweredUp(side) && n < sizeof(text)) {
        n += (size_t)snprintf(text + n, sizeof(text) - n, PortA11y_Tr(", max power"));
    }
    if ((alive = BtlSide_CountAlive(side)) > 1 && n < sizeof(text)) {
        snprintf(text + n, sizeof(text) - n, PortA11y_Tr(", %d fighters still up"), alive);
    }
    PortA11y_Say(text, 1);
}





extern void *__ptr32 __uptr BtlChar_FindBySide(int side);
extern int BtlChar_GetFrame(void), BtlCharApi_GetChara(int objId), BtlCharApi_GetActiveMember(int objId);
extern int BtlAct_CanTransform(void *__ptr32 __uptr chr, unsigned index, int needBlast, int needAllowed);
extern int BtlChar_TestFlag(void *__ptr32 __uptr chr, unsigned n), BtlChar_TestMemberUnk70(void *__ptr32 __uptr chr);
extern int BtlMember_HasKi(void *__ptr32 __uptr chr, int amount), BtlSuper_GetKiCost(void *__ptr32 __uptr chr, int slot);
extern void PortA11y_Cue(int side, int kind);
# 3494 "/src/port/src/a11y_game.c"
static int cue_ready(void *__ptr32 __uptr chr, int kind) {
    unsigned i;
    int n = 0;

    if (kind == 1) {
        return BtlChar_TestFlag(chr, 6) && !BtlChar_TestMemberUnk70(chr) &&
               BtlMember_HasKi(chr, BtlSuper_GetKiCost(chr, 4));
    }
    for (i = 0; i < 4; i++) {
        n += BtlAct_CanTransform(chr, i, 1, !BtlChar_TestFlag(chr, 0x10F)) != 0;
    }
    return n;
}





static void fight_cues(void) {
    static int said[2][2], run[2][2], who[2], frame;
    void *__ptr32 __uptr chr;
    char note[80];
    int side, kind, now, was;

    if (!fighting() || btl_menu_shown() != ((void*)0) || BtlChar_FindBySide(0) == ((void*)0)) {
        return;
    }
    if ((now = BtlChar_GetFrame()) < frame) {
        memset(who, 0, sizeof(who));
    }
    frame = now;
    for (side = 0; side < 2; side++) {
        if ((chr = BtlChar_FindBySide(side)) == ((void*)0)) {
            continue;
        }
        now = (BtlCharApi_GetActiveMember(side) << 16) | (BtlCharApi_GetChara(side) + 1);
        if (now != who[side]) {
            who[side] = now;
            memset(said[side], 0, sizeof(said[side]));
            memset(run[side], 0, sizeof(run[side]));
        }
        for (kind = 0; kind <= 1; kind++) {
            if (kind == 0 && BtlChar_TestFlag(chr, 0xAF)) {
                run[side][kind] = 0;
                continue;
            }
            if ((now = cue_ready(chr, kind)) == (was = said[side][kind])) {
                run[side][kind] = 0;
            } else if (++run[side][kind] >= 15) {
                said[side][kind] = now;
                run[side][kind] = 0;
                if (now > was) {
                    snprintf(note, sizeof(note), kind == 0 ? "cue: player %d can take %d transformations"
                                                                       : "cue: player %d can fire the Ultimate Blast",
                             side + 1, now);
                    PortA11y_Note(note);
                    PortA11y_Cue(side, kind);
                }
            }
        }
    }
}


void PortA11y_GameTick(void) {
    int v;

    if (!PortA11y_Begin() || gPortResim) {
        return;
    }
    if (!sOn) {
        sOn = 1;
        v = Port_Setting("a11y_menu_voices", 50);
        sMenuVoices = v < 0 ? 0 : v > 100 ? 100 : v;
        v = Port_Setting("a11y_fight_voices", sMenuVoices);
        sFightVoices = v < 0 ? 0 : v > 100 ? 100 : v;
    }
    sBlank++;
    battle_watch();
    screen_change();
    dialog();
    if (gProgress != ((void*)0)) {
        title();
        main_menu();
    }
    duel_menu();
    options();
    char_select();
    solo_select();
    entry_select();
    ub_menu();
    mission_select();
    tour_menu();
    hist_select();
    episode_list();
    train_menu();
    survival_select();
    sim_top();
    bracket();
    team_select();
    replay_menu();
    char_ref();
    shop();
    disc_fusion();
    btl_menu();
    msg_window();
    shown_text();
    fight_gauges();
    fight_cues();
}

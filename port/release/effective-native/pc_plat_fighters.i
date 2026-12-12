# 1 "/src/port/src/plat_fighters.c"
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
# 1 "/src/port/src/plat_fighters.c" 2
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
# 2 "/src/port/src/plat_fighters.c" 2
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
    case 159:case 160:n=4;break;
    case 20:n=3;break;
    case 39:case 40:case 312:case 313:case 314:case 315:n=5;break;
    case 74:case 193:n=1;break;
    case 13:n=5;break;
    case 186:n=2;break;
    case 110:n=3;break;
    case 29:n=5;break;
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
 {63,"15M"},{186,"15M-15M"},{255,"1.500M"},{329,"10.000M"},
 {79,"1.200-1.200-1M-1.200"},{285,"1M"},{326,"8K"},{327,"8K"},{328,"35K"},{323,"800"},{324,"800"},{164,"MAX"},{194,"100B"},{201,"50B"},
 {218,"48B"},{219,"120B"},{220,"1.000B"},{221,"2.000B"},{222,"8.000B"},{223,"80.000B"},
 {225,"2.900B"},{226,"5.800B"},{229,"23.200B"},{230,"232.000B"},
 {235,"5.800B"},{238,"11.600B"},{239,"46.400B"},{241,"464.000B"},{294,"30B"},
 {261,"5.4B"},{275,"5.4B"},{276,"5.4B"},{213,"3.5B"},{245,"7B"},{247,"40MM"},
 {51,"100.000M"},{52,"5B"},{166,"10B"},{149,"40B"},
 {59,"80.000B-80.000B"},{53,"2.25B"},{249,"4.5B"},{172,"18B"},
 {54,"40.000B-40.000B"},{29,"18K-18K-24K-30K-18K"},{244,"320M"}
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
# 3 "/src/port/src/plat_fighters.c" 2
# 42 "/src/port/src/plat_fighters.c"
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
# 43 "/src/port/src/plat_fighters.c" 2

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
# 45 "/src/port/src/plat_fighters.c" 2
# 1 "/src/port/src/gs/menu_labels.h" 1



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
# 5 "/src/port/src/gs/menu_labels.h" 2







enum { MENU_LABELS_MADE = 0, MENU_LABELS_OTHER_DISC = 1, MENU_LABELS_FAILED = -1 };






int MenuLabels_Make(const char *dataDir, const char *outDir, int anyDisc, char *why, size_t whyLen);



long MenuLabels_Unpack(const unsigned char *data, size_t len, unsigned char *out, size_t size);






int MenuLabels_MainItem(const char *dataDir, unsigned char *out[2]);



void MenuLabels_ItemPixels(const unsigned char *pic, const unsigned char *table, unsigned char *out);
# 46 "/src/port/src/plat_fighters.c" 2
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
# 47 "/src/port/src/plat_fighters.c" 2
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
# 48 "/src/port/src/plat_fighters.c" 2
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
# 49 "/src/port/src/plat_fighters.c" 2
# 1 "/src/port/src/plat_fighters.h" 1
# 11 "/src/port/src/plat_fighters.h"
# 1 "/src/port/src/../include/port_fighters.h" 1
# 19 "/src/port/src/../include/port_fighters.h"
int Port_FightExtras(void);
int Port_FightChara(int k);
int Port_FightCostume(int k);
int Port_FightTeam(int k);
int Port_FightLevel(int k);
int Port_FightMember(int k);
int Port_FightRoster(void);



extern int gPortExtraSlot[(16 - 2)], gPortExtraObj[(16 - 2)];
extern int gPortExtraObjs;
# 12 "/src/port/src/plat_fighters.h" 2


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
# 50 "/src/port/src/plat_fighters.c" 2








extern int Port_Setting(const char *name, int def);
extern void Port_SettingSave(const char *name, int value);
extern void Port_SettingsWrite(void);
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
# 99 "/src/port/src/plat_fighters.c" 2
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
    return c < 0 || c >= 330 ? 0 : c;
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

    if (chara < 0 || chara >= 330 || (chara>=161&&chara<=164&&Port_Beta8StockAlias(chara)<0)) {
        snprintf(why, (size_t)size, "there is no character %d (0..%d)", chara, 330 - 1);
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
# 222 "/src/port/src/plat_fighters.c" 2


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
    return Port_TagTourActive()?PORT_MODE_TEAM:Port_ModesFight();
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
    return i >= 0 && i < 330 ? i : -1;
}
# 562 "/src/port/src/plat_fighters.c"
extern struct { int unk0, baseFile; } *__ptr32 __uptr gProgress;





static char sNames[330][72];
static char sPowerLabels[330][96];
static int sNamesState;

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
        for (c = 0; c < 330; c++) {
            if (text_line(res + name, size - name, c, sNames[c], 40) > 0) {

                if (text_line(res + formAt, size - formAt, c, form, 24) > 0 && strcmp(form, sNames[c]) != 0) {
                    text_line(res + formAt,size-formAt,c,sPowerLabels[c],sizeof(sPowerLabels[c]));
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
    if(chara==329)return "Bardock Super Saiyajin Dios";
    static int tries;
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
        return "Gokhan Super Saiyajin";
    }
    if (chara == 218) {
        return "Gokhan Super Saiyajin 2";
    }
    if (chara == 219) {
        return "Gokhan Super Saiyajin 3";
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
    if (sNamesState == 0 && tries++ % 60 == 0) {
        names_read();
    }
    return chara >= 0 && chara < 330 ? sNames[chara] : "";
}



static const char *Port_CharaPowerRaw(int chara,int costume){
 if(chara==301)return "970";
 static char out[96];const char *value=B8PowerText(chara),*end;int i;
 if(!value){Port_Beta8PowerIdentity(&chara,&costume);if(!sNamesState)names_read();value=chara>=0&&chara<330?sPowerLabels[chara]:((void*)0);}
 if(!value||!*value)return ((void*)0);
 for(i=0;i<costume;i++){const char*next=strchr(value,'-');if(!next)break;value=next+1;}
 end=strchr(value,'-');if(!end)end=value+strlen(value);
 size_t n=(size_t)(end-value);if(n>=sizeof(out))n=sizeof(out)-1;memcpy(out,value,n);out[n]=0;return out;
}





# 1 "port/include/mod_power_units.h" 1







static long long PU_BUnit(int id,int costume){(void)id;(void)costume;return 1000000000000LL;}
static long long PU_Parse(const char*s,long long bunit){
 const char*p,*q;long long whole=0,fraction=0,scale=1,mult=1,answer;int digits=0,frac=0,k;char suffix[6];
 if(!s)return 0;while(*s==' ')s++;
 if((s[0]=='M'||s[0]=='m')&&(s[1]=='A'||s[1]=='a')&&(s[2]=='X'||s[2]=='x'))return 9223372036854775807LL;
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
# 40 "port/include/mod_power_units.h" 2
static void PU_Format(long long v,char*out,size_t cap){
 static const long long steps[]={1LL,1000LL,1000000LL,1000000000LL,1000000000000LL,1000000000000000000LL};
 static const char*units[]={"","K","M","MM","B","T"};int i=0;char dec[5];long long unit,f;
 if(v<=0){snprintf(out,cap,"?");return;}if(v==9223372036854775807LL){snprintf(out,cap,"MAX");return;}
 while(i<5&&v>=steps[i+1])i++;unit=steps[i];
 if(!i||v%unit==0){snprintf(out,cap,"%lld%s",v/unit,units[i]);return;}
 f=(v%unit)/(unit/1000);snprintf(dec,sizeof(dec),"%03lld",f);
 {int n=(int)strlen(dec);while(n&&dec[n-1]=='0')dec[--n]=0;}
 snprintf(out,cap,"%lld.%s%s",v/unit,dec,units[i]);
}
# 852 "/src/port/src/plat_fighters.c" 2
long long Port_CharaPowerValue(int chara,int costume){return PU_Parse(Port_CharaPowerRaw(chara,costume),PU_BUnit(chara,costume));}
const char *Port_CharaPower(int chara,int costume){
 static char out[96];const char*raw=Port_CharaPowerRaw(chara,costume);long long value=PU_Parse(raw,PU_BUnit(chara,costume));
 if(!value)return raw;PU_Format(value,out,sizeof(out));return out;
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



extern unsigned Port_GameBigAlloc(int size);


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
# 1105 "/src/port/src/plat_fighters.c"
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

void Port_PatchSkillText(int chara, int costume, void *param, void *textSlot) {
    unsigned char *p = (unsigned char *)param;
    uint16_t *src;
    uint16_t *out;
    int eStart[64], ePage[64], eFusion[64], eSlot[64];
    int transformPage[10];
    int entryCount = 0, overflow = 0, page = -1, pages = 0, lastPage = -1;
    int endLine = -1, prevEntry = -1;
    int liveTrans = 0, liveFusion = 0, tp = -1;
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


    {static const int hybrid[]={214,215,216,218,219,220,221,222,223,224,225,226,229,230,234,235,238,239,241};
     int n,j;for(n=0;n<(int)(sizeof(hybrid)/sizeof(hybrid[0]));n++)if(chara==hybrid[n]){
      for(j=0;j<3;j++){p[0xB4+j]=p[0xAE + j]=p[0xB1+j]=p[0xB7+j]=255;for(i=0;i<4;i++)p[0xBA+4*j+i]=255;}break;
     }}


    {
        static const int pairs[][4]={{3,34,110,51},{4,35,53,52},{5,36,249,166},{6,237,172,149},{200,202,54,59}};
        int n,j,other;
        for(n=0;n<5;n++){
            other=chara==pairs[n][0]?pairs[n][1]:chara==pairs[n][1]?pairs[n][0]:-1;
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
        if(chara==21){
            p[0xB4]=214;p[0xAE]=1;p[0xB1]=2;p[0xB7]=3;for(i=0;i<4;i++)p[0xBA+i]=3;
        }
    }


    if (chara == 7 || chara == 122) {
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
            liveTrans++;
        }
    }
    for (i = 0; i < 3; i++) {
        if (p[0xB4 + i] != 0xFF && p[0xBA + 4 * i] != 0xFF) {
            liveFusion++;
        }
    }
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
            if (tp < 0) {
                tp = lastPage;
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
    }


    if(pages==0&&liveFusion>fusionOnPage)injectFusion=tail;
    if(rewriteForms&&tp>=0){
        injectTrans=firstFusion>=0?eStart[firstFusion]:tail;
        for(i=0;i<entryCount;i++)if(!eFusion[i]&&ePage[i]==tp){injectTrans=eStart[i];break;}
    }
    cap = len + 4096;
    out = (uint16_t *)Port_GameBigAlloc(cap * 2);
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
            if(rewriteForms){
                static const char*dirs[]={"←＋Ｒ３","↑＋Ｒ３","→＋Ｒ３","↓＋Ｒ３"};
                for(j=0;j<5&&at+1024<cap;j++){
                    int raw=j<4?p[0x98+j]:Port_Beta8ExtraFormField(chara,costume,j,0),cost=j<4?p[0x9c+j]:Port_Beta8ExtraFormField(chara,costume,j,1);
                    int target=Port_Beta8CostumeFormTarget(chara,costume,raw);const char*nm;const char*glyph;
                    if(raw<0||raw==255)continue;nm=Port_CharaName(target);glyph=j==4||p[0xac]==j?"Ｒ３":dirs[j];
                    if(!nm[0]||cost>9)continue;
                    at+=skill_emit_entry(out+at,cap-at-2,0,cost,nm);out[at++]='\n';
                    at+=skill_name_units(out+at,cap-at-2,"!F%0Transformación: ");at+=skill_name_units(out+at,cap-at-2,nm);out[at++]='\n';
                    at+=skill_name_units(out+at,cap-at-2,"!D#<PAD=");at+=skill_name_units(out+at,cap-at-2,glyph);out[at++]='>';out[at++]='\n';
                    if(j<4&&p[0xa4+j]==3){at+=skill_name_units(out+at,cap-at-2,"!D#Requiere luna llena.");out[at++]='\n';}
                }
            }else
            for (j = transOnPage; j < liveTrans && at + 1024 < cap; j++) {
                int cost = p[0x9C + j];
                int target = Port_Beta8CostumeFormTarget(chara,costume, p[0x98 + j]);
                const char *nm = Port_CharaName(target);

                if (nm[0] != '\0' && cost <= 9) {
                    at += skill_emit_entry(out + at, cap - at - 2, 0, cost, nm);
                    if ((target == 224 || target == 234 || (chara == 244 && target == 29)) && j < 4) {
                        static const char *hint[] = { " (R3 + \xE2\x86\x90)", " (R3 + \xE2\x86\x91)",
                                                      " (R3 + \xE2\x86\x92)", " (R3 + \xE2\x86\x93)" };
                        at += skill_name_units(out+at, cap-at-2, hint[j]);
                    }
                    out[at++] = '\n';
                }
            }
            injectTrans = -1;
        }
        if (lineStart == injectFusion) {
            for (j = fusionOnPage; j < liveFusion && at + 1024 < cap; j++) {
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
                at += skill_name_units(out + at, cap - at - 2, "Fusi\xC3\xB3n [");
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
            slot = eSlot[idx];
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
                if (src[k] == '[') {
                    lb = k;
                }
                if (src[k] == ']') {
                    rb = k;
                }
            }
            if (nm[0] != '\0' && lb >= 0 && rb > lb) {
                for (k = lineStart; k <= lb; k++) {
                    out[at++] = src[k];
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
            int t = p[0x98 + transIndex];
            int icon = end - lineStart >= 5 ? (src[lineStart+3]-'0')*10+src[lineStart+4]-'0' : 0;
            at += skill_emit_entry(out+at, cap-at-2, icon, p[0x9C+transIndex], Port_CharaName(t));
            if(t == 224 || t == 234 || (chara == 244 && t == 29)) {
                static const char *hint[] = { " (R3 + \xE2\x86\x90)", " (R3 + \xE2\x86\x91)",
                                              " (R3 + \xE2\x86\x92)", " (R3 + \xE2\x86\x93)" };
                at += skill_name_units(out+at, cap-at-2, hint[transIndex]);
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

# 1 "/src/port/src/mod_revive_native.inc" 1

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
# 1864 "/src/port/src/plat_fighters.c" 2
# 1 "/src/port/src/mod_assists_native.inc" 1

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
# 1865 "/src/port/src/plat_fighters.c" 2
# 1 "/src/port/src/mod_training_health_native.inc" 1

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
# 1866 "/src/port/src/plat_fighters.c" 2


int Port_MatchTransformsAllowed(int actor){
 extern int Port_Team(int),Port_StoryActive(void),Port_ScenarioActive(void);char key[64];int team;
 if(Port_NetActive()||BattleReplay_IsActive()||Port_StoryActive()||Port_ScenarioActive())return 1;
 team=Port_Team(actor);if(team<0||team>=16)return 1;
 snprintf(key,sizeof(key),"match_team_%d_transformations",team);return Port_Setting(key,1)!=0;
}

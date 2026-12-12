# 1 "/src/port/src/plat_beta8.c"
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
# 1 "/src/port/src/plat_beta8.c" 2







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
# 9 "/src/port/src/plat_beta8.c" 2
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
# 10 "/src/port/src/plat_beta8.c" 2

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
# 12 "/src/port/src/plat_beta8.c" 2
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
# 13 "/src/port/src/plat_beta8.c" 2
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
# 14 "/src/port/src/plat_beta8.c" 2
# 1 "port/include/mod_costume_ownership.h" 1


static int B8CostumeSelectable(int c,int slot){unsigned mask=0;if(slot<0||slot>7)return 0;switch(c){
case 228:mask=4u;break;
case 180:mask=8u;break;
case 188:mask=4u;break;
case 173:mask=12u;break;
case 3:case 4:case 5:case 6:case 200:mask=8u;break;
case 17:mask=8u;break;
case 18:mask=8u;break;
case 28:mask=8u;break;
case 34:case 35:case 36:case 237:mask=4u;break;
case 12:mask=4u;break;
case 31:mask=12u;break;
case 32:mask=4u;break;
case 39:case 40:mask=8u;break;
case 74:case 193:mask=254u;break;
case 312:mask=28u;break;
case 313:case 314:case 315:mask=30u;break;
case 41:mask=8u;break;
case 42:mask=8u;break;
case 43:mask=8u;break;
case 44:mask=8u;break;
case 45:mask=8u;break;
case 46:mask=4u;break;
case 47:mask=4u;break;
case 51:mask=6u;break;
case 52:mask=6u;break;
case 54:mask=4u;break;
case 55:mask=2u;break;
case 59:mask=6u;break;
case 61:mask=12u;break;
case 62:mask=4u;break;
case 101:mask=4u;break;
case 63:mask=2u;break;
case 66:mask=8u;break;
case 68:mask=4u;break;
case 71:mask=12u;break;
case 76:mask=6u;break;
case 77:mask=12u;break;
case 79:mask=4u;break;
case 80:mask=12u;break;
case 81:mask=8u;break;
case 82:mask=4u;break;
case 84:mask=4u;break;
case 85:mask=4u;break;
case 87:mask=8u;break;
case 88:mask=4u;break;
case 90:mask=12u;break;
case 96:mask=6u;break;
case 126:case 127:case 128:mask=4u;break;
case 98:mask=4u;break;
case 99:mask=4u;break;
case 100:mask=4u;break;
case 103:mask=12u;break;
case 109:mask=14u;break;
case 110:mask=8u;break;
case 111:mask=14u;break;
case 113:mask=12u;break;
case 114:mask=8u;break;
case 115:mask=8u;break;
case 116:mask=8u;break;
case 118:mask=8u;break;
case 122:mask=4u;break;
case 123:mask=4u;break;
case 124:mask=12u;break;
case 129:mask=4u;break;
case 130:mask=12u;break;
case 131:mask=8u;break;
case 134:mask=4u;break;
case 135:mask=12u;break;
case 136:mask=12u;break;
case 139:mask=8u;break;
case 140:mask=10u;break;
case 142:mask=8u;break;
case 143:mask=8u;break;
case 145:mask=4u;break;
case 146:mask=6u;break;
case 149:mask=6u;break;
case 151:mask=2u;break;
case 153:mask=12u;break;
case 154:mask=2u;break;
case 155:mask=12u;break;
case 158:mask=12u;break;
case 165:mask=24u;break;
case 232:mask=8u;break;
case 243:mask=8u;break;
case 166:mask=6u;break;
case 210:mask=2u;break;
default:break;}return !(mask&(1u<<slot));}
static int B8CostumeDisplayNumber(int c,int slot){int n=0,k;switch(c){case 3:case 4:case 5:case 6:case 200:case 39:case 40:case 34:case 35:case 36:case 237:for(k=0;k<=slot;k++)if(B8CostumeSelectable(c,k))n++;return n>0?n:1;default:return slot+1;}}
static int B8NextOwnedCostume(int c,int current,int delta,int count){int k,next=current;if(count<1||count>8)return 0;for(k=0;k<count;k++){next=(next+(delta<0?-1:1)+count)%count;if(B8CostumeSelectable(c,next))return next;}return current;}
# 15 "/src/port/src/plat_beta8.c" 2
# 1 "port/include/mod_bardock_forms.h" 1






static int B8BardockFamily(int id){return id==73||id==176||id==314||id==315||id==199||id==329;}
static int B8BardockPatch(int id,unsigned char *p){
 int j;
 if(!B8BardockFamily(id))return 0;


 for(j=0;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;p[0xa8+j]=255;}
 p[0xac]=255;
 if(id==176)return 1;
 if(id==73||id==314||id==315){p[0x98]=243;p[0x9c]=1;p[0xa4]=2;p[0xac]=4;}
 if(id==73){
  p[0x99]=232;p[0x9d]=1;p[0xa5]=2;
  p[0x9a]=176;p[0x9e]=1;p[0xa2]=2;p[0xa6]=3;
  p[0x9b]=199;p[0x9f]=1;p[0xa7]=2;
 }else{
  if(id==314){p[0x99]=199;p[0x9d]=1;p[0xa5]=2;}
  p[0x9b]=73;p[0xa3]=1;p[0xa7]=1;
 }
 return 1;
}
static int B8BardockExtraField(int id,int slot,int field){
 static const int ssj1[]={165,1,0,2,255},ssj3[]={232,1,0,2,255},ssj4[]={199,1,0,2,255};
 const int *v=id==73?ssj1:id==314?ssj3:id==315?ssj4:0;
 return v&&slot==4&&field>=0&&field<5?v[field]:-1;
}
# 16 "/src/port/src/plat_beta8.c" 2



typedef struct B8Row {
    uint32_t chara, costume, damaged;
    uint32_t model, anim16, anim24;
    uint32_t param;
} B8Row;




typedef struct B8Alias {
    int id, chara, costume;
} B8Alias;

static const B8Alias sAliases[] = {
    {329,243,3},
    {326,188,2},{327,180,3},{328,228,2},
    {323,77,2},{324,173,3},{325,173,2},
    {317,196,1},{318,196,2},{319,196,3},{320,111,2},{321,62,2},{322,101,2},
    {312,74,2},{313,193,2},
    {314,165,3},{315,232,3},
    {309,31,2},{310,32,2},{311,12,2},{316,31,3},
    {302,4,3},{303,5,3},{304,6,3},{305,200,3},
    {306,35,2},{307,36,2},{308,237,2},
    {300,109,1},
    {295,96,1},{296,126,2},{297,127,2},{298,128,2},{299,96,2},
    {291,113,3},{292,114,3},{293,115,3},{294,116,3},
    { 213, 158, 2 },
    { 245, 158, 3 },
    { 247, 110, 3 },
    { 212, 210, 1 },
    { 214, 51, 2 },
    { 215, 51, 1 },
    { 216, 52, 2 },
    { 218, 166, 2 },
    { 219, 149, 2 },
    { 220, 52, 1 },
    { 221, 166, 1 },
    { 222, 149, 1 },
    { 223, 59, 1 },
    { 224, 110, 0 },
    { 225, 54, 2 },
    { 226, 249, 0 },
    { 229, 172, 0 },
    { 230, 54, 0 },
    { 234, 51, 0 },
    { 235, 59, 2 },
    { 238, 166, 0 },
    { 239, 149, 0 },
    { 241, 59, 0 },
    { 244, 122, 2 },
    { 161, 3, 3 }, { 163, 17, 3 }, { 164, 28, 3 }, { 170, 34, 2 },
    { 177, 39, 3 }, { 178, 41, 3 }, { 179, 44, 3 }, { 181, 45, 3 },
    { 182, 46, 2 }, { 183, 55, 1 }, { 184, 61, 2 }, { 185, 61, 3 },
    { 186, 63, 0 }, { 187, 66, 3 }, { 189, 68, 2 }, { 190, 71, 2 },
    { 192, 71, 3 }, { 194, 76, 2 }, { 195, 77, 3 }, { 197, 80, 2 },
    { 198, 80, 3 }, { 199, 81, 3 }, { 203, 82, 2 }, { 204, 84, 2 },
    { 205, 85, 2 }, { 206, 87, 3 }, { 207, 88, 2 }, { 208, 90, 2 },
    { 209, 90, 3 }, { 242, 98, 2 }, { 251, 99, 2 }, { 252, 100, 2 },
    { 253, 103, 2 }, { 254, 103, 3 }, { 255, 109, 2 }, { 256, 109, 3 }, { 257, 111, 1 },
    { 258, 111, 3 }, { 259, 113, 2 }, { 260, 118, 3 }, { 261, 123, 2 },
    { 262, 124, 2 }, { 263, 124, 3 }, { 264, 129, 2 }, { 265, 130, 2 },
    { 266, 130, 3 }, { 267, 131, 3 }, { 268, 134, 2 }, { 269, 135, 2 },
    { 270, 135, 3 }, { 271, 136, 3 }, { 272, 140, 1 }, { 273, 140, 3 },
    { 274, 145, 2 }, { 275, 146, 1 }, { 276, 146, 2 }, { 277, 151, 1 },
    { 278, 153, 3 }, { 279, 154, 1 }, { 280, 155, 2 }, { 281, 18, 3 },
    { 282, 42, 3 }, { 283, 43, 3 }, { 284, 47, 2 }, { 285, 79, 2 },
    { 286, 136, 2 }, { 287, 142, 3 }, { 288, 143, 0 }, { 289, 143, 3 },
    { 290, 153, 2 }
};


static const B8Alias *b8_alias(int id) {
    int i;

    for (i = 0; i < ((int)(sizeof(sAliases) / sizeof(sAliases[0]))); i++) {
        if (sAliases[i].id == id) {
            return &sAliases[i];
        }
    }
    return ((void*)0);
}


static void b8_profile_route(int *chara,int *costume){
 if(*chara==202&&*costume==2){*costume=3;return;}
 if(*chara==312&&*costume==1){*chara=193;*costume=1;return;}
 if(*chara==314&&*costume==4){*chara=165;*costume=4;return;}
 if(*costume!=4)return;
 if(*chara==39){*chara=74;*costume=1;return;}
 if(*chara==40){*costume=1;return;}
 if(*chara==13){*chara=46;*costume=2;}
}
int Port_Beta8CostumeIdentity(int chara,int costume){if(costume==4){if(chara==13)return 182;}return chara;}
void Port_Beta8PowerIdentity(int *chara,int *costume){const B8Alias*a;if(!chara||!costume)return;b8_profile_route(chara,costume);a=b8_alias(*chara);if(a){*chara=a->chara;*costume=a->costume;}}


static int b8_costume_alias(int chara, int costume) {
    if (chara == 29 && costume == 4) {
        return 0;
    }
    return costume;
}



typedef struct B8FormTarget {
    int source, target, mapped;
} B8FormTarget;

static const B8FormTarget sFormTargets[] = {
 {190,228,328},{328,71,190},{323,188,326},{326,77,323},{324,180,327},{327,173,324},
    {95,96,295},{97,126,296},{296,127,297},{297,128,298},{298,96,299},
    {291,115,292},{292,116,293},{293,117,294},
    {163,18,281},{281,17,163},
    {178,42,282},{178,43,283},{282,43,283},{282,41,178},{283,41,178},
    {182,47,284},{284,46,182},{13,47,284},
    {269,136,286},{269,153,290},{286,153,290},{286,135,269},{290,135,269},
    {260,142,287},{260,143,289},{287,143,289},{287,118,260},{289,118,260},
    { 214, 52, 216 }, { 214, 166, 218 }, { 214, 149, 219 },
    { 216, 166, 218 }, { 216, 149, 219 }, { 216, 51, 214 },
    { 218, 149, 219 }, { 218, 51, 214 },
    { 219, 51, 214 },
    { 215, 52, 220 }, { 215, 166, 221 }, { 215, 149, 222 },
    { 220, 166, 221 }, { 220, 149, 222 }, { 220, 51, 215 },
    { 221, 149, 222 }, { 221, 59, 223 }, { 221, 51, 215 },
    { 222, 59, 223 }, { 222, 51, 215 },
    { 223, 51, 215 }
};




static B8Row *sRows;
static int sCount = -1;

static const char *root_dir(void) {
    const char *r = getenv("BT3_DATA");
    return r != ((void*)0) ? r : "gamedata";
}

static void load_map(void) {
    char path[600];
    unsigned char hdr[16];
    FILE *fp;
    uint32_t count, stride, i;

    if (sCount >= 0) {
        return;
    }
    sCount = 0;
    snprintf(path, sizeof(path), "%s/beta8/bundle-map.bin", root_dir());
    fp = fopen(path, "rb");
    if (fp == ((void*)0)) {
        return;
    }
    if (fread(hdr, 1, 16, fp) != 16 || memcmp(hdr, "B8RM", 4) != 0) {
        fclose(fp);
        return;
    }
    memcpy(&count, hdr + 8, 4);
    memcpy(&stride, hdr + 12, 4);
    if (stride != 32 || count > 4096) {
        fclose(fp);
        return;
    }
    sRows = (B8Row *)malloc((size_t)count * sizeof(B8Row));
    if (sRows == ((void*)0)) {
        fclose(fp);
        return;
    }
    for (i = 0; i < count; i++) {
        uint32_t r[8];

        if (fread(r, 4, 8, fp) != 8) {
            break;
        }
        sRows[sCount].chara = r[0];
        sRows[sCount].costume = r[1];
        sRows[sCount].damaged = r[2];
        sRows[sCount].model = r[3];
        sRows[sCount].anim16 = r[4];
        sRows[sCount].anim24 = r[5];
        sRows[sCount].param = r[6];
        sCount++;
    }
    fclose(fp);
    fprintf((__acrt_iob_func(2)), "bt3: beta8: %d bundle routes\n", sCount);
}




typedef struct B8ModelOverride {
    int id, baseChara, baseCostume;
    uint32_t model;
    int costume;
    uint32_t damagedModel;
} B8ModelOverride;

static const B8ModelOverride sModelOverrides[] = {
    {20,20,2,0x4000BDEu,2,0x4000BE6u},
    {231,231,2,0x4000BDCu,2,0x4000BE4u},
    { 213, 134, 0, 0x30018B2u, -1, 0 },
    { 245, 145, 0, 0x30018B3u, -1, 0 },
    { 224, 110, 0, 0x3001964u, -1, 0x3001970u },
    { 225, 54, 2, 0x300196Cu, -1, 0 },
    { 226, 249, 0, 0x3001965u, -1, 0x3001971u },
    { 229, 172, 0, 0x3001966u, -1, 0x3001972u },
    { 230, 54, 0, 0x3001967u, -1, 0x3001973u },
    { 234, 51, 0, 0x3001968u, -1, 0x3001974u },
    { 235, 59, 2, 0x300196Du, -1, 0 },
    { 238, 166, 0, 0x3001969u, -1, 0x3001975u },
    { 239, 149, 0, 0x300196Au, -1, 0x3001976u },
    { 241, 59, 0, 0x300196Bu, -1, 0x3001977u },
    { 59, 59, 1, 0x300196Fu, 0, 0x3001996u },
};


static int b8_model_override(int chara,int costume,int damaged,int kind) {
 int i,j,pass;
 for(i=0;i<((int)(sizeof(sModelOverrides) / sizeof(sModelOverrides[0])));i++){
  const B8ModelOverride*o=&sModelOverrides[i];
  if(o->id!=chara||(o->costume>=0&&o->costume!=costume))continue;
  if(kind==0)return (int)(0x40000000u|(damaged&&o->damagedModel?o->damagedModel:o->model));


  for(pass=0;pass<(damaged?2:1);pass++)for(j=0;j<sCount;j++){
   int want=damaged&&!pass;
   if((int)sRows[j].chara==o->baseChara&&(int)sRows[j].costume==o->baseCostume&&(int)sRows[j].damaged==want){
    uint32_t t=kind==1?sRows[j].anim16:sRows[j].anim24;
    if(t)return (int)(0x40000000u|t);
   }
  }
  return -1;
 }
 return -1;
}

int Port_Beta8FileId(int chara, int costume, int damaged, int kind) {
    uint32_t transport;
    const B8Alias *alias;
    int i;



    if(chara==301&&costume==0&&kind>=0&&kind<=2)
        return (int)(0x43000000u+(unsigned)(kind==0?(damaged?6801:6800):kind==1?6802:6803));
    load_map();
    {
        int ov = b8_model_override(chara, costume, damaged, kind);
        if (ov >= 0) {
            return ov;
        }
    }


    if (chara == 29 && costume == 4 && kind == 0) {
        return (int)(0x40000000u | 0x300196Eu);
    }
    b8_profile_route(&chara,&costume);

    alias = b8_alias(chara);
    if (alias != ((void*)0)) {
        chara = alias->chara;
        costume = alias->id==186 ? costume : alias->costume;
    }
    costume = b8_costume_alias(chara, costume);
    load_map();
    transport = 0;
    for (i = 0; i < sCount; i++) {
        if ((int)sRows[i].chara == chara && (int)sRows[i].costume == costume &&
            (int)sRows[i].damaged == (damaged != 0)) {
            transport = kind == 0 ? sRows[i].model : kind == 1 ? sRows[i].anim16 : sRows[i].anim24;
            break;
        }
    }
    if (transport == 0) {
        return -1;
    }
    return (int)(0x40000000u | transport);
}



int Port_Beta8CostumeCount(int chara,int *costume) { if(chara==301){if(costume)*costume=0;return 1;} return B8CostumeCountRule(chara,b8_alias(chara)!=((void*)0),costume); }



typedef struct B8VoiceRow {uint32_t chara,language,transport,bytes;} B8VoiceRow;
static B8VoiceRow *sVoices;
static int sVoiceCount=-1;


static unsigned char sVoiceWarned[1024];
static void load_voices(void){
 char path[600];FILE *fp;uint32_t h[4],i;
 if(sVoiceCount>=0)return;sVoiceCount=0;
 snprintf(path,sizeof(path),"%s/beta8/voice-map.bin",root_dir());fp=fopen(path,"rb");if(!fp)return;
 if(fread(h,1,16,fp)!=16||memcmp(h,"B8VC",4)||h[1]!=1||h[2]>4096||h[3]!=16){fclose(fp);return;}
 sVoices=(B8VoiceRow*)malloc(h[2]*sizeof(B8VoiceRow));if(!sVoices){fclose(fp);return;}
 for(i=0;i<h[2];i++){
  B8VoiceRow row;
  if(fread(&row,1,16,fp)!=16||row.chara<165||row.chara>290||row.language>1||(row.transport>>24)!=4||(row.transport&0xffffff)>=5796||row.bytes<20||row.bytes>0x90800){free(sVoices);sVoices=((void*)0);fclose(fp);return;}
  sVoices[i]=row;
 }
 if(fgetc(fp)!=(-1)){free(sVoices);sVoices=((void*)0);fclose(fp);return;}
 fclose(fp);sVoiceCount=h[2];fprintf((__acrt_iob_func(2)),"bt3: beta8: %d verified ISO voice routes\n",sVoiceCount);
}
int Port_Beta8VoiceFileId(int chara,int language){
 if(chara==329)chara=73;
 if(chara==301&&language>=0&&language<=1)return (int)(0x43000000u+6805u+(unsigned)language);
 int i,alternate=-1;const B8Alias *a=b8_alias(chara);if(a!=((void*)0))chara=a->chara;if(chara<0||language<0||language>1)return -1;
 load_voices();
 for(i=0;i<sVoiceCount;i++)if((int)sVoices[i].chara==chara){if((int)sVoices[i].language==language)return (int)(0x40000000u|sVoices[i].transport);alternate=i;}
 if(alternate>=0){if(chara<1024&&!sVoiceWarned[chara])fprintf((__acrt_iob_func(2)),"bt3: beta8: character %d language %d absent; using its ISO language %u bank\n",chara,language,sVoices[alternate].language);if(chara<1024)sVoiceWarned[chara]=1;return (int)(0x40000000u|sVoices[alternate].transport);}
 if(chara<1024&&!sVoiceWarned[chara])fprintf((__acrt_iob_func(2)),"bt3: beta8: character %d has no verified ISO voice bank; stock compatibility voice remains\n",chara);if(chara<1024)sVoiceWarned[chara]=1;return -1;
}

int Port_Beta8ResolveFile(int chara,int costume,int damaged,int kind,int stock_id){
 int mapped=Port_Beta8FileId(chara,costume,damaged,kind);return mapped>=0?mapped:stock_id;
}
int Port_Beta8CharacterForModel(int id){
 if((unsigned)id==0x43001A90u||(unsigned)id==0x43001A91u)return 301;
 int i;uint32_t transport;if(((uint32_t)id&0xf0000000u)!=0x40000000u)return -1;
 transport=(uint32_t)id&0x0fffffffu;load_map();
 for(i=0;i<((int)(sizeof(sModelOverrides) / sizeof(sModelOverrides[0])));i++)if(sModelOverrides[i].model==transport||(sModelOverrides[i].damagedModel&&sModelOverrides[i].damagedModel==transport))return sModelOverrides[i].id;
 if(transport==0x300196eu)return 29;
 for(i=0;i<sCount;i++)if(sRows[i].model==transport)return sRows[i].chara;
 return -1;
}

typedef struct B8PortraitRow {uint32_t chara,costume,transport,bytes;} B8PortraitRow;
static B8PortraitRow *sPortraits;static int sPortraitCount=-1;
static void load_portraits(void){
 char path[600];FILE *fp;uint32_t h[4],i;
 if(sPortraitCount>=0)return;sPortraitCount=0;
 snprintf(path,sizeof(path),"%s/beta8/portrait-map.bin",root_dir());fp=fopen(path,"rb");if(!fp)return;
 if(fread(h,1,16,fp)!=16||memcmp(h,"B8PM",4)||h[1]!=1||h[2]>4096||h[3]!=16){fclose(fp);return;}
 sPortraits=(B8PortraitRow*)malloc(h[2]*sizeof(B8PortraitRow));if(!sPortraits){fclose(fp);return;}
 for(i=0;i<h[2];i++){
  B8PortraitRow row;uint32_t volume,entry;
  if(fread(&row,1,16,fp)!=16)goto bad;
  volume=row.transport>>24;entry=row.transport&0xffffff;
  if(row.chara>290||row.costume>7||(volume!=3&&volume!=4)||entry>=(volume==3?6440u:5796u)||row.bytes<8||row.bytes>0x16800)goto bad;
  sPortraits[i]=row;
 }
 if(fgetc(fp)!=(-1))goto bad;
 fclose(fp);sPortraitCount=h[2];fprintf((__acrt_iob_func(2)),"bt3: beta8: %d original costume portraits\n",sPortraitCount);return;
bad:free(sPortraits);sPortraits=((void*)0);fclose(fp);
}



static int b8_custom_index(int chara) {
 static const int ids[]={212,214,215,216,218,219,220,221,222,223,224,225,226,229,230,234,235,238,239,241,244,213,245,247};int i;
 for(i=0;i<(int)(sizeof(ids)/sizeof(ids[0]));i++)if(ids[i]==chara)return i;
 return -1;
}
static int b8_mod_resource(int entry,int portrait) {
 char path[700];FILE *fp;long n;uint32_t h[2];int ok;
 snprintf(path,sizeof(path),"%s/mods/pak3us3/%05d.bin",root_dir(),entry);
 fp=fopen(path,"rb");if(!fp)return 0;
 if(fseek(fp,0,2)!=0){fclose(fp);return 0;}n=ftell(fp);rewind(fp);
 ok=fread(h,1,8,fp)==8;fclose(fp);
 if(!ok)return 0;
 if(portrait)return n>8&&n<=0x20800&&h[0]==0x20560&&h[1]==(uint32_t)n-8;
 return n==3424&&h[0]==1&&h[1]==8;
}
static int b8_custom_portrait(int chara) {
 static const int ids[]={224,225,226,229,230,234,235,238,239,241};static signed char valid[10];int i;
 for(i=0;i<10;i++)if(ids[i]==chara){
  if(!valid[i])valid[i]=b8_mod_resource(6520+i,1)?1:-1;
  return valid[i]>0?(int)(0x43000000u+(unsigned)(6520+i)):-1;
 }return -1;
}

int Port_Beta8PortraitFileId(int chara,int costume){
 if(chara==20&&costume==2)chara=231;else if(chara==231&&costume==2)costume=0;
 if(chara==301)return (int)(0x43000000u+6804u);
 b8_profile_route(&chara,&costume);



 if(chara==186)chara=63;
 if(chara==213&&b8_mod_resource(6702,1))return (int)0x43001A2Eu;
 if(chara==245&&b8_mod_resource(6703,1))return (int)0x43001A2Fu;
 if(chara==247&&b8_mod_resource(6704,1))return (int)0x43001A30u;

 if(chara==59&&costume==0&&b8_mod_resource(6551,1))return (int)(0x43000000u+6551u);
 int custom=b8_custom_portrait(chara);if(custom>=0)return custom;
 int i,fallback=-1;const B8Alias *a=b8_alias(chara);if(a!=((void*)0)){costume=a->id==186?costume:a->costume;chara=a->chara;}costume=b8_costume_alias(chara,costume);if(chara<0||chara>290||costume<0||costume>7)return -1;load_portraits();
 for(i=0;i<sPortraitCount;i++)if((int)sPortraits[i].chara==chara){if((int)sPortraits[i].costume==costume)return (int)(0x40000000u|sPortraits[i].transport);if(!sPortraits[i].costume)fallback=i;}
 return fallback>=0?(int)(0x40000000u|sPortraits[fallback].transport):-1;
}
int Port_Beta8PortraitResolve(int chara,int costume,int legacy){int id=Port_Beta8PortraitFileId(chara,costume);return id>=0?id:legacy;}

int Port_Beta8HasCharacter(int chara){
 if(chara==301)return 1;
 int i;



 if(b8_alias(chara)!=((void*)0))return 1;
 if(chara<165||chara>290)return 0;load_map();for(i=0;i<sCount;i++)if((int)sRows[i].chara==chara&&!sRows[i].damaged)return 1;return 0;}



static unsigned char *sParams;
static int sParamCount = -1;
static void load_params(void) {
    char path[600];
    FILE *fp;
    long size;

    if (sParamCount >= 0) {
        return;
    }
    sParamCount = 0;
    snprintf(path, sizeof(path), "%s/beta8/btlparam.bin", root_dir());
    fp = fopen(path, "rb");
    if (fp == ((void*)0)) {
        return;
    }
    fseek(fp, 0, 2);
    size = ftell(fp);
    fseek(fp, 0, 0);
    if (size <= 0 || size % 256 != 0 || size > 256 * 4096) {
        fclose(fp);
        return;
    }
    sParams = (unsigned char *)malloc((size_t)size);
    if (sParams == ((void*)0)) {
        fclose(fp);
        return;
    }
    if (fread(sParams, 1, (size_t)size, fp) != (size_t)size) {
        free(sParams);
        sParams = ((void*)0);
        fclose(fp);
        return;
    }
    fclose(fp);
    sParamCount = (int)(size / 256);
}

int Port_Beta8SizeClass(int chara,int costume){
 b8_profile_route(&chara,&costume);
 int i,pass;const B8Alias *a=b8_alias(chara);if(a!=((void*)0)){costume=a->id==186?costume:a->costume;chara=a->chara;}costume=b8_costume_alias(chara,costume);load_map();load_params();
 for(pass=0;pass<2;pass++)for(i=0;i<sCount;i++)if((int)sRows[i].chara==chara&&sRows[i].costume==(pass?0:costume)&&!sRows[i].damaged&&(int)sRows[i].param<sParamCount)return (signed char)sParams[sRows[i].param*256+2];
 return -1;
}
int Port_Beta8HasParam(int chara) {
    int i;
    int costume = 0;
    const B8Alias *a = b8_alias(chara);

    if (a != ((void*)0)) {
        chara = a->chara;
        costume = a->costume;
    }
    load_map();
    load_params();
    if (sParamCount <= 0) {
        return 0;
    }
    for (i = 0; i < sCount; i++) {
        if ((int)sRows[i].chara == chara && (int)sRows[i].costume == costume && !sRows[i].damaged) {
            return (int)sRows[i].param < sParamCount;
        }
    }
    return 0;
}

int Port_Beta8IsTransform(int source, int target) {
    if(source==285)return target==255;
    if(source==255&&target==285)return 0;
    if(source==190)return target==328;if(source==328)return target==190;
    if(source==323)return target==326;if(source==326)return target==323;
    if(source==324)return target==327;if(source==327)return target==324;
    if(source==95&&target==295)return 1;
    if(source==97)return target==297;
    if(source>=296&&source<=299)return target==97||target==(source==296?297:source==297?298:source==298?299:-1);
    if(source==213)return target==245;
    if(source==245)return target==213;
    int i;
    int costume = 0;
    const unsigned char *b;
    const B8Alias *a = b8_alias(source);

    if (a != ((void*)0)) {
        source = a->chara;
        costume = a->costume;
    }
    load_map();
    load_params();
    if (sParamCount <= 0) {
        return 0;
    }
    for (i = 0; i < sCount; i++) {
        if ((int)sRows[i].chara == source && (int)sRows[i].costume == costume && !sRows[i].damaged) {
            if ((int)sRows[i].param >= sParamCount) {
                return 0;
            }
            b = sParams + sRows[i].param * 256;
            return b[0x98] == target || b[0x99] == target || b[0x9A] == target || b[0x9B] == target;
        }
    }
    return 0;
}



int Port_Beta8IsAnyTransform(int target) {
    if(target==285)return 0;
    if(target==255)return 1;
    if(target>=295&&target<=299)return 1;
    if(Port_Beta8SelectFormOwner(target)>=0)return 1;
    static const int sExplicitForms[] = {
        199,243,244,245,216,218,219,220,221,222,223,225,226,229,230,235,238,239,241,
        281,282,283,284,285,286,287,288,289,290
    };
    int i, j;
    for(i=0;i<(int)(sizeof(sExplicitForms)/sizeof(sExplicitForms[0]));i++)if(target==sExplicitForms[i])return 1;

    load_map();
    load_params();
    if (sParamCount <= 0) {
        return 0;
    }
    for (i = 0; i < sCount; i++) {
        const unsigned char *b;

        if (sRows[i].costume != 0 || sRows[i].damaged != 0 || (int)sRows[i].param >= sParamCount) {
            continue;
        }
        b = sParams + sRows[i].param * 256;
        for (j = 0; j < 4; j++) {
            if (b[0x98 + j] == target) {
                return 1;
            }
        }
    }
    return 0;
}

static B8PortraitRow *sMembers;static int sMemberCount=-1;
int Port_Beta8MemberFileId(int chara,int side){
 if(chara==301&&side>=0&&side<=1)return (int)(0x43000000u+6807u+(unsigned)side);
 int custom=b8_custom_index(chara);if(custom>=0&&side>=0&&side<2){int entry=6560+custom*2+side;if(b8_mod_resource(entry,0))return (int)(0x43000000u+(unsigned)entry);}
 int i;const B8Alias *a=b8_alias(chara);if(a!=((void*)0))chara=a->chara;if(chara<165||chara>290||side<0||side>1)return -1;
 if(sMemberCount<0){
  char path[600];FILE *fp;uint32_t h[4],n;sMemberCount=0;
  snprintf(path,sizeof(path),"%s/beta8/member-map.bin",root_dir());fp=fopen(path,"rb");if(!fp)return -1;
  if(fread(h,1,16,fp)!=16||memcmp(h,"B8MM",4)||h[1]!=1||h[2]>582||h[3]!=16){fclose(fp);return -1;}
  sMembers=(B8PortraitRow*)malloc(h[2]*sizeof(B8PortraitRow));if(!sMembers){fclose(fp);return -1;}
  for(n=0;n<h[2];n++){
   B8PortraitRow row;
   if(fread(&row,1,16,fp)!=16||row.chara<165||row.chara>290||row.costume>1||(row.transport>>24)!=4||(row.transport&0xffffff)>=5796||row.bytes<8||row.bytes>0x1000){free(sMembers);sMembers=((void*)0);fclose(fp);return -1;}
   sMembers[n]=row;
  }
  if(fgetc(fp)!=(-1)){free(sMembers);sMembers=((void*)0);fclose(fp);return -1;}
  fclose(fp);sMemberCount=h[2];
 }
 for(i=0;i<sMemberCount;i++)if((int)sMembers[i].chara==chara&&(int)sMembers[i].costume==side)return (int)(0x40000000u|sMembers[i].transport);
 return -1;
}


extern void *Port_LowAlloc(size_t);
extern void Port_LowFree(void *);
static void *b8_game_bundle_alloc(size_t n){return Port_LowAlloc(n);}
static void b8_game_bundle_free(void *p){if(p)Port_LowFree(p);}


void *Port_Beta8LoadSmallPortrait(int chara,int costume){
 char path[700];FILE *fp;unsigned char *b;uint32_t h[3];int i;const B8Alias *a=b8_alias(chara);

 if(chara==255||chara==285||chara==263||chara==163||chara==281||(chara>=291&&chara<=329)||b8_custom_index(chara)>=0||(chara==59&&costume==0)){
  snprintf(path,sizeof(path),"%s/beta8/custom-small-portraits/%03d.bin",root_dir(),chara);
  fp=fopen(path,"rb");if(fp){b=(unsigned char*)b8_game_bundle_alloc(0x2ac0);if(!b){fclose(fp);return ((void*)0);}
   if(fread(b,1,0x2ac0,fp)==0x2ac0&&fgetc(fp)==(-1)){memcpy(h,b,12);if(h[0]==2&&h[1]==8&&h[2]==32){fclose(fp);return b;}}
   b8_game_bundle_free(b);fclose(fp);
  }
 }
 if(a!=((void*)0)){costume=a->id==186?costume:a->costume;chara=a->chara;}costume=b8_costume_alias(chara,costume);
 if((chara<165&&chara!=79&&chara!=109)||chara>290||costume<0||costume>7)return ((void*)0);
 for(i=0;i<2;i++){
  snprintf(path,sizeof(path),"%s/beta8/small-portraits/%03d-%d.bin",root_dir(),chara,i?0:costume);
  fp=fopen(path,"rb");if(!fp){if(!costume)return ((void*)0);continue;}
  b=(unsigned char*)b8_game_bundle_alloc(0x2ac0);if(!b){fclose(fp);return ((void*)0);}
  if(fread(b,1,0x2ac0,fp)!=0x2ac0||fgetc(fp)!=(-1)){b8_game_bundle_free(b);fclose(fp);return ((void*)0);}
  fclose(fp);memcpy(h,b,12);
  if(h[0]!=2||h[1]!=8||h[2]!=32){b8_game_bundle_free(b);return ((void*)0);}
  return b;
 }
 return ((void*)0);
}
void Port_Beta8FreeSmallPortrait(void *data){b8_game_bundle_free(data);}




void *Port_Beta8LoadChipBundle(int chara){
 char path[700];FILE *fp;unsigned char *b;
 if(chara<0||chara>329)return ((void*)0);
 snprintf(path,sizeof(path),"%s/beta8/chips/%03d.bin",root_dir(),chara);
 fp=fopen(path,"rb");
 if(fp==((void*)0)){
  int base=-1;
  if(chara==216||chara==218||chara==219)base=214;
  else if(chara>=220&&chara<=223)base=215;
  else if(chara==224)base=110;
  else if(chara==225||chara==230)base=54;
  else if(chara==226)base=249;
  else if(chara==229)base=172;
  else if(chara==234)base=51;
  else if(chara==235||chara==241)base=59;
  else if(chara==238)base=166;
  else if(chara==239)base=149;
  else if(chara==242)base=29;
  else if(chara==244)base=122;
  if(base<0)return ((void*)0);
  snprintf(path,sizeof(path),"%s/beta8/chips/%03d.bin",root_dir(),base);
  fp=fopen(path,"rb");if(fp==((void*)0))return ((void*)0);
 }
 b=(unsigned char*)b8_game_bundle_alloc(0x1560);if(!b){fclose(fp);return ((void*)0);}
 if(fread(b,1,0x1560,fp)!=0x1560||fgetc(fp)!=(-1)){b8_game_bundle_free(b);fclose(fp);return ((void*)0);}
 fclose(fp);return b;
}
void Port_Beta8FreeChipBundle(void *data){b8_game_bundle_free(data);}



int Port_Beta8StockAlias(int chara) {
    if(chara==329)return 73;
    if(chara==324||chara==325)return 118;
    if(chara==316)return 12;
    if(chara==312||chara==313)return 39;
    if(chara==314||chara==315)return 73;
    if(chara==301)return 60;
    if(chara==245)return 134;
    const B8Alias *a = b8_alias(chara);

    return a != ((void*)0) && a->chara < 165 ? a->chara : -1;
}



int Port_Beta8HasEntry(int chara) {
    return Port_Beta8HasCharacter(chara) || Port_Beta8StockAlias(chara) >= 0;
}


int Port_Beta8FormList(int id, int *out, int max) {
    static const int scouter[]={29,30,309,310,318,244,311};
    static const int frieza[]={91,92,93,94,95,295},cold[]={97,296,297,298,299};
    static const int sGokhanForms[] = { 214, 216, 218, 219 };
    static const int sGtForms[] = { 215, 220, 221, 222, 223 };
    static const int sGogettoForms[] = { 224, 225, 226, 229, 230 };
    static const int sGogettoPotaraForms[] = { 234, 235, 238, 239, 241 };
    static const int sShallotForms[] = { 178, 282, 283 };
    static const int sGohanForms[] = { 182, 284 };
    static const int sFutureGohanForms[] = {159,160,163,281};

    static const int sBabyForms[] = { 285, 255 };
    static const int sBardockForms[] = {73,176,314,315,199,329};
    static const int sKidGohanForms[] = { 13, 284 };
    static const int sRilldForms[] = { 269, 286, 290 };
    static const int sGomahForms[] = { 260, 287, 289 };
    const int *src = ((void*)0);
    int n = 0;
    int i;

    if(id==12){static const int inicio[]={12,316};src=inicio;n=2;}
    else if(id==20){static const int movie[]={20,165,232};src=movie;n=3;}
    else if(id==29){src=scouter;n=7;}
    else if(id==317){static const int f[]={317,139};src=f;n=2;}
    else if(id==319){static const int f[]={319,266};src=f;n=2;}
    else if(id==39){static const int sword[]={39,40,312,313};src=sword;n=4;}
    else if(id==74){static const int gt[]={74,193};src=gt;n=2;}
    else if(id==161){static const int daima[]={161,302,303,304,305};src=daima;n=5;}
    else if(id==170){static const int daima[]={170,306,307,308};src=daima;n=4;}
    else if(id==91){src=frieza;n=6;}else if(id==97){src=cold;n=5;}
    else if(id==291){static const int mv[]={291,292,293,294};src=mv;n=4;} else if (id == 213) {
        static const int oceanus[] = {213,245}; src=oceanus; n=2;
    } else if (id == 214) {
        src = sGokhanForms;
        n = (int)(sizeof(sGokhanForms) / sizeof(sGokhanForms[0]));
    } else if (id == 215) {
        src = sGtForms;
        n = (int)(sizeof(sGtForms) / sizeof(sGtForms[0]));
    } else if (id == 224) {
        src = sGogettoForms;
        n = (int)(sizeof(sGogettoForms) / sizeof(sGogettoForms[0]));
    } else if (id == 234) {
        src = sGogettoPotaraForms;
        n = (int)(sizeof(sGogettoPotaraForms) / sizeof(sGogettoPotaraForms[0]));
    } else if (id == 178) {
        src = sShallotForms; n = (int)(sizeof(sShallotForms) / sizeof(sShallotForms[0]));
    } else if (id == 182) {
        src = sGohanForms; n = (int)(sizeof(sGohanForms) / sizeof(sGohanForms[0]));
    } else if (id == 159 || id == 163) {
        src = sFutureGohanForms; n = (int)(sizeof(sFutureGohanForms) / sizeof(sFutureGohanForms[0]));
    } else if (id == 73) {
        src=sBardockForms; n=6;
    } else if (id==323||id==324||id==190){static int ape[2];ape[0]=id;ape[1]=id==323?326:id==324?327:328;src=ape;n=2;
    } else if (id == 13) {
        src=sKidGohanForms; n=2;
    } else if (id == 285) {
        src = sBabyForms; n = (int)(sizeof(sBabyForms) / sizeof(sBabyForms[0]));
    } else if (id == 269) {
        src = sRilldForms; n = (int)(sizeof(sRilldForms) / sizeof(sRilldForms[0]));
    } else if (id == 260) {
        src = sGomahForms; n = (int)(sizeof(sGomahForms) / sizeof(sGomahForms[0]));
    }
    if (src == ((void*)0) || out == ((void*)0) || max <= 0) {
        return 0;
    }
    if (n > max) {
        n = max;
    }
    for (i = 0; i < n; i++) {
        out[i] = src[i];
    }
    return n;
}






typedef struct B8FormParam {
    int id;
    int target[4];
} B8FormParam;

static const B8FormParam sFormParams[] = {
    {323,{188,255,255,255}},{324,{180,255,255,255}},{326,{255,255,255,77}},{327,{255,255,255,173}},
    {190,{228,255,255,255}},{328,{255,255,255,71}},
    {62,{255,255,255,255}},
    {317,{139,255,255,255}},{139,{255,255,255,255}},
    {319,{130,255,255,255}},{266,{255,255,255,255}},
    {318,{29,32,31,122}},
    {312,{193,255,255,39}},{313,{255,255,255,39}},
    {314,{255,232,199,73}},{315,{255,255,199,73}},
    {309,{29,32,196,122}},{310,{29,31,196,122}},{311,{255,255,255,29}},{316,{255,255,255,12}},
    {161,{4,5,6,200}},{302,{5,6,200,3}},{303,{6,200,255,3}},{304,{200,255,255,3}},{305,{255,255,255,3}},
    {170,{35,36,237,255}},{306,{36,237,255,34}},{307,{237,255,255,34}},{308,{255,255,255,34}},
    {95,{96,255,255,255}},{295,{255,255,255,255}},
    {97,{126,255,255,255}},{296,{127,255,255,97}},{297,{128,255,255,97}},
    {298,{96,255,255,97}},{299,{255,255,255,97}},
    {291,{115,255,255,255}},{292,{116,255,255,255}},{293,{117,255,255,255}},{294,{255,255,255,255}},
    {159,{160,17,18,255}},{160,{17,18,255,159}},
    {163,{18,255,255,159}},{281,{255,255,255,159}},
    {178,{42,43,255,255}},{282,{43,255,255,41}},{283,{255,255,255,41}},
    {182,{47,255,255,255}},{284,{255,255,255,46}},
    {269,{136,255,255,255}},{286,{153,255,255,135}},{290,{255,255,255,135}},
    {260,{142,143,255,255}},{287,{143,255,255,118}},{289,{255,255,255,118}},
    { 213, { 245, 255, 255, 255 } },
    { 245, { 255, 255, 255, 213 } },
    { 247, { 255, 255, 255, 255 } },
    { 214, { 216, 218, 219, 255 } },
    { 216, { 218, 219, 214, 255 } },
    { 218, { 219, 214, 255, 255 } },
    { 219, { 214, 255, 255, 255 } },
    { 215, { 220, 221, 222, 223 } },
    { 220, { 221, 222, 215, 255 } },
    { 221, { 222, 223, 223, 215 } }, /* GT SSJ2: right -> SSJ4, down -> base; retain up compatibility. */
    { 222, { 223, 215, 255, 255 } },
    { 223, { 215, 255, 255, 255 } },
    { 224, { 225, 226, 229, 230 } },
    { 225, { 226, 229, 230, 224 } },
    { 226, { 229, 230, 255, 224 } },
    { 229, { 230, 255, 255, 224 } },
    { 230, { 255, 255, 255, 224 } },
    { 234, { 235, 238, 239, 241 } },
    { 235, { 238, 239, 241, 234 } },
    { 238, { 239, 241, 255, 234 } },
    { 239, { 241, 255, 255, 234 } },
    { 241, { 255, 255, 255, 234 } },
    { 244, { 31, 32, 196, 29 } },
    { 51, { 52, 166, 149, 59 } },
    { 59, { 255, 255, 255, 51 } },
    { 149, { 59, 255, 255, 51 } },
    { 172, { 54, 255, 255, 110 } },



    { 110, { 53, 249, 172, 54 } },
    { 53, { 249, 172, 54, 110 } },
    { 249, { 172, 54, 255, 110 } },
    { 54, { 255, 255, 255, 110 } }
};


typedef struct {int id;unsigned char seq[4],kind[4],obj[4];} B8TransformBits;
static const B8TransformBits sRound2TransformBits[]={
 {312,{0,0,0,1},{2,0,0,1},{255,255,255,255}},{313,{0,0,0,1},{0,0,0,1},{255,255,255,255}},
 {314,{0,0,0,1},{0,2,2,1},{255,255,255,255}},{315,{0,0,0,1},{0,0,2,1},{255,255,255,255}},
 {309,{0,0,0,1},{0,2,2,1},{255,255,255,255}},
 {310,{0,0,0,1},{0,0,2,1},{255,255,255,255}},
 {311,{0,0,0,1},{0,0,0,1},{255,255,255,255}},
 {316,{0,0,0,1},{0,0,0,1},{255,255,255,255}},
 {161,{0,0,0,0},{2,2,2,2},{255,255,255,255}},
 {170,{0,0,0,0},{2,2,2,0},{255,255,255,255}},
 {302,{0,0,0,1},{2,2,2,1},{255,255,255,255}},
 {303,{0,0,0,1},{2,2,0,1},{255,255,255,255}},
 {304,{0,0,0,1},{2,0,0,1},{255,255,255,255}},
 {305,{0,0,0,1},{0,0,0,1},{255,255,255,255}},
 {306,{0,0,0,1},{2,2,0,1},{255,255,255,255}},
 {307,{0,0,0,1},{2,0,0,1},{255,255,255,255}},
 {308,{0,0,0,1},{0,0,0,1},{255,255,255,255}},
 {159,{0,0,0,0},{2,2,2,0},{255,255,255,255}},
 {160,{0,0,0,1},{2,2,0,1},{255,255,255,255}},
 {163,{0,0,0,1},{2,0,0,1},{255,255,255,255}},
 {281,{0,0,0,1},{0,0,0,1},{255,255,255,255}},
 {178,{0,0,0,0},{2,2,0,0},{255,255,255,255}},
 {282,{0,0,0,1},{2,0,0,1},{255,255,255,255}},
 {283,{0,0,0,1},{0,0,0,1},{255,255,255,255}},
 {182,{0,0,0,0},{2,0,0,0},{255,255,255,255}},
 {284,{0,0,0,1},{0,0,0,1},{255,255,255,255}},
 {269,{0,0,0,0},{2,0,0,0},{255,255,255,255}},
 {286,{0,0,0,1},{2,0,0,1},{255,255,255,255}},
 {290,{0,0,0,1},{0,0,0,1},{255,255,255,255}},
 {260,{0,0,0,0},{2,2,0,0},{255,255,255,255}},
 {287,{0,0,0,1},{2,0,0,1},{255,255,255,255}},
 {289,{0,0,0,1},{0,0,0,1},{255,255,255,255}},
 {213,{0,0,0,0},{2,0,0,0},{255,255,255,255}},
 {245,{0,0,0,1},{0,0,0,1},{255,255,255,255}},
 {224,{0,0,0,0},{2,2,2,2},{255,255,255,255}},
 {225,{0,0,0,1},{2,2,2,1},{255,255,255,255}},
 {226,{0,0,0,1},{2,2,0,1},{255,255,255,255}},
 {229,{0,0,0,1},{2,0,0,1},{255,255,255,255}},
 {230,{0,0,0,1},{0,0,0,1},{255,255,255,255}},
 {234,{0,0,0,0},{2,2,2,2},{255,255,255,255}},
 {235,{0,0,0,1},{2,2,2,1},{255,255,255,255}},
 {238,{0,0,0,1},{2,2,0,1},{255,255,255,255}},
 {239,{0,0,0,1},{2,0,0,1},{255,255,255,255}},
 {241,{0,0,0,1},{0,0,0,1},{255,255,255,255}},
 {214,{0,0,0,0},{2,2,2,1},{255,255,255,255}},
 {216,{0,0,1,0},{2,2,1,1},{255,255,255,255}},
 {218,{0,1,0,0},{2,1,1,1},{255,255,255,255}},
 {219,{1,0,0,0},{1,1,1,1},{255,255,255,255}},
 {215,{0,0,0,0},{2,2,2,2},{255,255,255,255}},
 {220,{0,0,1,0},{2,2,1,1},{255,255,255,255}},
 {221,{0,0,0,1},{2,2,2,1},{255,255,255,255}},
 {222,{0,1,0,0},{2,1,1,1},{255,255,255,255}},
 {223,{1,0,0,0},{1,1,1,1},{255,255,255,255}},
 {244,{0,0,0,1},{0,0,0,1},{255,255,255,255}},
 {51,{0,0,0,0},{2,2,2,2},{255,255,255,255}},
 {59,{0,0,0,1},{0,0,0,1},{255,255,255,255}},
 {149,{0,0,0,1},{2,1,1,1},{255,255,255,255}},
 {172,{0,0,0,1},{2,1,1,1},{255,255,255,255}},
 {110,{0,0,0,0},{2,2,2,2},{255,255,255,255}},
 {53,{0,0,0,1},{2,2,2,1},{255,255,255,255}},
 {249,{0,0,0,1},{2,2,0,1},{255,255,255,255}},
 {54,{0,0,0,1},{0,0,0,1},{255,255,255,255}},


};
int Port_Beta8PatchFormParam(int chara, void *param) {
    unsigned char *p = (unsigned char *)param;
    int i, j;

    if (param == ((void*)0)) {
        return 0;
    }
    if(chara==146)for(j=0;j<4;j++)if(p[0x98+j]==147&&p[0x9c+j]<1)p[0x9c+j]=1;
    for (i = 0; i < ((int)(sizeof(sFormParams) / sizeof(sFormParams[0]))); i++) {
        if (sFormParams[i].id != chara) {
            continue;
        }
        for (j = 0; j < 4; j++) {
            int t = sFormParams[i].target[j];

            p[0x98 + j] = (unsigned char)t;

            if(!(chara==161||chara==170||chara==163||chara==178||chara==182||chara>=260))
            p[0x9C + j] = (unsigned char)((t ==245 || t ==147 || t == 59 || t == 54 || t == 223 || t == 230 || t == 241 || t == 244) ? 1 : 0);
            { int k;for(k=0;k<(int)(sizeof(sRound2TransformBits)/sizeof(sRound2TransformBits[0]));k++)if(sRound2TransformBits[k].id==chara){
                p[0xA0+j]=sRound2TransformBits[k].seq[j];p[0xA4+j]=sRound2TransformBits[k].kind[j];p[0xA8+j]=sRound2TransformBits[k].obj[j];break;
            }}
        }
        if(chara==224||chara==234){p[0]=1;p[3]=5;p[0xAD]=0;}else p[3]=0;
        p[0xAC] = (unsigned char)((chara==59||chara==54||chara==230||chara==241||chara==244||chara==245||chara==247)?255:0);
        if((chara>=291&&chara<=299)||chara==95||chara==97){
            p[0xAC]=chara==294?255:0;
            for(j=0;j<4;j++){int t=sFormParams[i].target[j];p[0x9c+j]=(t!=255&&j!=3)?1:0;p[0xa0+j]=j==3?1:0;p[0xa4+j]=j==3?1:2;p[0xa8+j]=255;}
        }


        {int form=0;switch(chara){case 224:case 234:form=1;break;case 225:case 235:form=2;break;
         case 226:case 238:form=4;break;case 229:case 237:case 239:case 230:case 241:case 244:form=8;break;}
         if(form)p[0]=(p[0]&0xf0)|form;}
        return 1;
    }
    return 0;
}

int Port_Beta8FormTarget(int source, int target) {
    if((source==73||source==314||source==315)&&target==243)return 329;
    if(source==39||source==40||source==312||source==313){if(target==74)return 312;if(target==193)return 313;}
    if(source==73||source==176||source==199||source==314||source==315){if(target==165)return 314;if(target==232)return 315;}
    int i;
    if(source==29||source==309||source==310||source==318||source==244){if(target==31)return 309;if(target==32)return 310;}
    if(source==161||(source>=302&&source<=305)){
        if(target==3)return 161;if(target==4)return 302;if(target==5)return 303;if(target==6)return 304;if(target==200)return 305;
    }
    if(source==170||(source>=306&&source<=308)){
        if(target==34)return 170;if(target==35)return 306;if(target==36)return 307;if(target==237)return 308;
    }

    for (i = 0; i < ((int)(sizeof(sFormTargets) / sizeof(sFormTargets[0]))); i++) {
        if (sFormTargets[i].source == source && sFormTargets[i].target == target) {
            return sFormTargets[i].mapped;
        }
    }
    return target;
}



int Port_Beta8FormSlotTarget(int source, int slot, int target) {
    if (target == 0xFF) {
        if (source == 149 && slot == 0) {
            return 59;
        }
        if (source == 172 && slot == 0) {
            return 54;
        }
    }
    return Port_Beta8FormTarget(source, target);
}



int Port_Beta8FusionResult(int source, int scost, int partner, int pcost, int result) {
    if (((source==3 && partner==23)||(source==23 && partner==3)) && result==51) return 247;
    (void)scost;
    (void)pcost;
    if (((source == 52 && partner == 53) || (source == 53 && partner == 52))) {

        if (result == 54) {
            return 225;
        }
        if (result == 59) {
            return 235;
        }
    }
    if (result == 51) {
        if ((source == 3 && partner == 21) || (source == 21 && partner == 3)) {
            return 214;
        }
    }
    return result;
}


int Port_Beta8AppendSelectForms(int chara,int *forms,int count,int capacity){
 int n=count;B8ExploradorFormsRule(chara,forms,&n,capacity);return n;
}
extern void Port_TextPatch(void *section,int line,const char *name);

const char *Port_Beta8DragonName(int chara){
 switch(chara){
 case 146:return "Syn Shenron (1-star)";
 case 147:return "Omega Shenron (1-star)";
 case 261:return "Haze Shenron (2-star)";
 case 76:return "Eis Shenron (3-star)";
 case 145:return "Neo Shenron (4-star)";
 case 275:return "Rage Shenron (5-star)";
 case 213:return "Oceanus Shenron (6-star)";
 case 245:return "Oceanus Shenron (6-star) Dragon";
 case 276:return "Naturon Shenron (7-star)";
 default:return ((void*)0);
 }
}
void Port_Beta8PatchDragonNames(void*section){
 static const int ids[]={146,147,261,76,145,275,213,245,276};unsigned i;if(!section)return;
 for(i=0;i<sizeof(ids)/sizeof(ids[0]);i++)Port_TextPatch(section,ids[i],Port_Beta8DragonName(ids[i]));
}
void Port_Beta8PatchPowerText(void *section){
 unsigned i;if(!section)return;for(i=0;i<sizeof(b8PowerTextCandidate)/sizeof(b8PowerTextCandidate[0]);i++)
 Port_TextPatch(section,b8PowerTextCandidate[i].chara,b8PowerTextCandidate[i].text);
}
typedef struct {int id;int row[4];} B8MemberStats;
static const B8MemberStats sRound2Stats[]={
 {269,{150000,80000,100000,5}},{286,{150000,80000,100000,6}},{290,{150000,80000,100000,6}},
 {326,{60000,100000,100000,5}},{327,{60000,100000,100000,5}},{323,{60000,100000,100000,5}},{324,{60000,100000,100000,5}},
 {261,{400000,100000,100000,6}},
 {275,{400000,100000,100000,6}},
 {276,{400000,100000,100000,6}},
 {213,{225000,100000,100000,6}},
 {245,{450000,100000,100000,6}},
 {224,{250000,100000,100000,6}},
 {225,{450000,100000,100000,7}},
 {226,{450000,100000,100000,7}},
 {229,{450000,100000,100000,7}},
 {230,{450000,100000,100000,8}},
 {234,{350000,100000,100000,6}},
 {235,{450000,100000,100000,7}},
 {238,{450000,100000,100000,7}},
 {239,{450000,100000,100000,7}},
 {241,{450000,100000,100000,8}},
 {214,{350000,100000,100000,6}},
 {215,{350000,100000,100000,6}},
 {216,{450000,100000,100000,7}},
 {218,{450000,100000,100000,7}},
 {219,{450000,100000,100000,6}},
 {220,{450000,100000,100000,7}},
 {221,{450000,100000,100000,7}},
 {222,{450000,100000,100000,6}},
 {223,{450000,100000,100000,6}},
 {244,{80000,60000,100000,6}},
};
int Port_Beta8UsesMemberStats(int chara){unsigned i;for(i=0;i<sizeof(sRound2Stats)/sizeof(sRound2Stats[0]);i++)if(sRound2Stats[i].id==chara)return 1;return 0;}
void Port_Beta8ApplyMemberStats(void *rows,int count){
 unsigned i;if(!rows||count<0||count>4096)return;
 for(i=0;i<sizeof(sRound2Stats)/sizeof(sRound2Stats[0]);i++)if(sRound2Stats[i].id<count)
 memcpy((unsigned char*)rows+sRound2Stats[i].id*16,sRound2Stats[i].row,16);
}
int Port_Beta8EffectTier(int chara){
 if(chara==164||chara==60||chara==229||chara==239||chara==230||chara==241||chara==244)return 2;
 switch(chara){case 225:case 226:case 235:case 238:return 1;default:return 0;}
}
float Port_Beta8AuraMultiplier(int chara){int tier=Port_Beta8EffectTier(chara);return chara==60||chara==164||chara==230||chara==241||chara==244?0xc00000p-23f:tier==2?0xacccccp-23f:tier==1?0x999999p-23f:0x800000p-23f;}

static int sSsj4Logical[12];
static unsigned sSsj4TraceCount;
int Port_Beta8Ssj4Object(int obj){return obj>=0&&obj<12?sSsj4Logical[obj]:0;}
void Port_Beta8Ssj4Load(int obj,int chara,void*param){
 unsigned char*p=(unsigned char*)param;int before;FILE*f;
 if(obj<0||obj>=12)return;sSsj4Logical[obj]=(chara==230||chara==241||chara==244)?chara:0;
 if(!sSsj4Logical[obj]||!p)return;before=p[0]|(p[1]<<8);p[0]=(p[0]&0xf0)|8;
 if(sSsj4TraceCount++<128){f=fopen("bt3_ssj4_lightning.log","a");if(f){fprintf(f,"ssj4-bind object=%d logical=%d flags_before=%04x flags_after=%04x\n",obj,chara,before,p[0]|(p[1]<<8));fclose(f);}}
}
void Port_Beta8Ssj4TraceAura(int obj,int flags){
 static int last[12],logical[12];int c=Port_Beta8Ssj4Object(obj);FILE*f;
 if(!c||sSsj4TraceCount>=128)return;if(last[obj]==flags&&logical[obj]==c)return;last[obj]=flags;logical[obj]=c;sSsj4TraceCount++;
 f=fopen("bt3_ssj4_lightning.log","a");if(f){fprintf(f,"ssj4-aura object=%d logical=%d actual_flags=%04x enable_requested=%d\n",obj,c,flags,(flags&12)!=0);fclose(f);}
}
static struct {int obj,chara;float amount;} sRound3Charge[12];
void Port_Beta8ChargeReset(void){memset(sRound3Charge,0,sizeof(sRound3Charge));memset(sSsj4Logical,0,sizeof(sSsj4Logical));}
float Port_Beta8ChargeUpdate(int player,int obj,int chara,int charging){
 extern int Port_NetActive(void),BattleReplay_IsActive(void);float *v;
 if(player<0||player>=12)return 0;
 if(Port_NetActive()||BattleReplay_IsActive()||(!Port_Beta8EffectTier(chara)&&chara!=224&&chara!=234)){sRound3Charge[player].amount=0;return 0;}
 if(sRound3Charge[player].obj!=obj||sRound3Charge[player].chara!=chara)sRound3Charge[player].amount=0;
 sRound3Charge[player].obj=obj;sRound3Charge[player].chara=chara;v=&sRound3Charge[player].amount;
 *v+=charging?0xf5c28fp-27f:(-0xb851ebp-26f);if(*v<0)*v=0;if(*v>1)*v=1;return *v;
}
float Port_Beta8ChargeScale(int obj){int i;for(i=0;i<12;i++)if(sRound3Charge[i].obj==obj&&sRound3Charge[i].amount>0){
 int c=sRound3Charge[i].chara;float add=Port_Beta8EffectTier(c)==2?0xe66666p-24f:Port_Beta8EffectTier(c)==1?0xb33333p-24f:0x800000p-24f;
 return 1+sRound3Charge[i].amount*add;}return 1;}



static unsigned sB8TraceEpoch,sB8TraceBinds;
static const char*b8_trace_path(void){static const char*path=(const char*)-1;const char*p=__atomic_load_n(&path,2);if(p==(const char*)-1){p=getenv("BT3_ROUND3_TRACE");__atomic_store_n(&path,p,3);}return p&&p[0]?p:((void*)0);}
static unsigned b8_trace_hash(const unsigned char*p,unsigned n){unsigned h=2166136261u,i;for(i=0;i<n;i++)h=(h^p[i])*16777619u;return h;}
void Port_Beta8TraceBind(int fileId,const void*buffer,int size,const void*eyes){
 const char*path=b8_trace_path();const unsigned*w=(const unsigned*)buffer;unsigned a,b,c,h12=0,h13=0,e;FILE*f;
 if(!path||!buffer||size<64||sB8TraceBinds>=64)return;
 a=w[12]&~3u;b=w[13]&~3u;c=w[14]&~3u;
 if(a<=b&&b<=c&&c<=(unsigned)size){h12=b8_trace_hash((const unsigned char*)buffer+a,b-a);h13=b8_trace_hash((const unsigned char*)buffer+b,c-b);}
 e=__atomic_add_fetch(&sB8TraceEpoch,1,3);sB8TraceBinds++;
 f=fopen(path,"ab");if(!f)return;
 fprintf(f,"bind epoch=%u file=%d bytes=%d entry12=%u:%u hash=%08x entry13=%u:%u hash=%08x eyes_current=%d\n",e,fileId,size,a,b,h12,b,c,h13,eyes==(const unsigned char*)buffer+b);fclose(f);
}
unsigned Port_Beta8TraceEpoch(void){return b8_trace_path()?__atomic_load_n(&sB8TraceEpoch,2):0;}
void Port_Beta8TraceTexture(unsigned epoch,unsigned long long tex0,unsigned gen,const void*pixels,unsigned bytes,int hit){
 static unsigned lastEpoch,count,total;static unsigned long long keys[64];const char*path=b8_trace_path();unsigned long long key=tex0^((unsigned long long)gen<<27)^((unsigned long long)hit<<63);unsigned i,h=0;FILE*f;
 if(!path||!epoch||total>=512)return;if(lastEpoch!=epoch){lastEpoch=epoch;count=0;}
 for(i=0;i<count;i++)if(keys[i]==key)return;if(count>=64)return;keys[count++]=key;total++;
 if(pixels&&bytes<=4*1024*1024)h=b8_trace_hash((const unsigned char*)pixels,bytes);
 f=fopen(path,"ab");if(!f)return;fprintf(f,"texture epoch=%u tex0=%016llx generation=%08x cache_hit=%d decoded_bytes=%u rgba_hash=%08x\n",epoch,tex0,gen,hit,bytes,h);fclose(f);
}

int Port_Beta8CostumeFormTarget(int source,int costume,int target){
 if(source==285&&target==109)return 255;
 if(source==323&&target==188)return 326;if(source==324&&target==180)return 327;
 if(source==326&&target==77)return 323;if(source==327&&target==173)return 324;
 if(source==190&&target==228)return 328;
 if(source==328&&target==71)return 190;
 if((source==29||source==309||source==310||source==318||source==244)&&target==196)return 318;
 if((source==29||source==309||source==310||source==318)&&target==122)return 244;
 if(source==29&&target==33)return 311;
 if(source==319&&target==130)return 266;
 if(source==244&&target==29)return 29;
 if(source==12&&costume==3&&target==31)return 316;
 if(source==114&&target==145)return 274;if(source==255&&target==100)return 272;
 if((source==159||source==160)&&target==17)return 163;
 if((source==159||source==160)&&target==18)return 281;
 if(source==284&&target==46)return 13;
 return Port_Beta8FormTarget(source,target);
}
int Port_Beta8FormSlotTargetForCostume(int source,int costume,int slot,int target){
 if(slot==4){int extra=Port_Beta8ExtraFormField(source,costume,slot,0);if(extra>=0)target=extra;}
 if(target==255)return Port_Beta8FormSlotTarget(source,slot,target);
 return Port_Beta8CostumeFormTarget(source,costume,target);
}
int Port_Beta8TransformCostume(int source,int costume,int target){
 if(source==328&&target==190)return 0;

 if(source==112&&target==113&&!Port_Beta8CostumeSelectable(113,costume))return 0;
 if(source==121&&target==196)return 0;
 if(source==316&&target==12)return 3;
 if((source==29||source==309||source==310||source==318)&&target==244)return 0;
 if(source==11&&target==180&&costume==3)return 0;
 if(target==202&&costume==3)return 2;
 if(source==202&&target==34&&costume==2)return 3;
 if((source==39||source==40||source==312||source==313)&&(target==39||target==40||target==312||target==313))return costume;
 if((source==73||source==314||source==315||source==199)&&(target==73||target==314||target==315||target==199))return costume;
 if(source==29&&target==244)return 0;
 if((source==309||source==310||source==244||source==311||source==318)&&target==29)return 4;
 if(source>=295||target>=295)return 0;
 if(source>=291&&source<=294)return 0;
 if(source==114&&target==114)return 1;
 if(source==284&&target==13)return 4;
 return costume;
}
int Port_Beta8HasFormPolicy(int source,int costume){
 if(source==329||source==176)return 1;
 if(source==285)return 1;
 int i;if((source==159||source==160||source==13)&&costume==4)return 1;
 if(source==12||(source==20&&costume==2)||source==30||source==98||source==99||source==165||source==232||source==22||source==39||source==40||source==74||source==81||source==112||source==259||source==323||source==324||source==325||source==320||source==321||source==322||source==179||source==181||source==193||source==194||source==264||source==271||source==110||source==29||source==73||source==10||source==233||source==146||source==114||source==255)return 1;
 for(i=0;i<((int)(sizeof(sFormParams) / sizeof(sFormParams[0])));i++)if(sFormParams[i].id==source)return 1;return 0;
}



static int b8_reviewed_cost_tier(int c){
 switch(c){
 case 0:case 1:case 3:case 7:case 11:case 12:case 13:case 14:case 17:case 20:case 29:case 31:case 34:case 39:case 41:case 44:case 46:case 48:case 51:case 73:case 74:case 110:case 122:case 159:case 161:case 170:case 178:case 214:case 215:case 224:case 234:return 0;
 case 2:case 4:case 8:case 15:case 18:case 32:case 35:case 40:case 42:case 45:case 47:case 49:case 52:case 53:case 160:case 165:case 193:case 216:case 220:case 225:case 235:case 240:case 282:case 302:case 306:case 309:case 314:case 316:return 1;
 case 5:case 9:case 16:case 19:case 33:case 36:case 43:case 166:case 218:case 221:case 226:case 238:case 281:case 303:case 307:case 312:return 2;
 case 6:case 21:case 50:case 149:case 172:case 219:case 222:case 229:case 237:case 239:case 283:case 304:case 308:case 310:case 313:case 315:return 3;
 case 10:case 54:case 59:case 169:case 199:case 200:case 202:case 223:case 230:case 233:case 241:case 244:case 250:case 305:case 318:return 4;
 default:return -1;
 }
}
static void b8_reduce_reviewed_form_costs(int source,int costume,unsigned char*p){
 int j,from=b8_reviewed_cost_tier(source);if(from<0)return;
 for(j=0;j<4;j++){
  int to,target;if(p[0x98+j]==255||p[0x9c+j]==255)continue;
  target=Port_Beta8CostumeFormTarget(source,costume,p[0x98+j]);
  to=b8_reviewed_cost_tier(target);if(to<0)continue;
  p[0x9c+j]=(unsigned char)(to>=3&&to>from);
 }
}

void Port_Beta8PatchCostumeFormParam(int source,int costume,void *param){
 unsigned char*p=(unsigned char*)param;int j;if(!p)return;Port_Beta8PatchFormParam(source,param);
 if(source==285||source==255){
  for(j=0;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;p[0xa8+j]=255;}
  p[0xac]=255;
  if(source==285){p[0x98]=109;p[0xa4]=8;p[0xac]=0;}
 }
 if(source==323||source==324||source==190||source==326||source==327||source==328){
  int back=source==326||source==327||source==328;
  for(j=0;j<4;j++){p[0x9c+j]=p[0x98+j]!=255&&!back;p[0xa0+j]=back?1:0;p[0xa4+j]=p[0x98+j]==255?0:back?1:3;p[0xa8+j]=255;}
  p[0xac]=back?255:0;
 }
 if(source==29&&costume!=4){int have=0;for(j=0;j<4;j++)if(p[0x98+j]==33)have=1;if(!have)for(j=0;j<4;j++)if(p[0x98+j]==255){p[0x98+j]=33;p[0x9c+j]=1;p[0xa0+j]=0;p[0xa4+j]=2;p[0xa8+j]=255;break;}}
 if(source==29&&costume==4){
  const unsigned char targets[4]={33,32,196,122};
  for(j=0;j<4;j++){p[0x98+j]=targets[j];p[0x9c+j]=targets[j]!=255;p[0xa0+j]=0;p[0xa4+j]=targets[j]!=255?2:0;p[0xa8+j]=255;}p[0xac]=4;
 }
 if(source==12){
  for(j=0;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;p[0xa8+j]=255;}
  p[0xac]=255;
  if(costume==3){p[0x9b]=31;p[0x9f]=1;p[0xa7]=2;p[0xac]=3;}
 }
 if(source==316){p[0xac]=255;for(j=0;j<4;j++)p[0x9c+j]=0;}
 if(source==20&&costume==2){
  for(j=0;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;p[0xa8+j]=255;}
  p[0x98]=232;p[0x9c]=1;p[0xa4]=2;p[0xac]=0;
 }
 if(source==309||source==310||source==311||source==159||source==160||source==163||source==281)
  for(j=0;j<4;j++)p[0x9c+j]=(p[0x98+j]!=255&&j!=3)?1:0;
 if(source==318){p[0xac]=3;for(j=0;j<4;j++){p[0x9c+j]=p[0x98+j]!=255;p[0xa4+j]=2;p[0xa0+j]=0;}}
 if(source==317||source==319){p[0xac]=0;p[0x9c]=1;p[0xa4]=2;p[0xa0]=0;}
 if(source==139||source==266){p[0xac]=255;for(j=0;j<4;j++)p[0x9c+j]=0;}
 if(source==309||source==310||source==244){for(j=0;j<4;j++){p[0x9c+j]=p[0x98+j]!=255&&p[0x98+j]!=29;p[0xa4+j]=p[0x98+j]==29?1:p[0x98+j]==196?4:2;p[0xa0+j]=p[0x98+j]==29?1:0;}}
 if(source==29&&costume==4){p[0xa6]=4;p[0xa2]=2;}
 if(source==309)p[0xac]=1;if(source==310)p[0xac]=2;if(source==244)p[0xac]=255;if(source==311)p[0xac]=255;

 if(source==39||source==40||source==74||source==193||source==73){
  const unsigned char sword0[]={40,74,193,255},sword1[]={74,193,255,39},gt0[]={193,255,255,255},gt1[]={255,255,255,74},bardock[]={176,232,199,165};
  const unsigned char*t=source==39?sword0:source==40?sword1:source==74?gt0:source==193?gt1:bardock;
  for(j=0;j<4;j++){p[0x98+j]=t[j];p[0x9c+j]=(t[j]!=255&&!(j==3&&source!=73))?1:0;p[0xa0+j]=(j==3&&source!=73)?1:0;p[0xa4+j]=(j==3&&source!=73)?1:2;p[0xa8+j]=255;}
  p[0xac]=source==73?3:source==193?255:0;
  if(source==73){p[0xa0]=2;p[0xa4]=3;}
 }
 if(source>=312&&source<=315){for(j=0;j<4;j++)p[0x9c+j]=(p[0x98+j]!=255&&j!=3)?1:0;p[0xac]=source==314?1:source==315?2:source==313?255:0;}
 if(source==259||source==325||source==320||source==321||source==322||source==179||source==181||source==194||source==264||source==271||(source==110&&costume==2)){
  for(j=0;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;p[0xa8+j]=255;}p[0xac]=255;
 }
 if((source==22&&p[0x9b]==155)||(source==112&&p[0x9b]==61)||(source==81&&p[0x9b]==73)){p[0x9b]=255;p[0x9f]=0;}

 if(source==165||source==232){
  for(j=0;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=j==3;p[0xa4+j]=j==3?1:0;p[0xa8+j]=255;}
  p[0x9b]=source==165?20:(costume==2?20:1);p[0xac]=255;
 }
 if(source==98||source==99)for(j=0;j<4;j++)if(p[0x98+j]==78){p[0x98+j]=255;p[0x9c+j]=0;}
 if(source==30)for(j=0;j<4;j++)if(p[0x98+j]==31)p[0x98+j]=29;
 if(source==13&&costume==4){
  for(j=0;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=j==3;p[0xa4+j]=j==3?1:2;p[0xa8+j]=255;}
  if(source==13){p[0x98]=47;p[0xac]=0;}
 }
 {extern int Port_Setting(const char*,int),Port_NetActive(void),BattleReplay_IsActive(void),Port_ScenarioActive(void);if((Port_Setting("easter_eggs",0)||Port_ScenarioActive())&&!Port_NetActive()&&!BattleReplay_IsActive()){
  int targets[2],n=0,k;if(source==114){targets[n++]=114;targets[n++]=145;}if(source==255){targets[n++]=140;targets[n++]=100;}
  for(k=0;k<n;k++){int have=0;for(j=0;j<4;j++)if(p[0x98+j]==targets[k])have=1;if(have)continue;for(j=0;j<4;j++)if(p[0x98+j]==255){p[0x98+j]=targets[k];p[0x9c+j]=1;p[0xa0+j]=0;p[0xa4+j]=2;p[0xa8+j]=255;p[0xac]=0;break;}}
 }}
 {extern int Port_StoryFormSlot(int);int t=Port_StoryFormSlot(source);
  if(t>0&&t<255){int have=0;for(j=0;j<4;j++)if(p[0x98+j]==t)have=1;
   if(!have)for(j=0;j<4;j++)if(p[0x98+j]==255){int ape=t==12||t==30||t==78||t==81||t==180;p[0x98+j]=t;p[0x9c+j]=1;p[0xa0+j]=0;p[0xa4+j]=ape?3:2;p[0xa8+j]=255;break;}}}

 if(source==10){int slot=-1;for(j=0;j<4;j++)if(p[0x98+j]==233)slot=j;
  if(slot<0)for(j=0;j<4;j++)if(p[0x98+j]==255){slot=j;p[0x98+j]=233;p[0x9c+j]=1;p[0xa0+j]=0;p[0xa4+j]=2;p[0xa8+j]=255;break;}
  if(slot>=0)p[0xac]=(unsigned char)slot;
 }
 B8BardockPatch(source,p);
 b8_reduce_reviewed_form_costs(source,costume,p);
}



static int b8_outfit_param(int logical,int outfit,unsigned char *out){
 int c=logical,k=outfit,i;const B8Alias*a;
 b8_profile_route(&c,&k);a=b8_alias(c);if(a){c=a->chara;k=a->id==186?k:a->costume;}
 k=b8_costume_alias(c,k);load_map();load_params();



 if(logical==213||logical==245){
  c=logical==213?134:145;
  for(i=0;i<sCount;i++)if((int)sRows[i].chara==c&&!sRows[i].damaged&&(int)sRows[i].param<sParamCount){
   extern void Port_PatchSkillText(int,int,void*,void*);
   memcpy(out,sParams+sRows[i].param*256,256);Port_PatchSkillText(logical,outfit,out,((void*)0));return 1;
  }
 }
 for(i=0;i<sCount;i++)if((int)sRows[i].chara==c&&(int)sRows[i].costume==k&&!sRows[i].damaged&&(int)sRows[i].param<sParamCount){
  extern void Port_PatchSkillText(int,int,void*,void*);
  memcpy(out,sParams+sRows[i].param*256,256);Port_PatchSkillText(logical,outfit,out,((void*)0));return 1;
 }
 return 0;
}
int Port_Beta8FormAllowed(int base,int costume,int target){
 int ids[80],outfits[80],head=0,n=1,j,k;unsigned char p[256];
 if(target==base)return 1;
 if(base==12&&target==316&&costume!=3)return 0;
 if(base==20&&target==232&&costume!=2)return 0;
 if(base==20&&target==165&&costume>=2)return 0;
 ids[0]=base;outfits[0]=costume;
 while(head<n){int c=ids[head],outfit=outfits[head++];if(!b8_outfit_param(c,outfit,p))continue;
  for(j=0;j<5;j++){
   int raw=j<4?p[0x98+j]:Port_Beta8ExtraFormField(c,outfit,j,0);
   int cost=j<4?p[0x9c+j]:Port_Beta8ExtraFormField(c,outfit,j,1),t,co;
   if(raw<0||raw==255||cost==255)continue;
   t=Port_Beta8CostumeFormTarget(c,outfit,raw);if(t==target)return 1;
   if(t<0||t>=330)continue;co=Port_Beta8TransformCostume(c,outfit,t);
   for(k=0;k<n;k++)if(ids[k]==t&&outfits[k]==co)break;
   if(k==n&&n<80){ids[n]=t;outfits[n++]=co;}
  }
 }
 return 0;
}
int Port_Beta8SelectFormOwner(int id){if(id==329)return 73;if(id==255)return 285;if(id==285)return -1;if(id==326)return 323;if(id==327)return 324;if(id==328)return 190;if(id==318)return 29;if(id==139)return 317;if(id==266)return 319;if(id==311)return 29;if(id==316)return 12;if(id==312||id==313)return 39;if(id==314||id==315)return 73;if(id>=309&&id<=310)return 29;if(id>=302&&id<=305)return 161;if(id>=306&&id<=308)return 170;if(id==295)return 91;if(id>=296&&id<=299)return 97;static const int rows[][2]={{245,213},{292,291},{293,291},{294,291},{180,11},{191,66},{168,152},{173,118},{231,0},{188,77},{174,75},{176,73},{175,80},{228,71},{211,82},{196,121},{165,20},{232,1},{248,131},{217,131},{171,58},{200,3},{237,34},{202,34},{250,17},{166,51},{249,110},{172,110},{169,7},{233,7},{240,122},{236,122},{246,72},{243,81},{193,74},{227,64},{201,144},{54,110},{59,51},{160,159},{163,159},{182,13},{199,73},{244,29},{281,159},{282,178},{283,178},{284,13},{286,269},{287,260},{289,260},{290,269},{216,214},{218,214},{219,214},{220,215},{221,215},{222,215},{223,215},{225,224},{226,224},{229,224},{230,224},{235,234},{238,234},{239,234},{241,234}};int i;for(i=0;i<(int)(sizeof(rows)/sizeof(rows[0]));i++)if(rows[i][0]==id)return rows[i][1];return -1;}


int *Port_Beta8MultiverseGaugeRows(int *rows,int count){
 static int extended[330*4];static const int donors[]={113,114,115,116,96,126,127,128,96,109,60,4,5,6,200,35,36,237,31,32,12,74,193,165,232,31,196,196,196,111,62,101,77,173,173,180,188,228,243};int i;
 if(!rows||count<291)return rows;
 memcpy(extended,rows,291*16);
 for(i=0;i<39;i++)memcpy(extended+(291+i)*4,rows+donors[i]*4,16);
 Port_Beta8ApplyMemberStats(extended,330);
 {const int yaj[]={30000,100000,100000,3};memcpy(extended+301*4,yaj,16);}
 return extended;
}

int Port_Beta8CostumeSelectable(int c,int slot){return B8CostumeSelectable(c,slot);}
int Port_Beta8NextCostume(int c,int current,int delta,int count){return B8NextOwnedCostume(c,current,delta,count);}


int Port_Beta8ExtraFormField(int source,int costume,int slot,int field){
 int bardock=B8BardockExtraField(source,slot,field);if(bardock>=0)return bardock;
 static const int values[]={31,0,0,2,255};
 return source==29&&costume==4&&slot==4&&field>=0&&field<5?values[field]:-1;
}

# 1 "/tmp/bt3-af-1213-gt/port/src/plat_beta8.c"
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
# 1 "/tmp/bt3-af-1213-gt/port/src/plat_beta8.c" 2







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
# 9 "/tmp/bt3-af-1213-gt/port/src/plat_beta8.c" 2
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
# 10 "/tmp/bt3-af-1213-gt/port/src/plat_beta8.c" 2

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
# 12 "/tmp/bt3-af-1213-gt/port/src/plat_beta8.c" 2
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
# 13 "/tmp/bt3-af-1213-gt/port/src/plat_beta8.c" 2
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
# 14 "/tmp/bt3-af-1213-gt/port/src/plat_beta8.c" 2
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
# 15 "/tmp/bt3-af-1213-gt/port/src/plat_beta8.c" 2
# 1 "port/include/mod_costume_ownership.h" 1


static int B8CostumeSelectable(int c,int slot){unsigned mask=0;if(slot<0||slot>7)return 0;switch(c){
case 228:mask=4u;break;
case 180:mask=8u;break;
case 188:mask=4u;break;
case 173:mask=8u;break;
case 3:case 4:case 5:case 6:mask=8u;break;
case 17:mask=0u;break;
case 18:mask=0u;break;
case 34:case 35:case 36:case 237:mask=6u;break;
case 12:mask=0u;break;
case 31:mask=12u;break;
case 32:mask=4u;break;
case 39:case 40:case 312:case 313:mask=8u;break;
case 74:case 193:mask=254u;break;
case 314:case 315:mask=0u;break;
case 41:mask=8u;break;
case 42:mask=8u;break;
case 43:mask=8u;break;
case 44:mask=0u;break;
case 45:mask=0u;break;
case 46:mask=0u;break;
case 47:mask=0u;break;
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
case 77:mask=0u;break;
case 79:mask=4u;break;
case 80:mask=0u;break;
case 81:mask=8u;break;
case 82:mask=4u;break;
case 84:mask=4u;break;
case 85:mask=4u;break;
case 87:mask=8u;break;
case 88:mask=4u;break;
case 90:mask=12u;break;
case 96:mask=6u;break;
case 126:case 127:mask=4u;break;
case 128:mask=0u;break;
case 98:mask=4u;break;
case 99:mask=4u;break;
case 100:mask=4u;break;
case 103:mask=12u;break;
case 109:mask=14u;break;
case 110:mask=8u;break;
case 111:mask=14u;break;
case 113:mask=8u;break;
case 114:mask=8u;break;
case 115:mask=8u;break;
case 116:mask=8u;break;
case 118:mask=8u;break;
case 121:mask=0u;break;
case 122:mask=4u;break;
case 123:mask=4u;break;
case 124:mask=12u;break;
case 129:mask=4u;break;
case 130:mask=12u;break;
case 131:mask=0u;break;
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
static int B8CostumeDisplayNumber(int c,int slot){int n=0,k;switch(c){case 3:case 4:case 5:case 6:case 39:case 40:case 34:case 35:case 36:case 237:for(k=0;k<=slot;k++)if(B8CostumeSelectable(c,k))n++;return n>0?n:1;default:return slot+1;}}
static int B8NextOwnedCostume(int c,int current,int delta,int count){int k,next=current;if(count<1||count>8)return 0;for(k=0;k<count;k++){next=(next+(delta<0?-1:1)+count)%count;if(B8CostumeSelectable(c,next))return next;}return current;}
# 16 "/tmp/bt3-af-1213-gt/port/src/plat_beta8.c" 2
# 1 "port/include/mod_bardock_forms.h" 1






static int B8BardockFamily(int id){return id==73||id==314||id==315||id==199||id==329;}
static int B8BardockPatchCostume(int id,int costume,unsigned char *p){
 int j;
 if(!B8BardockFamily(id))return 0;
 for(j=0;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;p[0xa8+j]=255;}
 p[0xac]=255;
 if(id==73){
  if(costume==0||costume==1)return 1;
  if(costume==2){p[0x98]=165;p[0x9c]=1;p[0xa4]=2;p[0xac]=0;return 1;}
  if(costume==3){p[0x98]=165;p[0x9c]=1;p[0xa4]=2;p[0x99]=232;p[0x9d]=1;p[0xa5]=2;p[0xac]=0;return 1;}

  p[0x98]=165;p[0x9c]=1;p[0xa4]=2;
  p[0x99]=232;p[0x9d]=1;p[0xa5]=2;
  p[0x9a]=199;p[0x9e]=1;p[0xa6]=2;
  p[0x9b]=243;p[0x9f]=1;p[0xa7]=2;
  p[0xac]=0;
  return 1;
 }
 if(id==314){
  if(costume>=3){p[0x98]=232;p[0x9c]=1;p[0xa4]=2;p[0xac]=0;}
  if(costume==4){p[0x99]=199;p[0x9d]=1;p[0xa5]=2;p[0x9a]=243;p[0x9e]=1;p[0xa6]=2;}
  p[0x9b]=73;p[0xa3]=1;p[0xa7]=1;
  return 1;
 }
 if(id==315){
  if(costume==4){p[0x98]=199;p[0x9c]=1;p[0xa4]=2;p[0x99]=243;p[0x9d]=1;p[0xa5]=2;p[0xac]=0;}
  p[0x9b]=73;p[0xa3]=1;p[0xa7]=1;
  return 1;
 }
 p[0x9b]=73;p[0xa3]=1;p[0xa7]=1;
 return 1;
}
static int B8BardockPatch(int id,unsigned char *p){return B8BardockPatchCostume(id,4,p);}
static int B8BardockExtraField(int id,int slot,int field){
 (void)id;(void)slot;(void)field;
 return -1;
}
# 17 "/tmp/bt3-af-1213-gt/port/src/plat_beta8.c" 2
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
# 18 "/tmp/bt3-af-1213-gt/port/src/plat_beta8.c" 2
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
# 19 "/tmp/bt3-af-1213-gt/port/src/plat_beta8.c" 2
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
# 20 "/tmp/bt3-af-1213-gt/port/src/plat_beta8.c" 2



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
    {620,34,1},{621,35,1},{622,36,1},{623,237,1},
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
 if(*chara==1&&*costume==4){*costume=0;return;}
 if(*chara==202&&*costume==2){*costume=3;return;}
 if(*chara==312&&*costume==1){*chara=193;*costume=1;return;}
 if(*chara==314&&*costume==4){*chara=165;*costume=4;return;}
 if(*costume!=4)return;
 if(*chara==39){*chara=74;*costume=1;return;}
 if(*chara==40){*costume=1;return;}
 if(*chara==13){*chara=46;*costume=2;}
}
int Port_Beta8CostumeIdentity(int chara,int costume){if(costume==4){if(chara==13)return 182;}return chara;}
void Port_Beta8PowerIdentity(int *chara,int *costume){const B8Alias*a;if(!chara||!costume)return;if((*chara==74||*chara==193)&&*costume==1){*chara=(*chara==74)?81:243;*costume=2;return;}if(((*chara>=105&&*chara<=108)&&*costume==3)||((*chara==122||*chara==240||*chara==236||*chara==38)&&*costume==2)||((*chara==74||*chara==193)&&*costume==2)){*costume=0;return;}b8_profile_route(chara,costume);a=b8_alias(*chara);if(a){*chara=a->chara;*costume=a->costume;}}

static int b8_costume_alias(int chara, int costume) {
    if ((chara == 17 || chara == 18 || chara == 19) && costume == 4) {
        return 0;
    }
    if ((chara == 66 || chara == 67) && costume == 3) {
        return 0;
    }
    if (chara == 12 && costume == 2) {
        return 3;
    }
    if (chara == 29 && (costume == 4 || costume == 5)) {
        return 3;
    }
    if (chara == 73 && costume == 4) {
        return 1;
    }
    if ((chara == 91 || chara == 92 || chara == 93 || chara == 94 || chara == 95 || chara == 295) && (costume == 4 || costume == 5)) {
        return 0;
    }
    if ((chara == 71 || chara == 80) && (costume == 2 || costume == 3)) {
        return costume - 2;
    }
    if (chara == 75 && costume == 1) {
        return 0;
    }
    if ((chara >= 31 && chara <= 33) && costume == 2) {
        return 1;
    }
    if ((chara >= 105 && chara <= 108) && costume == 3) {
        return 0;
    }
    if ((chara == 122 || chara == 240 || chara == 236 || chara == 38) && costume == 2) {
        return 0;
    }
    if ((chara == 81 || chara == 243) && costume == 3) {
        return 0;
    }
    if ((chara == 74 || chara == 193) && costume >= 1) {
        return 0;
    }
    return costume;
}


static int b8_routed_costume_alias(int requested, int chara, int costume) {
    if (requested != chara && (chara == 74 || chara == 193)) return costume;
    return b8_costume_alias(chara, costume);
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
    if (Port_IsBeta25()) {
        return;
    }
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

static int b25_stock_slot(int chara) {
    static const int slots[33] = { 119, 76, 81, 74, 83, 60, 63, 72, 67, 158, 78, 57, 122, 59, 58, 62, 20, 91, 92, 93, 94, 95, 17, 18, 19, 21, 23, 39, 40, 51, 52, 110, 53 };
    if (chara >= 418 && chara <= 450) return slots[chara - 418];
    return -1;
}

static int b25_fixed_costume(int chara) {


    if (chara >= 435 && chara <= 439) return 2;
    if (chara >= 440 && chara <= 443) return 1;
    if (chara == 444) return 2;
    if (chara == 445 || chara == 446) return 0;
    if (chara >= 447 && chara <= 450) return 0;
    return -1;
}

static int b25_is_goku_dbs(int c) {
    return c == 418 || c == 419 || c == 420 || c == 421 || c == 332 || c == 344 || c == 363 || c == 364;
}
static int b25_is_vegeta_dbs(int c) {
    return c == 423 || c == 346 || c == 424 || c == 348 || c == 349 || c == 366;
}
static int b25_is_gohan_dbs(int c) {
    return (c >= 440 && c <= 443) || c == 411;
}
static int b25_dbs_remap_costume(int chara, int costume) {
    if (b25_is_goku_dbs(chara) || b25_is_vegeta_dbs(chara)) {
        if (costume == 1 || costume == 5 || costume == 6 || costume == 7) return 0;
        if (costume == 4) return 1;
    }
    if ((chara == 422 || chara == 377 || chara == 401 || chara == 425) && costume >= 5) {
        return 0;
    }
    if (chara >= 440 && chara <= 443 && costume == 2) return 0;
    if ((chara == 359 || chara == 360 || chara == 417) && (costume == 2 || costume == 3)) return costume - 2;
    if ((chara == 426 || chara == 355 || chara == 357) && costume >= 4) return 0;
    return costume;
}

static int b25_p25_id(int legacy) {
    unsigned vol = legacy < 0xD48 ? 6u : 7u;
    unsigned flid = (unsigned)(legacy < 0xD48 ? (legacy - 1) : (legacy - 0xD48));
    return (int)(0x40000000u | (vol << 24) | (flid & 0xFFFFFFu));
}

static long b25_p25_size(int legacy) {
    char path[700];
    FILE *fp;
    long n;
    int flid = legacy < 0xD48 ? (legacy - 1) : (legacy - 0xD48);
    snprintf(path, sizeof(path), "%s/%s/%05d.bin", root_dir(), legacy < 0xD48 ? "p25_1" : "p25_2", flid);
    fp = fopen(path, "rb");
    if (!fp) return -1;
    fseek(fp, 0, 2);
    n = ftell(fp);
    fclose(fp);
    return n;
}



static int b8_model_costume_premap(int chara, int costume) {
    if (chara >= 3 && chara <= 6 && costume == 5) costume = 4;
    if (chara >= 48 && chara <= 50 && costume == 2) costume = 0;
    if (chara == 21 && costume == 3) costume = 0;
    if (chara == 60 && costume == 2) costume = 0;
    if ((chara == 66 || chara == 67) && costume == 3) costume = 0;
    if (chara == 25 && costume == 3) costume = 0;
    if (chara == 26 && costume == 2) costume = 0;
    if (chara == 27 && costume == 3) costume = 0;
    if (chara == 28 && costume == 3) costume = 0;
    if (chara == 71 && costume == 4) costume = 0;
    if (chara == 77 && costume == 4) costume = 0;
    if (chara == 80 && costume == 5) costume = 0;
    if ((chara == 159 || chara == 160 || chara == 163 || chara == 281) && costume == 4) costume = 3;
    if ((chara == 389 && costume == 1) || (chara == 390 && costume >= 1)) costume = 0;
    if ((chara == 110 || chara == 53 || chara == 249 || chara == 172) && costume == 3) costume = 0;
    if ((chara == 122 || chara == 240 || chara == 236 || chara == 38) && costume == 2) costume = 0;
    if ((chara == 81 || chara == 243) && costume == 3) costume = 0;
    if ((chara == 74 || chara == 193) && costume >= 1) costume = 0;
    if (chara == 113 && costume == 2) costume = 0;
    if (chara == 173 && costume == 2) costume = 0;
    if (chara == 119 && (costume == 2 || costume == 3)) costume -= 2;
    if (chara == 118 && (costume == 4 || costume == 5)) costume -= 3;
    if (chara == 173 && (costume == 4 || costume == 5)) costume -= 4;
    return costume;
}



int Port_Beta8HudCostume(int chara, int costume) {
    if (Port_IsBeta25()) return costume;
    if (cv_file_id(chara, costume, 0, 4) >= 0 || mt_file_id(chara, costume, 0, 4) >= 0 ||
        sx_file_id(chara, costume, 0, 4) >= 0) return -1;
    if (b8_alias(chara) != ((void*)0)) return costume;
    if (chara == 39 && costume == 4) return -1;
    costume = b8_model_costume_premap(chara, costume);
    return b8_costume_alias(chara, costume);
}

# 1 "/tmp/bt3-af-1213-gt/port/src/mega_af.inc" 1

static int afReady(int id);

static int afNew(int id){return id>=641&&id<=681&&id!=669&&id!=673;}
static int afRoot(int id){
 if(id==680||id==681)return 680;
 if(id>=641&&id<=646)return 641;
 if(id>=647&&id<=652)return 647;
 if(id>=653&&id<=655)return 653;
 if(id>=674&&id<=679)return id<677?674:677;
 if(id==657)return 194;
 if(id>=658&&id<=660)return 658;
 return id;
}
static int afEnd(int r){return r==641?646:r==647?652:r==653?655:r==658?660:r==674?676:r==677?679:r==680?681:r;}
static int afDonor(int id){switch(id){
 case 641:return 3;
 case 642:return 4;
 case 643:return 5;
 case 644:return 6;
 case 645:return 10;
 case 646:return 10;
 case 647:return 34;
 case 648:return 35;
 case 649:return 36;
 case 650:return 36;
 case 651:return 38;
 case 652:return 38;
 case 653:return 105;
 case 654:return 106;
 case 655:return 107;
 case 656:return 58;
 case 657:return 76;
 case 658:return 48;
 case 659:return 49;
 case 660:return 50;
 case 661:return 69;
 case 662:return 56;
 case 663:return 150;
 case 664:return 70;
 case 665:return 148;
 case 666:return 111;
 case 667:return 150;
 case 668:return 26;
 case 670:return 70;
 case 671:return 154;
 case 672:return 69;
 case 194:return 76;
 case 674:return 110;
 case 675:return 54;
 case 676:return 54;
 case 677:return 51;
 case 678:return 59;
 case 679:return 59;
 case 680:return 34;case 681:return 35;

 default:return 0;}}
static int afGT(int c){return (c==74||c==193)?1:(c==81||c==243)?2:0;}
static int afToken(int c,int t){
 if((afNew(c)||c==194)&&t>=200&&t<=240&&afRoot(c)==afRoot(t+441))return t+441;
 return t;
}
static void afParams(int c,int co,unsigned char *p){
 int r=afRoot(c),i;
 if(afGT(c)){
  int a=afGT(c)==1?81:74,b=a==81?243:193;
  for(i=0;i<3;i++){
   p[180+i]=i==0?48:i==1?49:50;p[174+i]=i==2?4:3;p[177+i]=1;p[183+i]=a;
   p[186+i*4]=a;p[187+i*4]=b;p[188+i*4]=255;p[189+i*4]=255;
  }
  return;
 }
 if(!afNew(c)&&c!=194)return;
 for(i=0;i<4;i++){p[152+i]=255;p[156+i]=0;p[160+i]=i==3;p[164+i]=i==3?1:2;p[168+i]=255;}
 p[172]=255;
 for(i=174;i<198;i++)p[i]=i<180?0:255;
 if((c<afEnd(r)&&afReady(c+1))||(c==194&&afReady(657))){p[152]=(c==194?657:c+1)-441;p[156]=!(((r==641||r==647)&&c-r<2)||c==658);p[172]=0;}
 if((r==641||r==647)&&afReady(674)&&afReady(677)){
  int opposite=r==641?647:641;
  for(i=0;i<2;i++){
   p[174+i]=i?5:4;p[177+i]=i+1;p[180+i]=i?51:110;p[183+i]=opposite-441;
   for(int j=0;j<4;j++)p[186+i*4+j]=opposite-441+j;
  }
 }
 if(c==675||c==678)p[156]=3;
 if(r!=c&&r!=653)p[155]=r==194?194:r-441;
}
static int afEntry(int id){
 switch(id){
 case 641:return 14000;
 case 642:return 14004;
 case 643:return 14008;
 case 644:return 14012;
 case 645:return 14016;
 case 646:return 14020;
 case 647:return 14024;
 case 648:return 14028;
 case 649:return 14032;
 case 650:return 14036;
 case 651:return 14040;
 case 652:return 14044;
 case 653:return 14048;
 case 654:return 14052;
 case 655:return 14056;
 case 656:return 14060;
 case 657:return 14064;
 case 658:return 14068;
 case 659:return 14072;
 case 660:return 14076;
 case 661:return 14080;
 case 662:return 14084;
 case 663:return 14088;
 case 664:return 14092;
 case 665:return 14096;
 case 666:return 14100;
 case 667:return 14104;
 case 668:return 14108;
 case 670:return 14112;
 case 671:return 14116;
 case 672:return 14120;
 case 194:return 14124;
 case 674:return 14128;
 case 675:return 14132;
 case 676:return 14136;
 case 677:return 14140;
 case 678:return 14144;
 case 679:return 14148;
 case 680:return 30545;case 681:return 30551;
 default:return -1;
 }
}
static int afSize(const char *sub,int i,int portrait){
 char path[1024];
 snprintf(path,sizeof(path),portrait?"%s/beta8/%s/%03d.rgba":"%s/%s/%05d.bin",root_dir(),sub,i);
 FILE *fp=fopen(path,"rb");if(!fp)return 0;
 unsigned wh[2]={0};
 if(portrait&&fread(wh,4,2,fp)!=2){fclose(fp);return 0;}
 fseek(fp,0,2);long bytes=ftell(fp);fclose(fp);
 return portrait?(wh[0]==256&&wh[1]==256&&bytes==262152):i==30545?bytes==717376:i==30551?bytes==757952:bytes>128;
}
static void load_params(void);
static int sParamCount;
static int afReady(int id){
 static signed char checked[40];
 int entry=afEntry(id),key=id==194?39:id-641,mask=0;
 if(entry<0||Port_IsBeta25())return 0;
 if(id==680||id==681){
  static signed char ready;
  if(ready)return ready>0;
  if(!Port_HasBeta25DLC())return 0;
  ready=-1;
  for(int c=680;c<=681;c++){
   if(!afSize("mods/pak3us3",afEntry(c),0)||!afSize("mod-select/chips",c,1)||!afSize("custom-small-portraits",c,1))return 0;
   for(int k=1;k<=2;k++)if(Port_Beta8FileId(c==680?533:365,0,0,k)<0)return 0;
  }
  ready=1;return 1;
 }
 if(checked[key])return checked[key]>0;
 load_map();load_params();
 checked[key]=-1;
 unsigned base=0x03000000u+entry;
 for(int i=0;i<sCount;i++){
  const B8Row *r=sRows+i;
  if(r->chara==(unsigned)id&&r->costume==(id==194)&&r->damaged<=1&&
     r->model==base+r->damaged&&r->anim16==base+2&&r->anim24==base+3&&
     sParamCount>0&&r->param<(unsigned)sParamCount)mask|=1<<r->damaged;
 }
 if(mask!=3)return 0;
 for(int j=0;j<4;j++)if(!afSize("mods/pak3us3",entry+j,0))return 0;
 if(id!=194&&(!afSize("mod-select/chips",id,1)||!afSize("custom-small-portraits",id,1)))return 0;
 checked[key]=1;return 1;
}
static int afBaseGT(int c,int co){
 return afGT(c)&&!co&&afReady(658)&&afReady(659)&&afReady(660);
}
# 409 "/tmp/bt3-af-1213-gt/port/src/plat_beta8.c" 2
int Port_Beta8FileId(int chara, int costume, int damaged, int kind) {
 if(afNew(chara)||(chara==194&&costume==1)){
  if(!afReady(chara)||(costume!=(chara==194)&&!(chara==657&&costume==1&&afReady(194)))||kind<0||kind>2)return -1;
  if(chara==680||chara==681)return kind?Port_Beta8FileId(chara==680?533:365,0,0,kind):0x43000000+afEntry(chara);
  return 0x43000000+afEntry(chara)+(kind?kind+1:!!damaged);
 }

    if (Port_IsBeta25()) return Port_Beta25FileId(chara, costume, damaged, kind);
    costume = b8_model_costume_premap(chara, costume);
    { int cvId = cv_file_id(chara, costume, damaged, kind); if (cvId >= 0) return cvId; }
    { int mtId = mt_file_id(chara, costume, damaged, kind); if (mtId >= 0) return mtId; }
    { int sxId = sx_file_id(chara, costume, damaged, kind); if (sxId >= 0) return sxId; }
    if (chara == 598) { chara = 149; costume = 0; }
    if (chara >= 330 && chara <= 417) {
        int rc = b25_dbs_remap_costume(chara, costume);
        if (chara == 351 || chara == 352 || chara == 367 || chara == 368 ||
            chara == 369 || chara == 370 || chara == 400 || chara == 371 || chara == 372) rc = 0;
        return Port_Beta25FileIdDirect(chara - 330 + 165, rc, damaged, kind);
    }
    if (chara == 445 || chara == 446) {

        chara = (chara == 445) ? 39 : 40;
        costume = 0;

    } else if (chara == 444) {

        chara = 23;
        costume = 2;

    } else if (chara >= 418 && chara <= 450) {
        int slot = b25_stock_slot(chara);
        int fixed = b25_fixed_costume(chara);
        int remapped = b25_dbs_remap_costume(chara, costume);
        int cost = fixed >= 0 ? fixed : ((remapped >= 0 && remapped < 4) ? remapped : 0);
        if (kind == 0) {
            int id = 0x590 + slot * 10 + cost + (damaged ? 4 : 0);
            if (b25_p25_size(id) <= 16) id = 0x590 + slot * 10 + cost;
            if (b25_p25_size(id) <= 16) {
                int fb = fixed >= 0 ? fixed : 0;
                id = 0x590 + slot * 10 + (damaged && b25_p25_size(0x590 + slot * 10 + fb + 4) > 16 ? fb + 4 : fb);
            }
            return b25_p25_id(id);
        }
        if (kind == 1) return b25_p25_id(0x590 + slot * 10 + 8);
        if (kind == 2 || kind == 3) return b25_p25_id(0x590 + slot * 10 + 9);
        if (kind == 4 || kind == 5) return b25_p25_id(8 + slot * 2 + (kind - 4));
        return -1;
    }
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
    { int requested = chara;
    b8_profile_route(&chara,&costume);

    alias = b8_alias(chara);
    if (alias != ((void*)0)) {
        chara = alias->chara;
        costume = alias->id==186 ? costume : alias->costume;
    } else {
        costume = b8_routed_costume_alias(requested, chara, costume);
    } }
    load_map();
    transport = 0;
    for (i = 0; i < sCount; i++) {
        if ((int)sRows[i].chara == chara && (int)sRows[i].costume == costume &&
            (int)sRows[i].damaged == (damaged != 0)) {
            transport = kind == 0 ? sRows[i].model : kind == 1 ? sRows[i].anim16 : sRows[i].anim24;
            break;
        }
    }
    if (transport == 0 && (chara == 74 || chara == 193) && costume != 0) {
        for (i = 0; i < sCount; i++) {
            if ((int)sRows[i].chara == chara && (int)sRows[i].costume == 0 &&
                (int)sRows[i].damaged == (damaged != 0)) {
                transport = kind == 0 ? sRows[i].model : kind == 1 ? sRows[i].anim16 : sRows[i].anim24;
                break;
            }
        }
    }
    if (transport == 0) {
        return -1;
    }
    return (int)(0x40000000u | transport);
}



int Port_Beta8CostumeCount(int chara,int *costume) {
 if(afNew(chara)||chara==194){
  int n=chara==194?1+afReady(194):afReady(chara)*(1+(chara==657&&afReady(194)));
  if(costume&&(*costume<0||*costume>=n))*costume=0;
  return n;
 }
 if (Port_IsBeta25()) return Port_Beta25CostumeCount(chara, costume); { const MultiverseCharInfo *mt = mt_find(chara); if (mt != ((void*)0)) { if (costume && (*costume < 0 || *costume >= mt->costumes)) *costume = 0; return mt->costumes; } } { const SuperExpCharInfo *sx = sx_find(chara); if (sx != ((void*)0)) { if (costume && (*costume < 0 || *costume >= sx->costumes)) *costume = 0; return sx->costumes; } } if (chara == 445 || chara == 446) { if (costume && (*costume < 0 || *costume >= 7)) *costume = 0; return 7; } if (chara == 444) { if (costume && (*costume < 0 || *costume >= 5)) *costume = 0; return 5; } if (chara == 170) { if (costume && (*costume < 0 || *costume >= 2)) *costume = 0; return 2; } if (chara == 323 || chara == 324) { if (costume && (*costume < 0 || *costume >= 3)) *costume = 0; return 3; } if (chara == 260 || chara == 287) { if (costume && (*costume < 0 || *costume >= 2)) *costume = 0; return 2; } if (chara == 326 || chara == 327) { if (costume && (*costume < 0 || *costume >= 2)) *costume = 0; return 2; } if (chara == 112) { if (costume && (*costume < 0 || *costume >= 4)) *costume = 0; return 4; } if (chara >= 440 && chara <= 443) { if (costume && (*costume < 0 || *costume >= 3)) *costume = 0; return 3; } if (chara == 66) { if (costume && (*costume < 0 || *costume >= 4)) *costume = 0; return 4; }
if (chara == 67) { if (costume && (*costume < 0 || *costume >= 4)) *costume = 0; return 4; }
if (chara == 71) { if (costume && (*costume < 0 || *costume >= 5)) *costume = 0; return 5; }
if (chara == 128) { if (costume && (*costume < 0 || *costume >= 3)) *costume = 0; return 3; }
if (chara == 122 || chara == 240 || chara == 236 || chara == 38) { if (costume && (*costume < 0 || *costume >= 3)) *costume = 0; return 3; } if (chara == 81 || chara == 243) { if (costume && (*costume < 0 || *costume >= 4)) *costume = 0; return 4; } if (chara == 74 || chara == 193) { if (costume && (*costume < 0 || *costume >= 3)) *costume = 0; return 3; } if (chara == 110 || chara == 53 || chara == 249 || chara == 172) { if (costume && (*costume < 0 || *costume >= 4)) *costume = 0; return 4; } if ((chara >= 435 && chara <= 439) || chara == 350) { if (costume && (*costume < 0 || *costume >= 2)) *costume = 0; return 2; } if (chara == 191 || chara == 351 || chara == 352 || chara == 367 || chara == 368 || chara == 369 || chara == 370 || chara == 400 || chara == 371 || chara == 372) { if (costume && (*costume < 0 || *costume >= 2)) *costume = 0; return 2; } if (chara >= 105 && chara <= 108) { if (costume && (*costume < 0 || *costume >= 4)) *costume = 0; return 4; } if (chara == 389) { if (costume && (*costume < 0 || *costume >= 8)) *costume = 0; return 8; } if (chara == 390) { if (costume && (*costume < 0 || *costume >= 7)) *costume = 0; return 7; } if (b25_is_goku_dbs(chara)) { if (costume && (*costume < 0 || *costume >= 8)) *costume = 0; return 8; } if (b25_is_vegeta_dbs(chara)) { if (costume && (*costume < 0 || *costume >= 7)) *costume = 0; return 7; }
if (chara == 73 || chara == 314 || chara == 315 || chara == 199 || chara == 329) { if (costume && (*costume < 0 || *costume >= 5)) *costume = 0; return 5; }
if (chara == 159 || chara == 160 || chara == 163 || chara == 281) { if (costume && (*costume < 0 || *costume >= 5)) *costume = 0; return 5; }
if (chara >= 3 && chara <= 6) { if (costume && (*costume < 0 || *costume >= 6)) *costume = 0; return 6; }
if (chara == 17 || chara == 18 || chara == 19) { if (costume && (*costume < 0 || *costume >= 5)) *costume = 0; return 5; }
if (chara >= 17 && chara <= 21 && chara != 20) { if (costume && (*costume < 0 || *costume >= 4)) *costume = 0; return 4; }
if (chara == 46 || chara == 47) { if (costume && (*costume < 0 || *costume >= 3)) *costume = 0; return 3; }
if (chara == 44 || chara == 45) { if (costume && (*costume < 0 || *costume >= 4)) *costume = 0; return 4; }
if (chara >= 48 && chara <= 50) { if (costume && (*costume < 0 || *costume >= 3)) *costume = 0; return 3; }
if (chara == 77) { if (costume && (*costume < 0 || *costume >= 5)) *costume = 0; return 5; }
if (chara == 80) { if (costume && (*costume < 0 || *costume >= 6)) *costume = 0; return 6; }
if (chara == 60) { if (costume && (*costume < 0 || *costume >= 3)) *costume = 0; return 3; }
if (chara == 121) { if (costume && (*costume < 0 || *costume >= 5)) *costume = 0; return 5; }
if (chara >= 131 && chara <= 133) { if (costume && (*costume < 0 || *costume >= 5)) *costume = 0; return 5; }
if (chara == 359) { if (costume && (*costume < 0 || *costume >= 4)) *costume = 0; return 4; } if (chara == 426 || chara == 355 || chara == 357) { if (costume && (*costume < 0 || *costume >= 6)) *costume = 0; return 6; } if (chara == 406) { if (costume && (*costume < 0 || *costume >= 4)) *costume = 0; return 4; } if (chara == 407) { if (costume && (*costume < 0 || *costume >= 2)) *costume = 0; return 2; } if (chara >= 330 && chara <= 417) return Port_Beta25CostumeCountDirect(chara - 330 + 165, costume); if (chara >= 418 && chara <= 450) { if (b25_fixed_costume(chara) >= 0) { if (costume) *costume = 0; return 1; } int slot = b25_stock_slot(chara), n = 0, k; for (k = 0; k < 4; k++) if (b25_p25_size(0x590 + slot * 10 + k) > 16) n++; if (n < 1) n = 1; if (costume && *costume >= n) *costume = 0; return n; } if(chara==301){if(costume)*costume=0;return 1;} return B8CostumeCountRule(chara,b8_alias(chara)!=((void*)0),costume); }



typedef struct B8VoiceRow {uint32_t chara,language,transport,bytes;} B8VoiceRow;
static B8VoiceRow *sVoices;
static int sVoiceCount=-1;


static unsigned char sVoiceWarned[1024];
static void load_voices(void){
 char path[600];FILE *fp;uint32_t h[4],i;
 if(sVoiceCount>=0)return;sVoiceCount=0;if(Port_IsBeta25())return;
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
int Port_Beta8VoiceDonor(int chara){
 const MultiverseCharInfo *mt = mt_find(chara);
 const SuperExpCharInfo *sx;
 if (mt != ((void*)0)) return mt->voiceDonor;
 sx = sx_find(chara);
 return sx != ((void*)0) ? sx->voiceDonor : -1;
}



int Port_VoiceDonorOverride(int chara) {
    if (Port_IsBeta25()) return -1;
    switch (chara) {
    case 457: case 458: case 459: case 460: case 461: return 34;
    case 469: return 56;
    case 489: case 557: return 25;
    case 490: case 558: return 26;
    case 491: case 559: return 27;
    case 492: case 493: case 494: return 73;
    case 495: case 496: return 62;
    case 497: case 498: return 155;
    case 503: return 80;
    case 514: case 515: return 118;
    case 525: return 87;
    case 526: return 99;
    case 540: return 84;
    case 544: return 88;
    case 552: case 554: return 102;
    case 561: return 160;
    case 571: case 572: return 80;
    case 576: return 139;
    case 580: return 109;
    case 592: return 78;
    case 594: case 595: return 80;
    case 610: case 611: return 135;
    case 620: return 34; case 621: return 35; case 622: case 623: return 36;
    default: return -1;
    }
}




int Port_StreamVoiceDonor(int logical) {
    int depth;
    if (Port_IsBeta25()) return logical;
    for (depth = 0; depth < 4; depth++) {
        int d;
        if (logical < 0) return 0;
        if (logical <= 160) return logical;
        d = Port_VoiceDonorOverride(logical);
        if (d >= 0) return d;
        { const MultiverseCharInfo *mt = mt_find(logical); if (mt != ((void*)0)) { logical = mt->voiceDonor; continue; } }
        { const SuperExpCharInfo *sx = sx_find(logical); if (sx != ((void*)0)) { logical = sx->voiceDonor; continue; } }
        switch (logical) {

        case 161: case 302: case 303: case 304: case 305: return 0;
        case 162: return 0;
        case 165: return 4; case 166: return 52; case 167: return 23; case 168: return 152;
        case 169: return 30; case 171: return 58; case 172: return 110; case 173: return 118;
        case 174: return 75; case 175: return 80; case 176: return 73; case 180: return 11;
        case 188: return 78; case 191: return 67; case 193: return 74; case 196: return 121;
        case 199: return 73;
        case 200: return 10; case 201: return 144; case 202: return 38; case 210: return 158;
        case 211: return 83; case 213: case 245: return 134; case 217: case 248: return 133;
        case 224: case 225: case 226: case 229: case 230: return 110;
        case 234: return 51; case 235: case 238: case 239: case 241: return 52;
        case 227: return 65; case 228: return 71;
        case 231: case 232: return 3; case 233: return 10;
        case 236: case 240: return 122; case 237: return 36;
        case 243: return 81; case 246: return 72; case 249: return 110; case 250: return 19;
        case 255: case 272: case 285: case 311: return 140;
        case 256: return 112;
        case 281: return 160;
        case 296: case 297: case 298: case 299: return 97;
        case 301: return 60;
        case 312: case 313: return 39;
        case 314: case 315: case 329: return 73;
        case 316: return 12;
        case 317: return 139;
        case 318: case 327: return 30;
        case 319: return 128;
        case 320: return 58;
        case 321: case 322: return 101;
        case 324: case 325: return 118;

        case 330: case 408: return 1;
        case 331: case 342: case 362: case 398: case 430: case 448: return 52;
        case 332: case 344: case 363: case 364: case 377: case 401: case 422: return 57;
        case 333: return 152; case 334: return 30; case 335: return 111;
        case 336: case 337: case 343: case 359: case 360: case 414: case 417: return 58;
        case 338: return 119; case 339: return 75; case 340: return 80; case 341: return 73;
        case 345: return 30;
        case 346: case 348: case 349: case 365: case 366: case 425: return 35;
        case 347: case 424: case 434: return 36;
        case 350: case 404: return 95;
        case 351: return 31; case 352: return 32;
        case 353: return 77;
        case 354: case 358: return 40;
        case 355: case 357: return 4;
        case 356: return 67; case 361: return 121;
        case 367: case 368: case 371: case 372: return 102;
        case 369: case 370: case 400: return 56;
        case 373: case 374: return 100;
        case 375: return 87; case 376: return 83;
        case 378: case 427: return 135;
        case 379: return 131; case 380: return 132; case 381: case 382: case 385: case 386: return 133;
        case 383: return 62;
        case 384: case 399: case 431: case 432: case 433: case 450: return 53;
        case 387: case 388: case 415: case 428: return 126;
        case 389: case 390: case 391: return 155;
        case 392: return 56; case 393: return 71;
        case 394: case 403: case 405: return 121;
        case 395: return 144;
        case 396: case 397: return 3;
        case 402: return 59;
        case 406: case 407: case 409: case 444: return 23;
        case 410: return 105; case 411: return 19; case 412: return 63; case 413: return 101; case 416: return 107;

        case 418: case 426: return 3; case 419: return 4; case 420: return 5; case 421: return 6;
        case 423: return 34; case 429: return 60;
        case 435: case 436: case 437: case 438: case 439: return 91 + (logical - 435);
        case 440: return 17; case 441: return 18; case 442: return 19; case 443: return 21;
        case 445: return 39; case 446: return 40; case 447: return 51; case 449: return 110;
        default: break;
        }
        { const B8Alias *a = b8_alias(logical); if (a != ((void*)0) && a->chara != logical) { logical = a->chara; continue; } }
        break;
    }
    return (logical >= 0 && logical <= 160) ? logical : 3;
}

int Port_AiDonorChara(int chara) {
    int dummy = 0;
    const MultiverseCharInfo *mt;
    const SuperExpCharInfo *sx;
    if (chara < 0) return 0;
    if (chara <= 160) return chara;
    mt = mt_find(chara);
    if (mt != ((void*)0) && mt->voiceDonor >= 0 && mt->voiceDonor <= 160) return mt->voiceDonor;
    sx = sx_find(chara);
    if (sx != ((void*)0) && sx->voiceDonor >= 0 && sx->voiceDonor <= 160) return sx->voiceDonor;
    if (chara >= 418 && chara <= 450) {
        int slot = b25_stock_slot(chara);
        if (slot >= 0 && slot <= 160) return slot;
    }
    Port_Beta8PowerIdentity(&chara, &dummy);
    if (chara >= 0 && chara <= 160) return chara;
    return 0;
}
int Port_Beta8VoiceFileId(int chara,int language){
 if((chara==680||chara==681)&&!Port_IsBeta25())chara=afDonor(chara);
if(Port_IsBeta25())return Port_Beta25FileId(chara,0,0,6);
 if(chara==449||chara==450||chara==431||chara==432||chara==433||chara==384)return -1;
 if(chara>=330&&chara<=417)return Port_Beta25FileIdDirect(chara-330+165,0,0,6);
 if(chara>=418&&chara<=450){
  int slot=b25_stock_slot(chara);
  int leg=(language?0xC7B:0xBDA)+slot;
  if(b25_p25_size(leg)<=16)leg=0xBDA+slot;
  return b25_p25_id(leg);
 }
 if(chara==329)chara=73;
 { const MultiverseCharInfo *mt = mt_find(chara); if (mt != ((void*)0)) chara = mt->voiceDonor; }
 { const SuperExpCharInfo *sx = sx_find(chara); if (sx != ((void*)0)) chara = sx->voiceDonor; }
 if(chara==301&&language>=0&&language<=1)return (int)(0x43000000u+6805u+(unsigned)language);
 int i,alternate=-1;const B8Alias *a=b8_alias(chara);if(a!=((void*)0))chara=a->chara;if(chara<0||language<0||language>1)return -1;
 load_voices();
 for(i=0;i<sVoiceCount;i++)if((int)sVoices[i].chara==chara){if((int)sVoices[i].language==language)return (int)(0x40000000u|sVoices[i].transport);alternate=i;}





 {extern int Port_Setting(const char*,int);
  if(alternate>=0&&!Port_Setting("beta8_voice_language_fallback",1)){if(chara<1024&&!sVoiceWarned[chara])fprintf((__acrt_iob_func(2)),"bt3: beta8: character %d language %d absent; keeping the stock compatibility voice (no cross-language bank)\n",chara,language);if(chara<1024)sVoiceWarned[chara]=1;return -1;}}
 if(alternate>=0){if(chara<1024&&!sVoiceWarned[chara])fprintf((__acrt_iob_func(2)),"bt3: beta8: character %d language %d absent; using its ISO language %u bank\n",chara,language,sVoices[alternate].language);if(chara<1024)sVoiceWarned[chara]=1;return (int)(0x40000000u|sVoices[alternate].transport);}
 if(chara<1024&&!sVoiceWarned[chara])fprintf((__acrt_iob_func(2)),"bt3: beta8: character %d has no verified ISO voice bank; stock compatibility voice remains\n",chara);if(chara<1024)sVoiceWarned[chara]=1;return -1;
}

int Port_Beta8ResolveFile(int chara,int costume,int damaged,int kind,int stock_id){
 int mapped=Port_Beta8FileId(chara,costume,damaged,kind);return mapped>=0?mapped:stock_id;
}
int Port_Beta8CharacterForModel(int id){
 if(Port_IsBeta25())return -1;
 if((unsigned)id==0x43001A90u||(unsigned)id==0x43001A91u)return 301;
 if(id==0x43000000+30545)return 680;
 if(id==0x43000000+30551)return 681;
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
 if(sPortraitCount>=0)return;sPortraitCount=0;if(Port_IsBeta25())return;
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
 if(afNew(chara)){chara=afDonor(chara);costume=0;}

if(Port_IsBeta25()){
  if(chara>=165&&chara<=252){
   extern long Port_Beta25EntrySize(int entry);
   int base=(chara-165)*26;
   int cost=(costume>=0&&costume<4)?costume:0;
   int entry=base+16+cost;
   if(cost!=0&&Port_Beta25EntrySize(entry)<=16){
    entry=base+16;
   }
   if(Port_Beta25EntrySize(entry)<=16){
    return -1;
   }

   return (int)(0x40000000u|(4u<<24)|((unsigned)entry&0xFFFFFFu));
  }
  return -1;
 }

 { int cvId = cv_file_id(chara, costume, 0, 4); if (cvId >= 0) return cvId; }

 if((chara==28&&costume==3)||(chara==118&&costume>=4)||(chara==119&&costume>=2)||(chara==173&&(costume==2||costume>=4))||(chara==113&&costume==2))costume=b8_model_costume_premap(chara,costume);
 { int mtId = mt_file_id(chara, costume, 0, 4); if (mtId >= 0) return mtId; }
 { int sxId = sx_file_id(chara, costume, 0, 4); if (sxId >= 0) return sxId; }
 if(chara>=330&&chara<=417){
  extern long Port_Beta25EntrySize(int entry);
  int base=(chara-330)*26;
  int remapped=b25_dbs_remap_costume(chara,costume);
  if(chara==351||chara==352||chara==367||chara==368||chara==369||chara==370||chara==400||chara==371||chara==372)
   remapped=0;
  int cost=(remapped>=0&&remapped<4)?remapped:0;
  int entry=base+16+cost;
  if(cost!=0&&Port_Beta25EntrySize(entry)<=16){
   entry=base+16;
  }
  if(Port_Beta25EntrySize(entry)<=16){
   return -1;
  }
  return (int)(0x40000000u|(5u<<24)|((unsigned)entry&0xFFFFFFu));
 }
 if(chara==445||chara==446){
  chara = (chara == 445) ? 39 : 40;
  costume = 0;
 } else if(chara==444){
  chara = 23;
  costume = 2;
 } else if(chara>=418&&chara<=450){
  int slot = b25_stock_slot(chara);
  return b25_p25_id(0x2F9 + slot);
 }
 if(chara==20&&costume==2)chara=231;else if(chara==231&&costume==2)costume=0;
 if(chara==301)return (int)(0x43000000u+6804u);
 int requested=chara;
 b8_profile_route(&chara,&costume);



 if(chara==186)chara=63;
 if(chara==213&&b8_mod_resource(6702,1))return (int)0x43001A2Eu;
 if(chara==245&&b8_mod_resource(6703,1))return (int)0x43001A2Fu;
 if(chara==247&&b8_mod_resource(6704,1))return (int)0x43001A30u;

 if(chara==59&&costume==0&&b8_mod_resource(6551,1))return (int)(0x43000000u+6551u);
 if(chara==598){chara=149;costume=0;}
 int custom=b8_custom_portrait(chara);if(custom>=0)return custom;
 int i,fallback=-1;const B8Alias *a=b8_alias(chara);if(a!=((void*)0)){costume=a->id==186?costume:a->costume;chara=a->chara;}else{costume=b8_routed_costume_alias(requested,chara,costume);}if(chara<0||chara>290||costume<0||costume>7)return -1;load_portraits();
 for(i=0;i<sPortraitCount;i++)if((int)sPortraits[i].chara==chara){if((int)sPortraits[i].costume==costume)return (int)(0x40000000u|sPortraits[i].transport);if(!sPortraits[i].costume)fallback=i;}
 return fallback>=0?(int)(0x40000000u|sPortraits[fallback].transport):-1;
}
int Port_Beta8PortraitResolve(int chara,int costume,int legacy){int id=Port_Beta8PortraitFileId(chara,costume);return id>=0?id:legacy;}

int Port_Beta8HasCharacter(int chara){
 if(afNew(chara))return afReady(chara);

if (Port_IsBeta25()) return Port_Beta25HasCharacter(chara);
 if(chara>=330&&chara<=450)return Port_HasBeta25DLC();
 if(mt_find(chara)!=((void*)0)||sx_find(chara)!=((void*)0))return 1;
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
 if(chara==680||chara==681)chara=afDonor(chara);
 if(Port_IsBeta25())return -1;
 int requested=chara;
 b8_profile_route(&chara,&costume);
 int i,pass;const B8Alias *a=b8_alias(chara);if(a!=((void*)0)){costume=a->id==186?costume:a->costume;chara=a->chara;}else{costume=b8_routed_costume_alias(requested,chara,costume);}load_map();load_params();
 for(pass=0;pass<2;pass++)for(i=0;i<sCount;i++)if((int)sRows[i].chara==chara&&sRows[i].costume==(pass?0:costume)&&!sRows[i].damaged&&(int)sRows[i].param<sParamCount)return (signed char)sParams[sRows[i].param*256+2];
 return -1;
}
int Port_Beta8HasParam(int chara) {
 if(afNew(chara))return afReady(chara);
 if(Port_IsBeta25())return 0;
    if (mt_find(chara) != ((void*)0)) return 1;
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
 if(afNew(source)||afNew(target))return source!=target&&afRoot(source)==afRoot(target);

    if(Port_IsBeta25())return 0;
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
 if(afNew(target))return afRoot(target)!=target;

    if(Port_IsBeta25())return 0;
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
if(Port_IsBeta25())return side>=0&&side<2?Port_Beta25FileId(chara,0,0,4+side):-1;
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
 if(afNew(chara)){chara=afDonor(chara);costume=0;}

 char path[700];FILE *fp;unsigned char *b;uint32_t h[3];int i;const B8Alias *a=b8_alias(chara);

 if(chara==255||chara==285||chara==263||chara==163||chara==281||(chara>=291&&chara<=329)||b8_custom_index(chara)>=0||(chara==59&&costume==0)){
  snprintf(path,sizeof(path),"%s/beta8/custom-small-portraits/%03d.bin",root_dir(),chara);
  fp=fopen(path,"rb");if(fp){b=(unsigned char*)b8_game_bundle_alloc(0x2ac0);if(!b){fclose(fp);return ((void*)0);}
   if(fread(b,1,0x2ac0,fp)==0x2ac0&&fgetc(fp)==(-1)){memcpy(h,b,12);if(h[0]==2&&h[1]==8&&h[2]==32){fclose(fp);return b;}}
   b8_game_bundle_free(b);fclose(fp);
  }
 }
 if(a==((void*)0)&&((chara==28&&costume==3)||(chara==118&&costume>=4)||(chara==119&&costume>=2)||(chara==173&&(costume==2||costume>=4))||(chara==113&&costume==2)))costume=b8_model_costume_premap(chara,costume);
 if(a!=((void*)0)){costume=a->id==186?costume:a->costume;chara=a->chara;}else{costume=b8_costume_alias(chara,costume);}
 { const MultiverseCharInfo *mt = mt_find(chara); if (mt != ((void*)0)) { chara = mt->voiceDonor; costume = 0; } }
 { const SuperExpCharInfo *sx = sx_find(chara); if (sx != ((void*)0)) { chara = sx->voiceDonor; costume = 0; } }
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
 if(afNew(chara))chara=afDonor(chara);
 if(Port_IsBeta25())return ((void*)0);
 char path[700];FILE *fp;unsigned char *b;
 { const MultiverseCharInfo *mt = mt_find(chara); if (mt != ((void*)0)) chara = mt->voiceDonor; }
 { const SuperExpCharInfo *sx = sx_find(chara); if (sx != ((void*)0)) chara = sx->voiceDonor; }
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
 if(afNew(chara))return afDonor(chara);

    if(Port_IsBeta25())return -1;
    if(chara==449||chara==450||chara==431||chara==432||chara==433||chara==384)return 53;
    if(chara>=418&&chara<=450)return b25_stock_slot(chara);
    { const MultiverseCharInfo *mt = mt_find(chara); if (mt != ((void*)0)) return mt->voiceDonor; }
    { const SuperExpCharInfo *sx = sx_find(chara); if (sx != ((void*)0)) return sx->voiceDonor; }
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
 if(afNew(id)||id==194){
  int root=afRoot(id),n=0;
  if(!out||max<1)return 0;
  if(root==194){
   if(!afReady(657))return 0;
   out[n++]=194;if(n<max)out[n++]=657;
  }else if(afEnd(root)>root){
   for(int f=root;f<=afEnd(root)&&n<max&&afReady(f);++f)out[n++]=f;
  }
  return n;
 }

    if(Port_IsBeta25())return 0;
    static const int scouter[]={29,30,309,310,318,244,311};
    static const int frieza[]={91,92,93,596,597,94,95,295},cold[]={97,296,297,298,299};
    static const int sGokhanForms[] = { 214, 216, 218, 219 };
    static const int sGtForms[] = { 215, 220, 221, 222, 223 };
    static const int sGogettoForms[] = { 224, 225, 226, 229, 230 };
    static const int sGogettoPotaraForms[] = { 234, 235, 238, 239, 241 };
    static const int sShallotForms[] = { 178, 282, 283 };
    static const int sGohanForms[] = { 182, 284 };
    static const int sFutureGohanForms[] = {159,160,163,281,561};

    static const int sBabyForms[] = { 285, 255 };
    static const int sBardockForms[] = {73,314,315,199,329};
    static const int sKidGohanForms[] = { 13, 284 };
    static const int sRilldForms[] = { 269, 286, 290 };
    static const int sGomahForms[] = { 260, 287, 289 };
    static const int sGokuFinForms[] = {3,560,4,5,6,200};
    static const int sAdultGohanForms[] = {17,18,19,21,564};
    static const int sKidGotenForms[] = {46,47,565};
    static const int sKidTrunksForms[] = {44,45,566};
    static const int sKidGotenksForms[] = {48,49,567,50};
    static const int sRaditzForms[] = {77,188,568};
    static const int sNappaForms[] = {80,175,569};
    static const int sTurlesForms[] = {121,196,570};
    static const int sBrolyForms[] = {131,132,133,573,574,575};
    static const int sKrillinForms[] = {25,581};
    static const int sTienForms[] = {27,582};
    static const int sYamchaForms[] = {26,583};
    static const int sChaozForms[] = {28,584};
    static const int sKingVegForms[] = {71,228,585};
    static const int sTarbleForms[] = {586,587};
    static const int sMetalCoolerForms[] = {128,588};
    static const int sVegetaMidForms[] = {31,32,33,589};
    static const int sFashaForms[] = {75,174,590};
    static const int sTomaForms[] = {190,328,591};

    static const int sPumbukinForms[] = {195,592,593};
    static const int sTottepoForms[] = {197,594,595};
    const int *src = ((void*)0);
    int n = 0;
    int i;

    if(id==12){static const int inicio[]={12,316};src=inicio;n=2;}
    else if(id==20){static const int movie[]={20,165};src=movie;n=2;}
    else if(id==62){static const int tap[]={62,317};src=tap;n=2;}
    else if(id==66){static const int roshi[]={66,191};src=roshi;n=2;}
    else if(id==118){static const int garlic[]={118,173,119};src=garlic;n=3;}
    else if(id==7){static const int gt[]={7,8,9,169,10,233};src=gt;n=6;}
    else if(id==17){static const int ga[]={17,18,19,21,564,613};src=ga;n=6;}
    else if(id==170){static const int vd[]={170,306,307,308,614};src=vd;n=5;}
    else if(id==620){static const int vm[]={620,621,622,623};src=vm;n=4;}
    else if(id==602){static const int f[]={602,603,604};src=f;n=3;}
    else if(id==605){static const int f[]={605,606};src=f;n=2;}
    else if(id==607){static const int f[]={607,608};src=f;n=2;}
    else if(id==610){static const int f[]={610,611};src=f;n=2;}
    else if(id==616){static const int f[]={616,617};src=f;n=2;}
    else if(id==618){static const int f[]={618,619};src=f;n=2;}
    else if(id==29){src=scouter;n=7;}
    else if(id==317){static const int f[]={317,139};src=f;n=2;}
    else if(id==319){static const int f[]={319,266};src=f;n=2;}
    else if(id==39){static const int sword[]={39,40,312,313};src=sword;n=4;}
    else if(id==74){static const int gt[]={74,193};src=gt;n=2;}
    else if(id==161){static const int daima[]={161,302,303,304,305};src=daima;n=5;}
    else if(id==170){static const int daima[]={170,306,307,308};src=daima;n=4;}
    else if(id==91){src=frieza;n=8;}else if(id==97){src=cold;n=5;}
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
    } else if (id == 3) {
        src = sGokuFinForms; n = (int)(sizeof(sGokuFinForms) / sizeof(sGokuFinForms[0]));
    } else if (id == 17) {
        src = sAdultGohanForms; n = 5;
    } else if (id == 46) {
        src = sKidGotenForms; n = 3;
    } else if (id == 44) {
        src = sKidTrunksForms; n = 3;
    } else if (id == 48) {
        src = sKidGotenksForms; n = 4;
    } else if (id == 77) {
        src = sRaditzForms; n = 3;
    } else if (id == 80) {
        src = sNappaForms; n = 3;
    } else if (id == 121) {
        src = sTurlesForms; n = 3;
    } else if (id == 131) {
        src = sBrolyForms; n = 6;
    } else if (id == 25) {
        src = sKrillinForms; n = 2;
    } else if (id == 27) {
        src = sTienForms; n = 2;
    } else if (id == 26) {
        src = sYamchaForms; n = 2;
    } else if (id == 28) {
        src = sChaozForms; n = 2;
    } else if (id == 71) {
        src = sKingVegForms; n = 3;
    } else if (id == 586) {
        src = sTarbleForms; n = 2;
    } else if (id == 128) {
        src = sMetalCoolerForms; n = 2;
    } else if (id == 73) {
        src=sBardockForms; n=5;
    } else if (id == 31) {
        src=sVegetaMidForms; n=4;
    } else if (id == 75) {
        src=sFashaForms; n=3;
    } else if (id == 190) {
        src=sTomaForms; n=3;
    } else if (id == 195) {
        src=sPumbukinForms; n=3;
    } else if (id == 197) {
        src=sTottepoForms; n=3;
    } else if (id == 323) {
        static const int f[]={323,326}; src=f; n=2;
    } else if (id == 324) {
        static const int f[]={324,327}; src=f; n=2;
    } else if (id == 13) {
        src=sKidGohanForms; n=2;
    } else if (id == 285) {
        src = sBabyForms; n = (int)(sizeof(sBabyForms) / sizeof(sBabyForms[0]));
    } else if (id == 269) {
        src = sRilldForms; n = (int)(sizeof(sRilldForms) / sizeof(sRilldForms[0]));
    } else if (id == 260) {
        src = sGomahForms; n = (int)(sizeof(sGomahForms) / sizeof(sGomahForms[0]));
    } else if (id == 257) {
        static const int f_kogu_257[]={257,515}; src=f_kogu_257; n=2;
    } else if (id >= 451 && id <= 522) {
        static const int f_goku[]={451,455,452,453,454,456};
        static const int f_veg[]={457,458,459,460,461};
        static const int f_pic[]={462};
        static const int f_uub[]={463,464};
        static const int f_pan18[]={465,466};
        static const int f_pan16[]={467,468};
        static const int f_vid[]={469};
        static const int f_vegetto[]={470,471,472,473};
        static const int f_gohan[]={474,475,476,477};
        static const int f_bra[]={478,479,480};
        static const int f_mbra[]={481};
        static const int f_goten[]={482,483,562};
        static const int f_trunks[]={484,485,563};
        static const int f_gotenks[]={486,487,488};
        static const int f_kri[]={489,557}, f_yam[]={490,558}, f_ten[]={491,559};
        static const int f_bar[]={492,493,494};
        static const int f_tap[]={495,496};
        static const int f_dai[]={497,498};
        static const int f_pveg[]={499,500,501,502};
        static const int f_nap[]={503};
        static const int f_rad[]={504,505};
        static const int f_kak[]={506,507,508,509};
        static const int f_tr12[]={510,511};
        static const int f_cell[]={512}, f_cjr[]={513};
        static const int f_kogu[]={514,515};
        static const int f_broly[]={516,517,518};
        static const int f_buu[]={519,520,521};
        static const int f_gast[]={522};
        switch (id) {
        case 451: src=f_goku; n=6; break; case 457: src=f_veg; n=5; break;
        case 462: src=f_pic; n=1; break; case 463: src=f_uub; n=2; break;
        case 465: src=f_pan18; n=2; break;case 467: src=f_pan16; n=2; break;
        case 469: src=f_vid; n=1; break; case 470: src=f_vegetto; n=4; break;
        case 474: src=f_gohan; n=4; break;case 478: src=f_bra; n=3; break;case 481: src=f_mbra; n=1; break;
        case 482: src=f_goten; n=3; break;case 484: src=f_trunks; n=3; break;
        case 486: src=f_gotenks; n=3; break;
        case 489: src=f_kri; n=2; break; case 490: src=f_yam; n=2; break; case 491: src=f_ten; n=2; break;
        case 492: src=f_bar; n=3; break; case 495: src=f_tap; n=2; break; case 497: src=f_dai; n=2; break;
        case 499: src=f_pveg; n=4; break; case 503: src=f_nap; n=1; break; case 504: src=f_rad; n=2; break;
        case 506: src=f_kak; n=4; break; case 510: src=f_tr12; n=2; break;
        case 512: src=f_cell; n=1; break; case 513: src=f_cjr; n=1; break;
        case 516: src=f_broly; n=3; break;
        case 519: src=f_buu; n=3; break; case 522: src=f_gast; n=1; break;
        }
    } else if (id >= 523 && id <= 619) {
        static const int sx_gohan_fnf[] = { 529, 530, 531, 532 };
        static const int sx_copy_veg[] = { 533, 534 };
        static const int sx_frost[] = { 535, 536, 537, 538, 539 };
        static const int wi_paragus[] = { 571, 572 };
        static const int wi_hilde[] = { 576, 577 };
        switch (id) {
        case 529: src = sx_gohan_fnf; n = 4; break;
        case 533: src = sx_copy_veg; n = 2; break;
        case 535: src = sx_frost; n = 5; break;
        case 571: src = wi_paragus; n = 2; break;
        case 576: src = wi_hilde; n = 2; break;
        default: break;
        }
    } else if (id >= 330 && id <= 450 && Port_HasBeta25DLC()) {

        static const int b25_goku_z[] = { 408, 397, 330 };
        static const int b25_goku_dbs[] = { 418, 419, 420, 421, 332, 344, 363, 364 };
        static const int b25_goku_ui[] = { 422, 377, 401 };
        static const int b25_vegeta_dbs[] = { 423, 346, 424, 348, 349, 366, 425 };
        static const int b25_trunks_dbs[] = { 445, 446, 549, 556, 550 };
        static const int b25_frieza_dbs[] = { 435, 436, 437, 438, 439, 350, 404 };
        static const int b25_black[] = { 426, 355, 357 };
        static const int b25_zamasu[] = { 359, 360, 417 };
        static const int b25_vegetto[] = { 447, 448, 331, 598, 342, 430 };
        static const int b25_gogeta[] = { 449, 450, 431, 432, 433, 384 };
        static const int b25_cabba[] = { 351, 352, 551 };
        static const int b25_caulifla[] = { 367, 368, 552 };
        static const int b25_kale[] = { 369, 400, 370, 553 };
        static const int b25_kefla[] = { 371, 372, 554 };
        static const int b25_toppo[] = { 373, 374 };
        static const int b25_jiren[] = { 427, 378 };
        static const int b25_angels[] = { 429, 343, 413, 414 };
        static const int b25_broly_dbs[] = { 379, 380, 381, 382 };
        static const int b25_gohan_sh[] = { 440, 441, 442, 443, 411 };
        static const int b25_piccolo_sh[] = { 444, 406, 407, 609 };
        static const int b25_cell_max[] = { 410, 416 };
        static const int b25_moro[] = { 389, 390, 391 };
        static const int b25_gas[] = { 394, 403, 405 };
        static const int b25_cumber[] = { 385, 386 };
        static const int b25_hearts[] = { 415, 388, 387 };
        static const int b25_kaioshin[] = { 337, 336 };
        static const int b25_apes[] = { 345, 334, 339, 340, 341, 353, 361 };
        switch (id) {
        case 408: src = b25_goku_z; n = 3; break;
        case 418: src = b25_goku_dbs; n = 8; break;
        case 422: src = b25_goku_ui; n = 3; break;
        case 423: src = b25_vegeta_dbs; n = 7; break;
        case 445: src = b25_trunks_dbs; n = 5; break;
        case 435: src = b25_frieza_dbs; n = 7; break;
        case 426: src = b25_black; n = 3; break;
        case 359: src = b25_zamasu; n = 3; break;
        case 447: src = b25_vegetto; n = 6; break;
        case 449: src = b25_gogeta; n = 6; break;
        case 351: src = b25_cabba; n = 3; break;
        case 367: src = b25_caulifla; n = 3; break;
        case 369: src = b25_kale; n = 4; break;
        case 371: src = b25_kefla; n = 3; break;
        case 373: src = b25_toppo; n = 2; break;
        case 427: src = b25_jiren; n = 2; break;
        case 429: src = b25_angels; n = 4; break;
        case 379: src = b25_broly_dbs; n = 4; break;
        case 440: src = b25_gohan_sh; n = 5; break;
        case 444: src = b25_piccolo_sh; n = 4; break;
        case 410: src = b25_cell_max; n = 2; break;
        case 389: src = b25_moro; n = 3; break;
        case 394: src = b25_gas; n = 3; break;
        case 385: src = b25_cumber; n = 2; break;
        case 415: src = b25_hearts; n = 3; break;
        case 337: src = b25_kaioshin; n = 2; break;
        case 345: src = b25_apes; n = 7; break;
        default: break;
        }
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
    {620,{35,36,237,255}},{621,{36,237,255,34}},{622,{237,255,255,34}},{623,{255,255,255,34}},
    {95,{96,255,255,255}},{295,{255,255,255,255}},
    {97,{126,255,255,255}},{296,{127,255,255,97}},{297,{128,255,255,97}},
    {298,{96,255,255,97}},{299,{255,255,255,97}},
    {291,{255,255,255,255}},{292,{255,255,255,255}},{293,{255,255,255,255}},{294,{255,255,255,255}},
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
    { 216, { 218, 219, 255, 214 } },
    { 218, { 219, 255, 255, 214 } },
    { 219, { 255, 255, 255, 214 } },
    { 215, { 220, 221, 222, 223 } },
    { 220, { 221, 222, 215, 255 } },
    { 221, { 222, 223, 215, 255 } },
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
 {620,{0,0,0,0},{2,2,2,0},{255,255,255,255}},
 {621,{0,0,0,1},{2,2,0,1},{255,255,255,255}},
 {622,{0,0,0,1},{2,0,0,1},{255,255,255,255}},
 {623,{0,0,0,1},{0,0,0,1},{255,255,255,255}},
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
 {216,{0,0,0,1},{2,2,0,1},{255,255,255,255}},
 {218,{0,0,0,1},{2,0,0,1},{255,255,255,255}},
 {219,{0,0,0,1},{0,0,0,1},{255,255,255,255}},
 {215,{0,0,0,0},{2,2,2,2},{255,255,255,255}},
 {220,{0,0,1,0},{2,2,1,1},{255,255,255,255}},
 {221,{0,0,1,0},{2,2,1,1},{255,255,255,255}},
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
int Port_Beta8PatchFormParam(int chara, void *param) { if(Port_IsBeta25())return 0;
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
        p[0xAC] = (unsigned char)((chara==219||chara==59||chara==54||chara==230||chara==241||chara==244||chara==245||chara==247)?255:0);
        if((chara>=291&&chara<=299)||chara==95||chara==97){
            p[0xAC]=(chara>=291&&chara<=294)?255:0;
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
 if(afNew(source)||source==194)return afToken(source,target);

    if(Port_IsBeta25())return target;
    { int mtT = mt_form_target(source, target); if (mtT >= 0) return mtT; }
    { int sxT = sx_resolve(source, target); if (sxT >= 0) return sxT; }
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
    if(source>=620&&source<=623){
        if(target==34)return 620;if(target==35)return 621;if(target==36)return 622;if(target==237)return 623;
    }

    for (i = 0; i < ((int)(sizeof(sFormTargets) / sizeof(sFormTargets[0]))); i++) {
        if (sFormTargets[i].source == source && sFormTargets[i].target == target) {
            return sFormTargets[i].mapped;
        }
    }
    return target;
}



int Port_Beta8FormSlotTarget(int source, int slot, int target) {
 if(afNew(source)||source==194)return afToken(source,target);
 if(Port_IsBeta25())return target;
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



int Port_Beta8FusionStockId(int chara) {
    if (Port_IsBeta25()) return chara;
    if (chara == 620) return 34;
    if (chara == 621) return 35;
    if (chara == 622) return 36;
    if (chara == 623) return 237;
    return chara;
}


int Port_Beta8FusionPartnerAlias(int stock) {
    if (Port_IsBeta25()) return -1;
    if (stock == 34) return 620;
    if (stock == 35) return 621;
    if (stock == 36) return 622;
    if (stock == 237) return 623;
    return -1;
}



int Port_Beta8FusionPartnerMatches(int source, int candidate) {
    if (source == 482 || source == 483 || source == 562) return candidate == 484 || candidate == 485 || candidate == 563;
    if (source == 484 || source == 485 || source == 563) return candidate == 482 || candidate == 483 || candidate == 562;
    if (source == 81 || source == 243) return candidate == 74 || candidate == 193;
    if (source == 74 || source == 193) return candidate == 81 || candidate == 243;
    if (source == 46 || source == 47 || source == 565) return candidate == 44 || candidate == 45 || candidate == 566;
    if (source == 44 || source == 45 || source == 566) return candidate == 46 || candidate == 47 || candidate == 565;
    if (b25_is_goku_dbs(source)) return b25_is_vegeta_dbs(candidate);
    if (b25_is_vegeta_dbs(source)) return b25_is_goku_dbs(candidate);
    if (source >= 451 && source <= 456) return candidate >= 457 && candidate <= 461;
    if (source >= 457 && source <= 461) return candidate >= 451 && candidate <= 456;
    if (source == 367 || source == 368 || source == 552) return candidate == 369 || candidate == 370 || candidate == 400 || candidate == 553;
    if (source == 369 || source == 370 || source == 400 || source == 553) return candidate == 367 || candidate == 368 || candidate == 552;
    if (source == 359) return candidate == 426 || candidate == 355 || candidate == 357;
    if (source == 426 || source == 355 || source == 357) return candidate == 359;
    if (source == 578) return candidate == 579;
    if (source == 579) return candidate == 578;
    return 0;
}

int Port_Beta8FusionResult(int source, int scost, int partner, int pcost, int result) {
 if(((afRoot(source)==641&&afRoot(partner)==647)||(afRoot(source)==647&&afRoot(partner)==641))&&afReady(674)&&afReady(677)){if(result==110)return 674;if(result==51)return 677;}
 if(afGT(source)&&afGT(partner)&&afGT(source)!=afGT(partner)&&
    !scost&&!pcost&&result>=48&&result<=50&&afBaseGT(source,scost))return result+610;

    if(Port_IsBeta25())return result;
    if(((Port_Beta8FusionStockId(source)==34&&partner==17)||(source==17&&Port_Beta8FusionStockId(partner)==34))&&result==((unsigned char)(129 + ((616) - 523))))return 616;
    if(((source==159&&partner==39)||(source==39&&partner==159))&&result==((unsigned char)(129 + ((618) - 523))))return 618;
    if (((source == 482 || source == 483 || source == 562) && (partner == 484 || partner == 485 || partner == 563)) ||
        ((source == 484 || source == 485 || source == 563) && (partner == 482 || partner == 483 || partner == 562)) ||
        ((source == 81 || source == 243) && (partner == 74 || partner == 193)) ||
        ((source == 74 || source == 193) && (partner == 81 || partner == 243))) {


        if (result == 487 || result == 49 || result == ((unsigned char)((487) - 450)) || result == 251) return 487;
        if (result == 488 || result == 50 || result == ((unsigned char)((488) - 450)) || result == 252) return 488;
        return 486;
    }
    if ((b25_is_goku_dbs(source) && b25_is_vegeta_dbs(partner)) ||
        (b25_is_vegeta_dbs(source) && b25_is_goku_dbs(partner))) {
        if (result == 51) return 447;
        if (result == 110) return 449;
    }
    if (((source == 367 || source == 368 || source == 552) && (partner == 369 || partner == 370 || partner == 400 || partner == 553)) ||
        ((partner == 367 || partner == 368 || partner == 552) && (source == 369 || source == 370 || source == 400 || source == 553))) {
        if (result == 206 || result == 371) return 371;
    }
    if ((source == 359 && (partner == 426 || partner == 355 || partner == 357)) ||
        (partner == 359 && (source == 426 || source == 355 || source == 357))) {
        if (result == 195 || result == 360) return 360;
    }
    if (((source == 578 && partner == 579) || (source == 579 && partner == 578)) && result == ((unsigned char)(129 + ((580) - 523)))) return 580;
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


int Port_Beta8AppendSelectForms(int chara,int *forms,int count,int capacity){ if(Port_IsBeta25())return count;
 int n=count;B8ExploradorFormsRule(chara,forms,&n,capacity);
 if(chara==257&&n<capacity){int k,have=0;for(k=0;k<n;k++)if(forms[k]==515){have=1;break;}if(!have)forms[n++]=515;}
 if(chara==112&&n<capacity){int k,have=0;for(k=0;k<n;k++)if(forms[k]==555){have=1;break;}if(!have)forms[n++]=555;}

 return n;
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
 if(Port_IsBeta25())return;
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
 {166,{500000,100000,100000,7}},
 {169,{420000,100000,100000,7}},
 {171,{240000,90000,100000,6}},
 {172,{500000,100000,100000,7}},
 {194,{600000,100000,100000,7}},
 {199,{420000,100000,100000,7}},
 {200,{420000,100000,100000,7}},
 {201,{550000,100000,100000,7}},
 {202,{420000,100000,100000,7}},
 {217,{550000,100000,100000,7}},
 {227,{380000,100000,100000,7}},
 {233,{500000,100000,100000,7}},
 {237,{300000,100000,100000,7}},
 {247,{280000,100000,100000,6}},
 {248,{350000,100000,100000,7}},
 {249,{420000,100000,100000,7}},
 {250,{420000,100000,100000,7}},
 {291,{320000,100000,100000,7}},
 {292,{360000,100000,100000,7}},
 {293,{400000,100000,100000,7}},
 {294,{500000,100000,100000,7}},
 {295,{220000,90000,100000,6}},
 {296,{180000,80000,100000,6}},
 {297,{220000,90000,100000,6}},
 {298,{280000,100000,100000,7}},
 {299,{320000,100000,100000,7}},
 {302,{160000,80000,100000,6}},
 {303,{200000,90000,100000,6}},
 {304,{280000,100000,100000,7}},
 {305,{380000,100000,100000,7}},
 {306,{160000,80000,100000,6}},
 {620,{130000,80000,100000,6}},
 {621,{190000,80000,100000,6}},
 {622,{240000,100000,100000,7}},
 {623,{300000,100000,100000,7}},
 {307,{200000,90000,100000,6}},
 {308,{280000,100000,100000,7}},
 {309,{140000,80000,100000,5}},
 {310,{260000,100000,100000,6}},
 {312,{200000,90000,100000,6}},
 {313,{280000,100000,100000,7}},
 {314,{140000,80000,100000,5}},
 {315,{260000,100000,100000,6}},
 {316,{140000,80000,100000,5}},
 {317,{260000,90000,100000,6}},
 {318,{340000,100000,100000,7}},
 {321,{260000,90000,100000,6}},
 {322,{280000,100000,100000,6}},
 {329,{400000,100000,100000,7}},

 {173,{120000,80000,100000,7}},
 {325,{40000,40000,100000,4}},
 {191,{60000,40000,100000,4}},
 {356,{60000,40000,100000,4}},
 {188,{90000,50000,100000,4}},
 {175,{100000,60000,100000,4}},
 {174,{90000,50000,100000,4}},
 {228,{90000,50000,100000,5}},
 {196,{100000,60000,100000,5}},
 {195,{70000,50000,100000,4}},
 {197,{80000,60000,100000,4}},
 {190,{70000,50000,100000,4}},
 {328,{90000,50000,100000,4}},
 {211,{100000,60000,100000,5}},
 {231,{70000,50000,100000,5}},
 {232,{110000,70000,100000,5}},
 {165,{150000,80000,100000,6}},
 {330,{150000,80000,100000,6}},
 {284,{150000,80000,100000,5}},
 {113,{260000,90000,100000,6}},
 {319,{220000,90000,100000,6}},
 {266,{260000,100000,100000,7}},
 {331,{1050000,100000,100000,7}},
 {408,{120000,60000,100000,4}},
 {397,{120000,70000,100000,5}},
 {171,{240000,90000,100000,7}},
 {352,{150000,80000,100000,6}},
 {8,{180000,80000,100000,6}},
 {236,{350000,100000,100000,6}},
 {193,{150000,80000,100000,6}},
 {163,{40000,90000,100000,6}},
 {281,{40000,100000,100000,6}},
 {64,{250000,90000,100000,6}},
 {252,{140000,80000,100000,6}},
 {253,{140000,80000,100000,6}},
 {267,{180000,80000,100000,6}},
 {265,{130000,80000,100000,6}},
 {254,{130000,80000,100000,6}},
 {270,{240000,90000,100000,6}},
 {184,{230000,90000,100000,6}},
 {262,{130000,70000,100000,5}},
 {179,{130000,70000,100000,5}},
 {181,{160000,80000,100000,6}},
 {186,{120000,60000,100000,5}},
 {257,{200000,90000,100000,6}},
 {264,{160000,80000,100000,6}},
 {258,{200000,90000,100000,6}},
 {285,{100000,70000,100000,5}},
 {255,{140000,80000,100000,6}},
 {272,{350000,100000,100000,6}},
 {161,{130000,80000,100000,6}},
 {170,{130000,80000,100000,6}},
 {177,{120000,70000,100000,5}},
 {260,{240000,90000,100000,6}},
 {287,{380000,100000,100000,7}},
 {289,{420000,100000,100000,7}},
 {256,{200000,90000,100000,6}},
 {259,{240000,90000,100000,6}},
 {271,{240000,90000,100000,6}},
 {185,{225000,90000,100000,6}},
 {278,{220000,90000,100000,6}},
 {178,{160000,80000,100000,6}},
 {282,{220000,90000,100000,6}},
 {283,{320000,100000,100000,7}},
 {268,{150000,80000,100000,6}},
 {273,{350000,100000,100000,7}},
 {274,{450000,100000,100000,7}},
 {361,{100000,60000,100000,5}},
};
int Port_Beta8UsesMemberStats(int chara){
 if(afNew(chara))return 1;
 if(Port_IsBeta25())return 0; if(mt_find(chara)!=((void*)0)||sx_find(chara)!=((void*)0))return 1;unsigned i;for(i=0;i<sizeof(sRound2Stats)/sizeof(sRound2Stats[0]);i++)if(sRound2Stats[i].id==chara)return 1;return 0;}
void Port_Beta8ApplyMemberStats(void *rows,int count){ if(Port_IsBeta25())return;
 unsigned i;if(!rows||count<0||count>4096)return;
 for(i=0;i<sizeof(sRound2Stats)/sizeof(sRound2Stats[0]);i++)if(sRound2Stats[i].id<count)
 memcpy((unsigned char*)rows+sRound2Stats[i].id*16,sRound2Stats[i].row,16);
 if(count>681){
  memcpy((unsigned char*)rows+680*16,(unsigned char*)rows+426*16,16);
  memcpy((unsigned char*)rows+681*16,(unsigned char*)rows+357*16,16);
 }
}
int Port_Beta8EffectTier(int chara){
 if(Port_IsBeta25())return 0;
 if(chara==164||chara==60||chara==229||chara==239||chara==230||chara==241||chara==244)return 2;
 switch(chara){case 225:case 226:case 235:case 238:return 1;default:return 0;}
}
float Port_Beta8AuraMultiplier(int chara){int tier=Port_Beta8EffectTier(chara);return chara==60||chara==164||chara==230||chara==241||chara==244?0xc00000p-23f:tier==2?0xacccccp-23f:tier==1?0x999999p-23f:0x800000p-23f;}

static int sSsj4Logical[12];
static unsigned sSsj4TraceCount;
int Port_Beta8Ssj4Object(int obj){ if(Port_IsBeta25())return 0; return obj>=0&&obj<12?sSsj4Logical[obj]:0;}
void Port_Beta8Ssj4Load(int obj,int chara,void*param){ if(Port_IsBeta25())return;
 unsigned char*p=(unsigned char*)param;int before;FILE*f;
 if(obj<0||obj>=12)return;sSsj4Logical[obj]=(chara==230||chara==241||chara==244)?chara:0;
 if(!sSsj4Logical[obj]||!p)return;before=p[0]|(p[1]<<8);p[0]=(p[0]&0xf0)|8;
 if(sSsj4TraceCount++<128){f=fopen("bt3_ssj4_lightning.log","a");if(f){fprintf(f,"ssj4-bind object=%d logical=%d flags_before=%04x flags_after=%04x\n",obj,chara,before,p[0]|(p[1]<<8));fclose(f);}}
}
void Port_Beta8Ssj4TraceAura(int obj,int flags){ if(Port_IsBeta25())return;
 static int last[12],logical[12];int c=Port_Beta8Ssj4Object(obj);FILE*f;
 if(!c||sSsj4TraceCount>=128)return;if(last[obj]==flags&&logical[obj]==c)return;last[obj]=flags;logical[obj]=c;sSsj4TraceCount++;
 f=fopen("bt3_ssj4_lightning.log","a");if(f){fprintf(f,"ssj4-aura object=%d logical=%d actual_flags=%04x enable_requested=%d\n",obj,c,flags,(flags&12)!=0);fclose(f);}
}
extern long long Port_CharaPowerValue(int,int);
extern int BtlCharApi_GetCostume(int),Port_NetActive(void),BattleReplay_IsActive(void);
static int FxPowerBand(long long p){
 if(p>=1000000000000000000LL)return 5;
 if(p>=100000000000000000LL)return 4;
 if(p>=1000000000000000LL)return 3;
 if(p>=100000000000000LL)return 2;
 return p>=10000000000000LL;
}
static int FxActive(int obj,int c){
 if(obj<0||c<0||Port_NetActive()||BattleReplay_IsActive())return 0;
 return FxPowerBand(Port_CharaPowerValue(c,BtlCharApi_GetCostume(obj)));
}
static struct {int obj,chara,band;float amount;} sRound3Charge[12];
void Port_Beta8ChargeReset(void){memset(sRound3Charge,0,sizeof(sRound3Charge));memset(sSsj4Logical,0,sizeof(sSsj4Logical));}
float Port_Beta8ChargeUpdate(int player,int obj,int chara,int charging){
 extern int Port_NetActive(void),BattleReplay_IsActive(void);float *v;
 if(player<0||player>=12)return 0;
 if(Port_NetActive()||BattleReplay_IsActive()||(!Port_Beta8EffectTier(chara)&&chara!=224&&chara!=234&&!FxActive(obj,chara))){sRound3Charge[player].amount=0;return 0;}
 int band=FxActive(obj,chara);if(sRound3Charge[player].band!=band||sRound3Charge[player].obj!=obj||sRound3Charge[player].chara!=chara)sRound3Charge[player].amount=0;
 sRound3Charge[player].band=band;sRound3Charge[player].obj=obj;sRound3Charge[player].chara=chara;v=&sRound3Charge[player].amount;
 *v+=charging?0xf5c28fp-27f:(-0xb851ebp-26f);if(*v<0)*v=0;if(*v>1)*v=1;return *v;
}
float Port_Beta8ChargeScale(int obj){int i;for(i=0;i<12;i++)if(sRound3Charge[i].obj==obj&&sRound3Charge[i].amount>0){
 int c=sRound3Charge[i].chara;if(!Port_Beta8EffectTier(c)&&c!=224&&c!=234)return 0x800000p-23f;float add=Port_Beta8EffectTier(c)==2?0xe66666p-24f:Port_Beta8EffectTier(c)==1?0xb33333p-24f:0x800000p-24f;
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
 if(afNew(source)||source==194)return afToken(source,target);

 { int mtT = mt_form_target(source, target); if (mtT >= 0) return mtT; }
 if(source>=529&&source<=531&&costume==0&&(target==((unsigned char)(129 + ((531) - 523)))||target==((unsigned char)(129 + ((532) - 523)))||target==531||target==532))return 255;
 if(source>=529&&source<=531&&costume==1&&(target==((unsigned char)(129 + ((532) - 523)))||target==532))return 255;
 if(source>=535&&source<=538&&costume==0&&(target==((unsigned char)(129 + ((539) - 523)))||target==539))return 255;
 if(source==112&&costume!=3&&(target==((unsigned char)(129 + ((555) - 523)))||target==555))return 255;
 if(source==112&&costume==3&&target!=((unsigned char)(129 + ((555) - 523)))&&target!=555)return 255;
 if((source==445||source==446||source==549||source==556)&&costume>=4&&(target==((unsigned char)(129 + ((550) - 523)))||target==550))return 255;
 if((source==445||source==446)&&(target==354||target==358||target==189||target==193))return 255;


 if (source == 80 && target == 175 && costume != 5) return 175;
 { int sxT = sx_resolve(source, target); if (sxT >= 0) return sxT; }
 if (source == 73 && costume == 1 && (target == 199 || target == 314 || target == 315)) return 255;
 if(source>=330&&source<=450){
  int k;
  if(target<0||target==255)return target;

  if((costume==1||costume==2||costume==6||costume==7)&&b25_is_goku_dbs(source)&&target==198)return 255;
  if((costume==1||costume==2)&&b25_is_vegeta_dbs(source)&&target==201)return 255;
  if(costume<6&&b25_is_goku_dbs(source)&&target==199)return 255;
  if(b25_is_vegeta_dbs(source)&&(target==200||target==182))return 255;
  if(costume==1&&source>=440&&source<=443&&target==246)return 255;
  if(source==352&&costume!=1&&target==551)return 255;
  if(source==368&&costume!=1&&target==552)return 255;
  if((source==400||source==370)&&costume!=1&&target==553)return 255;
  if(source==372&&costume!=1&&target==554)return 255;
  if(source==444&&costume==1&&(target==241||target==242||target==406||target==407))return 255;
  if(source==360&&(costume==0||costume==2)&&target==252)return 255;
  if(source>=389&&source<=391&&costume>=1&&(target==225||target==226||target==390||target==391))return 255;
  if((source==122||source==240||source==236)&&costume==2&&target==38)return 255;
  if((source>=506&&source<=508)&&costume!=4&&target==509)return 255;

  if(b25_is_vegeta_dbs(source)&&costume!=6&&target==72)return 255;

  if(b25_is_goku_dbs(source)&&(costume<5||costume==7)&&(target==83||target==212||target==236||target==422||target==377||target==401))return 255;

  if(((source>=435&&source<=439)||source==350)&&costume!=1&&target==239)return 255;
  if(target>=165&&target<=252)return target-165+330;

  if(((source>=435&&source<=439)||source==350||(source==404&&costume==1))&&target>=91&&target<=95)return 435+(target-91);

  if(source>=440&&source<=443){
   if(target==17)return 440;if(target==18)return 441;if(target==19)return 442;if(target==21)return 443;
  }

  if(source==445||source==446){
   if(target==39)return 445;if(target==40)return 446;
  }

  if(source==447||source==448){if(target==51)return 447;if(target==52)return 448;}
  if(source==449||source==450){if(target==110)return 449;if(target==53)return 450;}
  for(k=0;k<33;k++)if(b25_stock_slot(418+k)==target)return 418+k;
  return target;
 }
 if(source==285&&target==109)return 255;
 if(source==323&&target==188)return costume==1?326:255;if(source==324&&target==180)return costume==1?327:255;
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
 if((source==159||source==160)&&target==17)return (costume<=1)?255:163;
 if((source==159||source==160)&&target==18)return (costume<=2)?255:281;
 if(source==163&&target==18)return (costume<=2)?255:281;
 if((source==39||source==40)&&target==74)return (costume<=1)?255:312;
 if((source==39||source==40||source==312)&&target==193)return (costume<=2)?255:313;
 if(((source>=91&&source<=95)||source==596||source==597)&&target==96)return (costume!=4)?255:295;
 if(source==93&&(costume==0||costume==4)&&target==94)return 596;
 if((source==596||source==597)&&costume!=0&&target==95)return 255;
 if(source==94&&target==95)return (costume!=0)?255:95;
 if(source==95&&costume==0&&target==94)return 597;
 if((source==31||source==32)&&costume==0&&target==33)return 255;
 if((source==309||source==310)&&costume==3&&(target==196||target==122))return 255;
 if((source==297||source==298)&&costume==0&&(target==128||target==96))return 255;
 if((source==77&&costume==0)||((source==79||source==121)&&(costume==0||costume==1)))return 255;
 if(source==123&&costume==0&&target==124)return 255;
 if(source==284&&target==46)return 13;
 if(source==107&&costume==3&&target==108)return 255;
 if((source>=3&&source<=6)&&costume!=4&&target==200)return 255;
 return Port_Beta8FormTarget(source,target);
}
int Port_Beta8FormSlotTargetForCostume(int source,int costume,int slot,int target){
 if(afNew(source)||source==194)return afToken(source,target);

 if(slot==4){int extra=Port_Beta8ExtraFormField(source,costume,slot,0);if(extra>=0)target=extra;}
 if(target==255)return Port_Beta8FormSlotTarget(source,slot,target);
 return Port_Beta8CostumeFormTarget(source,costume,target);
}
int Port_Beta8TransformCostume(int source,int costume,int target){
 if((source==657&&target==194)||(source==194&&target==657))return costume==1&&afReady(194); if(afNew(target))return 0;

 if((source==257&&target==515)||(source==515&&target==257))return 0;
 if(source==112&&target==555)return 0;
 if(source==555&&target==112)return 3;
 if(mt_find(source)!=((void*)0)&&mt_find(target)!=((void*)0)){
  if(source==480&&costume==1)return 0;
  if((source>=482&&source<=485)&&(target>=486&&target<=488))return (costume>=5)?2:(costume>=2?0:costume);
  return costume;
 }
 if((source==81||source==243||source==74||source==193)&&(target>=486&&target<=488))return 2;
 if((source==562||source==563)&&(target>=486&&target<=488))return 2;
 if((source==46||source==47||source==565)&&costume==2&&(target==48||target==49||target==50||target==567))return 2;
 if((source==44||source==45||source==566)&&costume==3&&(target==48||target==49||target==50||target==567))return 2;
 if((source==578||source==579)&&target==580)return 0;
 if(target>=599&&target<=619&&sx_find(target)!=((void*)0)&&costume>=sx_find(target)->costumes)return 0;

 if(source==444&&costume==4&&(target==406||target==407))return 1;

 if((source==62&&target==317)||(source==195&&(target==592||target==593))||(source==197&&(target==594||target==595)))return 0;
 if(source==77&&target==188)return 0;
 if(source==80&&target==175)return 0;
 if(sx_find(source)!=((void*)0)||sx_find(target)!=((void*)0))return costume;
 if((source==328&&target==190)||(source==190&&target==328))return costume;
 if((source==326&&target==323)||(source==323&&target==326))return costume;
 if((source==327&&target==324)||(source==324&&target==327))return costume;
 if((source==75&&target==174)||(source==174&&target==75))return costume;
 if((source==80&&target==175)||(source==175&&target==80))return costume;
 if((source==71&&target==228)||(source==228&&target==71))return costume;

 if(source==112&&target==113&&costume==2)return 2;
 if(source==112&&target==113&&!Port_Beta8CostumeSelectable(113,costume))return 0;
 if(source==121&&target==196)return 0;
 if(source==316&&target==12)return 3;
 if((source==29||source==309||source==310||source==318||source==244)&&(target==309||target==310||target==318||target==244))return costume==3?3:5;
 if(source==11&&target==180&&costume==3)return 0;
 if(target==202&&costume==3)return 2;
 if(source==202&&target==34&&costume==2)return 3;
 if((source>=3&&source<=6)&&costume==4&&target==200)return 4;
 if(source==200&&costume==4&&(target>=3&&target<=6))return 4;
 if((source==39||source==40||source==312||source==313)&&(target==39||target==40||target==312||target==313))return costume;
 if((source==73||source==314||source==315||source==199||source==329)&&(target==73||target==314||target==315||target==199||target==329))return costume;
 if((source==159||source==160||source==163||source==281)&&(target==159||target==160||target==163||target==281))return costume;
 if((source>=91&&source<=95||source==295)&&(target>=91&&target<=95||target==295))return costume;
 if((source==97||(source>=296&&source<=299))&&(target==97||(target>=296&&target<=299)))return costume;
 if((source==1||source==232)&&(target==1||target==232))return costume;
 if(source==29&&target==311)return 4;
 if(source==29&&target==30)return 2;
 if((source==309||source==310)&&target==29)return costume==3?3:5;
 if((source==244||source==318)&&target==29)return 5;
 if(source==311&&target==29)return 4;
 if(source==30&&target==29)return 2;
 if((b25_is_goku_dbs(source)&&b25_is_goku_dbs(target))||(b25_is_vegeta_dbs(source)&&b25_is_vegeta_dbs(target))||(b25_is_gohan_dbs(source)&&b25_is_gohan_dbs(target)))return costume;
 if(source>=291&&source<=294)return 0;
 if(source==114&&target==114)return 1;
 if(source==284&&target==13)return 4;
 return costume;
}
int Port_Beta8HasFormPolicy(int source,int costume){
 if(afNew(source)||(source==194&&afReady(657)&&(costume==0||(costume==1&&afReady(194))))||afBaseGT(source,costume))return 1;

 if(source==329||source==176)return 1;
 if(source==285)return 1;
 if(source>=330&&source<=450)return 1;
 if(mt_find(source)!=((void*)0))return 1;
 if(sx_find(source)!=((void*)0))return 1;
 int i;if((source==159||source==160||source==13)&&costume==4)return 1;
 if(source==12||(source==20&&costume==2)||source==30||source==98||source==99||source==165||source==232||source==22||source==39||source==40||source==74||source==81||source==112||source==259||source==323||source==324||source==325||source==320||source==321||source==322||source==179||source==181||source==193||source==194||source==264||source==271||source==110||source==29||source==73||source==10||source==233||source==146||source==114||source==255||source==77||source==79||source==121||source==123||source==267||(source>=105&&source<=108))return 1;
 for(i=0;i<((int)(sizeof(sFormParams) / sizeof(sFormParams[0])));i++)if(sFormParams[i].id==source)return 1;return 0;
}



static int b8_reviewed_cost_tier(int c){
 switch(c){
 case 0:case 1:case 3:case 7:case 11:case 12:case 13:case 14:case 17:case 20:case 29:case 31:case 34:case 39:case 41:case 44:case 46:case 48:case 51:case 73:case 74:case 110:case 122:case 159:case 161:case 170:case 620:case 178:case 214:case 215:case 224:case 234:return 0;
 case 2:case 4:case 8:case 15:case 18:case 32:case 35:case 40:case 42:case 45:case 47:case 49:case 52:case 53:case 160:case 165:case 193:case 216:case 220:case 225:case 235:case 240:case 282:case 302:case 306:case 621:case 309:case 314:case 316:return 1;
 case 5:case 9:case 16:case 19:case 33:case 36:case 43:case 166:case 218:case 221:case 226:case 238:case 281:case 303:case 307:case 622:case 312:return 2;
 case 6:case 21:case 50:case 149:case 172:case 219:case 222:case 229:case 237:case 239:case 283:case 304:case 308:case 623:case 310:case 313:case 315:return 3;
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
 if(afNew(source)||(source==194&&afReady(657)&&(costume==0||(costume==1&&afReady(194))))){
  if(param&&(source==194||afReady(source)))afParams(source,costume,param);
  return;
 }

 unsigned char*p=(unsigned char*)param;int j;if(!p)return;Port_Beta8PatchFormParam(source,param);
 if(source==66&&costume==1)for(j=0;j<4;j++)if(p[0x98+j]==67)p[0x98+j]=191;
 if(source==285||source==255){
  for(j=0;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;p[0xa8+j]=255;}
  p[0xac]=255;
  if(source==285){p[0x98]=109;p[0xa4]=8;p[0xac]=0;}
 }
 if(source==323||source==324||source==190||source==326||source==327||source==328){
  int back=source==326||source==327||source==328;
  for(j=0;j<4;j++){p[0x9c+j]=p[0x98+j]!=255&&!back;p[0xa0+j]=back?1:0;p[0xa4+j]=p[0x98+j]==255?0:back?1:3;p[0xa8+j]=255;}
  p[0xac]=back?255:0;
  if(!back&&costume==0){for(j=0;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;}p[0xac]=255;}


  if(source==323&&costume==1){p[0x98]=188;p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;p[0xac]=0;}
  if(source==324&&costume==1){p[0x98]=180;p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;p[0xac]=0;}
  if(source==190&&costume==2){p[0x98]=((unsigned char)(129 + ((591) - 523)));p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;p[0xac]=0;}
 }
 if((source==260||source==287)&&costume==1){for(j=0;j<4;j++)if(p[0x98+j]==143){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;p[0xa8+j]=255;if(p[0xac]==j)p[0xac]=255;}}


 if(source==195||source==197){
  for(j=0;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;p[0xa8+j]=255;}
  p[0x98]=source==195?((unsigned char)(129 + ((592) - 523))):((unsigned char)(129 + ((594) - 523)));p[0x9c]=1;p[0xa4]=2;
  p[0x99]=source==195?((unsigned char)(129 + ((593) - 523))):((unsigned char)(129 + ((595) - 523)));p[0x9d]=1;p[0xa5]=2;
  p[0xac]=0;
 }
 if((source==71||source==80)&&(costume==0||costume==1)){
  for(j=0;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;p[0xa8+j]=255;}
  p[0xac]=255;
 }
 if(source==75&&costume==0){
  for(j=0;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;p[0xa8+j]=255;}
  p[0xac]=255;
 }
 if(source==75&&costume==2){
  p[0x98]=((unsigned char)(129 + ((590) - 523)));p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;
  for(j=1;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;}
  p[0xac]=0;
 }
 if((source==31||source==32)&&costume==0){
  for(j=0;j<4;j++)if(p[0x98+j]==33){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;if(p[0xac]==j)p[0xac]=255;}
 }
 if(source==297&&costume==0){
  for(j=0;j<4;j++)if(p[0x98+j]==128){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;if(p[0xac]==j)p[0xac]=255;}
 }
 if(source==29){
  for(j=0;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;p[0xa8+j]=255;}
  p[0xac]=255;
  if(costume==2){p[0x98]=30;p[0x9c]=1;p[0xa4]=3;p[0xac]=0;}
  else if(costume==3){p[0x98]=31;p[0x9c]=1;p[0xa4]=2;p[0x99]=32;p[0x9d]=1;p[0xa5]=2;p[0xac]=0;}
  else if(costume==4){p[0x98]=33;p[0x9c]=1;p[0xa4]=2;p[0xac]=0;}
  else if(costume==5){
   const unsigned char targets[4]={31,32,196,122};
   for(j=0;j<4;j++){p[0x98+j]=targets[j];p[0x9c+j]=1;p[0xa0+j]=0;p[0xa4+j]=targets[j]==196?4:2;p[0xa8+j]=255;}
   p[0xac]=0;
  }
 }
 if((source==309||source==310)&&costume==3){
  for(j=0;j<4;j++)if(p[0x98+j]==196||p[0x98+j]==122){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;if(p[0xac]==j)p[0xac]=255;}
 }
 if((source==79||source==121)&&(costume==0||costume==1)){
  for(j=0;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;p[0xa8+j]=255;}
  p[0xac]=255;
 }
 if(source==123&&costume==0){
  for(j=0;j<4;j++)if(p[0x98+j]==124){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;if(p[0xac]==j)p[0xac]=255;}
 }
 if(source==77&&costume==0){
  for(j=0;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;p[0xa8+j]=255;}
  p[0xac]=255;
 }
 if(source==1&&costume==4){
  for(j=0;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;p[0xa8+j]=255;}
  p[0x98]=232;p[0x9c]=1;p[0xa4]=2;p[0xac]=0;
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
 if(source==309)p[0xac]=1;if(source==310)p[0xac]=2;if(source==244)p[0xac]=255;if(source==311)p[0xac]=255;

 if(source==39||source==40||source==74||source==193||source==73){
  const unsigned char sword0[]={40,74,193,255},sword1[]={74,193,255,39},gt0[]={193,255,255,255},gt1[]={255,255,255,74},bardock[]={176,232,199,165};
  const unsigned char*t=source==39?sword0:source==40?sword1:source==74?gt0:source==193?gt1:bardock;
  for(j=0;j<4;j++){p[0x98+j]=t[j];p[0x9c+j]=(t[j]!=255&&!(j==3&&source!=73))?1:0;p[0xa0+j]=(j==3&&source!=73)?1:0;p[0xa4+j]=(j==3&&source!=73)?1:2;p[0xa8+j]=255;}
  p[0xac]=source==73?3:source==193?255:0;
  if(source==73){p[0xa0]=2;p[0xa4]=3;}
 }
 if(source>=312&&source<=315){for(j=0;j<4;j++)p[0x9c+j]=(p[0x98+j]!=255&&j!=3)?1:0;p[0xac]=source==314?1:source==315?2:source==313?255:0;}
 if(source==259||source==325||source==320||source==321||source==322||source==179||source==181||source==194||source==264||source==267||source==271||(source==110&&costume==2)){
  for(j=0;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;p[0xa8+j]=255;}p[0xac]=255;
 }
 if((source==22&&p[0x9b]==155)||(source==112&&p[0x9b]==61)||(source==81&&p[0x9b]==73)){p[0x9b]=255;p[0x9f]=0;}
 if(source==61)for(j=0;j<4;j++)if(p[0x98+j]==112){p[0x98+j]=255;p[0x9c+j]=0;}

 if(source==165||source==232){
  for(j=0;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=j==3;p[0xa4+j]=j==3?1:0;p[0xa8+j]=255;}
  p[0x9b]=source==165?20:(costume==2?20:1);p[0xac]=255;
 }
 if(source==98||source==99)for(j=0;j<4;j++)if(p[0x98+j]==78){p[0x98+j]=255;p[0x9c+j]=0;}
 if((source==93||source==95)&&(costume==0||costume==4)){
  const unsigned char add[2]={source==93?(costume==0?95:96):((unsigned char)(129 + ((596) - 523))),((unsigned char)(129 + ((597) - 523)))};
  int ai;if(source==93){for(j=0;j<3;j++)if(p[0x98+j]==94){p[0x98+j]=((unsigned char)(129 + ((596) - 523)));p[0x9c+j]=1;p[0xa0+j]=0;p[0xa4+j]=2;}}
  for(ai=0;ai<2;ai++)if(add[ai]!=255){
   int placed=0;for(j=0;j<3;j++)if(p[0x98+j]==add[ai]){placed=1;break;}
   if(!placed)for(j=0;j<3;j++)if(p[0x98+j]==255||(costume!=0&&p[0x98+j]==95)||(costume!=4&&p[0x98+j]==96)){
    p[0x98+j]=add[ai];p[0x9c+j]=1;p[0xa0+j]=0;p[0xa4+j]=2;break;
   }
  }
 }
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
 if(source==6){
  if(costume==0||costume==2){
   p[0x98]=4;p[0x9c]=0;p[0xa0]=1;p[0xa4]=1;
   p[0x99]=5;p[0x9d]=0;p[0xa1]=1;p[0xa5]=1;
  }else if(p[0x9a]==255){
   p[0x9a]=5;p[0x9e]=0;p[0xa2]=1;p[0xa6]=1;
  }
 }
 B8BardockPatchCostume(source,costume,p);

 if((source>=91&&source<=95)&&costume!=4){
  for(j=0;j<4;j++)if(p[0x98+j]==96||(costume==5&&p[0x98+j]==95)){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;if(p[0xac]==j)p[0xac]=255;}
 }
 if((source>=105&&source<=108)&&costume==3){
  for(j=0;j<4;j++)if(p[0x98+j]==108){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;if(p[0xac]==j)p[0xac]=255;}
 }

 if(source==159||source==160||source==163){
  if(costume<=1){for(j=0;j<4;j++)if(p[0x98+j]==17||p[0x98+j]==18){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;if(p[0xac]==j)p[0xac]=255;}}
  else if(costume==2){for(j=0;j<4;j++)if(p[0x98+j]==18){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;if(p[0xac]==j)p[0xac]=255;}}
 }

 if(source==39||source==40||source==312){
  if(costume<=1){for(j=0;j<4;j++)if(p[0x98+j]==74||p[0x98+j]==193){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;if(p[0xac]==j)p[0xac]=255;}}
  else if(costume==2){for(j=0;j<4;j++)if(p[0x98+j]==193){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;if(p[0xac]==j)p[0xac]=255;}}
 }
 if(source>=330&&source<=450){
  static const struct {
   int id;
   unsigned char tgt[4], cost[4], down[4], stock[4], r3;
  } b25f[] = {

   {444, {241,242,255,255}, {1,1,0,0}, {0,0,0,0}, {1,2,0,0}, 0},
   {406, {242,255,255, 23}, {1,0,0,0}, {0,0,0,1}, {2,0,0,1}, 0},
   {407, {255,255,241, 23}, {0,0,0,0}, {0,0,1,1}, {0,0,1,1}, 255},

   {445, { 40,189,193,255}, {1,1,1,0}, {0,0,0,0}, {1,2,3,0}, 0},
   {446, {189,193,255, 39}, {1,1,0,0}, {0,0,0,1}, {1,2,0,1}, 0},
   {354, {193,255, 40, 39}, {1,0,0,0}, {0,0,1,1}, {2,0,1,1}, 0},
   {358, {255,255,189, 39}, {0,0,0,0}, {0,0,1,1}, {0,0,1,1}, 255},

   {447, { 52,166,177,122}, {1,1,1,1}, {0,0,0,0}, {1,1,2,3}, 0},
   {448, {166,177,122, 51}, {1,1,1,0}, {0,0,0,1}, {1,2,3,1}, 0},
   {331, {((unsigned char)(129 + ((598) - 523))),177,122, 51}, {1,1,1,0}, {0,0,0,1}, {1,2,3,1}, 0},
   {342, {122,255,166, 51}, {1,0,0,0}, {0,0,1,1}, {2,0,1,1}, 0},
   {430, {255,255,177, 51}, {0,0,0,0}, {0,0,1,1}, {0,0,1,1}, 255},

   {449, { 53, 59, 58, 62}, {1,1,1,1}, {0,0,0,0}, {1,1,2,3}, 0},
   {450, { 59, 58, 62,110}, {1,1,1,0}, {0,0,0,1}, {1,2,3,1}, 0},
   {431, { 58, 62,219,110}, {1,1,1,0}, {0,0,0,1}, {1,2,3,1}, 0},
   {432, { 62,219, 59,110}, {1,1,0,0}, {0,0,1,1}, {2,3,1,1}, 0},
   {433, {219,255, 58,110}, {1,0,0,0}, {0,0,1,1}, {3,0,1,1}, 0},
   {384, {255,255, 62,110}, {0,0,0,0}, {0,0,1,1}, {0,0,1,1}, 255},

   {435, { 92, 93, 94, 95}, {1,1,1,1}, {0,0,0,0}, {1,2,2,3}, 0},
   {436, { 93, 94, 95, 91}, {1,1,1,0}, {0,0,0,1}, {1,2,3,1}, 0},
   {437, { 94, 95,185, 91}, {1,1,1,0}, {0,0,0,1}, {1,2,3,1}, 0},
   {438, { 95,185,255, 91}, {1,1,0,0}, {0,0,0,1}, {1,2,0,1}, 0},
   {439, {185,255, 94, 91}, {1,0,0,0}, {0,0,1,1}, {2,0,1,1}, 0},
   {350, {255, 94, 95, 91}, {0,0,0,0}, {0,1,1,1}, {0,1,1,1}, 255},

   {440, { 18, 19, 21,246}, {1,1,1,1}, {0,0,0,0}, {1,1,2,3}, 0},
   {441, { 19, 21,246, 17}, {1,1,1,0}, {0,0,0,1}, {1,2,3,1}, 0},
   {442, { 21,246, 18, 17}, {1,1,0,0}, {0,0,1,1}, {1,2,1,1}, 0},
   {443, {246,255, 19, 17}, {1,0,0,0}, {0,0,1,1}, {2,0,1,1}, 0},
   {411, {255,255, 21, 17}, {0,0,0,0}, {0,0,1,1}, {0,0,1,1}, 255},

   {408, {255,232,165,255}, {0,1,1,0}, {0,0,0,0}, {0,2,3,0}, 255},
   {396, {232,165,255,243}, {1,1,0,0}, {0,0,0,1}, {1,2,0,1}, 0},
   {397, {165,255,255,243}, {1,0,0,0}, {0,0,0,1}, {2,0,0,1}, 0},
   {330, {255,255,232,243}, {0,0,0,0}, {0,0,1,1}, {0,0,1,1}, 255},

   {425, {255,255,255,255}, {0,0,0,0}, {0,0,0,0}, {0,0,0,0}, 255},
   {404, {255,255,255,255}, {0,0,0,0}, {0,0,0,0}, {0,0,0,0}, 255}
  };
  int k;
  for(k=0;k<(int)(sizeof(b25f)/sizeof(b25f[0]));k++){
   if(b25f[k].id==source){
    for(j=0;j<4;j++){p[0x98+j]=b25f[k].tgt[j];p[0x9c+j]=b25f[k].cost[j];p[0xa0+j]=b25f[k].down[j];p[0xa4+j]=b25f[k].stock[j];p[0xa8+j]=255;}
    p[0xac]=b25f[k].r3;
    break;
   }
  }

  {
   static const struct { int id; unsigned char prev1, prev2; } b25p[] = {
    {363,179,167},{364,179,167},{344,167, 74},{401,212,179},{377, 83,167},{366,184,183},{349,183, 63},{357,190,255},
    {382,216,215},{381,215,255},{370,235,255},{391,225,255},{405,238,229},{387,223,255},{368,202,255},
    {407,241,255},{358,189, 40},{430,177, 52},{342,166, 52},{384, 62, 59},{433, 58, 53},{432, 59, 53},
    {439, 94, 93},{411, 21, 18},{443, 19, 18},{330,232,255}
   };
   for(k=0;k<(int)(sizeof(b25p)/sizeof(b25p[0]));k++){
    if(b25p[k].id==source){
     if(p[0x9a]==255&&b25p[k].prev1!=255){p[0x9a]=b25p[k].prev1;p[0x9e]=0;p[0xa2]=1;p[0xa6]=1;}
     if(p[0x99]==255&&b25p[k].prev2!=255){p[0x99]=b25p[k].prev2;p[0x9d]=0;p[0xa1]=1;p[0xa5]=1;}
     break;
    }
   }
  }

  if(b25_is_vegeta_dbs(source)){
   for(j=0;j<4;j++)if(p[0x98+j]==200||p[0x98+j]==182||(costume!=6&&p[0x98+j]==72)){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;if(p[0xac]==j)p[0xac]=255;}
  }

  if(b25_is_goku_dbs(source)&&(costume<5||costume==7)){
   for(j=0;j<4;j++)if(p[0x98+j]==83||p[0x98+j]==212||p[0x98+j]==236){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;if(p[0xac]==j)p[0xac]=255;}
  }

  if(((costume==1||costume==2||costume==6||costume==7)&&b25_is_goku_dbs(source))||((costume==1||costume==2)&&b25_is_vegeta_dbs(source))){
   int blk=b25_is_goku_dbs(source)?198:201;
   for(j=0;j<4;j++)if(p[0x98+j]==blk){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;if(p[0xac]==j)p[0xac]=255;}
  }
  if(costume<6&&b25_is_goku_dbs(source)){
   for(j=0;j<4;j++)if(p[0x98+j]==199){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;if(p[0xac]==j)p[0xac]=255;}
  }
  if(costume==1&&(source>=440&&source<=443)){
   for(j=0;j<4;j++)if(p[0x98+j]==246){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;if(p[0xac]==j)p[0xac]=255;}
  }

  if(costume==5||costume==6){
   if(source==344){
    if(costume==6){p[0x98]=83;p[0x9c]=2;p[0xa0]=0;p[0xa4]=2;p[0x99]=199;p[0x9d]=2;p[0xa1]=0;p[0xa5]=2;p[0xac]=0;}
    else{p[0x99]=83;p[0x9d]=2;p[0xa1]=0;p[0xa5]=2;}
   }
   if(source==363){p[0x98]=83;p[0x9c]=2;p[0xa0]=0;p[0xa4]=2;p[0xac]=0;}
   if(source==364){p[0x98]=83;p[0x9c]=2;p[0xa0]=0;p[0xa4]=2;p[0x99]=179;p[0x9d]=0;p[0xa1]=1;p[0xa5]=1;p[0x9a]=167;p[0x9e]=0;p[0xa2]=1;p[0xa6]=1;p[0x9b]=119;p[0x9f]=0;p[0xa3]=1;p[0xa7]=1;p[0xac]=0;}
   if(source==422){unsigned char bk=(costume==5)?198:179;p[0x98]=212;p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;p[0x99]=236;p[0x9d]=2;p[0xa1]=0;p[0xa5]=2;p[0x9a]=bk;p[0x9e]=0;p[0xa2]=1;p[0xa6]=1;p[0x9b]=119;p[0x9f]=0;p[0xa3]=1;p[0xa7]=1;p[0xac]=0;}
   if(source==377){unsigned char bk=(costume==5)?198:179;p[0x98]=236;p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;p[0x99]=bk;p[0x9d]=0;p[0xa1]=1;p[0xa5]=1;p[0x9a]=83;p[0x9e]=0;p[0xa2]=1;p[0xa6]=1;p[0x9b]=119;p[0x9f]=0;p[0xa3]=1;p[0xa7]=1;p[0xac]=0;}
   if(source==401){unsigned char bk=(costume==5)?198:179;p[0x98]=255;p[0x9c]=0;p[0xa0]=0;p[0xa4]=0;p[0x99]=bk;p[0x9d]=0;p[0xa1]=1;p[0xa5]=1;p[0x9a]=212;p[0x9e]=0;p[0xa2]=1;p[0xa6]=1;p[0x9b]=83;p[0x9f]=0;p[0xa3]=1;p[0xa7]=1;p[0xac]=255;}
   if(source==349){
    if(costume==6){p[0x98]=201;p[0x9c]=2;p[0xa0]=0;p[0xa4]=2;p[0x99]=72;p[0x9d]=2;p[0xa1]=0;p[0xa5]=2;p[0xac]=0;}
   }
   if(source==366&&costume==6){p[0x98]=72;p[0x9c]=2;p[0xa0]=0;p[0xa4]=2;p[0xac]=0;}
   if(source==425&&costume==6){p[0x98]=255;p[0x9c]=0;p[0xa0]=0;p[0xa4]=0;p[0x99]=255;p[0x9d]=0;p[0xa1]=0;p[0xa5]=0;p[0x9a]=201;p[0x9e]=0;p[0xa2]=1;p[0xa6]=1;p[0x9b]=60;p[0x9f]=0;p[0xa3]=1;p[0xa7]=1;p[0xac]=255;}
  }

  if(costume==7){
   if(source==344){p[0x98]=199;p[0x9c]=2;p[0xa0]=0;p[0xa4]=2;p[0x99]=255;p[0x9d]=0;p[0xa1]=0;p[0xa5]=0;p[0x9a]=167;p[0x9e]=0;p[0xa2]=1;p[0xa6]=1;p[0xac]=0;}
   if(source==364){p[0x98]=255;p[0x9c]=0;p[0xa0]=0;p[0xa4]=0;p[0x99]=179;p[0x9d]=0;p[0xa1]=1;p[0xa5]=1;p[0x9a]=167;p[0x9e]=0;p[0xa2]=1;p[0xa6]=1;p[0x9b]=119;p[0x9f]=0;p[0xa3]=1;p[0xa7]=1;p[0xac]=255;}
  }

  if(costume==1){
   if(source==350){p[0x98]=239;p[0x9c]=2;p[0xa0]=0;p[0xa4]=2;p[0x99]=94;p[0x9d]=0;p[0xa1]=1;p[0xa5]=1;p[0x9a]=95;p[0x9e]=0;p[0xa2]=1;p[0xa6]=1;p[0x9b]=91;p[0x9f]=0;p[0xa3]=1;p[0xa7]=1;p[0xac]=0;}
   if(source==404){p[0x98]=255;p[0x9c]=0;p[0xa0]=0;p[0xa4]=0;p[0x99]=95;p[0x9d]=0;p[0xa1]=1;p[0xa5]=1;p[0x9a]=185;p[0x9e]=0;p[0xa2]=1;p[0xa6]=1;p[0x9b]=94;p[0x9f]=0;p[0xa3]=1;p[0xa7]=1;p[0xac]=255;}
  }

  if(source==444&&costume==1){
   for(j=0;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;}
   p[0xac]=255;
  }

  if(source==389&&costume>=1){
   for(j=0;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;}
   p[0xac]=255;
  }
  if(source==390&&costume>=1){
   for(j=0;j<4;j++)if(p[0x98+j]==226){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;if(p[0xac]==j)p[0xac]=255;}
  }
  if((source==110||source==53||source==249||source==172)&&costume==3){
   for(j=0;j<4;j++)if(p[0x98+j]==54){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;if(p[0xac]==j)p[0xac]=255;}
   if(source==172&&p[0x9a]==255){p[0x9a]=249;p[0x9e]=0;p[0xa2]=1;p[0xa6]=1;}
  }
  if(source==360&&(costume==0||costume==2)){
   for(j=0;j<4;j++)if(p[0x98+j]==252){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;if(p[0xac]==j)p[0xac]=255;}
  }

  for(j=0;j<3;j++){p[0xB4+j]=255;p[0xAE + j]=0;p[0xB1+j]=0;p[0xB7+j]=255;for(k=0;k<4;k++)p[0xBA+4*j+k]=255;}
  if(b25_is_goku_dbs(source)||b25_is_vegeta_dbs(source)){
   int obj=b25_is_goku_dbs(source)?34:3,prt=b25_is_goku_dbs(source)?60:119;
   p[0xB4]=51;p[0xAE]=4;p[0xB1]=2;p[0xB7]=(unsigned char)obj;p[0xBA]=(unsigned char)prt;
   p[0xB5]=110;p[0xAF]=4;p[0xB2]=1;p[0xB8]=(unsigned char)obj;p[0xBE]=(unsigned char)prt;
  }else if(source==367||source==368){
   p[0xB4]=206;p[0xAE]=3;p[0xB1]=2;p[0xB7]=204;p[0xBA]=204;
  }else if(source==369||source==370||source==400){
   p[0xB4]=206;p[0xAE]=3;p[0xB1]=2;p[0xB7]=202;p[0xBA]=202;
  }else if(source==359){
   if(costume>=2){p[0xB4]=255;p[0xAE]=0;p[0xB1]=0;p[0xB7]=255;p[0xBA]=255;}
   else{p[0xB4]=195;p[0xAE]=4;p[0xB1]=2;p[0xB7]=190;p[0xBA]=190;}
  }else if(source==426||source==355||source==357){
   if(costume>=4){p[0xB4]=255;p[0xAE]=0;p[0xB1]=0;p[0xB7]=255;p[0xBA]=255;}
   else{p[0xB4]=195;p[0xAE]=4;p[0xB1]=2;p[0xB7]=194;p[0xBA]=194;}
  }
 }
 if(source==73&&costume==1){for(j=0;j<4;j++)if(p[0x98+j]==314||p[0x98+j]==199){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;}}
 if(source==73&&costume==4){
  p[0x98]=165;p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;
  p[0x99]=232;p[0x9d]=1;p[0xa1]=0;p[0xa5]=2;
  p[0x9a]=199;p[0x9e]=1;p[0xa2]=0;p[0xa6]=2;
  p[0x9b]=243;p[0x9f]=1;p[0xa3]=0;p[0xa7]=2;
  p[0xac]=0;
 }

 if(source==445){
  p[0x98]=40;p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;
  p[0x99]=((unsigned char)(129 + ((549) - 523)));p[0x9d]=1;p[0xa1]=0;p[0xa5]=2;
  p[0x9a]=((unsigned char)(129 + ((556) - 523)));p[0x9e]=2;p[0xa2]=0;p[0xa6]=2;
  if(costume<4){p[0x9b]=((unsigned char)(129 + ((550) - 523)));p[0x9f]=2;p[0xa3]=0;p[0xa7]=2;}else{p[0x9b]=255;p[0x9f]=0;p[0xa3]=0;p[0xa7]=0;}
  p[0xac]=0;
 }
 if(source==446){
  p[0x98]=((unsigned char)(129 + ((549) - 523)));p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;
  p[0x99]=((unsigned char)(129 + ((556) - 523)));p[0x9d]=2;p[0xa1]=0;p[0xa5]=2;
  if(costume<4){p[0x9a]=((unsigned char)(129 + ((550) - 523)));p[0x9e]=2;p[0xa2]=0;p[0xa6]=2;}else{p[0x9a]=255;p[0x9e]=0;p[0xa2]=0;p[0xa6]=0;}
  p[0x9b]=39;p[0x9f]=0;p[0xa3]=1;p[0xa7]=1;
  p[0xac]=0;
 }
 if(source==351&&costume==1){p[0x98]=187;p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;p[0x99]=((unsigned char)(129 + ((551) - 523)));p[0x9d]=1;p[0xa1]=0;p[0xa5]=2;for(j=2;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;}p[0xac]=0;}
 if(source==352&&costume==1){p[0x98]=((unsigned char)(129 + ((551) - 523)));p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;p[0x99]=255;p[0x9d]=0;p[0xa1]=0;p[0xa5]=0;p[0x9a]=255;p[0x9e]=0;p[0xa2]=0;p[0xa6]=0;p[0x9b]=186;p[0x9f]=0;p[0xa3]=1;p[0xa7]=1;p[0xac]=0;}
 if(source==367&&costume==1){p[0x98]=203;p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;p[0x99]=((unsigned char)(129 + ((552) - 523)));p[0x9d]=1;p[0xa1]=0;p[0xa5]=2;for(j=2;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;}p[0xac]=0;}
 if(source==368&&costume==1){p[0x98]=((unsigned char)(129 + ((552) - 523)));p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;p[0x99]=255;p[0x9d]=0;p[0xa1]=0;p[0xa5]=0;p[0x9a]=255;p[0x9e]=0;p[0xa2]=0;p[0xa6]=0;p[0x9b]=202;p[0x9f]=0;p[0xa3]=1;p[0xa7]=1;p[0xac]=0;}
 if(source==369&&costume==1){p[0x98]=235;p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;p[0x99]=205;p[0x9d]=1;p[0xa1]=0;p[0xa5]=2;p[0x9a]=((unsigned char)(129 + ((553) - 523)));p[0x9e]=1;p[0xa2]=0;p[0xa6]=2;p[0x9b]=255;p[0x9f]=0;p[0xa3]=0;p[0xa7]=0;p[0xac]=0;}
 if((source==400||source==370)&&costume==1){p[0x98]=((unsigned char)(129 + ((553) - 523)));p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;p[0x99]=255;p[0x9d]=0;p[0xa1]=0;p[0xa5]=0;p[0x9a]=255;p[0x9e]=0;p[0xa2]=0;p[0xa6]=0;p[0x9b]=204;p[0x9f]=0;p[0xa3]=1;p[0xa7]=1;p[0xac]=0;}
 if(source==371&&costume==1){p[0x98]=207;p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;p[0x99]=((unsigned char)(129 + ((554) - 523)));p[0x9d]=1;p[0xa1]=0;p[0xa5]=2;for(j=2;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;}p[0xac]=0;}
 if(source==372&&costume==1){p[0x98]=((unsigned char)(129 + ((554) - 523)));p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;p[0x99]=255;p[0x9d]=0;p[0xa1]=0;p[0xa5]=0;p[0x9a]=255;p[0x9e]=0;p[0xa2]=0;p[0xa6]=0;p[0x9b]=206;p[0x9f]=0;p[0xa3]=1;p[0xa7]=1;p[0xac]=0;}
 if(source==112&&costume==3){p[0x98]=((unsigned char)(129 + ((555) - 523)));p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;for(j=1;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;}p[0xac]=0;}

 if(source==3&&costume==5){p[0x98]=4;p[0x9c]=0;p[0xa0]=0;p[0xa4]=2;p[0x99]=255;p[0x9d]=0;p[0xa1]=0;p[0xa5]=0;p[0x9a]=255;p[0x9e]=0;p[0xa2]=0;p[0xa6]=0;p[0x9b]=((unsigned char)(129 + ((560) - 523)));p[0x9f]=1;p[0xa3]=0;p[0xa7]=2;p[0xac]=0;}
 if(source==4&&costume==5){for(j=0;j<3;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;}p[0x9b]=3;p[0x9f]=0;p[0xa3]=1;p[0xa7]=1;p[0xac]=3;}
 if((source>=3&&source<=6)&&costume==4){p[0x9b]=200;p[0x9f]=1;p[0xa3]=0;p[0xa7]=2;}
 if(source==159&&costume>=4){p[0x9b]=((unsigned char)(129 + ((561) - 523)));p[0x9f]=2;p[0xa3]=0;p[0xa7]=2;}
 if(source==281&&costume>=4){p[0x98]=((unsigned char)(129 + ((561) - 523)));p[0x9c]=2;p[0xa0]=0;p[0xa4]=2;p[0xac]=0;}
 if(source==17&&costume==3){p[0x9a]=((unsigned char)(129 + ((564) - 523)));p[0x9e]=2;p[0xa2]=0;p[0xa6]=2;}
 if(source==19&&costume==3){p[0x98]=((unsigned char)(129 + ((564) - 523)));p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;p[0xac]=0;}
 if(source==46&&costume==2){p[0x99]=((unsigned char)(129 + ((565) - 523)));p[0x9d]=1;p[0xa1]=0;p[0xa5]=2;}
 if(source==47&&costume==2){p[0x98]=((unsigned char)(129 + ((565) - 523)));p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;p[0xac]=0;}
 if(source==44&&costume==3){p[0x99]=((unsigned char)(129 + ((566) - 523)));p[0x9d]=1;p[0xa1]=0;p[0xa5]=2;}
 if(source==45&&costume==3){p[0x98]=((unsigned char)(129 + ((566) - 523)));p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;p[0xac]=0;}
 if(source==48&&(costume==0||costume==2)){p[0x9a]=50;p[0x9e]=2;p[0xa2]=0;p[0xa6]=2;p[0x99]=((unsigned char)(129 + ((567) - 523)));p[0x9d]=1;p[0xa1]=0;p[0xa5]=2;}
 if(source==49&&(costume==0||costume==2)){p[0x98]=((unsigned char)(129 + ((567) - 523)));p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;p[0x99]=50;p[0x9d]=1;p[0xa1]=0;p[0xa5]=2;p[0xac]=0;}
 if(source==50&&(costume==0||costume==2)){p[0x9a]=((unsigned char)(129 + ((567) - 523)));p[0x9e]=0;p[0xa2]=1;p[0xa6]=1;}
 if(source==77&&costume<=1){for(j=0;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;}p[0xac]=255;}
 if(source==77&&(costume==2||costume==3)){p[0x98]=188;p[0x9c]=1;p[0xa0]=0;p[0xa4]=3;for(j=1;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;}p[0xac]=0;}
 if(source==77&&costume==4){p[0x98]=((unsigned char)(129 + ((568) - 523)));p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;for(j=1;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;}p[0xac]=0;}
 if(source==80&&costume<=2){for(j=0;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;}p[0xac]=255;}
 if(source==80&&(costume==3||costume==4)){p[0x98]=175;p[0x9c]=1;p[0xa0]=0;p[0xa4]=3;for(j=1;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;}p[0xac]=0;}
 if(source==80&&costume==5){p[0x98]=((unsigned char)(129 + ((569) - 523)));p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;for(j=1;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;}p[0xac]=0;}
 if(source==121&&costume==4){p[0x98]=((unsigned char)(129 + ((570) - 523)));p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;p[0xac]=0;}
 if(source==131&&costume>=3){p[0x98]=132;p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;p[0x99]=133;p[0x9d]=2;p[0xa1]=0;p[0xa5]=2;p[0x9a]=((unsigned char)(129 + ((573) - 523)));p[0x9e]=2;p[0xa2]=0;p[0xa6]=2;p[0xac]=0;}
 if(source==132&&costume>=3){p[0x98]=133;p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;p[0x99]=((unsigned char)(129 + ((573) - 523)));p[0x9d]=2;p[0xa1]=0;p[0xa5]=2;p[0x9b]=131;p[0x9f]=0;p[0xa3]=1;p[0xa7]=1;p[0xac]=0;}
 if(source==133&&costume>=3){p[0x98]=((unsigned char)(129 + ((573) - 523)));p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;p[0x99]=((unsigned char)(129 + ((574) - 523)));p[0x9d]=2;p[0xa1]=0;p[0xa5]=2;p[0xac]=0;}
 if(source==25&&costume==3){p[0x98]=((unsigned char)(129 + ((581) - 523)));p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;for(j=1;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;}p[0xac]=0;}
 if(source==27&&costume==3){p[0x98]=((unsigned char)(129 + ((582) - 523)));p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;for(j=1;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;}p[0xac]=0;}
 if(source==26&&costume==2){p[0x98]=((unsigned char)(129 + ((583) - 523)));p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;for(j=1;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;}p[0xac]=0;}
 if(source==28&&costume==3){p[0x98]=((unsigned char)(129 + ((584) - 523)));p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;for(j=1;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;}p[0xac]=0;}
 if(source==71&&costume==4){p[0x98]=((unsigned char)(129 + ((585) - 523)));p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;for(j=1;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;}p[0xac]=0;}
 if(source==128&&costume==2){p[0x98]=((unsigned char)(129 + ((588) - 523)));p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;for(j=1;j<4;j++){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;}p[0xac]=0;}
 if(source==31&&costume==2){p[0x98]=32;p[0x99]=33;p[0x9A]=((unsigned char)(129 + ((589) - 523)));p[0x9B]=255;p[0x9C]=1;p[0x9D]=2;p[0x9E]=2;p[0x9F]=0;p[0xA0]=0;p[0xA1]=0;p[0xA2]=0;p[0xA3]=0;p[0xA4]=2;p[0xA5]=2;p[0xA6]=2;p[0xA7]=0;p[0xAC]=0;}
 if(source==32&&costume==2){p[0x98]=33;p[0x99]=((unsigned char)(129 + ((589) - 523)));p[0x9A]=255;p[0x9B]=31;p[0x9C]=1;p[0x9D]=2;p[0x9E]=0;p[0x9F]=0;p[0xA0]=0;p[0xA1]=0;p[0xA2]=0;p[0xA3]=1;p[0xA4]=2;p[0xA5]=2;p[0xA6]=0;p[0xA7]=1;p[0xAC]=0;}
 if(source==33&&costume==2){p[0x98]=((unsigned char)(129 + ((589) - 523)));p[0x99]=255;p[0x9A]=32;p[0x9B]=31;p[0x9C]=2;p[0x9D]=0;p[0x9E]=0;p[0x9F]=0;p[0xA0]=0;p[0xA1]=0;p[0xA2]=1;p[0xA3]=1;p[0xA4]=2;p[0xA5]=0;p[0xA6]=1;p[0xA7]=1;p[0xAC]=0;}
 if((source==46||source==47)&&costume==2){const unsigned char f[3]={48,49,50},fc[3]={3,3,4};for(j=0;j<3;j++){p[0xB4+j]=f[j];p[0xAE + j]=fc[j];p[0xB1+j]=1;p[0xB7+j]=44;p[0xBA+4*j]=44;p[0xBA+4*j+1]=45;p[0xBA+4*j+2]=((unsigned char)(129 + ((566) - 523)));}}
 /* FX14 Goten outfit 2 stores 50/49/50 with no animation.
    Restore the dance order used by the other outfits, leaving stock and partners intact. */
 if((source==44||source==45)&&costume==2&&!Port_IsBeta25()
    &&p[0xB4]==50&&p[0xB5]==49&&p[0xB6]==50
    &&p[0xB1]==0&&p[0xB2]==0&&p[0xB3]==0
    &&p[0xAE]==1&&p[0xAF]==1&&p[0xB0]==1
    &&p[0xBA]==46&&p[0xBB]==47&&p[0xBE]==46&&p[0xBF]==47&&p[0xC2]==46&&p[0xC3]==47){
  p[0xB4]=48;
  p[0xB1]=p[0xB2]=p[0xB3]=1;
 }
 if((source==44||source==45)&&costume==3){const unsigned char f[3]={48,49,50},fc[3]={3,3,4};for(j=0;j<3;j++){p[0xB4+j]=f[j];p[0xAE + j]=fc[j];p[0xB1+j]=1;p[0xB7+j]=46;p[0xBA+4*j]=46;p[0xBA+4*j+1]=47;p[0xBA+4*j+2]=((unsigned char)(129 + ((565) - 523)));}}

 if(source==407&&costume==1){p[0x98]=((unsigned char)(129 + ((609) - 523)));p[0x9c]=1;p[0xa0]=0;p[0xa4]=2;p[0xa8]=255;p[0xac]=0;}
 if(source>=620&&source<=622&&costume==0){
  for(j=0;j<4;j++)if(p[0x98+j]==237){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;p[0xa8+j]=255;if(p[0xac]==j)p[0xac]=255;}
 }
 if(source==306&&costume==1){p[0x9a]=((unsigned char)(129 + ((614) - 523)));p[0x9e]=1;p[0xa2]=0;p[0xa6]=2;p[0xaa]=255;}
 if(source>=17&&source<=19&&costume==4){
  static const unsigned char af[3][4]={{18,19,((unsigned char)(129 + ((564) - 523))),((unsigned char)(129 + ((613) - 523)))},{19,((unsigned char)(129 + ((564) - 523))),((unsigned char)(129 + ((613) - 523))),17},{((unsigned char)(129 + ((564) - 523))),((unsigned char)(129 + ((613) - 523))),18,17}};
  static const unsigned char ad[3][4]={{0,0,0,0},{0,0,0,1},{0,0,1,1}},as[3][4]={{1,1,2,3},{1,2,3,1},{2,3,1,1}};
  int r=source-17;for(j=0;j<4;j++){p[0x98+j]=af[r][j];p[0x9c+j]=ad[r][j]?0:1;p[0xa0+j]=ad[r][j];p[0xa4+j]=ad[r][j]?1:as[r][j];p[0xa8+j]=255;}p[0xac]=0;
 }

 if(source==34||source==620||source==17||source==159||source==39){
  int pr=(source==34||source==620)?17:source==17?34:source==159?39:159;unsigned char res=(source==34||source==620||source==17)?((unsigned char)(129 + ((616) - 523))):((unsigned char)(129 + ((618) - 523)));
  for(j=0;j<3;j++)if(p[0xB4+j]==255){p[0xB4+j]=res;p[0xAE + j]=3;p[0xB1+j]=2;p[0xB7+j]=(unsigned char)pr;p[0xBA+4*j]=(unsigned char)pr;p[0xBA+4*j+1]=p[0xBA+4*j+2]=p[0xBA+4*j+3]=255;break;}
 }
 mt_patch_forms(source,costume,p);
 sx_patch_param(source,costume,p);
 if((source==122||source==240||source==236||source==38)&&costume==2){
  for(j=0;j<4;j++)if(p[0x98+j]==38){p[0x98+j]=255;p[0x9c+j]=0;p[0xa0+j]=0;p[0xa4+j]=0;if(p[0xac]==j)p[0xac]=255;}
  for(j=0;j<3;j++){int k;p[0xB4+j]=255;p[0xAE + j]=0;p[0xB1+j]=0;p[0xB7+j]=255;for(k=0;k<4;k++)p[0xBA+4*j+k]=255;}
 }
 if((source==74||source==193)&&costume==1){
  int refCh=(source==74)?81:243;load_map();load_params();
  for(j=0;j<sCount;j++)if((int)sRows[j].chara==refCh&&(int)sRows[j].costume==2&&!sRows[j].damaged&&(int)sRows[j].param<sParamCount){
   const unsigned char *src=sParams+sRows[j].param*256;
   memcpy(p,src,0x98);memcpy(p+0xC6,src+0xC6,256-0xC6);break;
  }
 }
 if(((source==81||source==243)&&costume==3)||((source==74||source==193)&&costume==2)){
  const unsigned char f[3]={48,49,50},fc[3]={3,3,4};
  int p0=(source==81||source==243)?74:81,p1=(source==81||source==243)?193:243;
  for(j=0;j<3;j++){p[0xB4+j]=f[j];p[0xAE + j]=fc[j];p[0xB1+j]=1;p[0xB7+j]=(unsigned char)p0;p[0xBA+4*j]=(unsigned char)p0;p[0xBA+4*j+1]=(unsigned char)p1;p[0xBA+4*j+2]=255;p[0xBA+4*j+3]=255;}
 }
 if(afBaseGT(source,costume))afParams(source,costume,p);
 b8_reduce_reviewed_form_costs(source,costume,p);
}



static int b8_outfit_param(int logical,int outfit,unsigned char *out){
 if(logical==657)outfit=0;

 int c=logical,k=outfit,i;const B8Alias*a;
 if(logical==680||logical==681){c=afDonor(logical);k=0;}
 if(logical>=330&&logical<=417)c=3;
 else if(mt_find(logical)!=((void*)0)){c=mt_find(logical)->voiceDonor;if(k>=4)k=0;}
 else if(sx_find(logical)!=((void*)0)){c=sx_find(logical)->voiceDonor;if(k>=4)k=0;}
 if((logical==159||logical==160||logical==163||logical==281)&&k>=4)k=3;
 if(logical==77&&k>=4)k=0;
 if(logical==80&&k>=4)k=0;
 if(logical==60&&k>=2)k=0;
 if((logical==66||logical==67)&&k>=3)k=0;
 if((logical==17||logical==18||logical==19)&&k==4)k=0;
 if(logical==71&&k>=4)k=0;
 if(logical==128&&k>=2)k=0;
 if((logical==25||logical==27||logical==28)&&k>=3)k=0;
 if(logical==26&&k>=2)k=0;
 if((logical==113||logical==173)&&k==2)k=0;
 if(logical==118&&(k==4||k==5))k-=3;
 if(logical==119&&(k==2||k==3))k-=2;
 if(logical==173&&(k==4||k==5))k-=4;
 if(logical>=131&&logical<=133&&k>=3)k=0;
 if(logical>=31&&logical<=33&&k>=2)k=1;
 if((logical==75||logical==190||logical==323||logical==324)&&k>=2)k=0;
 if((b25_is_goku_dbs(logical)||b25_is_vegeta_dbs(logical)||logical==422||logical==425)&&k>=5)k=0;
 b8_profile_route(&c,&k);a=b8_alias(c);if(a){c=a->chara;k=a->id==186?k:a->costume;}else{k=b8_costume_alias(c,k);}load_map();load_params();



 if(logical==213||logical==245){
  c=logical==213?134:145;
  for(i=0;i<sCount;i++)if((int)sRows[i].chara==c&&!sRows[i].damaged&&(int)sRows[i].param<sParamCount){
   extern void Port_PatchSkillText(int,int,void*,void*);
   memcpy(out,sParams+sRows[i].param*256,256);Port_Beta8PatchCostumeFormParam(logical,outfit,out);sx_patch_param(logical,outfit,out);Port_PatchSkillText(logical,outfit,out,((void*)0));return 1;
  }
 }
 for(i=0;i<sCount;i++)if((int)sRows[i].chara==c&&(int)sRows[i].costume==k&&!sRows[i].damaged&&(int)sRows[i].param<sParamCount){
  extern void Port_PatchSkillText(int,int,void*,void*);
  memcpy(out,sParams+sRows[i].param*256,256);Port_Beta8PatchCostumeFormParam(logical,outfit,out);sx_patch_param(logical,outfit,out);Port_PatchSkillText(logical,outfit,out,((void*)0));return 1;
 }
 if((c==74||c==193)&&k!=0){
  for(i=0;i<sCount;i++)if((int)sRows[i].chara==c&&(int)sRows[i].costume==0&&!sRows[i].damaged&&(int)sRows[i].param<sParamCount){
   extern void Port_PatchSkillText(int,int,void*,void*);
   memcpy(out,sParams+sRows[i].param*256,256);Port_Beta8PatchCostumeFormParam(logical,outfit,out);sx_patch_param(logical,outfit,out);Port_PatchSkillText(logical,outfit,out,((void*)0));return 1;
  }
 }
 return 0;
}
int Port_Beta8FormAllowed(int base,int costume,int target){
 if(afNew(base)||afNew(target)){
  if(afRoot(base)!=afRoot(target))return 0;
  if(afRoot(base)==194)return afReady(657)&&(costume==0||(costume==1&&afReady(194)));
  return afReady(target);
 }

 int ids[80],outfits[80],head=0,n=1,j,k;unsigned char p[256];
 if(target==base)return 1;


 if(target==609)return (base==444&&costume==4)||((base==406||base==407)&&costume==1);
 if(base==444&&costume==4)return Port_Beta8FormAllowed(444,0,target);
 if(target==613)return (base==17||base==18||base==19||base==564)&&costume==4;
 if((base==17||base==18||base==19)&&costume==4)return target==17||target==18||target==19||target==564;
 if(target==614)return (base==170||base==306)&&costume==1;
 if(base==170&&costume==1)return Port_Beta8FormAllowed(170,0,target);
 if(target==623&&base>=620&&base<=622)return costume==1;
 if(target==615||base==615)return 0;
 if((base==66||base==191)&&target==67)return 0;
 if(target==289&&(base==260||base==287))return costume!=1;
 if(base==602)return target==603||target==604;
 if(base==603)return target==604||target==602;
 if(base==605)return target==606;
 if(base==607)return target==608;
 if(base==610)return target==611;
 if(base==616)return target==617;
 if(base==618)return target==619;

 if(base==62&&target==317)return 1;
 if(base==66&&target==67)return 1;
 if((base==118||base==173)&&target==119&&costume>=4)return 0;
 if(base==118&&target==119)return 1;
 if(base==195)return target==592||target==593;
 if(base==197)return target==594||target==595;
 if((costume==1||costume==2||costume==6||costume==7)&&b25_is_goku_dbs(base)&&target==363)return 0;
 if(costume<6&&b25_is_goku_dbs(base)&&target==364)return 0;
 if(b25_is_goku_dbs(base)&&(costume<5||costume==7)&&(target==422||target==377||target==401))return 0;
 if((costume==1||costume==2)&&b25_is_vegeta_dbs(base)&&target==366)return 0;
 if(b25_is_vegeta_dbs(base)&&(target==365||target==347))return 0;
 if(b25_is_vegeta_dbs(base)&&costume!=6&&target==425)return 0;
 if(((base>=435&&base<=439)||base==350)&&costume!=1&&target==404)return 0;
 if((base==110||base==53||base==249||base==172)&&costume==3&&target==54)return 0;
 if((base==122||base==240||base==236||base==38)&&costume==2&&target==38)return 0;
 if((base==359||base==360)&&(costume==0||costume==2)&&target==417)return 0;
if(base==359&&costume>=2&&(target==360||target==417))return 0;
if((base==426||base==355||base==357)&&costume>=4&&(target==360||target==417))return 0;
 if(base==389&&costume>=1&&(target==390||target==391))return 0;
 if(base==390&&costume>=1&&target==391)return 0;
 if(costume==1&&b25_is_gohan_dbs(base)&&target==411)return 0;
 if((base==351||base==352)&&costume!=1&&target==551)return 0;
 if((base==367||base==368)&&costume!=1&&target==552)return 0;
 if((base==369||base==370||base==400)&&costume!=1&&target==553)return 0;
 if((base==371||base==372)&&costume!=1&&target==554)return 0;
 if(base>=529&&base<=532&&costume==0&&(target==531||target==532))return 0;
 if(base>=529&&base<=532&&costume==1&&target==532)return 0;
 if(base>=535&&base<=539&&costume==0&&target==539)return 0;
 if(base==112&&costume!=3&&target==555)return 0;
 if(base==112&&costume==3)return target==555;
 if(base==555)return target==112;
 if((base==445||base==446||base==549||base==556)&&costume>=4&&target==550)return 0;
 if((base==445||base==446)&&(target==354||target==358))return 0;
 if(base==489){if(target==557)return costume>=5;}
 if(base==490){if(target==558)return costume>=4;}
 if(base==491){if(target==559)return costume>=5;}
 if((base>=3&&base<=6)&&target==560)return costume==5;
 if((base>=3&&base<=6)&&costume==5&&(target==5||target==6))return 0;
 if((base>=3&&base<=6)&&target==200)return costume==4;
 if((base==159||base==160||base==163||base==281)&&costume<=1&&(target==160))return 1;
 if((base==159||base==160||base==163||base==281)&&costume==2&&(target==160||target==163))return 1;
 if((base==159||base==160||base==163||base==281)&&costume==3&&(target==160||target==163||target==281))return 1;
 if((base==159||base==160||base==163||base==281)&&costume==4&&(target==160||target==163||target==281||target==561))return 1;
 if((base==159||base==160||base==163||base==281)&&target==561)return costume==4;
 if((base==482||base==483)&&target==562)return costume>=5;
 if((base==484||base==485)&&target==563)return costume>=5;
 if((base==17||base==18||base==19)&&costume==3&&(target==18||target==19||target==564))return 1;
 if((base==17||base==18||base==19)&&target==564)return costume==3;
 if(base==17&&target==21&&costume==3)return 0;
 if((base==46||base==47)&&target==565)return costume==2;
 if((base==44||base==45)&&target==566)return costume==3;
 if((base==48||base==49||base==50)&&target==567)return (costume==0||costume==2);
 if(base==77){
  if(costume<2)return 0;
  if(costume<=3)return target==188;
  return target==568;
 }
 if(base==80){
  if(costume<=2)return 0;
  if(costume<=4)return target==175;
  return target==569;
 }
 if(base==121&&target==570)return costume==4;
 if(base==121&&target==196&&costume==4)return 0;
 if(base==571&&target==572)return costume>=2;
 if((base==131||base==132||base==133)&&(target==131||target==132||target==133))return 1;
 if((base==131||base==132||base==133)&&(target==573||target==574))return costume>=3;
 if((base==131||base==132||base==133||base==573||base==574)&&target==575)return costume==4;
 if(base==576&&target==577)return 1;
 if(base==25&&target==581)return costume==3;
 if(base==27&&target==582)return costume==3;
 if(base==26&&target==583)return costume==2;
 if(base==28&&target==584)return costume==3;
 if(base==71&&target==585)return costume==4;
 if(base==71&&costume==4&&target!=585)return 0;
 if(base==586&&target==587)return costume==1;
 if(base==128&&target==588)return costume==2;
 if(base==128&&costume==2&&target!=588)return 0;
 if(base==444&&costume==1&&(target==406||target==407))return 0;
 if(base==506&&costume!=4&&target==509)return 0;
 if(base==29){
  if(costume==0||costume==1)return 0;
  if(costume==2)return target==30;
  if(costume==3)return target==309||target==310;
  if(costume==4)return target==311;
  if(costume==5)return target==309||target==310||target==318||target==244;
 }
 if(base==73){
  if(costume==0||costume==1)return 0;
  if(costume==2)return target==314;
  if(costume==3)return target==314||target==315;
  if(costume==4)return target==314||target==315||target==199||target==329;
 }
 if((base==79||base==121)&&(costume==0||costume==1))return 0;
 if(base==123&&costume==0&&target==124)return 0;
 if(base==267||(base>=291&&base<=294)||base==60)return 0;
 if(base==77&&costume==0)return 0;
 if((base==71||base==80)&&(costume==0||costume==1))return 0;
 if((base>=31&&base<=33)&&target==589)return costume==2;
 if(base==75){if(costume==0)return 0;if(costume==1)return target==174;return target==590;}
 if(base==190){if(costume==0)return 0;if(costume==1)return target==328;return target==591;}
 if(base==323)return costume==1&&target==326;
 if(base==324)return costume==1&&target==327;
 if(base==31&&costume==0&&target==33)return 0;
 if(base==97&&costume==0&&(target==298||target==299))return 0;
 if(base==1&&costume==4)return target==232;
 if(base==91){if(costume!=4&&target==295)return 0;if(costume!=0&&target==95)return 0;if((costume==0||costume==4)&&target==94)return 0;if(costume!=0&&costume!=4&&(target==596||target==597))return 0;}
 if((base>=105&&base<=108)&&costume==3&&target==108)return 0;
 if(base==159){if(costume<=1&&(target==163||target==281))return 0;if(costume==2&&target==281)return 0;}
 if(base==39){if(costume<=1&&(target==312||target==313))return 0;if(costume==2&&target==313)return 0;}
 if((base==408||base==397||base==330)&&target==396)return 0;
 if(base>=330&&base<=450&&((target>=330&&target<=450)||(base==447&&target==598))&&Port_HasBeta25DLC())return 1;
 if(mt_find(base)!=((void*)0)&&mt_find(target)!=((void*)0))return 1;
 if((sx_find(base)!=((void*)0)||base==445||base==446||base==351||base==352||base==367||base==368||base==369||base==370||base==400||base==371||base==372)&&(sx_find(target)!=((void*)0)||target==445||target==446||target==351||target==352||target==367||target==368||target==369||target==370||target==400||target==371||target==372))return 1;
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
   if(t<0||(t>=330&&!(t<=450&&Port_HasBeta25DLC())&&mt_find(t)==((void*)0)&&sx_find(t)==((void*)0)&&b8_alias(t)==((void*)0)))continue;co=Port_Beta8TransformCostume(c,outfit,t);
   for(k=0;k<n;k++)if(ids[k]==t&&outfits[k]==co)break;
   if(k==n&&n<80){ids[n]=t;outfits[n++]=co;}
  }
 }
 return 0;
}
int Port_Beta8SelectFormOwner(int id){
 if(afNew(id))return afRoot(id)==id?-1:afRoot(id);
if(id==317)return 62;if(id==119)return 118;if(id==592||id==593)return 195;if(id==594||id==595)return 197;if(id==603||id==604)return 602;if(id==606)return 605;if(id==608)return 607;if(id==609)return 444;if(id==611)return 610;if(id==613)return 17;if(id==614)return 170;if(id==615)return 7;if(id==617)return 616;if(id==619)return 618;if(id==67)return 66;if(id==329)return 73;if(id==255)return 285;if(id==285)return -1;if(id==326)return 323;if(id==327)return 324;if(id==328)return 190;if(id==318)return 29;if(id==139)return 317;if(id==266)return 319;if(id==311)return 29;if(id==316)return 12;if(id==312||id==313)return 39;if(id==314||id==315)return 73;if(id>=309&&id<=310)return 29;if(id>=302&&id<=305)return 161;if(id>=306&&id<=308)return 170;if(id>=621&&id<=623)return 620;if(id==295)return 91;if(id>=296&&id<=299)return 97;
if(mt_find(id)!=((void*)0))return mt_find(id)->owner;
if(sx_find(id)!=((void*)0))return sx_find(id)->owner;
if(id>=330&&id<=450){
    switch(id){
    case 330: case 396: case 397: return 408;
    case 419: case 420: case 421: case 332: case 344: case 363: case 364: return 418;
    case 377: case 401: return 422;
    case 346: case 424: case 348: case 349: case 366: case 425: return 423;
    case 446: case 354: case 358: return 445;
    case 436: case 437: case 438: case 439: case 350: case 404: return 435;
    case 441: case 442: case 443: case 411: return 440;
    case 355: case 357: return 426;
    case 360: case 417: return 359;
    case 448: case 331: case 342: case 430: return 447;
    case 450: case 431: case 432: case 433: case 384: return 449;
    case 352: return 351;
    case 368: return 367;
    case 370: case 400: return 369;
    case 372: return 371;
    case 374: return 373;
    case 378: return 427;
    case 343: case 413: case 414: return 429;
    case 380: case 381: case 382: return 379;
    case 406: case 407: return 444;
    case 416: return 410;
    case 390: case 391: return 389;
    case 403: case 405: return 394;
    case 386: return 385;
    case 388: case 387: return 415;
    case 336: return 337;
    case 334: case 339: case 340: case 341: case 353: case 361: return 345;
    default: return -1;
    }
}
static const int rows[][2]={{245,213},{292,291},{293,291},{294,291},{180,11},{191,66},{168,152},{173,118},{231,0},{188,77},{174,75},{176,73},{175,80},{228,71},{211,82},{196,121},{165,20},{232,1},{248,131},{217,131},{171,58},{200,3},{237,34},{202,34},{250,17},{166,51},{249,110},{172,110},{169,7},{233,7},{240,122},{236,122},{246,72},{243,81},{193,74},{227,64},{201,144},{54,110},{59,51},{160,159},{163,159},{182,13},{199,73},{244,29},{281,159},{282,178},{283,178},{284,13},{286,269},{287,260},{289,260},{290,269},{216,214},{218,214},{219,214},{220,215},{221,215},{222,215},{223,215},{225,224},{226,224},{229,224},{230,224},{235,234},{238,234},{239,234},{241,234}};int i;for(i=0;i<(int)(sizeof(rows)/sizeof(rows[0]));i++)if(rows[i][0]==id)return rows[i][1];return -1;}


int *Port_Beta8MultiverseGaugeRows(int *rows,int count){
 static int extended[1024*4];static const int donors[]={113,114,115,116,96,126,127,128,96,109,60,4,5,6,200,35,36,237,31,32,12,74,193,165,232,31,196,196,196,111,62,101,77,173,173,180,188,228,243};int i;
 if(!rows||count<291)return rows;
 memcpy(extended,rows,291*16);
 for(i=0;i<39;i++)memcpy(extended+(291+i)*4,rows+donors[i]*4,16);
 for(i=330;i<1024;i++){
  if(count>=1024&&rows[i*4]>0)memcpy(extended+i*4,rows+i*4,16);
  else memcpy(extended+i*4,rows+3*4,16);
 }
 Port_Beta8ApplyMemberStats(extended,1024);
 for(i=641;i<=679;i++)if(afNew(i))memcpy(extended+i*4,extended+afDonor(i)*4,16);
 {const int yaj[]={30000,100000,100000,3};memcpy(extended+301*4,yaj,16);}
 return extended;
}

int Port_Beta8CostumeSelectable(int c,int slot){
 /* These secondary model slots are different fighters. Keep both
    original with/without-Ozaru options for the illusion Saiyans. */
 if(!Port_IsBeta25()){
  if(c==323||c==324)return slot==0||slot==1;
  if(c==525||c==526||c==600||c==601)return slot==0;
 }
 if(c==194)return slot==0||(slot==1&&afReady(194));
 if(afNew(c))return afReady(c)&&(slot==0||(c==657&&slot==1&&afReady(194)));

if(c==338)return slot==0||slot==1;
if(c==557)return slot>=5&&slot<8;
if(c==558)return slot>=4&&slot<8;
if(c==559)return slot>=5&&slot<8;
if(c==560)return slot==5;
if(c==561)return slot==4;
if(c==562||c==563)return slot==5||slot==6;
if(c==564)return slot==3||slot==4;
if(c==613)return slot==4;
if(c==406)return slot>=0&&slot<4;
if(c==407||c==306)return slot>=0&&slot<2;
if(c==565)return slot==2;
if(c==566)return slot==3;
if(c==567)return slot==0||slot==2;
if(c==568)return slot==4;
if(c==569)return slot==5;
if(c==570)return slot==4;
if(c==572)return slot>=2&&slot<4;
if(c==573||c==574)return slot==3||slot==4;
if(c==575)return slot==4;
if(c==581||c==582||c==584)return slot==3;
if(c==583)return slot==2;
if(c==585)return slot==4;
if(c==587)return slot==1;
if(c==588)return slot==2;
if(c==596||c==597)return slot==0||slot==4;
if(c==389)return slot>=0&&slot<8;
if(c==390)return slot>=0&&slot<7;
if(c==359)return slot>=0&&slot<4;
if(c==426||c==355||c==357)return slot>=0&&slot<6;
{const MultiverseCharInfo *mt=mt_find(c);if(mt!=((void*)0))return slot>=0&&slot<mt->costumes;}{const SuperExpCharInfo *sx=sx_find(c);if(sx!=((void*)0))return slot>=0&&slot<sx->costumes;}if((c==445||c==446)&&slot>=0&&slot<7)return 1;if(c==444&&slot>=0&&slot<5)return 1;if(c==170&&slot>=0&&slot<2)return 1;if(c>=620&&c<=623&&slot>=0&&slot<2)return 1;if((c==17||c==18||c==19)&&slot==4)return 1;if(c==112&&slot>=0&&slot<4)return 1;if(c>=440&&c<=443&&slot>=0&&slot<3)return 1;if((c==66||c==67)&&slot>=0&&slot<4)return 1;
if(c==71&&slot>=0&&slot<5)return 1;
if(c==128&&slot>=0&&slot<3)return 1;
if((c==122||c==240||c==236||c==38)&&slot>=0&&slot<3)return 1;if((c==81||c==243)&&slot>=0&&slot<4)return 1;if((c==74||c==193)&&slot>=0&&slot<3)return 1;if((c==110||c==53||c==249||c==172)&&slot>=0&&slot<4)return 1;if(((c>=435&&c<=439)||c==350||c==404)&&slot>=0&&slot<2)return 1;if((c==191||c==351||c==352||c==367||c==368||c==369||c==370||c==400||c==371||c==372)&&slot>=0&&slot<2)return 1;if(b25_is_goku_dbs(c)&&slot>=0&&slot<8)return 1;if(b25_is_vegeta_dbs(c)&&slot>=0&&slot<7)return 1;if((c==1||c==73||c==314||c==315||c==199||c==329)&&slot>=0&&slot<5)return 1;
if((c==159||c==160||c==163||c==281)&&slot>=0&&slot<5)return 1;
if((c>=3&&c<=6)&&slot>=0&&slot<6)return B8CostumeSelectable(c,slot);
if((c>=17&&c<=19||c==21)&&slot>=0&&slot<4)return 1;
if((c==46||c==47)&&slot>=0&&slot<3)return 1;
if((c==44||c==45)&&slot>=0&&slot<4)return 1;
if((c>=48&&c<=50)&&slot>=0&&slot<3)return 1;
if(c==77&&slot>=0&&slot<5)return 1;
if(c==80&&slot>=0&&slot<6)return 1;
if(c==60&&slot>=0&&slot<3)return 1;
if(c==121&&slot>=0&&slot<5)return 1;
if((c>=131&&c<=133)&&slot>=0&&slot<5)return 1;if((c==29||c==91)&&slot>=0&&slot<6)return 1;if((c==71||c==80||(c>=105&&c<=108))&&slot>=0&&slot<4)return 1;if((c==75||c==190||c==31||c==32||c==33)&&slot>=0&&slot<3)return 1;if((c==323||c==324)&&slot>=0&&slot<3)return 1;return B8CostumeSelectable(c,slot);}
int Port_Beta8NextCostume(int c,int current,int delta,int count){
 if(c==194||c==657)return afReady(194)?(current+delta+2)%2:0; if(afNew(c))return 0;
return B8NextOwnedCostume(c,current,delta,count);}

const char *Port_Beta8CostumeLabel(int chara,int costume,int es){
 if(chara==155){if(costume==0)return es?"Rejuvenecido":"Rejuvenated";if(costume==1)return es?"Anciano":"Old";}
 if(chara==260||chara==287||chara==289){if(costume==0)return es?"Con forma gigante":"With giant form";if(costume==1)return es?"Sin forma gigante":"No giant form";}
 if(chara==323||chara==324||chara==326||chara==327){if(costume==0||costume==2)return es?"Sin Ozaru":"No Great Ape";if(costume==1)return es?"Con Ozaru":"With Great Ape";}

 if(chara==118||chara==119||chara==173){
  if(costume>=0&&costume<=2&&chara!=173)return es?"Inmortal":"Immortal";
  if(chara==173&&costume>=0&&costume<=2)return es?"Inmortal":"Immortal";
  if(costume==4&&chara!=119)return es?"Saga Garlick Jr - Inmortal":"Saga Garlick Jr - Immortal";
  if(costume==5&&chara!=119)return "Saga Garlick Jr";
 }
 if(chara>=620&&chara<=623){if(costume==0)return es?"Hasta SSJ2":"Up to SSJ2";if(costume==1)return es?"Hasta SSJ3":"Up to SSJ3";}
 return ((void*)0);
}


int Port_Beta8ExtraFormField(int source,int costume,int slot,int field){
 int bardock=B8BardockExtraField(source,slot,field);if(bardock>=0)return bardock;
 if(slot==4&&field>=0&&field<5){
  if(source==451){static const int g6[]={((unsigned char)((456) - 450)),1,0,3,255};return g6[field];}
  if(source==449||source==450){static const int g5[]={219,1,0,3,255};return g5[field];}
  if(source==435||source==436){static const int f5[]={185,1,0,3,255};return f5[field];}
 }
 return -1;
}

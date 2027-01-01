# 1 "/src/src/battle/btl_capi_b.c"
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
# 1 "/src/src/battle/btl_capi_b.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/btl_capi_b.c" 2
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
# 3 "/src/src/battle/btl_capi_b.c" 2
# 1 "include/battle/btl_capi_b.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_capi_b.h" 2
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
# 6 "include/battle/btl_capi_b.h" 2
# 23 "include/battle/btl_capi_b.h"
typedef struct BtlCapiBGauge {
               s32 hp;
               s32 hpMax;
               s32 unk8;
               s32 ki;
               s32 kiMax;
               s32 blast;
               s32 blastMax;
               s32 maxPower;
} BtlCapiBGauge;


typedef struct BtlCapiBMember {
               u8 unk0[0x38];
               s32 cpuLevel;
               s32 aiType;
               BtlCapiBGauge gauge;
} BtlCapiBMember;


typedef struct BtlCapiBPose {
               Vec4 pos;
               Vec4 rot;
               u8 unk20[0xD0 - 0x20];
               u8 unkD0_0 : 7;
               u8 unkD0_7 : 1;
} BtlCapiBPose;


typedef struct BtlCapiBChr {
                 s32 player;
                 s32 pad;
                 s32 side;
                 s32 objId;
                 BtlCapiBPose pose;
                 u8 unkE4[0x578 - 0xE4];
                 u32 keyMask[8];
                 u8 unk598[0x998 - 0x598];
                 s32 memberCount;
                 s32 switchGauge;
                 u8 unk9A0[0xD40 - 0x9A0];
                 s32 comboDamage;
                 s32 comboHits;
                 s32 comboTimer;
                 s32 comboNewHit;
                 u8 unkD50[0xD70 - 0xD50];
                 s32 unkD70;
                 s32 unkD74;
                 u8 unkD78[0xDE0 - 0xD78];
                 s32 blastShots;
                 u8 unkDE4[0xE00 - 0xDE4];
                 s32 dodges;
                 s32 dodgesB;
                 s32 unkE08;
                 s32 dodgeKind;
                 s32 unkE10;
                 s32 unkE14;
                 u8 unkE18[0xE38 - 0xE18];
                 s32 slotOn[2];
                 s32 unkE40;
                 f32 unkE44;
                 s32 unkE48;
                 s32 clashCountA;
                 s32 clashCountB;
                 u8 unkE54[0xFB0 - 0xE54];
                 s32 reactId;
                 u8 unkFB4[0xFE0 - 0xFB4];
                 s32 stunTimer;
                 u8 unkFE4[0x106C - 0xFE4];
                 s32 unk106C;
                 s32 unk1070;
                 u8 unk1074[0x1290 - 0x1074];
                 s32 unk1290;
                 s32 unk1294;
                 u8 unk1298[0x1550 - 0x1298];
                 s32 motion;
                 f32 motionBlend;
                 s32 motionLoop;
                 s32 unk155C;
                 Vec4 warpPos;
                 Vec4 warpRot;
                 u8 unk1580[0x1594 - 0x1580];
                 s32 switchPrompt;
                 u8 unk1598[0x1600 - 0x1598];
} BtlCapiBChr;



typedef struct BtlCapiBParam {
               u16 unk0;
               s8 unk2;
               u8 unk3[0x10 - 0x3];
               s32 flags;
               s32 unk14;
               s32 unk18;
               u8 unk1C[0x80 - 0x1C];
               s16 blastLimit;
               s16 blastLimitB;
               u8 unk84[0x8F - 0x84];
               u8 unk8F[9];
               u8 transformId[4];
               u8 transformCost[4];
               u8 unkA0[0xAC - 0xA0];
               s8 transformSlot;
               u8 unkAD;
               u8 fusionCost[3];
               u8 unkB1[3];
               u8 fusionId[3];
} BtlCapiBParam;




typedef struct BtlCapiBSkills {
                u32 state[3];
                u32 flags[3];
                u8 unk18[0x13C - 0x18];
                s8 unk13C[5];
                u8 unk141[0x163 - 0x141];
                s8 kind[5];
                u8 unk168[0x194 - 0x168];
                s32 cost[5];
                u8 unk1A8[0x227 - 0x1A8];
                s8 unk227[5];
} BtlCapiBSkills;


typedef struct BtlCapiBMoves {
               u8 unk0[0x8];
               u32 flags[2];
               s16 id[2];
               u8 unk14[0x94 - 0x14];
               s8 stock[2];
               u8 unk96[0x9E - 0x96];
               s8 kind[2];
} BtlCapiBMoves;


typedef struct BtlCapiBObj {
                u8 unk0[0x91C];
                BtlCapiBParam * __ptr32 __uptr param;
                u8 unk920[0x92C - 0x920];
                BtlCapiBSkills * __ptr32 __uptr skills;
                BtlCapiBMoves * __ptr32 __uptr moves;
                u8 unk934[0xCAC - 0x934];
                s8 unkCAC;
                s8 unkCAD;
} BtlCapiBObj;


typedef struct BtlCapiBBlastDef {
               u8 unk0[0x10];
               s16 ownerId;
               u8 unk12[0x18 - 0x12];
               s16 kind;
} BtlCapiBBlastDef;

typedef struct BtlCapiBBlastSrc {
              s32 ownerId;
} BtlCapiBBlastSrc;

typedef struct BtlCapiBBlastRec {
                s32 objId;
                u8 unk4[0xC - 0x4];
                s32 type;
                u8 unk10[0x20 - 0x10];
                u64 pos[2];
                Vec4 prevPos;
                u8 unk40[0x54 - 0x40];
                s32 unk54;
                u8 unk58[0x64 - 0x58];
                BtlCapiBBlastSrc * __ptr32 __uptr src;
                BtlCapiBBlastDef * __ptr32 __uptr def;
                u8 unk6C[0x180 - 0x6C];
                s32 seen;
                u8 unk184[0x190 - 0x184];
} BtlCapiBBlastRec;

typedef struct BtlCapiBBlastList {
                 BtlCapiBBlastRec rec[64];
                 s32 count;
} BtlCapiBBlastList;


typedef struct BtlCapiBChange {
               s32 player;
               s32 type;
               s32 arg[7];
} BtlCapiBChange;

typedef struct BtlCapiBChangeQueue {
                u8 unk0[0x120];
                BtlCapiBChange * __ptr32 __uptr cur;
                u8 unk124[0x12C - 0x124];
                s32 state;
} BtlCapiBChangeQueue;


typedef struct BtlCapiBPrompt {
              u8 unk0[2];
              s8 button;
              u8 unk3[0x14 - 0x3];
} BtlCapiBPrompt;


typedef struct BtlCapiBMgr {
                u8 unk0[0x34];
                BtlCapiBPrompt * __ptr32 __uptr prompts;
                u8 unk38[0x138 - 0x38];
                BtlCapiBChangeQueue change;
} BtlCapiBMgr;


typedef struct BtlCapiBWork {
                 u8 unk0[0x19F0];
                 u64 flags;
} BtlCapiBWork;


s32 BtlCharApi_IsUnkCACPaired(s32 objId);
s32 BtlCharApi_GetAction(s32 objId);
s32 BtlCharApi_GetBlastShots(s32 objId);
s32 BtlCharApi_GetBlastRoom(s32 objId);
s32 BtlCharApi_HasBlastLimit(s32 objId);
s32 BtlCharApi_GetBlastRoomB(s32 objId);
s32 BtlCharApi_TestFlag66(s32 objId);
s32 BtlCharApi_SkipBlastRec(s32 objId, BtlCapiBBlastRec *rec, s32 mode);
s32 BtlCharApi_FindIncomingBlast(s32 objId, s32 mode);
s32 BtlCharApi_IsBlastPassing(s32 objId);
void BtlCharApi_MarkIncomingBlast(s32 objId);
f32 BtlCharApi_GetTechniqueProgress(s32 objId);
BtlCapiBSkills *BtlCharApi_GetSkillTable(s32 objId);
BtlCapiBMoves *BtlCharApi_GetMoveTable(s32 objId);
s32 BtlCharApi_GetAttackAttr(s32 objId);
s32 BtlCharApi_GetHp(s32 objId);
s32 BtlCharApi_GetHpMax(s32 objId);
s32 BtlCharApi_GetKi(s32 objId);
s32 BtlCharApi_GetBlast(s32 objId);
s32 BtlCharApi_GetBlastMax(s32 objId);
s32 BtlCharApi_GetMaxPower(s32 objId);
s32 BtlCharApi_GetSwitchGauge(s32 objId);
s32 BtlCharApi_IsBlockedByOpponent(s32 objId);
s32 BtlCharApi_HasParamBit80(s32 objId);
s32 BtlCharApi_CanTransform(s32 objId);
s32 BtlCharApi_CanFuse(s32 objId);
s32 BtlCharApi_CanSwitch(s32 objId);
s32 BtlCharApi_GetCpuLevel(s32 objId);
s32 BtlCharApi_GetAiType(s32 objId);
s32 BtlCharApi_IsUnk1070Set(s32 objId);
s32 BtlCharApi_GetTransformCost(s32 objId);
s32 BtlCharApi_PickFusionSlot(s32 objId);
s32 BtlCharApi_PickTransformSlot(s32 objId);
s32 BtlCharApi_IsChangingForm(s32 objId);
s32 BtlCharApi_GetParamUnk14(s32 objId);
s32 BtlCharApi_GetParamFlags(s32 objId);
s32 BtlCharApi_GetParamUnk18(s32 objId);
s32 BtlCharApi_GetMemberCount(s32 objId);
s32 BtlCharApi_GetActiveMember(s32 objId);
s32 BtlCharApi_GetSwitchTarget(s32 objId);
s32 BtlCharApi_GetMemberHpPercent(s32 objId, s32 member);
s32 BtlCharApi_GetMemberKiPercent(s32 objId, s32 member);
s32 BtlCharApi_GetOppSkillKind(s32 objId);
s32 BtlCharApi_IsOppSkillFlag4(s32 objId);
s32 BtlCharApi_TestOppSkillFlags(s32 objId);
s32 BtlCharApi_GetOppSkillClass(s32 objId);
s32 BtlCharApi_GetOppMoveKind(s32 objId);
s32 BtlCharApi_GetClashCountB(s32 objId);
s32 BtlCharApi_GetClashCountA(s32 objId);
s32 BtlCharApi_IsMoveSlotActive(s32 objId, u32 slot);
s32 BtlCharApi_IsMoveFlag100(s32 objId, u32 slot);
s32 BtlCharApi_GetStunTimer(s32 objId);
s32 BtlCharApi_GetPromptButtons(s32 objId);
s32 BtlCharApi_GetUnk1290(s32 objId);
s32 BtlCharApi_IsUnk106CLow(s32 objId);
s32 BtlCharApi_GetArmorBreakLevel(s32 objId);
s32 BtlCharApi_GetParamByte2(s32 objId);
f32 BtlCharApi_GetUnkE44B(s32 objId);
s32 BtlCharApi_GetUnkD74Diff(s32 objId);
s32 BtlCharApi_IsAnimFlag2800(s32 objId);
s32 BtlCharApi_TestPoseBit80(s32 objId, s32 always);
s32 BtlCharApi_TestFlag98(s32 objId);
s32 BtlCharApi_TestFlagBE(s32 objId);
s32 BtlCharApi_GetUnkE40(s32 objId);
s32 BtlCharApi_GetParamByte8F(s32 objId, s32 n);


void BtlCtrl_StartEntrance(s32 player);
void BtlCtrl_EndEntrance(s32 player);
void BtlCtrl_StartWinPose(s32 player);
void BtlCtrl_StartLosePose(s32 player);
s32 BtlCtrl_IsPoseReached(s32 player);


void BtlCtrl_PlayMotion(s32 player, s32 motion, s32 loop, f32 blend);
void BtlCtrl_SetPos(s32 player, Vec4 *pos);
void BtlCtrl_GetPos(s32 player, Vec4 *out);
void BtlCtrl_SetRot(s32 player, Vec4 *rot);
void BtlCtrl_GetRot(s32 player, Vec4 *out);
s32 BtlCtrl_GetActiveMember(s32 player);
s32 BtlCtrl_IsAction4(s32 player);
s32 BtlCtrl_IsMotionPlaying(s32 player);
void BtlCtrl_StopMotion(s32 player);
void BtlCtrl_SetAuraOn(s32 player);
void BtlCtrl_SetAuraOff(s32 player);
s32 BtlCtrl_SetChargeFx(s32 player, s32 on);
void BtlCtrl_BurstChargeFx(s32 player);
void BtlCtrl_ClearHidden(s32 player);
void BtlCtrl_SetHidden(s32 player);
void BtlCtrl_ReloadMemberBonus(s32 player, u32 member);
void BtlCtrl_ReloadMemberAbilities(s32 player, u32 member);
void BtlCtrl_SetFlag10D(s32 player);
void BtlCtrl_ClearFlag10D(s32 player);
s32 BtlCtrl_AddHp(s32 player, s32 member, f32 percent);
void BtlCtrl_RaiseHp(s32 player, s32 member, f32 percent);
void BtlCtrl_LowerHp(s32 player, s32 member, f32 percent);
s32 BtlCtrl_AddKi(s32 player, s32 member, s32 bars);
void BtlCtrl_RaiseKi(s32 player, s32 member, s32 bars);
void BtlCtrl_LowerKi(s32 player, s32 member, s32 bars);
s32 BtlCtrl_AddBlast(s32 player, s32 member, s32 stocks);
void BtlCtrl_RaiseBlast(s32 player, s32 member, s32 stocks);
void BtlCtrl_LowerBlast(s32 player, s32 member, s32 stocks);
s32 BtlCtrl_SetMaxPower(s32 player, s32 on);
s32 BtlCtrl_Transform(s32 player, s32 id);
s32 BtlCtrl_Fuse(s32 player, s32 id);
s32 BtlCtrl_ChangeMember(s32 player, s32 member);
s32 BtlCtrl_ForceFlag11x(s32 player, s32 kind);
s32 BtlCtrl_UseTechnique(s32 player, s32 kind);
s32 BtlCtrl_ForceReaction(s32 player, u32 kind);
s32 BtlCtrl_IsInterruptible(s32 player);
s32 BtlCtrl_CanAct(s32 player);


s32 BtlChange_IsPendingType0(s32 player);
s32 BtlChange_IsPendingType1(s32 player);
void BtlChange_GetArgs(s32 *a, s32 *b, s32 *c, s32 *d, s32 *e, s32 *f, s32 *g);
void BtlChange_NotifyTaken(void);
void BtlChange_NotifyLoaded(void);
s32 BtlChange_IsReady(void);
void BtlCtrl_AttachPartner(s32 player, s32 slot, s32 objId);
s32 BtlCharApi_GetButtonIcon(BtlCapiBChr *chr, u32 bit);


s32 BtlSide_GetHp(s32 side);
s32 BtlSide_GetKi(s32 side);
s32 BtlSide_GetBlast(s32 side);
s32 BtlSide_GetBlastMax(s32 side);
s32 BtlSide_GetMaxPower(s32 side);
s32 BtlSide_GetSwitchGauge(s32 side);
s32 BtlSide_GetActiveMember(s32 side);
s32 BtlSide_GetSwitchTarget(s32 side);
s32 BtlSide_CountAlive(s32 side);
s32 BtlSide_GetSwitchTargetHp(s32 side);
s32 BtlSide_GetSwitchTargetHpMax(s32 side);
s32 BtlSide_GetParamUnk2C(s32 side);
s32 BtlSide_IsPoweredUp(s32 side);
s32 BtlSide_TestFlagBE(s32 side);
s32 BtlCtrl_IsActiveDead(s32 player);
s32 BtlCtrl_IsTeamDead(s32 player);
s32 BtlCtrl_TestFlag7(s32 player);
s32 BtlSide_GetComboHits(s32 side);
s32 BtlSide_GetComboDamage(s32 side);
s32 BtlSide_IsComboShown(s32 side);
s32 BtlSide_IsComboHitNew(s32 side);
# 4 "/src/src/battle/btl_capi_b.c" 2
# 13 "/src/src/battle/btl_capi_b.c"
extern BtlCapiBMgr * __ptr32 __uptr gBtlChars;

extern BtlCapiBChr *BtlChar_Get(s32 player);
extern BtlCapiBChr *BtlChar_FindByObjId(s32 objId);
extern BtlCapiBChr *BtlChar_FindBySide(s32 side);
extern BtlCapiBObj *BtlChar_GetObj(BtlCapiBChr *chr);
extern BtlCapiBPose *BtlChar_GetPos(BtlCapiBChr *chr);
extern s32 BtlChar_TestFlag(BtlCapiBChr *chr, s32 flag);
extern void BtlChar_SetFlag(BtlCapiBChr *chr, s32 flag);
extern void BtlChar_SetHeldFlag(BtlCapiBChr *chr, s32 flag);
extern void BtlChar_ClearFlag(BtlCapiBChr *chr, s32 flag);
extern s32 BtlChar_IsDead(BtlCapiBChr *chr);
extern s32 BtlChar_IsFrozen(BtlCapiBChr *chr);
extern s32 BtlChar_IsStage4Or27(void);
extern s32 BtlUtil_Clamp(s32 v, s32 lo, s32 hi);
extern s32 BtlOpp_GetPlayer(BtlCapiBChr *chr);

extern s32 BtlAct_GetCurrent(BtlCapiBChr *chr);
extern s32 BtlAct_IsTechniqueId(s32 action);
extern s32 BtlAct_GetCurrentClass(BtlCapiBChr *chr);
extern s32 BtlAct_TestPoweredSkill(BtlCapiBChr *chr, u32 mask);
extern s32 BtlAnim_GetId(BtlCapiBChr *chr);
extern s32 BtlAnim_GetFlags(s32 anim);

extern BtlCapiBMember *BtlMember_GetActive(BtlCapiBChr *chr);
extern BtlCapiBGauge *BtlMember_GetGauge(BtlCapiBChr *chr, s32 member);
extern BtlCapiBGauge *BtlMember_GetActiveGauge(BtlCapiBChr *chr);
extern s32 BtlMember_CountAlive(BtlCapiBChr *chr);
extern s32 BtlMember_GetActiveIndex(BtlCapiBChr *chr);
extern s32 BtlMember_GetSwitchTarget(BtlCapiBChr *chr);
extern s32 BtlMember_SetSwitchTarget(BtlCapiBChr *chr, s32 n);
extern s32 BtlMember_Damage(BtlCapiBChr *chr, s32 amount, s32 flags);
extern void BtlMember_AddHealth(BtlCapiBChr *chr, s32 amount);
extern void BtlMember_AddKi(BtlCapiBChr *chr, s32 amount);
extern s32 BtlMember_DrainKi(BtlCapiBChr *chr, s32 amount);
extern void BtlMember_AddBlast(BtlCapiBChr *chr, s32 amount);
extern void BtlMember_SubBlast(BtlCapiBChr *chr, s32 amount);
extern void BtlMember_AddMaxPower(BtlCapiBChr *chr, s32 amount);
extern s32 BtlMember_HasAbility(BtlCapiBChr *chr, s32 ability);

extern s32 BtlMove_CanFireBlast(BtlCapiBChr *chr, s32 cls, s32 *outCount);
extern s32 BtlMove_IsBlockedByOpponent(BtlCapiBChr *chr);
extern void BtlChange_SetTaken(void);
extern void BtlChange_SetLoaded(void);
extern void BtlPartner_Attach(BtlCapiBChr *chr, s32 slot, s32 objId);

extern BtlCapiBWork *Battle_GetWork(void);
extern s32 Battle_GetMode(void);
extern s32 Rand_Range(s32 n);

extern void Vec4_Copy(Vec4 *dst, Vec4 *src);
extern void Vec3_Sub(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec3_Normalize(Vec4 *dst, Vec4 *src);
extern f32 Vec3_Dot(Vec4 *a, Vec4 *b);
extern f32 Vec3_Length(Vec4 *v);

extern BtlCapiBBlastList *EftHit_GetList(void);
extern s32 BtlAct_CanTransform(BtlCapiBChr *chr, u32 slot, s32 needBlast, s32 needAllowed);
extern s32 BtlAct_CanFuse(BtlCapiBChr *chr, s32 slot, s32 needBlast, s32 needAllowed, s32 *partner);
extern s32 BtlAct_CanSwitch(BtlCapiBChr *chr, s32 needGauge, s32 needAllowed);
extern void BtlCharApi_GetPos(s32 objId, Vec4 *out);
extern f32 BtlCharApi_GetRadius(s32 objId);
extern u32 BtlAtk_GetId(BtlCapiBChr *chr);
extern s32 BtlAtk_GetFlags(BtlCapiBChr *chr);
extern s32 BtlAtk_GetUnk2COf(BtlCapiBChr *chr, s32 level);
extern s32 BtlParam_GetFlags(BtlCapiBChr *chr);
extern s32 BtlParam_GetUnk0(BtlCapiBChr *chr);
extern s32 BtlParam_GetUnkAC(BtlCapiBChr *chr);
extern s32 BtlParam_GetSlotId(BtlCapiBChr *chr, s32 slot);
extern s32 BtlParam_GetSlotCost(BtlCapiBChr *chr, s32 slot);
extern s32 BtlParam_CountSlots(BtlCapiBChr *chr);
extern s32 BtlParam_GetUnkB4(BtlCapiBChr *chr, s32 slot);
extern s32 BtlParam_GetCostAE(BtlCapiBChr *chr, s32 slot);
extern s32 BtlParam_GetCount80(BtlCapiBChr *chr);
extern s32 BtlParam_GetUnk82(BtlCapiBChr *chr);
extern s32 BtlParam_GetGaugeB(BtlCapiBChr *chr);
extern s32 BtlParam_GetUnk8F(BtlCapiBChr *chr, s32 n);
extern s32 BtlKiBlast_GetFlagsOfHit(BtlCapiBBlastRec *rec);
extern s32 BtlSuper_GetFlags(BtlCapiBChr *chr, s32 cls);
extern s32 BtlSuper_GetType(BtlCapiBChr *chr, s32 cls);
extern s32 BtlSuper_GetKiCost(BtlCapiBChr *chr, s32 cls);
extern s32 BtlSuper_GetPromptRowIndex(BtlCapiBChr *chr, s32 n);
extern s32 BtlSuper_GetUnk165(BtlCapiBChr *chr, s32 cls);
extern s32 BtlSkill_GetFlags(BtlCapiBChr *chr, s32 slot);
extern s32 BtlSkill_GetUnk9E(BtlCapiBChr *chr, s32 slot);
extern s32 BtlSkill_GetBlastCost(BtlCapiBChr *chr, s32 slot);

extern s32 BtlCharApi_ObjQuery24D610(s32 objId, s32 arg1, s32 arg2);
extern f32 BtlCharApi_ObjGetUnkC78(s32 objId);
extern f32 BtlCharApi_ObjGetUnkC80(s32 objId);


s32 BtlCharApi_IsUnkCACPaired(s32 objId) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);
    BtlCapiBObj * __ptr32 __uptr obj;

    if (chr != 0) {
        obj = BtlChar_GetObj(chr);
        if (obj != 0) {
            return obj->unkCAD == ~obj->unkCAC;
        }
        return 0;
    }
    return 0;
}


s32 BtlCharApi_GetAction(s32 objId) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return BtlAct_GetCurrent(chr);
    }
    return 0;
}


s32 BtlCharApi_GetBlastShots(s32 objId) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return chr->blastShots;
    }
    return 0;
}


s32 BtlCharApi_GetBlastRoom(s32 objId) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);
    s32 count;
    s32 left;
    s32 room;

    if (chr != 0) {
        left = BtlParam_GetCount80(chr) - chr->blastShots;
        BtlMove_CanFireBlast(chr, 0, &count);
        room = BtlParam_GetCount80(chr) - count;
        if (left < room) {
            room = left;
        }
        return room;
    }
    return 0;
}


s32 BtlCharApi_HasBlastLimit(s32 objId) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return BtlParam_GetCount80(chr) > 0;
    }
    return 0;
}


s32 BtlCharApi_GetBlastRoomB(s32 objId) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);
    s32 count;
    s32 left;
    s32 room;

    if (chr != 0) {
        left = BtlParam_GetCount80(chr) - chr->blastShots;
        BtlMove_CanFireBlast(chr, 1, &count);
        room = BtlParam_GetUnk82(chr) - count;
        if (left < room) {
            room = left;
        }
        return room;
    }
    return 0;
}


s32 BtlCharApi_TestFlag66(s32 objId) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return BtlChar_TestFlag(chr, 0x66);
    }
    return 0;
}


s32 BtlCharApi_SkipBlastRec(s32 objId, BtlCapiBBlastRec *rec, s32 mode) {
    if (mode < 2) {
        if (rec->type != 0) {
            return 1;
        }
        if (rec->def == 0) {
            return 1;
        }
        if (objId == rec->objId) {
            return 1;
        }
    } else {
        if (rec->type != 1) {
            return 1;
        }
        if (rec->src == 0) {
            return 1;
        }
        if (objId == rec->src->ownerId) {
            return 1;
        }
    }
    if (rec->unk54 == 1) {
        return 1;
    }
    return rec->seen == 1;
}




s32 BtlCharApi_FindIncomingBlast(s32 objId, s32 mode) {
    Vec4 pos;
    Vec4 toBlast;
    u64 blastPos[2];
    Vec4 dir;
    Vec4 diff;
    Vec4 step;
    BtlCapiBBlastList * __ptr32 __uptr list;
    BtlCapiBBlastRec * __ptr32 __uptr rec;
    s32 i;
    f32 dist;
    f32 reach;

    if (mode < 2) {
        reach = 0xa00000p-21f;
    } else {
        reach = 0xf33333p-23f;
    }
    BtlCharApi_GetPos(objId, &pos);
    list = EftHit_GetList();
    for (i = 0; i < list->count; i++) {
        rec = &list->rec[i];
        if (BtlCharApi_SkipBlastRec(objId, rec, mode) == 1) {
            continue;
        }
        blastPos[0] = rec->pos[0];
        blastPos[1] = rec->pos[1];
        Vec3_Sub(&toBlast, (Vec4 * __ptr32 __uptr )rec->pos, &pos);
        Vec3_Normalize(&toBlast, &toBlast);
        Vec3_Sub(&step, (Vec4 * __ptr32 __uptr )rec->pos, &rec->prevPos);
        Vec3_Normalize(&dir, &step);
        if (0x0p0f < Vec3_Dot(&toBlast, &dir)) {
            continue;
        }
        Vec3_Sub(&diff, (Vec4 * __ptr32 __uptr )blastPos, &pos);
        dist = Vec3_Length(&diff) - BtlCharApi_GetRadius(objId) - 0xa00000p-20f;
        if (Vec3_Length(&step) * reach < dist) {
            continue;
        }
        if (mode != 1) {
            return i;
        }
        switch (rec->def->kind) {
        case 0:
        case 4:
        case 8:
            return 0;
        }
        return (BtlKiBlast_GetFlagsOfHit(rec) & 1) ? 2 : 1;
    }
    return -1;
}


s32 BtlCharApi_IsBlastPassing(s32 objId) {
    Vec4 pos;
    Vec4 toBlast;
    Vec4 dir;
    Vec4 step;
    BtlCapiBBlastList * __ptr32 __uptr list;
    BtlCapiBBlastRec * __ptr32 __uptr rec;
    s32 i;

    list = EftHit_GetList();
    BtlCharApi_GetPos(objId, &pos);
    for (i = 0; i < list->count; i++) {
        rec = &list->rec[i];
        if (rec->type == 0) {
            if (objId == rec->def->ownerId) {
                continue;
            }
        } else {
            if (objId == rec->src->ownerId) {
                continue;
            }
        }
        if (rec->unk54 == 1) {
            continue;
        }
        Vec3_Sub(&toBlast, (Vec4 * __ptr32 __uptr )rec->pos, &pos);
        Vec3_Normalize(&toBlast, &toBlast);
        Vec3_Sub(&step, (Vec4 * __ptr32 __uptr )rec->pos, &rec->prevPos);
        Vec3_Normalize(&dir, &step);
        if (!(0x0p0f < Vec3_Dot(&toBlast, &dir))) {
            return 1;
        }
    }
    return 0;
}


void BtlCharApi_MarkIncomingBlast(s32 objId) {
    BtlCapiBBlastList * __ptr32 __uptr list = EftHit_GetList();
    s32 i = BtlCharApi_FindIncomingBlast(objId, 0);
    BtlCapiBBlastRec * __ptr32 __uptr rec;

    if (i >= 0) {
        rec = list->rec;
        rec += i;
        rec->seen = 1;
    }
}



f32 BtlCharApi_GetTechniqueProgress(s32 objId) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);
    s32 frame;
    f32 start;
    f32 len;

    if (chr == 0) {
        return 0x0p0f;
    }
    if (chr->unk1294 >= 0) {
        return chr->unk1294;
    }
    frame = BtlCharApi_ObjQuery24D610(objId, 1, 1);
    if (frame < 0) {
        return (-0x800000p-23f);
    }
    start = BtlCharApi_ObjGetUnkC78(objId);
    len = BtlCharApi_ObjGetUnkC80(objId);
    if (0xa3d70ap-30f < len) {
        return ((f32)frame - start) / len;
    }
    return (-0x800000p-23f);
}


BtlCapiBSkills *BtlCharApi_GetSkillTable(s32 objId) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);
    BtlCapiBObj * __ptr32 __uptr obj;

    if (chr != 0) {
        obj = BtlChar_GetObj(chr);
        if (obj != 0) {
            return obj->skills;
        }
        return 0;
    }
    return 0;
}


BtlCapiBMoves *BtlCharApi_GetMoveTable(s32 objId) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);
    BtlCapiBObj * __ptr32 __uptr obj;

    if (chr != 0) {
        obj = BtlChar_GetObj(chr);
        if (obj != 0) {
            return obj->moves;
        }
        return 0;
    }
    return 0;
}


s32 BtlCharApi_GetAttackAttr(s32 objId) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        if (BtlAtk_GetId(chr) < 0xA3) {
            return BtlAtk_GetFlags(chr);
        }
        return 0;
    }
    return 0;
}


s32 BtlCharApi_GetHp(s32 objId) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return BtlMember_GetActiveGauge(chr)->hp;
    }
    return 0;
}


s32 BtlCharApi_GetHpMax(s32 objId) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return BtlMember_GetActiveGauge(chr)->hpMax;
    }
    return 0;
}


s32 BtlCharApi_GetKi(s32 objId) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return BtlMember_GetActiveGauge(chr)->ki;
    }
    return 0;
}


s32 BtlCharApi_GetBlast(s32 objId) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return BtlMember_GetActiveGauge(chr)->blast;
    }
    return 0;
}


s32 BtlCharApi_GetBlastMax(s32 objId) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return BtlMember_GetActiveGauge(chr)->blastMax;
    }
    return 0;
}


s32 BtlCharApi_GetMaxPower(s32 objId) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return BtlMember_GetActiveGauge(chr)->maxPower;
    }
    return 0;
}


s32 BtlCharApi_GetSwitchGauge(s32 objId) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return chr->switchGauge;
    }
    return 0;
}


s32 BtlCharApi_IsBlockedByOpponent(s32 objId) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return BtlMove_IsBlockedByOpponent(chr);
    }
    return 0;
}


s32 BtlCharApi_HasParamBit80(s32 objId) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return (BtlParam_GetUnk0(chr) >> 7) & 1;
    }
    return 0;
}


s32 BtlCharApi_CanTransform(s32 objId) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);
    s32 slot;

    if (chr != 0) {
        slot = BtlParam_GetUnkAC(chr);
        if (slot < 0) {
            return 0;
        }
        return BtlAct_CanTransform(chr, slot, 1, 1) != 0;
    }
    return 0;
}


s32 BtlCharApi_CanFuse(s32 objId) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);
    s32 i;

    if (chr == 0) {
        return 0;
    }
    for (i = 0; i < 3; i++) {
        if (BtlAct_CanFuse(chr, i, 1, 1, 0)) {
            return 1;
        }
    }
    return 0;
}


s32 BtlCharApi_CanSwitch(s32 objId) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return BtlAct_CanSwitch(chr, 1, 1) != 0;
    }
    return 0;
}


s32 BtlCharApi_GetCpuLevel(s32 objId) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return BtlMember_GetActive(chr)->cpuLevel;
    }
    return 0;
}


s32 BtlCharApi_GetAiType(s32 objId) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return BtlMember_GetActive(chr)->aiType;
    }
    return 0;
}


s32 BtlCharApi_IsUnk1070Set(s32 objId) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return chr->unk1070 != -30;
    }
    return 0;
}


s32 BtlCharApi_GetTransformCost(s32 objId) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);
    s32 slot;

    if (chr != 0) {
        if (BtlParam_CountSlots(chr) != 0) {
            slot = BtlParam_GetUnkAC(chr);
            if (slot == -1) {
                return 0;
            }
            return BtlParam_GetSlotCost(chr, slot);
        }
        return 0;
    }
    return 0;
}



s32 BtlCharApi_PickFusionSlot(s32 objId) {
    s32 list[3];
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);
    s32 n = 0;
    s32 blast = BtlSide_GetBlast(objId);
    s32 r = Rand_Range(100);
    s32 i;
    s32 cost;

    if (chr == 0) {
        return 0;
    }
    for (i = 0; i < 3; i++) {
        cost = BtlParam_GetCostAE(chr, i);
        if (cost != 0 && !(blast < cost)) {
            list[n] = i;
            n++;
        }
    }
    switch (n) {
    case 1:
        return list[0];
    case 0:
        return -1;
    case 2:
        return list[Rand_Range(2)];
    case 3:
        if (r < 35) {
            return 0;
        }
        return r < 55 ? 1 : 2;
    }
    return -1;
}



s32 BtlCharApi_PickTransformSlot(s32 objId) {
    s32 list[4];
    s32 n = 0;
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);
    s32 has3 = 0;
    s32 blast = BtlSide_GetBlast(objId);
    s32 r = Rand_Range(100);
    s32 i;
    s32 cost;

    if (chr == 0) {
        return 0;
    }
    for (i = 0; i < 4; i++) {
        cost = BtlParam_GetSlotCost(chr, i);
        if (cost == 0 && i != 3) {
            continue;
        }
        if (blast < cost) {
            continue;
        }
        list[n] = i;
        if (i == 3) {
            has3 = 1;
        }
        n++;
    }
    switch (n) {
    case 0:
        break;
    case 1:
        return list[0];
    case 2:
        if (has3) {
            if (r < 2) {
                return 3;
            }
            return list[0];
        }
        return list[Rand_Range(2)];
    case 3:
        if (has3) {
            if (r < 2) {
                return 3;
            }
            if (r < 60) {
                return list[0];
            }
            return list[1];
        }
        if (r < 60) {
            return list[0];
        }
        if (r < 90) {
            return list[1];
        }
        return list[2];
    case 4:
        if (has3) {
            if (r < 2) {
                return 3;
            }
            if (r < 60) {
                return list[0];
            }
            if (r < 90) {
                return list[1];
            }
            return list[2];
        }
        break;
    }
    return -1;
}


s32 BtlCharApi_IsChangingForm(s32 objId) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);
    s32 action;

    if (chr != 0) {
        action = BtlAct_GetCurrent(chr);
        switch (action) {
        case 0xEC:
        case 0xED:
        case 0xEE:
        case 0xEF:
        case 0xF0:
        case 0xF1:
        case 0xF2:
            return 1;
        }
        return 0;
    }
    return 0;
}


s32 BtlCharApi_GetParamUnk14(s32 objId) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return BtlChar_GetObj(chr)->param->unk14;
    }
    return 0;
}


s32 BtlCharApi_GetParamFlags(s32 objId) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return BtlChar_GetObj(chr)->param->flags;
    }
    return 0;
}


s32 BtlCharApi_GetParamUnk18(s32 objId) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return BtlChar_GetObj(chr)->param->unk18;
    }
    return 0;
}


s32 BtlCharApi_GetMemberCount(s32 objId) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return chr->memberCount;
    }
    return 0;
}


s32 BtlCharApi_GetActiveMember(s32 objId) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return BtlMember_GetActiveIndex(chr);
    }
    return 0;
}


s32 BtlCharApi_GetSwitchTarget(s32 objId) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return BtlMember_GetSwitchTarget(chr);
    }
    return 0;
}


s32 BtlCharApi_GetMemberHpPercent(s32 objId, s32 member) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);
    BtlCapiBGauge * __ptr32 __uptr g;
    s32 pct;

    if (chr != 0) {
        g = BtlMember_GetGauge(chr, member);
        if (g->hpMax > 0) {
            pct = (f32)g->hp / (f32)g->hpMax * 0xc80000p-17f;
            if (pct <= 0 && g->hp > 0) {
                pct = 1;
            }
            return pct;
        }
        return 0;
    }
    return 0;
}


s32 BtlCharApi_GetMemberKiPercent(s32 objId, s32 member) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);
    BtlCapiBGauge * __ptr32 __uptr g;
    s32 pct;

    if (chr != 0) {
        g = BtlMember_GetGauge(chr, member);
        if (g->kiMax > 0) {
            pct = (f32)g->ki / (f32)g->kiMax * 0xc80000p-17f;
            if (pct <= 0 && g->ki > 0) {
                pct = 1;
            }
            return pct;
        }
        return 0;
    }
    return 0;
}


s32 BtlCharApi_GetOppSkillKind(s32 objId) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);
    BtlCapiBChr * __ptr32 __uptr opp;

    if (chr == 0) {
        return -1;
    }
    opp = BtlChar_Get(BtlOpp_GetPlayer(chr));
    if (!BtlAct_IsTechniqueId(BtlAct_GetCurrent(opp))) {
        return -1;
    }
    return ({ __auto_type __r2l1 = (BtlAct_GetCurrentClass(opp)); __auto_type __r2l2 = (opp); BtlSuper_GetUnk165(__r2l2, __r2l1); });
}


s32 BtlCharApi_IsOppSkillFlag4(s32 objId) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);
    BtlCapiBChr * __ptr32 __uptr opp;

    if (chr != 0) {
        opp = BtlChar_Get(BtlOpp_GetPlayer(chr));
        if (BtlAct_IsTechniqueId(BtlAct_GetCurrent(opp))) {
            return (({ __auto_type __r2l3 = (BtlAct_GetCurrentClass(opp)); __auto_type __r2l4 = (opp); BtlSuper_GetFlags(__r2l4, __r2l3); }) >> 2) & 1;
        }
        return 0;
    }
    return 0;
}



s32 BtlCharApi_TestOppSkillFlags(s32 objId) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);
    BtlCapiBChr * __ptr32 __uptr opp;
    s32 cls;
    s32 flags;
    s32 unk;

    if (chr != 0) {
        opp = BtlChar_Get(BtlOpp_GetPlayer(chr));
        if (BtlAct_IsTechniqueId(BtlAct_GetCurrent(opp))) {
            cls = BtlAct_GetCurrentClass(opp);
            flags = BtlSuper_GetFlags(opp, cls);
            unk = BtlSuper_GetType(opp, cls);
            if (flags & 1) {
                return 1;
            }
            if ((flags & 2) && 0xe66666p-24f < chr->unkE44) {
                return 1;
            }
            return unk == 1;
        }
        return 0;
    }
    return 0;
}


s32 BtlCharApi_GetOppSkillClass(s32 objId) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);
    BtlCapiBChr * __ptr32 __uptr opp;

    if (chr == 0) {
        return -1;
    }
    opp = BtlChar_Get(BtlOpp_GetPlayer(chr));
    if (!BtlAct_IsTechniqueId(BtlAct_GetCurrent(opp))) {
        return -1;
    }
    return BtlAct_GetCurrentClass(opp);
}


s32 BtlCharApi_GetOppMoveKind(s32 objId) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);
    BtlCapiBChr * __ptr32 __uptr opp;

    if (chr == 0) {
        return -1;
    }
    opp = BtlChar_Get(BtlOpp_GetPlayer(chr));
    if ((u32)(BtlAct_GetCurrent(opp) - 0xFD) >= 6) {
        return -1;
    }
    return ({ __auto_type __r2l5 = (BtlAct_GetCurrentClass(opp)); __auto_type __r2l6 = (opp); BtlSkill_GetUnk9E(__r2l6, __r2l5); });
}


s32 BtlCharApi_GetClashCountB(s32 objId) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return chr->clashCountB;
    }
    return 0;
}


s32 BtlCharApi_GetClashCountA(s32 objId) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return chr->clashCountA;
    }
    return 0;
}


s32 BtlCharApi_IsMoveSlotActive(s32 objId, u32 slot) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);
    s32 n;

    if (chr == 0) {
        return 0;
    }
    if (slot >= 2) {
        return 0;
    }
    n = slot != 0;
    if (chr->dodgeKind == slot) {
        if (chr->dodges > 0) {
            return 1;
        }
        if (chr->dodgesB > 0) {
            return 1;
        }
    }
    return chr->slotOn[n];
}


s32 BtlCharApi_IsMoveFlag100(s32 objId, u32 slot) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr == 0) {
        return 0;
    }
    if (slot >= 2) {
        return 0;
    }
    return (BtlSkill_GetFlags(chr, slot) >> 8) & 1;
}


s32 BtlCharApi_GetStunTimer(s32 objId) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return chr->stunTimer;
    }
    return 0;
}



s32 BtlCharApi_GetPromptButtons(s32 objId) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);
    BtlCapiBPrompt * __ptr32 __uptr p;

    if (chr == 0) {
        return 0;
    }
    if (chr->switchPrompt < 2) {
        return 0;
    }
    p = &gBtlChars->prompts[BtlSuper_GetPromptRowIndex(chr, chr->switchPrompt)];
    if (BtlChar_TestFlag(chr, 0xA2)) {
        return 0;
    }
    if (BtlChar_TestFlag(chr, 0xA3)) {
        return 4;
    }
    switch (p->button) {
    case 0:
        return 0x18;
    case 1:
        return 0x28;
    case 2:
        return 0x48;
    case 3:
        return 0x88;
    }
    return 0;
}


s32 BtlCharApi_GetUnk1290(s32 objId) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        if (Battle_GetMode() != 1) {
            return 0;
        }
        return chr->unk1290;
    }
    return 0;
}


s32 BtlCharApi_IsUnk106CLow(s32 objId) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return chr->unk106C < -29;
    }
    return 0;
}





s32 BtlCharApi_GetArmorBreakLevel(s32 objId) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);
    BtlCapiBChr * __ptr32 __uptr opp;
    s32 level;
    s32 i;

    if (chr == 0) {
        return 4;
    }
    opp = BtlChar_Get(BtlOpp_GetPlayer(chr));
    level = 0;
    if (BtlParam_GetFlags(opp) & 4) {
        level = 1;
    }
    if (BtlParam_GetFlags(opp) & 8) {
        level--;
    }
    if (BtlParam_GetFlags(chr) & 4) {
        level--;
    }
    if (BtlParam_GetFlags(chr) & 8) {
        level++;
    }
    if (BtlAct_TestPoweredSkill(opp, 0x40)) {
        level++;
    }
    level += opp->unkE14 > 0;
    if (BtlMember_HasAbility(opp, 0x46)) {
        level++;
    }
    if (BtlAct_TestPoweredSkill(chr, 0x100)) {
        level--;
    }
    if (BtlMember_HasAbility(chr, 0x47)) {
        level--;
    } else if (BtlMember_HasAbility(chr, 0x70)) {
        if (BtlChar_TestFlag(chr, 6)) {
            level--;
        }
    }
    for (i = 0; i < 5; i++) {
        if (level - BtlAtk_GetUnk2COf(chr, i) <= 0) {
            if (i < 2) {
                return 0;
            }
            return i - 1;
        }
    }
    return 4;
}


s32 BtlCharApi_GetParamByte2(s32 objId) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return BtlChar_GetObj(chr)->param->unk2;
    }
    return 0;
}


f32 BtlCharApi_GetUnkE44B(s32 objId) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return chr->unkE44;
    }
    return 0x0p0f;
}


s32 BtlCharApi_GetUnkD74Diff(s32 objId) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        if (chr->unkD74 == 0) {
            return -1;
        }
        return chr->unkD74 - chr->unkD70;
    }
    return 0;
}


s32 BtlCharApi_IsAnimFlag2800(s32 objId) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);
    s32 flags;

    if (chr != 0) {
        flags = BtlAnim_GetFlags(BtlAnim_GetId(chr));
        if (!(flags & 0x2800)) {
            return 0;
        }
        if (flags & 0x8000) {
            return 0;
        }
        return 1;
    }
    return 0;
}


s32 BtlCharApi_TestPoseBit80(s32 objId, s32 always) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr == 0) {
        return 0;
    }
    if (always == 0 && !BtlChar_IsStage4Or27()) {
        return 0;
    }
    return BtlChar_GetPos(chr)->unkD0_7;
}


s32 BtlCharApi_TestFlag98(s32 objId) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return BtlChar_TestFlag(chr, 0x98);
    }
    return 0;
}


s32 BtlCharApi_TestFlagBE(s32 objId) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return BtlChar_TestFlag(chr, 0xBE);
    }
    return 0;
}


s32 BtlCharApi_GetUnkE40(s32 objId) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return chr->unkE40;
    }
    return 0;
}


s32 BtlCharApi_GetParamByte8F(s32 objId, s32 n) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return BtlParam_GetUnk8F(chr, n);
    }
    return 0;
}


void BtlCtrl_StartEntrance(s32 player) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_Get(player);

    if (chr != 0) {
        BtlChar_SetFlag(chr, 0xEF);
    }
}


void BtlCtrl_EndEntrance(s32 player) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_Get(player);

    if (chr != 0) {
        BtlChar_SetFlag(chr, 0xF0);
    }
}


void BtlCtrl_StartWinPose(s32 player) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_Get(player);

    if (chr != 0) {
        BtlChar_SetFlag(chr, 0xF1);
    }
}


void BtlCtrl_StartLosePose(s32 player) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_Get(player);

    if (chr != 0) {
        BtlChar_SetFlag(chr, 0xF2);
    }
}


s32 BtlCtrl_IsPoseReached(s32 player) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_Get(player);

    if (chr == 0) {
        return 0;
    }
    switch (BtlAnim_GetId(chr)) {
    case 0x181:
    case 0x183:
        return 1;
    case 0x184:
        if (BtlChar_TestFlag(chr, 0x31)) {
            return 1;
        }
        break;
    }
    return 0;
}



void BtlCtrl_PlayMotion(s32 player, s32 motion, s32 loop, f32 blend) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_Get(player);

    if (chr != 0) {

        {extern int Port_StoryActive(void);if(Port_StoryActive())BtlChar_ClearFlag(chr,0xFB);}

        chr->motion = motion;
        chr->motionBlend = blend;
        chr->motionLoop = loop;
        BtlChar_SetHeldFlag(chr, 0xFA);
    }
}


void BtlCtrl_SetPos(s32 player, Vec4 *pos) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_Get(player);

    if (chr != 0) {
        Vec4_Copy(&chr->warpPos, pos);
        BtlChar_SetHeldFlag(chr, 0xFC);



        {extern int Port_StoryActive(void);extern s32 BtlStage_FindZoneNear(s32,Vec4*);
         extern void BtlChar_Place(void*,Vec4*,Vec4*,s32);
         if(Port_StoryActive()){



          extern int Port_StoryChapter(void);
          extern int Port_StoryGroundedBody(int);
          extern int Port_StorySceneOwns(int);if(Port_StoryChapter()==6||Port_StoryGroundedBody(player)||Port_StorySceneOwns(player)){Vec4* __ptr32 __uptr offset=(Vec4* __ptr32 __uptr )chr->pose.unk20;offset->x=offset->y=offset->z=offset->w=0;}
          ({ __auto_type __r2l7 = (BtlStage_FindZoneNear(-1,pos)); __auto_type __r2l8 = (&BtlChar_GetPos(chr)->rot); __auto_type __r2l9 = (pos); __auto_type __r2l10 = (chr); BtlChar_Place(__r2l10, __r2l9, __r2l8, __r2l7); });




          {extern void BtlChar_ClearSnapshots(BtlCapiBChr*);BtlChar_ClearSnapshots(chr);}
          BtlChar_ClearFlag(chr,0xFC);}}

    }
}


void BtlCtrl_GetPos(s32 player, Vec4 *out) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_Get(player);

    if (chr != 0) {
        ({ __auto_type __r2l11 = (&BtlChar_GetPos(chr)->pos); __auto_type __r2l12 = (out); Vec4_Copy(__r2l12, __r2l11); });
    }
}


void BtlCtrl_SetRot(s32 player, Vec4 *rot) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_Get(player);

    if (chr != 0) {
        Vec4_Copy(&chr->warpRot, rot);
        BtlChar_SetHeldFlag(chr, 0xFD);

        {extern int Port_StoryActive(void);extern s32 BtlStage_FindZoneNear(s32,Vec4*);
         extern void BtlChar_Place(void*,Vec4*,Vec4*,s32);
         if(Port_StoryActive()){Vec4* __ptr32 __uptr p=&BtlChar_GetPos(chr)->pos;({ __auto_type __r2l13 = (BtlStage_FindZoneNear(-1,p)); __auto_type __r2l14 = (rot); __auto_type __r2l15 = (p); __auto_type __r2l16 = (chr); BtlChar_Place(__r2l16, __r2l15, __r2l14, __r2l13); });
          {extern void BtlChar_ClearSnapshots(BtlCapiBChr*);BtlChar_ClearSnapshots(chr);}
          BtlChar_ClearFlag(chr,0xFD);}}

    }
}


void BtlCtrl_GetRot(s32 player, Vec4 *out) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_Get(player);

    if (chr != 0) {
        ({ __auto_type __r2l17 = (&BtlChar_GetPos(chr)->rot); __auto_type __r2l18 = (out); Vec4_Copy(__r2l18, __r2l17); });
    }
}


s32 BtlCtrl_GetActiveMember(s32 player) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_Get(player);

    if (chr != 0) {
        return BtlMember_GetActiveIndex(chr);
    }
    return 0;
}


s32 BtlCtrl_IsAction4(s32 player) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_Get(player);

    if (chr != 0) {
        return BtlAct_GetCurrent(chr) == 4;
    }
    return 0;
}


s32 BtlCtrl_IsMotionPlaying(s32 player) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_Get(player);

    if (chr != 0) {
        if (chr->motionLoop == 1) {
            return 1;
        }
        return BtlChar_TestFlag(chr, 0x31) == 0;
    }
    return 0;
}


void BtlCtrl_StopMotion(s32 player) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_Get(player);

    if (chr != 0) {
        BtlChar_ClearFlag(chr, 0xFA);
        BtlChar_SetFlag(chr, 0xFB);
    }
}


void BtlCtrl_SetAuraOn(s32 player) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_Get(player);

    if (chr != 0) {
        BtlChar_SetHeldFlag(chr, 0xFE);
        BtlChar_ClearFlag(chr, 0xFF);
    }
}


void BtlCtrl_SetAuraOff(s32 player) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_Get(player);

    if (chr != 0) {
        BtlChar_ClearFlag(chr, 0xFE);
        BtlChar_SetHeldFlag(chr, 0xFF);
    }
}



s32 BtlCtrl_SetChargeFx(s32 player, s32 on) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_Get(player);

    if (chr != 0) {
        if (on) {
            BtlChar_SetHeldFlag(chr, 0x101);
        } else {
            BtlChar_ClearFlag(chr, 0x101);
        }
    }
}



void BtlCtrl_BurstChargeFx(s32 player) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_Get(player);

    if (chr != 0) {
        BtlChar_SetHeldFlag(chr, 0x102);
    }
}



void BtlCtrl_ClearHidden(s32 player) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_Get(player);

    if (chr != 0) {
        BtlChar_ClearFlag(chr, 0x100);
    }
}


void BtlCtrl_SetHidden(s32 player) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_Get(player);

    if (chr != 0) {
        BtlChar_SetHeldFlag(chr, 0x100);
    }
}


void BtlCtrl_ReloadMemberBonus(s32 player, u32 member) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_Get(player);

    if (chr != 0 && member < 5) {
        BtlChar_SetHeldFlag(chr, member + 0x103);
    }
}


void BtlCtrl_ReloadMemberAbilities(s32 player, u32 member) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_Get(player);

    if (chr != 0 && member < 5) {
        BtlChar_SetHeldFlag(chr, member + 0x108);
    }
}


void BtlCtrl_SetFlag10D(s32 player) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_Get(player);

    if (chr != 0) {
        BtlChar_SetHeldFlag(chr, 0x10D);
    }
}


void BtlCtrl_ClearFlag10D(s32 player) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_Get(player);

    if (chr != 0) {
        BtlChar_ClearFlag(chr, 0x10D);
    }
}




s32 BtlCtrl_AddHp(s32 player, s32 member, f32 percent) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_Get(player);
    BtlCapiBGauge * __ptr32 __uptr g;
    s32 amount;

    if (chr != 0) {
        g = BtlMember_GetGauge(chr, member);
        amount = g->hpMax * percent * 0xa3d70ap-30f;
        if (member == BtlMember_GetActiveIndex(chr)) {
            if (amount >= 0) {
                BtlMember_AddHealth(chr, amount);
            } else {
                BtlMember_Damage(chr, -amount, 0x42B);
            }
        } else {
            g->hp = BtlUtil_Clamp(g->hp + amount, 0, g->hpMax);
        }
    }
}


void BtlCtrl_RaiseHp(s32 player, s32 member, f32 percent) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_Get(player);
    BtlCapiBGauge * __ptr32 __uptr g;
    s32 target;
    s32 max;

    if (chr != 0) {
        g = BtlMember_GetGauge(chr, member);
        max = g->hpMax;
        target = max * percent * 0xa3d70ap-30f;
        if (target <= 0 && 0x0p0f < percent) {
            target = 1;
        }
        g->hp = BtlUtil_Clamp(target, g->hp, max);
    }
}


void BtlCtrl_LowerHp(s32 player, s32 member, f32 percent) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_Get(player);
    BtlCapiBGauge * __ptr32 __uptr g;
    s32 target;

    if (chr != 0) {
        g = BtlMember_GetGauge(chr, member);
        target = g->hpMax * percent * 0xa3d70ap-30f;
        if (target <= 0 && 0x0p0f < percent) {
            target = 1;
        }
        g->hp = BtlUtil_Clamp(target, 0, g->hp);
    }
}


s32 BtlCtrl_AddKi(s32 player, s32 member, s32 bars) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_Get(player);
    BtlCapiBGauge * __ptr32 __uptr g;
    s32 amount;

    if (chr != 0) {
        g = BtlMember_GetGauge(chr, member);
        amount = bars * 20000;
        if (member == BtlMember_GetActiveIndex(chr)) {
            if (amount >= 0) {
                BtlMember_AddKi(chr, amount);
            } else {
                BtlMember_DrainKi(chr, -amount);
            }
        } else {
            g->ki = BtlUtil_Clamp(g->ki + amount, 0, g->kiMax);
        }
    }
}


void BtlCtrl_RaiseKi(s32 player, s32 member, s32 bars) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_Get(player);
    BtlCapiBGauge * __ptr32 __uptr g;

    if (chr != 0) {
        g = BtlMember_GetGauge(chr, member);
        g->ki = BtlUtil_Clamp(bars * 20000, g->ki, g->kiMax);
    }
}


void BtlCtrl_LowerKi(s32 player, s32 member, s32 bars) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_Get(player);
    BtlCapiBGauge * __ptr32 __uptr g;

    if (chr != 0) {
        g = BtlMember_GetGauge(chr, member);
        g->ki = BtlUtil_Clamp(bars * 20000, 0, g->ki);
    }
}


s32 BtlCtrl_AddBlast(s32 player, s32 member, s32 stocks) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_Get(player);
    BtlCapiBGauge * __ptr32 __uptr g;
    s32 amount;

    if (chr != 0) {
        g = BtlMember_GetGauge(chr, member);
        amount = stocks * 100000;
        if (member == BtlMember_GetActiveIndex(chr)) {
            if (amount >= 0) {
                BtlMember_AddBlast(chr, amount);
            } else {
                BtlMember_SubBlast(chr, -amount);
            }
        } else {
            g->blast = BtlUtil_Clamp(g->blast + amount, 0, g->blastMax);
        }
    }
}


void BtlCtrl_RaiseBlast(s32 player, s32 member, s32 stocks) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_Get(player);
    BtlCapiBGauge * __ptr32 __uptr g;

    if (chr != 0) {
        g = BtlMember_GetGauge(chr, member);
        g->blast = BtlUtil_Clamp(stocks * 100000, g->blast, g->blastMax);
    }
}


void BtlCtrl_LowerBlast(s32 player, s32 member, s32 stocks) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_Get(player);
    BtlCapiBGauge * __ptr32 __uptr g;

    if (chr != 0) {
        g = BtlMember_GetGauge(chr, member);
        g->blast = BtlUtil_Clamp(stocks * 100000, 0, g->blast);
    }
}


s32 BtlCtrl_SetMaxPower(s32 player, s32 on) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_Get(player);

    if (chr != 0) {
        if (on) {
            BtlMember_AddKi(chr, 100000);
            BtlMember_AddMaxPower(chr, 30000);
            BtlChar_SetHeldFlag(chr, 6);
        } else {
            BtlChar_ClearFlag(chr, 6);
        }
    }
}



s32 BtlCtrl_Transform(s32 player, s32 id) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_Get(player);
    s32 slot;
    s32 i;
    BtlCapiBGauge * __ptr32 __uptr g;

    if (chr != 0) {
        slot = -1;
        for (i = 0; i < 4; i++) {
            if (BtlParam_GetSlotId(chr, i) == id) {
                slot = i;
                break;
            }
        }
        if (slot < 0) {

            {extern void Port_Dbg3(const char*,s32,s32,s32,s32);({ __auto_type __r2l19 = (BtlParam_GetSlotId(chr,3)); __auto_type __r2l20 = (BtlParam_GetSlotId(chr,0)); __auto_type __r2l21 = (id); __auto_type __r2l22 = (player); __auto_type __r2l23 = ("story transform no slot"); Port_Dbg3(__r2l23, __r2l22, __r2l21, __r2l20, __r2l19); });}

            return 0;
        }
        if (!BtlAct_CanTransform(chr, slot, 0, 0)) {

            {extern void Port_Dbg3(const char*,s32,s32,s32,s32);({ __auto_type __r2l24 = (BtlAct_GetCurrent(chr)); __auto_type __r2l25 = (slot); __auto_type __r2l26 = (id); __auto_type __r2l27 = (player); __auto_type __r2l28 = ("story transform rejected"); Port_Dbg3(__r2l28, __r2l27, __r2l26, __r2l25, __r2l24); });}

            return 0;
        }
        g = BtlMember_GetActiveGauge(chr);
        g->blast = ({ __auto_type __r2l29 = (g->blastMax); __auto_type __r2l30 = (g->blast); __auto_type __r2l31 = (BtlParam_GetSlotCost(chr, slot)); BtlUtil_Clamp(__r2l31, __r2l30, __r2l29); });

        {extern int Port_StoryFormGranted(int,int);if(Port_StoryFormGranted(player,id)){
            extern void BtlAct_Request(void*,s32);extern s32 BtlAct_GetQueued(void*);
            BtlChar_ClearFlag(chr,0xFA);BtlChar_ClearFlag(chr,0xFB);
            if(!BtlAct_QueueTransform(chr,slot))return 0;
            ({ __auto_type __r2l32 = (BtlAct_GetQueued(chr)); __auto_type __r2l33 = (chr); BtlAct_Request(__r2l33, __r2l32); });return 1;
        }}

        BtlChar_SetHeldFlag(chr, slot + 0x116);
        BtlChar_ClearFlag(chr, 0xBE);
        chr->stunTimer = 0;
        return 1;
    }
    return 0;
}



s32 BtlCtrl_Fuse(s32 player, s32 id) {
    s32 partner;
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_Get(player);
    s32 slot;
    s32 i;
    BtlCapiBGauge * __ptr32 __uptr g;

    if (chr != 0) {
        slot = -1;
        for (i = 0; i < 3; i++) {
            if (BtlParam_GetUnkB4(chr, i) == id) {
                slot = i;
                break;
            }
        }
        if (slot < 0) {
            return 0;
        }
        if (!BtlAct_CanFuse(chr, slot, 0, 0, &partner)) {
            return 0;
        }
        g = BtlMember_GetActiveGauge(chr);
        g->blast = ({ __auto_type __r2l34 = (g->blastMax); __auto_type __r2l35 = (g->blast); __auto_type __r2l36 = (BtlParam_GetCostAE(chr, slot)); BtlUtil_Clamp(__r2l36, __r2l35, __r2l34); });
        BtlChar_SetHeldFlag(chr, slot + 0x11A);
        BtlChar_ClearFlag(chr, 0xBE);
        chr->stunTimer = 0;
        g->hp = g->hpMax;
        BtlMember_GetGauge(chr, partner)->hp = BtlMember_GetGauge(chr, partner)->hpMax;
        return 1;
    }
    return 0;
}



s32 BtlCtrl_ChangeMember(s32 player, s32 member) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_Get(player);

    if (chr == 0) {
        return 0;
    }
    if (member == BtlMember_GetActiveIndex(chr)) {
        return 0;
    }
    if (!BtlChar_IsDead(chr)) {
        if (!BtlAct_CanSwitch(chr, 0, 0)) {
            return 0;
        }
    }
    if (!BtlMember_SetSwitchTarget(chr, member)) {
        return 0;
    }
    if (!BtlChar_IsDead(chr)) {
        chr->switchGauge = 100000;
        BtlChar_SetHeldFlag(chr, 0x11D);
        BtlChar_ClearFlag(chr, 0xBE);
        chr->stunTimer = 0;
    } else {
        BtlChar_SetHeldFlag(chr, 0x10E);
    }
    return 1;
}


s32 BtlCtrl_ForceFlag11x(s32 player, s32 kind) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_Get(player);
    s32 flag;

    if (chr != 0) {
        switch (kind) {
        case 0:
            flag = 0x110;
            break;
        case 1:
            flag = 0x111;
            break;
        default:
            flag = 0x110;
            break;
        }
        BtlChar_SetHeldFlag(chr, flag);
        BtlChar_ClearFlag(chr, 0xBE);
        chr->stunTimer = 0;
        return 1;
    }
    return 0;
}




s32 BtlCtrl_UseTechnique(s32 player, s32 kind) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_Get(player);
    BtlCapiBGauge * __ptr32 __uptr g;

    if (chr == 0) {
        return 0;
    }
    g = BtlMember_GetActiveGauge(chr);
    switch (kind) {
    case 0:
    case 1:
        g->blast = ({ __auto_type __r2l37 = (g->blastMax); __auto_type __r2l38 = (g->blast); __auto_type __r2l39 = (BtlSkill_GetBlastCost(chr, kind)); BtlUtil_Clamp(__r2l39, __r2l38, __r2l37); });
        if (BtlSkill_GetFlags(chr, kind) & 1) {
            BtlChar_SetHeldFlag(chr, 5);
        }
        break;
    case 2:
    case 3:
    case 4:
        g->ki = ({ __auto_type __r2l40 = (g->kiMax); __auto_type __r2l41 = (g->ki); __auto_type __r2l42 = (BtlSuper_GetKiCost(chr, kind)); BtlUtil_Clamp(__r2l42, __r2l41, __r2l40); });
        if (kind == 4) {
            BtlChar_SetHeldFlag(chr, 6);
            g->maxPower = 30000;
            g->ki = g->kiMax;
        }
        BtlChar_SetHeldFlag(chr, 0x11F);
        BtlChar_SetHeldFlag(chr, 5);
        break;
    default:
        return 0;
    }
    BtlChar_SetHeldFlag(chr, kind + 0x120);
    BtlChar_SetHeldFlag(chr, 0x11E);
    BtlChar_ClearFlag(chr, 0xBE);
    chr->stunTimer = 0;
    chr->unkE40 = 0;
    return 1;
}


s32 BtlCtrl_ForceReaction(s32 player, u32 kind) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_Get(player);

    if (chr == 0) {
        return 0;
    }
    if (kind >= 4) {
        return 0;
    }
    BtlChar_SetHeldFlag(chr, kind + 0x112);
    BtlChar_ClearFlag(chr, 0xBE);
    chr->stunTimer = 0;
    return 1;
}



s32 BtlCtrl_IsInterruptible(s32 player) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_Get(player);
    s32 action;

    if (chr != 0) {
        action = BtlAct_GetCurrent(chr);
        switch (action) {
        case 0xB7:
        case 0xB8:
        case 0xB9:
        case 0xBA:
        case 0xBB:
        case 0xBC:
        case 0xBE:
        case 0xBF:
        case 0xFA:
        case 0xFB:
        case 0xFC:
        case 0x104:
        case 0x105:
        case 0x130:
        case 0x131:
        case 0x132:
            return 0;
        }
        if ((u32)(action - 0xFD) < 6) {
            return 0;
        }
        if ((u32)(action - 0x106) < 0x36) {
            return 0;
        }
        if ((u32)(action - 0xEC) < 0xE) {
            return 0;
        }
        return 1;
    }
    return 0;
}



s32 BtlCtrl_CanAct(s32 player) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_Get(player);
    s32 action;

    if (chr == 0) {
        return 0;
    }
    if (BtlChar_IsFrozen(chr)) {
        return 0;
    }
    if (chr->stunTimer > 0) {
        return 0;
    }
    if (chr->reactId >= 3) {
        return 0;
    }
    if (BtlChar_TestFlag(chr, 0xAF)) {
        return 0;
    }
    if (BtlChar_TestFlag(chr, 0xB9)) {
        return 0;
    }
    action = BtlAct_GetCurrent(chr);
    switch (action) {
    case 0xB:
    case 0xD:
    case 0xE:
    case 0x36:
        return 1;
    default:
        if (BtlChar_IsDead(chr)) {
            switch (action) {
            case 0xD8:
            case 0xEB:
                return 1;
            }
        }
        break;
    }
    return 0;
}


s32 BtlChange_IsPendingType0(s32 player) {
    BtlCapiBChangeQueue * __ptr32 __uptr q;

    if (gBtlChars == 0) {
        return 0;
    }
    q = &gBtlChars->change;
    if (q->cur == 0) {
        return 0;
    }
    if (q->cur->type != 0) {
        return 0;
    }
    if (q->cur->player != player) {
        return 0;
    }
    return q->state == 1;
}


s32 BtlChange_IsPendingType1(s32 player) {
    BtlCapiBChangeQueue * __ptr32 __uptr q;
    s32 type;

    if (gBtlChars == 0) {
        return 0;
    }
    q = &gBtlChars->change;
    if (q->cur == 0) {
        return 0;
    }
    type = q->cur->type;
    if (type != 1) {
        return 0;
    }
    if (q->cur->player != player) {
        return 0;
    }
    return q->state == type;
}


void BtlChange_GetArgs(s32 *a, s32 *b, s32 *c, s32 *d, s32 *e, s32 *f, s32 *g) {
    BtlCapiBChangeQueue * __ptr32 __uptr q = &gBtlChars->change;

    if (q->cur == 0) {
        return;
    }
    if (a != 0) {
        *a = q->cur->arg[0];
    }
    if (b != 0) {
        *b = q->cur->arg[1];
    }
    if (c != 0) {
        *c = q->cur->arg[2];
    }
    if (d != 0) {
        *d = q->cur->arg[3];
    }
    if (e != 0) {
        *e = q->cur->arg[4];
    }
    if (f != 0) {
        *f = q->cur->arg[5];
    }
    if (g != 0) {
        *g = q->cur->arg[6];
    }
}


void BtlChange_NotifyTaken(void) {
    BtlChange_SetTaken();
}


void BtlChange_NotifyLoaded(void) {
    BtlChange_SetLoaded();
}


s32 BtlChange_IsReady(void) {
    BtlCapiBChangeQueue * __ptr32 __uptr q = &gBtlChars->change;

    if (q->cur == 0) {
        return 0;
    }
    if (Battle_GetWork()->flags & 0x100) {
        return 0;
    }
    return q->state == 4;
}


void BtlCtrl_AttachPartner(s32 player, s32 slot, s32 objId) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_Get(player);

    if (chr != 0) {
        BtlPartner_Attach(chr, slot, objId);
    }
}




s32 BtlCharApi_GetButtonIcon(BtlCapiBChr *chr, u32 bit) {
    u32 * __ptr32 __uptr mask;

    switch (bit) {
    case 4:
        return 0x10;
    case 5:
        return 0x11;
    case 6:
        return 0x12;
    case 7:
        return 0x13;
    }
    mask = chr->keyMask;
    mask += bit;
    switch (*mask) {
    case 0x1000:
        return 0;
    case 0x2000:
        return 2;
    case 0x4000:
        return 3;
    case 0x8000:
        return 1;
    }
    return -1;
}


s32 BtlSide_GetHp(s32 side) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindBySide(side);

    if (chr != 0) {
        return BtlMember_GetActiveGauge(chr)->hp;
    }
    return 0;
}


s32 BtlSide_GetKi(s32 side) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindBySide(side);

    if (chr != 0) {
        return BtlMember_GetActiveGauge(chr)->ki;
    }
    return 0;
}


s32 BtlSide_GetBlast(s32 side) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindBySide(side);

    if (chr != 0) {
        return BtlMember_GetActiveGauge(chr)->blast;
    }
    return 0;
}


s32 BtlSide_GetBlastMax(s32 side) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindBySide(side);

    if (chr != 0) {
        return BtlMember_GetActiveGauge(chr)->blastMax;
    }
    return 0;
}


s32 BtlSide_GetMaxPower(s32 side) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindBySide(side);

    if (chr != 0) {
        return BtlMember_GetActiveGauge(chr)->maxPower;
    }
    return 0;
}


s32 BtlSide_GetSwitchGauge(s32 side) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindBySide(side);

    if (chr != 0) {
        return chr->switchGauge;
    }
    return 0;
}


s32 BtlSide_GetActiveMember(s32 side) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindBySide(side);

    if (chr == 0) {
        return -1;
    }
    return BtlMember_GetActiveIndex(chr);
}


s32 BtlSide_GetSwitchTarget(s32 side) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindBySide(side);

    if (chr == 0) {
        return -1;
    }
    if (BtlMember_CountAlive(chr) < 2) {
        return -1;
    }
    return BtlMember_GetSwitchTarget(chr);
}


s32 BtlSide_CountAlive(s32 side) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindBySide(side);

    if (chr == 0) {
        return -1;
    }
    return BtlMember_CountAlive(chr);
}


s32 BtlSide_GetSwitchTargetHp(s32 side) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindBySide(side);

    if (chr != 0) {
        if (BtlMember_CountAlive(chr) < 2) {
            return 0;
        }
        return ({ __auto_type __r2l43 = (BtlMember_GetSwitchTarget(chr)); __auto_type __r2l44 = (chr); BtlMember_GetGauge(__r2l44, __r2l43); })->hp;
    }
    return 0;
}


s32 BtlSide_GetSwitchTargetHpMax(s32 side) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindBySide(side);

    if (chr != 0) {
        if (BtlMember_CountAlive(chr) < 2) {
            return 0;
        }
        return ({ __auto_type __r2l45 = (BtlMember_GetSwitchTarget(chr)); __auto_type __r2l46 = (chr); BtlMember_GetGauge(__r2l46, __r2l45); })->hpMax;
    }
    return 0;
}


s32 BtlSide_GetParamUnk2C(s32 side) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindBySide(side);

    if (chr != 0) {
        return BtlParam_GetGaugeB(chr);
    }
    return 0;
}


s32 BtlSide_IsPoweredUp(s32 side) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindBySide(side);

    if (chr != 0) {
        return BtlChar_TestFlag(chr, 6);
    }
    return 0;
}


s32 BtlSide_TestFlagBE(s32 side) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindBySide(side);

    if (chr != 0) {
        return BtlChar_TestFlag(chr, 0xBE);
    }
    return 0;
}


s32 BtlCtrl_IsActiveDead(s32 player) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_Get(player);

    if (chr != 0) {
        return BtlChar_IsDead(chr);
    }
    return 0;
}


s32 BtlCtrl_IsTeamDead(s32 player) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_Get(player);
    s32 dead = 1;
    s32 i;

    if (chr != 0) {
        for (i = 0; i < chr->memberCount; i++) {
            if (BtlMember_GetGauge(chr, i)->hp > 0) {
                dead = 0;
                break;
            }
        }
        return dead;
    }
    return 0;
}




void Port_TestHealth(void) {
    extern int Port_TestHp(int i);
    s32 i;

    for (i = 0; i < BtlChar_GetCount(); i++) {
        BtlCapiBChr * __ptr32 __uptr chr = BtlChar_Get(i);
        if (Port_TestHp(i) > 0 && chr != 0) {
            BtlMember_GetActiveGauge(chr)->hp = Port_TestHp(i);
        }
    }
}



s32 BtlCtrl_TestFlag7(s32 player) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_Get(player);

    if (chr != 0) {
        return BtlChar_TestFlag(chr, 7);
    }
    return 0;
}


s32 BtlSide_GetComboHits(s32 side) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindBySide(side);

    if (chr != 0) {
        return BtlChar_Get(BtlOpp_GetPlayer(chr))->comboHits;
    }
    return 0;
}


s32 BtlSide_GetComboDamage(s32 side) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindBySide(side);
    BtlCapiBChr * __ptr32 __uptr opp;

    if (chr != 0) {
        opp = BtlChar_Get(BtlOpp_GetPlayer(chr));
        if (BtlChar_TestFlag(opp, 0xED)) {
            return -1;
        }
        return opp->comboDamage;
    }
    return 0;
}


s32 BtlSide_IsComboShown(s32 side) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindBySide(side);

    if (chr != 0) {
        return BtlChar_Get(BtlOpp_GetPlayer(chr))->comboTimer > 0;
    }
    return 0;
}


s32 BtlSide_IsComboHitNew(s32 side) {
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_FindBySide(side);
    BtlCapiBChr * __ptr32 __uptr opp;

    if (chr != 0) {
        opp = BtlChar_Get(BtlOpp_GetPlayer(chr));
        if (BtlChar_IsFrozen(opp)) {
            return 0;
        }
        if (Battle_GetWork()->flags & 0x2000) {
            return 0;
        }
        return opp->comboNewHit;
    }
    return 0;
}




s32 Port_StoryUseTechnique(s32 player,s32 slot){
    BtlCapiBChr* __ptr32 __uptr c=BtlChar_Get(player);s32 f,action;
    extern int Port_StoryActive(void);extern s32 BtlAct_GetTechniqueAction(void*,s32);
    extern void BtlAct_Request(void*,s32);
    if(!Port_StoryActive()||!c||slot<2||slot>4)return 0;
    if(!BtlCtrl_UseTechnique(player,slot))return 0;
    BtlChar_ClearFlag(c,0xFA);BtlChar_ClearFlag(c,0xFB);
    for(f=0x120;f<=0x124;f++)BtlChar_ClearFlag(c,f);


    BtlChar_ClearFlag(c,0x11E);
    action=BtlAct_GetTechniqueAction(c,slot);
    {extern int Port_StoryUltimatePrelude(int);extern void BtlAct_SetQueue(void*,u32,s32);
     if(slot==4&&Port_StoryUltimatePrelude(player)){


      BtlAct_SetQueue(c,0,0x105);BtlAct_SetQueue(c,1,action);BtlAct_Request(c,0x105);
     }else BtlAct_Request(c,action);}

    {extern void Port_Dbg3(const char*,int,int,int,int);Port_Dbg3("story direct technique",player,slot,action,0);}
    return 1;
}




void Port_StoryReleaseActor(s32 player){
 BtlCapiBChr* __ptr32 __uptr c=BtlChar_Get(player);s32 f;extern int Port_StoryActive(void),Port_TargetHuman(s32);
 if(!Port_StoryActive()||!c||BtlChar_IsDead(c))return;
 BtlCtrl_StopMotion(player);BtlChar_ClearFlag(c,0x11E);


 if(!Port_TargetHuman(player)){extern void BtlAiMgr_ResetSide(s32);BtlAiMgr_ResetSide(player);}
 if(BtlAct_GetCurrent(c)==4){


  {extern void BtlAct_Request(void*,s32);BtlAct_Request(c,0xB);}
  for(f=0x42;f<=0x46;f++)BtlChar_ClearFlag(c,f);
  BtlChar_ClearFlag(c,0x128);BtlChar_ClearFlag(c,0x30);
  BtlChar_ClearFlag(c,0xFE);BtlChar_ClearFlag(c,0xFF);BtlChar_ClearFlag(c,0x101);BtlChar_ClearFlag(c,0x102);
 }
}




static void st_cpu_idle_report(int actor,int enemy,BtlCapiBChr*c){
 static int ticks[16],reports[16];int a=BtlAct_GetCurrent(c);extern int Port_AssistHolding(int),Port_SequencePartner(int);
 if(reports[actor]>=12||!((a==4)||(a==7)||(a==11)||(a==12)||(a==15)||(a==67))){ticks[actor]=0;return;}
 if(++ticks[actor]<90)return;ticks[actor]=0;reports[actor]++;
 {extern void Port_StoryAiAudit(int,int,int);Port_StoryAiAudit(actor,-1,-1);}
 ({ __auto_type __r2l47 = (BtlChar_TestFlag(c,0xFA)); __auto_type __r2l48 = (BtlChar_TestFlag(c,0xB1)); __auto_type __r2l49 = (BtlChar_TestFlag(c,0x11F)); __auto_type __r2l50 = (BtlChar_TestFlag(c,0x11E)); __auto_type __r2l51 = (Port_AssistHolding(actor)); __auto_type __r2l52 = (Port_SequencePartner(actor)); __auto_type __r2l53 = (BtlChar_IsFrozen(c)); __auto_type __r2l54 = (*(int* __ptr32 __uptr )((u8* __ptr32 __uptr )c+0x1278)); __auto_type __r2l55 = (*(int* __ptr32 __uptr )((u8* __ptr32 __uptr )c+0x94c)); __auto_type __r2l56 = (a); __auto_type __r2l57 = (enemy); __auto_type __r2l58 = (actor); __auto_type __r2l59 = ("bt3: story CPU neutral actor%d target%d action%d request%d inject%d frozen%d pair%d assist%d flags11E%d/11F%d/B1%d/FA%d\n"); __auto_type __r2l60 = ((__acrt_iob_func(2))); fprintf(__r2l60, __r2l59, __r2l58, __r2l57, __r2l56, __r2l55, __r2l54, __r2l53, __r2l52, __r2l51, __r2l50, __r2l49, __r2l48, __r2l47); });
}



void Port_StoryResumeCombatActor(s32 player,s32 enemy){
 static s32 wait[16];static Vec4 last[16];
 BtlCapiBChr* __ptr32 __uptr c;Vec4 p;s32 action;extern int Port_TargetHuman(s32),Port_SequencePartner(s32);
 extern s32 BtlChar_IsFrozen(BtlCapiBChr*);extern void BtlAiMgr_ResetSide(s32);
 if((u32)player>=16)return;c=BtlChar_Get(player);
 if(c&&!BtlChar_IsDead(c)&&!Port_TargetHuman(player))st_cpu_idle_report(player,enemy,c);
 if(!c||BtlChar_IsDead(c)||Port_TargetHuman(player)||enemy<0||Port_SequencePartner(player)>=0){wait[player]=0;return;}


 if(BtlChar_IsFrozen(c))return;
 action=BtlAct_GetCurrent(c);BtlCharApi_GetPos(c->objId,&p);
 if(action==4){Port_StoryReleaseActor(player);wait[player]=0;last[player]=p;return;}
 if((action!=0xB&&action!=0xC&&action!=0xF)||Vec3_Length(&(Vec4){p.x-last[player].x,p.y-last[player].y,p.z-last[player].z,0})>0xccccccp-28f){wait[player]=0;last[player]=p;return;}
 last[player]=p;
 if(++wait[player]>=90){wait[player]=0;BtlAiMgr_ResetSide(player);
  {extern void Port_Dbg3(const char*,int,int,int,int);Port_Dbg3("story stationary CPU plan resumed",player,enemy,action,0);}}
}




extern f32 BtlCharApi_GetGroundY(s32 obj);
extern void BtlCharApi_GetRot(s32 obj, Vec4 *rot);
extern s32 Port_FighterObjId(s32 i);
void Port_StoryActorProbe(s32 player, s32 frame){
 BtlCapiBChr* __ptr32 __uptr c=BtlChar_Get(player);s32 o=Port_FighterObjId(player);Vec4 p,r;extern void Port_Dbg3(const char*,int,int,int,int);
 if(!c||o<0)return;BtlCharApi_GetPos(o,&p);BtlCharApi_GetRot(o,&r);
 Port_Dbg3("story actor pos",player|frame<<8,(int)(p.x*0xa00000p-20f),(int)(p.y*0xa00000p-20f),(int)(p.z*0xa00000p-20f));
 ({ __auto_type __r2l61 = (BtlAct_GetCurrent(c)|c->pad<<16); __auto_type __r2l62 = ((int)(r.y*0xfa0000p-14f)); __auto_type __r2l63 = ((int)((p.y-BtlCharApi_GetGroundY(o))*0xa00000p-20f)); __auto_type __r2l64 = (player|frame<<8); __auto_type __r2l65 = ("story actor state"); Port_Dbg3(__r2l65, __r2l64, __r2l63, __r2l62, __r2l61); });
}
void Port_StoryBeamProbe(s32 a, s32 b, s32 frame){
 BtlCapiBChr* __ptr32 __uptr x=BtlChar_Get(a),* __ptr32 __uptr y=BtlChar_Get(b);extern void Port_Dbg3(const char*,int,int,int,int);
 if(!x||!y)return;
 ({ __auto_type __r2l66 = (BtlAct_IsTechniqueId(BtlAct_GetCurrent(x))|BtlAct_IsTechniqueId(BtlAct_GetCurrent(y))<<1); __auto_type __r2l67 = (BtlAct_GetCurrent(y)|BtlAct_GetCurrentClass(y)<<12|BtlChar_TestFlag(y,0xAA)<<16); __auto_type __r2l68 = (BtlAct_GetCurrent(x)|BtlAct_GetCurrentClass(x)<<12|BtlChar_TestFlag(x,0xAA)<<16); __auto_type __r2l69 = (frame); __auto_type __r2l70 = ("story beam pair"); Port_Dbg3(__r2l70, __r2l69, __r2l68, __r2l67, __r2l66); });
}


# 1 "include/sys/pad.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/pad.h" 2
# 84 "include/sys/pad.h"
typedef struct Pad2SocketParam {
               u32 option;
               s32 port;
               s32 slot;
               s32 number;
               u8 name[16];
} Pad2SocketParam;


typedef struct Pad {
                u8 work[0x100];
                s32 socket;
                s32 state;
                s32 phase;
                u8 profile[4];
                s32 profileSize;
                u8 data[18];
                s32 dataSize;
                u16 vibData;
                u8 vibProfile[2];
                f32 left[2];
                f32 right[2];
                s32 unk140;
                s32 unk144;
                u32 held;
                u32 prev;
                u32 pressed;
                u32 repeat;
                s32 repeatTimer;
                u32 repeatLast;
                f32 vibPower;
                s32 vibSmall;
                u8 unk168[0x18];
                s32 status;
                s32 lastStatus;
                u32 gameHeld;
                u32 gamePressed;
                u32 gameRepeat;
                s32 gameRepeatTimer;
                u32 gameRepeatLast;
                s32 repeatDelay;
                s32 repeatInterval;
                f32 gameLeft[2];
                f32 gameRight[2];
                u8 unk1B4[0xC];
} __attribute__((aligned(16))) Pad;

extern Pad gPad[2];




extern Pad gPortPad[2];
Pad *Port_Pad(s32 pad);


void Pad_Init(void);
void Pad_Stub0(void);
void Pad_Stub1(void);
void Pad_Stub2(void);
void Pad_Stub3(void);
void Pad_Update(void);
s32 Pad_IsHeld(s32 pad, u32 mask);
s32 Pad_IsPressed(s32 pad, u32 mask);
s32 Pad_IsRepeat(s32 pad, u32 mask);
void Pad_GetSticks(s32 pad, f32 *left, f32 *right);
void Pad_AddVibration(s32 pad, s32 small, f32 power);
s32 Pad_GetVibProfile(s32 pad);
void Pad_SendActuator(s32 pad);
void Pad_Reset(s32 pad);
s32 Pad_IsDigitalOnly(s32 pad);
s32 Pad_TestMask(s32 pad, u32 bits, u32 mask);
f32 Pad_StickToFloat(u8 raw, s32 deadzone);
# 2390 "/src/src/battle/btl_capi_b.c" 2
void Port_StoryControlProbe(s32 player){BtlCapiBChr* __ptr32 __uptr c=BtlChar_Get(player);Pad* __ptr32 __uptr p;int f;
 extern Pad*BtlChar_GetPad(BtlCapiBChr*);extern s32 BtlInput_IsHeld(BtlCapiBChr*,u32);extern void Port_Dbg3(const char*,int,int,int,int);
 if(!c)return;p=BtlChar_GetPad(c);f=BtlChar_TestFlag(c,0x11E)|BtlChar_TestFlag(c,0x11F)<<1|BtlChar_TestFlag(c,0xB1)<<2|BtlChar_TestFlag(c,0xFA)<<3;
 Port_Dbg3("story hero control",player,c->pad,*(int* __ptr32 __uptr )((u8* __ptr32 __uptr )c+0x1278),f);
 ({ __auto_type __r2l71 = (BtlAct_GetCurrent(c)); __auto_type __r2l72 = (BtlInput_IsHeld(c,0xffffffffu)); __auto_type __r2l73 = (p?p->held:0); __auto_type __r2l74 = (player); __auto_type __r2l75 = ("story hero pad"); Port_Dbg3(__r2l75, __r2l74, __r2l73, __r2l72, __r2l71); });
}





int Port_StoryClipReady(int player,int anim){

 static int on=-1;extern char*getenv(const char*);(void)player;(void)anim;if(on<0)on=getenv("BT3_STORY_LIBRARY")!=0;return on;}
void Port_StoryHoldPose(s32 player,s32 motion){BtlCapiBChr* __ptr32 __uptr c=BtlChar_Get(player);extern int Port_StoryActive(void);
 if(c&&Port_StoryActive()){


    if(BtlAct_GetCurrent(c)!=4||BtlAnim_GetId(c)!=motion)BtlCtrl_PlayMotion(player,motion,0,0xccccccp-27f);
    else{BtlChar_ClearFlag(c,0xFB);BtlChar_ClearFlag(c,0xFA);c->motionLoop=0;}
   }
}



void Port_StoryCaptureActorPose(int actor,void*bottom){
 BtlCapiBChr* __ptr32 __uptr c=BtlChar_Get(actor);extern void Port_StoryCaptureBodyPose(void*,void*);
 if(c)({ __auto_type __r2l76 = (bottom); __auto_type __r2l77 = (BtlChar_GetObj(c)); Port_StoryCaptureBodyPose(__r2l77, __r2l76); });
}





void Port_StoryCaptureCinematicPose(int actor,void*bottom){
 BtlCapiBChr* __ptr32 __uptr c=BtlChar_Get(actor);extern void BtlAnim_JumpToEnd(void*),BtlObjAnim_SamplePose(void*);
 extern void BtlChar_PoseToObj(void*,int),BtlObjPose_CalcMatrices(void*);
 extern void Port_StoryCaptureBodyPose(void*,void*);
 if(c){void* __ptr32 __uptr o=BtlChar_GetObj(c);BtlAnim_JumpToEnd(c);BtlObjAnim_SamplePose(o);BtlChar_PoseToObj(c,1);BtlObjPose_CalcMatrices(o);Port_StoryCaptureBodyPose(o,bottom);}
}


int Port_StoryCaptureStillPose(int actor,int settle){
 BtlCapiBChr* __ptr32 __uptr c=BtlChar_Get(actor);int anim;extern float BtlAnim_GetFrame(BtlCapiBChr*);
 extern void BtlAnim_JumpToEnd(void*),BtlObjAnim_SamplePose(void*);
 extern void BtlChar_PoseToObj(void*,int),BtlObjPose_CalcMatrices(void*),Port_StoryCaptureStillBodyPose(void*,int);
 if(!c)return 0;anim=BtlAnim_GetId(c);
 if(settle&&anim!=0xD6){BtlCtrl_PlayMotion(actor,0xD6,0,0x0p0f);return 0;}
 if(!settle&&((anim!=0xD5&&anim!=0xD6)||BtlAnim_GetFrame(c)<0xc00000p-20f))return 0;
 {void* __ptr32 __uptr o=BtlChar_GetObj(c);if(settle)BtlAnim_JumpToEnd(c);BtlObjAnim_SamplePose(o);BtlChar_PoseToObj(c,1);BtlObjPose_CalcMatrices(o);Port_StoryCaptureStillBodyPose(o,actor);}
 return 1;
}




void Port_StoryFaceFrame(int actor,int mode){
 static unsigned owned,eyeOwned;BtlCapiBChr* __ptr32 __uptr c;void* __ptr32 __uptr o;
 extern void BtlObj_SetEyeFrame(void*,unsigned);
 extern void BtlObj_SetSubState(void*,s32,s32);extern s32 BtlObj_GetMouthMode(void*);
 if(actor<0||actor>=16||(c=BtlChar_Get(actor))==0)return;
 o=BtlChar_GetObj(c);
 {extern int Port_StoryVisualObjectId(int,int),Port_FighterObjId(int);extern void*BtlObj_Get(int);int id=Port_FighterObjId(actor),visual=Port_StoryVisualObjectId(actor,id);if(visual!=id){void* __ptr32 __uptr v=BtlObj_Get(visual);if(v)o=v;}}


 if(mode==21||mode==22||mode==23||mode==24||mode==27||mode==28||mode==29){BtlObj_SetEyeFrame(o,2);eyeOwned|=1u<<actor;mode=mode==27?3:mode==28?10:mode==29?9:8;}
 else if(eyeOwned&(1u<<actor)){BtlObj_SetEyeFrame(o,9);eyeOwned&=~(1u<<actor);}
 if(mode==31){BtlObj_SetEyeFrame(o,3);eyeOwned|=1u<<actor;mode=7;} if(mode==25){BtlObj_SetEyeFrame(o,0);eyeOwned|=1u<<actor;mode=6;}
 if(mode==26){BtlObj_SetEyeFrame(o,3);eyeOwned|=1u<<actor;mode=6;}
 if(mode==30){BtlObj_SetEyeFrame(o,3);eyeOwned|=1u<<actor;mode=3;}
 if(mode==20)mode=10;
 if(mode<0){if(owned&(1u<<actor)){BtlObj_SetSubState(o,0,0);owned&=~(1u<<actor);}return;}
 if(mode!=0&&mode!=3&&(mode<5||mode>12))return;

 if(BtlObj_GetMouthMode(o)!=mode){
  int old=BtlObj_GetMouthMode(o);

  if(old>=9&&old<=12)BtlObj_SetSubState(o,0,0);
  BtlObj_SetSubState(o,mode,0);
 }
 owned|=1u<<actor;
}



int Port_StoryNativeMovieActive(int actor){
 BtlCapiBChr* __ptr32 __uptr c=BtlChar_Get(actor);int a;if(!c)return 0;a=BtlAct_GetCurrent(c);
 return BtlChar_TestFlag(c,0x72)||BtlChar_TestFlag(c,0x73)||(a>=0x12A&&a<=0x12F);
}



void Port_StoryAcceptNativeVictim(int actor,int slot){
 BtlCapiBChr* __ptr32 __uptr c=BtlChar_Get(actor);extern void BtlAct_Request(void*,s32);
 if(!c||slot<2||slot>4)return;


 BtlChar_ClearFlag(c,0xFA);BtlChar_ClearFlag(c,0xFB);
 BtlAct_Request(c,0x137+slot);
}





void Port_StoryCommitGroundedBody(int actor){
 BtlCapiBChr* __ptr32 __uptr c=BtlChar_Get(actor);
 extern void BtlChar_PoseToObj(void*,int),BtlObjPose_CalcMatrices(void*);
 if(c&&BtlChar_IsFrozen(c)){BtlChar_PoseToObj(c,0);BtlObjPose_CalcMatrices(BtlChar_GetObj(c));}
}



int Port_StorySampleMotionQ8(int actor,int motion,int frameQ8){
 BtlCapiBChr* __ptr32 __uptr c;extern int Port_StorySampleObjectFrameQ8(void*,int);
 extern void BtlChar_PoseToObj(void*,int);if(actor<0||actor>=16)return 0;
 c=BtlChar_Get(actor);if(!c)return 0;
 {extern void BtlAnim_Play(BtlCapiBChr*,int,float);
  if(BtlAct_GetCurrent(c)!=4)BtlCtrl_PlayMotion(actor,motion,0,0x0p0f);
  if(BtlAnim_GetId(c)!=motion)BtlAnim_Play(c,motion,0x0p0f);
  if(BtlAct_GetCurrent(c)==4)BtlChar_ClearFlag(c,0xFA);
 }
 BtlChar_ClearFlag(c,0xFB);c->motionLoop=0;
 BtlChar_PoseToObj(c,0);return ({ __auto_type __r2l78 = (frameQ8); __auto_type __r2l79 = (BtlChar_GetObj(c)); Port_StorySampleObjectFrameQ8(__r2l79, __r2l78); });
}
int Port_StorySampleMotion(int actor,int motion,int frame){return Port_StorySampleMotionQ8(actor,motion,frame*256);}




void Port_StoryCarryArm(int actor,int capture){BtlCapiBChr* __ptr32 __uptr c;if(actor<0||actor>=16)return;c=BtlChar_Get(actor);if(c){
 extern void Port_StoryCaptureCarryArm(void*),Port_StoryApplyCarryArm(void*);
 if(capture)Port_StoryCaptureCarryArm(BtlChar_GetObj(c));else Port_StoryApplyCarryArm(BtlChar_GetObj(c));}}



int Port_StoryLoopMotion(int actor,int motion,int tick){BtlCapiBChr* __ptr32 __uptr c;float len;extern float BtlAnim_GetLength(BtlCapiBChr*);
 if(actor<0||actor>=16||tick<0||!Port_StorySampleMotion(actor,motion,0))return 0;c=BtlChar_Get(actor);len=BtlAnim_GetLength(c);
 if(!(len>=0x800000p-23f&&len<0x9c4000p-10f))return 0;return Port_StorySampleMotion(actor,motion,tick%(int)len);}
void Port_StoryImpactSound(int actor,int sound){BtlCapiBChr* __ptr32 __uptr c;extern void BtlCharSnd_PlayCommonFar(BtlCapiBChr*,int);
 if(actor<0||actor>=16)return;c=BtlChar_Get(actor);if(c)BtlCharSnd_PlayCommonFar(c,sound);}




int Port_StoryObjectJawQ12(void*raw){
 int a,n;extern int Port_StoryJawQ12(int),Port_StoryActive(void),Port_StoryChapter(void),BtlChar_GetCount(void);
 if(!raw||!Port_StoryActive())return 0;
 n=BtlChar_GetCount();if(n>16)n=16;
 for(a=0;a<n;a++){BtlCapiBChr* __ptr32 __uptr c=BtlChar_Get(a);if(c&&BtlChar_GetObj(c)==raw)return Port_StoryJawQ12(a);}
 return 0;
}



int Port_StorySbcContact(int actor,int frame){
 BtlCapiBChr* __ptr32 __uptr c=BtlChar_Get(actor);extern float BtlAnim_GetFrame(BtlCapiBChr*);
 return c&&BtlAnim_GetId(c)==358&&BtlAnim_GetFrame(c)>=(float)frame;
}






void Port_StoryResetSceneOffset(int actor){
 BtlCapiBChr* __ptr32 __uptr c=BtlChar_Get(actor);if(c){Vec4* __ptr32 __uptr offset=(Vec4* __ptr32 __uptr )c->pose.unk20;
 offset->x=offset->y=offset->z=offset->w=0;}
}

void Port_TeamShotPlace(int actor, Vec4 *pos, Vec4 *rot) {
    extern s32 BtlStage_FindZoneNear(s32, Vec4 *);
    extern void BtlChar_Place(void *, Vec4 *, Vec4 *, s32);
    extern void BtlChar_ClearSnapshots(BtlCapiBChr *);
    BtlCapiBChr * __ptr32 __uptr chr = BtlChar_Get(actor);
    if (chr != 0) {
        Vec4 * __ptr32 __uptr offset = (Vec4 * __ptr32 __uptr )chr->pose.unk20;
        offset->x = offset->y = offset->z = offset->w = 0x0p0f;
        ({ __auto_type __r2l80 = (BtlStage_FindZoneNear(-1, pos)); __auto_type __r2l81 = (rot); __auto_type __r2l82 = (pos); __auto_type __r2l83 = (chr); BtlChar_Place(__r2l83, __r2l82, __r2l81, __r2l80); });
        BtlChar_ClearSnapshots(chr);
    }
}
void Port_StoryCommitSampledRoot(int actor){
 BtlCapiBChr* __ptr32 __uptr c=BtlChar_Get(actor);extern void BtlChar_PoseToObj(void*,int),BtlObjPose_CalcMatrices(void*);
 if(c){BtlChar_PoseToObj(c,0);BtlObjPose_CalcMatrices(BtlChar_GetObj(c));}
}






int Port_StorySampleOwnMotionQ8(int actor,int motion,int frameQ8){
 BtlCapiBChr* __ptr32 __uptr c=BtlChar_Get(actor);int changed;void* __ptr32 __uptr o;
 extern void BtlObjAnim_Play(void*,int,int,int);
 extern int Port_StorySampleObjectFrameQ8(void*,int);
 if(!c)return 0;changed=BtlAnim_GetId(c)!=motion;
 Port_StorySampleMotionQ8(actor,motion,frameQ8);o=BtlChar_GetObj(c);
 if(changed)BtlObjAnim_Play(o,0,motion,1);
 return Port_StorySampleObjectFrameQ8(o,frameQ8);
}



void Port_StoryHurtVoice(int actor){
    struct StoryVoiceEntry {s16 first,count;f32 interval;};
    extern struct StoryVoiceEntry *BtlChar_GetVoiceEntry(int);
    extern int Port_StoryVoiceHurt(int);
    struct StoryVoiceEntry * __ptr32 __uptr ent=BtlChar_GetVoiceEntry(1);
    if(BtlChar_Get(actor) && ent && ent->count>0)Port_StoryVoiceHurt(ent->first);
}



int Port_StoryDiscPalette(int actor){extern int BtlKiBlast_GetUnk3(void*);BtlCapiBChr* __ptr32 __uptr c=BtlChar_Get(actor);int kind=c?BtlKiBlast_GetUnk3(c):2;return kind==2?1:kind==4?2:kind==6?3:0;}

long long ComboDisplay64(int side,int legacy){
    if(legacy!=2147483647)return legacy;
    BtlCapiBChr *chr=BtlChar_FindBySide(side);
    if(!chr)return legacy;
    BtlCapiBChr *opp=BtlChar_Get(BtlOpp_GetPlayer(chr));
    extern long long ReadCombo64(int,int);
    return opp&&opp->comboDamage==legacy?ReadCombo64(opp->player,legacy):legacy;
}

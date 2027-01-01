# 1 "/tmp/mega-install13/src/battle/btl_ai_mgr.c"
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
# 1 "/tmp/mega-install13/src/battle/btl_ai_mgr.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/tmp/mega-install13/src/battle/btl_ai_mgr.c" 2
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
# 3 "/tmp/mega-install13/src/battle/btl_ai_mgr.c" 2





extern s32 gPortTarget[];





# 1 "include/battle/btl_ai_mgr.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_ai_mgr.h" 2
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
# 6 "include/battle/btl_ai_mgr.h" 2
# 1 "include/battle/btl_ai.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_ai.h" 2
# 16 "include/battle/btl_ai.h"
typedef struct BtlAiVec {
               f32 x;
               f32 y;
               f32 z;
               f32 w;
} __attribute__((aligned(8))) BtlAiVec;



typedef struct BtlAiMovePoint {
               f32 x;
               f32 y;
               f32 z;
               f32 w;
} BtlAiMovePoint;


typedef struct BtlAiSeqEntry {
               u32 id;

               s8 arg;
               u8 pad05[3];
} BtlAiSeqEntry;


typedef struct BtlAiSeq {
               s32 flags;

               s32 depth;

               s32 phase;
               s32 stepCount;
               s32 step;

               BtlAiSeqEntry stack[8];
               s32 timer;
               s32 unk58;
               s32 unk5C[3];
               s32 ruleSet;
               s32 unk6C[2];
               f32 dirX;
               f32 dirZ;
               s32 unk7C;
               s32 unk80;
               s32 roll;
               s32 threshold;
               s32 unk8C[3];
} BtlAiSeq;







typedef struct BtlAiMovePath {
                BtlAiMovePoint pts[16];
                s32 count;
} BtlAiMovePath;


typedef struct BtlAiMoveWork {
                f32 dist[5];


                u8 unk014[0x0C];
                BtlAiMovePath path;
                u8 unk124[0x0C];
                s32 pathTimer;
                s32 type;
                u8 unk138[0x08];
                BtlAiVec target;
                f32 remain;
                s32 mode;
                s32 dir;
                s32 flags;
                u8 unk160[0x14];
                s32 stuckTimer;
                u8 unk178[0x30];
} BtlAiMoveWork;



typedef struct BtlAiOutput {
               u32 buttons;
               f32 stickX;
               f32 stickY;
               s32 toggle[14];
               s32 toggle44;
               s32 unk48;
               s32 unk4C;
               s32 unk50;
               s32 timer;
} BtlAiOutput;


typedef struct BtlAiStatus {
               u64 flags;
               s32 unk8;
               s32 oppClass;
               s32 oppAction;
               s32 react;
               s32 timer18;
               s32 timer1C;
               s32 timer20;
               s32 unk24;
} BtlAiStatus;


typedef struct BtlAiPlan {
               s32 unk0;
               s32 unk4;
               s32 unk8;
               s32 cond;
               s32 condNo;
               struct {
        s32 roll;
        s32 unk4;
    } rolls[8];
               s32 unk54;
               s8 rate[14];
               u8 unk66[0x3E];
               s32 cooldown;
               u8 ruleNo;
               u8 unkA9;
               u8 unkAA;
               u8 unkAB;
               u8 scratch[0x188];
                u8 unk234[4];
} BtlAiPlan;


typedef struct BtlAiWork {
                s32 objId;
                s32 type;
                s32 level;
                s32 unkC;
                s32 unk10[2];
                u8 * __ptr32 __uptr param;
                s32 unk1C[2];
                s32 flags;
                BtlAiSeq seq;
                BtlAiMoveWork move;
                BtlAiOutput out;
                BtlAiStatus status;
                BtlAiPlan plan;
} BtlAiWork;


typedef struct BtlAiActTable {
                u8 unk0[0x288];
                u16 seqFlags[0x80];
                s8 actClass[1];
} BtlAiActTable;


typedef struct BtlAiData {
               s32 size[0x29];
               BtlAiActTable * __ptr32 __uptr act;
               void * __ptr32 __uptr rules[8];
               u8 * __ptr32 __uptr profile[32];

} BtlAiData;


typedef struct BtlAi {
                BtlAiData * __ptr32 __uptr data;
                f32 dist;
                f32 radiusSum;
                s32 sight;






                BtlAiWork work[16];
                s32 frame;
                s32 flags;
                s32 unkA58[2];
} BtlAi;





typedef s32 (* __ptr32 __uptr BtlAiCondFunc)(BtlAiWork *ai, u8 arg);

typedef void (* __ptr32 __uptr BtlAiStateFunc)(BtlAiWork *ai);

typedef s32 (* __ptr32 __uptr BtlAiStepFunc)(BtlAiWork *ai);

void BtlAi_RunSeq(BtlAiWork *ai);
void BtlAi_SendInput(BtlAiWork *ai);
s32 BtlAi_ScaleByLevel(s32 level, s32 lo, s32 hi);
void BtlAi_NoteOpponent(BtlAiWork *ai, s32 react);
s32 BtlAi_GetPairRate(BtlAiWork *ai, u32 kind, s32 off, s8 *base_lo, s8 *base_hi, s32 byGauge);
s32 BtlAi_GetQuadRate(BtlAiWork *ai, u32 kind, s32 off, s8 *base_lo, s8 *base_hi, s32 byGauge);
# 7 "include/battle/btl_ai_mgr.h" 2
# 17 "include/battle/btl_ai_mgr.h"
typedef struct BtlAiSegment {
               BtlAiVec from;
               BtlAiVec to;
} BtlAiSegment;


typedef struct BtlAiHit {
               s32 hit;
               u8 unk04[0x0C];
               BtlAiVec pos;
               u8 unk20[0x20];
               s32 id;
} BtlAiHit;
# 41 "include/battle/btl_ai_mgr.h"
typedef struct BtlAiMgrChr {
                u8 unk000[0x444];
                f32 yaw;
} BtlAiMgrChr;

void BtlAiMgr_Reset(void);
void BtlAiMgr_ResetSide(s32 side);
void BtlAiMgr_Init(void);
void BtlAiMgr_Term(void);
void BtlAiMgr_BuildRates(BtlAiWork *s);
s32 BtlAiMgr_GetType(s32 side);
void BtlAiMgr_SetType(s32 side, s32 aiType);
s32 BtlAiMgr_GetLevel(s32 side);
void BtlAiMgr_SetLevel(s32 side, s32 cpuLevel);
s32 BtlAiMgr_IsIdleState(void);
void BtlAiMgr_UpdateSight(void);
s32 BtlAiMgr_GetFrame(void);
void BtlAiMgr_Update(void);

s32 BtlAiMove_PickDir(BtlAiWork *s, s32 mode);
void BtlAiMove_CalcTarget(BtlAiWork *s);
s32 BtlAiMove_IsNear(BtlAiWork *s, BtlAiVec *p, s32 flat);
s32 BtlAiMove_BuildPath(BtlAiWork *s);
s32 BtlAiMove_Check(BtlAiWork *s);
void BtlAiMove_Steer(BtlAiWork *s, BtlAiVec *to, s32 kind);
void BtlAiMove_Hold(BtlAiWork *s);
void BtlAiMove_Init(BtlAiWork *s);
void BtlAiMove_Start(BtlAiWork *s);
void BtlAiMove_Run(BtlAiWork *s);
void BtlAiMove_End(BtlAiWork *s);
# 15 "/tmp/mega-install13/src/battle/btl_ai_mgr.c" 2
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
# 16 "/tmp/mega-install13/src/battle/btl_ai_mgr.c" 2
# 1 "include/battle/btl_seq.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_seq.h" 2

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
# 7 "include/battle/btl_seq.h" 2
# 44 "include/battle/btl_seq.h"
enum {
    BTL_SEQ_STAGE_INTRO = 0,
    BTL_SEQ_INTRO_TALK = 1,
    BTL_SEQ_READY = 2,
    BTL_SEQ_FIGHT = 3,
    BTL_SEQ_FINISH = 4,
    BTL_SEQ_WIN_TALK = 5,
    BTL_SEQ_END = 6,
    BTL_SEQ_STATE_COUNT = 7,
    BTL_SEQ_EXIT = 99
};


typedef s32 (* __ptr32 __uptr BtlSeqFunc)(void *ctx);

typedef s32 (* __ptr32 __uptr BtlSeqPollFunc)(void);


typedef struct BtlSeqState {
               BtlSeqFunc enter;
               BtlSeqFunc preUpdate;
               BtlSeqFunc update;
               BtlSeqFunc exit;
               BtlSeqFunc extra;
               BtlSeqPollFunc poll;
} BtlSeqState;


typedef Ramp BtlSeqTimer;


typedef struct BtlSeqWaitCtx {
               BtlSeqPollFunc poll;
               s32 step;
               BtlSeqTimer timer;
} BtlSeqWaitCtx;


typedef struct BtlSeqTalkCtx {
               BtlSeqPollFunc poll;
               s32 step;
               s32 side[2];
               s32 line[2];
               s32 chara[2];
               BtlSeqTimer timer;
               s32 skip;
} BtlSeqTalkCtx;

typedef struct BtlSeq {
                s32 state;
                union {
        BtlSeqPollFunc poll;
        BtlSeqWaitCtx wait;
        BtlSeqTalkCtx talk;
        u8 raw[0x100];
    } ctx;
                BtlSeqState * __ptr32 __uptr table;
                BtlClock clock;
                BtlClock subClock;
                s32 endCheckOff;
} BtlSeq;

extern BtlSeq * __ptr32 __uptr gBtlSeq;
extern BtlSeqState gBtlSeqTblDefault[BTL_SEQ_STATE_COUNT];
extern BtlSeqState gBtlSeqTblMode1[BTL_SEQ_STATE_COUNT];
extern BtlSeqState gBtlSeqTblMode5to7[BTL_SEQ_STATE_COUNT];

s32 BtlSeq_FirstState(BtlSeqState *table);
s32 BtlSeq_Call(BtlSeqFunc func, s32 state);
s32 BtlSeq_Reset(void);
s32 BtlSeq_Init(void);
void BtlSeq_Term(void);
s32 BtlSeq_PreUpdate(void);
s32 BtlSeq_Update(void);
BtlClock *BtlSeq_GetClock(void);
BtlClock *BtlSeq_GetSubClock(void);
s32 BtlSeq_GetState(void);
s32 BtlSeq_IsFighting(void);
s32 BtlSeq_IsFinish(void);
s32 BtlSeq_CallExtra(void);
void BtlSeq_SetEndCheckOff(s32 off);
s32 BtlSeq_GetEndCheckOff(void);
void BtlClock_Clear(BtlClock *clock);
s32 BtlClock_Tick(BtlClock *clock);
void BtlSeq_ResetClocks(void);
s32 BtlSeq_TickClocks(void);
void BtlSeq_ResetSubClock(void);
s32 BtlSeq_GetTimeLeft(void);
void BtlSeq_StopTalk(void);
s32 BtlSeq_CheckBattleEnd(void);







typedef struct BtlTextList {
               s32 pages;
               s32 count[10];
               s32 page;
               s32 scroll[10];
               s32 cursor[10];
} BtlTextList;


typedef struct BtlTextWork {
               u8 unk0[0xC];
               s32 side;
               s32 unk10;
               s32 unk14;
               u16 * __ptr32 __uptr text;
               u16 * __ptr32 __uptr text2;
               BtlTextList list[2];
} BtlTextWork;

void BtlText_DrawPart(void *pkt, s32 x, s32 y, s32 w, s32 h, s32 part);
void BtlText_DrawPageIcon(void *pkt, s32 x, s32 y, u16 digit);
s32 BtlText_CheckLineMask(u16 * __ptr32 __uptr *cursor, s32 side);
s32 BtlText_CheckUnlock(u16 * __ptr32 __uptr *cursor);
void BtlText_DrawList(void *pkt, s32 x0, s32 x1, s32 y0, s32 y1, s32 mode);
void BtlText_DrawScrollBar(void *pkt, s32 unused, s32 x, s32 y0, s32 y1);
void BtlText_CountEntries(void);
u16 *BtlText_FindEntry(s32 n);
void BtlText_DrawEntryName(s32 x, s32 y, s32 n, s32 align, f32 alpha);
# 17 "/tmp/mega-install13/src/battle/btl_ai_mgr.c" 2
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
# 18 "/tmp/mega-install13/src/battle/btl_ai_mgr.c" 2
# 1 "include/sys/rand.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/rand.h" 2








void Rand_Seed(u32 seed);
void Rand_SeedByArray(u32 *key, s32 keyLen);
u32 Rand_Next(void);
void Rand_Init(void);
u32 Rand_Range(u32 n);
# 19 "/tmp/mega-install13/src/battle/btl_ai_mgr.c" 2
# 46 "/tmp/mega-install13/src/battle/btl_ai_mgr.c"
extern void *memset(void *dst, s32 c, u32 n);

extern void Vec3_Add(BtlAiVec *dst, BtlAiVec *a, BtlAiVec *b);
extern void Vec3_Sub(BtlAiVec *dst, BtlAiVec *a, BtlAiVec *b);
extern void Vec4_Scale(BtlAiVec *dst, BtlAiVec *src, f32 k);
extern void Vec3_Normalize(BtlAiVec *dst, BtlAiVec *src);
extern f32 Vec3_Length(BtlAiVec *v);
extern f32 Vec3_Dot(BtlAiVec *a, BtlAiVec *b);
extern void Vec4_SetZero(BtlAiVec *v);
extern void Vec3_RotateY(BtlAiVec *dst, BtlAiVec *src, f32 angle);
extern f32 Mathf_Cos(f32 angle);
extern f32 Mathf_Sin(f32 angle);

extern s32 BtlStage_IsReady(void);
extern s32 BtlChar_GetCount(void);
extern BtlAiMgrChr *BtlChar_Get(s32 side);
extern s32 BtlChar_IsStage4Or27(void);


extern void BtlCharApi_GetPos(s32 objId, BtlAiVec *out);
extern f32 BtlCharApi_GetHeight(s32 objId);
extern f32 BtlCharApi_GetGroundY(s32 objId);
extern f32 BtlCharApi_GetSpeed(s32 objId);
extern f32 BtlCharApi_GetRadius(s32 objId);
extern void BtlCharApi_GetVelocity(s32 objId, BtlAiVec *out);
extern s32 BtlCharApi_IsClose(s32 objId);
extern s32 BtlCharApi_TestFlag0F(s32 objId);
extern s32 BtlCharApi_GetUnk974(s32 objId);
extern s32 BtlCharApi_IsInputInjected(s32 objId);


extern f32 BtlStage_GetRadius(void);
extern f32 BtlStage_GetInnerRadius(void);
extern f32 BtlStage_GetTop(void);
extern void BtlStage_GetStartPlace(s32 objId, BtlAiVec *out, BtlAiVec *out2, s32 arg);


extern s32 StgCol_TraceSegment(BtlAiSegment *seg);
extern BtlAiHit *StgCol_GetHit(void);
extern void StgNav_FindPath(BtlAiVec *from, BtlAiVec *to, BtlAiMovePath *path);
extern void BtlAiSeq_Reset(BtlAiSeq *act);
extern s32 AiThink_FindBasicColumn(s32 button, s32 arg);
extern void AiThink_BuildTotals(BtlAiWork *s);
extern void AiThink_Think(BtlAiWork *s);
extern void AiThink_BindData(s32 arg);
extern void AiThink_ResetSide(s32 side, s32 arg);
extern void BtlAiPad_Clear(BtlAiOutput *out, s32 keep);




extern void BtlAiPad_Set(BtlAiWork *s, s32 hold, s32 press, s32 once, s16 special, f32 x, f32 y);



static inline s32 BtlAiMove_Div(s32 a, s32 b) {
    return a / b;
}

static inline s32 BtlAiMove_Mod(s32 a, s32 b) {
    return a % b;
}
extern void BtlAiSense_Update(BtlAiWork *s);

extern BtlAi * __ptr32 __uptr gBtlAi;


void BtlAiMgr_Reset(void) {
    BtlAiWork * __ptr32 __uptr s;
    s32 i;

    if (gBtlAi->flags & 1) {
        if (gBtlAi->data != 0) {
            Heap_Free(gBtlAi->data);
            gBtlAi->data = 0;
        }
    }
    for (s = gBtlAi->work; s != &gBtlAi->work[16]; s++) {
        if (s->flags & 1) {
            if (s->param != 0) {
                Heap_Free(s->param);
                s->param = 0;
            }
        }
    }
    AiThink_BindData(0);
    for (i = 0; i < 2; i++) {
        AiThink_ResetSide(i, 0);
    }

    for (i = 2; i < BtlChar_GetCount() && i < 16; i++) {
        AiThink_ResetSide(i, 0);
    }

}


void BtlAiMgr_ResetSide(s32 side) {
    AiThink_ResetSide(side, 0);
}


void BtlAiMgr_Init(void) {
    if (gBtlAi == 0) {
        ({ __auto_type __r2l1 = (sizeof(BtlAi)); __auto_type __r2l2 = (gBtlAi = Heap_Alloc(sizeof(BtlAi), 0x20, 0, 2)); memset(__r2l2, 0, __r2l1); });
    }
    BtlAiMgr_Reset();
}


void BtlAiMgr_Term(void) {
    BtlAiWork * __ptr32 __uptr s;

    if (gBtlAi->flags & 1) {
        if (gBtlAi->data != 0) {
            Heap_Free(gBtlAi->data);
            gBtlAi->data = 0;
        }
    }
    for (s = gBtlAi->work; s != &gBtlAi->work[16]; s++) {
        if (s->flags & 1) {
            if (s->param != 0) {
                Heap_Free(s->param);
                s->param = 0;
            }
        }
    }
    if (gBtlAi != 0) {
        Heap_Free(gBtlAi);
        gBtlAi = 0;
    }
}


void BtlAiMgr_BuildRates(BtlAiWork *s) {
    u8 * __ptr32 __uptr tbl = gBtlAi->data->profile[s->type];
    s32 i;

    for (i = 0; i < 14; i++) {
        s32 r;

        s->plan.rate[i] = 0;
        r = AiThink_FindBasicColumn(i, 3);
        if (r != -1) {
            s->plan.rate[i] = BtlAi_GetPairRate(s, i, r, (s8 * __ptr32 __uptr )tbl + 4, (s8 * __ptr32 __uptr )tbl + 0x2C4, 0);
        }
    }
}


s32 BtlAiMgr_GetType(s32 side) {
    return gBtlAi->work[side].type;
}


void BtlAiMgr_SetType(s32 side, s32 aiType) {
    BtlAiWork * __ptr32 __uptr s = &gBtlAi->work[side];

    s->type = aiType;
    BtlAiMgr_BuildRates(s);
    AiThink_BuildTotals(s);
    memset(s->plan.scratch, 0, 0x188);
    BtlAiSeq_Reset(&s->seq);
}


s32 BtlAiMgr_GetLevel(s32 side) {
    return gBtlAi->work[side].level;
}


void BtlAiMgr_SetLevel(s32 side, s32 cpuLevel) {
    BtlAiWork * __ptr32 __uptr s = &gBtlAi->work[side];

    s->level = cpuLevel;
    BtlAiMgr_BuildRates(s);
    AiThink_BuildTotals(s);
    memset(s->plan.scratch, 0, 0x188);
    BtlAiSeq_Reset(&s->seq);
}


s32 BtlAiMgr_IsIdleState(void) {
    s32 state = BtlSeq_GetState();

    if (state == 2 || state == 3) {
        return 0;
    }
    return 1;
}


void BtlAiMgr_UpdateSight(void) {
    BtlAiVec a;
    BtlAiVec b;
    BtlAiVec d;
    BtlAiSegment seg;

    BtlCharApi_GetPos(0, &a);
    a.y -= BtlCharApi_GetHeight(0) * 0x800000p-24f;
    BtlCharApi_GetPos(1, &b);
    b.y -= BtlCharApi_GetHeight(1) * 0x800000p-24f;
    Vec3_Sub(&d, &a, &b);
    gBtlAi->dist = Vec3_Length(&d);
    seg.from = a;
    seg.to = b;
    gBtlAi->sight = 0;
    if (StgCol_TraceSegment(&seg)) {
        gBtlAi->sight |= 1;
        if (StgCol_GetHit()->id != -1) {
            gBtlAi->sight |= 2;
        }
    }
}



void Port_AiMeasure(s32 ia, s32 ib) {
    BtlAiVec a;
    BtlAiVec b;
    BtlAiVec d;
    BtlAiSegment seg;

    BtlCharApi_GetPos(ia, &a);
    a.y -= BtlCharApi_GetHeight(ia) * 0x800000p-24f;
    BtlCharApi_GetPos(ib, &b);
    b.y -= BtlCharApi_GetHeight(ib) * 0x800000p-24f;
    Vec3_Sub(&d, &a, &b);
    gBtlAi->dist = Vec3_Length(&d);
    seg.from = a;
    seg.to = b;
    gBtlAi->sight = 0;
    if (StgCol_TraceSegment(&seg)) {
        gBtlAi->sight |= 1;
        if (StgCol_GetHit()->id != -1) {
            gBtlAi->sight |= 2;
        }
    }
}



s32 BtlAiMgr_GetFrame(void) {
    return gBtlAi->frame;
}


void BtlAiMgr_Update(void) {
    s32 i;

    if (gBtlAi == 0) {
        return;
    }
    if (Battle_GetWork()->flags & 0x100) {
        return;
    }
    if (Battle_GetWork()->flags & 0x1000) {
        return;
    }
    if (!BtlStage_IsReady()) {
        return;
    }
    if (BtlAiMgr_IsIdleState()) {
        return;
    }
    BtlAiMgr_UpdateSight();
    gBtlAi->frame++;
    for (i = 0; i < BtlChar_GetCount() && i < 16; i++) {
        BtlAiWork * __ptr32 __uptr s = &gBtlAi->work[i];


        if (BtlChar_GetCount() >= 3) {



            extern s32 gPortTarget[];
            Port_AiMeasure(i, gPortTarget[i]);
        }


        if (BtlCharApi_IsInputInjected(i) && s->param != 0) {
            BtlAiSense_Update(s);
            AiThink_Think(s);
            BtlAi_RunSeq(s);
            BtlAi_SendInput(s);
        }
    }
}




s32 BtlAiMove_PickDir(BtlAiWork *s, s32 mode) {
    BtlAiVec pos;
    BtlAiVec opp;
    BtlAiVec d;
    BtlAiVec out;
    BtlAiVec r;
    struct {
        s32 v[8];
    } cand;
    typeof(cand) * __ptr32 __uptr list;
    s32 n = 1;
    f32 top = BtlStage_GetTop() + 0xa00000p-19f;
    f32 rad = BtlStage_GetInnerRadius() - 0xc80000p-17f;

    BtlCharApi_GetPos(s->objId, &pos);
    BtlCharApi_GetPos((gPortTarget[s->objId]), &opp);
    list = &cand;
    list->v[0] = 0;
    if (mode == 2) {
        if (top < pos.y || top < opp.y) {
            cand.v[1] = 1;
            n = 2;
        }
        if (pos.y < BtlCharApi_GetGroundY(s->objId) - 0xa00000p-19f || opp.y < BtlCharApi_GetGroundY((gPortTarget[s->objId])) - 0xa00000p-19f) {
            list->v[n++] = 2;
        }
    }
    if (rad < Vec3_Length(&pos)) {
        Vec3_Sub(&d, &opp, &pos);
        d.y = 0x0p0f;
        Vec3_Normalize(&d, &d);
        Vec3_Normalize(&out, &pos);
        if (0x0p0f < Vec3_Length(&d) && 0x0p0f < Vec3_Length(&out)) {
            if (0x0p0f < Vec3_Dot(&out, &d)) {
                goto both;
            }
            Vec3_RotateY(&r, &d, (-0x860a91p-23f));
            Vec3_Normalize(&r, &r);
            if (0x0p0f < Vec3_Dot(&out, &r)) {
                list->v[n++] = 3;
            }
            Vec3_RotateY(&r, &d, 0x860a91p-23f);
            Vec3_Normalize(&r, &r);
            if (0x0p0f < Vec3_Dot(&out, &r)) {
                list->v[n++] = 4;
            }
        }
    } else {
    both:
        list->v[n++] = 3;
        list->v[n++] = 4;
    }
    return list->v[Rand_Range(n)];
}



void BtlAiMove_CalcTarget(BtlAiWork *s) {
    BtlAiVec pos;
    BtlAiVec opp;
    BtlAiVec a;
    BtlAiVec dir;
    BtlAiVec ahead;
    BtlAiVec tmp;
    BtlAiSegment seg;
    BtlAiSeq * __ptr32 __uptr act = &s->seq;
    BtlAiMoveWork * __ptr32 __uptr m = &s->move;
    f32 rad = BtlStage_GetRadius();
    s32 special = BtlChar_IsStage4Or27();
    f32 reach;

    BtlCharApi_GetPos(s->objId, &pos);
    a = pos;
    BtlCharApi_GetPos((gPortTarget[s->objId]), &opp);
    a.y = pos.y;
    Vec3_Sub(&dir, &a, &opp);
    Vec3_Normalize(&dir, &dir);
    Vec4_Scale(&a, &dir, m->dist[m->type]);
    if (special != 0 && (u32)m->type >= 2) {
        Vec4_SetZero(&m->target);
        m->target.y = pos.y;
    } else if (m->type == 4) {
        BtlStage_GetStartPlace(s->objId, &m->target, &tmp, 0);
        m->target.y -= 0xa00000p-19f;
        m->target.x = (s32)(Rand_Range(400) - 200);
        m->target.z = (s32)(Rand_Range(400) - 200);
    } else {
        Vec3_Add(&m->target, &opp, &a);
    }
    pos.y -= BtlCharApi_GetHeight(s->objId) * 0x800000p-24f;
    act->flags &= ~(0x08 | 0x10);
    if (rad < Vec3_Length(&m->target)) {
        ({ __auto_type __r2l3 = (rad - Vec3_Length(&pos)); __auto_type __r2l4 = (&dir); __auto_type __r2l5 = (&a); Vec4_Scale(__r2l5, __r2l4, __r2l3); });
        Vec3_Add(&m->target, &pos, &a);
    }
    seg.from = pos;
    seg.to = m->target;
    if (StgCol_TraceSegment(&seg)) {
        act->flags |= 0x08;
        if (StgCol_GetHit()->id != -1) {
            act->flags |= 0x10;
        }
    }
    reach = BtlCharApi_GetRadius(s->objId);
    reach += BtlCharApi_GetSpeed(s->objId) * 0xc00000p-22f;
    BtlCharApi_GetVelocity(s->objId, &dir);
    Vec3_Normalize(&dir, &dir);
    Vec4_Scale(&a, &dir, reach);
    Vec3_Add(&ahead, &pos, &a);
    if (rad < Vec3_Length(&ahead)) {
        ({ __auto_type __r2l6 = (rad - Vec3_Length(&pos)); __auto_type __r2l7 = (&dir); __auto_type __r2l8 = (&a); Vec4_Scale(__r2l8, __r2l7, __r2l6); });
        Vec3_Add(&ahead, &pos, &a);
    }
    act->flags &= ~0x04;
    ahead.y = pos.y;
    seg.from = pos;
    seg.to = ahead;
    if (StgCol_TraceSegment(&seg)) {
        act->flags |= 0x04;
    }
}



s32 BtlAiMove_IsNear(BtlAiWork *s, BtlAiVec *p, s32 flat) {
    BtlAiVec pos;
    BtlAiVec d;
    BtlAiMoveWork * __ptr32 __uptr m = &s->move;
    f32 len;

    BtlCharApi_GetPos(s->objId, &pos);
    Vec3_Sub(&d, &pos, p);
    if (m->type != 1 || flat != 0) {
        d.y = 0x0p0f;
    }
    len = Vec3_Length(&d);
    if (len < 0xa00000p-19f) {
        return 1;
    }
    if (len < BtlCharApi_GetSpeed(s->objId) * 0xa00000p-21f) {
        return 1;
    }
    return 0;
}


s32 BtlAiMove_BuildPath(BtlAiWork *s) {
    BtlAiVec pos;
    BtlAiVec d;
    BtlAiMovePath * __ptr32 __uptr path = &s->move.path;
    BtlAiMoveWork * __ptr32 __uptr m = &s->move;

    BtlCharApi_GetPos(s->objId, &pos);
    StgNav_FindPath(&pos, &s->move.target, path);
    m->pathTimer = 60;
    if (path->count > 0) {
        Vec3_Sub(&d, (BtlAiVec * __ptr32 __uptr )&path->pts[path->count - 1], &pos);
        m->remain = Vec3_Length(&d);
        return 0;
    }
    m->remain = 0x0p0f;
    return 1;
}



s32 BtlAiMove_Check(BtlAiWork *s) {
    BtlAiVec pos;
    BtlAiVec opp;
    BtlAiVec d;
    BtlAiSegment seg;
    s32 skip = 0;
    BtlAiMoveWork * __ptr32 __uptr m = &s->move;
    BtlAiSeq * __ptr32 __uptr act = &s->seq;
    BtlAiMovePath * __ptr32 __uptr path = &s->move.path;
    s32 state = BtlCharApi_GetUnk974(s->objId);

    if (m->pathTimer > 0) {
        m->pathTimer--;
    }
    if (act->flags & 0x02) {
        if (!(act->flags & 0x08)) {
            return 0;
        }
        if (path->count == 0) {
            return 0;
        }
        BtlCharApi_GetPos(s->objId, &pos);
        if (path->count >= 2) {
            seg.from = pos;
            *(BtlAiMovePoint * __ptr32 __uptr )&seg.to = path->pts[path->count - 2];
            skip = StgCol_TraceSegment(&seg) == 0;
        }
        if (skip || BtlAiMove_IsNear(s, (BtlAiVec * __ptr32 __uptr )&path->pts[path->count - 1], 1)) {
            path->count--;
            m->stuckTimer = 0;
            if (path->count == 0) {
                return 1;
            }
            if ((u32)(state - 0x1F) < 4) {
                return 4;
            }
            Vec3_Sub(&d, (BtlAiVec * __ptr32 __uptr )&path->pts[path->count - 1], &pos);
            m->remain = Vec3_Length(&d);
        }
        if (m->pathTimer == 0) {
            BtlCharApi_GetPos((gPortTarget[s->objId]), &opp);
            Vec3_Sub(&d, &opp, (BtlAiVec * __ptr32 __uptr )path);
            if (0xc80000p-18f < Vec3_Length(&d)) {
                if (BtlAiMove_BuildPath(s)) {
                    return 0;
                }
            }
        }
        return 3;
    }
    if (BtlAiMove_IsNear(s, &m->target, 0)) {
        if (!(gBtlAi->sight & 1)) {
            return 1;
        }
    }
    if (!(act->flags & 0x08)) {
        return 2;
    }
    if ((act->flags & 0x10) && m->mode == 2) {
        return 2;
    }
    if (!BtlAiMove_BuildPath(s)) return 3;
    {
        extern int Port_Setting(const char *, int), Port_NetActive(void), BattleReplay_IsActive(void), Port_StoryActive(void);
        if (BtlChar_GetCount() >= 3 && !Port_NetActive() && !BattleReplay_IsActive() && !Port_StoryActive() &&
            Port_Setting("map_scale_profile",1) >= 2) return 2;
    }
    return 0;
}





void BtlAiMove_Steer(BtlAiWork *s, BtlAiVec *to, s32 kind) {
    BtlAiVec pos;
    BtlAiVec d;
    BtlAiVec opp;
    s32 * __ptr32 __uptr volatile flags;
    s32 cls;
    s32 hold = 0;
    BtlAiMoveWork * __ptr32 __uptr m = &s->move;
    s32 press = 0;
    BtlAiMgrChr * __ptr32 __uptr chr = BtlChar_Get(s->objId);
    BtlAiActTable * __ptr32 __uptr tbl;
    s32 side;
    BtlAi * __ptr32 __uptr mgr;
    s32 fly;
    f32 dy;
    f32 len;
    f32 yaw;
    f32 x;
    f32 y;

    mgr = gBtlAi;
    side = s->objId;
    flags = &s->seq.flags;
    tbl = mgr->data->act;
    cls = tbl->actClass[BtlCharApi_GetUnk974(side)];
    fly = BtlCharApi_TestFlag0F(s->objId);
    BtlCharApi_GetPos(s->objId, &pos);
    BtlCharApi_GetPos((gPortTarget[s->objId]), &opp);
    dy = to->y - pos.y;
    Vec3_Sub(&d, to, &pos);
    d.y = d.w = 0x0p0f;
    len = Vec3_Length(&d);
    if (len < BtlCharApi_GetRadius(s->objId)) {
        len = BtlCharApi_GetRadius(s->objId);
    }
    Vec3_Normalize(&d, &d);
    yaw = chr->yaw;
    x = Mathf_Cos(yaw) * d.x - Mathf_Sin(yaw) * d.z;
    y = -(Mathf_Sin(yaw) * d.x + Mathf_Cos(yaw) * d.z);
    if (0x800000p-23f < x) {
        x = 0x800000p-23f;
    } else if (x < (-0x800000p-23f)) {
        x = (-0x800000p-23f);
    }
    if (0x800000p-23f < y) {
        y = 0x800000p-23f;
    } else if (y < (-0x800000p-23f)) {
        y = (-0x800000p-23f);
    }
    if (BtlCharApi_IsClose(s->objId) || fly != 0) {
        press = 0x0002;
    } else {
        hold = 0x0002;
    }
    if (kind == 0) {
        if (dy < (-0xf00000p-19f)) {
            if (fly == 0 || !(pos.y < opp.y)) {
                hold |= 0x0800;
            }
        } else if (0xf00000p-19f < dy) {
            hold |= 0x1000;
        }
    }
    if (*flags & 0x04) {
        if (!(hold & 0x1000)) {
            hold |= 0x0800;
        }
    }
    if (cls == 11) {
        press &= ~0x0002;
    }
    if (BtlCharApi_TestFlag0F(s->objId) && !BtlCharApi_TestFlag0F((gPortTarget[s->objId]))) {
        if (pos.y > opp.y) {
            hold |= 0x0800;
        }
    }
    if (len < m->dist[2] && kind == 1 && (u32)m->type < 2) {
        y = 0x0p0f;
        hold |= 0x0010;
        x = y;
    }
    if (BtlCharApi_IsClose(s->objId)) {
        if (!(hold & 0x0800)) {
            if ((u32)m->type >= 2) {
                hold |= 0x0200;
            }
            if (((x < 0x0p0f) ? -x : x) > ((y < 0x0p0f) ? -y : y)) {
                y = 0x0p0f;
            } else {
                x = 0x0p0f;
            }
        }
    }
    BtlAiPad_Set(s, hold, press, 0, 0, x, y);
}



void BtlAiMove_Hold(BtlAiWork *s) {
    BtlAiMoveWork * __ptr32 __uptr m = &s->move;
    BtlAiSeq * __ptr32 __uptr act = &s->seq;
    f32 y = 0x0p0f;
    f32 x;
    BtlAiActTable * __ptr32 __uptr tbl = gBtlAi->data->act;
    s32 hold;
    s32 cls;
    s32 state = BtlCharApi_GetUnk974(s->objId);

    hold = 0x0002;
    if (m->mode == 2) {
        hold = 0x0002 | 0x0200;
    }
    if (act->flags & 0x04) {
        hold |= 0x0800;
    }
    cls = tbl->actClass[state];
    x = y;
    if (cls == 10) {
        y = (-0x800000p-23f);
    }
    BtlAiPad_Set(s, hold, 0, 0, 0, x, y);
}


void BtlAiMove_Init(BtlAiWork *s) {
    s->seq.phase = 1;
    BtlAiMove_Start(s);
}


void BtlAiMove_Start(BtlAiWork *s) {
    BtlAiSeq * __ptr32 __uptr act = &s->seq;
    BtlAiMoveWork * __ptr32 __uptr m = &s->move;
    BtlAiSeqEntry * __ptr32 __uptr e = &act->stack[act->depth - 1];
    s32 v;

    v = BtlAiMove_Div(e->arg, 10);
    BtlAiPad_Clear(&s->out, 0);
    if (v == 1) {
        goto set;
    }
    if (v == 2) {
    set:
        m->mode = v;
    }
    v = BtlAiMove_Mod(e->arg, 10);
    m->type = v;
    m->dir = BtlAiMove_PickDir(s, m->mode);
    m->remain = gBtlAi->dist;
    act->flags &= ~0x02;
    m->stuckTimer = 0;
    BtlAiMove_CalcTarget(s);
    act->phase = 2;
    BtlAiMove_Run(s);
}



void BtlAiMove_Run(BtlAiWork *s) {
    BtlAiMoveWork * __ptr32 __uptr m = &s->move;
    BtlAiSeq * __ptr32 __uptr act = &s->seq;
    BtlAiMovePath * __ptr32 __uptr path = &s->move.path;

    switch (BtlAiMove_Check(s)) {
    case 0:
        BtlAiMove_CalcTarget(s);
        act->phase = 1;
        break;
    case 1:
        act->phase = 3;
        break;
    case 2:
        act->flags &= ~0x02;
        BtlAiPad_Clear(&s->out, 1);
        if (m->type == 0) {
            BtlAiMove_Hold(s);
        } else {
            BtlAiMove_Steer(s, &m->target, 1);
        }
        break;
    case 3:
        act->flags |= 0x02;
        BtlAiMove_Steer(s, (BtlAiVec * __ptr32 __uptr )&path->pts[path->count - 1], 0);
        break;
    case 4:
        BtlAiPad_Set(s, 0, 0, 0x0800, 0, 0x0p0f, 0x0p0f);
        break;
    }
    if (m->flags & 1) {
        act->phase = 3;
        m->flags &= ~1;
    }
    if (++m->stuckTimer > 60) {
        act->phase = 3;
    }
    if (m->type == 4) {
        if (gBtlAi->dist < m->dist[1]) {
            act->phase = 3;
        }
    }
}



void BtlAiMove_End(BtlAiWork *s) {
    BtlAiSeq * __ptr32 __uptr act = &s->seq;
    BtlAiActTable * __ptr32 __uptr tbl = gBtlAi->data->act;
    s32 state = BtlCharApi_GetUnk974(s->objId);
    s32 cls = tbl->actClass[state];

    BtlAiPad_Clear(&s->out, 1);
    if (cls == 10) {
        BtlAiPad_Set(s, 0, 0x0002, 0, 0, 0x0p0f, 0x0p0f);
    }
    if ((u32)(state - 0x1F) < 4) {
        BtlAiPad_Set(s, 0x0800, 0, 0, 0, 0x0p0f, 0x0p0f);
    }
    if (cls == 0) {
        act->depth--;
    }
}


void Port_StoryAiAudit(int actor,int chapter,int event){
 BtlAiWork* __ptr32 __uptr w;
 if(!gBtlAi||actor<0||actor>=16)return;w=&gBtlAi->work[actor];
 ({ __auto_type __r2l9 = (w->out.buttons); __auto_type __r2l10 = (w->plan.cooldown); __auto_type __r2l11 = (w->seq.timer); __auto_type __r2l12 = (w->seq.step); __auto_type __r2l13 = (w->seq.phase); __auto_type __r2l14 = (w->seq.depth); __auto_type __r2l15 = (w->type); __auto_type __r2l16 = (w->level); __auto_type __r2l17 = (w->param!=0); __auto_type __r2l18 = (actor); __auto_type __r2l19 = (event); __auto_type __r2l20 = (chapter); __auto_type __r2l21 = ("bt3: story sacrifice AI chapter%d event%d actor%d param%d level%d type%d depth%d phase%d step%d timer%d cooldown%d buttons%x\n"); __auto_type __r2l22 = ((__acrt_iob_func(2))); fprintf(__r2l22, __r2l21, __r2l20, __r2l19, __r2l18, __r2l17, __r2l16, __r2l15, __r2l14, __r2l13, __r2l12, __r2l11, __r2l10, __r2l9); });
}

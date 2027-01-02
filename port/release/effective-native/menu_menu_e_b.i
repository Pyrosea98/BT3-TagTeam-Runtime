# 1 "/tmp/bt3-af-1213-gt/src/menu/menu_e_b.c"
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
# 1 "/tmp/bt3-af-1213-gt/src/menu/menu_e_b.c" 2
extern void Port_TextPatch(void*,int,const char*);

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
# 4 "/tmp/bt3-af-1213-gt/src/menu/menu_e_b.c" 2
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





# 1 "/usr/x86_64-w64-mingw32/include/crtdefs.h" 1 3
# 7 "/usr/x86_64-w64-mingw32/include/limits.h" 2 3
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



  int __cdecl abs(int _X);
  long __cdecl labs(long _X);


  __extension__ long long __cdecl _abs64(long long);

  extern __inline__ __attribute__((__always_inline__,__gnu_inline__)) long long __cdecl _abs64(long long x) {
    return __builtin_llabs(x);
  }


  int __cdecl atexit(void (__cdecl *)(void));


  double __cdecl atof(const char *_String);
  double __cdecl _atof_l(const char *_String,_locale_t _Locale);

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
  int __cdecl Port_Rand(void);
  __attribute__ ((__dllimport__)) int __cdecl _set_error_mode(int _Mode);
  void __cdecl Port_Srand(unsigned int _Seed);
# 493 "/usr/x86_64-w64-mingw32/include/stdlib.h" 3
  double __cdecl __attribute__ ((__nothrow__)) strtod(const char * __restrict__ _Str,char ** __restrict__ _EndPtr);
  float __cdecl __attribute__ ((__nothrow__)) strtof(const char * __restrict__ nptr, char ** __restrict__ endptr);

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
  void *__cdecl Port_Malloc(size_t _Size);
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
# 574 "/usr/x86_64-w64-mingw32/include/stdlib.h" 3
  double __cdecl wcstod(const wchar_t * __restrict__ _Str,wchar_t ** __restrict__ _EndPtr);
  float __cdecl wcstof(const wchar_t * __restrict__ nptr, wchar_t ** __restrict__ endptr);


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
# 655 "/usr/x86_64-w64-mingw32/include/stdlib.h" 3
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
# 5 "/tmp/bt3-af-1213-gt/src/menu/menu_e_b.c" 2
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
# 6 "/tmp/bt3-af-1213-gt/src/menu/menu_e_b.c" 2
extern int Port_ModesFight(void);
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
# 8 "/tmp/bt3-af-1213-gt/src/menu/menu_e_b.c" 2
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
 /* Sort order and story membership diverge for expansion packs. */
 switch(cid){
 case 257:return SG_FILM; /* Kogu, Bojack crew */
 case 291:return SG_MV; /* Super Buu U16 */
 case 418:case 423:case 429:case 435:case 440:case 444:case 528:return SG_SUPER;
 }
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
# 9 "/tmp/bt3-af-1213-gt/src/menu/menu_e_b.c" 2
extern int Port_ScenarioActive(void),Port_ScenarioStage(void),Port_ScenarioBgm(void);

# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 12 "/tmp/bt3-af-1213-gt/src/menu/menu_e_b.c" 2
# 1 "include/menu/menu_e.h" 1



# 1 "include/menu/menu_a.h" 1



# 1 "include/types.h" 1
# 5 "include/menu/menu_a.h" 2
# 20 "include/menu/menu_a.h"
typedef struct MFlash {
               u8 * __ptr32 __uptr data;
               void * __ptr32 __uptr * __ptr32 __uptr tex;
               u32 flags;
               u32 trig;
               u32 se;
               s32 unk14[6];
} MFlash;




typedef struct MFlashRef {
               s32 id;
               s32 more;
} MFlashRef;


typedef struct MFlashUv {
               s32 x0;
               s32 y0;
               s32 x1;
               s32 y1;
               s32 unk10;
} MFlashUv;


typedef struct MTexRes {
               s32 unk0[4];
               u8 * __ptr32 __uptr tex;
} MTexRes;







typedef struct MenuProgress {
                s32 unk0;
                s32 baseFile;
                void * __ptr32 __uptr unk8[3];
                s32 flags;
                s32 mode;
                s32 prevMode;
                s32 unk20;
                s32 unk24;
                s32 demoCount;
                s32 mainMenuItem;
                s32 unk30;
                s32 subMenu;
                s32 subMenuItem;
                u8 unk3C[0x5E8];
                s32 unk624;
                u8 unk628[0x64];
                s32 unk68C;
} MenuProgress;
# 87 "include/menu/menu_a.h"
extern s32 sprintf(char *, const char *, ...);
extern void *memset(void *, s32, u32);
extern void *File_LoadSync(s32 id, void *buf, s32 unused);
extern void *Heap_Alloc(s32 size, u32 align, s32 fromTail, s32 heap);
extern void Heap_Free(void *ptr);
extern void *Sprite_Unpack(void *src, void *dst, s32 *rawSize);
extern void Sprite_DrawPicture(void *res, s32 x, s32 y, s32 alpha);
extern void Res_RelocateOffsets(void *out, void *base, void *hdr);

extern MTexRes *Port_MenuChip(s32 chara, s32 costume);

extern u32 Rand_Range(u32 n);
extern void Flash_Create(MFlash *flash, void *data, void *tex);
extern void Flash_Destroy(MFlash *flash);
extern void Flash_Advance(MFlash *flash);
extern void Flash_Draw(MFlash *flash);
extern void Flash_Play(MFlash *flash, s32 speed);
extern void Flash_GotoLabel(MFlash *flash, char *label, s32 fromStart);
extern void Flash_FindLabel(MFlash *flash, char *parent, char *name, MFlashRef *out);
extern void Flash_ClipGotoLabel(MFlash *flash, MFlashRef *ref, char *label);
extern void Flash_ClipSetFlags(MFlash *flash, MFlashRef *ref, s32 props, s32 on);
extern void Flash_ClipSetUv(MFlash *flash, MFlashRef *ref, MFlashUv *uv);
extern void Flash_ClipSetTex(MFlash *flash, MFlashRef *ref, s32 tex);
extern void FlashAnim_Blink(MFlash *flash, MFlashRef *ref, s32 *timer, s32 frame);
extern void FlashAnim_Talk(MFlash *flash, MFlashRef *ref, s32 *timer, s32 frame);
extern void FlashAnim_ShowNext2(MFlash *flash, MFlashRef *ref, s32 frame);
extern void FlashAnim_Sheet(MFlash *flash, MFlashRef *ref, s32 *timer, s32 *frame, MFlashUv *uv, s32 cols, s32 rows,
                            s32 period);
extern void FlashAnim_Scroll(MFlash *flash, MFlashRef *ref, MFlashUv *uv, f32 *x, f32 *y, f32 dx, f32 dy);
extern void MsgWin_Init(void *pack, void *text, s32 side, s32 unused);
extern void MsgWin_Term(void);
extern void MsgWin_Draw(s32 unused0, s32 unused1, s32 line);
extern void MsgWin_Open(void);
extern void MsgWin_Close(void);
extern void IconWin_Init(void *pack, void *icons);
extern void IconWin_Open(void);
extern void IconWin_Close(void);
extern void IconWin_Draw(void);
extern void IconWin_Term(void);
extern s32 Voice_GetStat(s32 voice);
extern void Voice_PlayWithSubtitle(void *subtitles, s32 base, s32 line);
extern void Voice_FadeOutStep(s32 voice);
extern void Bgm_FadeOutStep(void);
extern s32 Snd_PlaySe(u32 mask, s32 id);
extern void Snd_Update(void);
extern void Pad_Update(void);
extern void Gfx_BeginFrame(void);
extern void Gfx_EndFrame(s32 vsyncs);
extern void Dma_Flush(void);
extern void Dma_ResetBuffers(void);
extern void File_Stub264D90(void);
extern s32 sceGsSyncPath(s32 mode, u16 timeout);
extern void ColorFade_StartIn(s32 r, s32 g, s32 b, s32 frames);
extern void ColorFade_StartOut(s32 r, s32 g, s32 b, s32 frames);
extern void ColorFade_Update(void);
extern void ColorFade_Draw(void);
extern s32 ColorFade_IsInDone(void);
extern s32 ColorFade_IsOutDone(void);
extern s32 ColorFade_IsFadingOut(void);
extern void Flash_ClipSetAlpha(MFlash *flash, MFlashRef *ref, f32 alpha);
extern void Flash_ClipSetColor(MFlash *flash, MFlashRef *ref, f32 color);
extern void Dialog_Init(void *file, void *msgTbl, s32 size);
extern void Dialog_Term(void);
extern void McFlow_Init(s32 unused);
extern void McFlow_Term(void);
extern void McFlow_Start(s32 mode);
extern s32 McFlow_Update(void);
extern void McFlow_SetDoneCb(s32 idx, void *cb, void *arg);
extern void Demo_SetupBattle(void);
extern void Pad_SetRepeat(s32 delay, s32 interval);
extern void PadWatch_SetEnabled(s32 enable);
extern s32 BattleResult_GetFlags(void);
extern s32 BattleResult_GetReason(void);
extern void Snd_LoadBankFile(u32 mask, s32 fileId);
extern void Snd_UnloadBank(u32 mask);
extern void Movie_PlayOpening(void);
extern void Bgm_Play(s32 id);
extern void Adx_StopAll(void);
extern void StreamSe_PlayDefault(s32 se, s32 id);
extern void File_CancelRequests(void);
extern void *File_Request(s32 id, void *buf, s32 size);
extern s32 File_UpdateRequests(void);
extern void Font_FlushAll(void);
extern void Shen_Main(void);

extern MenuProgress * __ptr32 __uptr gProgress;
# 184 "include/menu/menu_a.h"
typedef struct MainMenu {
                u32 * __ptr32 __uptr pack;
                u32 * __ptr32 __uptr res;
                void * __ptr32 __uptr msgText;
                void * __ptr32 __uptr subtitles;
                MFlash flash[1];
                void * __ptr32 __uptr bg;
                u8 * __ptr32 __uptr tex[50];
                s32 flags;
                s32 cursor;
                s32 timer;
                s32 voiceLine;
                s32 items[12];
                s32 itemCount;
                s32 top;
                s32 unk14C;
                s32 extra;
                s32 iconTimer;
                s32 iconFrame;
                s32 guide;
                s32 blink[4];
                s32 talk[4];
                f32 cloud[2];
} MainMenu;
# 218 "include/menu/menu_a.h"
typedef struct Title {
               u32 * __ptr32 __uptr pack;
               u32 * __ptr32 __uptr res;
               s32 unk8;
               MFlash flash[1];
               void * __ptr32 __uptr bg;
               u8 * __ptr32 __uptr tex[26];
               void * __ptr32 __uptr logo;
               s32 flags;
               s32 cursor;
               s32 timer;
               s32 itemCount;
               s32 state;
               s32 mcState;
               s32 voice;
               s32 idle;
               f32 cloud[2];
} Title;
# 249 "include/menu/menu_a.h"
extern MainMenu * __ptr32 __uptr gMainMenu;
extern void * __ptr32 __uptr gMenuArc0;
extern void * __ptr32 __uptr gMenuArc1;
extern void * __ptr32 __uptr gMenuArc2;
extern void * __ptr32 __uptr gMenuArc3;
extern void * __ptr32 __uptr gMenuArc4;
extern void * __ptr32 __uptr gMenuArc5;
extern void * __ptr32 __uptr gMenuArc6;
extern void * __ptr32 __uptr gMenuArc7;
extern void * __ptr32 __uptr gMenuArc8;
extern void * __ptr32 __uptr gMenuArc9;
extern void * __ptr32 __uptr gMenuArc10;
extern void * __ptr32 __uptr gMenuArc11;
extern void * __ptr32 __uptr gMenuArc12;
extern Title * __ptr32 __uptr gTitle;




typedef struct MTextBox {
    u8 unk0[0x8C];
} MTextBox;
# 291 "include/menu/menu_a.h"
s32 MainMenu_Run(s32 section);
s32 Title_Run(s32 section);
s32 Progress_Main(s32 arg);

# 1 "include/menu/port_screen.h" 1
# 10 "include/menu/port_screen.h"
enum {
    PORT_SCREEN_NONE,
    PORT_SCREEN_TBO,
};

extern s32 gPortScreen;



s32 PortScreen_Main(void);
# 31 "include/menu/port_screen.h"
u32 Ps_Rgba(s32 r, s32 g, s32 b, s32 a);
void Ps_ScreenQuad(f32 x0, f32 y0, f32 x1, f32 y1, f32 x2, f32 y2, f32 x3, f32 y3, u32 c0, u32 c1, u32 c2, u32 c3);
void Ps_Copy(char *dst, const char *src, s32 max);
void Ps_Cat(char *dst, const char *src, s32 max);
s32 Ps_Len(const char *s);
s32 Ps_Move(s32 *cur, s32 count);
s32 Ps_Side(void);
s32 Ps_Wrap(s32 v, s32 lo, s32 hi);
void Ps_PageSet(void);
void Ps_SetShift(f32 x);
f32 Ps_X(f32 x);
f32 Ps_Left(void);
f32 Ps_Y(f32 y);
u32 Ps_Uv(f32 t);
void Ps_SpriteScreen(s32 id, f32 x0, f32 y0, f32 x1, f32 y1, f32 u0, f32 v0, f32 u1, f32 v1, u32 tint, s32 alpha);
void Ps_Sprite(s32 id, f32 x0, f32 y0, f32 x1, f32 y1, f32 u0, f32 v0, f32 u1, f32 v1, u32 tint, s32 alpha);
f32 Ps_PicW(s32 id);
f32 Ps_PicH(s32 id);
void Ps_Stand(s32 id, f32 cx, f32 feet, f32 height, s32 alpha);
void Ps_Icon(s32 id, f32 cx, f32 cy, f32 height, s32 alpha);
void Ps_Pill(s32 id, f32 x0, f32 y0, f32 x1, f32 y1, s32 alpha);
void Ps_Panel(s32 id, f32 x0, f32 y0, f32 x1, f32 y1, s32 alpha);
void Ps_Quad(f32 x0, f32 y0, f32 x1, f32 y1, f32 x2, f32 y2, f32 x3, f32 y3, u32 c0, u32 c1, u32 c2, u32 c3);
void Ps_Rect(f32 x0, f32 y0, f32 x1, f32 y1, u32 top, u32 bottom);
void Ps_Align(s32 align);
f32 Ps_TextWidth(char *str, f32 scale);
f32 Ps_TextTop(f32 middle, f32 scale);
u32 Ps_Tint(u32 c);
u32 Ps_Mix(u32 a, u32 b, f32 t);
void Ps_Line(s32 id, f32 x, f32 base, f32 cap, f32 fit, u32 top, u32 bottom, u32 line, s32 bands, s32 alpha);
void Ps_TextEx(f32 x, f32 y, char *str, f32 scale, f32 width, u32 top, u32 bottom, u32 line);
void Ps_Heading(f32 x, f32 y, char *str, f32 scale, f32 width, s32 alpha);
f32 Ps_MsgWidth(char *str, f32 scale);
void Ps_Msg(f32 x, f32 y, char *str, f32 scale, s32 alpha);
s32 Ps_ButtonPic(s32 kind);
f32 Ps_ButtonW(s32 kind, f32 size);
void Ps_Button(s32 kind, f32 cx, f32 cy, f32 size);
void Ps_PromptsClear(void);
void Ps_Prompt(s32 kind, char *label);
f32 Ps_PromptX(s32 k);
void Ps_PromptsDraw(void);
void Ps_Text(f32 x, f32 y, char *s, f32 scale, f32 width, s32 style);
void Ps_Disc(f32 cx, f32 cy, f32 r, u32 mid, u32 edge);
# 296 "include/menu/menu_a.h" 2





extern int Port_Beta8PortraitResolve(int,int,int);
# 5 "include/menu/menu_e.h" 2
# 24 "include/menu/menu_e.h"
typedef struct TsCell {
               s32 id;
               s32 formCount;
               s32 form[7];
} TsCell;
# 46 "include/menu/menu_e.h"
typedef struct TsItemSet {
    u16 id[8];
} TsItemSet;


typedef struct TsMember {
               s32 col;
               s32 row;
               s32 form;
               s32 customCol;
               s32 customRow;
               s32 plate;
               s32 color;
               s32 chara;
               TsItemSet items;
} TsMember;



typedef struct TsTeam {
    TsMember member[5];
} TsTeam;


typedef struct TsProgress {
                u8 unk0[0x14];
                s32 flags;
                s32 mode;
                u8 unk1C[0x424];
                TsTeam team[2];
                s32 players;
                s32 battleType;
                s32 stageCell;
                s32 bgm;
                s32 dpLevel;
} TsProgress;
# 91 "include/menu/menu_e.h"
typedef struct TeamSelSide {
                TsMember member[5];
                s32 chip[2][7];
                s32 flags;
                s32 cur;
                s32 cost;
                s32 memberCount;
                s32 chara;
                s32 state;
                s32 mask;
                s32 unk144[81];
} TeamSelSide;







typedef struct TeamSelStage {
               s32 col;
               s32 row;
               s32 chip[2][6];
               s32 unk38;
               s32 stage;
               s32 state;
               s32 mask;
               s32 unk48;
               s32 bgmCursor;
               s32 bgm;
} TeamSelStage;

typedef struct TeamSel {
                 u32 * __ptr32 __uptr pack;
                 u32 * __ptr32 __uptr res;
                 void * __ptr32 __uptr faceFile[2];
                 MTexRes * __ptr32 __uptr faceRes[2];
                 void * __ptr32 __uptr stageFile;
                 MTexRes * __ptr32 __uptr stageRes[2];
                 u32 * __ptr32 __uptr chipPack;
                 void * __ptr32 __uptr nameText;
                 void * __ptr32 __uptr formText;
                 u32 * __ptr32 __uptr stagePack;
                 MFlash flash[7];
                 MTexRes * __ptr32 __uptr bg[2];
                 u8 * __ptr32 __uptr tex[49];
                 u8 * __ptr32 __uptr plateTex[2][11];
                 u8 * __ptr32 __uptr sideTex[2][25];
                 u8 * __ptr32 __uptr teamTex[2][13];
                 s32 flags;
                 s32 faceState;
                 s32 stageState;
                 s32 faceSide;
                 s32 stageBuf;
                 s32 timer;
                 s32 help;
                 TeamSelSide sideData[2];
                 TeamSelSide * __ptr32 __uptr side[2];
                 TsMember backup[2];
                 TeamSelStage stageData;
                 TeamSelStage * __ptr32 __uptr stage;
                 s32 masterCount[2];
                 TsCell * __ptr32 __uptr cells[2];
                 s32 cellCount[2];
                 TsCell grid[2][165];
                 s32 customCount[2];
                 TsCell custom[2][14];
                 s32 rows[2];
                 s32 plateCount[2];
                 s32 colorCount[2];
                 s32 players;
                 s32 battleType;
                 s32 dpLevel;
                 s32 dpMax;
                 s32 bgAlpha[2];
                 f32 faceAlpha[2];
                 s32 base;
                 s32 * __ptr32 __uptr stageIds;
                 s32 * __ptr32 __uptr bgmIds;
                 s32 stageCount;
                 s32 bgmCount;
                 s32 faceMask;
                 MTextBox nameBox[2];
                 MTextBox formBox[2];
                 void * __ptr32 __uptr unk3EA0;
} TeamSel;
# 199 "include/menu/menu_e.h"
extern TeamSel * __ptr32 __uptr gTeamSel;

void TeamSel_SumCost(s32 side, s32 skipCur);
s32 TeamSel_IsCharaFree(s32 side, s32 chara);
s32 TeamSel_FitsDp(s32 side, s32 chara);
void TeamSel_RemoveMember(s32 side, s32 idx);
void TeamSel_SetStageChips(void);
void TeamSel_SetChips(s32 side);
void TeamSel_SetGridFormChips(s32 side);
void TeamSel_SetCustomChips(s32 side);
void TeamSel_SetFormChips(s32 side);
void TeamSel_SetTeamTex(s32 side);
void TeamSel_UpdateFaceLoad(void);
void TeamSel_RequestFace(s32 side);
void TeamSel_UpdateStageLoad(void);
void TeamSel_RequestStage(void);
void TeamSel_ClipGoto(s32 flash, s32 side, s32 kind, char *label);
void TeamSel_Init(s32 section);
void TeamSel_Term(void);
void TeamSel_Draw(void);
# 13 "/tmp/bt3-af-1213-gt/src/menu/menu_e_b.c" 2
# 1 "include/menu/menu_f.h" 1



# 1 "include/menu/menu_a.h" 1
# 301 "include/menu/menu_a.h"
extern int Port_Beta8PortraitResolve(int,int,int);
# 5 "include/menu/menu_f.h" 2
# 68 "include/menu/menu_f.h"
typedef struct TsSaveCustom {
               TsItemSet set[3];
               s32 unk30[2];
} TsSaveCustom;

typedef struct TsSaveRec {
               TsItemSet items;
               s32 unk10[3];
} TsSaveRec;

typedef struct TsSave {
                 u8 unk0[0x1808];
                 TsSaveCustom custom[97];
                 TsSaveRec rec[14];
} TsSave;



void TeamSel_Update(void);
f32 TeamSel_Input(s32 *result);
s32 TeamSel_Run(s32 section);
# 14 "/tmp/bt3-af-1213-gt/src/menu/menu_e_b.c" 2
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
# 15 "/tmp/bt3-af-1213-gt/src/menu/menu_e_b.c" 2

# 1 "port/include/mod_select_catalog.h" 1

static TsCell sMsAuthored[]={
 {11,2,{11,180,243,165,0,0,0}},
 {66,2,{66,191,0,0,0,0,0}},
 {157,0,{157,0,0,0,0,0,0}},
 {156,0,{156,30,0,0,0,0,0}},
 {70,0,{70,0,0,0,0,0,0}},
 {69,0,{69,0,0,0,0,0,0}},
 {152,2,{152,168,0,0,0,0,0}},
 {151,0,{151,188,0,0,0,0,0}},
 {150,0,{150,174,16,0,0,0,0}},
 {148,0,{148,176,0,0,0,0,0}},
 {68,0,{68,32,33,0,0,0,0}},
 {154,0,{154,175,0,0,0,0,0}},
 {155,0,{155,30,0,0,0,0,0}},
 {118,2,{118,173,43,0,0,0,0}},
 {0,2,{0,231,165,6,51,0,53}},
 {22,0,{22,98,19,20,0,0,0}},
 {13,0,{13,12,0,0,0,0,0}},
 {25,0,{25,211,36,51,52,53,0}},
 {27,0,{27,211,0,0,0,0,0}},
 {26,0,{26,47,48,49,50,0,0}},
 {28,0,{28,45,48,49,50,0,0}},
 {77,2,{77,188,0,10,54,0,0}},
 {75,2,{75,174,0,0,0,0,0}},
 {73,2,{73,176,0,0,0,0,0}},
 {79,0,{79,0,0,0,0,0,0}},
 {80,2,{80,175,224,0,0,0,0}},
 {71,2,{71,228,169,0,0,0,0}},
 {29,2,{29,30,0,0,0,0,0}},
 {99,0,{99,165,2,0,0,0,0}},
 {98,0,{98,92,93,94,95,185,239}},
 {85,0,{85,198,179,0,0,0,0}},
 {84,0,{84,92,93,94,95,0,0}},
 {82,2,{82,211,189,193,0,0,0}},
 {24,0,{24,81,0,0,0,0,0}},
 {120,0,{120,127,0,0,0,0,0}},
 {90,0,{90,40,33,0,0,0,0}},
 {87,0,{87,0,0,0,0,0,0}},
 {88,0,{88,127,0,0,0,0,0}},
 {89,0,{89,32,33,0,0,0,0}},
 {86,0,{86,0,0,0,0,0,0}},
 {121,2,{121,196,0,0,0,0,0}},
 {123,2,{123,124,242,0,0,0,0}},
 {20,2,{20,165,43,94,95,0,0}},
 {12,0,{12,15,16,108,95,70,150}},
 {167,0,{167,0,0,0,0,0,0}},
 {91,6,{91,92,93,94,95,295,0}},
 {1,3,{1,232,2,108,0,0,0}},
 {96,0,{96,15,16,0,0,0,0}},
 {97,5,{97,296,297,298,299,0,0}},
 {39,2,{39,40,133,248,0,0,0}},
 {31,3,{31,32,33,0,0,0,0}},
 {125,0,{125,127,0,0,0,0,0}},
 {126,2,{126,127,0,0,0,0,0}},
 {103,0,{103,0,0,0,0,0,0}},
 {104,0,{104,160,0,0,0,0,0}},
 {159,2,{159,160,33,0,0,0,0}},
 {23,0,{23,4,5,6,0,0,0}},
 {102,0,{102,35,36,37,20,0,0}},
 {101,0,{101,18,19,21,246,0,0}},
 {100,0,{100,47,48,49,50,0,0}},
 {105,4,{105,106,107,108,50,0,0}},
 {128,0,{128,113,16,0,0,0,0}},
 {129,2,{129,130,50,0,0,0,0}},
 {41,3,{41,42,43,0,0,0,0}},
 {14,3,{14,15,16,0,0,0,0}},
 {109,0,{109,52,166,149,0,0,0}},
 {131,5,{131,132,133,248,217,122,0}},
 {153,0,{153,138,0,149,57,122,0}},
 {134,0,{134,218,59,58,62,148,0}},
 {135,2,{135,136,59,172,62,219,0}},
 {61,0,{61,180,9,169,10,0,0}},
 {55,0,{55,191,142,143,0,0,0}},
 {56,0,{56,18,19,21,0,0,0}},
 {58,2,{58,171,133,0,0,0,0}},
 {210,0,{210,0,0,0,0,0,0}},
 {111,0,{111,147,48,49,50,0,0}},
 {164,0,{111,168,48,49,50,0,0}},
 {3,5,{3,4,5,6,200,179,198}},
 {34,5,{34,35,36,237,202,201,72}},
 {17,5,{17,18,19,21,250,230,0}},
 {46,2,{46,47,142,143,0,0,0}},
 {44,2,{44,45,0,0,0,0,0}},
 {112,2,{112,113,187,204,235,205,0}},
 {164,0,{37,173,223,222,230,0,0}},
 {114,0,{114,0,0,0,0,0,0}},
 {48,3,{48,49,50,149,57,122,0}},
 {117,0,{117,153,0,0,0,0,0}},
 {51,4,{51,52,166,149,0,0,0}},
 {137,2,{137,138,206,207,62,219,0}},
 {62,2,{62,139,205,206,207,0,0}},
 {110,4,{110,53,249,172,0,0,0}},
 {7,6,{7,8,9,169,10,233,0}},
 {122,4,{122,240,236,38,224,225,226}},
 {72,2,{72,246,142,143,0,0,0}},
 {81,2,{81,243,142,143,0,0,0}},
 {74,2,{74,193,215,216,217,229,245}},
 {64,2,{64,227,0,0,0,0,0}},
 {140,4,{140,141,142,143,0,0,0}},
 {144,2,{144,201,81,74,79,99,0}},
 {76,0,{76,0,0,0,0,0,0}},
 {145,0,{145,0,0,0,0,0,0}},
 {146,2,{146,147,0,0,0,0,0}},
 {54,0,{54,0,0,0,0,0,0}},
 {59,0,{59,0,0,0,0,0,0}},
 {164,0,{161,0,0,0,0,0,0}},
 {57,0,{57,0,0,0,0,0,0}},
 {60,0,{60,0,0,0,0,0,0}},
 {163,0,{163,0,0,0,0,0,0}},
 {161,0,{161,0,0,0,0,0,0}},
 {300,0,{300,0,0,0,0,0,0}},
};

static const int sMsAuthoredStages[]={17,0,24,1,25,26,9,29,30,10,33,11,19,31,32,6,28,14,20,21,12,23,22,15,5,8,7,18,2,3,13,34,16,4,27,39,40,41,35};


static const int sMsFamily[][2]={{213,146},{247,23},{212,210},{167,22},{214,51},{215,51},{224,51},{234,51},{161,3},{163,17},{164,28},{170,34},{177,39},{178,41},{179,44},{181,45},{182,46},{183,55},{184,61},{185,61},{186,63},{187,66},{189,68},{190,71},{192,71},{194,76},{195,77},{197,80},{198,80},{199,73},{203,82},{204,84},{205,85},{206,87},{207,88},{208,90},{209,90},{242,98},{251,99},{252,100},{253,103},{254,103},{255,109},{256,109},{257,111},{258,111},{259,113},{260,118},{261,123},{262,124},{263,124},{264,129},{265,135},{266,130},{267,131},{268,134},{269,135},{270,135},{271,136},{272,140},{273,140},{274,145},{275,146},{276,146},{277,151},{278,153},{279,154},{280,155},{180,11},{191,66},{168,152},{173,118},{231,0},{188,77},{174,75},{176,73},{175,80},{228,71},{211,82},{196,121},{165,20},{232,1},{248,131},{217,131},{171,58},{200,3},{237,34},{202,34},{250,17},{166,51},{249,110},{172,110},{169,7},{233,7},{240,122},{236,122},{246,72},{243,81},{193,74},{227,64},{201,144}};
# 17 "/tmp/bt3-af-1213-gt/src/menu/menu_e_b.c" 2


# 1 "port/include/port_costume_numbers.h" 1





static void Port_CostumeNumberUvs(MFlash *movie) {
    s32 n, state;
    char plate[32];
    MFlashRef ref;
    for (n = 0; n < 8; n++) {
        MFlashUv uv = {0};
        sprintf(plate, "mc_color_plate_%d", n + 1);
        Flash_FindLabel(movie, 0, plate, &ref);
        if (ref.id < 0) continue;
        uv.x0 = (n % 2) * 64; uv.y0 = (n / 2) * 32;
        uv.x1 = uv.x0 + 64; uv.y1 = uv.y0 + 32;
        for (state = 0; state < 2; state++) {
            Flash_FindLabel(movie, plate, state ? "mc_color_text_on" : "mc_color_text_off", &ref);
            if (ref.id >= 0) Flash_ClipSetUv(movie, &ref, &uv);
        }
    }
}
# 20 "/tmp/bt3-af-1213-gt/src/menu/menu_e_b.c" 2

# 1 "include/sys/save.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/save.h" 2
# 25 "include/sys/save.h"
s32 Save_GetStoryRank(s32 chapter);
void Save_RaiseStoryRank(s32 chapter, s32 rank);
# 59 "include/sys/save.h"
typedef struct SaveSlot {
               s32 flags;
               s32 val[3];
} SaveSlot;


typedef struct SaveCustom {
               u16 item[3][8];
               s32 unk30;
               u16 level;
               u16 unk36;
} SaveCustom;
# 81 "include/sys/save.h"
typedef struct SaveRec {
               u8 unk0[0x14];
               u16 level;
               u16 unk16;
               s32 chara;
} SaveRec;

typedef struct SaveData {
                 s32 unk0;
                 s32 unk4;
                 s32 unlockFlags;
                 s32 unkC;
                 SaveSlot slot[9];
                 u8 unkA0[0x208 - 0xA0];
                 s32 unk208;
                 s32 unk20C;
                 u8 unk210[0x77C - 0x210];
                 s32 unk77C;
                 u8 unk780[0xA08 - 0x780];
                 s32 unkA08;
                 s32 unkA0C;
                 s32 unkA10;
                 u8 unkA14[0xC10 - 0xA14];
                 u64 charaBits[3];
                 u64 stageBits;
                 u32 bgmBits;
                 s32 rule[6];
                 u8 unkC4C[0x1008 - 0xC4C];
                 s32 unk1008;
                 s32 unk100C;
                 u8 unk1010[0x1208 - 0x1010];
                 s32 unk1208;
                 u8 unk120C[0x1608 - 0x120C];
                 s32 flags;
                 s32 key[2][8];
                 s32 keyEdit[2][8];
                 s32 unk168C[2];
                 s32 unk1694;
                 s32 unk1698;
                 s32 screenX;
                 s32 screenY;
                 s32 soundMode;
                 s32 bgmVolume;
                 s32 seVolume;
                 u8 unk16B0[0x1808 - 0x16B0];
                 SaveCustom custom[97];
                 SaveRec rec[14];
                 u8 item[350];
                 u8 unk3026[2];
                 s32 money;
                 u8 unk302C[0x4000 - 0x302C];
} SaveData;


typedef struct ItemFile {
               s32 unk0;
               u32 charaOffset;
               u32 itemOffset;
} ItemFile;

typedef struct ItemInfo {
               u8 unk0[0x14];
               s32 flags;
               u8 unk18[0x10];
} ItemInfo;

extern SaveData * __ptr32 __uptr gSaveData;





void Save_UnlockAll(SaveData *opt);
void Save_SetDefaults(SaveData *opt);
void Save_Stub266600(SaveData *opt);
void Save_Init(void);
void Save_AddItem(s32 idx);
void Save_AddMoney(s32 amount);
void Save_ResetRules(void);
# 22 "/tmp/bt3-af-1213-gt/src/menu/menu_e_b.c" 2

extern MTexRes *Port_MenuChip(s32 chara, s32 costume);
# 1 "include/battle/col_c.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/col_c.h" 2
# 34 "include/battle/col_c.h"
typedef struct FontGlyph {
               u16 code;
               u16 u;
               u16 v;
} FontGlyph;


typedef struct FontTex {
               s32 pixels;
               s32 clut;
               u8 unk08[0x18];
               s32 tbp;
               s32 cbp;
               u8 unk28[8];
               u64 tex0;
               s32 pixelsPtr;
               s32 clutPtr;
} FontTex;


typedef struct FontData {
               u8 unk00[0xC];
               FontTex * __ptr32 __uptr tex;
               s32 unk10;
               FontGlyph * __ptr32 __uptr glyphs;
               s32 glyphCount;
               s32 unk1C;
               s32 lineHeight;
} FontData;


typedef struct FontSlot {
               FontData * __ptr32 __uptr data;
               u32 tbp;
               s32 cbp;
               s32 unk0C;
               s32 lineHeight;
} FontSlot;


typedef struct FontCursor {
               s32 homeX;
               s32 homeY;
               s32 x;
               s32 y;
} FontCursor;

struct FontCmd;


typedef s32 (* __ptr32 __uptr FontBeginFn)(s32 vramBase);

typedef void (* __ptr32 __uptr FontTagFn)(u64 * __ptr32 __uptr *pkt, struct FontCmd *cmd, struct FontCmd *saved, s32 *x,
                          s32 *y, u16 * __ptr32 __uptr *str, s32 vramBase, s32 draw);


typedef struct FontStyle {
               f32 scaleX;
               f32 scaleY;
               f32 scale;
               u32 color;
               u32 color2;
               s32 spacingX;
               s32 spacingY;
               u32 align;
               s32 flags;
               u32 shadowMode;
               u32 shadowColor;
               u16 shadowDx;
               u16 shadowDy;
               u16 clipX0;
               u16 clipY0;
               u16 clipX1;
               u16 clipY1;
               s32 userFlags;
               FontBeginFn begin;
               FontTagFn tag;
               void * __ptr32 __uptr tagArg;
} FontStyle;


typedef struct FontCmd {
               s32 kind;
               s32 arg;
               s16 x;
               s16 y;
               s16 homeX;
               s16 digits;
               f32 scaleX;
               f32 scaleY;
               u16 spacingX;
               u16 spacingY;
               u32 color;
               u32 color2;
               u32 shadowMode;
               u32 shadowColor;
               u16 shadowDx;
               u16 shadowDy;
               u16 clipX0;
               u16 clipY0;
               u16 clipX1;
               u16 clipY1;
               s32 userFlags;
               u32 align;
               s32 flags;
               FontBeginFn begin;
               FontTagFn tag;
               s32 vramBase;
               void * __ptr32 __uptr tagArg;
} FontCmd;


s32 Font_DrawCharNow(u64 * __ptr32 __uptr *pkt, FontCmd *cmd, s32 *x, s32 *y, u16 ch);
void Font_SetBeginCallback(FontBeginFn fn);
void Font_SetTagCallback(FontTagFn fn, void *arg);
# 157 "include/battle/col_c.h"
typedef struct FontIconName {
               u16 chars[4];
               s32 len;
} FontIconName;


typedef struct FontIconDef {
               u8 tex;
               u8 size;
               u8 advance;
               u8 unk03;
               u16 frameCount;
               s8 frameTime[6];
} FontIconDef;


typedef struct FontIconEntry {
               FontIconName * __ptr32 __uptr name;
               FontIconDef * __ptr32 __uptr icon;
               f32 scale;
} FontIconEntry;


typedef struct FontIconRes {
               u8 unk00[0x10];
               FontTex * __ptr32 __uptr tex;
} FontIconRes;

struct FontTagDef;
typedef void (* __ptr32 __uptr FontTagHandler)(struct FontTagDef *def, u64 * __ptr32 __uptr *pkt, FontCmd *cmd, FontCmd *saved, s32 *x,
                               s32 *y, u16 * __ptr32 __uptr *str, s32 vramBase, s32 draw);


typedef struct FontTagDef {
               u16 * __ptr32 __uptr name;
               u16 len;
               FontTagHandler handler;
               s32 hasArg;
} FontTagDef;
# 25 "/tmp/bt3-af-1213-gt/src/menu/menu_e_b.c" 2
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
# 26 "/tmp/bt3-af-1213-gt/src/menu/menu_e_b.c" 2

extern volatile int gUiSongX, gUiSongY, gUiSongW, gUiSongH;
extern volatile int gUiSongIdx, gUiSongReady, gUiSongLit;
static s32 sPortSongNameHidden;
# 1 "port/include/plat_stages.h" 1
# 13 "port/include/plat_stages.h"
void PortStages_Init(void);
int PortStages_ImportedArena(int stage);
int PortStages_Count(void);
const char *PortStages_File(int stage);
const char *PortStages_Name(int index);


int Port_IsAddedStage(int id);
int PortStages_IsOtherWorldTournament(int id);
int PortStages_GrandTournamentIsland(void);


int PortStages_Alias(const char *rel, char *out, unsigned n);
int PortStages_Find(const char *name);


extern char gPortStageNames[128][64];
extern int gPortExtraStageCount;
extern int gPortExtraStages[128];
# 31 "/tmp/bt3-af-1213-gt/src/menu/menu_e_b.c" 2

extern volatile int gUiNameX, gUiNameY, gUiNameW, gUiNameH;
extern volatile int gUiNameIdx, gUiNameReady;
static s32 sPortStageNameHidden;
static s32 sPortStagesAdded;
static s32 sPortSongsAdded;
static s32 sPortStageRows = 6;
# 49 "/tmp/bt3-af-1213-gt/src/menu/menu_e_b.c"
static MTexRes * __ptr32 __uptr sTeamFace[2];
# 62 "/tmp/bt3-af-1213-gt/src/menu/menu_e_b.c"
TeamSel * __ptr32 __uptr gTeamSel = 0;

static int sTeamSelFaceChara[2]={-1,-1},sTeamSelFaceCostume[2]={-1,-1};
extern void TeamSel_RequestFace(s32 side);
static s32 Port_TeamSelFaceFile(s32 side){s32 cid=gTeamSel->side[side]->chara;return Port_Beta8PortraitResolve(cid,gTeamSel->side[side]->member[(gTeamSel->side[side]->cur>=0&&gTeamSel->side[side]->cur<5)?gTeamSel->side[side]->cur:0].color,(cid>=0&&cid<=160?cid:0)+0x2F9);}
extern int Port_Setting(const char*,int);
extern void Port_SettingSave(const char*,int),Port_SettingsWrite(void);
static int Port_ModSelectMusic(void){
 int id=Port_Setting("mod_select_bgm",-1),i;PortSongs_Init();
 if(id==0x18||(id>=0&&id<20))return id;
 for(i=0;i<gPortSongCount;i++)if(gPortSongOffsets[i]==id)return id;
 return gPortSongCount?gPortSongOffsets[0]:8;
}
static void Port_TeamSelPreviewBgm(void){
    s32 id=gTeamSel->bgmIds[gTeamSel->stage->bgmCursor];
    if(id==0x18) Bgm_Play(Rand_Range(9)+0x10B1E);
    else if(id!=0x19) Bgm_Play(((id) >= 0x1A && (id) < 0x1A + 256 ? 0xD48 + 73000 + ((id) - 0x1A) : 0x10B16 + (id)));
}
static int sModernStageCursor,sModernStageMusic,sModernRandomBgm,sModernPreviewReady;
static int sModernAudibleSong,sModernWantedSong,sModernMusicVolume;
static u32 sModernMusicSince;
extern unsigned long long SDL_GetTicks(void);
extern int Port_StagePreviewStep(int);
extern void Port_StagePreviewEnd(void),Port_StagePreviewCancelPending(void);
extern void Bgm_PlayEx(s32,s32,s32),Bgm_SetVolume(s32);
static void Port_LogSelectionIds(int stage,int bgm){
    if(getenv("BT3_SELECT_IDS")!=0)
        ({ __auto_type __r2l1 = (bgm); __auto_type __r2l2 = (stage); __auto_type __r2l3 = ("bt3: selection ids stage_id=%d bgm_id=%d\n"); __auto_type __r2l4 = ((__acrt_iob_func(2))); fprintf(__r2l4, __r2l3, __r2l2, __r2l1); });
}
static int Port_ModernRandomSong(void){int candidates[160],i,n=0;for(i=0;i<gTeamSel->bgmCount&&n<160;i++)if(gTeamSel->bgmIds[i]!=0x18&&gTeamSel->bgmIds[i]!=0x19)candidates[n++]=gTeamSel->bgmIds[i];return n?candidates[Rand_Range(n)]:8;}
static s32 sModernStages[192],sModernSongs[160];
static int Port_ModernStageFileId(const char *file) {
    for (int i = 0; i < gPortExtraStageCount; ++i) {
        int id = gPortExtraStages[i];
        if (!({ __auto_type __r2l5 = (file); __auto_type __r2l6 = (PortStages_File(id)); strcmp(__r2l6, __r2l5); })) return id;
    }
    return -1;
}

extern int Port_WishStageOpen(int);
static void Port_ModernStageAdd(int id, int *count) {
    if(id>=0&&!Port_WishStageOpen(id))return;
    if (id < 0 || id == 39 || id == 0x3E || id == 0x3F || *count >= 192) return;
    for (int i = 0; i < *count; ++i) if (sModernStages[i] == id) return;
    sModernStages[(*count)++] = id;
}

static void Port_ModernStageLists(void) {
 static const struct { int id; const char * __ptr32 __uptr file; } order[] = {

  {0x23}, {0}, {23}, {24}, {1}, {25}, {26}, {19}, {31}, {32},
  {9}, {29}, {30}, {40}, {10}, {22}, {11}, {12},

  {14}, {17}, {20}, {21}, {-1,"Laboratorio_Gero.unk"}, {-1,"Base_Patrulla_Roja.unk"},
  {-1,"Inside_Buu_v2.unk"}, {5}, {8}, {15}, {6}, {28},
  {4}, {27}, {-1,"Torneo_Antiguo_Dia.unk"}, {-1,"Torneo_Antiguo.unk"},
  {33}, {-1,"Other_World_Tournament.unk"},

  {7}, {-1,"King_Kai_Planet.unk"}, {2}, {3}, {13}, {34}, {16}, {41},
  {18}, {-1,"Infierno_Daima.unk"}
 };
 extern int gPortStageReplaceCount,gPortReplaceOld[16],gPortReplaceNew[16];
 int i,j,n=0;
 for (i=0;i<(int)(sizeof(order)/sizeof(order[0]));++i) {
  int id=order[i].id;
  if (order[i].file) id=Port_ModernStageFileId(order[i].file);
  else for(j=0;j<gPortStageReplaceCount;j++)if(id==gPortReplaceOld[j]){id=gPortReplaceNew[j];break;}
  Port_ModernStageAdd(id,&n);
 }
 for(i=0;i<gPortExtraStageCount;i++)Port_ModernStageAdd(gPortExtraStages[i],&n);
 gTeamSel->stageIds=sModernStages;gTeamSel->stageCount=n;sPortStageRows=(n+5)/6;sPortStagesAdded=1;


 n=0;sModernSongs[n++]=0x18;if(!gPortSongCount)for(i=0;i<20;i++)sModernSongs[n++]=i;
 for(i=0;i<gPortSongCount&&n<160;i++)sModernSongs[n++]=gPortSongOffsets[i];
 gTeamSel->bgmIds=sModernSongs;gTeamSel->bgmCount=n;sPortSongsAdded=1;
}
static void Port_ModernStageSnapshot(int active){
 MsStageView v;int i;memset(&v,0,sizeof(v));v.active=active;
 if(active){v.preview=sModernPreviewReady;v.music=sModernStageMusic;v.cursor=sModernStageCursor;v.count=gTeamSel->stageCount<192?gTeamSel->stageCount:192;v.bgmCursor=gTeamSel->stage->bgmCursor;v.bgmCount=gTeamSel->bgmCount<160?gTeamSel->bgmCount:160;v.confirmedSong=gTeamSel->bgmIds[gTeamSel->stage->bgm];v.playingSong=sModernAudibleSong;
 for(i=0;i<v.count;i++)v.stages[i]=gTeamSel->stageIds[i];for(i=0;i<v.bgmCount;i++)v.songs[i]=gTeamSel->bgmIds[i];}
 Port_ModernStagePublish(&v);
}

static int Port_ModernStageKey(const char *file) {
    u32 hash = 2166136261u;
    for (; *file; ++file) hash = (hash ^ (unsigned char)*file) * 16777619u;
    return (int)(hash & 0x7fffffffu);
}

static int Port_ModernStageRestore(int fallback) {
    int key = Port_Setting("mod_select_stage_file", -1);
    int saved = Port_Setting("mod_select_stage", fallback);
    int found = -1;
    if (key < 0 && saved == 39) saved = Port_ModernStageFileId("Infierno_Daima.unk");
    for (int i = 0; i < gTeamSel->stageCount; ++i) {
        int id = gTeamSel->stageIds[i];
        const char * __ptr32 __uptr file = PortStages_File(id);
        if (key < 0 && id == saved) return i;
        if (key >= 0 && *file && Port_ModernStageKey(file) == key) {
            if (found >= 0) return 0;
            found = i;
        }
    }
    return found >= 0 ? found : 0;
}

static int Port_ModernStageMove(Pad *p, int cursor, int count, int cols, int pageSize) {
    if (count < 1) return cursor;
    if (p->pressed & (0x00000100 | 0x00000200)) {
        int pages = (count + pageSize - 1) / pageSize;
        int page = MS_Move(cursor / pageSize, p->pressed & 0x00000100 ? -1 : 1, pages);
        int target = page * pageSize + cursor % pageSize;
        return target < count ? target : count - 1;
    }
    if (p->repeat & (0x00000080 | 0x00010000)) return MS_Move(cursor, -1, count);
    if (p->repeat & (0x00000020 | 0x00020000)) return MS_Move(cursor, 1, count);
    if (p->repeat & (0x00000010 | 0x00080000)) return MS_Move(cursor, -cols, count);
    if (p->repeat & (0x00000040 | 0x00040000)) return MS_Move(cursor, cols, count);
    return cursor;
}

static void Port_ModernMusicWant(int id, int settle) {
    sModernWantedSong = id == 0x18 ? sModernRandomBgm : id;
    sModernMusicSince = (u32)SDL_GetTicks() - (settle ? 0 : 230);
}

static void Port_ModernMusicTick(void) {
    int volume = sModernMusicVolume;
    if (sModernWantedSong != sModernAudibleSong &&
        (u32)((u32)SDL_GetTicks() - sModernMusicSince) >= 230) {
        volume = volume > 8 ? volume - 8 : 0;
        if (!volume) {
            sModernAudibleSong = sModernWantedSong;
            Bgm_PlayEx(((sModernAudibleSong) >= 0x1A && (sModernAudibleSong) < 0x1A + 256 ? 0xD48 + 73000 + ((sModernAudibleSong) - 0x1A) : 0x10B16 + (sModernAudibleSong)), 0, 0);
        }
    } else if (volume < 64) {
        volume = volume < 56 ? volume + 8 : 64;
    }
    if (volume != sModernMusicVolume) Bgm_SetVolume(volume);
    sModernMusicVolume = volume;
}

static void Port_ModernStageInput(void) {
    Pad * __ptr32 __uptr p = Port_Pad(0);
    int id;
    if (gTeamSel->flags & 0x10) return;
    if (p->pressed & 0x00008000) {
        sModernPreviewReady = 0;
        if (sModernStageMusic) {
            gTeamSel->stage->bgmCursor = gTeamSel->stage->bgm;
            Port_ModernMusicWant(gTeamSel->bgmIds[gTeamSel->stage->bgm], 0);
        }
        sModernStageMusic = !sModernStageMusic;
    } else if (sModernStageMusic) {
        int cursor = Port_ModernStageMove(p, gTeamSel->stage->bgmCursor, gTeamSel->bgmCount, 1, 10);
        id = gTeamSel->bgmIds[cursor];
        if (p->pressed & (0x00001000 | 0x00000400)) {
            gTeamSel->stage->bgmCursor = gTeamSel->stage->bgm;
            Port_ModernMusicWant(gTeamSel->bgmIds[gTeamSel->stage->bgm], 0);
            sModernStageMusic = 0;
        } else if (id != 0x19) {
            if (p->held & (0x00000010 | 0x00000040 | 0x00000080 | 0x00000020 | 0x00080000 |
                0x00040000 | 0x00010000 | 0x00020000 | 0x00000100 | 0x00000200))
                sModernMusicSince = (u32)SDL_GetTicks();
            if (cursor != gTeamSel->stage->bgmCursor) {
                gTeamSel->stage->bgmCursor = cursor;
                if (id == 0x18) sModernRandomBgm = Port_ModernRandomSong();
                Port_ModernMusicWant(id, 1);
            }
            if (p->pressed & 0x00004000) {
                gTeamSel->stage->bgm = cursor;
                Port_ModernMusicWant(id, 0);
                Port_SettingSave("mod_select_bgm", id);
                Port_SettingsWrite();
                sModernStageMusic = 0;
            }
        }
    } else {
        int cursor = Port_ModernStageMove(p, sModernStageCursor, gTeamSel->stageCount, 6, 18);
        id = gTeamSel->stageIds[cursor];
        if (id != 0x3E && id != 0x3F) {
            if (sModernStageCursor != cursor) sModernPreviewReady = 0;
            sModernStageCursor = cursor;
            gTeamSel->stage->col = cursor % 6;
            gTeamSel->stage->row = cursor / 6;
            gTeamSel->stage->stage = id;
        }
        if (p->pressed & 0x00004000) {
            const char * __ptr32 __uptr file = PortStages_File(gTeamSel->stage->stage);
            Port_SettingSave("mod_select_stage", gTeamSel->stage->stage);
            ({ __auto_type __r2l7 = (*file ? Port_ModernStageKey(file) : -1); __auto_type __r2l8 = ("mod_select_stage_file"); Port_SettingSave(__r2l8, __r2l7); });
            Port_SettingsWrite();
            gTeamSel->flags |= 8 | 0x10;
            gTeamSel->timer = 12;
        }
    }
    Port_ModernStageSnapshot(1);
}




extern s32 ChrTbl_GetCost(s32 chara);
extern s32 ChrTbl_IsRelated(s32 a, s32 b);
extern void TextBox_Init(MTextBox *box, void *text, u32 preset);
extern void TextBox_SetUnk80(MTextBox *box, s32 value);
extern void TextBox_AttachLine(MFlash *flash, MFlashRef *ref, s32 x, s32 y, s32 line, MTextBox *box);
extern void Flash_ClipSetOffset(MFlash *flash, MFlashRef *ref, s32 x, s32 y);
extern void Num_Draw(MFlash *flash, char *fmt, s32 first, s32 count, s32 value, s32 w, s32 h, s32 mode);
extern s32 ChrGrid_IsSelectable(TsCell *cells, s32 index);
extern s32 StgGrid_IsSelectable(s32 *ids, s32 index);
extern void ChrGrid_Build(s32 *outCount, TsCell *out, s32 *inCount, TsCell *in, s32 *customCount, TsCell *custom);
extern void StgGrid_ApplyUnlocks(s32 *count, s32 *ids);
extern void BgmList_ApplyUnlocks(s32 *count, s32 *ids);





typedef struct TsCommonRes {
               void * __ptr32 __uptr boot;
               u32 * __ptr32 __uptr data[3];
} TsCommonRes;
extern TsCommonRes * __ptr32 __uptr gCommonRes;



extern void ItemPanel_Init(void *data, s32 side);
extern void ItemPanel_Term(s32 side);
extern void ItemPanel_Draw(s32 side);
extern void ItemHelp_Init(void *data);
extern void ItemHelp_Term(void);
extern void ItemHelp_Draw(s32 arg);


void TeamSel_SumCost(s32 side, s32 skipCur) {
    s32 i;

    if (gTeamSel->battleType == 2) {
        gTeamSel->side[side]->cost = 0;
        for (i = 0; i < gTeamSel->side[side]->memberCount; i++) {
            if (i != gTeamSel->side[side]->cur || !skipCur) {
                gTeamSel->side[side]->cost += ChrTbl_GetCost(gTeamSel->side[side]->member[i].chara);
            }
        }
    }
}


s32 TeamSel_IsCharaFree(s32 side, s32 chara) {
    s32 ok = 1;
    s32 i;

    for (i = 0; i < gTeamSel->side[side]->memberCount; i++) {
        if (i != gTeamSel->side[side]->cur) {
            if (ChrTbl_IsRelated(chara, gTeamSel->side[side]->member[i].chara)) {
                ok = 0;
            }
        }
    }
    return ok;
}


s32 TeamSel_FitsDp(s32 side, s32 chara) {
    TeamSel * __ptr32 __uptr w = gTeamSel;

    if (w->battleType != 2) {
        return 1;
    }
    if (chara == 0xA1 || chara == 0xA3) {
        return 1;
    }
    return gTeamSel->side[side]->cost + ChrTbl_GetCost(chara) <= w->dpMax;
}


void TeamSel_RemoveMember(s32 side, s32 idx) {
    s32 i;

    memset(&gTeamSel->side[side]->member[idx], 0, sizeof(TsMember));
    gTeamSel->side[side]->member[idx].chara = -1;
    if (idx < gTeamSel->side[side]->memberCount) {
        for (i = idx; i < gTeamSel->side[side]->memberCount - 1; i++) {
            gTeamSel->side[side]->member[i] = gTeamSel->side[side]->member[i + 1];
        }
        memset(&gTeamSel->side[side]->member[gTeamSel->side[side]->memberCount - 1], 0, sizeof(TsMember));
        gTeamSel->side[side]->member[gTeamSel->side[side]->memberCount - 1].chara = -1;
    }
}


void TeamSel_SetStageChips(void) {
    s32 slot[6] = { 8, 11, 12, 13, 14, 15 };
    s32 i;

    for (i = 0; i < 6; i++) {
        s32 id = gTeamSel->stageIds[gTeamSel->stage->row * 6 + i];
        MTexRes * __ptr32 __uptr res;

        gTeamSel->stage->chip[1][i] = gTeamSel->stage->chip[0][i];
        gTeamSel->stage->chip[0][i] = id;


        {

            s32 icon = id == 0x3E ? 37 : (id == 0x3F ? 38 : (id >= 0x24 ? 1 + (id - 0x24) % 36 : id + 1));
            res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTeamSel->stagePack) + ((((u32 * __ptr32 __uptr )(gTeamSel->stagePack))[icon] >> 2) << 2));
        }



        gTeamSel->tex[41 + i] = gTeamSel->tex[slot[i]];
        gTeamSel->tex[slot[i]] = res->tex;
    }
}


void TeamSel_SetChips(s32 side) {
    s32 slot[7] = { 8, 11, 12, 13, 14, 15, 16 };
    s32 i;

    for (i = 0; i < 7; i++) {
        s32 id = gTeamSel->cells[side][gTeamSel->side[side]->member[gTeamSel->side[side]->cur].row * 7 + i].id;
        MTexRes * __ptr32 __uptr res;

        gTeamSel->side[side]->chip[1][i] = gTeamSel->side[side]->chip[0][i];
        gTeamSel->side[side]->chip[0][i] = id;
        res = Port_MenuChip(id, 0);
        if (res == 0) {
            res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTeamSel->chipPack) + ((((u32 * __ptr32 __uptr )(gTeamSel->chipPack))[id + 1] >> 2) << 2));
        }
        gTeamSel->sideTex[side][18 + i] = gTeamSel->sideTex[side][slot[i]];
        gTeamSel->sideTex[side][slot[i]] = res->tex;
    }
}


void TeamSel_SetGridFormChips(s32 side) {
    s32 slot[7] = { 8, 11, 12, 13, 14, 15, 16 };
    s32 i;

    for (i = 0; i < 7; i++) {
        s32 id;
        MTexRes * __ptr32 __uptr res;

        if (i < gTeamSel->cells[side][gTeamSel->side[side]->member[gTeamSel->side[side]->cur].col +
                                      gTeamSel->side[side]->member[gTeamSel->side[side]->cur].row * 7].formCount) {
            id = gTeamSel->cells[side][gTeamSel->side[side]->member[gTeamSel->side[side]->cur].col +
                                       gTeamSel->side[side]->member[gTeamSel->side[side]->cur].row * 7].form[i];
        } else {
            id = 0xA4;
        }
        gTeamSel->side[side]->chip[1][i] = gTeamSel->side[side]->chip[0][i];
        gTeamSel->side[side]->chip[0][i] = id;
        res = Port_MenuChip(id, 0);
        if (res == 0) {
            res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTeamSel->chipPack) + ((((u32 * __ptr32 __uptr )(gTeamSel->chipPack))[id + 1] >> 2) << 2));
        }
        gTeamSel->sideTex[side][18 + i] = gTeamSel->sideTex[side][slot[i]];
        gTeamSel->sideTex[side][slot[i]] = res->tex;
    }
}


void TeamSel_SetCustomChips(s32 side) {
    s32 slot[7] = { 8, 11, 12, 13, 14, 15, 16 };
    s32 i;

    for (i = 0; i < 7; i++) {
        s32 id = gTeamSel->custom[side][i + gTeamSel->side[side]->member[gTeamSel->side[side]->cur].customRow * 7].id;
        MTexRes * __ptr32 __uptr res;

        gTeamSel->side[side]->chip[1][i] = gTeamSel->side[side]->chip[0][i];
        gTeamSel->side[side]->chip[0][i] = id;
        res = Port_MenuChip(id, 0);
        if (res == 0) {
            res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTeamSel->chipPack) + ((((u32 * __ptr32 __uptr )(gTeamSel->chipPack))[id + 1] >> 2) << 2));
        }
        gTeamSel->sideTex[side][18 + i] = gTeamSel->sideTex[side][slot[i]];
        gTeamSel->sideTex[side][slot[i]] = res->tex;
    }
}


void TeamSel_SetFormChips(s32 side) {
    s32 slot[7] = { 8, 11, 12, 13, 14, 15, 16 };
    s32 i;

    for (i = 0; i < 7; i++) {
        s32 id;
        MTexRes * __ptr32 __uptr res;

        if (i < gTeamSel->custom[side][gTeamSel->side[side]->member[gTeamSel->side[side]->cur].customCol +
                                       gTeamSel->side[side]->member[gTeamSel->side[side]->cur].customRow * 7].formCount) {
            id = gTeamSel->custom[side][gTeamSel->side[side]->member[gTeamSel->side[side]->cur].customCol +
                                        gTeamSel->side[side]->member[gTeamSel->side[side]->cur].customRow * 7].form[i];
        } else {
            id = 0xA4;
        }
        gTeamSel->side[side]->chip[1][i] = gTeamSel->side[side]->chip[0][i];
        gTeamSel->side[side]->chip[0][i] = id;
        res = Port_MenuChip(id, 0);
        if (res == 0) {
            res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTeamSel->chipPack) + ((((u32 * __ptr32 __uptr )(gTeamSel->chipPack))[id + 1] >> 2) << 2));
        }
        gTeamSel->sideTex[side][18 + i] = gTeamSel->sideTex[side][slot[i]];
        gTeamSel->sideTex[side][slot[i]] = res->tex;
    }
}


void TeamSel_SetTeamTex(s32 side) {
    s32 slot[5] = { 1, 4, 5, 6, 7 };
    s32 i;

    if (gTeamSel->battleType == 2) {
        gTeamSel->side[side]->cost = 0;
    }
    for (i = 0; i < 5; i++) {
        gTeamSel->teamTex[side][slot[i]] = 0;
        if (i < gTeamSel->side[side]->memberCount) {
            s32 id = gTeamSel->side[side]->member[i].chara;
            MTexRes * __ptr32 __uptr res = Port_MenuChip(id, 0);

            if (res == 0) {
                res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTeamSel->chipPack) + ((((u32 * __ptr32 __uptr )(gTeamSel->chipPack))[id + 1] >> 2) << 2));
            }
            gTeamSel->teamTex[side][slot[i]] = res->tex;
            if (gTeamSel->battleType == 2) {
                gTeamSel->side[side]->cost += ChrTbl_GetCost(id);
            }
        }
    }
}


void TeamSel_UpdateFaceLoad(void) {

    s32 faceSide;
    for(faceSide=0;faceSide<2;faceSide++){
        s32 side=faceSide,cid=gTeamSel->side[side]->chara,cost=gTeamSel->side[side]->member[(gTeamSel->side[side]->cur>=0&&gTeamSel->side[side]->cur<5)?gTeamSel->side[side]->cur:0].color;
        if(gTeamSel->side[side]->flags&2){
            if(sTeamSelFaceChara[side]==cid&&sTeamSelFaceCostume[side]!=cost)TeamSel_RequestFace(side);
            sTeamSelFaceChara[side]=cid;sTeamSelFaceCostume[side]=cost;
        }
    }


    MTexRes * __ptr32 __uptr res;

    switch (gTeamSel->faceState) {
    case 5:
        if (gTeamSel->side[gTeamSel->faceSide ^ 1]->flags & 1) {
            gTeamSel->faceSide ^= 1;
        }
        gTeamSel->faceState = 6;
        break;
    case 6:
        if (gTeamSel->side[gTeamSel->faceSide]->flags & 1) {
            gTeamSel->side[gTeamSel->faceSide]->flags ^= 1;
        }
        gTeamSel->faceState = 1;
        break;
    case 1:
        File_CancelRequests();
        if (gTeamSel->side[gTeamSel->faceSide]->chara < 0) {
            gTeamSel->side[gTeamSel->faceSide]->flags |= 0x400;
            gTeamSel->side[gTeamSel->faceSide]->flags |= 2;
            if (gTeamSel->side[gTeamSel->faceSide ^ 1]->flags & 1) {
                gTeamSel->faceSide ^= 1;
                gTeamSel->faceState = 6;
            } else {
                gTeamSel->faceState = 4;
            }
        } else {

            s32 fc = gTeamSel->side[gTeamSel->faceSide]->chara;
            if (fc < 0 || fc > 160) {
                fc = 0;
            }
            ({ __auto_type __r2l9 = (gTeamSel->faceFile[gTeamSel->faceSide]); __auto_type __r2l10 = (Port_TeamSelFaceFile(gTeamSel->faceSide)); File_Request(__r2l10, __r2l9, 0x20800); });
            gTeamSel->faceState = 2;
        }
        break;
    case 2:
        if (File_UpdateRequests()) {
            gTeamSel->faceState = 3;
        }
        break;
    case 3:
        Sprite_Unpack(gTeamSel->faceFile[gTeamSel->faceSide], gTeamSel->faceRes[gTeamSel->faceSide], 0);
        res = gTeamSel->faceRes[gTeamSel->faceSide];
        Res_RelocateOffsets(&res, res, res);
        sTeamFace[gTeamSel->faceSide] = res;

        if (gTeamSel->faceSide == 0) {
            gTeamSel->tex[23] = ((res)->tex + (0) * 0x40);
        } else {
            gTeamSel->tex[22] = ((res)->tex + (0) * 0x40);
        }
        gTeamSel->side[gTeamSel->faceSide]->flags |= 2;
        if (gTeamSel->side[gTeamSel->faceSide ^ 1]->flags & 1) {
            gTeamSel->faceSide ^= 1;
            gTeamSel->faceState = 6;
        } else {
            gTeamSel->faceState = 4;
        }
        break;
    case 4:
        if (gTeamSel->stageState != 4) {
            break;
        }
        if (gTeamSel->side[0]->flags & 1) {
            gTeamSel->tex[23] = 0;
            gTeamSel->faceSide = 0;
            gTeamSel->faceState = 6;
        } else if (gTeamSel->side[1]->flags & 1) {
            gTeamSel->tex[22] = 0;
            gTeamSel->faceSide = 1;
            gTeamSel->faceState = 6;
        }
        break;
    }
}


void TeamSel_RequestFace(s32 side) {
    if (gTeamSel->side[side]->flags & 2) {
        gTeamSel->side[side]->flags ^= 2;
    } else if (gTeamSel->faceSide == side) {
        gTeamSel->faceState = 5;
    }
    if (gTeamSel->side[side]->flags & 0x400) {
        gTeamSel->side[side]->flags ^= 0x400;
    }
    gTeamSel->side[side]->flags |= 1;
}


void TeamSel_UpdateStageLoad(void) {
    MTexRes * __ptr32 __uptr res;

    switch (gTeamSel->stageState) {
    case 5:
        gTeamSel->stageState = 6;
        break;
    case 6:
        if (gTeamSel->flags & 0x20) {
            gTeamSel->flags ^= 0x20;
        }
        gTeamSel->stageState = 1;
        break;
    case 1:
        File_CancelRequests();

        ({ __auto_type __r2l11 = (gTeamSel->stageFile); __auto_type __r2l12 = ((Port_IsAddedStage(gTeamSel->stage->stage) ? 0x39D + ((gTeamSel->stage->stage) - 0x2A) : 0x39D + (gTeamSel->stage->stage))); File_Request(__r2l12, __r2l11, 0x3B800); });



        gTeamSel->stageState = 2;
        break;
    case 2:
        if (File_UpdateRequests()) {
            gTeamSel->stageState = 3;
        }
        break;
    case 3:
        Sprite_Unpack(gTeamSel->stageFile, gTeamSel->stageRes[gTeamSel->stageBuf], 0);
        res = gTeamSel->stageRes[gTeamSel->stageBuf];
        Res_RelocateOffsets(&res, res, res);
        gTeamSel->bg[0] = res;
        gTeamSel->stageBuf ^= 1;
        gTeamSel->flags |= 0x40;
        gTeamSel->stageState = 4;
        break;
    case 4:
        if (gTeamSel->faceState != 4) {
            break;
        }
        if (gTeamSel->flags & 0x20) {
            gTeamSel->stageState = 6;
        }
        break;
    }
}


void TeamSel_RequestStage(void) {
    if (gTeamSel->flags & 0x40) {
        gTeamSel->flags ^= 0x40;
    } else {
        gTeamSel->stageState = 5;
    }
    gTeamSel->flags |= 0x20;
    gTeamSel->bg[0] = gTeamSel->stageRes[gTeamSel->stageBuf];
    gTeamSel->bg[1] = gTeamSel->stageRes[gTeamSel->stageBuf ^ 1];
}


void TeamSel_ClipGoto(s32 flash, s32 side, s32 kind, char *label) {
    MFlashRef ref;
    char name[64];
    MFlash * __ptr32 __uptr f = &gTeamSel->flash[flash];

    switch (kind) {
    case 0:
        sprintf(name, "mc_chara_chip_%03d", gTeamSel->side[side]->member[gTeamSel->side[side]->cur].col);
        break;
    case 1:
        sprintf(name, "mc_chara_chip_%03d", gTeamSel->side[side]->member[gTeamSel->side[side]->cur].form);
        break;
    case 2:
        sprintf(name, "mc_custom_plate_%d", gTeamSel->side[side]->member[gTeamSel->side[side]->cur].plate + 1);
        break;
    case 5:
        sprintf(name, "mc_color_plate_%d", gTeamSel->side[side]->member[gTeamSel->side[side]->cur].color + 1);
        break;
    case 6:
        switch (gTeamSel->side[side]->cur) {
        case 5:
            sprintf(name, "mc_menu_plate");
            break;
        default:
            sprintf(name, "mc_team_%d", gTeamSel->side[side]->cur);
            break;
        }
        break;
    case 7:
        sprintf(name, "mc_chara_chip_%03d", gTeamSel->side[side]->member[gTeamSel->side[side]->cur].customCol);
        break;
    case 9:
        if (gTeamSel->stage->col == 6) {
            sprintf(name, "mc_bgm_now");
        } else {
            sprintf(name, "mc_map_chip_%02d", gTeamSel->stage->col);
        }
        break;
    case 3:
    case 10:
        return;
    case 4:
    case 8:
    default:

        break;
    }
    Flash_FindLabel(f, 0, name, &ref);
    Flash_ClipGotoLabel(f, &ref, label);
}






void TeamSel_Init(s32 section) {
    MTexRes * __ptr32 __uptr res = 0;
    s32 i;
    s32 j;

    gTeamSel = Heap_Alloc(sizeof(TeamSel), 0x20, 0, 2);
    memset(gTeamSel, 0, sizeof(TeamSel));
    sTeamFace[0] = 0;
    sTeamFace[1] = 0;
    gTeamSel->pack = (u32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gMenuArc5) + ((((u32 * __ptr32 __uptr )(gMenuArc5))[section] >> 2) << 2));
    gTeamSel->res = Sprite_Unpack(gTeamSel->pack, 0, 0);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTeamSel->res) + ((((u32 * __ptr32 __uptr )(gTeamSel->res))[47] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gTeamSel->tex[0] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTeamSel->res) + ((((u32 * __ptr32 __uptr )(gTeamSel->res))[1] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gTeamSel->tex[17] = ((res)->tex + (0) * 0x40);
    gTeamSel->tex[16] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTeamSel->res) + ((((u32 * __ptr32 __uptr )(gTeamSel->res))[2] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gTeamSel->tex[18] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTeamSel->res) + ((((u32 * __ptr32 __uptr )(gTeamSel->res))[3] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gTeamSel->tex[20] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTeamSel->res) + ((((u32 * __ptr32 __uptr )(gTeamSel->res))[4] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gTeamSel->tex[19] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTeamSel->res) + ((((u32 * __ptr32 __uptr )(gTeamSel->res))[5] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gTeamSel->tex[9] = ((res)->tex + (0) * 0x40);
    gTeamSel->tex[40] = ((res)->tex + (1) * 0x40);
    if (((TsProgress * __ptr32 __uptr )gProgress)->players == 1) {
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTeamSel->res) + ((((u32 * __ptr32 __uptr )(gTeamSel->res))[50] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
        gTeamSel->tex[10] = ((res)->tex + (0) * 0x40);
    }
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTeamSel->res) + ((((u32 * __ptr32 __uptr )(gTeamSel->res))[6] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gTeamSel->tex[39] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTeamSel->res) + ((((u32 * __ptr32 __uptr )(gTeamSel->res))[7] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gTeamSel->tex[38] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTeamSel->res) + ((((u32 * __ptr32 __uptr )(gTeamSel->res))[8] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gTeamSel->tex[2] = ((res)->tex + (1) * 0x40);
    gTeamSel->tex[4] = ((res)->tex + (2) * 0x40);
    gTeamSel->tex[5] = ((res)->tex + (4) * 0x40);
    gTeamSel->tex[6] = ((res)->tex + (3) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTeamSel->res) + ((((u32 * __ptr32 __uptr )(gTeamSel->res))[9] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gTeamSel->tex[3] = ((res)->tex + (1) * 0x40);
    gTeamSel->tex[1] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTeamSel->res) + ((((u32 * __ptr32 __uptr )(gTeamSel->res))[10] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gTeamSel->tex[21] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTeamSel->res) + ((((u32 * __ptr32 __uptr )(gTeamSel->res))[11] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gTeamSel->tex[24] = ((res)->tex + (0) * 0x40);
    gTeamSel->tex[26] = ((res)->tex + (1) * 0x40);
    gTeamSel->tex[25] = ((res)->tex + (2) * 0x40);
    gTeamSel->tex[27] = ((res)->tex + (3) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTeamSel->res) + ((((u32 * __ptr32 __uptr )(gTeamSel->res))[12] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gTeamSel->tex[47] = ((res)->tex + (0) * 0x40);
    gTeamSel->tex[48] = ((res)->tex + (1) * 0x40);
    if (((TsProgress * __ptr32 __uptr )gProgress)->battleType == 2) {
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTeamSel->res) + ((((u32 * __ptr32 __uptr )(gTeamSel->res))[13] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
        gTeamSel->tex[28] = ((res)->tex + (0) * 0x40);
        gTeamSel->tex[31] = ((res)->tex + (1) * 0x40);
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTeamSel->res) + ((((u32 * __ptr32 __uptr )(gTeamSel->res))[14] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
        gTeamSel->tex[29] = ((res)->tex + (0) * 0x40);
        gTeamSel->tex[30] = ((res)->tex + (1) * 0x40);
    }
    Flash_Create(&gTeamSel->flash[0], ((u8 * __ptr32 __uptr )(gTeamSel->res) + ((((u32 * __ptr32 __uptr )(gTeamSel->res))[15] >> 2) << 2)), gTeamSel->tex);
    Flash_Play(&gTeamSel->flash[0], 1);
    if (((TsProgress * __ptr32 __uptr )gProgress)->battleType == 2) {
        res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTeamSel->res) + ((((u32 * __ptr32 __uptr )(gTeamSel->res))[16] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
        gTeamSel->sideTex[0][9] = ((res)->tex + (2) * 0x40);
        gTeamSel->sideTex[1][9] = ((res)->tex + (2) * 0x40);
        gTeamSel->teamTex[0][2] = ((res)->tex + (2) * 0x40);
        gTeamSel->teamTex[1][2] = ((res)->tex + (2) * 0x40);
    }
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTeamSel->res) + ((((u32 * __ptr32 __uptr )(gTeamSel->res))[17] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gTeamSel->sideTex[0][0] = ((res)->tex + (0) * 0x40);
    gTeamSel->sideTex[0][2] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTeamSel->res) + ((((u32 * __ptr32 __uptr )(gTeamSel->res))[18] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gTeamSel->sideTex[1][0] = ((res)->tex + (0) * 0x40);
    gTeamSel->sideTex[1][2] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTeamSel->res) + ((((u32 * __ptr32 __uptr )(gTeamSel->res))[19] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gTeamSel->sideTex[0][1] = ((res)->tex + (1) * 0x40);
    gTeamSel->sideTex[0][4] = ((res)->tex + (2) * 0x40);
    gTeamSel->sideTex[0][5] = ((res)->tex + (4) * 0x40);
    gTeamSel->sideTex[0][6] = ((res)->tex + (3) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTeamSel->res) + ((((u32 * __ptr32 __uptr )(gTeamSel->res))[20] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gTeamSel->sideTex[1][1] = ((res)->tex + (1) * 0x40);
    gTeamSel->sideTex[1][4] = ((res)->tex + (2) * 0x40);
    gTeamSel->sideTex[1][5] = ((res)->tex + (4) * 0x40);
    gTeamSel->sideTex[1][6] = ((res)->tex + (3) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTeamSel->res) + ((((u32 * __ptr32 __uptr )(gTeamSel->res))[21] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gTeamSel->sideTex[0][7] = ((res)->tex + (0) * 0x40);
    gTeamSel->sideTex[1][7] = ((res)->tex + (0) * 0x40);
    gTeamSel->tex[7] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTeamSel->res) + ((((u32 * __ptr32 __uptr )(gTeamSel->res))[22] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gTeamSel->sideTex[0][3] = ((res)->tex + (0) * 0x40);
    gTeamSel->sideTex[1][3] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTeamSel->res) + ((((u32 * __ptr32 __uptr )(gTeamSel->res))[23] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gTeamSel->sideTex[0][10] = ((res)->tex + (0) * 0x40);
    gTeamSel->sideTex[0][17] = ((res)->tex + (1) * 0x40);
    gTeamSel->sideTex[1][10] = ((res)->tex + (0) * 0x40);
    gTeamSel->sideTex[1][17] = ((res)->tex + (1) * 0x40);
    gTeamSel->plateTex[0][4] = ((res)->tex + (1) * 0x40);
    gTeamSel->plateTex[1][4] = ((res)->tex + (1) * 0x40);
    gTeamSel->teamTex[0][3] = ((res)->tex + (0) * 0x40);
    gTeamSel->teamTex[1][3] = ((res)->tex + (0) * 0x40);
    Flash_Create(&gTeamSel->flash[3], ((u8 * __ptr32 __uptr )(gTeamSel->res) + ((((u32 * __ptr32 __uptr )(gTeamSel->res))[24] >> 2) << 2)), gTeamSel->sideTex[0]);
    Flash_Play(&gTeamSel->flash[3], 1);
    Flash_Create(&gTeamSel->flash[4], ((u8 * __ptr32 __uptr )(gTeamSel->res) + ((((u32 * __ptr32 __uptr )(gTeamSel->res))[25] >> 2) << 2)), gTeamSel->sideTex[1]);
    Flash_Play(&gTeamSel->flash[4], 1);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTeamSel->res) + ((((u32 * __ptr32 __uptr )(gTeamSel->res))[48] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gTeamSel->plateTex[0][9] = ((res)->tex + (0) * 0x40);
    gTeamSel->plateTex[0][0] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTeamSel->res) + ((((u32 * __ptr32 __uptr )(gTeamSel->res))[49] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gTeamSel->plateTex[1][9] = ((res)->tex + (0) * 0x40);
    gTeamSel->plateTex[1][0] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTeamSel->res) + ((((u32 * __ptr32 __uptr )(gTeamSel->res))[26] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gTeamSel->plateTex[0][7] = ((res)->tex + (0) * 0x40);
    gTeamSel->plateTex[0][3] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTeamSel->res) + ((((u32 * __ptr32 __uptr )(gTeamSel->res))[27] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gTeamSel->plateTex[1][7] = ((res)->tex + (0) * 0x40);
    gTeamSel->plateTex[1][3] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTeamSel->res) + ((((u32 * __ptr32 __uptr )(gTeamSel->res))[28] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gTeamSel->plateTex[0][2] = ((res)->tex + (0) * 0x40);
    gTeamSel->plateTex[0][5] = ((res)->tex + (1) * 0x40);
    gTeamSel->plateTex[1][2] = ((res)->tex + (0) * 0x40);
    gTeamSel->plateTex[1][5] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTeamSel->res) + ((((u32 * __ptr32 __uptr )(gTeamSel->res))[29] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gTeamSel->plateTex[0][6] = ((res)->tex + (0) * 0x40);
    gTeamSel->plateTex[0][8] = ((res)->tex + (1) * 0x40);
    gTeamSel->plateTex[1][6] = ((res)->tex + (0) * 0x40);
    gTeamSel->plateTex[1][8] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTeamSel->res) + ((((u32 * __ptr32 __uptr )(gTeamSel->res))[30] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gTeamSel->plateTex[0][10] = ((res)->tex + (0) * 0x40);
    gTeamSel->plateTex[0][1] = ((res)->tex + (1) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTeamSel->res) + ((((u32 * __ptr32 __uptr )(gTeamSel->res))[31] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gTeamSel->plateTex[1][10] = ((res)->tex + (0) * 0x40);
    gTeamSel->plateTex[1][1] = ((res)->tex + (1) * 0x40);
    Flash_Create(&gTeamSel->flash[5], ((u8 * __ptr32 __uptr )(gTeamSel->res) + ((((u32 * __ptr32 __uptr )(gTeamSel->res))[32] >> 2) << 2)), gTeamSel->plateTex[0]);
    Flash_Play(&gTeamSel->flash[5], 1);
    Flash_Create(&gTeamSel->flash[6], ((u8 * __ptr32 __uptr )(gTeamSel->res) + ((((u32 * __ptr32 __uptr )(gTeamSel->res))[33] >> 2) << 2)), gTeamSel->plateTex[1]);
    Flash_Play(&gTeamSel->flash[6], 1);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTeamSel->res) + ((((u32 * __ptr32 __uptr )(gTeamSel->res))[34] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gTeamSel->teamTex[0][0] = ((res)->tex + (0) * 0x40);
    gTeamSel->teamTex[1][0] = ((res)->tex + (0) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTeamSel->res) + ((((u32 * __ptr32 __uptr )(gTeamSel->res))[35] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gTeamSel->teamTex[0][8] = ((res)->tex + (0) * 0x40);
    gTeamSel->teamTex[0][11] = ((res)->tex + (1) * 0x40);
    gTeamSel->teamTex[0][10] = ((res)->tex + (2) * 0x40);
    gTeamSel->teamTex[1][8] = ((res)->tex + (0) * 0x40);
    gTeamSel->teamTex[1][11] = ((res)->tex + (1) * 0x40);
    gTeamSel->teamTex[1][10] = ((res)->tex + (2) * 0x40);
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTeamSel->res) + ((((u32 * __ptr32 __uptr )(gTeamSel->res))[36] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    gTeamSel->teamTex[0][9] = ((res)->tex + (0) * 0x40);
    gTeamSel->teamTex[0][12] = ((res)->tex + (1) * 0x40);
    gTeamSel->teamTex[1][9] = ((res)->tex + (0) * 0x40);
    gTeamSel->teamTex[1][12] = ((res)->tex + (1) * 0x40);
    Flash_Create(&gTeamSel->flash[1], ((u8 * __ptr32 __uptr )(gTeamSel->res) + ((((u32 * __ptr32 __uptr )(gTeamSel->res))[37] >> 2) << 2)), gTeamSel->teamTex[0]);
    Flash_Play(&gTeamSel->flash[1], 1);
    Flash_Create(&gTeamSel->flash[2], ((u8 * __ptr32 __uptr )(gTeamSel->res) + ((((u32 * __ptr32 __uptr )(gTeamSel->res))[38] >> 2) << 2)), gTeamSel->teamTex[1]);
    Flash_Play(&gTeamSel->flash[2], 1);
    {
        void * __ptr32 __uptr panel = ((u8 * __ptr32 __uptr )(gTeamSel->res) + ((((u32 * __ptr32 __uptr )(gTeamSel->res))[53] >> 2) << 2));

        ItemPanel_Init(panel, 0);
        ItemPanel_Init(panel, 1);
    }
    ItemHelp_Init(((u8 * __ptr32 __uptr )(gTeamSel->res) + ((((u32 * __ptr32 __uptr )(gTeamSel->res))[51] >> 2) << 2)));
    res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTeamSel->res) + ((((u32 * __ptr32 __uptr )(gTeamSel->res))[55] >> 2) << 2)); Res_RelocateOffsets(&res, res, res);
    IconWin_Init(((u8 * __ptr32 __uptr )(gTeamSel->res) + ((((u32 * __ptr32 __uptr )(gTeamSel->res))[54] >> 2) << 2)), res);
    gTeamSel->unk3EA0 = ((u8 * __ptr32 __uptr )(gCommonRes->data[2]) + ((((u32 * __ptr32 __uptr )(gCommonRes->data[2]))[2] >> 2) << 2));
    gTeamSel->nameText = ((u8 * __ptr32 __uptr )(gTeamSel->res) + ((((u32 * __ptr32 __uptr )(gTeamSel->res))[43] >> 2) << 2));
    gTeamSel->formText = ((u8 * __ptr32 __uptr )(gTeamSel->res) + ((((u32 * __ptr32 __uptr )(gTeamSel->res))[44] >> 2) << 2));

        Port_TextPatch(gTeamSel->nameText,213,"Oceanus Shenron");
        Port_TextPatch(gTeamSel->nameText,245,"Oceanus Shenron (Dragon)");
        Port_TextPatch(gTeamSel->nameText,247,"Gokoro");
        Port_TextPatch(gTeamSel->formText,213,"3.5B");
        Port_TextPatch(gTeamSel->formText,245,"7B");
    Port_Beta8PatchPowerText(gTeamSel->formText);
    Port_Beta8PatchDragonNames(gTeamSel->nameText);


    {

        extern void Port_TextPatch(void *section, int line, const char *name);
        Port_TextPatch(gTeamSel->nameText, 210, "Spopovich");
        Port_TextPatch(gTeamSel->nameText, 212, "Yamu");
        Port_TextPatch(gTeamSel->nameText, 214, "Gokhan");
        Port_TextPatch(gTeamSel->nameText, 215, "Vegetto GT");
        Port_TextPatch(gTeamSel->formText, 210, "180");
        Port_TextPatch(gTeamSel->formText, 212, "200");
        Port_TextPatch(gTeamSel->formText, 51, "100.000M");
        Port_TextPatch(gTeamSel->formText, 214, "120.000M");
        Port_TextPatch(gTeamSel->formText, 215, "20B");
        Port_TextPatch(gTeamSel->formText, 29, "18K-18K-24K-30K-18K");
        Port_TextPatch(gTeamSel->nameText, 216, "Gokhan Super Saiyajin");
        Port_TextPatch(gTeamSel->nameText, 218, "Gokhan Super Saiyajin 2");
        Port_TextPatch(gTeamSel->nameText, 219, "Gokhan Super Saiyajin 3");
        Port_TextPatch(gTeamSel->nameText, 220, "Vegetto GT Super Saiyajin");
        Port_TextPatch(gTeamSel->nameText, 221, "Vegetto GT Super Saiyajin 2");
        Port_TextPatch(gTeamSel->nameText, 222, "Vegetto GT Super Saiyajin 3");
        Port_TextPatch(gTeamSel->nameText, 223, "Vegetto GT Super Saiyajin 4");
        Port_TextPatch(gTeamSel->formText, 216, "6B");
        Port_TextPatch(gTeamSel->formText, 218, "48B");
        Port_TextPatch(gTeamSel->formText, 219, "120B");
        Port_TextPatch(gTeamSel->formText, 220, "1.000B");
        Port_TextPatch(gTeamSel->formText, 221, "2.000B");
        Port_TextPatch(gTeamSel->formText, 222, "8.000B");
        Port_TextPatch(gTeamSel->formText, 223, "80.000B");
        Port_TextPatch(gTeamSel->nameText, 224, "Gogetto");
        Port_TextPatch(gTeamSel->nameText, 225, "Gogetto SSJ");
        Port_TextPatch(gTeamSel->nameText, 226, "Gogetto SSJ2");
        Port_TextPatch(gTeamSel->nameText, 229, "Gogetto SSJ3");
        Port_TextPatch(gTeamSel->nameText, 230, "Gogetto SSJ4");
        Port_TextPatch(gTeamSel->nameText, 234, "Gogetto Potara");
        Port_TextPatch(gTeamSel->nameText, 235, "Gogetto Potara SSJ");
        Port_TextPatch(gTeamSel->nameText, 238, "Gogetto Potara SSJ2");
        Port_TextPatch(gTeamSel->nameText, 239, "Gogetto Potara SSJ3");
        Port_TextPatch(gTeamSel->nameText, 241, "Gogetto Potara SSJ4");
        Port_TextPatch(gTeamSel->nameText, 244, "Vegeta Explorador SSJ4");
        Port_TextPatch(gTeamSel->formText, 224, "58B");
        Port_TextPatch(gTeamSel->formText, 225, "2.900B");
        Port_TextPatch(gTeamSel->formText, 226, "5.800B");
        Port_TextPatch(gTeamSel->formText, 229, "23.200B");
        Port_TextPatch(gTeamSel->formText, 230, "232.000B");
        Port_TextPatch(gTeamSel->formText, 234, "116B");
        Port_TextPatch(gTeamSel->formText, 235, "5.800B");
        Port_TextPatch(gTeamSel->formText, 238, "11.600B");
        Port_TextPatch(gTeamSel->formText, 239, "46.400B");
        Port_TextPatch(gTeamSel->formText, 241, "464.000B");
        Port_TextPatch(gTeamSel->formText, 244, "320M");
    }

    gTeamSel->chipPack = (u32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTeamSel->res) + ((((u32 * __ptr32 __uptr )(gTeamSel->res))[45] >> 2) << 2));
    {


        s32 n = (s32)gTeamSel->chipPack[0];
        if (n < 0 || n > 1024) {
            n = 165;
        }
        for (i = 0; i < n; i++) {
            res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTeamSel->chipPack) + ((((u32 * __ptr32 __uptr )(gTeamSel->chipPack))[i + 1] >> 2) << 2));
            Res_RelocateOffsets(&res, res, res);
        }
    }
    gTeamSel->stagePack = (u32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTeamSel->res) + ((((u32 * __ptr32 __uptr )(gTeamSel->res))[46] >> 2) << 2));
    {

        s32 n = (s32)gTeamSel->stagePack[0];
        if (n < 0 || n > 1024) {
            n = 38;
        }
        for (i = 0; i < n; i++) {
            res = (MTexRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )(gTeamSel->stagePack) + ((((u32 * __ptr32 __uptr )(gTeamSel->stagePack))[i + 1] >> 2) << 2));
            Res_RelocateOffsets(&res, res, res);
        }
    }
    gTeamSel->stageIds = (s32 * __ptr32 __uptr )(((u8 * __ptr32 __uptr )(gTeamSel->res) + ((((u32 * __ptr32 __uptr )(gTeamSel->res))[39] >> 2) << 2)) + 0x10);
    gTeamSel->stageCount = (*(s32 * __ptr32 __uptr )(((((u32 * __ptr32 __uptr )(gTeamSel->res))[39] >> 2) << 2) + (u32)(gTeamSel->res)));
    StgGrid_ApplyUnlocks(&gTeamSel->stageCount, gTeamSel->stageIds);

    {




        extern int gPortStageReplaceCount, gPortReplaceOld[16], gPortReplaceNew[16];
        extern int Port_NetSession(void);
        static s32 sAllIds[192];
        s32 extra = Port_NetSession() ? 0 : gPortExtraStageCount;
        s32 swaps = Port_NetSession() ? 0 : gPortStageReplaceCount;
        s32 n = gTeamSel->stageCount, k, r;
        sPortStageRows = 6;
        sPortStagesAdded = extra > 0 || swaps > 0;
        if (extra > 0 || swaps > 0) {
            if (n > 128) {
                n = 128;
            }
            for (k = 0; k < 192; k++) {
                sAllIds[k] = k < n ? gTeamSel->stageIds[k] : 0x3F;
            }
            for (k = 0; k < extra && n < 192; k++) {
                sAllIds[n++] = (s32)gPortExtraStages[k];
            }
            for (r = 0; r < swaps; r++) {
                for (k = 0; k < n; k++) {
                    if (sAllIds[k] == gPortReplaceOld[r]) {
                        sAllIds[k] = (s32)gPortReplaceNew[r];
                        break;
                    }
                }
            }
            gTeamSel->stageIds = sAllIds;
            gTeamSel->stageCount = n;
            sPortStageRows = (n + 6 - 1) / 6;
            if (sPortStageRows < 6) {
                sPortStageRows = 6;
            }
        }
    }

    gTeamSel->bgmIds = (s32 * __ptr32 __uptr )(((u8 * __ptr32 __uptr )(gTeamSel->res) + ((((u32 * __ptr32 __uptr )(gTeamSel->res))[56] >> 2) << 2)) + 0x10);
    gTeamSel->bgmCount = (*(s32 * __ptr32 __uptr )(((((u32 * __ptr32 __uptr )(gTeamSel->res))[56] >> 2) << 2) + (u32)(gTeamSel->res)));
    BgmList_ApplyUnlocks(&gTeamSel->bgmCount, gTeamSel->bgmIds);

    gTeamSel->bgmCount -= 4;
    gTeamSel->bgmIds[gTeamSel->bgmCount - 1] = 0x18;

    {




        extern int Port_NetSession(void);
        extern void Port_NameFontSheets(int stage, int song, int songLit);
        s32 added;
        PortSongs_Refresh();
        added = Port_NetSession() ? 0 : gPortSongCount;
        sPortSongsAdded = 0;
        Port_NameFontSheets((int)(u32)gTeamSel->tex[39], (int)(u32)gTeamSel->tex[19], (int)(u32)gTeamSel->tex[20]);
        if (added > 0) {
            static s32 sBgmIds[160];
            s32 n = gTeamSel->bgmCount, k, last = gTeamSel->bgmIds[n - 1];
            if (n > 128) {
                n = 128;
            }
            if (added > 256) {
                added = 256;
            }
            for (k = 0; k < n - 1; k++) {
                sBgmIds[k] = gTeamSel->bgmIds[k];
            }
            for (k = 0; k < added; k++) {
                sBgmIds[n - 1 + k] = gPortSongOffsets[k];
            }
            n = n - 1 + added + 1;
            sBgmIds[n - 1] = last;
            gTeamSel->bgmIds = sBgmIds;
            gTeamSel->bgmCount = n;
            sPortSongsAdded = 1;
        }
    }

    gTeamSel->cells[0] = (TsCell * __ptr32 __uptr )(((u8 * __ptr32 __uptr )(gTeamSel->res) + ((((u32 * __ptr32 __uptr )(gTeamSel->res))[42] >> 2) << 2)) + 0x10);
    gTeamSel->masterCount[0] = (*(s32 * __ptr32 __uptr )(((((u32 * __ptr32 __uptr )(gTeamSel->res))[42] >> 2) << 2) + (u32)(gTeamSel->res)));
    gTeamSel->cells[1] = gTeamSel->cells[0];
    gTeamSel->masterCount[1] = gTeamSel->masterCount[0];
    for (i = 0; i < 2; i++) {
        s32 cols = 7;

        ChrGrid_Build(&gTeamSel->cellCount[i], gTeamSel->grid[i], &gTeamSel->masterCount[i], gTeamSel->cells[i],
                      &gTeamSel->customCount[i], gTeamSel->custom[i]);
        gTeamSel->masterCount[i] = gTeamSel->cellCount[i];
        gTeamSel->cells[i] = gTeamSel->grid[i];
        gTeamSel->rows[i] = gTeamSel->masterCount[i] / cols;
        if (gTeamSel->masterCount[i] % cols) {
            gTeamSel->rows[i]++;
        }
    }
    gTeamSel->faceFile[0] = Heap_Alloc(0x20800, 0x40, 0, 2);
    gTeamSel->faceFile[1] = Heap_Alloc(0x20800, 0x40, 0, 2);
    gTeamSel->faceRes[0] = Heap_Alloc(0x20800, 0x20, 0, 2);
    gTeamSel->faceRes[1] = Heap_Alloc(0x20800, 0x20, 0, 2);
    gTeamSel->stageFile = Heap_Alloc(0x3B800, 0x40, 0, 2);
    gTeamSel->stageRes[0] = Heap_Alloc(0x43000, 0x20, 0, 2);
    gTeamSel->stageRes[1] = Heap_Alloc(0x43000, 0x20, 0, 2);
    gTeamSel->side[0] = &gTeamSel->sideData[0];
    gTeamSel->side[1] = &gTeamSel->sideData[1];
    gTeamSel->stage = &gTeamSel->stageData;
    *(TsTeam * __ptr32 __uptr )gTeamSel->side[0] = ((TsProgress * __ptr32 __uptr )gProgress)->team[0];
    *(TsTeam * __ptr32 __uptr )gTeamSel->side[1] = ((TsProgress * __ptr32 __uptr )gProgress)->team[1];
    gTeamSel->players = ((TsProgress * __ptr32 __uptr )gProgress)->players;
    gTeamSel->battleType = ((TsProgress * __ptr32 __uptr )gProgress)->battleType;
    gTeamSel->dpLevel = ((TsProgress * __ptr32 __uptr )gProgress)->dpLevel;
    {

        s32 cols = 6;
        s32 rows = 6;

        gTeamSel->stage->col = ((TsProgress * __ptr32 __uptr )gProgress)->stageCell % cols;
        gTeamSel->stage->row = ((TsProgress * __ptr32 __uptr )gProgress)->stageCell / rows;
    }
    for (i = 0; i < gTeamSel->bgmCount; i++) {
        if (gTeamSel->bgmIds[i] == ((TsProgress * __ptr32 __uptr )gProgress)->bgm) {
            gTeamSel->stage->bgmCursor = i;
        }
    }
    gTeamSel->faceState = 4;
    if (gTeamSel->battleType == 2) {
        switch (gTeamSel->dpLevel) {
        case 0:
            gTeamSel->dpMax = 10;
            break;
        case 1:
            gTeamSel->dpMax = 15;
            break;
        case 2:
            gTeamSel->dpMax = 20;
            break;
        }
    }

    for (i = 0; i < 2; i++) {
        for (j = 0; j < 5; j++) {
            if (!ChrGrid_IsSelectable(gTeamSel->cells[i], gTeamSel->side[i]->member[j].col +
                                                           gTeamSel->side[i]->member[j].row * 7)) {
                memset(&gTeamSel->side[i]->member[j], 0, sizeof(TsMember));
                gTeamSel->side[i]->member[j].col = i;
                ((TsProgress * __ptr32 __uptr )gProgress)->team[i].member[j] = gTeamSel->side[i]->member[j];
            }
        }
    }
    if (!StgGrid_IsSelectable(gTeamSel->stageIds, ((TsProgress * __ptr32 __uptr )gProgress)->stageCell)) {
        ((TsProgress * __ptr32 __uptr )gProgress)->stageCell = 0;
        gTeamSel->stage->col = 0;
        gTeamSel->stage->row = 0;
    }
    TeamSel_SetChips(0);
    TeamSel_SetChips(1);
    TeamSel_SetStageChips();
    gTeamSel->side[0]->chara = gTeamSel->side[0]->chip[0][gTeamSel->side[0]->member[gTeamSel->side[0]->cur].col];
    gTeamSel->side[1]->chara = gTeamSel->side[1]->chip[0][gTeamSel->side[1]->member[gTeamSel->side[1]->cur].col];
    gTeamSel->stage->stage = gTeamSel->stageIds[gTeamSel->stage->row * 6 + gTeamSel->stage->col];
    gTeamSel->stage->bgm = gTeamSel->stage->bgmCursor;
    for (i = 0; i < 2; i++) {
        for (j = 0; j < 5; j++) {
            gTeamSel->side[i]->member[j].chara = -1;
        }
    }
    for (i = 0; i < 2; i++) {
        ({ __auto_type __r2l13 = (gTeamSel->faceFile[i]); __auto_type __r2l14 = (Port_TeamSelFaceFile(i)); File_LoadSync(__r2l14, __r2l13, 0x20800); });
        Sprite_Unpack(gTeamSel->faceFile[i], gTeamSel->faceRes[i], 0);
        res = gTeamSel->faceRes[i];
        Res_RelocateOffsets(&res, res, res);
        gTeamSel->tex[i ? 22 : 23] = ((res)->tex + (0) * 0x40);
        gTeamSel->side[i]->flags |= 2;
    }

    gTeamSel->stageState = 4;
    if (!Port_ModSelectEnabled())

    {

        ({ __auto_type __r2l15 = (gTeamSel->stageFile); __auto_type __r2l16 = ((Port_IsAddedStage(gTeamSel->stage->stage) ? 0x39D + ((gTeamSel->stage->stage) - 0x2A) : 0x39D + (gTeamSel->stage->stage))); File_LoadSync(__r2l16, __r2l15, 0x3B800); });



        Sprite_Unpack(gTeamSel->stageFile, gTeamSel->stageRes[gTeamSel->stageBuf], 0);
        res = gTeamSel->stageRes[gTeamSel->stageBuf];
        Res_RelocateOffsets(&res, res, res);
        gTeamSel->bg[0] = res;
        gTeamSel->bg[1] = res;
        gTeamSel->stageState = 4;
        gTeamSel->flags |= 0x40;
        gTeamSel->bgAlpha[0] = 0x80;
        gTeamSel->bgAlpha[1] = 0;
        gTeamSel->stageBuf = 1;
    }
    if (gTeamSel->bgmIds[gTeamSel->stage->bgm] == 0x18) {
        Bgm_Play(Rand_Range(9) + 0x10B1E);
    } else {

        Bgm_Play(((gTeamSel->bgmIds[gTeamSel->stage->bgm]) >= 0x1A && (gTeamSel->bgmIds[gTeamSel->stage->bgm]) < 0x1A + 256 ? 0xD48 + 73000 + ((gTeamSel->bgmIds[gTeamSel->stage->bgm]) - 0x1A) : 0x10B16 + (gTeamSel->bgmIds[gTeamSel->stage->bgm])));



    }
    for (i = 0; i < 2; i++) {
        TextBox_Init(&gTeamSel->nameBox[i], gTeamSel->nameText, i + 1);
        TextBox_SetUnk80(&gTeamSel->nameBox[i], 1);
        TextBox_Init(&gTeamSel->formBox[i], gTeamSel->formText, i + 3);
        TextBox_SetUnk80(&gTeamSel->formBox[i], 1);
    }
}


void TeamSel_Term(void) {
    s32 i;


    gUiSongIdx = -1;
    gUiNameIdx = -1;

    IconWin_Term();
    ItemHelp_Term();
    ItemPanel_Term(1);
    ItemPanel_Term(0);
    for (i = 0; i < 7; i++) {
        Flash_Destroy(&gTeamSel->flash[i]);
    }
    if (gTeamSel->stageRes[1] != 0) {
        Heap_Free(gTeamSel->stageRes[1]);
        gTeamSel->stageRes[1] = 0;
    }
    if (gTeamSel->stageRes[0] != 0) {
        Heap_Free(gTeamSel->stageRes[0]);
        gTeamSel->stageRes[0] = 0;
    }
    if (gTeamSel->stageFile != 0) {
        Heap_Free(gTeamSel->stageFile);
        gTeamSel->stageFile = 0;
    }
    if (gTeamSel->faceRes[1] != 0) {
        Heap_Free(gTeamSel->faceRes[1]);
        gTeamSel->faceRes[1] = 0;
    }
    if (gTeamSel->faceRes[0] != 0) {
        Heap_Free(gTeamSel->faceRes[0]);
        gTeamSel->faceRes[0] = 0;
    }
    if (gTeamSel->faceFile[1] != 0) {
        Heap_Free(gTeamSel->faceFile[1]);
        gTeamSel->faceFile[1] = 0;
    }
    if (gTeamSel->faceFile[0] != 0) {
        Heap_Free(gTeamSel->faceFile[0]);
        gTeamSel->faceFile[0] = 0;
    }
    if (gTeamSel->res != 0) {
        Heap_Free(gTeamSel->res);
        gTeamSel->res = 0;
    }
    if (gTeamSel != 0) {
        Heap_Free(gTeamSel);
        gTeamSel = 0;
    }
}


void TeamSel_Draw(void) {
    MFlashRef ref;
    MFlashUv uv;
    char name[64];
    char name2[64];
    s32 i;
    s32 j;
    MFlash * __ptr32 __uptr flash;
    s32 chara;
    s32 cost;

    for (i = 0; i < 2; i++) {
        if (gTeamSel->flags & 0x40) {
            switch (i) {
            case 0:
                gTeamSel->bgAlpha[i] += 5;
                if (gTeamSel->bgAlpha[i] >= 0x80) {
                    gTeamSel->bgAlpha[i] = 0x80;
                }
                break;
            case 1:
                gTeamSel->bgAlpha[i] -= 5;
                if (gTeamSel->bgAlpha[i] < 0) {
                    gTeamSel->bgAlpha[i] = 0;
                }
                break;
            }
        } else {

            if (i == 0) {
                gTeamSel->bgAlpha[i] = 0;
                continue;
            } else if (i == 1) {
                gTeamSel->bgAlpha[i] = 0x80;
            }
        }
        Sprite_DrawPicture(gTeamSel->bg[i], 0, 0, gTeamSel->bgAlpha[i]);
    }
    flash = &gTeamSel->flash[0];
    for (i = 0; i < 2; i++) {
        Flash_FindLabel(flash, 0, i ? "mc_face_mask_r" : "mc_face_mask_l", &ref);
        if (gTeamSel->faceMask != 0) {
            Flash_ClipSetFlags(flash, &ref, 0x102, 1);
        } else {
            Flash_ClipSetFlags(flash, &ref, 0x102, 0);
        }
        if ((gTeamSel->side[i]->flags & (0x400 | 2)) == 2) {
            gTeamSel->faceAlpha[i] += 0x999999p-27f;
            if (gTeamSel->faceAlpha[i] >= 0x800000p-23f) {
                gTeamSel->faceAlpha[i] = 0x800000p-23f;
            }
        } else {
            gTeamSel->faceAlpha[i] = 0x0p0f;
        }
        Flash_FindLabel(flash, 0, i ? "mc_single_chara_r" : "mc_single_chara_l", &ref);
        Flash_ClipSetAlpha(flash, &ref, gTeamSel->faceAlpha[i]);
        Flash_ClipSetFlags(flash, &ref, 0x80, (u8)gTeamSel->faceMask);
        Flash_FindLabel(flash, 0, i ? "mc_name_text_r" : "mc_name_text_l", &ref);
        TextBox_AttachLine(flash, &ref, 0, 0, gTeamSel->side[i]->chara, &gTeamSel->nameBox[i]);
        Flash_FindLabel(flash, 0, i ? "mc_form_text_r" : "mc_form_text_l", &ref);

        {
            extern int Port_CharaPowerText(int, int, unsigned short *, int);
            extern void TextBox_AttachString(MFlash *, MFlashRef *, s32, s32, u16 *, MTextBox *);
            static u16 power[2][48];
            if (Port_CharaPowerText(gTeamSel->side[i]->chara, gTeamSel->side[i]->member[(gTeamSel->side[i]->cur >= 0 && gTeamSel->side[i]->cur < 5) ? gTeamSel->side[i]->cur : 0].color, power[i], 48))
                TextBox_AttachString(flash, &ref, 0, 0, power[i], &gTeamSel->formBox[i]);
            else

            TextBox_AttachLine(flash, &ref, 0, 0, gTeamSel->side[i]->chara, &gTeamSel->formBox[i]);

        }

    }
    uv.x0 = 0;
    uv.x1 = 0x200;

    gUiNameIdx = -1;
    Flash_FindLabel(flash, 0, "mc_map_name", &ref);
    {


        extern void Flash_ClipGetPos(MFlash *flash, MFlashRef *ref, s32 *x, s32 *y);
        s32 nameId = gTeamSel->stage->stage;

        if (nameId >= 0x24) {
            s32 nx = 0, ny = 0, idx = nameId - 0x24;
            Flash_ClipSetFlags(flash, &ref, 2, 0);
            sPortStageNameHidden = 1;
            Flash_ClipGetPos(flash, &ref, &nx, &ny);
            if (ref.id >= 0 && idx >= 0 && idx < gPortExtraStageCount) {
                if (gUiNameReady) {
                    gUiNameX = nx + 64;
                    gUiNameY = ny + 14;
                    gUiNameW = 0x180;
                    gUiNameH = 0x30;
                    gUiNameIdx = idx;
                } else {
                    extern void Font_PrintAsciiAt(s32 x, s32 y, char *str);
                    extern s32 Font_GetGlyphHeight(void);
                    extern FontStyle gFontStyle;
                    FontStyle saved = gFontStyle;
                    gFontStyle.align = 1;
                    gFontStyle.color = 0xFFFFFFFF;
                    gFontStyle.shadowMode = 1;
                    gFontStyle.shadowColor = 0xC0000000;
                    gFontStyle.shadowDx = 1;
                    gFontStyle.shadowDy = 1;
                    ({ __auto_type __r2l17 = (gPortStageNames[idx]); __auto_type __r2l18 = (ny + (0x40 - Font_GetGlyphHeight()) / 2); __auto_type __r2l19 = (nx + 0x100); Font_PrintAsciiAt(__r2l19, __r2l18, __r2l17); });
                    gFontStyle = saved;
                }
            }
        } else {
            uv.y0 = (nameId % 4) * 0x40;
            uv.y1 = uv.y0 + 0x40;
            uv.unk10 = nameId / 4;
            Flash_ClipSetUv(flash, &ref, &uv);
            Flash_ClipSetTex(flash, &ref, uv.unk10);
            if (sPortStageNameHidden) {
                Flash_ClipSetFlags(flash, &ref, 2, 1);
                sPortStageNameHidden = 0;
            }
        }
    }
# 1376 "/tmp/bt3-af-1213-gt/src/menu/menu_e_b.c"
    if (gTeamSel->battleType == 2) {
        for (i = 0; i < 2; i++) {
            uv.x0 = (gTeamSel->dpLevel % 2) * 0x40;
            uv.y0 = (gTeamSel->dpLevel / 2) * 0x20;
            uv.x1 = uv.x0 + 0x40;
            uv.y1 = uv.y0 + 0x20;
            Flash_FindLabel(flash, 0, i ? "mc_dp_max_r" : "mc_dp_max_l", &ref);
            Flash_ClipSetUv(flash, &ref, &uv);
            Num_Draw(flash, i ? "mc_dp_total_r_%d" : "mc_dp_total_l_%d", 0, 2, gTeamSel->side[i]->cost, 0x20, 0x40, 1);
        }
    }
    Flash_FindLabel(flash, 0, "mc_map_mask", &ref);
    if (gTeamSel->stage->mask != 0) {
        Flash_ClipSetFlags(flash, &ref, 0x102, 1);
    } else {
        Flash_ClipSetFlags(flash, &ref, 0x102, 0);
    }
    for (i = 0; i < 12; i++) {
        sprintf(name, "mc_map_chip_%02d", i);
        Flash_FindLabel(flash, 0, name, &ref);
        Flash_ClipSetFlags(flash, &ref, 0x80, (u8)gTeamSel->stage->mask);
    }
    for (i = 0; i < 2; i++) {
        uv.x0 = i * 0x20;
        uv.x1 = uv.x0 + 0x20;
        uv.y0 = 0x20;
        uv.y1 = 0x40;
        Flash_FindLabel(flash, i ? "mc_yajirusi_down" : "mc_yajirusi_up",
                        i ? "mc_yajirusi_icon_down" : "mc_yajirusi_icon_up", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
    }
    uv.x0 = 0;
    uv.x1 = 0x200;

    gUiSongIdx = -1;
    {


        extern void Flash_ClipGetPos(MFlash *flash, MFlashRef *ref, s32 *x, s32 *y);
        s32 bgm = gTeamSel->bgmIds[gTeamSel->stage->bgmCursor];

        if (bgm >= 0x1A) {
            s32 idx = bgm - 0x1A;
            s32 cx = 0, cy = 0, px, py, have = 0, shown = 0;
            Flash_FindLabel(flash, "mc_bgm_now", "mc_bgm_now_text_off", &ref);
            if (ref.id >= 0) {
                Flash_ClipGetPos(flash, &ref, &cx, &cy);
                have = 1;
            }
            Flash_ClipSetFlags(flash, &ref, 2, 0);
            Flash_FindLabel(flash, "mc_bgm_now", "mc_bgm_now_text_on", &ref);
            if (!have && ref.id >= 0) {
                Flash_ClipGetPos(flash, &ref, &cx, &cy);
                shown = 1;
            }
            shown |= have;
            Flash_ClipSetFlags(flash, &ref, 2, 0);
            sPortSongNameHidden = 1;
            Flash_FindLabel(flash, 0, "mc_bgm_now", &ref);
            Flash_ClipGetPos(flash, &ref, &px, &py);
            if (!shown) {

            } else if (gUiSongReady) {
                gUiSongX = px + cx;
                gUiSongY = py + cy;
                gUiSongW = 0x200;
                gUiSongH = 0x20;
                gUiSongLit = !have;
                gUiSongIdx = idx;
            } else if (idx >= 0 && idx < gPortSongCount) {
                extern void Font_PrintAsciiAt(s32 x, s32 y, char *str);
                extern s32 Font_GetGlyphHeight(void);
                extern FontStyle gFontStyle;
                FontStyle saved = gFontStyle;
                gFontStyle.align = 0;
                gFontStyle.color = 0xFFFFFFFF;
                gFontStyle.shadowMode = 1;
                gFontStyle.shadowColor = 0xC0000000;
                ({ __auto_type __r2l20 = (gPortSongNames[idx]); __auto_type __r2l21 = (py + cy + (0x20 - Font_GetGlyphHeight()) / 2); __auto_type __r2l22 = (px + cx); Font_PrintAsciiAt(__r2l22, __r2l21, __r2l20); });
                gFontStyle = saved;
            }
        } else {
            uv.y0 = (bgm % 8) * 0x20;
            uv.y1 = uv.y0 + 0x20;
            uv.unk10 = bgm / 8;
            Flash_FindLabel(flash, "mc_bgm_now", "mc_bgm_now_text_off", &ref);
            Flash_ClipSetUv(flash, &ref, &uv);
            Flash_ClipSetTex(flash, &ref, uv.unk10);
            if (sPortSongNameHidden) {
                Flash_ClipSetFlags(flash, &ref, 2, 1);
            }
            Flash_FindLabel(flash, "mc_bgm_now", "mc_bgm_now_text_on", &ref);
            Flash_ClipSetUv(flash, &ref, &uv);
            Flash_ClipSetTex(flash, &ref, uv.unk10);
            if (sPortSongNameHidden) {
                Flash_ClipSetFlags(flash, &ref, 2, 1);
                sPortSongNameHidden = 0;
            }
        }
    }
# 1487 "/tmp/bt3-af-1213-gt/src/menu/menu_e_b.c"
    for (i = 0; i < 2; i++) {
        flash = &gTeamSel->flash[5 + i];
        uv.x0 = (i ^ 1) * 0x20;
        uv.x1 = uv.x0 + 0x20;
        uv.y0 = 0;
        uv.y1 = 0x20;
        Flash_FindLabel(flash, 0, "mc_yajirusi", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
        for (j = 0; j < 4; j++) {
            uv.x0 = 0;
            uv.x1 = 0x100;
            uv.y0 = j * 0x20;
            uv.y1 = uv.y0 + 0x20;
            sprintf(name, "mc_custom_plate_%d", j + 1);
            Flash_FindLabel(flash, 0, name, &ref);
            Flash_ClipSetColor(flash, &ref, j < gTeamSel->plateCount[i] ? 0x800000p-23f : 0x999999p-25f);
            Flash_FindLabel(flash, name, "mc_custom_text_off", &ref);
            Flash_ClipSetUv(flash, &ref, &uv);
            Flash_FindLabel(flash, name, "mc_custom_text_on", &ref);
            Flash_ClipSetUv(flash, &ref, &uv);
            if (j == 0) {
                Flash_FindLabel(flash, name, "mc_yajirusi", &ref);
                Flash_ClipSetFlags(flash, &ref, 2, 0);
            } else {
                Flash_FindLabel(flash, name, "mc_yajirusi", &ref);
                Flash_ClipSetFlags(flash, &ref, 2,
                                   gTeamSel->cells[i][gTeamSel->side[i]->member[gTeamSel->side[i]->cur].col +
                                                      gTeamSel->side[i]->member[gTeamSel->side[i]->cur].row * 7].id !=
                                       0xA1);
            }
        }



        MFlashRef layoutRef;
        s32 authoredCarousel;
        Flash_FindLabel(flash, 0, "mc_color_plate_5", &layoutRef);
        authoredCarousel = layoutRef.id >= 0;

        for (j = 0; j < 4; j++) {
            uv.x0 = (j % 2) * 0x40;
            uv.x1 = uv.x0 + 0x40;
            uv.y0 = (j / 2) * 0x20;
            uv.y1 = uv.y0 + 0x20;
            sprintf(name, "mc_color_plate_%d", j + 1);
            Flash_FindLabel(flash, 0, name, &ref);
            if (j < gTeamSel->colorCount[i]) {
                Flash_ClipSetFlags(flash, &ref, 2, 1);

                Flash_ClipSetOffset(flash, &ref, 0, 0);
                if (!authoredCarousel)

                switch (gTeamSel->colorCount[i]) {
                case 2:
                    Flash_ClipSetOffset(flash, &ref, 0x2D, 0);
                    break;
                case 3:
                    Flash_ClipSetOffset(flash, &ref, 0x16, 0);
                    break;
                }
                Flash_FindLabel(flash, name, "mc_color_text_off", &ref);
                Flash_ClipSetUv(flash, &ref, &uv);
                Flash_FindLabel(flash, name, "mc_color_text_on", &ref);
                Flash_ClipSetUv(flash, &ref, &uv);
            } else {
                Flash_ClipSetFlags(flash, &ref, 2, 0);
            }
        }
    }
    for (i = 0; i < 2; i++) {
        u32 n;

        flash = &gTeamSel->flash[3 + i];
        n = 0;
        switch (gTeamSel->players) {
        case 0:
            n = i ? 2 : 0;
            break;
        case 1:
            n = i ? 1 : 0;
            break;
        case 2:
            n = 2;
            break;
        }

        uv.y0 = (n / 2) * 0x20;
        uv.x0 = (n - (n / 2) * 2) * 0x40;
        uv.y1 = uv.y0 + 0x20;
        uv.x1 = uv.x0 + 0x40;
        Flash_FindLabel(flash, 0, "mc_plate_text", &ref);
        Flash_ClipSetUv(flash, &ref, &uv);
        if (gTeamSel->rows[i] >= 2) {
            for (j = 0; j < 2; j++) {
                uv.x0 = j * 0x20;
                uv.y0 = 0x20;
                uv.x1 = uv.x0 + 0x20;
                uv.y1 = 0x40;
                Flash_FindLabel(flash, j ? "mc_yajirusi_down" : "mc_yajirusi_up",
                                j ? "mc_yajirusi_icon_down" : "mc_yajirusi_icon_up", &ref);
                Flash_ClipSetUv(flash, &ref, &uv);
                Flash_FindLabel(flash, 0, j ? "mc_yajirusi_down" : "mc_yajirusi_up", &ref);
                if (gTeamSel->side[i]->flags & 0x40) {
                    Flash_ClipSetFlags(flash, &ref, 2, 0);
                } else if (i == 1 && gTeamSel->players != 1) {
                    if (gTeamSel->side[0]->state != 8) {
                        Flash_ClipSetFlags(flash, &ref, 2, 0);
                    } else {
                        Flash_ClipSetFlags(flash, &ref, 2, 1);
                    }
                } else {
                    Flash_ClipSetFlags(flash, &ref, 2, 1);
                }
            }
        } else {
            for (j = 0; j < 2; j++) {
                Flash_FindLabel(flash, 0, j ? "mc_yajirusi_down" : "mc_yajirusi_up", &ref);
                Flash_ClipSetFlags(flash, &ref, 2, 0);
            }
        }
        Flash_FindLabel(flash, 0, "mc_chara_mask", &ref);
        if (gTeamSel->side[i]->mask != 0) {
            Flash_ClipSetFlags(flash, &ref, 0x102, 1);
        } else {
            Flash_ClipSetFlags(flash, &ref, 0x102, 0);
        }
        for (j = 0; j < 14; j++) {
            s32 cols = 7;

            sprintf(name, "mc_chara_chip_%03d", j);
            Flash_FindLabel(flash, 0, name, &ref);
            Flash_ClipSetFlags(flash, &ref, 0x80, (u8)gTeamSel->side[i]->mask);
            chara = gTeamSel->side[i]->chip[j / cols][j % cols];
            if (gTeamSel->battleType == 2) {
                if (chara < 0xA1) {
                    cost = ChrTbl_GetCost(chara);
                } else {
                    cost = 0;
                }
                sprintf(name2, "mc_chara_%03d", j);
                Flash_FindLabel(flash, name, name2, &ref);
                if (gTeamSel->side[i]->cost + cost > gTeamSel->dpMax) {
                    Flash_ClipSetColor(flash, &ref, 0xccccccp-25f);
                } else if (chara < 0xA1) {
                    ({ __auto_type __r2l23 = (TeamSel_IsCharaFree(i, chara) ? 0x800000p-23f : 0xccccccp-25f); __auto_type __r2l24 = (&ref); __auto_type __r2l25 = (flash); Flash_ClipSetColor(__r2l25, __r2l24, __r2l23); });
                } else {
                    Flash_ClipSetColor(flash, &ref, 0x800000p-23f);
                }
                sprintf(name2, "mc_dp_num_%03d", j);
                Flash_FindLabel(flash, name, name2, &ref);
                if (chara < 0xA1) {
                    uv.x0 = (cost % 4) * 0x20;
                    uv.x1 = uv.x0 + 0x20;
                    uv.y0 = (cost / 4) * 0x20;
                    uv.y1 = uv.y0 + 0x20;
                    Flash_ClipSetUv(flash, &ref, &uv);
                    Flash_ClipSetFlags(flash, &ref, 2, 1);
                } else {
                    Flash_ClipSetFlags(flash, &ref, 2, 0);
                }
            } else {
                sprintf(name2, "mc_chara_%03d", j);
                Flash_FindLabel(flash, name, name2, &ref);
                if (chara < 0xA1) {
                    ({ __auto_type __r2l26 = (TeamSel_IsCharaFree(i, chara) ? 0x800000p-23f : 0xccccccp-25f); __auto_type __r2l27 = (&ref); __auto_type __r2l28 = (flash); Flash_ClipSetColor(__r2l28, __r2l27, __r2l26); });
                } else {
                    Flash_ClipSetColor(flash, &ref, 0x800000p-23f);
                }
            }
        }
    }
    for (i = 0; i < 2; i++) {
        flash = &gTeamSel->flash[1 + i];
        for (j = 0; j < 5; j++) {
            sprintf(name, "mc_team_%d", j);
            if (i == 0) {
                uv.x0 = (j % 4) * 0x40;
                uv.x1 = uv.x0 + 0x40;
                uv.y0 = (j / 4) * 0x48;
                uv.y1 = uv.y0 + 0x48;
            } else {
                uv.x0 = ((j + 5) % 4) * 0x40;
                uv.x1 = uv.x0 + 0x40;
                uv.y0 = ((j + 5) / 4) * 0x48;
                uv.y1 = uv.y0 + 0x48;
            }
            sprintf(name2, "mc_team_plate_%d", j);
            Flash_FindLabel(flash, name, name2, &ref);
            Flash_ClipSetUv(flash, &ref, &uv);
            sprintf(name2, "mc_dp_num_%03d", j);
            Flash_FindLabel(flash, name, name2, &ref);
            if (j < gTeamSel->side[i]->memberCount) {
                cost = ChrTbl_GetCost(gTeamSel->side[i]->member[j].chara);
                uv.x0 = (cost % 4) * 0x20;
                uv.x1 = uv.x0 + 0x20;
                uv.y0 = (cost / 4) * 0x20;
                uv.y1 = uv.y0 + 0x20;
                Flash_ClipSetFlags(flash, &ref, 2, 1);
                Flash_ClipSetUv(flash, &ref, &uv);
            } else {
                Flash_ClipSetFlags(flash, &ref, 2, 0);
            }
            sprintf(name2, "mc_dp_plate_%03d", j);
            Flash_FindLabel(flash, name, name2, &ref);
            if (j < gTeamSel->side[i]->memberCount) {
                Flash_ClipSetFlags(flash, &ref, 2, 1);
            } else {
                Flash_ClipSetFlags(flash, &ref, 2, 0);
            }
        }
    }




    for (i = 0; i < 2; i++) {
        MFlash * __ptr32 __uptr costume = &gTeamSel->flash[5 + i];
        Flash_FindLabel(costume, "mc_yajirusi_right", "mc_yajirusi_icon_right", &ref);
        Flash_ClipSetFlags(costume, &ref, 4, 1);
        Port_CostumeNumberUvs(costume);
    }

    for (i = 0; i < 7; i++) {
        Flash_Draw(&gTeamSel->flash[i]);
    }
    Font_FlushAll();
    IconWin_Draw();
    ItemPanel_Draw(0);
    ItemPanel_Draw(1);
    ItemHelp_Draw(gTeamSel->help);
}




extern void ItemPanel_Update(s32 side);
extern s32 ItemPanel_Input(s32 side, s32 pad);
extern void ItemPanel_SetChara(s32 side, s32 chara, s32 slot, s32 set, s32 fromRec);
extern void ItemPanel_Show(s32 side);
extern void ItemPanel_Hide(s32 side);
extern void ItemHelp_Open(void);
extern void ItemHelp_Close(void);


extern void IconWin_SetIcon(s32 icon);
extern s32 ChrTbl_WrapCostume(s32 chara, s32 *costume);
extern s32 CpuLevel_FromSetting(u32 setting);
extern s32 ChrGrid_MoveRight(TsCell *cells, s32 *col, s32 row);
extern s32 ChrGrid_MoveLeft(TsCell *cells, s32 *col, s32 row);
extern void ChrGrid_MoveDown(TsCell *cells, s32 *col, s32 *row, s32 rows);
extern void ChrGrid_MoveUp(TsCell *cells, s32 *col, s32 *row, s32 rows);
extern void ChrGrid_NextForm(s32 *forms, s32 *index);
extern void ChrGrid_PrevForm(s32 *forms, s32 *index);
extern s32 ChrGrid_FixCursor(TsCell *cells, s32 *col, s32 *row, s32 rows);
extern void StgGrid_MoveRight(s32 *ids, s32 *col, s32 row);
extern void StgGrid_MoveLeft(s32 *ids, s32 *col, s32 row);
extern void StgGrid_MoveDown(s32 *ids, s32 *col, s32 *row, s32 rows);
extern void StgGrid_MoveUp(s32 *ids, s32 *col, s32 *row, s32 rows);
extern void Battle_ClearWork(void);
extern void BattleSetup_SetRule(s32 screenMode, s32 mode, s32 bgm, s32 timeLimit, s32 announcer, s32 stage, s32 unk10);
extern void BattleSetup_SetSide(s32 sideNo, s32 control, s32 pad, s32 memberCount, s32 unk1FC, s32 unk200, s32 lead,
                                void *bits);
extern void BattleSetup_SetMember(s32 sideNo, s32 idx, s32 chara, s32 costume, s32 variant, s32 cpuLevel, f32 health,
                                  void *items);
extern void BattleSetup_Finish(void);


void TeamSel_Update(void) {
    s32 i;

    for (i = 0; i < 7; i++) {
        Flash_Advance(&gTeamSel->flash[i]);
    }
    ItemPanel_Update(0);
    ItemPanel_Update(1);
    for (i = 0; i < 2; i++) {
        if (gTeamSel->side[i]->mask != 0) {
            if ((&gTeamSel->flash[3])[i].trig & 1) {
                gTeamSel->side[i]->mask = 0;
            }
        }
    }
    if (gTeamSel->stage->mask != 0) {
        if (gTeamSel->flash[0].trig & 1) {
            gTeamSel->stage->mask = 0;
        }
    }
    if (gTeamSel->faceMask != 0) {
        if ((s32)gTeamSel->flash[0].trig < 0) {
            gTeamSel->faceMask = 0;
        }
    }
}
# 1803 "/tmp/bt3-af-1213-gt/src/menu/menu_e_b.c"
extern int Port_Setting(const char *key, int def);
extern int Port_LocalPlayers(void);
extern Pad *Port_Pad(s32 pad);




static Pad sTeamSelMerged[2];
static s32 TeamSel_PadNumber(s32 side) {
    s32 actual = side + gTeamSel->base;
    s32 player = side;
    s32 cur = gTeamSel->side[actual]->cur;
    if (Port_CoopActive()) {
        s32 state = gTeamSel->side[actual]->state;
        return Port_CoopSelectionPad(actual, cur, state != 6 && state != 8);
    }
    if (gTeamSel->players == 1 && Port_Setting("coop_independent_selection", 1) && cur == 1) {
        s32 extra = side + 2;
        if (extra < Port_LocalPlayers()) player = extra;
    }
    return player;
}
static Pad *TeamSel_InputPad(s32 side) {
    s32 player = TeamSel_PadNumber(side), p;
    Pad * __ptr32 __uptr out = &sTeamSelMerged[side];
    *out = *Port_Pad(player);
    if (!Port_CoopActive() && Port_Setting("all_controllers_character_select", 0) && gTeamSel->players != 1) {
        for (p = 0; p < 4; p++) if (p != player) {
            Pad * __ptr32 __uptr in = Port_Pad(p);
            out->held |= in->held; out->pressed |= in->pressed; out->repeat |= in->repeat;
            out->gameHeld |= in->gameHeld; out->gamePressed |= in->gamePressed; out->gameRepeat |= in->gameRepeat;
        }
    }


    out->gameHeld |= (((out->held & 0x00010000) ? 0x00000001 : 0) | ((out->held & 0x00020000) ? 0x00000002 : 0) | ((out->held & 0x00080000) ? 0x00000008 : 0) | ((out->held & 0x00040000) ? 0x00000004 : 0));
    out->gamePressed |= (((out->pressed & 0x00010000) ? 0x00000001 : 0) | ((out->pressed & 0x00020000) ? 0x00000002 : 0) | ((out->pressed & 0x00080000) ? 0x00000008 : 0) | ((out->pressed & 0x00040000) ? 0x00000004 : 0));
    out->gameRepeat |= (((out->repeat & 0x00010000) ? 0x00000001 : 0) | ((out->repeat & 0x00020000) ? 0x00000002 : 0) | ((out->repeat & 0x00080000) ? 0x00000008 : 0) | ((out->repeat & 0x00040000) ? 0x00000004 : 0));

    return out;
}






static s32 TeamSel_SideReady(s32 side) {
    if (!Port_CoopActive() || Port_CoopLeader(side) >= 0) return 1;


    return gTeamSel->side[side ^ 1]->state == 8;
}
static u32 TeamSel_KeyboardMask(void) {
    s32 i,n=gTeamSel->players==1?2:1;u32 mask=0;
    if(gTeamSel->flags&4)return 1;
    for(i=0;i<n;i++){
        s32 side=i+gTeamSel->base,state=gTeamSel->side[side]->state,p=i;
        if(state==8 || !TeamSel_SideReady(side))continue;
        if(Port_CoopActive()){
            p=state==6?-1:Port_CoopMemberPad(side,gTeamSel->side[side]->cur);
            if(p<0)p=Port_CoopLeader(side);if(p<0)p=0;
        } else p=TeamSel_PadNumber(i);
        if(p>=0&&p<4)mask|=1u<<p;
    }
    return mask?mask:1;
}

f32 TeamSel_Input(s32 *result) {
    s32 i;
    s32 pads = 0;
    s32 r;
    s32 chara;
    s32 idx;

    if (!(gTeamSel->flash[0].flags & 2)) {
        return;
    }
    switch (gTeamSel->players) {
    case 0:
    case 2:
        pads = 1;
        break;
    case 1:
        pads = 2;
        break;
    }
    if (!(gTeamSel->flags & 2)) {
        for (i = 0; i < pads; i++) {
            TeamSel_ClipGoto(i + 3, i, 0, "fl_on_start");
        }
        gTeamSel->flags |= 2;
    }

    if (gTeamSel->flags & 4) {
        switch (gTeamSel->stage->state) {
        case 9:
            if (gPad[0].gameRepeat & 1) {
                TeamSel_ClipGoto(0, 0, 9, "fl_off_start");
                StgGrid_MoveLeft(gTeamSel->stageIds, &gTeamSel->stage->col, gTeamSel->stage->row);
                TeamSel_ClipGoto(0, 0, 9, "fl_on_start");
                if (gTeamSel->stage->col != 6) {
                    gTeamSel->stage->stage =
                        gTeamSel->stageIds[gTeamSel->stage->row * 6 + gTeamSel->stage->col];
                    TeamSel_RequestStage();
                    Port_TeamSelPreviewBgm();
                }
                Snd_PlaySe(2, 0);
            } else if (gPad[0].gameRepeat & 2) {
                TeamSel_ClipGoto(0, 0, 9, "fl_off_start");
                StgGrid_MoveRight(gTeamSel->stageIds, &gTeamSel->stage->col, gTeamSel->stage->row);
                TeamSel_ClipGoto(0, 0, 9, "fl_on_start");
                if (gTeamSel->stage->col != 6) {
                    gTeamSel->stage->stage =
                        gTeamSel->stageIds[gTeamSel->stage->row * 6 + gTeamSel->stage->col];
                    TeamSel_RequestStage();
                    Port_TeamSelPreviewBgm();
                }
                Snd_PlaySe(2, 0);
            } else if ((gPad[0].gameRepeat & 8) && gTeamSel->stage->col != 6) {
                Flash_GotoLabel(&gTeamSel->flash[0], "fl_reel_down", 1);
                gTeamSel->stage->mask = 1;
                TeamSel_ClipGoto(0, 0, 9, "fl_off_start");

                StgGrid_MoveUp(gTeamSel->stageIds, &gTeamSel->stage->col, &gTeamSel->stage->row, sPortStageRows);



                TeamSel_ClipGoto(0, 0, 9, "fl_on_start");
                TeamSel_SetStageChips();
                gTeamSel->stage->stage = gTeamSel->stageIds[gTeamSel->stage->row * 6 + gTeamSel->stage->col];
                TeamSel_RequestStage();
                Port_TeamSelPreviewBgm();
                Snd_PlaySe(2, 2);
            } else if ((gPad[0].gameRepeat & 4) && gTeamSel->stage->col != 6) {
                Flash_GotoLabel(&gTeamSel->flash[0], "fl_reel_up", 1);
                gTeamSel->stage->mask = 1;
                TeamSel_ClipGoto(0, 0, 9, "fl_off_start");

                StgGrid_MoveDown(gTeamSel->stageIds, &gTeamSel->stage->col, &gTeamSel->stage->row, sPortStageRows);



                TeamSel_ClipGoto(0, 0, 9, "fl_on_start");
                TeamSel_SetStageChips();
                gTeamSel->stage->stage = gTeamSel->stageIds[gTeamSel->stage->row * 6 + gTeamSel->stage->col];
                TeamSel_RequestStage();
                Port_TeamSelPreviewBgm();
                Snd_PlaySe(2, 1);
            } else if (gPad[0].gamePressed & 0x200) {
                gTeamSel->stage->mask = 0;
                TeamSel_ClipGoto(0, 0, 9, "fl_ok");
                if (gTeamSel->stage->col == 6) {

                    Flash_GotoLabel(&gTeamSel->flash[0], "fl_bgm", 1);
                    IconWin_SetIcon(1);
                    TeamSel_ClipGoto(0, 0, 10, "fl_on_start");
                    gTeamSel->stage->bgmCursor = gTeamSel->stage->bgm;
                    gTeamSel->stage->state = 10;
                } else {

                    Flash_GotoLabel(&gTeamSel->flash[0], "fl_vs", 1);
                    IconWin_Close();
                    gTeamSel->faceMask = 0;
                    gTeamSel->flags |= 8;
                    gTeamSel->flags |= 0x10;
                    gTeamSel->timer = 0x3C;
                }
                Snd_PlaySe(1, 1);
            } else if (gPad[0].gamePressed & 0x400) {

                gTeamSel->stage->mask = 0;
                gTeamSel->flags ^= 4;
                Flash_GotoLabel(&gTeamSel->flash[0], "fl_map_cansel", 1);
                IconWin_Close();
                TeamSel_ClipGoto(0, 0, 9, "fl_off_start");
                if (gTeamSel->players != 1) {
                    Flash_GotoLabel(&gTeamSel->flash[2], "fl_fast_in", 1);
                    TeamSel_ClipGoto(2, 1, 6, "fl_on_start");
                    gTeamSel->side[1]->state = 6;
                } else {
                    Flash_GotoLabel(&gTeamSel->flash[1], "fl_fast_in", 1);
                    Flash_GotoLabel(&gTeamSel->flash[2], "fl_fast_in", 1);
                    TeamSel_ClipGoto(1, 0, 6, "fl_on_start");
                    TeamSel_ClipGoto(2, 1, 6, "fl_on_start");
                    gTeamSel->side[0]->state = 6;
                    gTeamSel->side[1]->state = 6;
                }
                Snd_PlaySe(1, 2);
            }
            break;
        case 10:
            if (gPad[0].gameRepeat & 8) {
                gTeamSel->stage->bgmCursor--;
                if (gTeamSel->stage->bgmCursor < 0) {
                    gTeamSel->stage->bgmCursor = gTeamSel->bgmCount - 1;
                }
                Port_TeamSelPreviewBgm();
                Snd_PlaySe(1, 0);
            } else if (gPad[0].gameRepeat & 4) {
                gTeamSel->stage->bgmCursor++;
                if (gTeamSel->stage->bgmCursor > gTeamSel->bgmCount - 1) {
                    gTeamSel->stage->bgmCursor = 0;
                }
                Port_TeamSelPreviewBgm();
                Snd_PlaySe(1, 0);
            } else if (gPad[0].gamePressed & 0x200) {
                if (gTeamSel->bgmIds[gTeamSel->stage->bgmCursor] != 0x19) {
                    Flash_GotoLabel(&gTeamSel->flash[0], "fl_bgm_cansel", 1);
                    IconWin_SetIcon(0);
                    TeamSel_ClipGoto(0, 0, 10, "fl_off_start");
                    TeamSel_ClipGoto(0, 0, 9, "fl_on_start");
                    gTeamSel->stage->bgm = gTeamSel->stage->bgmCursor;
                    if (gTeamSel->bgmIds[gTeamSel->stage->bgm] != 0x18) {

                        Bgm_Play(((gTeamSel->bgmIds[gTeamSel->stage->bgm]) >= 0x1A && (gTeamSel->bgmIds[gTeamSel->stage->bgm]) < 0x1A + 256 ? 0xD48 + 73000 + ((gTeamSel->bgmIds[gTeamSel->stage->bgm]) - 0x1A) : 0x10B16 + (gTeamSel->bgmIds[gTeamSel->stage->bgm])));



                    }
                    gTeamSel->stage->state = 9;
                    Snd_PlaySe(1, 1);
                } else {
                    Snd_PlaySe(1, 7);
                }
            } else if (gPad[0].gamePressed & 0x400) {
                Flash_GotoLabel(&gTeamSel->flash[0], "fl_bgm_cansel", 1);
                IconWin_SetIcon(0);
                TeamSel_ClipGoto(0, 0, 10, "fl_off_start");
                TeamSel_ClipGoto(0, 0, 9, "fl_on_start");
                gTeamSel->stage->bgmCursor = gTeamSel->stage->bgm;
                gTeamSel->stage->state = 9;
                Snd_PlaySe(1, 2);
            }
            break;
        }
    } else {



        s32 sideReady[2] = { TeamSel_SideReady(0), TeamSel_SideReady(1) };

        for (i = 0; i < pads; i++) {

            if (!sideReady[i + gTeamSel->base]) continue;


            if (gTeamSel->side[(i + gTeamSel->base) ^ 1]->flags & 0x800) {
                continue;
            }
            switch ((gTeamSel->side[i + gTeamSel->base])->state) {
            case 0:
                if ((*TeamSel_InputPad(i)).gameRepeat & 1) {
                    TeamSel_ClipGoto((i + gTeamSel->base) + 3, (i + gTeamSel->base), 0, "fl_off_start");
                    ChrGrid_MoveLeft(gTeamSel->cells[(i + gTeamSel->base)], &(gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).col, (gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).row);
                    TeamSel_ClipGoto((i + gTeamSel->base) + 3, (i + gTeamSel->base), 0, "fl_on_start");
                    (gTeamSel->side[i + gTeamSel->base])->chara = (gTeamSel->side[i + gTeamSel->base])->chip[0][(gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).col];
                    TeamSel_RequestFace((i + gTeamSel->base));
                    Snd_PlaySe(2, 0);
                } else if ((*TeamSel_InputPad(i)).gameRepeat & 2) {
                    TeamSel_ClipGoto((i + gTeamSel->base) + 3, (i + gTeamSel->base), 0, "fl_off_start");
                    ChrGrid_MoveRight(gTeamSel->cells[(i + gTeamSel->base)], &(gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).col, (gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).row);
                    TeamSel_ClipGoto((i + gTeamSel->base) + 3, (i + gTeamSel->base), 0, "fl_on_start");
                    (gTeamSel->side[i + gTeamSel->base])->chara = (gTeamSel->side[i + gTeamSel->base])->chip[0][(gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).col];
                    TeamSel_RequestFace((i + gTeamSel->base));
                    Snd_PlaySe(2, 0);
                } else if ((*TeamSel_InputPad(i)).gameRepeat & 8) {
                    if (gTeamSel->rows[(i + gTeamSel->base)] < 2) {
                        continue;
                    }
                    Flash_GotoLabel(&gTeamSel->flash[(i + gTeamSel->base) + 3], "fl_reel_down", 1);
                    (gTeamSel->side[i + gTeamSel->base])->mask = 1;
                    TeamSel_ClipGoto((i + gTeamSel->base) + 3, (i + gTeamSel->base), 0, "fl_off_start");
                    ChrGrid_MoveUp(gTeamSel->cells[(i + gTeamSel->base)], &(gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).col, &(gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).row, gTeamSel->rows[(i + gTeamSel->base)]);
                    TeamSel_ClipGoto((i + gTeamSel->base) + 3, (i + gTeamSel->base), 0, "fl_on_start");
                    TeamSel_SetChips((i + gTeamSel->base));
                    (gTeamSel->side[i + gTeamSel->base])->chara = (gTeamSel->side[i + gTeamSel->base])->chip[0][(gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).col];
                    TeamSel_RequestFace((i + gTeamSel->base));
                    Snd_PlaySe(2, 2);
                } else if ((*TeamSel_InputPad(i)).gameRepeat & 4) {
                    if (gTeamSel->rows[(i + gTeamSel->base)] < 2) {
                        continue;
                    }
                    Flash_GotoLabel(&gTeamSel->flash[(i + gTeamSel->base) + 3], "fl_reel_up", 1);
                    (gTeamSel->side[i + gTeamSel->base])->mask = 1;
                    TeamSel_ClipGoto((i + gTeamSel->base) + 3, (i + gTeamSel->base), 0, "fl_off_start");
                    ChrGrid_MoveDown(gTeamSel->cells[(i + gTeamSel->base)], &(gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).col, &(gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).row, gTeamSel->rows[(i + gTeamSel->base)]);
                    TeamSel_ClipGoto((i + gTeamSel->base) + 3, (i + gTeamSel->base), 0, "fl_on_start");
                    TeamSel_SetChips((i + gTeamSel->base));
                    (gTeamSel->side[i + gTeamSel->base])->chara = (gTeamSel->side[i + gTeamSel->base])->chip[0][(gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).col];
                    TeamSel_RequestFace((i + gTeamSel->base));
                    Snd_PlaySe(2, 1);
                } else if ((*TeamSel_InputPad(i)).gamePressed & 0x200) {
                    if ((gTeamSel->cells[i + gTeamSel->base][(gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).row * 7 + (gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).col]).id == 0xA1) {

                        Flash_GotoLabel(&gTeamSel->flash[(i + gTeamSel->base) + 5], "fl_custom_in", 1);
                        TeamSel_ClipGoto((i + gTeamSel->base) + 3, (i + gTeamSel->base), 0, "fl_ok");
                        gTeamSel->plateCount[(i + gTeamSel->base)] = (gTeamSel->battleType == 2) ? 1 : 4;
                        if (!((gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).plate < gTeamSel->plateCount[(i + gTeamSel->base)])) {
                            (gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).plate = 0;
                        }
                        TeamSel_ClipGoto((i + gTeamSel->base) + 5, (i + gTeamSel->base), 2, "fl_on_start");
                        gTeamSel->colorCount[(i + gTeamSel->base)] = 2;
                        if (!((gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).color < gTeamSel->colorCount[(i + gTeamSel->base)])) {
                            (gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).color = 0;
                        }
                        (gTeamSel->side[i + gTeamSel->base])->state = 2;
                        Snd_PlaySe(1, 1);
                    } else if ((gTeamSel->cells[i + gTeamSel->base][(gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).row * 7 + (gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).col]).id == 0xA3) {

                        if (gTeamSel->customCount[(i + gTeamSel->base)] != 0) {
                            ChrGrid_FixCursor(gTeamSel->custom[(i + gTeamSel->base)], &(gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).customCol, &(gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).customRow,
                                              2);
                            (gTeamSel->side[i + gTeamSel->base])->flags |= 0x80;
                            Flash_GotoLabel(&gTeamSel->flash[(i + gTeamSel->base) + 3], "fl_form", 1);
                            (gTeamSel->side[i + gTeamSel->base])->mask = 1;
                            TeamSel_ClipGoto((i + gTeamSel->base) + 3, (i + gTeamSel->base), 0, "fl_off_start");
                            TeamSel_ClipGoto((i + gTeamSel->base) + 3, (i + gTeamSel->base), 7, "fl_on_start");
                            TeamSel_SetCustomChips((i + gTeamSel->base));
                            (gTeamSel->side[i + gTeamSel->base])->chara = (gTeamSel->side[i + gTeamSel->base])->chip[0][(gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).customCol];
                            TeamSel_RequestFace((i + gTeamSel->base));
                            (gTeamSel->side[i + gTeamSel->base])->state = 7;
                            Snd_PlaySe(2, 0x29);
                        } else {
                            Snd_PlaySe(1, 7);
                        }
                    } else if (TeamSel_FitsDp((i + gTeamSel->base), (gTeamSel->side[i + gTeamSel->base])->chara)) {
                        if ((gTeamSel->cells[i + gTeamSel->base][(gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).row * 7 + (gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).col]).formCount != 0) {
                            (gTeamSel->side[i + gTeamSel->base])->flags |= 0x40;
                            if (!((gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).form < (gTeamSel->cells[i + gTeamSel->base][(gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).row * 7 + (gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).col]).formCount)) {
                                (gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).form = 0;
                            }
                            Flash_GotoLabel(&gTeamSel->flash[(i + gTeamSel->base) + 3], "fl_form", 1);
                            (gTeamSel->side[i + gTeamSel->base])->mask = 1;
                            TeamSel_ClipGoto((i + gTeamSel->base) + 3, (i + gTeamSel->base), 0, "fl_off_start");
                            TeamSel_ClipGoto((i + gTeamSel->base) + 3, (i + gTeamSel->base), 1, "fl_on_start");
                            TeamSel_SetGridFormChips((i + gTeamSel->base));
                            (gTeamSel->side[i + gTeamSel->base])->chara = (gTeamSel->side[i + gTeamSel->base])->chip[0][(gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).form];
                            TeamSel_RequestFace((i + gTeamSel->base));
                            (gTeamSel->side[i + gTeamSel->base])->state = 1;
                            Snd_PlaySe(2, 0x29);
                        } else if (TeamSel_IsCharaFree((i + gTeamSel->base), (gTeamSel->side[i + gTeamSel->base])->chara)) {
                            Flash_GotoLabel(&gTeamSel->flash[(i + gTeamSel->base) + 5], "fl_custom_in", 1);
                            TeamSel_ClipGoto((i + gTeamSel->base) + 3, (i + gTeamSel->base), 0, "fl_ok");
                            gTeamSel->plateCount[(i + gTeamSel->base)] = (gTeamSel->battleType == 2) ? 1 : 4;
                            if (!((gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).plate < gTeamSel->plateCount[(i + gTeamSel->base)])) {
                                (gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).plate = 0;
                            }
                            TeamSel_ClipGoto((i + gTeamSel->base) + 5, (i + gTeamSel->base), 2, "fl_on_start");
                            gTeamSel->colorCount[(i + gTeamSel->base)] = ChrTbl_WrapCostume((gTeamSel->side[i + gTeamSel->base])->chara, &(gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).color);
                            (gTeamSel->side[i + gTeamSel->base])->state = 2;
                            Snd_PlaySe(1, 1);
                        } else {
                            Snd_PlaySe(1, 7);
                        }
                    } else {
                        Snd_PlaySe(1, 7);
                    }
                } else if ((*TeamSel_InputPad(i)).gamePressed & 0x400) {
                    (gTeamSel->side[i + gTeamSel->base])->mask = 0;
                    if ((gTeamSel->side[i + gTeamSel->base])->memberCount != 0) {

                        Flash_GotoLabel(&gTeamSel->flash[(i + gTeamSel->base) + 3], "fl_out", 1);
                        Flash_GotoLabel(&gTeamSel->flash[(i + gTeamSel->base) + 1], "fl_in", 1);
                        TeamSel_ClipGoto((i + gTeamSel->base) + 3, (i + gTeamSel->base), 0, "fl_off_start");
                        TeamSel_ClipGoto((i + gTeamSel->base) + 1, (i + gTeamSel->base), 6, "fl_on_start");
                        (gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]) = gTeamSel->backup[(i + gTeamSel->base)];
                        (gTeamSel->side[i + gTeamSel->base])->chara = (gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).chara;
                        TeamSel_RequestFace((i + gTeamSel->base));
                        TeamSel_SumCost((i + gTeamSel->base), 0);
                        (gTeamSel->side[i + gTeamSel->base])->state = 6;
                    } else if (gTeamSel->players != 1) {
                        switch (gTeamSel->base) {
                        case 0:

                            ColorFade_StartOut(0, 0, 0, 0x14);
                            *result = 0;
                            break;
                        case 1:

                            TeamSel_ClipGoto(i + 4, (i + gTeamSel->base), 0, "fl_off_start");
                            gTeamSel->base = 0;
                            Flash_GotoLabel(&gTeamSel->flash[(i + gTeamSel->base) + 1], "fl_fast_in", 1);
                            TeamSel_ClipGoto((i + gTeamSel->base) + 1, (i + gTeamSel->base), 6, "fl_on_start");
                            (gTeamSel->side[i + gTeamSel->base])->state = 6;
                            break;
                        }
                    } else {
                        ColorFade_StartOut(0, 0, 0, 0x14);
                        *result = 0;
                    }
                    Snd_PlaySe(1, 2);
                }
                break;

            case 1:
                if ((*TeamSel_InputPad(i)).gameRepeat & 1) {
                    TeamSel_ClipGoto((i + gTeamSel->base) + 3, (i + gTeamSel->base), 1, "fl_off_start");
                    ChrGrid_PrevForm((gTeamSel->side[i + gTeamSel->base])->chip[0], &(gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).form);
                    TeamSel_ClipGoto((i + gTeamSel->base) + 3, (i + gTeamSel->base), 1, "fl_on_start");
                    (gTeamSel->side[i + gTeamSel->base])->chara = (gTeamSel->side[i + gTeamSel->base])->chip[0][(gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).form];
                    TeamSel_RequestFace((i + gTeamSel->base));
                    Snd_PlaySe(2, 0);
                } else if ((*TeamSel_InputPad(i)).gameRepeat & 2) {
                    TeamSel_ClipGoto((i + gTeamSel->base) + 3, (i + gTeamSel->base), 1, "fl_off_start");
                    ChrGrid_NextForm((gTeamSel->side[i + gTeamSel->base])->chip[0], &(gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).form);
                    TeamSel_ClipGoto((i + gTeamSel->base) + 3, (i + gTeamSel->base), 1, "fl_on_start");
                    (gTeamSel->side[i + gTeamSel->base])->chara = (gTeamSel->side[i + gTeamSel->base])->chip[0][(gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).form];
                    TeamSel_RequestFace((i + gTeamSel->base));
                    Snd_PlaySe(2, 0);
                } else if ((*TeamSel_InputPad(i)).gamePressed & 0x200) {
                    if (!TeamSel_FitsDp((i + gTeamSel->base), (gTeamSel->side[i + gTeamSel->base])->chara)) {
                        Snd_PlaySe(1, 7);
                    } else if (!TeamSel_IsCharaFree((i + gTeamSel->base), (gTeamSel->side[i + gTeamSel->base])->chara)) {
                        Snd_PlaySe(1, 7);
                    } else {
                        Flash_GotoLabel(&gTeamSel->flash[(i + gTeamSel->base) + 5], "fl_custom_in", 1);
                        TeamSel_ClipGoto((i + gTeamSel->base) + 3, (i + gTeamSel->base), 1, "fl_ok");
                        if ((gTeamSel->side[i + gTeamSel->base])->flags & 0x80) {
                            gTeamSel->plateCount[(i + gTeamSel->base)] = (gTeamSel->battleType == 2) ? 1 : 2;
                            if (!((gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).plate < gTeamSel->plateCount[(i + gTeamSel->base)])) {
                                (gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).plate = 0;
                            }
                        } else {
                            gTeamSel->plateCount[(i + gTeamSel->base)] = (gTeamSel->battleType == 2) ? 1 : 4;
                            if (!((gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).plate < gTeamSel->plateCount[(i + gTeamSel->base)])) {
                                (gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).plate = 0;
                            }
                        }
                        TeamSel_ClipGoto((i + gTeamSel->base) + 5, (i + gTeamSel->base), 2, "fl_on_start");
                        gTeamSel->colorCount[(i + gTeamSel->base)] = ChrTbl_WrapCostume((gTeamSel->side[i + gTeamSel->base])->chara, &(gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).color);
                        (gTeamSel->side[i + gTeamSel->base])->state = 2;
                        Snd_PlaySe(1, 1);
                    }
                } else if ((*TeamSel_InputPad(i)).gamePressed & 0x400) {
                    (gTeamSel->side[i + gTeamSel->base])->flags ^= 0x40;
                    Flash_GotoLabel(&gTeamSel->flash[(i + gTeamSel->base) + 3], "fl_form", 1);
                    (gTeamSel->side[i + gTeamSel->base])->mask = 1;
                    if ((gTeamSel->side[i + gTeamSel->base])->flags & 0x80) {
                        TeamSel_ClipGoto((i + gTeamSel->base) + 3, (i + gTeamSel->base), 1, "fl_off_start");
                        TeamSel_ClipGoto((i + gTeamSel->base) + 3, (i + gTeamSel->base), 7, "fl_on_start");
                        TeamSel_SetCustomChips((i + gTeamSel->base));
                        (gTeamSel->side[i + gTeamSel->base])->chara = (gTeamSel->side[i + gTeamSel->base])->chip[0][(gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).customCol];
                        TeamSel_RequestFace((i + gTeamSel->base));
                        (gTeamSel->side[i + gTeamSel->base])->state = 7;
                    } else {
                        TeamSel_ClipGoto((i + gTeamSel->base) + 3, (i + gTeamSel->base), 1, "fl_off_start");
                        TeamSel_ClipGoto((i + gTeamSel->base) + 3, (i + gTeamSel->base), 0, "fl_on_start");
                        TeamSel_SetChips((i + gTeamSel->base));
                        (gTeamSel->side[i + gTeamSel->base])->chara = (gTeamSel->side[i + gTeamSel->base])->chip[0][(gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).col];
                        TeamSel_RequestFace((i + gTeamSel->base));
                        (gTeamSel->side[i + gTeamSel->base])->state = 0;
                    }
                    Snd_PlaySe(2, 0x29);
                }
                break;

            case 2:
                if ((*TeamSel_InputPad(i)).gameRepeat & 8) {
                    if (gTeamSel->plateCount[(i + gTeamSel->base)] < 2) {
                        continue;
                    }
                    TeamSel_ClipGoto((i + gTeamSel->base) + 5, (i + gTeamSel->base), 2, "fl_off_start");
                    (gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).plate--;
                    if ((gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).plate < 0) {
                        (gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).plate = gTeamSel->plateCount[(i + gTeamSel->base)] - 1;
                    }
                    TeamSel_ClipGoto((i + gTeamSel->base) + 5, (i + gTeamSel->base), 2, "fl_on_start");
                    Snd_PlaySe(1, 0);
                } else if ((*TeamSel_InputPad(i)).gameRepeat & 4) {
                    if (gTeamSel->plateCount[(i + gTeamSel->base)] < 2) {
                        continue;
                    }
                    TeamSel_ClipGoto((i + gTeamSel->base) + 5, (i + gTeamSel->base), 2, "fl_off_start");
                    (gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).plate++;
                    if (!((gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).plate < gTeamSel->plateCount[(i + gTeamSel->base)])) {
                        (gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).plate = 0;
                    }
                    TeamSel_ClipGoto((i + gTeamSel->base) + 5, (i + gTeamSel->base), 2, "fl_on_start");
                    Snd_PlaySe(1, 0);
                } else if ((*TeamSel_InputPad(i)).gamePressed & (((i + gTeamSel->base) == 0) ? 2 : 1)) {

                    if ((gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).plate <= 0) {
                        continue;
                    }
                    if ((gTeamSel->cells[i + gTeamSel->base][(gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).row * 7 + (gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).col]).id != 0xA1) {
                        TeamSel_ClipGoto((i + gTeamSel->base) + 5, (i + gTeamSel->base), 2, "fl_ok");
                        if ((gTeamSel->cells[i + gTeamSel->base][(gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).row * 7 + (gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).col]).id == 0xA3) {
                            ItemPanel_SetChara((i + gTeamSel->base), (gTeamSel->side[i + gTeamSel->base])->chara, (gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).customCol + (gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).customRow * 7, 0, 1);
                        } else {
                            ItemPanel_SetChara((i + gTeamSel->base), (gTeamSel->side[i + gTeamSel->base])->chara, (gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).row * 7 + (gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).col,
                                          (gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).plate - 1, 0);
                        }
                        ItemPanel_Show((i + gTeamSel->base));
                        (gTeamSel->side[i + gTeamSel->base])->flags |= 0x800;
                        (gTeamSel->side[i + gTeamSel->base])->state = 3;
                    }
                } else if ((*TeamSel_InputPad(i)).gamePressed & 0x200) {
                    Flash_GotoLabel(&gTeamSel->flash[(i + gTeamSel->base) + 5], "fl_color_in", 1);
                    TeamSel_ClipGoto((i + gTeamSel->base) + 5, (i + gTeamSel->base), 2, "fl_ok");
                    TeamSel_ClipGoto((i + gTeamSel->base) + 5, (i + gTeamSel->base), 5, "fl_on_start");
                    (gTeamSel->side[i + gTeamSel->base])->state = 5;
                    Snd_PlaySe(1, 1);
                } else if ((*TeamSel_InputPad(i)).gamePressed & 0x400) {
                    Flash_GotoLabel(&gTeamSel->flash[(i + gTeamSel->base) + 5], "fl_custom_cansel", 1);
                    TeamSel_ClipGoto((i + gTeamSel->base) + 5, (i + gTeamSel->base), 2, "fl_off_start");
                    if ((gTeamSel->side[i + gTeamSel->base])->flags & 0x40) {
                        TeamSel_ClipGoto((i + gTeamSel->base) + 3, (i + gTeamSel->base), 1, "fl_on_start");
                        (gTeamSel->side[i + gTeamSel->base])->state = 1;
                    } else if ((gTeamSel->side[i + gTeamSel->base])->flags & 0x80) {
                        TeamSel_ClipGoto((i + gTeamSel->base) + 3, (i + gTeamSel->base), 7, "fl_on_start");
                        (gTeamSel->side[i + gTeamSel->base])->state = 7;
                    } else {
                        TeamSel_ClipGoto((i + gTeamSel->base) + 3, (i + gTeamSel->base), 0, "fl_on_start");
                        (gTeamSel->side[i + gTeamSel->base])->state = 0;
                    }
                    Snd_PlaySe(1, 2);
                }
                break;

            case 3:

                {
                    r = ({ __auto_type __r2l29 = (TeamSel_PadNumber(i)); __auto_type __r2l30 = ((i + gTeamSel->base)); ItemPanel_Input(__r2l30, __r2l29); });
                }



                if (r > 0) {
                    ItemHelp_Open();
                    gTeamSel->help = r - 1;
                    (gTeamSel->side[i + gTeamSel->base])->state = 4;
                } else if (r < 0) {
                    ItemPanel_Hide((i + gTeamSel->base));
                    (gTeamSel->side[i + gTeamSel->base])->flags &= ~0x800;
                    TeamSel_ClipGoto((i + gTeamSel->base) + 5, (i + gTeamSel->base), 2, "fl_on_start");
                    (gTeamSel->side[i + gTeamSel->base])->state = 2;
                }
                break;

            case 4:
                if ((*TeamSel_InputPad(i)).gamePressed & 0x600) {
                    ItemHelp_Close();
                    (gTeamSel->side[i + gTeamSel->base])->state = 3;
                    Snd_PlaySe(1, 2);
                }
                break;

            case 5:
                if ((*TeamSel_InputPad(i)).gameRepeat & 1) {
                    TeamSel_ClipGoto((i + gTeamSel->base) + 5, (i + gTeamSel->base), 5, "fl_off_start");
                    (gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).color--;
                    if ((gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).color < 0) {
                        (gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).color = gTeamSel->colorCount[(i + gTeamSel->base)] - 1;
                    }
                    TeamSel_ClipGoto((i + gTeamSel->base) + 5, (i + gTeamSel->base), 5, "fl_on_start");
                    Snd_PlaySe(1, 0);
                } else if ((*TeamSel_InputPad(i)).gameRepeat & 2) {
                    TeamSel_ClipGoto((i + gTeamSel->base) + 5, (i + gTeamSel->base), 5, "fl_off_start");
                    (gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).color++;
                    if (!((gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).color < gTeamSel->colorCount[(i + gTeamSel->base)])) {
                        (gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).color = 0;
                    }
                    TeamSel_ClipGoto((i + gTeamSel->base) + 5, (i + gTeamSel->base), 5, "fl_on_start");
                    Snd_PlaySe(1, 0);
                } else if ((*TeamSel_InputPad(i)).gamePressed & 0x200) {

                    (gTeamSel->side[i + gTeamSel->base])->mask = 0;
                    Flash_GotoLabel(&gTeamSel->flash[(i + gTeamSel->base) + 5], "fl_color_ok", 1);
                    Flash_GotoLabel(&gTeamSel->flash[(i + gTeamSel->base) + 3], "fl_out", 1);
                    Flash_GotoLabel(&gTeamSel->flash[(i + gTeamSel->base) + 1], "fl_in", 1);
                    TeamSel_ClipGoto((i + gTeamSel->base) + 5, (i + gTeamSel->base), 5, "fl_ok");
                    TeamSel_ClipGoto((i + gTeamSel->base) + 5, (i + gTeamSel->base), 2, "fl_off_start");
                    if ((gTeamSel->side[i + gTeamSel->base])->flags & 0x40) {
                        (gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).chara = (gTeamSel->side[i + gTeamSel->base])->chip[0][(gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).form];
                        if ((gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).plate != 0) {
                            if ((gTeamSel->cells[i + gTeamSel->base][(gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).row * 7 + (gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).col]).id == 0xA3) {
                                ((gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).items) = ((TsSave * __ptr32 __uptr )gSaveData)->rec[(gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).customCol + (gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).customRow * 7].items;
                            } else {
                                ((gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).items) = ((TsSave * __ptr32 __uptr )gSaveData)->custom[(gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).row * 7 + (gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).col].set[(gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).plate - 1];
                            }
                        } else {
                            memset(&((gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).items), 0, sizeof(TsItemSet));
                        }
                        TeamSel_ClipGoto((i + gTeamSel->base) + 3, (i + gTeamSel->base), 1, "fl_off_start");
                    } else if ((gTeamSel->side[i + gTeamSel->base])->flags & 0x80) {
                        (gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).chara = (gTeamSel->side[i + gTeamSel->base])->chip[0][(gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).customCol];
                        if ((gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).plate != 0) {
                            ((gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).items) = ((TsSave * __ptr32 __uptr )gSaveData)->rec[(gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).customCol + (gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).customRow * 7].items;
                        } else {
                            memset(&((gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).items), 0, sizeof(TsItemSet));
                        }
                        TeamSel_ClipGoto((i + gTeamSel->base) + 3, (i + gTeamSel->base), 7, "fl_off_start");
                    } else {
                        if ((gTeamSel->cells[i + gTeamSel->base][(gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).row * 7 + (gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).col]).id == 0xA1) {

                            do {
                                for (;;) {
                                    idx = Rand_Range(gTeamSel->masterCount[(i + gTeamSel->base)]);
                                    if (gTeamSel->cells[(i + gTeamSel->base)][idx].id < 0xA1) {
                                        chara = gTeamSel->cells[(i + gTeamSel->base)][idx].id;
                                        break;
                                    }
                                }
                                if (gTeamSel->cells[(i + gTeamSel->base)][idx].formCount != 0) {
                                    chara = gTeamSel->cells[(i + gTeamSel->base)][idx]
                                                .form[Rand_Range(gTeamSel->cells[(i + gTeamSel->base)][idx].formCount)];
                                }
                            } while (!TeamSel_IsCharaFree((i + gTeamSel->base), chara));
                            (gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).chara = chara;
                        } else {
                            (gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).chara = (gTeamSel->side[i + gTeamSel->base])->chip[0][(gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).col];
                            idx = (gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).col + (gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).row * 7;
                        }
                        if ((gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).plate != 0) {
                            ((gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).items) = ((TsSave * __ptr32 __uptr )gSaveData)->custom[idx].set[(gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).plate - 1];
                        } else {
                            memset(&((gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).items), 0, sizeof(TsItemSet));
                        }
                        TeamSel_ClipGoto((i + gTeamSel->base) + 3, (i + gTeamSel->base), 0, "fl_off_start");
                    }
                    TeamSel_ClipGoto((i + gTeamSel->base) + 1, (i + gTeamSel->base), 6, "fl_off_start");
                    if ((gTeamSel->side[i + gTeamSel->base])->cur == (gTeamSel->side[i + gTeamSel->base])->memberCount) {

                        (gTeamSel->side[i + gTeamSel->base])->memberCount = (gTeamSel->side[i + gTeamSel->base])->cur + 1;
                        (gTeamSel->side[i + gTeamSel->base])->cur = (gTeamSel->side[i + gTeamSel->base])->memberCount;
                    }
                    TeamSel_SetTeamTex((i + gTeamSel->base));
                    TeamSel_ClipGoto((i + gTeamSel->base) + 1, (i + gTeamSel->base), 6, "fl_on_start");
                    if ((gTeamSel->side[i + gTeamSel->base])->cur == 5) {
                        (gTeamSel->side[i + gTeamSel->base])->chara = (gTeamSel->side[i + gTeamSel->base])->member[0].chara;
                        TeamSel_RequestFace((i + gTeamSel->base));
                    }
                    if ((gTeamSel->side[i + gTeamSel->base])->flags & 0x40) {
                        (gTeamSel->side[i + gTeamSel->base])->flags ^= 0x40;
                    }
                    if ((gTeamSel->side[i + gTeamSel->base])->flags & 0x80) {
                        (gTeamSel->side[i + gTeamSel->base])->flags ^= 0x80;
                    }
                    (gTeamSel->side[i + gTeamSel->base])->state = 6;
                    Snd_PlaySe(1, 1);
                } else if ((*TeamSel_InputPad(i)).gamePressed & 0x400) {
                    Flash_GotoLabel(&gTeamSel->flash[(i + gTeamSel->base) + 5], "fl_color_cansel", 1);
                    TeamSel_ClipGoto((i + gTeamSel->base) + 5, (i + gTeamSel->base), 5, "fl_off_start");
                    TeamSel_ClipGoto((i + gTeamSel->base) + 5, (i + gTeamSel->base), 2, "fl_on_start");
                    (gTeamSel->side[i + gTeamSel->base])->state = 2;
                    Snd_PlaySe(1, 2);
                }
                break;

            case 6:
                if ((*TeamSel_InputPad(i)).gameRepeat & 1) {
                    TeamSel_ClipGoto((i + gTeamSel->base) + 1, (i + gTeamSel->base), 6, "fl_off_start");
                    (gTeamSel->side[i + gTeamSel->base])->cur--;
                    if ((gTeamSel->side[i + gTeamSel->base])->cur < 0) {
                        (gTeamSel->side[i + gTeamSel->base])->cur = 5;
                    } else if ((gTeamSel->side[i + gTeamSel->base])->cur > (gTeamSel->side[i + gTeamSel->base])->memberCount) {
                        (gTeamSel->side[i + gTeamSel->base])->cur = (gTeamSel->side[i + gTeamSel->base])->memberCount;
                    }
                    TeamSel_ClipGoto((i + gTeamSel->base) + 1, (i + gTeamSel->base), 6, "fl_on_start");
                    if ((gTeamSel->side[i + gTeamSel->base])->cur == 5) {
                        (gTeamSel->side[i + gTeamSel->base])->chara = (gTeamSel->side[i + gTeamSel->base])->member[0].chara;
                    } else {
                        (gTeamSel->side[i + gTeamSel->base])->chara = (gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).chara;
                    }
                    TeamSel_RequestFace((i + gTeamSel->base));
                    Snd_PlaySe(1, 0);
                } else if ((*TeamSel_InputPad(i)).gameRepeat & 2) {
                    TeamSel_ClipGoto((i + gTeamSel->base) + 1, (i + gTeamSel->base), 6, "fl_off_start");
                    (gTeamSel->side[i + gTeamSel->base])->cur++;
                    if ((gTeamSel->side[i + gTeamSel->base])->cur > 5) {
                        (gTeamSel->side[i + gTeamSel->base])->cur = 0;
                    } else if ((gTeamSel->side[i + gTeamSel->base])->cur > (gTeamSel->side[i + gTeamSel->base])->memberCount) {
                        (gTeamSel->side[i + gTeamSel->base])->cur = 5;
                    }
                    TeamSel_ClipGoto((i + gTeamSel->base) + 1, (i + gTeamSel->base), 6, "fl_on_start");
                    if ((gTeamSel->side[i + gTeamSel->base])->cur == 5) {
                        (gTeamSel->side[i + gTeamSel->base])->chara = (gTeamSel->side[i + gTeamSel->base])->member[0].chara;
                    } else {
                        (gTeamSel->side[i + gTeamSel->base])->chara = (gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).chara;
                    }
                    TeamSel_RequestFace((i + gTeamSel->base));
                    Snd_PlaySe(1, 0);
                } else if ((*TeamSel_InputPad(i)).gamePressed & 0x200) {
                    if ((gTeamSel->side[i + gTeamSel->base])->cur != 5) {

                        TeamSel_SumCost((i + gTeamSel->base), 1);
                        Flash_GotoLabel(&gTeamSel->flash[(i + gTeamSel->base) + 1], "fl_out", 1);
                        Flash_GotoLabel(&gTeamSel->flash[(i + gTeamSel->base) + 3], "fl_in", 1);
                        TeamSel_ClipGoto((i + gTeamSel->base) + 1, (i + gTeamSel->base), 6, "fl_ok");
                        TeamSel_ClipGoto((i + gTeamSel->base) + 3, (i + gTeamSel->base), 0, "fl_on_start");
                        TeamSel_SetChips((i + gTeamSel->base));
                        (gTeamSel->side[i + gTeamSel->base])->chara = (gTeamSel->side[i + gTeamSel->base])->chip[0][(gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).col];
                        TeamSel_RequestFace((i + gTeamSel->base));
                        gTeamSel->backup[(i + gTeamSel->base)] = (gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]);
                        (gTeamSel->side[i + gTeamSel->base])->state = 0;
                        Snd_PlaySe(1, 1);
                    } else if ((gTeamSel->side[i + gTeamSel->base])->memberCount != 0) {


                        if (Port_CoopActive() && Port_CoopMemberPad((i + gTeamSel->base), (gTeamSel->side[i + gTeamSel->base])->memberCount) >= 0) {
                            Snd_PlaySe(1, 7); break;
                        }


                        Flash_GotoLabel(&gTeamSel->flash[(i + gTeamSel->base) + 1], "fl_out", 1);
                        TeamSel_ClipGoto((i + gTeamSel->base) + 1, (i + gTeamSel->base), 6, "fl_ok");
                        (gTeamSel->side[i + gTeamSel->base])->state = 8;
                        if (gTeamSel->players != 1 && gTeamSel->base == 0) {

                            gTeamSel->base = 1;
                            TeamSel_ClipGoto((i + gTeamSel->base) + 3, (i + gTeamSel->base), 0, "fl_on_start");
                            (gTeamSel->side[i + gTeamSel->base])->state = 0;
                        }
                        Snd_PlaySe(1, 1);
                    } else {
                        Snd_PlaySe(1, 7);
                    }
                } else if ((*TeamSel_InputPad(i)).gamePressed & 0x400) {

                    if ((gTeamSel->side[i + gTeamSel->base])->memberCount == 1) {
                        Flash_GotoLabel(&gTeamSel->flash[(i + gTeamSel->base) + 1], "fl_out", 1);
                        Flash_GotoLabel(&gTeamSel->flash[(i + gTeamSel->base) + 3], "fl_in", 1);
                        TeamSel_ClipGoto((i + gTeamSel->base) + 1, (i + gTeamSel->base), 6, "fl_ok");
                        (gTeamSel->side[i + gTeamSel->base])->cur = 0;
                        TeamSel_ClipGoto((i + gTeamSel->base) + 3, (i + gTeamSel->base), 0, "fl_on_start");
                        TeamSel_SetChips((i + gTeamSel->base));
                        (gTeamSel->side[i + gTeamSel->base])->chara = (gTeamSel->side[i + gTeamSel->base])->chip[0][(gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).col];
                        TeamSel_RequestFace((i + gTeamSel->base));
                        (gTeamSel->side[i + gTeamSel->base])->state = 0;
                    } else if ((gTeamSel->side[i + gTeamSel->base])->cur == 5) {
                        TeamSel_RemoveMember((i + gTeamSel->base), (gTeamSel->side[i + gTeamSel->base])->memberCount - 1);
                    } else if ((gTeamSel->side[i + gTeamSel->base])->cur == (gTeamSel->side[i + gTeamSel->base])->memberCount) {
                        TeamSel_RemoveMember((i + gTeamSel->base), (gTeamSel->side[i + gTeamSel->base])->cur - 1);
                        TeamSel_ClipGoto((i + gTeamSel->base) + 1, (i + gTeamSel->base), 6, "fl_off_start");
                        (gTeamSel->side[i + gTeamSel->base])->cur--;
                        TeamSel_ClipGoto((i + gTeamSel->base) + 1, (i + gTeamSel->base), 6, "fl_on_start");
                        (gTeamSel->side[i + gTeamSel->base])->chara = (gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).chara;
                        TeamSel_RequestFace((i + gTeamSel->base));
                    } else {
                        TeamSel_RemoveMember((i + gTeamSel->base), (gTeamSel->side[i + gTeamSel->base])->cur);
                        (gTeamSel->side[i + gTeamSel->base])->chara = (gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).chara;
                        TeamSel_RequestFace((i + gTeamSel->base));
                    }
                    (gTeamSel->side[i + gTeamSel->base])->memberCount--;
                    TeamSel_SetTeamTex((i + gTeamSel->base));
                    Snd_PlaySe(1, 2);
                }
                break;

            case 7:
                if ((*TeamSel_InputPad(i)).gameRepeat & 1) {
                    TeamSel_ClipGoto((i + gTeamSel->base) + 3, (i + gTeamSel->base), 7, "fl_off_start");
                    ChrGrid_MoveLeft(gTeamSel->custom[(i + gTeamSel->base)], &(gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).customCol, (gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).customRow);
                    TeamSel_ClipGoto((i + gTeamSel->base) + 3, (i + gTeamSel->base), 7, "fl_on_start");
                    (gTeamSel->side[i + gTeamSel->base])->chara = (gTeamSel->side[i + gTeamSel->base])->chip[0][(gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).customCol];
                    TeamSel_RequestFace((i + gTeamSel->base));
                    Snd_PlaySe(2, 0);
                } else if ((*TeamSel_InputPad(i)).gameRepeat & 2) {
                    TeamSel_ClipGoto((i + gTeamSel->base) + 3, (i + gTeamSel->base), 7, "fl_off_start");
                    ChrGrid_MoveRight(gTeamSel->custom[(i + gTeamSel->base)], &(gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).customCol, (gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).customRow);
                    TeamSel_ClipGoto((i + gTeamSel->base) + 3, (i + gTeamSel->base), 7, "fl_on_start");
                    (gTeamSel->side[i + gTeamSel->base])->chara = (gTeamSel->side[i + gTeamSel->base])->chip[0][(gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).customCol];
                    TeamSel_RequestFace((i + gTeamSel->base));
                    Snd_PlaySe(2, 0);
                } else if ((*TeamSel_InputPad(i)).gameRepeat & 8) {
                    Flash_GotoLabel(&gTeamSel->flash[(i + gTeamSel->base) + 3], "fl_reel_down", 1);
                    (gTeamSel->side[i + gTeamSel->base])->mask = 1;
                    TeamSel_ClipGoto((i + gTeamSel->base) + 3, (i + gTeamSel->base), 7, "fl_off_start");
                    ChrGrid_MoveUp(gTeamSel->custom[(i + gTeamSel->base)], &(gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).customCol, &(gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).customRow, 2);
                    TeamSel_ClipGoto((i + gTeamSel->base) + 3, (i + gTeamSel->base), 7, "fl_on_start");
                    TeamSel_SetCustomChips((i + gTeamSel->base));
                    (gTeamSel->side[i + gTeamSel->base])->chara = (gTeamSel->side[i + gTeamSel->base])->chip[0][(gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).customCol];
                    TeamSel_RequestFace((i + gTeamSel->base));
                    Snd_PlaySe(2, 2);
                } else if ((*TeamSel_InputPad(i)).gameRepeat & 4) {
                    Flash_GotoLabel(&gTeamSel->flash[(i + gTeamSel->base) + 3], "fl_reel_up", 1);
                    (gTeamSel->side[i + gTeamSel->base])->mask = 1;
                    TeamSel_ClipGoto((i + gTeamSel->base) + 3, (i + gTeamSel->base), 7, "fl_off_start");
                    ChrGrid_MoveDown(gTeamSel->custom[(i + gTeamSel->base)], &(gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).customCol, &(gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).customRow, 2);
                    TeamSel_ClipGoto((i + gTeamSel->base) + 3, (i + gTeamSel->base), 7, "fl_on_start");
                    TeamSel_SetCustomChips((i + gTeamSel->base));
                    (gTeamSel->side[i + gTeamSel->base])->chara = (gTeamSel->side[i + gTeamSel->base])->chip[0][(gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).customCol];
                    TeamSel_RequestFace((i + gTeamSel->base));
                    Snd_PlaySe(2, 1);
                } else if ((*TeamSel_InputPad(i)).gamePressed & 0x200) {
                    if (!TeamSel_FitsDp((i + gTeamSel->base), (gTeamSel->side[i + gTeamSel->base])->chara)) {
                        Snd_PlaySe(1, 7);
                    } else if ((gTeamSel->custom[i + gTeamSel->base][(gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).customCol + (gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).customRow * 7]).formCount != 0) {
                        (gTeamSel->side[i + gTeamSel->base])->flags |= 0x40;
                        if (!((gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).form < (gTeamSel->custom[i + gTeamSel->base][(gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).customCol + (gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).customRow * 7]).formCount)) {
                            (gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).form = 0;
                        }
                        Flash_GotoLabel(&gTeamSel->flash[(i + gTeamSel->base) + 3], "fl_form", 1);
                        (gTeamSel->side[i + gTeamSel->base])->mask = 1;
                        TeamSel_ClipGoto((i + gTeamSel->base) + 3, (i + gTeamSel->base), 7, "fl_off_start");
                        TeamSel_ClipGoto((i + gTeamSel->base) + 3, (i + gTeamSel->base), 1, "fl_on_start");
                        TeamSel_SetFormChips((i + gTeamSel->base));
                        (gTeamSel->side[i + gTeamSel->base])->chara = (gTeamSel->side[i + gTeamSel->base])->chip[0][(gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).form];
                        TeamSel_RequestFace((i + gTeamSel->base));
                        (gTeamSel->side[i + gTeamSel->base])->state = 1;
                        Snd_PlaySe(2, 0x29);
                    } else if (TeamSel_IsCharaFree((i + gTeamSel->base), (gTeamSel->side[i + gTeamSel->base])->chara)) {
                        Flash_GotoLabel(&gTeamSel->flash[(i + gTeamSel->base) + 5], "fl_custom_in", 1);
                        TeamSel_ClipGoto((i + gTeamSel->base) + 3, (i + gTeamSel->base), 7, "fl_ok");
                        gTeamSel->plateCount[(i + gTeamSel->base)] = (gTeamSel->battleType == 2) ? 1 : 2;
                        if (!((gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).plate < gTeamSel->plateCount[(i + gTeamSel->base)])) {
                            (gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).plate = 0;
                        }
                        TeamSel_ClipGoto((i + gTeamSel->base) + 5, (i + gTeamSel->base), 2, "fl_on_start");
                        gTeamSel->colorCount[(i + gTeamSel->base)] = ChrTbl_WrapCostume((gTeamSel->side[i + gTeamSel->base])->chara, &(gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).color);
                        (gTeamSel->side[i + gTeamSel->base])->state = 2;
                        Snd_PlaySe(1, 1);
                    } else {
                        Snd_PlaySe(1, 7);
                    }
                } else if ((*TeamSel_InputPad(i)).gamePressed & 0x400) {
                    (gTeamSel->side[i + gTeamSel->base])->flags ^= 0x80;
                    Flash_GotoLabel(&gTeamSel->flash[(i + gTeamSel->base) + 3], "fl_form", 1);
                    (gTeamSel->side[i + gTeamSel->base])->mask = 1;
                    TeamSel_ClipGoto((i + gTeamSel->base) + 3, (i + gTeamSel->base), 7, "fl_off_start");
                    TeamSel_ClipGoto((i + gTeamSel->base) + 3, (i + gTeamSel->base), 0, "fl_on_start");
                    TeamSel_SetChips((i + gTeamSel->base));
                    (gTeamSel->side[i + gTeamSel->base])->chara = (gTeamSel->side[i + gTeamSel->base])->chip[0][(gTeamSel->side[i + gTeamSel->base]->member[gTeamSel->side[i + gTeamSel->base]->cur]).col];
                    TeamSel_RequestFace((i + gTeamSel->base));
                    (gTeamSel->side[i + gTeamSel->base])->state = 0;
                    Snd_PlaySe(2, 0x29);
                }
                break;

            case 8:
                if (gTeamSel->flags & 4) {
                    continue;
                }
                if (gTeamSel->side[(i + gTeamSel->base) ^ 1]->state == 8) {

                    Flash_GotoLabel(&gTeamSel->flash[0], "fl_map", 1);
                    IconWin_Open();
                    TeamSel_ClipGoto(0, 0, 9, "fl_on_start");
                    gTeamSel->flags |= 4;
                    gTeamSel->faceMask = 1;
                    gTeamSel->stage->state = 9;
                } else if ((*TeamSel_InputPad(i)).gamePressed & 0x400) {

                    Flash_GotoLabel(&gTeamSel->flash[(i + gTeamSel->base) + 1], "fl_fast_in", 1);
                    TeamSel_ClipGoto((i + gTeamSel->base) + 1, (i + gTeamSel->base), 6, "fl_on_start");
                    (gTeamSel->side[i + gTeamSel->base])->state = 6;
                    Snd_PlaySe(1, 2);
                }
                break;
            }
        }
    }
}
# 2671 "/tmp/bt3-af-1213-gt/src/menu/menu_e_b.c"
s32 TeamSel_Run(s32 section) {

    s32 modern=Port_ModSelectEnabled(),scenarioLocked=0,retryDraft=0,previewFocus;
    u32 previewSince;

    s32 result = 1;
    s32 i;
    s32 j;
    s32 bgm;
    s32 timeLimit;
    s32 cpuLevel;


modern_restart:
    retryDraft=0;previewFocus=-1;previewSince=0;sModernPreviewReady=0;
    if(modern&&!Port_ModSelectRun())return 0;
    scenarioLocked=modern&&Port_ScenarioActive()&&Port_ScenarioStage()>=0;

    TeamSel_Init(section);

    if(modern){
        int selectedMusic=scenarioLocked?Port_ScenarioBgm():Port_ModSelectMusic();
        if(selectedMusic<0)selectedMusic=Port_ModSelectMusic();
        MsPick root;for(i=0;i<2;i++){
            Port_ModSelectPlan(&root,i);
            gTeamSel->side[i]->memberCount=1;gTeamSel->side[i]->cur=0;
            memset(&gTeamSel->side[i]->member[0],0,sizeof(TsMember));
            gTeamSel->side[i]->member[0].chara=root.chara;
            gTeamSel->side[i]->member[0].color=root.costume;
            {int j;for(j=0;j<8;j++)gTeamSel->side[i]->member[0].items.id[j]=(u16)root.items[j];}
            gTeamSel->side[i]->chara=root.chara;gTeamSel->side[i]->state=8;
            TeamSel_RequestFace(i);
        }
        Flash_GotoLabel(&gTeamSel->flash[0],"fl_map",1);IconWin_Open();
        TeamSel_ClipGoto(0,0,9,"fl_on_start");
        gTeamSel->flags|=4;gTeamSel->faceMask=1;gTeamSel->stage->state=9;
        Port_ModernStageLists();sModernStageMusic=0;sModernStageCursor=0;
        if (scenarioLocked) {
            gTeamSel->stage->stage = Port_ScenarioStage();
        } else {
            sModernStageCursor = Port_ModernStageRestore(gTeamSel->stage->stage);
            gTeamSel->stage->stage = gTeamSel->stageIds[sModernStageCursor];
            gTeamSel->stage->col = sModernStageCursor % 6;
            gTeamSel->stage->row = sModernStageCursor / 6;
        }
        gTeamSel->stage->bgm = gTeamSel->stage->bgmCursor = gTeamSel->bgmCount > 1 ? 1 : 0;
        for(i=0;i<gTeamSel->bgmCount;i++)if(gTeamSel->bgmIds[i]==selectedMusic){gTeamSel->stage->bgm=gTeamSel->stage->bgmCursor=i;break;}
        {
            int initialSong = scenarioLocked ? selectedMusic : gTeamSel->bgmIds[gTeamSel->stage->bgm];
            if (initialSong == 0x18) sModernRandomBgm = Port_ModernRandomSong();
            sModernAudibleSong = sModernWantedSong = initialSong == 0x18 ? sModernRandomBgm : initialSong;
            sModernMusicVolume = 64;
            Bgm_Play(((sModernAudibleSong) >= 0x1A && (sModernAudibleSong) < 0x1A + 256 ? 0xD48 + 73000 + ((sModernAudibleSong) - 0x1A) : 0x10B16 + (sModernAudibleSong)));
        }

        if(scenarioLocked){gTeamSel->flags|=0x10;gTeamSel->timer=0;Port_ModernStageSnapshot(0);}
        else Port_ModernStageSnapshot(1);
    }

    ColorFade_StartIn(0, 0, 0, 0x14);
    while (1) {
        Gfx_BeginFrame();
        TeamSel_UpdateFaceLoad();
        if (!modern) TeamSel_UpdateStageLoad();

        {extern void PortInput_KeyboardContext(u32);PortInput_KeyboardContext(TeamSel_KeyboardMask());}

        Pad_Update();
        Snd_Update();
        ColorFade_Update();
        if (!(gProgress->flags & 0x100)) {
            TeamSel_Update();
        }
        if (modern && !scenarioLocked) {
            const int id = gTeamSel->stage->stage;
            const u32 now = (u32)SDL_GetTicks();
            Pad * __ptr32 __uptr pad = Port_Pad(0);
            const u32 navigation = 0x00000080 | 0x00000020 | 0x00000010 | 0x00000040 |
                0x00010000 | 0x00020000 | 0x00080000 | 0x00040000 |
                0x00000100 | 0x00000200;
            const int busy = sModernStageMusic || id == 0x23 ||
                (gTeamSel->flags & 0x10) || (gProgress->flags & 0x100) ||
                (pad->held & navigation) || (pad->pressed & (0x00004000 | 0x00008000 | 0x00001000 | 0x00000400));
            if (busy || id != previewFocus) {
                Port_StagePreviewCancelPending();
                previewFocus = id;
                previewSince = now;
                sModernPreviewReady = 0;
            } else if ((u32)(now - previewSince) >= 650 && gTeamSel->faceState == 4) {
                sModernPreviewReady = Port_StagePreviewStep(id);
            }
            Port_ModernStageSnapshot(1);
        }

        if(!modern){TeamSel_Draw();Font_FlushAll();}
        ColorFade_Draw();
        Gfx_EndFrame(1);
        Dma_Flush();
        File_Stub264D90();
        if (gProgress->flags & 0x100) {
            continue;
        }
        if (ColorFade_IsFadingOut()) {
            Bgm_FadeOutStep();
            continue;
        }
        if (ColorFade_IsOutDone()) {
            if ((gTeamSel->faceState == 4 || gTeamSel->stageState == 4)

                && (!modern || gTeamSel->faceState == 4)

            ) {
                break;
            }
            continue;
        }
        if (gTeamSel->flags & 0x10) {
            if (--gTeamSel->timer == -1) {

                ColorFade_StartOut(0, 0, 0, 0x14);
                ((TsProgress * __ptr32 __uptr )gProgress)->team[0] = *(TsTeam * __ptr32 __uptr )gTeamSel->side[0];
                ((TsProgress * __ptr32 __uptr )gProgress)->team[1] = *(TsTeam * __ptr32 __uptr )gTeamSel->side[1];
                ((TsProgress * __ptr32 __uptr )gProgress)->stageCell = gTeamSel->stage->col + gTeamSel->stage->row * 6;
                ((TsProgress * __ptr32 __uptr )gProgress)->bgm = gTeamSel->bgmIds[gTeamSel->stage->bgm];
            }
            continue;
        }

        if (modern && !sModernStageMusic && (Port_Pad(0)->pressed & (0x00001000 | 0x00000400))){
            {extern int Port_ScenarioActive(void);retryDraft=Port_ScenarioActive()?0:1;}result=0;break;
        }

        if (modern) {
            Port_ModernStageInput();
            Port_ModernMusicTick();
        } else TeamSel_Input(&result);
    }
    if (modern) {
        Port_StagePreviewEnd();
        sModernPreviewReady = 0;
        Port_ModernStageSnapshot(0);
    }

    if (result != 0) {
        s32 handicap[2] = { 1, 1 };



        if (gTeamSel->stage->stage == 0x23 && sPortStagesAdded) {
            do {
                gTeamSel->stage->stage = gTeamSel->stageIds[Rand_Range(gTeamSel->stageCount)];
            } while (gTeamSel->stage->stage == 0x23 || gTeamSel->stage->stage == 0x3E ||
                     gTeamSel->stage->stage == 0x3F || (!modern && gTeamSel->stage->stage >= 0x3E));
        }

        if (gTeamSel->stage->stage == 0x23) {
            do {
                gTeamSel->stage->stage = gTeamSel->stageIds[Rand_Range(gTeamSel->stageCount - 1)];
            } while (gTeamSel->stage->stage >= 0x23);
        }
        bgm = gTeamSel->bgmIds[gTeamSel->stage->bgm];
        if (bgm == 0x18) {
            bgm = (sPortSongsAdded ? Port_ModernRandomSong() : Rand_Range(9) + 8);
        }

        if (scenarioLocked && Port_ScenarioBgm() >= 0) bgm = Port_ScenarioBgm();
        if (modern) Port_LogSelectionIds(gTeamSel->stage->stage, bgm);
        {extern void Port_NativeRulesApply(void);Port_NativeRulesApply();}

        switch (gSaveData->rule[0]) {
        case 0:
            timeLimit = 1;
            break;
        case 1:
            timeLimit = 2;
            break;
        case 2:
            timeLimit = 3;
            break;
        case 3:
            timeLimit = 4;
            break;
        case 4:
            timeLimit = 0;
            break;
        default:
            timeLimit = 5;
            break;
        }
        handicap[0] = gSaveData->rule[3] ^ 1;
        handicap[1] = gSaveData->rule[4] ^ 1;
        cpuLevel = CpuLevel_FromSetting(gSaveData->rule[1]);

        { extern int Port_StoryActive(void),Port_StoryCpuLevel(void);
          if(Port_StoryActive())cpuLevel=Port_StoryCpuLevel(); }

        Battle_ClearWork();
        ({ __auto_type __r2l31 = (gSaveData->rule[5] ^ 1); __auto_type __r2l32 = (gTeamSel->stage->stage); __auto_type __r2l33 = (gSaveData->rule[2]); __auto_type __r2l34 = (Port_ModesFight()==3 ? 0 : timeLimit); __auto_type __r2l35 = (bgm); __auto_type __r2l36 = (Port_ModesFight()==3 ? 6 : 0); __auto_type __r2l37 = (Port_CoopActive() || gTeamSel->players == 1); BattleSetup_SetRule(__r2l37, __r2l36, __r2l35, __r2l34, __r2l33, __r2l32, __r2l31); });
        if (modern) {
            MsPick root;for(i=0;i<2;i++){Port_ModSelectPlan(&root,i);BattleSetup_SetSide(i,root.pad>=0?0:2,root.pad>=0?root.pad:i,1,1,1,0,0);}
        } else if (Port_CoopActive()) {
            for (i = 0; i < 2; i++) {
                s32 leader = Port_CoopLeader(i);
                BattleSetup_SetSide(i, leader >= 0 ? 0 : 2, leader >= 0 ? leader : i,
                    gTeamSel->side[i]->memberCount, 1, 1, 0, 0);
            }
        } else
        switch (gTeamSel->players) {
        case 0:
            BattleSetup_SetSide(0, 0, 0, gTeamSel->side[0]->memberCount, 1, 1, 0, 0);
            BattleSetup_SetSide(1, 2, 1, gTeamSel->side[1]->memberCount, handicap[1], 1, 0, 0);
            break;
        case 1:
            BattleSetup_SetSide(0, 0, 0, gTeamSel->side[0]->memberCount, 1, 1, 0, 0);
            BattleSetup_SetSide(1, 0, 1, gTeamSel->side[1]->memberCount, 1, 1, 0, 0);
            break;
        case 2:
            BattleSetup_SetSide(0, 2, 0, gTeamSel->side[0]->memberCount, handicap[0], 1, 0, 0);
            BattleSetup_SetSide(1, 2, 1, gTeamSel->side[1]->memberCount, handicap[1], 1, 0, 0);
            break;
        }
        for (i = 0; i < 2; i++) {
            for (j = 0; j < gTeamSel->side[i]->memberCount; j++) {
                BattleSetup_SetMember(i, j, gTeamSel->side[i]->member[j].chara, gTeamSel->side[i]->member[j].color,
                                      0, cpuLevel, 0xc80000p-17f, gTeamSel->side[i]->member[j].items.id);
            }
        }
        BattleSetup_Finish();
    }

    if(modern){extern void File_CancelRequests(void);File_CancelRequests();}

    TeamSel_Term();
    Dma_ResetBuffers();

    {extern void PortInput_KeyboardContext(u32);PortInput_KeyboardContext(0);}


    if(retryDraft)goto modern_restart;

    return result;
}


# 1 "port/include/mod_select_game.inc" 1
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
# 2 "port/include/mod_select_game.inc" 2

# 1 "port/include/tag_tournament_theme.h" 1



static int TT_ThemeStage(int type,int other){switch(type){case 0:return 4;case 1:return 40;case 2:return 6;case 3:return other>=0?other:7;case 4:return 19;default:return 4;}}
static int TT_ThemeMusic(int type){switch(type){case 0:return 0x10B29;case 1:case 3:return 0x10B18;case 2:return 0x10B24;default:return 0x10B1B;}}
# 4 "port/include/mod_select_game.inc" 2
static MsPick *sMsTourOutput;static int sMsTourSize;
extern void Port_ChrViewTournament(int);
# 1 "port/include/mod_scenarios.h" 1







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
# 7 "port/include/mod_select_game.inc" 2
extern int Port_StoryActive(void);
static TsCell sMsCatalog[512];

static int ms_roster_key(int cid){return RosterEraKey(cid==285?255:cid);}
static void ms_sort_catalog(MsView *v){
 int i,j;for(i=1;i<v->roster_count;i++){
  int cid=v->roster[i],key=ms_roster_key(cid);TsCell cell=sMsCatalog[i];
  for(j=i;j>0&&ms_roster_key(v->roster[j-1])>key;j--){v->roster[j]=v->roster[j-1];sMsCatalog[j]=sMsCatalog[j-1];}
  v->roster[j]=cid;sMsCatalog[j]=cell;
 }
}

extern void ChrView_Init(void),ChrView_Update(void),ChrView_Term(void);
extern s32 ChrView_Show(s32,s32,s32),ChrView_Hide(void),ChrView_IsLoading(void);
extern void Port_MenuScene3D(int),OrbitCam_SetPadLocked(s32);
extern int PortInput_PlayerAvailable(int);
extern void PortInput_KeyboardContext(u32);
extern int Port_Setting(const char*,int);
extern void Port_SettingSave(const char*,int),Port_SettingsWrite(void);
extern s32 Job_Run(void);
extern void Port_ModSelectTrace(int,int,int);
extern int Port_ModSelectTakeMouse(void);
extern int Port_Beta8FormList(int,int*,int);
extern int Port_Beta8IsAnyTransform(int);
extern int Port_HasBeta25DLC(void),Port_IsBeta25(void);
extern int Port_RosterPotaraRead(int),Port_RosterPotaraWrite(int,int);
static int ms_next_costume(int c,int current,int delta){int n=ChrTbl_WrapCostume(c,0),next=current,k;if(n<1||n>8)return current;for(k=0;k<n;k++){next=(next+(delta<0?-1:1)+n)%n;if(Port_Beta8CostumeSelectable(c,next)&&Port_ModSelectCostumeOk(c,next))return next;}return current;}
static int ms_first_empty(MsView *v){int i;for(i=0;i<v->total;i++)if(v->pick[i].chara<0)return i;return -1;}


static int ms_root_outfit(int root,int form,int formOutfit){
 int n=ChrTbl_WrapCostume(root,0),k;if(form==root)return formOutfit;if(root<0||n<1)return -1;if(n>8)n=8;
 if(formOutfit>=0&&formOutfit<n&&Port_ModSelectCostumeOk(root,formOutfit)&&Port_Beta8FormAllowed(root,formOutfit,form)&&Port_Beta8TransformCostume(root,formOutfit,form)==formOutfit)return formOutfit;
 for(k=0;k<n;k++)if(Port_ModSelectCostumeOk(root,k)&&Port_Beta8FormAllowed(root,k,form)&&Port_Beta8TransformCostume(root,k,form)==formOutfit)return k;
 return -1;
}
extern int Port_WishCharaOpen(int);
static void ms_refresh_forms(MsView*v,int source,int outfit,int keep){
 int all[10],n=Port_Beta8FormList(v->roster[v->cursor],all,10),i,count=0,base=v->roster[v->cursor],bo=ms_root_outfit(base,source,outfit);
 if(!n){n=sMsCatalog[v->cursor].formCount;if(n>(int)(sizeof(sMsCatalog[0].form)/sizeof(sMsCatalog[0].form[0])))n=(int)(sizeof(sMsCatalog[0].form)/sizeof(sMsCatalog[0].form[0]));for(i=0;i<n;i++)all[i]=sMsCatalog[v->cursor].form[i];}
 for(i=0;i<n;i++){int tc,ok,selectStandalone=(base==291&&all[i]>=291&&all[i]<=294);
  if(bo>=0){tc=all[i]==source?outfit:all[i]==base?bo:Port_Beta8TransformCostume(base,bo,all[i]);ok=all[i]==source||Port_Beta8FormAllowed(base,bo,all[i]);}
  else{tc=all[i]==source?outfit:Port_Beta8TransformCostume(source,outfit,all[i]);ok=all[i]==base||Port_Beta8FormAllowed(source,outfit,all[i]);}
  if(Port_WishCharaOpen(all[i])&&(selectStandalone||ok)&&Port_ModSelectCostumeOk(all[i],tc))v->forms[count++]=all[i];}
 v->form_count=count;v->form_cursor=0;for(i=0;i<count;i++)if(v->forms[i]==keep)v->form_cursor=i;
}
static int ms_favorite(int chara, int toggle) {
 char key[40];
 if(chara<0)return 0;
 snprintf(key,sizeof(key),"mod_favorite_%d",chara);
 int marked=Port_Setting(key,0);
 if(toggle){Port_SettingSave(key,!marked);Port_SettingsWrite();}
 return marked;
}
static int ms_view_chara(const MsView *v){return v->phase==0?-1:v->phase==3?v->pick[0].chara:v->phase==2?v->forms[v->form_cursor]:v->roster[v->cursor];}
static void ms_potara_status(MsView *view) {
 int chara = ms_view_chara(view);
 view->potara_available = (view->phase == 1 || view->phase == 2) &&
     view->mode >= 1 && view->mode <= 3 && !Port_ScenarioActive() &&
     chara >= 0 && chara < 1024;
 if (view->potara_available) {
  view->potara_red = Port_PotaraRedEnabled(chara);
  view->potara_bars = Port_PotaraHealthBars(chara);
 }
}


static int ms_potara_input(MsView *view, const Pad *pad) {
 const unsigned red = 0x00000002 | 0x00000004, life = 0x00000100 | 0x00000200;
 int chara = ms_view_chara(view);
 ms_potara_status(view);
 if (!view->potara_available) return 0;
 if (view->potara_draft) {
  if (pad->pressed & (0x00001000 | 0x00002000)) {
   view->potara_draft = 0;
   Snd_PlaySe(1, 2);
  } else if (pad->pressed & 0x00004000) {
   Port_PotaraSetOptions(chara, view->potara_red, view->potara_draft);
   view->potara_draft = 0;
   Snd_PlaySe(1, 1);
  } else if ((pad->repeat & (0x00000080 | 0x00010000)) && view->potara_draft > 1) {
   view->potara_draft--;
  } else if ((pad->repeat & (0x00000020 | 0x00020000)) && view->potara_draft < 100) {
   view->potara_draft++;
  }
  return 1;
 }
 if ((pad->held & red) == red && (pad->pressed & red)) {
  Port_PotaraSetOptions(chara, !view->potara_red, view->potara_bars);
  Snd_PlaySe(1, 1);
  return 1;
 }
 if ((pad->held & life) == life && (pad->pressed & life)) {
  view->potara_draft = view->potara_bars ? view->potara_bars : 100;
  Snd_PlaySe(1, 1);
  return 1;
 }
 return 0;
}
static void ms_review(MsView*v){v->phase=3;v->slot=-1;v->cursor=0;v->form_count=0;v->error=0;}

static int ms_save_cell(int chara){
 int i,j,host=Port_Beta8StockAlias(chara);if(host<0)host=chara;
 for(i=0;i<97&&i<(int)(sizeof(sMsAuthored)/sizeof(sMsAuthored[0]));i++){
  if(sMsAuthored[i].id==chara||sMsAuthored[i].id==host)return i;
  for(j=0;j<sMsAuthored[i].formCount;j++)if(sMsAuthored[i].form[j]==chara||sMsAuthored[i].form[j]==host)return i;
 }return -1;
}
int Port_ModSelectSaveCell(int chara){return ms_save_cell(chara);}
static int ms_potara_identity(int chara){
 int owner=Port_Beta8SelectFormOwner(chara),i,j;
 if(owner>=0)return owner;
 for(i=0;i<(int)(sizeof(sMsAuthored)/sizeof(sMsAuthored[0]));++i)
  if(sMsAuthored[i].id==chara)return chara;
 for(i=0;i<(int)(sizeof(sMsAuthored)/sizeof(sMsAuthored[0]));++i)
  for(j=0;j<sMsAuthored[i].formCount;++j)
   if(sMsAuthored[i].form[j]==chara)return sMsAuthored[i].id;
 return chara;
}
static int ms_potara_cell(int chara){
 int owner=ms_potara_identity(chara),i;
 if(owner<161){
  int cell=ms_save_cell(owner);
  return cell>=0?cell:ms_save_cell(chara);
 }

 for(i=0;i<97&&i<(int)(sizeof(sMsAuthored)/sizeof(sMsAuthored[0]));++i)
  if(sMsAuthored[i].id==owner)return i;
 return -1;
}
static unsigned ms_potara_value(int chara){
 if(chara<0||chara>=1024)return 0;
 int cell=ms_potara_cell(chara);
 if(cell>=0)return gSaveData->custom[cell].unk36;
 unsigned saved=(unsigned)Port_RosterPotaraRead(ms_potara_identity(chara));
 if(saved&0x4000)return saved&(0x8000 | 0x007F);

 cell=ms_save_cell(ms_potara_identity(chara));
 return cell>=0?gSaveData->custom[cell].unk36&(0x8000 | 0x007F):0;
}
int Port_PotaraRedEnabled(int chara){
 return (ms_potara_value(chara)&0x8000)!=0;
}
int Port_PotaraHealthBars(int chara){
 int bars=ms_potara_value(chara)&0x007F;
 return bars>=1&&bars<=100?bars:0;
}
void Port_PotaraSetOptions(int chara,int red,int healthBars){
 if(chara<0||chara>=1024)return;
 int cell=ms_potara_cell(chara);u16 value=ms_potara_value(chara)&~(0x8000 | 0x007F);
 if(red)value|=0x8000;
 if(healthBars>=1&&healthBars<=100)value|=(u16)healthBars;
 if(cell>=0){
  gSaveData->custom[cell].unk36=value;
  gProgress->flags|=1;
 }else Port_RosterPotaraWrite(ms_potara_identity(chara),0x4000|value);
}
static void rb_read(int,int,u16*);
static void ms_items(MsView*v,int chara,int*out){int j;u16 custom[8];const u16*items=0;if(v->preset>=1&&v->preset<=3){rb_read(chara,v->preset-1,custom);items=custom;}if(v->preset>=4&&v->preset<18&&gSaveData->rec[v->preset-4].chara==chara)items=((TsSave *)gSaveData)->rec[v->preset-4].items.id;for(j=0;j<8;j++)out[j]=items?items[j]:0;}
static void ms_cycle_preset(MsView*v,int chara){int i;for(i=0;i<18;i++){v->preset=(v->preset+1)%18;if(v->preset<=3)return;if(gSaveData->rec[v->preset-4].chara==chara)return;}v->preset=0;}
static int ms_family(int cid){
 int i,j,owner=Port_Beta8SelectFormOwner(cid);if(owner>=0)cid=owner;
 for(i=0;i<(int)(sizeof(sMsAuthored)/sizeof(sMsAuthored[0]));i++){
  if(sMsAuthored[i].id==cid)return cid;
  for(j=0;j<sMsAuthored[i].formCount;j++)if(sMsAuthored[i].form[j]==cid)return sMsAuthored[i].id;
 }return cid;
}

typedef struct {int valid,chara,costume;} MsLastPick;
static MsLastPick sMsLastPick[3][16][10];
static MsLastPick *ms_last_pick(const MsView *v,int slot){
 if(v->mode<1||v->mode>3||slot<0||slot>=v->total||Port_ScenarioActive())return 0;
 int team=MS_Side(v,slot),ordinal=0,i;
 if(team<0||team>=16)return 0;
 for(i=0;i<slot;++i)if(MS_Side(v,i)==team)++ordinal;
 return ordinal<10?&sMsLastPick[v->mode-1][team][ordinal]:0;
}
static void ms_focus_last(MsView *v){
 MsLastPick *last=ms_last_pick(v,v->slot);
 if(!last||!last->valid)return;
 int i,root=ms_family(last->chara),pass;
 for(pass=0;pass<2;++pass)for(i=0;i<v->roster_count;++i)
  if(v->roster[i]==(pass?root:last->chara)){
  v->cursor=i;
  {int c=pass&&v->roster[i]!=last->chara?ms_root_outfit(v->roster[i],last->chara,last->costume):last->costume;
  v->costume=c>=0&&Port_ModSelectCostumeOk(v->roster[i],c)?c:0;}
  return;
 }
}

static int ms_taken(const MsView*v,int cid){(void)v;(void)cid;return 0;}
# 1 "port/include/ms_saga_input.inc" 1


static TsCell sgCells[512];
static int sgRoots[512],sgSize;
static int sg_outfit(const MsView *v,int cid){
 return v->saga==SG_AF&&cid==17&&Port_ModSelectCostumeOk(cid,4)?4:0;
}
/* Only combine reviewed alternate packs, never names or shared skeletons.
   Keep all IDs in All and use the mode's unlocked cells as the source. */
static int sg_family(int id){
 switch(id){
 case 409:return 167; case 408:return 20; case 392:return 56;
 case 337:return 58; case 375:return 210; case 383:return 62;
 case 412:return 186; case 394:return 610;
 default:return id;
 }
}
static int sg_visible(int i,int g){
 int id=sgRoots[i],j;
 if(!sg_in(id,g)||(g==SG_AF&&id==17&&!Port_ModSelectCostumeOk(17,4)))return 0;
 if(g!=SG_ALL)for(j=0;j<i;j++)
  if(sg_family(sgRoots[j])==sg_family(id)&&sg_in(sgRoots[j],g))return 0;
 return 1;
}
static int sg_costume(MsView *v,int id,int dir){
 int next=ms_next_costume(id,v->costume,dir),i;
 if(v->phase!=1||v->saga==SG_ALL||(dir>0?next>v->costume:next<v->costume))return next;
 /* Crossing the end of an outfit list also cycles the alternate release. */
 for(i=0;i<sgSize;i++){
  int alt=sgRoots[i],outfit;
  if(alt==id||sg_family(alt)!=sg_family(id)||!sg_in(alt,v->saga))continue;
  outfit=ms_next_costume(alt,dir>0?-1:0,dir);
  if(outfit<0||!Port_Beta8CostumeSelectable(alt,outfit)||!Port_ModSelectCostumeOk(alt,outfit))continue;
  v->roster[v->cursor]=alt;sMsCatalog[v->cursor]=sgCells[i];return outfit;
 }
 return next;
}
static void sg_begin(MsView *v){
 int i,g;
 sgSize=v->roster_count;
 v->saga=0;v->sagaMenu=1;v->sagaFocus=0;
 for(g=0;g<SG_COUNT;g++)v->sagaCount[g]=0;
 for(i=0;i<sgSize;i++){
  int id=v->roster[i];
  sgRoots[i]=id;sgCells[i]=sMsCatalog[i];
  for(g=0;g<SG_COUNT;g++)if(sg_visible(i,g))v->sagaCount[g]++;
 }
}
static void sg_open(MsView *v,int g){
 int i,n=0;
 if(g<0||g>=SG_COUNT||!v->sagaCount[g])return;
 v->saga=v->sagaFocus=g;
 for(i=0;i<sgSize;i++){
  int id=sgRoots[i];
  if(id>=0&&!sg_visible(i,g))continue;
  v->roster[n]=id;sMsCatalog[n++]=sgCells[i];
 }
 v->roster_count=n;v->sagaMenu=0;v->cursor=0;v->costume=sg_outfit(v,v->roster[0]);
 v->form_count=v->form_cursor=v->error=v->preset=0;
}
static int sg_input(MsView *v,unsigned pressed,unsigned repeat,unsigned held,int cmd){
 (void)held;
 int stick=!!(pressed&0x00200000)-!!(pressed&0x00100000);
 int d=(repeat&(0x00000080|0x00010000))?-1:(repeat&(0x00000020|0x00020000))?1:0;
 if(v->sagaMenu){
  int vertical=(repeat&(0x00000010|0x00080000))?-1:(repeat&(0x00000040|0x00040000))?1:0;
  if(pressed&0x00001000)return 0;
  if(cmd>=6000&&cmd<6000+SG_COUNT){sg_open(v,cmd-6000);return 1;}
  if(pressed&0x00004000){sg_open(v,v->sagaFocus);return 1;}
  if(stick)d=stick;
  if(vertical){
   int order[SG_COUNT],n=0,i,pos=0;
   for(i=0;i<SG_COUNT;i++)if(v->sagaCount[i]){if(i==v->sagaFocus)pos=n;order[n++]=i;}
   if(n){int next=pos+4*vertical;if(next<0)next=pos+4*((n-1-pos)/4);if(next>=n)next=pos%4;v->sagaFocus=order[next];}
  }else if(d)v->sagaFocus=sg_step(v->sagaCount,v->sagaFocus,d);
  if(vertical||d)Snd_PlaySe(1,0);
  return 1;
 }
 if((pressed&0x00001000)||cmd==6100){v->sagaMenu=1;v->sagaFocus=v->saga;return 1;}
 if(cmd==6101||cmd==6102||stick){
  sg_open(v,sg_step(v->sagaCount,v->saga,cmd==6101?-1:cmd==6102?1:stick));
  Snd_PlaySe(1,0);return 1;
 }
 return 0;
}
extern void Port_ChrViewRandomStage(void);
# 199 "port/include/mod_select_game.inc" 2
static int ms_random(MsView *v){
 int choices[512],n=0,i;for(i=0;i<v->roster_count;i++)if(v->roster[i]>=0&&!ms_taken(v,v->roster[i]))choices[n++]=v->roster[i];
 return n?choices[Rand_Range(n)]:-1;
}
static void ms_disabled(MsView *v){int i;for(i=0;i<v->roster_count;i++)v->disabled[i]=ms_taken(v,v->roster[i]);for(i=0;i<v->form_count;i++)v->formDisabled[i]=ms_taken(v,v->forms[i]);}
static void ms_accept(MsView *v,int chara,int costume){
 if(ms_taken(v,chara)){v->error=2;return;}v->error=0;
 v->dummy[v->slot]=0;
 v->pick[v->slot].chara=chara;v->pick[v->slot].costume=costume;ms_items(v,chara,v->pick[v->slot].items);
 v->preset=0;v->slot=ms_first_empty(v);
}
static int ms_owner(MsView *v){
 int p=v->pick[v->slot].pad,side=MS_Side(v,v->slot);
 if(p<0){int j;p=0;for(j=0;j<v->total;j++)if(MS_Side(v,j)==side&&v->pick[j].pad>=0){p=v->pick[j].pad;break;}}
 if(p<0)p=0;
 return PortInput_PlayerAvailable(p)?p:0;
}
static int ms_owners(MsView *v){
 int i,p,n=Port_ModSelectPlayerCount(),used[16]={0};
 for(i=0;i<v->total;i++){v->pick[i].team=MS_Side(v,i);v->pick[i].pad=-1;}
 for(p=0;p<n;p++){
  int team=v->mode==2?p:v->human_team[p],slot;
  for(slot=0;slot<v->total;slot++)if(MS_Side(v,slot)==team&&!used[slot])break;
  if(slot>=v->total)return 0;v->pick[slot].pad=p;used[slot]=1;
 }

 return 1;
}
static int ms_slot_for_pad(MsView *v,int p){
 int i,j,side,leader,ready;
 for(i=0;i<v->total;i++)if(v->pick[i].chara<0&&v->pick[i].pad==p)return i;
 for(i=0;i<v->total;i++)if(v->pick[i].chara<0&&v->pick[i].pad<0){
  side=MS_Side(v,i);leader=-1;ready=1;
  for(j=0;j<v->total;j++)if(MS_Side(v,j)==side&&v->pick[j].pad>=0){if(leader<0)leader=v->pick[j].pad;if(v->pick[j].chara<0)ready=0;}
  if(leader==p&&ready)return i;
  if(leader<0&&p==0){for(j=0;j<v->total;j++)if(MS_Side(v,j)<side&&v->pick[j].chara<0)ready=0;if(ready)return i;}
 }
 return -1;
}
static void ms_layout(MsView *v,int a,int b){
 int i;v->team_count=2;v->a=MS_Size(a);b=MS_Size(b);if(v->a+b>10)b=10 -v->a;v->total=v->a+b;v->slot=0;v->error=0;
 for(i=0;i<16;i++){v->pick[i].chara=-1;v->pick[i].costume=0;memset(v->pick[i].items,0,sizeof(v->pick[i].items));}
 if(!ms_owners(v))v->error=1;
}
static int ms_fill(MsView *v){int i,saved=v->slot;if(v->roster_count<1)return 0;for(i=0;i<v->total;i++)if(v->pick[i].chara<0){int c;v->slot=i;c=ms_random(v);if(c<0){v->slot=saved;return 0;}v->dummy[i]=0;v->pick[i].chara=c;v->pick[i].costume=sg_outfit(v,c);memset(v->pick[i].items,0,sizeof(v->pick[i].items));}v->slot=saved;return v->mode==4?MS_TournamentValid(v):MS_Valid(v);}

static int ms_tour_init(MsView *v){
 struct TTTeam team;int i,t=Port_TagTourDraftTeam();
 if(!Port_TagTourActive()||t<0||!Port_TagTourTeam(t,&team)||(!Port_Setting("tour_rivals",0)&&team.count!=sMsTourSize))return 0;
 v->mode=4;v->phase=1;v->a=v->total=sMsTourSize;v->team_count=0;v->stage=t;
 v->slot=0;v->cursor=0;v->player_count=Port_TagTourConfig(0);
 for(i=0;i<16;i++){memset(&v->pick[i],0,sizeof(v->pick[i]));v->pick[i].chara=-1;v->pick[i].pad=i<team.count?team.owner[i]:-1;}
 return 1;
}
static int ms_yamcha_catalog(MsView*v){
 static struct TTRandomChoice pool[(1024*8)];int n=0,i,k,j,q;
 for(i=0;i<v->roster_count;i++)if(v->roster[i]>=0){
  int root=v->roster[i],nc=ChrTbl_WrapCostume(v->roster[i],0),forms[10],nf=Port_Beta8FormList(root,forms,10);if(nf<1){forms[0]=root;nf=1;}
  for(k=0;k<nc&&k<8;k++)if(Port_ModSelectCostumeOk(root,k))for(j=0;j<nf;j++){
   int c=forms[j],co;if(!Port_Beta8FormAllowed(root,k,c))continue;co=c==root?k:Port_Beta8TransformCostume(root,k,c);
   if(co<0||co>=ChrTbl_WrapCostume(c,0)||!Port_ModSelectCostumeOk(c,co))continue;
   for(q=0;q<n;q++)if(pool[q].family==root&&pool[q].character==c&&pool[q].costume==co)break;
   if(q==n){if(n>=(1024*8))return 0;pool[n].family=root;pool[n].character=c;pool[n++].costume=co;}
  }
 }
 return Port_TagTourRandomCatalog(pool,n,0x59414d43u+(unsigned)Rand_Range(65536));
}
static int ms_yamcha_draw(MsView*v){
 int i,used[5];for(i=0;i<v->total;i++){struct TTFighter f;int j;for(j=0;j<i;j++)used[j]=v->pick[j].chara;if(!Port_TagTourRandomFighter(used,i,&f))return 0;v->pick[i].chara=f.character;v->pick[i].costume=f.costume;memset(v->pick[i].items,0,sizeof(v->pick[i].items));}
 ms_review(v);return 1;
}
static int ms_commit_draft(MsView *v){
 int i;
 if(!sMsTourOutput){
  if(!Port_ModSelectCommit(v))return 0;
  for(i=0;i<v->total;++i){
   MsLastPick *last=ms_last_pick(v,i);
   if(last){last->valid=1;last->chara=v->pick[i].chara;last->costume=v->pick[i].costume;}
  }
  return 1;
 }
 if(!MS_TournamentValid(v))return 0;
 for(i=0;i<v->total;i++)if(!Port_ModSelectCostumeOk(v->pick[i].chara,v->pick[i].costume))return 0;
 memcpy(sMsTourOutput,v->pick,v->total*sizeof(MsPick));return 1;
}




static int ms_story_fixed(MsView *v){
 int fixed;
 if(!Port_StoryActive())return -1;
 fixed=Port_ScenarioDraft(v);v->active=0;
 if(fixed!=2||!Port_ModSelectCommit(v)){
  Port_ModSelectClear();Port_ModSelectPublish(v);
  Port_ModSelectTrace(4,v->a,v->total-v->a);return 0;
 }
 Port_ModSelectPublish(v);
 Port_ModSelectTrace(3,v->a,v->total-v->a);return 1;
}

static int ms_catalog(MsView *v,int random){int i;
 {static TsCell cells[512],custom[14];int count=0,customCount=0,n=sizeof(sMsAuthored)/sizeof(sMsAuthored[0]);
  ChrGrid_Build(&count,cells,&n,sMsAuthored,&customCount,custom);
  for(i=0;i<count&&v->roster_count<512;i++){
   int cid=cells[i].id;if((cid>=641&&cid<=679)||cid<0||cid>=1024||(cid>=161&&cid<=164)||Port_Beta8SelectFormOwner(cid)>=0||!Port_ModSelectCostumeOk(cid,0))continue;
   sMsCatalog[v->roster_count]=cells[i];v->roster[v->roster_count++]=cid;
  }
 }

 {static const int ids[]={115,116,265,285,161,163,164,291,300,301,319,320,321,322,185,271,278,323,324,325,263,620,641,647,653,656,661,662,663,664,665,666,667,668,670,671,672,674,677,680};int k,j,have;for(k=0;k<(int)(sizeof(ids)/sizeof(ids[0]));k++){ have=0;for(j=0;j<v->roster_count;j++)if(v->roster[j]==ids[k])have=1;if(!have&&Port_Beta8SelectFormOwner(ids[k])<0&&v->roster_count<512&&Port_ModSelectCostumeOk(ids[k],0)){int at=v->roster_count++;v->roster[at]=ids[k];memset(&sMsCatalog[at],0,sizeof(sMsCatalog[at]));sMsCatalog[at].id=ids[k];sMsCatalog[at].formCount=Port_Beta8FormList(ids[k],sMsCatalog[at].form,(int)(sizeof(sMsCatalog[at].form)/sizeof(sMsCatalog[at].form[0])));}}}

 if(Port_HasBeta25DLC()&&!Port_IsBeta25()){
  static const int b25_cells[]={356,333,345,393,376,409,408,338,434,383,335,375,392,412,337,418,422,423,429,435,445,428,426,359,447,449,351,367,369,371,373,427,379,440,444,410,547,548,385,415,395,389,394,523,524,525,526,527,528,529,533,535,540,541,542,543,544,545,546,571,576,578,579,580,586,599,600,601,602,605,607,610,612,616,618};
  int k,j,have;
  for(k=0;k<(int)(sizeof(b25_cells)/sizeof(b25_cells[0]));k++){
   int cid=b25_cells[k];have=0;
   for(j=0;j<v->roster_count;j++)if(v->roster[j]==cid){have=1;break;}
   if(!have&&v->roster_count<512&&Port_Beta8SelectFormOwner(cid)<0&&Port_ModSelectCostumeOk(cid,0)){
    int at=v->roster_count++;v->roster[at]=cid;
    memset(&sMsCatalog[at],0,sizeof(sMsCatalog[at]));
    sMsCatalog[at].id=cid;
    sMsCatalog[at].formCount=Port_Beta8FormList(cid,sMsCatalog[at].form,(int)(sizeof(sMsCatalog[at].form)/sizeof(sMsCatalog[at].form[0])));
   }
  }
 }

 if(!Port_IsBeta25()){
  static const int mt_cells[]={451,457,462,463,465,467,469,470,474,478,481,482,484,486,489,490,491,492,495,497,499,503,504,506,510,512,513,516,519,522};
  int k,j,have;
  for(k=0;k<(int)(sizeof(mt_cells)/sizeof(mt_cells[0]));k++){
   int cid=mt_cells[k];have=0;
   for(j=0;j<v->roster_count;j++)if(v->roster[j]==cid){have=1;break;}
   if(!have&&v->roster_count<512&&Port_Beta8SelectFormOwner(cid)<0&&Port_ModSelectCostumeOk(cid,0)){
    int at=v->roster_count++;v->roster[at]=cid;
    memset(&sMsCatalog[at],0,sizeof(sMsCatalog[at]));
    sMsCatalog[at].id=cid;
    sMsCatalog[at].formCount=Port_Beta8FormList(cid,sMsCatalog[at].form,(int)(sizeof(sMsCatalog[at].form)/sizeof(sMsCatalog[at].form[0])));
   }
  }
 }
 for(int j=0,n=0;j<v->roster_count;){
  int keep=Port_WishCharaOpen(v->roster[j]);
  if(keep){sMsCatalog[n]=sMsCatalog[j];v->roster[n++]=v->roster[j];}
  if(++j==v->roster_count){v->roster_count=n;break;}
 }
 ms_sort_catalog(v);
 if(!v->roster_count)return 0;
 if(random&&v->roster_count<512){memmove(v->roster+1,v->roster,v->roster_count*sizeof(int));memmove(sMsCatalog+1,sMsCatalog,v->roster_count*sizeof(TsCell));v->roster[0]=-1;memset(sMsCatalog,0,sizeof(TsCell));v->roster_count++;}
return v->roster_count;
}
static int ms_run(MsPick *tourOutput,int tourSize){
 sMsTourOutput=tourOutput;sMsTourSize=tourSize;
 MsView v;int i,ret=0,viewer=0,last=-1,lastCost=-1,settle=0,old=-1,oldCost=-1,quitting=0;
 int frameCursor,framePhase,frameCost,frameSlot;
 unsigned pressed,repeat;Pad *pad;int cursors[4]={0},costumes[4]={0};
 Port_ModSelectClear();memset(&v,0,sizeof(v));v.active=1;v.mode=Port_ModesFight();v.player_count=Port_ModSelectPlayerCount();



 gProgress->flags&=~0x100;
 {int fixed=sMsTourOutput?-1:ms_story_fixed(&v);if(fixed>=0)return fixed;}
 v.a=MS_Size(Port_Setting("mod_team_a",5));if(sMsTourOutput)v.mode=4;
 if(!ms_catalog(&v,1))return 0;sg_begin(&v);
 Port_ModSelectTrace(0,v.mode,v.roster_count);
 {int p;for(p=0;p<4;p++){int team=p&1;if(Port_CoopActive()){int t,m;for(t=0;t<2;t++)for(m=0;m<10;m++)if(Port_CoopMemberPad(t,m)==p)team=t;}v.human_team[p]=team;}}
 if(sMsTourOutput){if(!ms_tour_init(&v))return 0;if(Port_TagTourConfig(2)==4&&(!ms_yamcha_catalog(&v)||!ms_yamcha_draw(&v)))return 0;Port_ModSelectPublish(&v);}
 else{
 ms_layout(&v,v.mode==2?5:v.a,v.mode==2?5:Port_Setting("mod_team_b",5));Port_ModSelectPublish(&v);
 if(v.mode!=2&&!Port_ScenarioActive()){int n=Port_Setting("mod_team_count",2),sizes[10],p;char key[40];if(n>=2&&n<=10){for(p=0;p<n;p++){snprintf(key,sizeof(key),"mod_team_size_%d",p);sizes[p]=Port_Setting(key,p==0?v.a:p==1?v.total-v.a:1);}/* The co-op lobby already asked each player for a side. A previous
    single-player layout must not reassign those controllers. */
 if(Port_CoopActive()){
    int need[2]={0,0},total=0;
    for(p=0;p<v.player_count && p<4;p++)if((unsigned)v.human_team[p]<2)need[v.human_team[p]]++;
    for(p=0;p<2;p++)if(sizes[p]<need[p])sizes[p]=need[p];
    for(p=0;p<n;p++)total+=sizes[p];
    if(total>10){n=2;sizes[0]=need[0]?need[0]:1;sizes[1]=need[1]?need[1]:1;}
 }
 if(MS_Layout(&v,sizes,n)){
    for(p=0;p<4;p++){
       if(Port_CoopActive()&&p<v.player_count)continue;
       snprintf(key,sizeof(key),"mod_human_team_%d",p);
       int t=Port_Setting(key,v.human_team[p]);v.human_team[p]=t>=0&&t<n?t:0;
    }
    v.error=!ms_owners(&v);
 }
}}

 if(Port_ScenarioActive()){int fixed=Port_ScenarioDraft(&v);if(fixed==2)ms_review(&v);Port_ModSelectPublish(&v);}
 }


 {const char *probe=getenv("BT3_SELECT_PROBE");if(probe){
  int wanted=atoi(probe),root=Port_Beta8SelectFormOwner(wanted),found=-1,j;
  if(root<0)root=wanted;
  for(j=0;j<v.roster_count;j++)if(v.roster[j]==root){found=j;break;}
  if(found<0){fprintf((__acrt_iob_func(2)),"bt3: select probe missing catalog id%d owner%d\n",wanted,root);return 0;}
  v.sagaMenu=0;v.cursor=cursors[0]=found;v.slot=0;v.phase=1;
  if(wanted!=root){
   ms_refresh_forms(&v,root,0,wanted);
   if(!v.form_count||v.forms[v.form_cursor]!=wanted){fprintf((__acrt_iob_func(2)),"bt3: select probe missing form%d owner%d\n",wanted,root);return 0;}
   v.phase=2;
  }
  if(getenv("BT3_SAGA_PROBE")){
   int group=atoi(getenv("BT3_SAGA_PROBE"));
   v.phase=1;v.sagaMenu=1;v.form_count=0;
   if(group>=0&&group<SG_COUNT)sg_open(&v,group);
   cursors[0]=v.cursor;
   for(j=0;j<SG_COUNT;j++)fprintf((__acrt_iob_func(2)),"bt3: saga %d cells %d\n",j,v.sagaCount[j]);
  }
  fprintf((__acrt_iob_func(2)),"bt3: select probe existing catalog id%d owner%d index%d forms%d\n",wanted,root,found,v.form_count);
 }}

 Port_ChrViewTournament(v.mode==4?Port_TagTourConfig(2)+1:0);ChrView_Init();if(!File_IsPartitionLoaded(2)){File_LoadPartitionNw(2);File_WaitPartition(2);}Bgm_Play(v.mode==4?TT_ThemeMusic(Port_TagTourConfig(2)):((Port_ModSelectMusic()) >= 0x1A && (Port_ModSelectMusic()) < 0x1A + 256 ? 0xD48 + 73000 + ((Port_ModSelectMusic()) - 0x1A) : 0x10B16 + (Port_ModSelectMusic())));viewer=1;Port_ModSelectTrace(1,0,0);OrbitCam_SetPadLocked(1);Port_MenuScene3D(1);
 ColorFade_StartIn(0,0,0,0x14);
 for(;;){
  i=v.potara_draft?v.pad:(v.phase==1||v.phase==2)?ms_owner(&v):0;
  if(i!=v.pad){cursors[v.pad]=v.cursor;costumes[v.pad]=v.costume;v.cursor=cursors[i];v.costume=costumes[i];}
  v.pad=i;PortInput_KeyboardContext(1u<<v.pad);
  Gfx_BeginFrame();Pad_Update();Snd_Update();ColorFade_Update();
  if(v.phase==1&&!v.potara_draft){
   int p;for(p=0;p<v.player_count;p++)if(p!=v.pad&&PortInput_PlayerAvailable(p)){
    Pad *other=Port_Pad(p);int slot=ms_slot_for_pad(&v,p);
    if(slot>=0&&(other->pressed||other->repeat)){
     cursors[v.pad]=v.cursor;costumes[v.pad]=v.costume;
     v.pad=p;v.slot=slot;v.cursor=cursors[p];v.costume=costumes[p];ms_focus_last(&v);break;
    }
   }
  }
  frameCursor=v.cursor;framePhase=v.phase;frameCost=v.costume;frameSlot=v.slot;
  pad=Port_Pad(v.pad);
  pressed=pad->pressed;repeat=pad->repeat;
  if(!(v.phase==1&&v.sagaMenu)&&ms_potara_input(&v,pad)){
   pressed=repeat=0;
   Port_ModSelectTakeMouse();
   goto ms_publish;
  }
  if((pressed&0x00000001)&&!Port_ScenarioActive()){extern void Port_ModSelectBattleConfig(void);Port_ModSelectBattleConfig();pressed=repeat=0;}
  if(v.phase!=1&&v.phase!=3)Port_ModSelectTakeMouse();


  {
   if(pressed&0x00002000){Snd_PlaySe(1,2);quitting=1;goto ms_end_frame;}
   if(v.phase==0){
    if(v.mode!=2){int rows=1+MS_Teams(&v)+Port_ModSelectPlayerCount();
     if(repeat&(0x00000010|0x00080000))v.cursor=MS_Move(v.cursor,-1,rows);
     else if(repeat&(0x00000040|0x00040000))v.cursor=MS_Move(v.cursor,1,rows);
     if(repeat&(0x00000080|0x00010000|0x00000020|0x00020000)){
      int delta=repeat&(0x00000020|0x00020000)?1:-1,n=MS_Teams(&v);
      if(v.cursor>n){int p=v.cursor-n-1;v.human_team[p]=MS_Move(v.human_team[p],delta,n);}
      else MS_Edit(&v,v.cursor,delta);
      if(!ms_owners(&v))v.error=1;else v.error=0;
     }
    }
    if(pressed&0x00004000){if(ms_owners(&v)){int at;for(at=0;at<v.total;at++){v.pick[at].chara=-1;v.pick[at].costume=0;memset(v.pick[at].items,0,sizeof(v.pick[at].items));}v.slot=0;v.phase=1;v.cursor=0;v.error=0;Port_SettingSave("mod_team_a",v.a);Port_SettingSave("mod_team_b",MS_Count(&v,1));{int t;char key[40];Port_SettingSave("mod_team_count",MS_Teams(&v));for(t=0;t<MS_Teams(&v);t++){snprintf(key,sizeof(key),"mod_team_size_%d",t);Port_SettingSave(key,MS_Count(&v,t));}for(t=0;t<4;t++){snprintf(key,sizeof(key),"mod_human_team_%d",t);Port_SettingSave(key,v.human_team[t]);}}Port_SettingsWrite();}else v.error=1;}
    if(pressed&0x00001000){quitting=1;goto ms_end_frame;}
  }else if(v.phase==3){
   int click=Port_ModSelectTakeMouse();
   if(v.mode==4&&Port_TagTourConfig(2)==4){if(pressed&0x00008000){if(!ms_yamcha_draw(&v))v.error=1;goto ms_publish;}if((pressed&0x00001000)||click==-2){quitting=1;goto ms_end_frame;}}
   if((pressed&0x00001000)||click==-2){
    if(Port_ScenarioActive()){quitting=1;goto ms_end_frame;}
    if(v.mode==4&&v.total<sMsTourSize){v.slot=v.total;v.total=v.a=sMsTourSize;}
    else{v.slot=v.total-1;v.pick[v.slot].chara=-1;}
    v.phase=1;v.cursor=0;v.costume=0;
   }else if((pressed&0x00004000)||click==-1){if(ms_commit_draft(&v)){ret=1;quitting=1;goto ms_end_frame;}v.error=1;}
  }else if(v.phase==2){
   int delta=0;
   if(repeat&(0x00000080|0x00010000))delta=-1;
   else if(repeat&(0x00000020|0x00020000))delta=1;
   else if(repeat&(0x00000010|0x00080000))delta=-3;
   else if(repeat&(0x00000040|0x00040000))delta=3;
   if(delta){int prev=v.forms[v.form_cursor],c=v.costume;v.form_cursor=MS_Move(v.form_cursor,delta,v.form_count);c=Port_Beta8TransformCostume(prev,c,v.forms[v.form_cursor]);if(!(v.forms[v.form_cursor]==425&&c==6&&v.costume==6&&(prev==423||Port_Beta8SelectFormOwner(prev)==423)&&Port_Beta8CostumeSelectable(425,0))){ChrTbl_WrapCostume(v.forms[v.form_cursor],&c);if(!Port_Beta8CostumeSelectable(v.forms[v.form_cursor],c))c=ms_next_costume(v.forms[v.form_cursor],c,1);}v.costume=c;}
   if(!(v.saga==SG_AF&&v.roster[v.cursor]==17)&&(pressed&(0x00000100|0x00000200))){
    int root=v.forms[v.form_cursor],c=ms_next_costume(root,v.costume,pressed&0x00000200?1:-1);if(c>=0&&Port_ModSelectCostumeOk(root,c)){v.costume=c;ms_refresh_forms(&v,root,c,root);}
   }
   if(pressed&0x00001000){v.phase=1;v.form_count=0;v.costume=0;}
   else if(pressed&0x00004000){
    if(ms_taken(&v,v.forms[v.form_cursor])){v.error=2;goto ms_publish;}
    ms_accept(&v,v.forms[v.form_cursor],v.costume);
    if(v.slot<0)ms_review(&v);
    else v.phase=1;
   }
  }else{
    int delta=0,mouse=Port_ModSelectTakeMouse();
    if(sg_input(&v,pressed,repeat,pad->held,mouse)){
     if(!v.sagaMenu){
      int j;for(j=0;j<4;j++){cursors[j]=v.cursor;costumes[j]=v.costume;}
     }
     goto ms_publish;
    }
    if(mouse>0&&mouse<=v.roster_count){v.cursor=mouse-1;v.costume=0;}
    if(repeat&(0x00000080|0x00010000))delta=-1;
    else if(repeat&(0x00000020|0x00020000))delta=1;
    else if(repeat&(0x00000010|0x00080000))delta=-7;
    else if(repeat&(0x00000040|0x00040000))delta=7;
    if(delta){v.cursor=MS_Move(v.cursor,delta,v.roster_count);v.costume=0;v.error=0;}
    if(mouse==-3||((pad->held&0x00000002)&&(pressed&0x00004000))){
     ms_favorite(v.roster[v.cursor],1);
     pressed&=~0x00004000;
    }
    if(v.mode>=1&&v.mode<=3&&!Port_ScenarioActive()&&v.roster[v.cursor]<0&&
       (pad->held&(0x00000100|0x00000200))==(0x00000100|0x00000200)){
     if(pressed&0x00004000){
      int slot=v.slot, donor=ms_random(&v);
      if(donor<0)v.error=2;
      else {
       ms_accept(&v,donor,sg_outfit(&v,donor));
       if(!v.error)v.dummy[slot]=1;
       if(v.slot<0)ms_review(&v);
      }
     }
     goto ms_publish;
    }
    if(mouse==-4||((pad->held&0x00000002)&&(pressed&(0x00000400|0x00000800)))){
     const int dir=(pressed&0x00000400)?-1:1;
     for(int i=1;i<v.roster_count;i++){
      int next=MS_Move(v.cursor,dir*i,v.roster_count);
      if(ms_favorite(v.roster[next],0)){v.cursor=next;v.costume=0;break;}
     }
    }else if(pressed&(0x00000400|0x00000800)){
     v.cursor=MS_Move(v.cursor,pressed&0x00000800?35:-35,v.roster_count);v.costume=0;
    }
    if(v.saga==SG_AF&&v.roster[v.cursor]==17)v.costume=4;
    if(v.roster[v.cursor]>=0&&!(v.saga==SG_AF&&v.roster[v.cursor]==17)&&(pressed&(0x00000100|0x00000200))){
     int count=1,c=sg_costume(&v,v.roster[v.cursor],pressed&0x00000200?1:-1);
     if(count>0&&Port_ModSelectCostumeOk(v.roster[v.cursor],c))v.costume=c;
    }
    if(pressed&0x00001000){if(v.slot>0){
      v.slot--;v.pick[v.slot].chara=-1;
      /* Back from the saga picker already undid a choice. Resume the
         existing grid directly, without confirming the saga again. */
      if(v.sagaMenu && v.mode!=4 && !Port_ScenarioActive() && !Port_CoopActive()){
       v.sagaMenu=0;v.sagaFocus=v.saga;v.error=0;
      }
     }else {if(v.mode==4||Port_ScenarioActive()){quitting=1;goto ms_end_frame;}v.phase=0;v.cursor=0;}}
    else if(v.mode==4&&v.slot>=1&&(pressed&0x00000008)){v.total=v.slot;v.a=v.slot;ms_review(&v);}
    else if(pressed&0x00008000){if(ms_fill(&v))ms_review(&v);else v.error=1;}
    else if(pressed&0x00004000){
     if(ms_taken(&v,v.roster[v.cursor])){v.error=2;goto ms_publish;}
     if(v.roster[v.cursor]<0){int random=ms_random(&v);if(random<0){v.error=2;goto ms_publish;}ms_accept(&v,random,sg_outfit(&v,random));if(v.slot<0)ms_review(&v);goto ms_publish;}

     ms_refresh_forms(&v,v.roster[v.cursor],v.costume,v.roster[v.cursor]);
     if(v.form_count>0){
      MsLastPick *last=ms_last_pick(&v,v.slot);
      v.form_cursor=0;v.phase=2;
      if(last&&last->valid)for(i=0;i<v.form_count;++i)if(v.forms[i]==last->chara){v.form_cursor=i;break;}
     }
     else{
      ms_accept(&v,v.roster[v.cursor],v.costume);
      if(v.slot<0)ms_review(&v);
     }
    }
   }
  }
 ms_publish:
  if(v.phase==1&&(frameSlot!=v.slot||framePhase==0||framePhase==3)){
   ms_focus_last(&v);
   i=ms_owner(&v);
   cursors[i]=v.cursor;costumes[i]=v.costume;
  }
  if(v.phase==1&&!v.sagaMenu&&v.saga==SG_AF&&v.roster[v.cursor]==17)v.costume=4;
  ms_disabled(&v);
  if(pressed&0x00001000)Snd_PlaySe(1,2);
  else if(pressed&(0x00004000|0x00008000))Snd_PlaySe(1,v.error?7:1);
  else if(frameCursor!=v.cursor||frameCost!=v.costume||framePhase!=v.phase||(repeat&&(v.phase==2)))Snd_PlaySe(1,0);
  if(v.phase&&ms_view_chara(&v)>=0&&(pressed&0x00000004)){ms_cycle_preset(&v,ms_view_chara(&v));Snd_PlaySe(1,0);}
  if(old>=0&&ms_view_chara(&v)!=old)v.preset=0;

  i=((v.phase==1&&v.sagaMenu)||(v.phase==3&&v.dummy[0]))?-1:ms_view_chara(&v);
  if(old!=i||oldCost!=v.costume){old=i;oldCost=v.costume;settle=0;}else settle++;
  Job_Run();v.loading=ChrView_IsLoading();
  if((v.phase==1||v.phase==3)&&i<0&&!v.loading&&last!=-2){
   Port_ChrViewRandomStage();last=-2;lastCost=-1;
  }
  if(i>=0&&settle>=8&&!v.loading&&(last!=i||lastCost!=v.costume)){
   Port_ModSelectTrace(2,i,v.costume);ChrView_Show(i,v.costume,0);last=i;lastCost=v.costume;v.loading=1;
  }
  ms_potara_status(&v);
  OrbitCam_SetPadLocked(1);ChrView_Update();Port_ModSelectPublish(&v);
 ms_end_frame:
  if(quitting&&ret)Snd_PlaySe(1,1);
  ColorFade_Draw();Gfx_EndFrame(1);Dma_Flush();File_Stub264D90();
  if(quitting)break;
 }
 if(viewer){ChrView_Hide();ChrView_Term();}
 Port_ChrViewTournament(0);Port_MenuScene3D(0);PortInput_KeyboardContext(0);v.active=0;Port_ModSelectPublish(&v);
 Port_ModSelectTrace(ret?3:4,v.a,v.total-v.a);
 if(!ret)Port_ModSelectClear();
 return ret?(v.mode==4?v.total:ret):0;
}

int Port_ModSelectRun(void){return ms_run(0,0);}

int Port_ModSelectTournamentRun(MsPick *out,int count){
 int ret;if(!out||count<1||count>5||!Port_TagTourActive())return 0;
 Port_TagTourDraftStop();
 ret=ms_run(out,count);sMsTourOutput=0;sMsTourSize=0;return ret;
}

# 1 "port/include/mod_roster_browser.inc" 1

extern void Port_RosterFocusPublish(int,int,int);
extern int Port_StagePreviewStep(int);extern void Port_StagePreviewEnd(void);
extern s32 Port_EvoSaveRun(void),ChrTbl_GetExp(s32,s32);
extern void Port_ReferenceBegin(void),Port_ReferenceSelect(int),Port_ReferenceAction(int,int),Port_ReferenceTick(void),Port_ReferenceEnd(void);
static MsView *sRbView;

extern void OrbitCam_SetTarget(f32,f32,f32),OrbitCam_SetAngles(f32,f32,f32),OrbitCam_SetDist(f32),OrbitCam_SetDistRange(f32,f32);
extern void Port_RosterInfoPublish(int,int,int,int,const int*,int,int);
extern void Port_RosterNamesPublish(const char*,const char*);
extern int Port_RosterCommand(void);
extern int Port_RosterPresetRead(int,int,u16*),Port_RosterPresetWrite(int,int,const u16*);
extern void Port_RosterItemDetailPublish(int,const char*);
extern void Port_RosterItemPublish(int,int,int,int,const char*);
extern int PortA11y_Utf8(char*,int,const u16*);
static int rb_cell(int cid){int i,j;for(i=0;i<97;i++){if(sMsAuthored[i].id==cid)return i;for(j=0;j<sMsAuthored[i].formCount;j++)if(sMsAuthored[i].form[j]==cid)return i;}return -1;}
static int rb_owner(int cid){int owner=Port_Beta8SelectFormOwner(cid);return owner>=0?owner:cid;}
static void rb_read(int cid,int set,u16*out){int cell=rb_cell(cid),k,j,empty=1;memset(out,0,16);if(cell>=0){memcpy(out,gSaveData->custom[cell].item[set],16);return;}Port_RosterPresetRead(rb_owner(cid),set,out);for(j=0;j<8;j++)if(out[j]){empty=0;break;}if(empty&&set>=0&&set<3&&gSaveData){for(k=0;k<97;k++){for(j=0;j<8;j++)if(gSaveData->custom[k].item[set][j]){memcpy(out,gSaveData->custom[k].item[set],16);return;}}}}
extern void Port_RosterEditFocus(int);
extern int Port_PcSaveCommit(const void *);
extern s32 McCard_Checksum(u32 *,s32,s32);
extern void Port_PcSaveSetView(int);
static int rb_write(int cid,int set,const u16 *in){
    int cell=rb_cell(cid),ok;
    if(cell>=0){
        SaveData next=*gSaveData;
        memcpy(next.custom[cell].item[set],in,16);
        McCard_Checksum((u32 *)&next,0x4000,1);
        ok=Port_PcSaveCommit(&next);
        if(ok)*gSaveData=next;
    }else ok=Port_RosterPresetWrite(rb_owner(cid),set,in);
    Port_PcSaveSetView(ok?6:3);
    return ok;
}
typedef struct RbItem{u8 type,group,picture,slots;u8 unused[16];s32 flags;u8 pad[16];} RbItem;
extern s32 ChrTbl_GetLevel(s32,s32,s32),ItemTbl_CanEquip(s32,s32,RbItem*);
static int rb_cost(const u16*ids,RbItem*t){int i,n=0;for(i=0;i<7;i++)if(ids[i]>0&&ids[i]<=350)n+=t[ids[i]-1].slots;return n;}
static void rb_publish_items(void){int i;char name[240];RbItem*t=(RbItem*)((u8 *)(gCommonRes->data[2]) + ((((u32 *)(gCommonRes->data[2]))[2] >> 2) << 2));void*texts=0;
 if(gMenuArc7){u32*pack=(u32*)((u8 *)(gMenuArc7) + ((((u32 *)(gMenuArc7))[3] >> 2) << 2));void*res=Sprite_Unpack(pack,0,0);if(res){texts=((u8 *)(res) + ((((u32 *)(res))[37] >> 2) << 2));for(i=0;i<350;i++){u16*line=(u16*)((u8 *)(texts) + ((((u32 *)(texts))[i+1] >> 2) << 2));name[0]=0;PortA11y_Utf8(name,sizeof(name),line);Port_RosterItemPublish(i,gSaveData->item[i]&1,t[i].slots,t[i].flags,name);{char detail[512];void *help=((u8 *)(res) + ((((u32 *)(res))[2] >> 2) << 2)),*descs=((u8 *)(help) + ((((u32 *)(help))[5] >> 2) << 2));PortA11y_Utf8(detail,sizeof(detail),(u16*)((u8 *)(descs) + ((((u32 *)(descs))[i+1] >> 2) << 2)));Port_RosterItemDetailPublish(i,detail);}}Heap_Free(res);return;}}
 for(i=0;i<350;i++){snprintf(name,sizeof(name),"Potara %d",i+1);Port_RosterItemPublish(i,gSaveData->item[i]&1,t[i].slots,t[i].flags,name);Port_RosterItemDetailPublish(i,"");}}
extern int Port_RosterLevelRead(int,int*),Port_RosterLevelWrite(int,int,int);
static int rb_progress(int cid,int*exp,int*next,int*level){int cell=rb_cell(cid),d=Port_Beta8StockAlias(cid),saved[2]={0,0};if(d<0||d>160)d=0;u8*row=(u8*)((u8 *)(gCommonRes->data[2]) + ((((u32 *)(gCommonRes->data[2]))[1] >> 2) << 2))+d*60;if(cell>=0){*level=gSaveData->custom[cell].level;*exp=gSaveData->custom[cell].unk30;}else{Port_RosterLevelRead(rb_owner(cid),saved);*level=saved[0];*exp=saved[1];}int capacity=*(u16*)(row+14)+*level;*next=*level>=0&&*level<7&&capacity<7?((s32*)(row+16))[*level]:0;return capacity<1?1:capacity>7?7:capacity;}
static int rb_capacity(int cid){int e,n,l;return rb_progress(cid,&e,&n,&l);}
extern void Port_RosterUpgradeQuote(int count,int maximum,int cost);
static int rb_quote(int cid,int count,int *target,int *limit){
    int exp,next,level,cap=rb_progress(cid,&exp,&next,&level),donor=Port_Beta8StockAlias(cid);
    if(donor<0||donor>160)donor=0;
    const u8 *row=(const u8*)((u8 *)(gCommonRes->data[2]) + ((((u32 *)(gCommonRes->data[2]))[1] >> 2) << 2))+donor*60;
    int previous=exp;*limit=0;*target=exp;
    for(int step=1;step<=7-cap && level>=0 && level+step<=7;step++){
        int threshold=((const s32*)(row+16))[level+step-1];
        if(threshold<=previous)break;
        *limit=step;previous=threshold;
        if(step==count)*target=threshold;
    }
    return count>=1 && count<=*limit ? *target-exp : 0;
}
static int rb_upgrade(int cid,int count){
    int exp,next,level,target,limit,cell=rb_cell(cid);
    rb_progress(cid,&exp,&next,&level);
    int pay=rb_quote(cid,count,&target,&limit);
    if(pay<=0 || pay>gSaveData->money)return 7;
    SaveData proposed=*gSaveData;
    proposed.money-=pay;
    if(cell>=0){
        proposed.custom[cell].unk30=target;
        proposed.custom[cell].level=level+count;
    }else if(!Port_RosterLevelWrite(rb_owner(cid),level+count,target))return 3;
    McCard_Checksum((u32 *)&proposed,0x4000,1);
    int ok=Port_PcSaveCommit(&proposed);
    if(ok)*gSaveData=proposed;
    else if(cell<0)Port_RosterLevelWrite(rb_owner(cid),level,exp);
    Port_PcSaveSetView(ok?6:3);
    return ok?4:3;
}
int Port_RosterBrowse(int kind,MsPick*out,int count,int dp){
 MsView v;int referenceComment=0;int lastModel=-1,lastModelCost=-1;int inventoryCursor=0,picking=0,upgradeCount=1;int release=1;int result=0,old=-1,done=0,i,set=0,slot=0,status=0,focus=0;u16 equipped[8]={0},drafts[3][8]={{0}};
 if(kind<5||kind>7||count<1||count>5)return 0;
 memset(&v,0,sizeof(v));v.active=1;v.phase=1;v.mode=kind;v.player_count=1;v.total=count;v.a=count;v.slot=0;
 if(!ms_catalog(&v,0))return 0;sg_begin(&v);
 if(kind==7||kind==5){
     extern char *getenv(const char *);
     extern int printf(const char *,...);
     static int audited;
     if(!audited && ((kind==7&&getenv("BT3_MISSION_AUDIT"))||(kind==5&&getenv("BT3_REFERENCE_AUDIT")))){
         static MsView catalog;catalog=v;audited=1;
         for(i=0;i<catalog.roster_count;i++){
             int c=catalog.roster[i],costume,j;
             catalog.cursor=i;
             printf("mission roster %d %d\n",c,c);
             if(kind==5){
                 int forms[10],n=Port_Beta8FormList(c,forms,10),source;
                 if(!n){n=sMsCatalog[i].formCount;if(n>10)n=10;for(j=0;j<n;j++)forms[j]=sMsCatalog[i].form[j];}

                 for(source=-1;source<n;source++){
                     const int id=source<0?c:forms[source];
                     if(id<0||id>=1024)continue;
                     for(costume=0;costume<8;costume++){
                         if(costume&&!Port_ModSelectCostumeOk(id,costume))continue;
                         ms_refresh_forms(&catalog,id,costume,id);
                         for(j=0;j<catalog.form_count;j++)printf("library path %d %d %d %d\n",c,id,costume,catalog.forms[j]);
                     }
                 }
                 if(c==73)printf("library bardock count %d model %d allowed %d\n",n,Port_ModSelectCostumeOk(329,0),Port_Beta8FormAllowed(c,0,329));
             }
             for(costume=0;costume<ChrTbl_WrapCostume(c,0)&&costume<8;costume++){
                 if(!Port_ModSelectCostumeOk(c,costume))continue;
                 ms_refresh_forms(&catalog,c,costume,c);
                 for(j=0;j<catalog.form_count;j++)if(kind==5)printf("reference form %d %d %d\n",c,costume,catalog.forms[j]);else printf("mission roster %d %d\n",c,catalog.forms[j]);
             }
         }
     }
 }
 gProgress->flags&=~0x100;Port_ModSelectPublish(&v);
 if(kind==6)rb_publish_items();
 sRbView=&v;if(kind==5){Port_ReferenceBegin();if(!File_IsPartitionLoaded(2)){File_LoadPartitionNw(2);File_WaitPartition(2);}OrbitCam_SetPadLocked(1);}if(kind==5||kind==6)Bgm_Play(0x10B18);Port_RosterCommand();if(kind==6||kind==7){ChrView_Init();if(!File_IsPartitionLoaded(2)){File_LoadPartitionNw(2);File_WaitPartition(2);}OrbitCam_SetPadLocked(1);Port_MenuScene3D(1);}else Port_MenuScene3D(0);PortInput_KeyboardContext(1);
 ColorFade_StartIn(0,0,0,20);
 for(;!done;){unsigned pressed,repeat;int cid,cmd;Pad*pad;
 Gfx_BeginFrame();Pad_Update();Snd_Update();ColorFade_Update();pad=Port_Pad(0);pressed=pad->pressed;repeat=pad->repeat;cmd=Port_RosterCommand();if(release){if(!(pad->held&(0x00004000|0x00002000|0x00001000|0x00008000|0x00000008)))release=0;pressed=repeat=0;cmd=-1;}if(v.phase!=4&&v.phase!=6&&(pressed&0x00000004))v.preset=(v.preset+1)%4;
 if((pressed&0x00002000)&&!referenceComment){done=1;goto rb_draw;}
 if(kind==7&&v.slot>0&&(pressed&0x00008000)){result=v.slot;done=1;goto rb_draw;}
 cid=(v.phase==3||v.phase==4||v.phase==5||v.phase==6)?v.pick[0].chara:ms_view_chara(&v);
 if(v.phase==6){
  int target,limit;rb_quote(cid,1,&target,&limit);
  if((repeat&0x00000080)||cmd==7){if(upgradeCount>1)upgradeCount--;}
  else if((repeat&0x00000020)||cmd==8){if(upgradeCount<limit)upgradeCount++;}
  else if((pressed&0x00008000)||cmd==9){if(limit>0)upgradeCount=limit;}
  if((pressed&0x00001000)||cmd==6){v.phase=4;status=0;release=1;}
  else if((pressed&0x00004000)||cmd==5){status=rb_upgrade(cid,upgradeCount);if(status==4)v.phase=4;release=1;Snd_PlaySe(1,status==4?1:7);}
 }else if(kind==5&&(v.phase==3||v.phase==5)){
   if(v.phase==3 && referenceComment){
     if((pressed&(0x00004000|0x00001000|0x00002000))||cmd==6){
       referenceComment=0;Port_ReferenceAction(0,cid);release=1;Snd_PlaySe(1,2);
     } else if(pressed&0x00008000){
       Port_ReferenceAction(4,Port_Beta8CostumeIdentity(v.pick[0].chara,v.costume));
     }
     goto rb_draw;
   }
   if(v.phase==3){if(repeat&(0x00000010|0x00080000))focus=(focus+3)%4;if(repeat&(0x00000040|0x00040000))focus=(focus+1)%4;if(cmd>=4000&&cmd<4004){focus=cmd-4000;pressed|=0x00004000;}if(pressed&0x00004000){referenceComment=focus==2?4:0;Port_ReferenceAction(referenceComment?4:focus,referenceComment?Port_Beta8CostumeIdentity(v.pick[0].chara,v.costume):cid);if(referenceComment)release=1;if(focus==3){v.phase=5;Port_MenuScene3D(1);lastModel=-1;}Snd_PlaySe(1,1);}}
   else if(pressed&(0x00000080|0x00000020|0x00000100|0x00000200)){v.costume=ms_next_costume(cid,v.costume,pressed&(0x00000020|0x00000200)?1:-1);lastModel=-1;}
   if(pressed&0x00001000){if(v.phase==5){ChrView_Hide();Port_MenuScene3D(0);v.phase=3;}else v.phase=2;Snd_PlaySe(1,2);}Port_RosterFocusPublish(focus,gSaveData->money,0);goto rb_draw;
  }else if(v.phase==4){
# 1 "port/include/kaio_edit_input.inc" 1

  RbItem *table=(RbItem*)((u8 *)(gCommonRes->data[2]) + ((((u32 *)(gCommonRes->data[2]))[2] >> 2) << 2));
  int dir=(repeat&(0x00000010|0x00080000))?-1:(repeat&(0x00000040|0x00040000))?1:0;
  cid=v.pick[0].chara;
  if((pressed&0x00001000)||cmd==6){
      if(picking)picking=0;
      else v.phase=1;
      status=0;
  }else if((pressed&(0x00000400|0x00000800))||(cmd>=5000&&cmd<5003)){
      set=cmd>=5000?cmd-5000:(set+(pressed&0x00000800?1:2))%3;
      rb_read(cid,set,equipped);
      status=0;picking=0;
  }else if(!picking){
      if(dir){slot=(slot+dir+7)%7;status=0;Snd_PlaySe(1,0);}
      if((pressed&0x00004000)||(cmd>=6000&&cmd<6007)){
          if(cmd>=6000)slot=cmd-6000;
          inventoryCursor=-1;
          for(i=0;i<350;i++)if((gSaveData->item[i]&1)&&!(table[i].flags&5)&&(table[i].flags&64)){
              if(inventoryCursor<0 || i+1==equipped[slot])inventoryCursor=i;
          }
          picking=1;status=0;Snd_PlaySe(1,1);
      }else if(((pressed&0x00008000)||cmd==2)&&equipped[slot]){
          u16 next[8];memcpy(next,equipped,16);next[slot]=0;
          status=rb_write(cid,set,next)?1:3;
          if(status==1)memcpy(equipped,next,16);
          Snd_PlaySe(1,status==1?1:7);
      }else if((pressed&0x00000004)||cmd==4){v.phase=6;release=1;status=0;}
  }else{
      if(dir&&inventoryCursor>=0){
          for(i=0;i<350;i++){
              inventoryCursor=(inventoryCursor+dir+350)%350;
              if((gSaveData->item[inventoryCursor]&1)&&!(table[inventoryCursor].flags&5)&&(table[inventoryCursor].flags&64))break;
          }
          status=0;Snd_PlaySe(1,0);
      }
      if(pressed&0x00004000 && inventoryCursor>=0)cmd=1000+inventoryCursor;
      if(cmd>=1000&&cmd<1350){
          int item=cmd-1000,donor=Port_Beta8StockAlias(cid);
          u16 next[8];memcpy(next,equipped,16);next[slot]=item+1;inventoryCursor=item;
          if(donor<0||donor>160)donor=0;
          status=0;
          if(!(gSaveData->item[item]&1)||!ItemTbl_CanEquip(item,donor,table))status=2;
          for(i=0;!status&&i<7;i++)if(i!=slot&&next[i]>0&&next[i]<=350&&table[next[i]-1].type==table[item].type&&table[next[i]-1].group==table[item].group)status=6;
          if(!status&&rb_cost(next,table)>rb_capacity(cid))status=5;
          if(!status){
              status=rb_write(cid,set,next)?1:3;
              if(status==1){memcpy(equipped,next,16);picking=0;}
          }
          Snd_PlaySe(1,status==1?1:7);
      }
  }
# 144 "port/include/mod_roster_browser.inc" 2
 }else{
  int delta=(repeat&(0x00000080|0x00010000))?-1:(repeat&(0x00000020|0x00020000))?1:(repeat&(0x00000010|0x00080000))?-(v.phase==2?3:7):(repeat&(0x00000040|0x00040000))?(v.phase==2?3:7):0;
  if(v.phase==1&&sg_input(&v,pressed,repeat,pad->held,cmd))goto rb_draw;
  if(v.phase==1&&kind==7&&(cmd==6103||((pad->held&0x00000002)&&(pressed&0x00004000)))){
   int pool[512],n=0,j,used=0;
   for(j=0;j<v.slot;j++){int id=Port_Beta8StockAlias(out[j].chara);used+=ChrTbl_GetCost(id>=0&&id<=160?id:0);}
   for(j=0;j<v.roster_count;j++){
    int id=Port_Beta8StockAlias(v.roster[j]);
    if(dp<=0||used+ChrTbl_GetCost(id>=0&&id<=160?id:0)<=dp)pool[n++]=j;
   }
   if(!n){status=2;Snd_PlaySe(1,7);goto rb_draw;}
   v.cursor=pool[Rand_Range(n)];v.costume=sg_outfit(&v,v.roster[v.cursor]);goto rb_accept;
  }
  if(delta){if(v.phase==2){int prev=v.forms[v.form_cursor],c=v.costume;v.form_cursor=MS_Move(v.form_cursor,delta,v.form_count); c=Port_Beta8TransformCostume(prev,c,v.forms[v.form_cursor]);if(!(v.forms[v.form_cursor]==425&&c==6&&v.costume==6&&(prev==423||Port_Beta8SelectFormOwner(prev)==423)&&Port_Beta8CostumeSelectable(425,0))){ChrTbl_WrapCostume(v.forms[v.form_cursor],&c);if(!Port_Beta8CostumeSelectable(v.forms[v.form_cursor],c))c=ms_next_costume(v.forms[v.form_cursor],c,1);}v.costume=c;}else{v.cursor=MS_Move(v.cursor,delta,v.roster_count);v.costume=0;}Snd_PlaySe(1,0);}
  if(v.phase==1&&(pressed&(0x00000400|0x00000800))){v.cursor=MS_Move(v.cursor,pressed&0x00000800?35:-35,v.roster_count);Snd_PlaySe(1,0);}
  if(v.phase==1&&cmd>=2000&&cmd<2000+v.roster_count){v.cursor=cmd-2000;v.costume=0;}
  if(v.phase==2&&cmd>=3000&&cmd<3000+v.form_count&&cmd-3000!=v.form_cursor){int prev=v.forms[v.form_cursor],c=v.costume;v.form_cursor=cmd-3000; c=Port_Beta8TransformCostume(prev,c,v.forms[v.form_cursor]);if(!(v.forms[v.form_cursor]==425&&c==6&&v.costume==6&&(prev==423||Port_Beta8SelectFormOwner(prev)==423)&&Port_Beta8CostumeSelectable(425,0))){ChrTbl_WrapCostume(v.forms[v.form_cursor],&c);if(!Port_Beta8CostumeSelectable(v.forms[v.form_cursor],c))c=ms_next_costume(v.forms[v.form_cursor],c,1);}v.costume=c;}
  cid=ms_view_chara(&v);if(v.phase==1&&v.saga==SG_AF&&cid==17)v.costume=4;
  if(!(v.saga==SG_AF&&v.roster[v.cursor]==17)&&(pressed&(0x00000100|0x00000200))){v.costume=sg_costume(&v,cid,pressed&0x00000200?1:-1);cid=ms_view_chara(&v);Snd_PlaySe(1,0);if(v.phase==2)ms_refresh_forms(&v,cid,v.costume,cid);}
  if(pressed&0x00001000){Snd_PlaySe(1,2);if(v.phase==2){v.phase=1;v.form_count=0;}else if(v.slot>0){v.slot--;v.total=count;}else done=1;}
  if((pressed&0x00004000)||cmd==3){
   if(v.phase==1){ms_refresh_forms(&v,cid,v.costume,cid);if(v.form_count>1)v.phase=2;else if(kind==5){v.form_count=1;v.forms[0]=cid;v.form_cursor=0;v.phase=2;}else goto rb_accept;}
   else{
 rb_accept:
    cid=ms_view_chara(&v);if(kind==5){v.pick[0].chara=cid;v.pick[0].costume=v.costume;v.phase=3;focus=0;Port_ReferenceSelect(cid);Port_ReferenceAction(0,cid);}else if(kind==6){memset(&v.pick[0],0,sizeof(v.pick[0]));v.pick[0].chara=cid;v.pick[0].costume=v.costume;for(i=0;i<3;i++)rb_read(cid,i,drafts[i]);memcpy(equipped,drafts[set],16);picking=0;slot=0;status=0;v.phase=4;}
    else if(kind==7){int used=0,j;for(j=0;j<v.slot;j++){int d=Port_Beta8StockAlias(out[j].chara);used+=ChrTbl_GetCost(d>=0&&d<=160?d:0);}int d=Port_Beta8StockAlias(cid);used+=ChrTbl_GetCost(d>=0&&d<=160?d:0);if(dp>0&&used>dp){status=2;Snd_PlaySe(1,7);}else{memset(&out[v.slot],0,sizeof(MsPick));out[v.slot].chara=cid;out[v.slot].costume=v.costume;out[v.slot].pad=0;ms_items(&v,cid,out[v.slot].items);v.pick[v.slot]=out[v.slot];if(++v.slot>=count){result=v.slot;done=1;}else{v.phase=1;v.form_count=0;v.costume=0;}}}
   }Snd_PlaySe(1,1);
  }
 }
 rb_draw:
 if(v.phase!=6)upgradeCount=1;
 if(v.phase==6){int target,limit,cost=rb_quote(v.pick[0].chara,upgradeCount,&target,&limit);Port_RosterUpgradeQuote(upgradeCount,limit,cost);}
 Port_RosterEditFocus(picking);
 cid=(v.phase==4||v.phase==3||v.phase==5||v.phase==6)?v.pick[0].chara:ms_view_chara(&v);if(cid!=old){old=cid;status=0;if(kind==5)Port_ReferenceSelect(cid);}
 if(v.phase==4||v.phase==6){int values[8],cell=rb_cell(cid),d=Port_Beta8StockAlias(cid);if(d<0||d>160)d=0;for(i=0;i<8;i++)values[i]=equipped[i];Port_RosterInfoPublish(kind,cid,set,slot,values,rb_capacity(cid),status);}
 else Port_RosterInfoPublish(kind,cid,set,v.slot,0,0,status);
 {int e,n,l;rb_progress(cid,&e,&n,&l);Port_RosterFocusPublish(kind==5&&(v.phase==3||v.phase==5)?focus:inventoryCursor,gSaveData->money,n>e?n-e:0);}
 if(v.phase==1&&v.sagaMenu){
  Job_Run();
  if(kind==5||kind==6){
   Port_MenuScene3D(0);
   if(kind==5)Port_ReferenceTick();
   else if(lastModel!=-2){ChrView_Hide();lastModel=-2;lastModelCost=-1;}
  }else{
   v.loading=ChrView_IsLoading();Port_MenuScene3D(1);
   if(!v.loading&&lastModel!=-2){Port_ChrViewRandomStage();lastModel=-2;lastModelCost=-1;}
   OrbitCam_SetPadLocked(1);ChrView_Update();
  }
 }else{
 if(kind==6&&lastModel==-2)Port_MenuScene3D(1);
 if(kind==5){Job_Run();Port_ReferenceTick();if(v.phase==5){Job_Run();v.loading=ChrView_IsLoading();if(!v.loading&&(lastModel!=cid||lastModelCost!=v.costume)){ChrView_Show(cid,v.costume,0);lastModel=cid;lastModelCost=v.costume;v.loading=1;}OrbitCam_SetPadLocked(0);ChrView_Update();}}if(kind==6||kind==7){Job_Run();v.loading=ChrView_IsLoading();if(!v.loading&&(lastModel!=cid||lastModelCost!=v.costume)){ChrView_Show(cid,v.costume,0);lastModel=cid;lastModelCost=v.costume;v.loading=1;}OrbitCam_SetPadLocked(1);ChrView_Update();}}Port_ModSelectPublish(&v);ColorFade_Draw();Gfx_EndFrame(1);Dma_Flush();File_Stub264D90();
 }
 sRbView=0;if(kind==5)Port_ReferenceEnd();if(kind==6||kind==7){ChrView_Hide();ChrView_Term();}if(kind==5||kind==6)Adx_StopAll();Port_MenuScene3D(0);PortInput_KeyboardContext(0);v.active=0;Port_ModSelectPublish(&v);Dma_ResetBuffers();return result;
}
# 575 "port/include/mod_select_game.inc" 2
# 2917 "/tmp/bt3-af-1213-gt/src/menu/menu_e_b.c" 2


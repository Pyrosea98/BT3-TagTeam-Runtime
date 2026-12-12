#include "common.h"
#include "sys/adx.h"

extern AdxPlayer gAdxPlayerTbl[];

#if defined(PORT) && defined(_WIN32) && !defined(__ANDROID__)
int Port_EsenciaTitleMusic(void) {
    char path[512];
    extern int Port_FilePath(int ptid,int flid,const char *fname,char *out,int size);
    extern int Port_NetFixedStart(void);
    extern void Port_AdxRepeat(void *);
    if (Port_NetFixedStart() || !Port_FilePath(0,0,"ESCTITLE.ADX",path,sizeof(path))) return 0;
    Adx_PlayFilePaused(ADX_CH_BGM,"ESCTITLE.ADX",0x40,0);
    if (Adx_IsStopped(ADX_CH_BGM)) return 0;
    Port_AdxRepeat(gAdxPlayerTbl[ADX_CH_BGM].adxt);
    Adx_Resume(ADX_CH_BGM);
    return 1;
}
#endif

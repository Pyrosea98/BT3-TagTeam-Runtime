# 1 "/src/src/sys/adx.c"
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
# 1 "/src/src/sys/adx.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/sys/adx.c" 2
# 1 "include/sys/adx.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/adx.h" 2
# 1 "include/sys/file.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/file.h" 2
# 1 "include/sys/list.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/list.h" 2


typedef struct ListNode {
               struct ListNode * __ptr32 __uptr prev;
               struct ListNode * __ptr32 __uptr next;
} ListNode;





typedef struct List {
               ListNode * __ptr32 __uptr head;
               ListNode * __ptr32 __uptr tail;
               union { s32 count; ListNode * __ptr32 __uptr countAlias; };
} List;


typedef struct SListNode {
               struct SListNode * __ptr32 __uptr next;
} SListNode;


typedef struct SList {
               SListNode * __ptr32 __uptr head;
               SListNode * __ptr32 __uptr tail;
               union { s32 count; SListNode * __ptr32 __uptr countAlias; };
} SList;

void List_Copy(List *dst, List *src);
void SList_Copy(SList *dst, SList *src);

void List_Init(List *list);
ListNode *List_GetHead(List *list);
ListNode *List_GetTail(List *list);
s32 List_GetCount(List *list);
void List_PushFront(List *list, ListNode *node);
void List_PushBack(List *list, ListNode *node);
void List_PrependList(List *list, List *other);
void List_AppendList(List *list, List *other);
s32 List_InsertBefore(List *list, ListNode *pos, ListNode *node);
s32 List_InsertAfter(List *list, ListNode *pos, ListNode *node);
ListNode *List_Remove(List *list, ListNode *node);
ListNode *List_PopFront(List *list);
ListNode *List_PopBack(List *list);
ListNode *List_GetPrev(ListNode *node);
ListNode *List_GetNext(ListNode *node);
s32 List_Contains(List *list, ListNode *node);

void SList_Init(SList *list);
SListNode *SList_GetHead(SList *list);
SListNode *SList_GetTail(SList *list);
s32 SList_GetCount(SList *list);
void SList_PushFront(SList *list, SListNode *node);
void SList_PushBack(SList *list, SListNode *node);
void SList_PrependList(SList *list, SList *other);
void SList_AppendList(SList *list, SList *other);
SListNode *SList_PopFront(SList *list);
SListNode *SList_GetNext(SListNode *node);
s32 SList_Contains(SList *list, SListNode *node);
# 6 "include/sys/file.h" 2
# 23 "include/sys/file.h"
typedef void * __ptr32 __uptr ADXF;
typedef void * __ptr32 __uptr ADXT_HN;


typedef struct AfsPartition {
               char * __ptr32 __uptr name;
               s32 infoSize;
               void * __ptr32 __uptr info;
} AfsPartition;


typedef struct AdxPlayer {
               char * __ptr32 __uptr label;
               s32 workSize;
               s32 reloadSct;
               void * __ptr32 __uptr work;
               ADXT_HN adxt;
} AdxPlayer;


typedef struct AdxDvdFsParam {
               char * __ptr32 __uptr rootDir;
               s32 unk4[4];
} AdxDvdFsParam;


typedef struct AdxFcacheParam {
               char * __ptr32 __uptr dirFile;
               s32 maxFiles;
               void * __ptr32 __uptr buf;
               s32 bufSize;
} AdxFcacheParam;





typedef struct FileReq {
               ListNode node;
               s32 flags;
               s32 id;
               s32 sectors;
               void * __ptr32 __uptr buf;
} FileReq;

enum {
    FILE_QUEUE_IDLE,
    FILE_QUEUE_OPEN,
    FILE_QUEUE_READ,
    FILE_QUEUE_WAIT,
    FILE_QUEUE_NEXT
};


typedef struct FileReqQueue {
               s32 state;
               ADXF adxf;
               List free;
               List pending;
               FileReq entries[32];
} FileReqQueue;

s32 Vsync_Handler(s32 cause);
void Vsync_InstallHandler(void);
void Vsync_Wait(u32 count);

void File_Init(void);
void File_InitAdx(void);
void File_LoadPartition1(void);
s32 File_LoadPartitionNw(s32 pt);
s32 File_IsPartitionLoaded(s32 pt);
s32 File_WaitPartition(s32 pt);
void File_WaitPartitionTimeout(s32 pt);

s32 Disc_Identify(void);
s32 Disc_GetDriveState(void);

void File_InitRequests(void);
s32 File_IsBusy(void);
s32 File_GetPendingCount(void);
void File_CancelRequests(void);

void Port_FileKeepRequestBuffer(void *buffer);

void *File_Request(s32 id, void *buf);
s32 File_UpdateRequests(void);
FileReqQueue *File_GetRequestQueue(void);

void *File_LoadSyncEx(s32 id, char *name, void *buf, s32 unused);
void *File_LoadSyncByName(char *name, void *buf, s32 unused);
void *File_LoadSync(s32 id, void *buf, s32 unused);
s32 File_GetSize(s32 id);
ADXF File_OpenById(s32 id);
void File_StartAdxById(ADXT_HN adxt, s32 id);
# 6 "include/sys/adx.h" 2


enum {
    ADX_CH_BGM,
    ADX_CH_MAP,
    ADX_CH_SE0,
    ADX_CH_SE1,
    ADX_CH_VOICE0,
    ADX_CH_VOICE1
};
# 39 "include/sys/adx.h"
typedef struct AdxSaveView {
                 u8 unk0[0x1608];
                 s32 flags;
                 u8 unk160C[0x16A4 - 0x160C];
                 s32 volume[3];
} AdxSaveView;

s32 Adx_CalcOutVol(s32 ch, s32 vol);
s32 Adx_ConvPan(s32 pan);
s32 Adx_CalcVolume(s32 ch, s32 vol);
s32 Adx_Stub265720(void);
void Adx_StopAll(void);
void Adx_PauseSeVoice(void);
void Adx_ResumeSeVoice(void);
void Adx_Play(s32 ch, s32 id, s32 vol, s32 pan);
void Adx_Stop(s32 ch);
void Adx_PlayPaused(s32 ch, s32 id, s32 vol, s32 pan);
void Adx_PlayFilePaused(s32 ch, char *fname, s32 vol, s32 pan);
void Adx_Resume(s32 ch);
void Adx_SetVolume(s32 ch, s32 vol);
s32 Adx_GetStat(s32 ch);
s32 Adx_IsStopped(s32 ch);
void Adx_SetPan(s32 ch, s32 pan0, s32 pan1);
void Adx_FadeOutStep(s32 ch);
void Adx_SetMono(s32 mono);

void Bgm_PlayEx(s32 id, s32 vol, s32 pan);
void Bgm_Play(s32 id);
void Bgm_Stop(void);
void Bgm_SetVolume(s32 vol);
s32 Bgm_GetStat(void);
s32 Bgm_IsStopped(void);
void Bgm_FadeOutStep(void);

void MapBgm_PlayEx(s32 id, s32 vol, s32 pan);
void MapBgm_Play(s32 id);
void MapBgm_Stop(void);
void MapBgm_SetVolume(s32 vol);
s32 MapBgm_GetStat(void);
s32 MapBgm_IsStopped(void);
void MapBgm_FadeOutStep(void);

void Voice_PlayCharaEx(s32 voice, s32 chara, s32 line, s32 vol, s32 pan);
void Voice_PlayChara(s32 voice, s32 chara, s32 line);
void Voice_Play(s32 voice, s32 id, s32 vol, s32 pan);
void Voice_PlayDefault(s32 voice, s32 id);
void Voice_PlayPaused(s32 voice, s32 id, s32 vol, s32 pan);
void Voice_PlayPausedDefault(s32 voice, s32 id);
void Voice_Resume(s32 voice);
void Voice_Stop(s32 voice);
s32 Voice_GetStat(s32 voice);
s32 Voice_IsStopped(s32 voice);
void Voice_FadeOutStep(s32 voice);

void StreamSe_Play(s32 se, s32 id, s32 vol, s32 pan);
void StreamSe_PlayDefault(s32 se, s32 id);
void StreamSe_PlayPaused(s32 se, s32 id, s32 vol, s32 pan);
void StreamSe_PlayPausedDefault(s32 se, s32 id);
void StreamSe_Resume(s32 se);
void StreamSe_Stop(s32 se);
s32 StreamSe_GetStat(s32 se);
s32 StreamSe_IsStopped(s32 se);
void StreamSe_FadeOutStep(s32 se);
# 3 "/src/src/sys/adx.c" 2


extern void ADXM_ExecMain(void);
extern void ADXT_Stop(ADXT_HN adxt);
extern s32 ADXT_GetStat(ADXT_HN adxt);
extern void ADXT_Pause(ADXT_HN adxt, s32 sw);
extern void ADXT_SetOutVol(ADXT_HN adxt, s32 vol);
extern s32 ADXT_GetOutVol(ADXT_HN adxt);
extern void ADXT_SetOutPan(ADXT_HN adxt, s32 chan, s32 pan);
extern void ADXT_StartFname(ADXT_HN adxt, char *fname);
extern void ADXT_SetOutputMono(s32 flag);


extern f32 Mathf_Sin(f32 angle);
extern s32 BtlScript_IsSlotBusy(s32 voice, s32 kind);



extern AdxPlayer gAdxPlayerTbl[];
extern s32 gAdxChannelGainTbl[];
extern AdxSaveView * __ptr32 __uptr gSaveData;




static s32 sStoryMusicHeld;
void Port_StoryMusicStart(s32 id){extern void Port_AdxOnce(void*);if(sStoryMusicHeld)return;if(id>=0){Bgm_Play(id);Port_AdxOnce(gAdxPlayerTbl[ADX_CH_BGM].adxt);}sStoryMusicHeld=1;}
void Port_StoryMusicEnd(void){if(sStoryMusicHeld){sStoryMusicHeld=0;Bgm_Stop();}}
static s32 sBeamSeWant[2],sBeamSeId[2]={-1,-1};
extern void Port_AdxRepeat(void*);
void Port_StreamBeamLoop(s32 se,s32 on){
 if((u32)se>=2)return;sBeamSeWant[se]=on!=0;
 if(sBeamSeId[se]==0x8D30){if(on)Port_AdxRepeat(gAdxPlayerTbl[se+ADX_CH_SE0].adxt);else Adx_Stop(se+ADX_CH_SE0);}
}
static void port_stream_started(s32 ch,s32 id){
 if(ch>=ADX_CH_SE0&&ch<=ADX_CH_SE1){s32 se=ch-ADX_CH_SE0;sBeamSeId[se]=id;if(id==0x8D30&&sBeamSeWant[se])Port_AdxRepeat(gAdxPlayerTbl[ch].adxt);}
}



s32 Adx_CalcOutVol(s32 ch, s32 vol) {
    s32 kind;
    s32 v;

    switch (ch) {
    case ADX_CH_BGM:
    case ADX_CH_MAP:
        kind = 1;
        break;
    default:
        kind = 2;
        break;
    }
    vol = vol * gAdxChannelGainTbl[ch] * gSaveData->volume[kind];
    vol = vol / 0x480;
    v = ((vol) < (0) ? (0) : (vol) > (0x80) ? (0x80) : (vol));
    vol = v;
    if (vol == 0) {
        vol = (-960);
    } else {
        f32 s = Mathf_Sin((0x80 - vol) * 0x800000p-30f);

        vol = s * s * 0x8f5c28p-25f * (-0xf00000p-14f);
    }
    return vol;
}


s32 Adx_ConvPan(s32 pan) {
    s32 p = ((pan) < (-0x40) ? (-0x40) : (pan) > (0x40) ? (0x40) : (pan));

    pan = p;
    return (pan - 1) / 4;
}


s32 Adx_CalcVolume(s32 ch, s32 vol) {
    s32 kind;
    s32 v;

    switch (ch) {
    case ADX_CH_BGM:
    case ADX_CH_MAP:
        kind = 1;
        break;
    default:
        kind = 2;
        break;
    }
    vol = vol * gAdxChannelGainTbl[ch] * gSaveData->volume[kind];
    vol = vol / 0x480;
    v = ((vol) < (0) ? (0) : (vol) > (0x80) ? (0x80) : (vol));
    vol = v;
    return vol;
}


s32 Adx_Stub265720(void) {
    return 0;
}


void Adx_StopAll(void) {
    s32 i;
    s32 done;

    Adx_ResumeSeVoice();
    for (i = 0; i < 6; i++) {
        Adx_Stop(i);
    }
    while (1) {
        done = 1;
        for (i = 0; i < 6; i++) {

            if(i==ADX_CH_BGM&&sStoryMusicHeld)continue;

            if (Adx_GetStat(i) != 0) {
                done = 0;
                break;
            }
        }
        if (done) {
            break;
        }
        ADXM_ExecMain();
    }
}


void Adx_PauseSeVoice(void) {
    ADXT_Pause(gAdxPlayerTbl[ADX_CH_SE0].adxt, 1);
    ADXT_Pause(gAdxPlayerTbl[ADX_CH_SE1].adxt, 1);
    ADXT_Pause(gAdxPlayerTbl[ADX_CH_VOICE0].adxt, 1);
    ADXT_Pause(gAdxPlayerTbl[ADX_CH_VOICE1].adxt, 1);
}


void Adx_ResumeSeVoice(void) {
    ADXT_Pause(gAdxPlayerTbl[ADX_CH_SE0].adxt, 0);
    ADXT_Pause(gAdxPlayerTbl[ADX_CH_SE1].adxt, 0);
    ADXT_Pause(gAdxPlayerTbl[ADX_CH_VOICE0].adxt, 0);
    ADXT_Pause(gAdxPlayerTbl[ADX_CH_VOICE1].adxt, 0);
}


void Adx_Play(s32 ch, s32 id, s32 vol, s32 pan) {

    if(ch==ADX_CH_BGM&&sStoryMusicHeld)return;

    switch (ch) {
    case ADX_CH_VOICE0:
        if (BtlScript_IsSlotBusy(0, 0)) {
            return;
        }
        if (BtlScript_IsSlotBusy(0, 1)) {
            return;
        }
        break;
    case ADX_CH_VOICE1:
        if (BtlScript_IsSlotBusy(1, 0)) {
            return;
        }
        if (BtlScript_IsSlotBusy(1, 1)) {
            return;
        }
        break;
    }
    Adx_SetPan(ch, pan, pan);
    Adx_SetVolume(ch, vol);
    ADXT_Pause(gAdxPlayerTbl[ch].adxt, 0);
    File_StartAdxById(gAdxPlayerTbl[ch].adxt, id);

    port_stream_started(ch,id);

}


void Adx_Stop(s32 ch) {

    if(ch==ADX_CH_BGM&&sStoryMusicHeld)return;


    if(ch>=ADX_CH_SE0&&ch<=ADX_CH_SE1){sBeamSeWant[ch-ADX_CH_SE0]=0;sBeamSeId[ch-ADX_CH_SE0]=-1;}

    ADXT_Stop(gAdxPlayerTbl[ch].adxt);
}


void Adx_PlayPaused(s32 ch, s32 id, s32 vol, s32 pan) {
    Adx_SetPan(ch, pan, pan);
    Adx_SetVolume(ch, vol);
    ADXT_Pause(gAdxPlayerTbl[ch].adxt, 1);
    File_StartAdxById(gAdxPlayerTbl[ch].adxt, id);

    port_stream_started(ch,id);

}


void Adx_PlayFilePaused(s32 ch, char *fname, s32 vol, s32 pan) {
    Adx_SetPan(ch, pan, pan);
    Adx_SetVolume(ch, vol);
    ADXT_Pause(gAdxPlayerTbl[ch].adxt, 1);
    ADXT_StartFname(gAdxPlayerTbl[ch].adxt, fname);

    port_stream_started(ch,-1);

}


void Adx_Resume(s32 ch) {
    ADXT_Pause(gAdxPlayerTbl[ch].adxt, 0);
}


void Adx_SetVolume(s32 ch, s32 vol) {
    ADXT_HN adxt = gAdxPlayerTbl[ch].adxt;

    ({ __auto_type __r2l1 = (Adx_CalcOutVol(ch, vol)); __auto_type __r2l2 = (adxt); ADXT_SetOutVol(__r2l2, __r2l1); });
}


s32 Adx_GetStat(s32 ch) {
    return ADXT_GetStat(gAdxPlayerTbl[ch].adxt);
}


s32 Adx_IsStopped(s32 ch) {
    s32 stopped;

    switch (Adx_GetStat(ch)) {
    case 0:
    case 5:
        stopped = 1;
        break;
    default:
        stopped = 0;
        break;
    }
    return stopped;
}


void Adx_SetPan(s32 ch, s32 pan0, s32 pan1) {
    ({ __auto_type __r2l3 = (Adx_ConvPan(pan0)); __auto_type __r2l4 = (gAdxPlayerTbl[ch].adxt); ADXT_SetOutPan(__r2l4, 0, __r2l3); });
    ({ __auto_type __r2l5 = (Adx_ConvPan(pan1)); __auto_type __r2l6 = (gAdxPlayerTbl[ch].adxt); ADXT_SetOutPan(__r2l6, 1, __r2l5); });
}


void Adx_FadeOutStep(s32 ch) {

    if(ch==ADX_CH_BGM&&sStoryMusicHeld)return;

    s32 min = (-960);
    s32 vol = ADXT_GetOutVol(gAdxPlayerTbl[ch].adxt);

    if (vol > min) {
        vol -= 120;
        if (vol < (-960)) {
            vol = (-960);
        }
        ADXT_SetOutVol(gAdxPlayerTbl[ch].adxt, vol);
    }
}


void Adx_SetMono(s32 mono) {
    ADXT_SetOutputMono(mono != 0);
}


void Bgm_PlayEx(s32 id, s32 vol, s32 pan) {
    Adx_Play(ADX_CH_BGM, id, vol, pan);
}


void Bgm_Play(s32 id) {
    Bgm_PlayEx(id, 0x40, 0);
}


void Bgm_Stop(void) {
    Adx_Stop(ADX_CH_BGM);
}


void Bgm_SetVolume(s32 vol) {
    Adx_SetVolume(ADX_CH_BGM, vol);
}


s32 Bgm_GetStat(void) {
    return Adx_GetStat(ADX_CH_BGM);
}


s32 Bgm_IsStopped(void) {
    return Adx_IsStopped(ADX_CH_BGM);
}


void Bgm_FadeOutStep(void) {
    Adx_FadeOutStep(ADX_CH_BGM);
}


void MapBgm_PlayEx(s32 id, s32 vol, s32 pan) {
    Adx_Play(ADX_CH_MAP, id, vol, pan);
}


void MapBgm_Play(s32 id) {
    MapBgm_PlayEx(id, 0x40, 0);
}


void MapBgm_Stop(void) {
    Adx_Stop(ADX_CH_MAP);
}


void MapBgm_SetVolume(s32 vol) {
    Adx_SetVolume(ADX_CH_MAP, vol);
}


s32 MapBgm_GetStat(void) {
    return Adx_GetStat(ADX_CH_MAP);
}


s32 MapBgm_IsStopped(void) {
    return Adx_IsStopped(ADX_CH_MAP);
}


void MapBgm_FadeOutStep(void) {
    Adx_FadeOutStep(ADX_CH_MAP);
}


void Voice_PlayCharaEx(s32 voice, s32 chara, s32 line, s32 vol, s32 pan) {

    if (voice >= 2) {
        return;
    }

    s32 id;

    if (gSaveData->flags & 1) {
        id = 0xCC32 + (chara * 100 + line);
    } else {
        id = 0x8D4E + (chara * 100 + line);
    }
    Adx_Play(voice + ADX_CH_VOICE0, id, vol, pan);
}


void Voice_PlayChara(s32 voice, s32 chara, s32 line) {

    if (voice >= 2) {
        return;
    }

    Voice_PlayCharaEx(voice, chara, line, 0x80, 0);
}


void Voice_Play(s32 voice, s32 id, s32 vol, s32 pan) {

    if (voice >= 2) {
        return;
    }

    Adx_Play(voice + ADX_CH_VOICE0, id, vol, pan);
}


void Voice_PlayDefault(s32 voice, s32 id) {

    if (voice >= 2) {
        return;
    }

    Voice_Play(voice, id, 0x80, 0);
}


void Voice_PlayPaused(s32 voice, s32 id, s32 vol, s32 pan) {

    if (voice >= 2) {
        return;
    }

    Adx_PlayPaused(voice + ADX_CH_VOICE0, id, vol, pan);
}


void Voice_PlayPausedDefault(s32 voice, s32 id) {

    if (voice >= 2) {
        return;
    }

    Voice_PlayPaused(voice, id, 0x80, 0);
}


void Voice_Resume(s32 voice) {

    if (voice >= 2) {
        return;
    }

    Adx_Resume(voice + ADX_CH_VOICE0);
}


void Voice_Stop(s32 voice) {

    if (voice >= 2) {
        return;
    }

    Adx_Stop(voice + ADX_CH_VOICE0);
}


s32 Voice_GetStat(s32 voice) {

    if (voice >= 2) {
        return 0;
    }

    return Adx_GetStat(voice + ADX_CH_VOICE0);
}


s32 Voice_IsStopped(s32 voice) {

    if (voice >= 2) {
        return 1;
    }

    return Adx_IsStopped(voice + ADX_CH_VOICE0);
}


void Voice_FadeOutStep(s32 voice) {

    if (voice >= 2) {
        return;
    }

    Adx_FadeOutStep(voice + ADX_CH_VOICE0);
}


void StreamSe_Play(s32 se, s32 id, s32 vol, s32 pan) {

    if (se >= 2) {
        return;
    }

    Adx_Play(se + ADX_CH_SE0, id, vol, pan);
}


void StreamSe_PlayDefault(s32 se, s32 id) {

    if (se >= 2) {
        return;
    }

    StreamSe_Play(se, id, 0x40, 0);
}


void StreamSe_PlayPaused(s32 se, s32 id, s32 vol, s32 pan) {

    if (se >= 2) {
        return;
    }

    Adx_PlayPaused(se + ADX_CH_SE0, id, vol, pan);
}


void StreamSe_PlayPausedDefault(s32 se, s32 id) {

    if (se >= 2) {
        return;
    }

    StreamSe_PlayPaused(se, id, 0x40, 0);
}


void StreamSe_Resume(s32 se) {

    if (se >= 2) {
        return;
    }

    Adx_Resume(se + ADX_CH_SE0);
}


void StreamSe_Stop(s32 se) {

    if (se >= 2) {
        return;
    }

    Adx_Stop(se + ADX_CH_SE0);
}


s32 StreamSe_GetStat(s32 se) {

    if (se >= 2) {
        return 0;
    }

    return Adx_GetStat(se + ADX_CH_SE0);
}


s32 StreamSe_IsStopped(s32 se) {

    if (se >= 2) {
        return 1;
    }

    return Adx_IsStopped(se + ADX_CH_SE0);
}


void StreamSe_FadeOutStep(s32 se) {

    if (se >= 2) {
        return;
    }

    Adx_FadeOutStep(se + ADX_CH_SE0);
}

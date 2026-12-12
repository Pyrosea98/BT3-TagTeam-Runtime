# 1 "/src/src/sys/file.c"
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
# 1 "/src/src/sys/file.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/sys/file.c" 2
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
# 3 "/src/src/sys/file.c" 2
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
# 4 "/src/src/sys/file.c" 2


extern void *memset(void *dst, s32 value, u32 size);


extern void *sceGsSyncVCallback(s32 (*handler)(s32));
extern s32 sceCdGetDiskTypeSafe(void);
extern s32 sceCdStatus(void);
extern s32 sceCdSearchFile(void *file, char *name);


extern void ADXPS2_ExecVint(s32 mode);
extern void ADXPS2_SetupDvdFs(AdxDvdFsParam *param);
extern void ADXPS2_LoadFcacheDvd(AdxFcacheParam *param);
extern void ADXPS2_SetupThrd(void *param, s32 unk);
extern void ADXM_ExecMain(void);
extern void ADXM_WaitVsync(void);
extern void ADXERR_EntryErrFunc(void (*func)(void *obj, char *msg), void *obj);
extern s32 ADXF_LoadPartitionNw(s32 ptid, char *fname, void *dir, void *ptinfo);
extern s32 ADXF_GetPtStat(s32 ptid);
extern ADXF ADXF_Open(char *fname, void *atr);
extern ADXF ADXF_OpenAfs(s32 ptid, s32 flid);
extern void ADXF_Close(ADXF adxf);
extern s32 ADXF_ReadNw(ADXF adxf, s32 nsct, void *buf);
extern s32 ADXF_Stop(ADXF adxf);
extern s32 ADXF_GetFsizeSct(ADXF adxf);
extern s32 ADXF_GetStat(ADXF adxf);
extern void ADXT_Init(void);
extern ADXT_HN ADXT_Create(s32 maxnch, void *work, s32 worksize);
extern void ADXT_SetReloadSct(ADXT_HN adxt, s32 nsct);
extern void ADXT_SetSvrFreq(ADXT_HN adxt, s32 freq);
extern void ADXT_StartAfs(ADXT_HN adxt, s32 patid, s32 fid);

extern u32 gVsyncCount;
extern AfsPartition gAfsPartitionTbl[];
extern AdxPlayer gAdxPlayerTbl[];
extern char * __ptr32 __uptr gDiscExeNameTbl[];
extern AdxDvdFsParam gAdxDvdFsParam;
extern AdxFcacheParam gAdxFcacheParam;
extern FileReqQueue gFileReq;
extern char gFileRootDir[];
extern char gFileDirName[];


s32 File_Stub264A50(void) {
    return 0;
}


s32 Vsync_Handler(s32 cause) {
    gVsyncCount++;
    ADXPS2_ExecVint(0);



    return 0;
}


void Vsync_InstallHandler(void) {
    sceGsSyncVCallback(Vsync_Handler);
}


void File_AdxErrorCallback(void *obj, char *msg) {
}


s32 File_LoadPartitionNw(s32 pt) {
    AfsPartition * __ptr32 __uptr part = &gAfsPartitionTbl[pt];






    if (part->name == 0) {
        static char * __ptr32 __uptr const kPortPartitionNames[3] = {
            "pzs3us0.afs", "pzs3us1.afs", "pzs3us2.afs"
        };
        if (pt >= 0 && pt < 3) {
            part->name = kPortPartitionNames[pt];
        }
    }


    return ADXF_LoadPartitionNw(pt, part->name, 0, part->info);
}


s32 File_IsPartitionLoaded(s32 pt) {
    return ADXF_GetPtStat(pt) == 3;
}


s32 File_WaitPartition(s32 pt) {
    while (ADXF_GetPtStat(pt) != 3) {
        ADXM_ExecMain();
    }
    return 1;
}


void File_WaitPartitionTimeout(s32 pt) {
    s32 i;

    for (i = 0; i < 2400; i++) {
        if (ADXF_GetPtStat(pt) == 3) {
            break;
        }
        ADXM_ExecMain();
    }
}


void File_Init(void) {
    File_InitAdx();
    File_LoadPartition1();
}


void File_InitAdx(void) {
    AdxDvdFsParam * __ptr32 __uptr dvd = &gAdxDvdFsParam;
    AdxFcacheParam * __ptr32 __uptr fc;
    AfsPartition * __ptr32 __uptr part;
    AdxPlayer * __ptr32 __uptr player;
    s32 i;

    memset(dvd, 0, sizeof(AdxDvdFsParam));
    dvd->rootDir = gFileRootDir;
    ADXPS2_SetupDvdFs(dvd);

    fc = &gAdxFcacheParam;
    memset(fc, 0, sizeof(AdxFcacheParam));
    fc->dirFile = gFileDirName;
    fc->maxFiles = 0x10;
    fc->bufSize = 0x190;
    fc->buf = Heap_Alloc(0x190, 0x20, 0, 2);
    ADXPS2_LoadFcacheDvd(fc);

    ADXPS2_SetupThrd(0, 0);
    ADXT_Init();
    Vsync_InstallHandler();
    ADXERR_EntryErrFunc(File_AdxErrorCallback, 0);





    {
        static const s32 kPortInfoSize[3] = {0x11C, 0x1BA8, 0x1FE7C};
        static const s32 kPortWorkSize[6] = {
            0x659E4, 0x299E4, 0x301E4, 0x301E4, 0x301E4, 0x301E4
        };
        static const s32 kPortReloadSct[6] = {0x28, 0x14, 0x28, 0x28, 0x28, 0x28};
        for (i = 0; i < 3; i++) {
            if (gAfsPartitionTbl[i].infoSize == 0) gAfsPartitionTbl[i].infoSize = kPortInfoSize[i];
        }
        for (i = 0; i < 6; i++) {
            if (gAdxPlayerTbl[i].workSize == 0) gAdxPlayerTbl[i].workSize = kPortWorkSize[i];
            if (gAdxPlayerTbl[i].reloadSct == 0) gAdxPlayerTbl[i].reloadSct = kPortReloadSct[i];
        }
    }


    part = gAfsPartitionTbl;
    for (i = 0; i < 3; i++, part++) {
        part->info = Heap_Alloc(part->infoSize, 0x20, 0, 2);
    }
    player = gAdxPlayerTbl;
    for (i = 0; i < 6; i++, player++) {
        player->work = Heap_Alloc(player->workSize, 0x20, 0, 2);
        player->adxt = ADXT_Create(2, player->work, player->workSize);
        ADXT_SetReloadSct(player->adxt, player->reloadSct);
        ADXT_SetSvrFreq(player->adxt, 30);
    }

    File_LoadPartitionNw(0);
    File_WaitPartition(0);
    File_InitRequests();
}


void File_LoadPartition1(void) {
    File_LoadPartitionNw(1);
    File_WaitPartition(1);
}


void File_Stub264D90(void) {
}


void Vsync_Wait(u32 count) {
    s32 waited = 0;

    while (gVsyncCount < count - 1) {
        ADXM_WaitVsync();
        waited = 1;
    }
    if (gVsyncCount < count || !waited) {
        ADXM_WaitVsync();
    }
    gVsyncCount = 0;
}


s32 Disc_Identify(void) {
    u8 file[0x24];
    s32 result;
    u32 i;

    switch (sceCdGetDiskTypeSafe()) {
    case 1:
        result = -2;
        break;
    case 0x14:
        result = -1;
        break;
    default:
        result = -3;
        break;
    }
    if (result == -1) {
        for (i = 0; i < 3; i++) {
            if (sceCdSearchFile(file, gDiscExeNameTbl[i]) == 1) {
                result = i;
                break;
            }
        }
    }
    return result;
}


s32 Disc_GetDriveState(void) {
    s32 state;

    switch (sceCdStatus()) {
    case 0:
        state = 0;
        break;
    case 1:
        state = 1;
        break;
    case 2:
        state = 2;
        break;
    case 6:
        state = 3;
        break;
    case 10:
        state = 4;
        break;
    case 18:
        state = 5;
        break;
    case 0x20:
    default:
        state = 6;
        break;
    }
    if (state != 1 && state != 6) {
        if (sceCdGetDiskTypeSafe() == 0) {
            state = 7;
        }
    }
    return state;
}


s32 File_Stub264F70(void) {
    return 0;
}


void File_InitRequests(void) {
    FileReqQueue * __ptr32 __uptr queue = &gFileReq;
    List * __ptr32 __uptr free = &queue->free;
    FileReq * __ptr32 __uptr req;
    s32 i;

    List_Init(free);
    List_Init(&queue->pending);
    req = queue->entries;
    for (i = 0; i < 32; i++, req++) {
        req->flags = 0;
        List_PushBack(free, &req->node);
    }
    queue->state = FILE_QUEUE_IDLE;
    queue->adxf = 0;
}


void *File_LoadSyncEx(s32 id, char *name, void *buf, s32 unused) {
    ADXF adxf;
    s32 sectors;
    void * __ptr32 __uptr dst;

    do {
        if (id >= 0) {
            adxf = File_OpenById(id);
        } else {
            adxf = ADXF_Open(name, 0);
        }
    } while (adxf == 0);

    sectors = ADXF_GetFsizeSct(adxf);
    dst = buf;
    if (buf == 0) {
        dst = Heap_Alloc(sectors * 0x800, 0x40, 0, 2);
    }
    while (ADXF_ReadNw(adxf, sectors, dst) != sectors) {
    }
    do {
        ADXM_ExecMain();
    } while (ADXF_GetStat(adxf) != 3);
    ADXF_Close(adxf);
    buf = dst;
    return buf;
}


s32 File_IsBusy(void) {
    return gFileReq.state != FILE_QUEUE_IDLE;
}


s32 File_GetPendingCount(void) {
    return List_GetCount(&gFileReq.pending);
}




void Port_FileKeepRequestBuffer(void *buffer) {
    FileReq * __ptr32 __uptr req;
    if (buffer == 0) return;
    for (req = (FileReq * __ptr32 __uptr )List_GetHead(&gFileReq.pending); req != 0;
         req = (FileReq * __ptr32 __uptr )List_GetNext(&req->node)) {
        if (req->buf == buffer) req->flags &= ~0x01;
    }
}



void File_CancelRequests(void) {
    FileReqQueue * __ptr32 __uptr queue = &gFileReq;
    FileReq * __ptr32 __uptr req;

    if (File_IsBusy()) {
        if (queue->adxf != 0) {
            ADXF_Stop(queue->adxf);
            ADXF_Close(queue->adxf);
        }
        for (req = (FileReq * __ptr32 __uptr )List_GetHead(&queue->pending); req != 0; req = (FileReq * __ptr32 __uptr )List_GetNext(&req->node)) {
            if (req->flags & 0x01) {
                Heap_Free(req->buf);
            }
            req->flags = 0;
        }
    }
    queue->state = FILE_QUEUE_IDLE;
    queue->adxf = 0;
    List_AppendList(&queue->free, &queue->pending);
}


void *File_Request(s32 id, void *buf) {
    FileReqQueue * __ptr32 __uptr queue = &gFileReq;
    s32 flags = 0;
    ADXF adxf;
    s32 sectors;
    void * __ptr32 __uptr dst;
    FileReq * __ptr32 __uptr req;

    do {
        adxf = File_OpenById(id);
    } while (adxf == 0);

    sectors = ADXF_GetFsizeSct(adxf);
    dst = buf;
    if (buf == 0) {
        dst = Heap_Alloc(sectors * 0x800, 0x40, 0, 2);
        flags = 0x01;
    }
    ADXF_Close(adxf);

    req = (FileReq * __ptr32 __uptr )List_PopFront(&queue->free);
    req->flags = flags;
    req->id = id;
    req->sectors = sectors;
    req->buf = dst;
    List_PushBack(&queue->pending, &req->node);
    buf = dst;
    return buf;
}


static s32 File_UpdateRequestsOnce(void) {
    FileReqQueue * __ptr32 __uptr queue = &gFileReq;
    s32 done = 0;
    List * __ptr32 __uptr pending;
    FileReq * __ptr32 __uptr req;
    FileReq * __ptr32 __uptr entry;
    s32 i;

    if (File_GetPendingCount() == 0) {
        return 1;
    }
    pending = &queue->pending;
    req = (FileReq * __ptr32 __uptr )List_GetHead(pending);
    switch (queue->state) {
    case FILE_QUEUE_IDLE:
        queue->state = FILE_QUEUE_OPEN;
        entry = queue->entries;
        for (i = 0; i < 32; i++, entry++) {
            entry->flags &= ~0x10;
        }

    case FILE_QUEUE_OPEN:
        queue->adxf = File_OpenById(req->id);
        if (queue->adxf != 0) {
            queue->state = FILE_QUEUE_READ;
        }
        break;
    case FILE_QUEUE_READ:
        if (ADXF_ReadNw(queue->adxf, req->sectors, req->buf) == req->sectors) {
            queue->state = FILE_QUEUE_WAIT;
        }
        break;
    case FILE_QUEUE_WAIT:
        if (ADXF_GetStat(queue->adxf) == 3) {
            ADXF_Close(queue->adxf);
            queue->adxf = 0;
            queue->state = FILE_QUEUE_NEXT;
        }
        break;
    case FILE_QUEUE_NEXT:
        req->flags |= 0x10;
        List_Remove(pending, &req->node);
        List_PushBack(&queue->free, &req->node);
        if (File_GetPendingCount() > 0) {
            queue->state = FILE_QUEUE_OPEN;
        } else {
            queue->state = FILE_QUEUE_IDLE;
            done = 1;
        }
        break;
    }
    return done;
}


s32 File_GetSize(s32 id) {
    ADXF adxf;
    s32 sectors;

    do {
        adxf = File_OpenById(id);
    } while (adxf == 0);
    sectors = ADXF_GetFsizeSct(adxf);
    ADXF_Close(adxf);
    return sectors * 0x800;
}


void *File_LoadSyncByName(char *name, void *buf, s32 unused) {
    return File_LoadSyncEx(-1, name, buf, unused);
}


void *File_LoadSync(s32 id, void *buf, s32 unused) {
    return File_LoadSyncEx(id, 0, buf, unused);
}





s32 File_UpdateRequests(void) {

 extern int Port_StoryActive(void),Port_StoryChapter(void);
 int ch=Port_StoryChapter(),i;
 if(Port_StoryActive()&&(ch==17||ch==18)){
  for(i=0;i<32;i++){
   int state=gFileReq.state,count=File_GetPendingCount();
   int done=File_UpdateRequestsOnce();
   if(done)return 1;
   if(state==gFileReq.state&&count==File_GetPendingCount())return 0;
  }
  return 0;
 }

 return File_UpdateRequestsOnce();
}

FileReqQueue *File_GetRequestQueue(void) {
    return &gFileReq;
}


ADXF File_OpenById(s32 id) {


    if (((u32)id & 0xF0000000u) == 0x40000000u) {
        return ADXF_OpenAfs((id >> 24) & 0x0F, id & 0xFFFFFF);
    }

    return ADXF_OpenAfs(id <= 0 ? 0 : id < 0xD48 ? 1 : 2,
                        id <= 0 ? id : id < 0xD48 ? id - 1 : id - 0xD48);
}


void File_StartAdxById(ADXT_HN adxt, s32 id) {
    ADXT_StartAfs(adxt, id <= 0 ? 0 : id < 0xD48 ? 1 : 2,
                  id <= 0 ? id : id < 0xD48 ? id - 1 : id - 0xD48);
}

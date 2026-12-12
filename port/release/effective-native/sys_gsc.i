# 1 "/src/src/sys/gsc.c"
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
# 1 "/src/src/sys/gsc.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/sys/gsc.c" 2
# 1 "include/sys/gsc.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/gsc.h" 2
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
# 6 "include/sys/gsc.h" 2
# 34 "include/sys/gsc.h"
typedef struct GscChunk {
               u32 tag;
               u32 headSize;
               u32 dataSize;
               s32 arg;
} GscChunk;






typedef s32 (* __ptr32 __uptr GscHandler)(s32 phase, void *work);


typedef struct GscCommand {
               s32 id;
               GscHandler handler;
} GscCommand;


typedef struct GscFile {
               ListNode link;
               s32 unk8;
               s32 handle;
               s32 taskSerial;
               GscChunk * __ptr32 __uptr file;
               GscChunk * __ptr32 __uptr head;
               GscChunk * __ptr32 __uptr code;
               GscChunk * __ptr32 __uptr data;
} GscFile;


typedef struct GscTask {
               ListNode link;
               s32 unk8;
               s32 id;
               s32 action;
               GscChunk * __ptr32 __uptr data;
               u32 * __ptr32 __uptr pc;
               u32 * __ptr32 __uptr operand;
               s32 flags;
               s32 time;
               s32 child;
               s32 abort;
               u8 work[0x20];
} GscTask;

void Gsc_Init(GscCommand *commands, s32 fileMax, s32 taskMax);
void Gsc_InitDefault(GscCommand *commands);
void Gsc_Exit(void);
void Gsc_Nop(void);
void Gsc_SetCommands(GscCommand *commands);
void Gsc_Update(void);
void Gsc_StepTaskById(s32 id);
void Gsc_NotifyAll(void);
void Gsc_StepTask(GscTask *task);
s32 Gsc_LoadFile(GscChunk *file);
void Gsc_UnloadFile(s32 handle);
GscFile *Gsc_FindFile(s32 handle);
s32 Gsc_IsFileLoaded(s32 handle);
s32 Gsc_GetFileCount(void);
GscTask *Gsc_FindTask(s32 id);
s32 Gsc_IsTaskAlive(s32 id);
s32 Gsc_GetTaskCount(void);
s32 Gsc_GetTaskTime(s32 id);
s32 Gsc_StartMain(s32 handle);
void Gsc_RunAction(s32 handle, s32 action);
s32 Gsc_StartAction(s32 handle, s32 action);
void Gsc_KillTask(s32 id);
void Gsc_AbortTask(s32 id);
s32 Gsc_HasAction(s32 handle, s32 action);
GscTask *Gsc_GetCurrentTask(void);
s32 Gsc_CallAction(s32 action);
s32 Gsc_GetCurrentTime(void);
s32 Gsc_IsCurrentBegun(void);
void Gsc_DumpFile(s32 handle);
void Gsc_DumpCurrent(void);
void Gsc_DumpCommand(u32 *cmd, GscChunk *data);
void Gsc_DumpFileNode(GscFile *file);
void Gsc_DumpCommandsById(GscFile *file, s32 id);
s32 Gsc_GetInt(void);
f32 Gsc_GetFloat(void);
char *Gsc_GetString(void);
s32 Gsc_GetIntOr(s32 def);
f32 Gsc_GetFloatOr(f32 def);
char *Gsc_GetStringOr(char *def);
s32 Gsc_SkipOperand(void);
void Gsc_ResetOperands(void);
s32 Gsc_FindOption(s8 letter);
s32 Gsc_FindOptionN(s8 letter, s32 n);
s32 Gsc_SeekOption(s32 n);
s32 Gsc_CountOptions(void);
s32 Gsc_CountOption(s8 letter);
s32 Gsc_HasOperand(void);
s32 Gsc_MakeFileHandle(s32 serial);
s32 Gsc_MakeTaskId(s32 handle, s32 serial);
s32 Gsc_GetFileHandle(s32 id);
u32 *Gsc_NextCommand(u32 *cmd);
void *GscTask_PeekOperand(GscTask *task);
void *GscTask_NextOperand(GscTask *task, s32 type);
GscHandler Gsc_FindHandler(s32 id);
GscFile *Gsc_GetFreeFile(void);
void Gsc_LinkFile(GscFile *file);
void Gsc_FreeFile(GscFile *file);
GscTask *Gsc_GetFreeTask(void);
void Gsc_LinkTask(GscTask *task);
void Gsc_FreeTask(GscTask *task);
u32 *Gsc_FindAction(GscChunk *code, s32 action, s32 unused);
# 3 "/src/src/sys/gsc.c" 2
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
# 4 "/src/src/sys/gsc.c" 2
# 37 "/src/src/sys/gsc.c"
extern s32 gGscActive;
extern GscCommand * __ptr32 __uptr gGscCommands;
extern s32 gGscFileSerial;
extern s32 gGscFileMax;
extern GscFile * __ptr32 __uptr gGscFilePool;
extern GscTask * __ptr32 __uptr gGscCurTask;
extern s32 gGscTaskMax;
extern GscTask * __ptr32 __uptr gGscTaskPool;
extern List gGscTaskList;
extern List gGscFileFree;
extern List gGscFileList;
extern List gGscTaskFree;


void Gsc_Init(GscCommand *commands, s32 fileMax, s32 taskMax) {
    s32 i;

    gGscActive = 1;
    gGscFilePool = Heap_Alloc(fileMax * sizeof(GscFile), 0x20, 0, 2);
    gGscTaskPool = Heap_Alloc(taskMax * sizeof(GscTask), 0x20, 0, 2);
    gGscCommands = commands;
    gGscFileMax = fileMax;
    gGscFileSerial = 0;
    List_Init(&gGscFileList);
    List_Init(&gGscFileFree);
    gGscTaskMax = taskMax;
    gGscCurTask = 0;
    List_Init(&gGscTaskList);
    List_Init(&gGscTaskFree);
    for (i = 0; i < gGscFileMax; i++) {
        List_PushBack(&gGscFileFree, &gGscFilePool[i].link);
    }
    for (i = 0; i < gGscTaskMax; i++) {
        List_PushBack(&gGscTaskFree, &gGscTaskPool[i].link);
    }
}


void Gsc_InitDefault(GscCommand *commands) {
    Gsc_Init(commands, 10, 50);
}


void Gsc_Exit(void) {
    List_Init(&gGscFileList);
    List_Init(&gGscFileFree);
    List_Init(&gGscTaskList);
    List_Init(&gGscTaskFree);
    Heap_Free(gGscFilePool);
    Heap_Free(gGscTaskPool);
    gGscActive = 0;
    gGscCommands = 0;
    gGscCurTask = 0;
}


void Gsc_Nop(void) {
}


void Gsc_SetCommands(GscCommand *commands) {
    gGscCommands = commands;
}


void Gsc_Update(void) {
    GscTask * __ptr32 __uptr task;
    GscTask * __ptr32 __uptr next;

    if (gGscActive) {
        for (task = (GscTask * __ptr32 __uptr )List_GetHead(&gGscTaskList); task != 0; task = next) {
            next = (GscTask * __ptr32 __uptr )List_GetNext(&task->link);
            Gsc_StepTask(task);
        }
    }
}


void Gsc_StepTaskById(s32 id) {
    if (gGscActive) {
        Gsc_StepTask(Gsc_FindTask(id));
    }
}


void Gsc_NotifyAll(void) {
    GscTask * __ptr32 __uptr task;
    GscHandler handler;

    if (gGscActive) {
        task = (GscTask * __ptr32 __uptr )List_GetHead(&gGscTaskList);
        if (task != 0) {
            do {
                gGscCurTask = task;
                if ((*task->pc & 0xF) == 1) {
                    handler = Gsc_FindHandler(((u16 * __ptr32 __uptr )task->pc)[1]);
                    Gsc_ResetOperands();
                    ((__typeof__(*(handler)) *)(handler))(3, task->work);
                }
                task = (GscTask * __ptr32 __uptr )List_GetNext(&task->link);
            } while (task != 0);
            gGscCurTask = 0;
        }
    }
}


void Gsc_StepTask(GscTask *task) {
    s32 run;
    GscHandler handler;
    s32 done;
    u32 * __ptr32 __uptr cmd;
    s32 type;
    u32 * __ptr32 __uptr next;
    u32 * __ptr32 __uptr next2;
    s32 action;

    gGscCurTask = task;
    run = 1;
    do {
        cmd = task->pc;
        type = *cmd & 0xF;
        switch (type) {
        case 0:
            Gsc_FreeTask(task);
            run = 0;
            break;
        case 2:
            Gsc_CallAction(((s16 * __ptr32 __uptr )cmd)[1]);
            next = task->pc;
            task->flags = 0;
            task->time = 0;
            task->pc = next + 1;
            break;
        case 3:
            action = ((s16 * __ptr32 __uptr )cmd)[1];
            if (!(task->flags & 1)) {
                task->child = Gsc_CallAction(action);
                task->flags |= 1;
            }
            if (task->abort) {
                Gsc_AbortTask(task->child);
            }
            if (!Gsc_IsTaskAlive(task->child)) {
                next2 = task->pc;
                task->flags = 0;
                task->time = 0;
                task->pc = next2 + 1;
            } else {
                run = 0;
            }
            break;
        case 1:
            done = 0;
            handler = Gsc_FindHandler(((u16 * __ptr32 __uptr )cmd)[1]);
            if (task->abort) {
                if (!(task->flags & 2)) {
                    Gsc_ResetOperands();
                    done = ((__typeof__(*(handler)) *)(handler))(4, task->work);
                    task->flags |= 2;
                }
            } else if (!(task->flags & 1)) {
                Gsc_ResetOperands();
                done = ((__typeof__(*(handler)) *)(handler))(0, task->work);
                task->flags |= 1;
            }
            if (done == 0) {
                Gsc_ResetOperands();
                done = ((__typeof__(*(handler)) *)(handler))(2, task->work);
            }
            if (done != 0) {
                Gsc_ResetOperands();
                ((__typeof__(*(handler)) *)(handler))(1, task->work);
                cmd = Gsc_NextCommand(task->pc);
                task->flags = 0;
                task->pc = cmd;
                task->time = 0;
            } else {
                run = 0;
                task->time += 10;
            }
            break;
        default:
            break;
        }
    } while (run);
    gGscCurTask = 0;
}


s32 Gsc_LoadFile(GscChunk *file) {
    GscFile * __ptr32 __uptr node;
    GscChunk * __ptr32 __uptr chunk;
    u32 i;
    u32 count;

    chunk = file;
    count = (sizeof(GscChunk) + chunk->headSize + chunk->dataSize) >> 2;
    for (i = 0; i < count; i++) {
    }
    node = Gsc_GetFreeFile();
    node->handle = Gsc_MakeFileHandle(gGscFileSerial);
    node->taskSerial = 0;
    gGscFileSerial++;
    node->file = chunk;
    chunk = (GscChunk * __ptr32 __uptr )((u8 * __ptr32 __uptr )chunk + chunk->headSize);
    node->head = chunk;
    chunk = ((GscChunk * __ptr32 __uptr )((u8 * __ptr32 __uptr )((chunk) + 1) + (chunk)->headSize + (chunk)->dataSize));
    node->code = chunk;
    chunk = ((GscChunk * __ptr32 __uptr )((u8 * __ptr32 __uptr )((chunk) + 1) + (chunk)->headSize + (chunk)->dataSize));
    node->data = chunk;
    Gsc_LinkFile(node);
    return node->handle;
}


void Gsc_UnloadFile(s32 handle) {
    GscFile * __ptr32 __uptr file = Gsc_FindFile(handle);

    if (file != 0) {
        Gsc_FreeFile(file);
    }
}


GscFile *Gsc_FindFile(s32 handle) {
    GscFile * __ptr32 __uptr file;
    GscFile * __ptr32 __uptr found;

    file = (GscFile * __ptr32 __uptr )List_GetHead(&gGscFileList);
    found = 0;
    while (file != 0) {
        if (file->handle == handle) {
            found = file;
            break;
        }
        file = (GscFile * __ptr32 __uptr )List_GetNext(&file->link);
    }
    return found;
}


s32 Gsc_IsFileLoaded(s32 handle) {
    return Gsc_FindFile(handle) != 0;
}


s32 Gsc_GetFileCount(void) {
    return List_GetCount(&gGscFileList);
}


GscTask *Gsc_FindTask(s32 id) {
    GscTask * __ptr32 __uptr task;
    GscTask * __ptr32 __uptr found;

    task = (GscTask * __ptr32 __uptr )List_GetHead(&gGscTaskList);
    found = 0;
    while (task != 0) {
        if (task->id == id) {
            found = task;
            break;
        }
        task = (GscTask * __ptr32 __uptr )List_GetNext(&task->link);
    }
    return found;
}


s32 Gsc_IsTaskAlive(s32 id) {
    return Gsc_FindTask(id) != 0;
}


s32 Gsc_GetTaskCount(void) {
    return List_GetCount(&gGscTaskList);
}


s32 Gsc_GetTaskTime(s32 id) {
    GscTask * __ptr32 __uptr task = Gsc_FindTask(id);
    s32 time = 0;

    if (task != 0) {
        time = task->time;
    }
    return time;
}


s32 Gsc_StartMain(s32 handle) {
    return Gsc_StartAction(handle, -1);
}


void Gsc_RunAction(s32 handle, s32 action) {
    s32 id = Gsc_StartAction(handle, action);

    while (Gsc_IsTaskAlive(id)) {
        Gsc_StepTaskById(id);
    }
}


s32 Gsc_StartAction(s32 handle, s32 action) {
    GscFile * __ptr32 __uptr file = Gsc_FindFile(handle);
    GscTask * __ptr32 __uptr task = Gsc_GetFreeTask();

    task->action = action;
    task->id = Gsc_MakeTaskId(handle, file->taskSerial);
    file->taskSerial++;
    task->data = file->data;
    task->pc = Gsc_FindAction(file->code, action, 1);
    task->operand = 0;
    task->flags = 0;
    task->time = 0;
    task->child = 0;
    task->abort = 0;
    Gsc_LinkTask(task);
    return task->id;
}


void Gsc_KillTask(s32 id) {
    GscTask * __ptr32 __uptr task = Gsc_FindTask(id);

    if (task != 0) {
        Gsc_FreeTask(task);
    }
}


void Gsc_AbortTask(s32 id) {
    GscTask * __ptr32 __uptr task = Gsc_FindTask(id);

    if (task != 0) {
        task->abort = 1;
    }
}


s32 Gsc_HasAction(s32 handle, s32 action) {
    return ({ __auto_type __r2l1 = (action); __auto_type __r2l2 = (Gsc_FindFile(handle)->code); Gsc_FindAction(__r2l2, __r2l1, 0); }) != 0;
}


GscTask *Gsc_GetCurrentTask(void) {
    return gGscCurTask;
}


s32 Gsc_CallAction(s32 action) {
    GscTask * __ptr32 __uptr cur = Gsc_GetCurrentTask();
    s32 id = ({ __auto_type __r2l3 = (action); __auto_type __r2l4 = (Gsc_GetFileHandle(cur->id)); Gsc_StartAction(__r2l4, __r2l3); });

    Gsc_StepTask(Gsc_FindTask(id));
    gGscCurTask = cur;
    return id;
}


s32 Gsc_GetCurrentTime(void) {
    return Gsc_GetTaskTime(Gsc_GetCurrentTask()->id);
}


s32 Gsc_IsCurrentBegun(void) {
    return Gsc_GetCurrentTask()->flags & 1;
}


void Gsc_DumpFile(s32 handle) {
    Gsc_DumpFileNode(Gsc_FindFile(handle));
}


void Gsc_DumpCurrent(void) {
    GscChunk * __ptr32 __uptr data = gGscCurTask->data;

    Gsc_DumpCommand(gGscCurTask->pc, (GscChunk * __ptr32 __uptr )((u8 * __ptr32 __uptr )data + data->headSize));
}




void Gsc_DumpCommand(u32 *cmd, GscChunk *data) {
    char * __ptr32 __uptr typeNames[5] = { "int   ", "float ", "string" };
    s32 kind;

    do {
        kind = *cmd & 0xF;
        switch (kind) {
        case 1:
            kind = ((u8 * __ptr32 __uptr )cmd)[1];
            break;
        case 2:
            kind = ((s16 * __ptr32 __uptr )cmd)[1];
            break;
        case 3:
            kind = ((s16 * __ptr32 __uptr )cmd)[1];
            break;
        case 8:
            kind = ((u8 * __ptr32 __uptr )cmd)[2];
            break;
        case 10:
            kind = (*cmd >> 4) & 0xF;
            break;
        }
        cmd++;
    } while (*cmd & 8);
}


void Gsc_DumpFileNode(GscFile *file) {
    GscChunk * __ptr32 __uptr action;
    u32 * __ptr32 __uptr data;
    u32 * __ptr32 __uptr cmd;

    action = (GscChunk * __ptr32 __uptr )((u8 * __ptr32 __uptr )file->code + file->code->headSize);
    data = (u32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )file->data + file->data->headSize);
    while (((((action->tag) & 0xFF000000) >> 24) | (((action->tag) & 0xFF0000) >> 8) | (((action->tag) & 0xFF00) << 8) | (((action->tag) & 0xFF) << 24)) == 0x47534143) {
        cmd = (u32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )action + action->headSize);
        while ((*cmd & 0xF) != 0) {
            Gsc_DumpCommand(cmd, (GscChunk * __ptr32 __uptr )data);
            cmd = Gsc_NextCommand(cmd);
        }
        action = ((GscChunk * __ptr32 __uptr )((u8 * __ptr32 __uptr )((action) + 1) + (action)->headSize + (action)->dataSize));
    }
}


void Gsc_DumpCommandsById(GscFile *file, s32 id) {
    GscChunk * __ptr32 __uptr action;
    u32 * __ptr32 __uptr data;
    u32 * __ptr32 __uptr cmd;

    action = (GscChunk * __ptr32 __uptr )((u8 * __ptr32 __uptr )file->code + file->code->headSize);
    data = (u32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )file->data + file->data->headSize);
    while (((((action->tag) & 0xFF000000) >> 24) | (((action->tag) & 0xFF0000) >> 8) | (((action->tag) & 0xFF00) << 8) | (((action->tag) & 0xFF) << 24)) == 0x47534143) {
        cmd = (u32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )action + action->headSize);
        while ((*cmd & 0xF) != 0) {
            if ((*cmd & 0xF) == 1 && ((u16 * __ptr32 __uptr )cmd)[1] == id) {
                Gsc_DumpCommand(cmd, (GscChunk * __ptr32 __uptr )data);
            }
            cmd = Gsc_NextCommand(cmd);
        }
        action = ((GscChunk * __ptr32 __uptr )((u8 * __ptr32 __uptr )((action) + 1) + (action)->headSize + (action)->dataSize));
    }
}


s32 Gsc_GetInt(void) {
    return *(s32 * __ptr32 __uptr )GscTask_NextOperand(gGscCurTask, 0);
}


f32 Gsc_GetFloat(void) {
    return *(f32 * __ptr32 __uptr )GscTask_NextOperand(gGscCurTask, 1);
}


char *Gsc_GetString(void) {
    return GscTask_NextOperand(gGscCurTask, 2);
}


s32 Gsc_GetIntOr(s32 def) {
    s32 * __ptr32 __uptr value = GscTask_NextOperand(gGscCurTask, 0);

    if (value == 0) {
        return def;
    }
    return *value;
}


f32 Gsc_GetFloatOr(f32 def) {
    f32 * __ptr32 __uptr value = GscTask_NextOperand(gGscCurTask, 1);

    if (value == 0) {
        return def;
    }
    return *value;
}


char *Gsc_GetStringOr(char *def) {
    char * __ptr32 __uptr value = GscTask_NextOperand(gGscCurTask, 2);

    if (value != 0) {
        def = value;
    }
    return def;
}


s32 Gsc_SkipOperand(void) {
    s32 has = Gsc_HasOperand();

    if (has) {
        gGscCurTask->operand++;
    }
    return has;
}


void Gsc_ResetOperands(void) {
    gGscCurTask->operand = gGscCurTask->pc + 1;
}


s32 Gsc_FindOption(s8 letter) {
    return Gsc_FindOptionN(letter, 0);
}


s32 Gsc_FindOptionN(s8 letter, s32 n) {
    u8 * __ptr32 __uptr word;
    s32 type;
    GscTask * __ptr32 __uptr task = gGscCurTask;
    s32 found = 0;
    s32 count = 0;

    word = (u8 * __ptr32 __uptr )(task->pc + ((u8 * __ptr32 __uptr )task->pc)[1] + 1);
    while (type = *(u32 * __ptr32 __uptr )word & 0xF, *(u32 * __ptr32 __uptr )word & 8) {
        if (type == 8 && word[1] == letter) {
            if (count >= n) {
                found = 1;
                task->operand = (u32 * __ptr32 __uptr )word + 1;
                break;
            }
            count++;
            word = word + word[2] * 4 + 4;
        } else {
            word += 4;
        }
    }
    return found;
}


s32 Gsc_SeekOption(s32 n) {
    u8 * __ptr32 __uptr word;
    s32 type;
    GscTask * __ptr32 __uptr task = gGscCurTask;
    s32 letter = 0;
    s32 count = 0;

    word = (u8 * __ptr32 __uptr )(task->pc + ((u8 * __ptr32 __uptr )task->pc)[1] + 1);
    while (type = *(u32 * __ptr32 __uptr )word & 0xF, *(u32 * __ptr32 __uptr )word & 8) {
        if (type == 8) {
            if (count >= n) {
                task->operand = (u32 * __ptr32 __uptr )word + 1;
                letter = (s8)word[1];
                break;
            }
            count++;
            word = word + word[2] * 4 + 4;
        } else {
            word += 4;
        }
    }
    return letter;
}


s32 Gsc_CountOptions(void) {
    s8 count = 0;
    u8 * __ptr32 __uptr word = (u8 * __ptr32 __uptr )(gGscCurTask->pc + ((u8 * __ptr32 __uptr )gGscCurTask->pc)[1] + 1);

    while (*(u32 * __ptr32 __uptr )word & 8) {
        if ((*(u32 * __ptr32 __uptr )word & 0xF) == 8) {
            count++;
            word = word + word[2] * 4 + 4;
        } else {
            word += 4;
        }
    }
    return count;
}


s32 Gsc_CountOption(s8 letter) {
    s8 count = 0;
    u8 * __ptr32 __uptr word = (u8 * __ptr32 __uptr )(gGscCurTask->pc + ((u8 * __ptr32 __uptr )gGscCurTask->pc)[1] + 1);

    while (*(u32 * __ptr32 __uptr )word & 8) {
        if ((*(u32 * __ptr32 __uptr )word & 0xF) == 8) {
            if (word[1] == letter) {
                count++;
            }
            word = word + word[2] * 4 + 4;
        } else {
            word += 4;
        }
    }
    return count;
}


s32 Gsc_HasOperand(void) {
    return (*gGscCurTask->operand & 0xF) == 10;
}


s32 Gsc_MakeFileHandle(s32 serial) {
    return serial << 16;
}


s32 Gsc_MakeTaskId(s32 handle, s32 serial) {
    return handle | (serial & 0xFFFF);
}


s32 Gsc_GetFileHandle(s32 id) {
    return id & 0xFFFF0000;
}


u32 *Gsc_NextCommand(u32 *cmd) {
    s32 count = ((u8 * __ptr32 __uptr )cmd)[1];
    u8 * __ptr32 __uptr word = (u8 * __ptr32 __uptr )(cmd + count + 1);
    s32 n;

    while (*(u32 * __ptr32 __uptr )word & 8) {
        if ((*(u32 * __ptr32 __uptr )word & 0xF) == 8) {
            n = word[2] + 1;
            word = word + word[2] * 4 + 4;
            count += n;
        } else {
            word += 4;
        }
    }
    return cmd + count + 1;
}


void *GscTask_PeekOperand(GscTask *task) {
    u32 word = *task->operand;
    u32 * __ptr32 __uptr values = (u32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )task->data + task->data->headSize);
    void * __ptr32 __uptr value = 0;

    if ((word & 0xF) == 10) {
        value = &values[word >> 8];
    }
    return value;
}


void *GscTask_NextOperand(GscTask *task, s32 type) {
    void * __ptr32 __uptr value = GscTask_PeekOperand(task);

    if (value != 0) {
        task->operand++;
    }
    return value;
}


GscHandler Gsc_FindHandler(s32 id) {
    GscCommand * __ptr32 __uptr entry = gGscCommands;
    GscHandler found = 0;

    while (entry->handler != 0) {
        if (entry->id == id) {
            found = entry->handler;
            break;
        }
        entry++;
    }
    return found;
}


GscFile *Gsc_GetFreeFile(void) {
    return (GscFile * __ptr32 __uptr )List_GetHead(&gGscFileFree);
}


void Gsc_LinkFile(GscFile *file) {
    List_Remove(&gGscFileFree, &file->link);
    List_PushBack(&gGscFileList, &file->link);
}


void Gsc_FreeFile(GscFile *file) {
    GscTask * __ptr32 __uptr task;
    GscTask * __ptr32 __uptr next;

    for (task = (GscTask * __ptr32 __uptr )List_GetHead(&gGscTaskList); task != 0; task = next) {
        next = (GscTask * __ptr32 __uptr )List_GetNext(&task->link);
        if (Gsc_GetFileHandle(task->id) == file->handle) {
            Gsc_FreeTask(task);
        }
    }
    List_Remove(&gGscFileList, &file->link);
    List_PushBack(&gGscFileFree, &file->link);
}


GscTask *Gsc_GetFreeTask(void) {
    return (GscTask * __ptr32 __uptr )List_GetHead(&gGscTaskFree);
}


void Gsc_LinkTask(GscTask *task) {
    List_Remove(&gGscTaskFree, &task->link);
    List_PushFront(&gGscTaskList, &task->link);
}


void Gsc_FreeTask(GscTask *task) {
    List_Remove(&gGscTaskList, &task->link);
    List_PushBack(&gGscTaskFree, &task->link);
}


u32 *Gsc_FindAction(GscChunk *code, s32 action, s32 unused) {
    GscChunk * __ptr32 __uptr chunk = (GscChunk * __ptr32 __uptr )((u8 * __ptr32 __uptr )code + code->headSize);
    u32 * __ptr32 __uptr found = 0;

    while (((((chunk->tag) & 0xFF000000) >> 24) | (((chunk->tag) & 0xFF0000) >> 8) | (((chunk->tag) & 0xFF00) << 8) | (((chunk->tag) & 0xFF) << 24)) == 0x47534143) {
        if (chunk->arg == action) {
            found = (u32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )chunk + chunk->headSize);
            break;
        }
        chunk = ((GscChunk * __ptr32 __uptr )((u8 * __ptr32 __uptr )((chunk) + 1) + (chunk)->headSize + (chunk)->dataSize));
    }
    return found;
}

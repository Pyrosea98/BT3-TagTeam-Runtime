# 1 "/src/src/battle/stgm_a_b.c"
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
# 1 "/src/src/battle/stgm_a_b.c" 2
# 23 "/src/src/battle/stgm_a_b.c"
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 24 "/src/src/battle/stgm_a_b.c" 2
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
# 25 "/src/src/battle/stgm_a_b.c" 2
# 1 "include/battle/stgm_a_b.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/stgm_a_b.h" 2
# 16 "include/battle/stgm_a_b.h"
typedef struct McCardPort {
               s32 flags;
               s32 ret;
               s32 result;
               s32 type;
               s32 free;
               s32 format;
               s32 fd;
               s32 size;
               void * __ptr32 __uptr buf;
} McCardPort;
# 47 "include/battle/stgm_a_b.h"
typedef struct McCardFile {
                void * __ptr32 __uptr icon;
                s32 unk4;
                s32 unk8;
                s32 iconSize;
                s32 unk10;
                s32 unk14;
                char dir[0x80];
                char sysPath[0x80];
                char iconPath[3][0x80];
                char dataPath[0x80];
                char title[0x44];
                char iconName[3][0x40];
                u16 titleBreak;
} McCardFile;


typedef struct McCardIconSys {
                char head[4];
                u16 unk4;
                u16 titleBreak;
                s32 unk8;
                s32 transRate;
                s32 bgColor[4][4];
                f32 lightDir[3][4];
                f32 lightColor[3][4];
                f32 ambient[4];
                char title[0x44];
                char viewName[0x40];
                char copyName[0x40];
                char delName[0x40];
                u8 unk1C4[0x200];
} McCardIconSys;

s32 McCard_GetStep(void);
void McCard_ResetStep(void);
void McCard_Init(void);
s32 McCard_GetInfo(s32 port);
s32 McCard_GetInfoSync(s32 port);
s32 McCard_Probe(s32 port);
s32 McCard_CheckChange(s32 port);
s32 McCard_Format(s32 port);
s32 McCard_CreateSave(s32 port, McCardFile *file);
s32 McCard_WriteSave(s32 port, void *data, s32 size, McCardFile *file);
s32 McCard_ReadFile(s32 port, void *buf, s32 size, McCardFile *file);
s32 McCard_LoadFile(s32 port, McCardFile *file);
s32 McCard_CheckFiles(s32 port, McCardFile *file);
void McCardFile_SetNames(McCardFile *file, char *name, s32 num, s32 unused, s32 replay);
s32 McCard_IsFatalError(s32 code);
s32 McCard_ReadDir(s32 port, s32 maxEntries, void *table);
s32 McCard_FindSystemSave(s32 port);
s32 McCard_FindSave(s32 port, McCardFile *file);
s32 McCard_Checksum(u32 *buf, s32 size, s32 write);
s32 McCard_CalcNeed(s32 port, McCardFile *file, s32 replay);
# 26 "/src/src/battle/stgm_a_b.c" 2

extern void *memset(void *dst, s32 c, u32 n);
extern void *memcpy(void *dst, const void *src, u32 n);
extern char *strcpy(char *dst, const char *src);
extern s32 sprintf(char *dst, const char *fmt, ...);

extern s32 func_002A1A48(void);
extern s32 func_002A1E58(s32 port, s32 slot, char *name, s32 mode);
extern s32 func_002A1F80(s32 port, s32 slot, char *name);
extern s32 func_002A1FB8(s32 fd);
extern s32 func_002A2078(s32 fd, s32 offset, s32 origin);
extern s32 func_002A2208(s32 fd, void *buf, s32 size);
extern s32 func_002A2320(s32 fd, void *buf, s32 size);
extern s32 func_002A2498(s32 mode, s32 *cmd, s32 *result);
extern s32 func_002A25B8(s32 port, s32 slot, s32 *type, s32 *free, s32 *format);
extern s32 func_002A27A8(s32 port, s32 slot, char *name, s32 mode, s32 maxent, void *table);
extern s32 func_002A2AC8(s32 port, s32 slot);
# 57 "/src/src/battle/stgm_a_b.c"
s32 gMcCardStep = 0;
s32 gMcCardCmd = 0;
extern McCardPort gMcCardPort[2];
extern McCardIconSys gMcCardIconSys;



typedef s32 McCardIVec[4] __attribute__((aligned(16)));
typedef f32 McCardFVec[4] __attribute__((aligned(16)));
# 74 "/src/src/battle/stgm_a_b.c"
s32 McCard_GetStep(void) {
    return gMcCardStep;
}


void McCard_ResetStep(void) {
    gMcCardStep = 0;
}


void McCard_Init(void) {
    memset(gMcCardPort, 0, sizeof(gMcCardPort));
    func_002A1A48();
    McCard_Probe(0);
}


s32 McCard_GetInfo(s32 port) {
    s32 ret;

    if (gMcCardCmd != 0) { gMcCardStep = (gMcCardCmd == (10)) ? gMcCardStep : 0; };
    switch (gMcCardStep) {
    case 0:
        gMcCardPort[port].result = 0;
        gMcCardCmd = 10;
        ret = func_002A25B8(port, 0, &gMcCardPort[port].type, &gMcCardPort[port].free, &gMcCardPort[port].format);
        gMcCardPort[port].ret = ret;
        if (ret < 0) {
            if (ret == -200) {
                func_002A2498(1, 0, 0);
            }
            return 0;
        }
        gMcCardStep++;
        return 0;
    case 1:
        if (func_002A2498(1, 0, &gMcCardPort[port].result) == 1) {
            gMcCardStep++;
            return 1;
        }
        return 0;
    }

}


s32 McCard_GetInfoSync(s32 port) {
    gMcCardPort[port].result = 0;
    gMcCardCmd = 24;
    gMcCardPort[port].ret = func_002A25B8(port, 0, &gMcCardPort[port].type, &gMcCardPort[port].free,
                                         &gMcCardPort[port].format);
    return func_002A2498(0, 0, &gMcCardPort[port].result);
}


s32 McCard_Probe(s32 port) {
    gMcCardCmd = 25;
    gMcCardPort[port].result = 0;
    gMcCardPort[port].ret = func_002A25B8(port, 0, 0, 0, 0);
    return func_002A2498(0, 0, &gMcCardPort[port].result);
}


s32 McCard_CheckChange(s32 port) {
    s32 ret;

    if (gMcCardCmd != 0) { gMcCardStep = (gMcCardCmd == (11)) ? gMcCardStep : 0; };
    switch (gMcCardStep) {
    case 0:
        gMcCardPort[port].result = 0;
        gMcCardCmd = 11;
        ret = func_002A25B8(port, 0, 0, 0, 0);
        gMcCardPort[port].ret = ret;
        if (ret < 0) {
            if (ret == -200) {
                func_002A2498(1, 0, 0);
            }
            return 0;
        }
        gMcCardStep++;
        return 0;
    case 1:
        if (func_002A2498(1, 0, &gMcCardPort[port].result) == 0) {
            return 0;
        }
        gMcCardStep++;
        return 1;
    }
}


s32 McCard_Format(s32 port) {
    s32 ret;

    if (gMcCardCmd != 0) { gMcCardStep = (gMcCardCmd == (12)) ? gMcCardStep : 0; };
    switch (gMcCardStep) {
    case 0:
        gMcCardPort[port].result = 0;
        gMcCardCmd = 12;
        ret = func_002A2AC8(port, 0);
        gMcCardPort[port].ret = ret;
        if (ret < 0) {
            if (ret == -200) {
                func_002A2498(1, 0, 0);
            }
            return 0;
        }
        gMcCardStep++;
        return 0;
    case 1:
        if (func_002A2498(1, 0, &gMcCardPort[port].result) == 0) {
            return 0;
        }
        if (gMcCardPort[port].result < 0) {
            return 0;
        }
        gMcCardStep = 0;
        gMcCardCmd = 0;
        return 1;
    default:
        gMcCardStep = 0;
        gMcCardCmd = 0;
        return 1;
    }
}





s32 McCard_CreateSave(s32 port, McCardFile *file) {
    McCardIVec bgColor[4] = {
        { 0xFF, 0x80, 0, 0 }, { 0xFF, 0x80, 0, 0 }, { 0x80, 0x80, 0x80, 0 }, { 0x80, 0x80, 0x80, 0 },
    };
    McCardFVec lightDir[3] = {
        { 0x800000p-24f, 0x800000p-24f, 0x800000p-24f, 0x0p0f }, { 0x800000p-24f, 0x800000p-24f, 0x800000p-24f, 0x0p0f }, { 0x800000p-24f, 0x800000p-24f, 0x800000p-24f, 0x0p0f },
    };
    McCardFVec lightColor[3] = {
        { 0x999999p-25f, 0x999999p-25f, 0xf5c28fp-29f, 0x0p0f }, { 0x999999p-25f, 0xccccccp-26f, 0xccccccp-26f, 0x0p0f }, { 0x8f5c28p-26f, 0x8f5c28p-26f, 0xccccccp-26f, 0x0p0f },
    };
    McCardFVec ambient = { 0x800000p-25f, 0x800000p-25f, 0x800000p-25f, 0x0p0f };
    s32 ret;

    if (gMcCardCmd != 0) { gMcCardStep = (gMcCardCmd == (14)) ? gMcCardStep : 0; };
    switch (gMcCardStep) {
    case 0:
        gMcCardPort[port].result = 0;
        gMcCardCmd = 14;
        ret = func_002A1F80(port, 0, file->dir);
        gMcCardPort[port].ret = ret;
        if (ret < 0) {
            if (ret == -200) {
                func_002A2498(1, 0, 0);
            }
            return 0;
        }
        gMcCardStep++;
        return 0;
    case 1:
        if (func_002A2498(1, 0, &gMcCardPort[port].result) == 0) {
            return 0;
        }
        if (gMcCardPort[port].result < 0) {
            if (gMcCardPort[port].result != -4) {
                return 0;
            }
            gMcCardPort[port].result = 0;
        }
        gMcCardStep++;
        return 0;
    case 2:
        gMcCardPort[port].ret = func_002A1E58(port, 0, file->sysPath, 0x202);
        if (gMcCardPort[port].ret < 0) {
            return 0;
        }
        gMcCardStep++;
        return 0;
    case 3:
        if (func_002A2498(1, 0, &gMcCardPort[port].result) == 0) {
            return 0;
        }
        if (gMcCardPort[port].result < 0) {
            return 0;
        }
        gMcCardPort[port].fd = gMcCardPort[port].result;
        gMcCardStep++;
        return 0;
    case 4:
        memset(&gMcCardIconSys, 0, sizeof(McCardIconSys));
        strcpy(gMcCardIconSys.head, "PS2D");
        strcpy(gMcCardIconSys.title, file->title);
        gMcCardIconSys.titleBreak = file->titleBreak;
        gMcCardIconSys.transRate = 0x60;
        memcpy(gMcCardIconSys.bgColor, bgColor, sizeof(bgColor));
        memcpy(gMcCardIconSys.lightDir, lightDir, sizeof(lightDir));
        memcpy(gMcCardIconSys.lightColor, lightColor, sizeof(lightColor));
        memcpy(gMcCardIconSys.ambient, ambient, sizeof(ambient));
        strcpy(gMcCardIconSys.viewName, file->iconName[0]);
        strcpy(gMcCardIconSys.copyName, file->iconName[1]);
        strcpy(gMcCardIconSys.delName, file->iconName[2]);
        gMcCardPort[port].ret = func_002A2320(gMcCardPort[port].fd, &gMcCardIconSys, sizeof(McCardIconSys));
        if (gMcCardPort[port].ret < 0) {
            return 0;
        }
        gMcCardStep++;
        return 0;
    case 5:
        if (func_002A2498(1, 0, &gMcCardPort[port].result) == 0) {
            return 0;
        }
        if (gMcCardPort[port].result < 0) {
            return 0;
        }
        gMcCardStep++;
        return 0;
    case 6:
        gMcCardPort[port].ret = func_002A1FB8(gMcCardPort[port].fd);
        if (gMcCardPort[port].ret < 0) {
            return 0;
        }
        gMcCardStep++;
        return 0;
    case 7:
        if (func_002A2498(1, 0, &gMcCardPort[port].result) == 0) {
            return 0;
        }
        if (gMcCardPort[port].result < 0) {
            return 0;
        }
        gMcCardStep++;
        return 0;
    case 8:
        gMcCardPort[port].ret = func_002A1E58(port, 0, file->iconPath[0], 0x202);
        if (gMcCardPort[port].ret < 0) {
            return 0;
        }
        gMcCardStep++;
        return 0;
    case 9:
        if (func_002A2498(1, 0, &gMcCardPort[port].result) == 0) {
            return 0;
        }
        if (gMcCardPort[port].result < 0) {
            return 0;
        }
        gMcCardPort[port].fd = gMcCardPort[port].result;
        gMcCardStep++;
        return 0;
    case 10:
        gMcCardPort[port].ret = func_002A2320(gMcCardPort[port].fd, file->icon, file->iconSize);
        if (gMcCardPort[port].ret < 0) {
            return 0;
        }
        gMcCardStep++;
        return 0;
    case 11:
        if (func_002A2498(1, 0, &gMcCardPort[port].result) == 0) {
            return 0;
        }
        if (gMcCardPort[port].result < 0) {
            return 0;
        }
        gMcCardStep++;
        return 0;
    case 12:
        gMcCardPort[port].ret = func_002A1FB8(gMcCardPort[port].fd);
        if (gMcCardPort[port].ret < 0) {
            return 0;
        }
        gMcCardStep++;
        return 0;
    case 13:
        if (func_002A2498(1, 0, &gMcCardPort[port].result) == 0) {
            return 0;
        }
        if (gMcCardPort[port].result < 0) {
            return 0;
        }
        gMcCardStep++;
        return 1;
    default:
        gMcCardStep = 0;
        gMcCardCmd = 0;
        return 1;
    }
}
# 385 "/src/src/battle/stgm_a_b.c"
s32 McCard_WriteSave(s32 port, void *data, s32 size, McCardFile *file) {
    s32 ret;

    if (gMcCardCmd != 0) { gMcCardStep = (gMcCardCmd == (15)) ? gMcCardStep : 0; };
    switch (gMcCardStep) {
    case 0:
        gMcCardPort[port].result = 0;
        gMcCardCmd = 15;
        ret = func_002A1E58(port, 0, file->dataPath, 0x202);
        gMcCardPort[port].ret = ret;
        if (ret < 0) {
            if (ret == -200) {
                func_002A2498(1, 0, 0);
            }
            return 0;
        }
        gMcCardStep++;
        return 0;
    case 1:
        if (func_002A2498(1, 0, &gMcCardPort[port].result) == 0) { return 0; };
        if (gMcCardPort[port].result < 0) {
            gMcCardPort[port].result = 0;
            gMcCardStep = 2;
            return 0;
        }
        gMcCardPort[port].fd = gMcCardPort[port].result;
        gMcCardStep = 4;
        return 0;
    case 2:
        gMcCardPort[port].ret = func_002A1E58(port, 0, file->dataPath, 2);
        if (gMcCardPort[port].ret < 0) {
            if (gMcCardPort[port].ret == -200) {
                func_002A2498(1, 0, 0);
            }
            return 0;
        }
        gMcCardStep++;
        return 0;
    case 3:
        if (func_002A2498(1, 0, &gMcCardPort[port].result) == 0) { return 0; }; if (gMcCardPort[port].result < 0) { return 0; };
        gMcCardPort[port].fd = gMcCardPort[port].result;
        gMcCardStep++;
        return 0;
    case 4:
        gMcCardPort[port].ret = (func_002A2320(gMcCardPort[port].fd, data, size)); if (gMcCardPort[port].ret < 0) { return 0; };
        gMcCardStep++;
        return 0;
    case 5:
        if (func_002A2498(1, 0, &gMcCardPort[port].result) == 0) { return 0; }; if (gMcCardPort[port].result < 0) { return 0; };
        if (gMcCardPort[port].result != size) {
            gMcCardPort[port].result = -8;
            return 0;
        }
        gMcCardStep++;
        return 0;
    case 6:
        gMcCardPort[port].ret = (func_002A1FB8(gMcCardPort[port].fd)); if (gMcCardPort[port].ret < 0) { return 0; };
        gMcCardStep++;
        return 0;
    case 7:
        if (func_002A2498(1, 0, &gMcCardPort[port].result) == 0) { return 0; }; if (gMcCardPort[port].result < 0) { return 0; };
        gMcCardStep++;
        return 0;
    case 8:
        gMcCardPort[port].ret = (func_002A1E58(port, 0, file->iconPath[0], 3)); if (gMcCardPort[port].ret < 0) { return 0; };
        gMcCardStep++;
        return 0;
    case 9:
        if (func_002A2498(1, 0, &gMcCardPort[port].result) == 0) { return 0; };
        if (gMcCardPort[port].result < 0) {
            if (gMcCardPort[port].result == -4) {
                gMcCardPort[port].result = 0;
                gMcCardStep++;
            }
            return 0;
        }
        gMcCardPort[port].fd = gMcCardPort[port].result;
        gMcCardStep = 12;
        return 0;
    case 10:
        gMcCardPort[port].ret = (func_002A1E58(port, 0, file->iconPath[0], 0x202)); if (gMcCardPort[port].ret < 0) { return 0; };
        gMcCardStep++;
        return 0;
    case 11:
        if (func_002A2498(1, 0, &gMcCardPort[port].result) == 0) { return 0; }; if (gMcCardPort[port].result < 0) { return 0; };
        gMcCardPort[port].fd = gMcCardPort[port].result;
        gMcCardStep = 16;
        return 0;
    case 12:
        gMcCardPort[port].ret = (func_002A2078(gMcCardPort[port].fd, 0, 2)); if (gMcCardPort[port].ret < 0) { return 0; };
        gMcCardStep++;
        return 0;
    case 13:
        if (func_002A2498(1, 0, &gMcCardPort[port].result) == 0) { return 0; }; if (gMcCardPort[port].result < 0) { return 0; };
        if (file->iconSize != gMcCardPort[port].result) {
            gMcCardStep++;
            return 0;
        }
        gMcCardStep = 18;
        return 0;
    case 14:
        gMcCardPort[port].ret = (func_002A2078(gMcCardPort[port].fd, 0, 0)); if (gMcCardPort[port].ret < 0) { return 0; };
        gMcCardStep++;
        return 0;
    case 15:
        if (func_002A2498(1, 0, &gMcCardPort[port].result) == 0) { return 0; }; if (gMcCardPort[port].result < 0) { return 0; };
        gMcCardStep++;
        return 0;
    case 16:
        gMcCardPort[port].ret = (func_002A2320(gMcCardPort[port].fd, file->icon, file->iconSize)); if (gMcCardPort[port].ret < 0) { return 0; };
        gMcCardStep++;
        return 0;
    case 17:
        if (func_002A2498(1, 0, &gMcCardPort[port].result) == 0) { return 0; }; if (gMcCardPort[port].result < 0) { return 0; };
        gMcCardStep++;
        return 0;
    case 18:
        gMcCardPort[port].ret = (func_002A1FB8(gMcCardPort[port].fd)); if (gMcCardPort[port].ret < 0) { return 0; };
        gMcCardStep++;
        return 0;
    case 19:
        if (func_002A2498(1, 0, &gMcCardPort[port].result) == 0) { return 0; }; if (gMcCardPort[port].result < 0) { return 0; };
        gMcCardStep++;
        return 1;
    default:
        gMcCardStep = 0;
        gMcCardCmd = 0;
        return 1;
    }
}





s32 McCard_ReadFile(s32 port, void *buf, s32 size, McCardFile *file) {
    s32 ret;

    if (gMcCardCmd != 0) { gMcCardStep = (gMcCardCmd == (16)) ? gMcCardStep : 0; };
    switch (gMcCardStep) {
    case 0:
        gMcCardPort[port].flags = 0;
        gMcCardPort[port].result = 0;
        gMcCardCmd = 16;
        ret = func_002A1E58(port, 0, file->dataPath, 1);
        gMcCardPort[port].ret = ret;
        if (ret < 0) {
            if (ret == -200) {
                func_002A2498(1, 0, 0);
            }
            return 0;
        }
        gMcCardStep++;
        return 0;
    case 1:
        if (func_002A2498(1, 0, &gMcCardPort[port].result) == 0) { return 0; };
        if (gMcCardPort[port].result < 0) {
            gMcCardStep = 0;
            return 0;
        }
        gMcCardPort[port].fd = gMcCardPort[port].result;
        gMcCardStep++;
        return 0;
    case 2:
        gMcCardPort[port].ret = (func_002A2208(gMcCardPort[port].fd, buf, size)); if (gMcCardPort[port].ret < 0) { return 0; };
        gMcCardStep++;
        return 0;
    case 3:
        if (func_002A2498(1, 0, &gMcCardPort[port].result) == 0) { return 0; };
        if (gMcCardPort[port].result < 0) {
            gMcCardStep = 0;
            return 0;
        }
        if (gMcCardPort[port].result != size) {
            gMcCardPort[port].flags |= 1;
        } else {
            gMcCardPort[port].flags |= 2;
        }
        gMcCardStep++;
        return 0;
    case 4:
        gMcCardPort[port].ret = (func_002A1FB8(gMcCardPort[port].fd)); if (gMcCardPort[port].ret < 0) { return 0; };
        gMcCardStep++;
        return 0;
    case 5:
        if (func_002A2498(1, 0, &gMcCardPort[port].result) == 0) { return 0; };
        if (gMcCardPort[port].result < 0) {
            gMcCardStep = 0;
            return 0;
        }
        gMcCardStep++;
        return 1;
    default:
        return 1;
    }
}





s32 McCard_LoadFile(s32 port, McCardFile *file) {
    s32 ret;

    if (gMcCardCmd != 0) { gMcCardStep = (gMcCardCmd == (17)) ? gMcCardStep : 0; };
    switch (gMcCardStep) {
    case 0:
        gMcCardPort[port].buf = 0;
        gMcCardPort[port].flags = 0;
        gMcCardPort[port].result = 0;
        gMcCardCmd = 17;
        ret = func_002A1E58(port, 0, file->dataPath, 1);
        gMcCardPort[port].ret = ret;
        if (ret < 0) {
            if (ret == -200) {
                func_002A2498(1, 0, 0);
            }
            return 0;
        }
        gMcCardStep++;
        return 0;
    case 1:
        if (func_002A2498(1, 0, &gMcCardPort[port].result) == 0) { return 0; }; if (gMcCardPort[port].result < 0) { return 0; };
        gMcCardPort[port].fd = gMcCardPort[port].result;
        gMcCardStep++;
        return 0;
    case 2:
        gMcCardPort[port].ret = (func_002A2078(gMcCardPort[port].fd, 0, 2)); if (gMcCardPort[port].ret < 0) { return 0; };
        gMcCardStep++;
        return 0;
    case 3:
        if (func_002A2498(1, 0, &gMcCardPort[port].result) == 0) { return 0; }; if (gMcCardPort[port].result < 0) { return 0; };
        gMcCardPort[port].size = gMcCardPort[port].result;
        gMcCardStep++;
        return 0;
    case 4:
        gMcCardPort[port].ret = (func_002A2078(gMcCardPort[port].fd, 0, 0)); if (gMcCardPort[port].ret < 0) { return 0; };
        gMcCardStep++;
        return 0;
    case 5:
        if (func_002A2498(1, 0, &gMcCardPort[port].result) == 0) { return 0; }; if (gMcCardPort[port].result < 0) { return 0; };
        gMcCardStep++;
        return 0;
    case 6:
        gMcCardPort[port].buf = Heap_Alloc(gMcCardPort[port].size, 0x20, 0, 2);
        gMcCardPort[port].ret = (func_002A2208(gMcCardPort[port].fd, gMcCardPort[port].buf, gMcCardPort[port].size)); if (gMcCardPort[port].ret < 0) { return 0; };
        gMcCardStep++;
        return 0;
    case 7:
        if (func_002A2498(1, 0, &gMcCardPort[port].result) == 0) { return 0; }; if (gMcCardPort[port].result < 0) { return 0; };
        if (gMcCardPort[port].result != gMcCardPort[port].size) {
            gMcCardPort[port].flags |= 1;
        }
        gMcCardStep++;
        return 0;
    case 8:
        gMcCardPort[port].ret = (func_002A1FB8(gMcCardPort[port].fd)); if (gMcCardPort[port].ret < 0) { return 0; };
        gMcCardStep++;
        return 0;
    case 9:
        if (func_002A2498(1, 0, &gMcCardPort[port].result) == 0) { return 0; }; if (gMcCardPort[port].result < 0) { return 0; };
        gMcCardStep++;
        return 1;
    default:
        return 1;
    }
}
# 660 "/src/src/battle/stgm_a_b.c"
s32 McCard_CheckFiles(s32 port, McCardFile *file) {
    s32 ret;
    s32 r;

    if (gMcCardCmd != 0) { gMcCardStep = (gMcCardCmd == (18)) ? gMcCardStep : 0; };
    switch (gMcCardStep) {
    case 0:
        gMcCardPort[port].result = 0;
        gMcCardCmd = 18;
        ret = func_002A1E58(port, 0, file->dataPath, 1);
        gMcCardPort[port].ret = ret;
        if (ret < 0) {
            if (ret == -200) {
                func_002A2498(1, 0, 0);
                return 0;
            }
            return 0;
        }
        gMcCardStep++;
        return 0;
    case 1:
        if (func_002A2498(1, 0, &gMcCardPort[port].result) != 1) {
            return 0;
        }
        if (gMcCardPort[port].result < 0) {
            return 0;
        }
        gMcCardPort[port].fd = gMcCardPort[port].result;
        gMcCardStep++;
        return 0;
    case 2:
        gMcCardPort[port].ret = (func_002A1FB8(gMcCardPort[port].fd)); if (gMcCardPort[port].ret < 0) { return 0; };
        gMcCardStep++;
        return 0;
    case 3:
        if (func_002A2498(1, 0, &gMcCardPort[port].result) == 0) { return 0; }; if (gMcCardPort[port].result < 0) { return 0; };
        gMcCardStep++;
        return 0;
    case 4:
        gMcCardPort[port].ret = r = func_002A1E58(port, 0, file->sysPath, 1);
        if (r < 0) {
            if (r == -200) {
                func_002A2498(1, 0, 0);
                return 0;
            }
            return 0;
        }
        gMcCardStep++;
        return 0;
    case 5:
        if (func_002A2498(1, 0, &gMcCardPort[port].result) != 1) {
            return 0;
        }
        if (gMcCardPort[port].result < 0) {
            return 0;
        }
        gMcCardPort[port].fd = gMcCardPort[port].result;
        gMcCardStep++;
        return 0;
    case 6:
        gMcCardPort[port].ret = (func_002A1FB8(gMcCardPort[port].fd)); if (gMcCardPort[port].ret < 0) { return 0; };
        gMcCardStep++;
        return 0;
    case 7:
        if (func_002A2498(1, 0, &gMcCardPort[port].result) == 0) { return 0; }; if (gMcCardPort[port].result < 0) { return 0; };
        gMcCardStep++;
        return 0;
    case 8:
        r = func_002A1E58(port, 0, file->iconPath[0], 1);
        gMcCardPort[port].ret = r;
        if (r < 0) {
            if (r == -200) {
                func_002A2498(1, 0, 0);
                return 0;
            }
            return 0;
        }
        gMcCardStep++;
        return 0;
    case 9:
        if (func_002A2498(1, 0, &gMcCardPort[port].result) != 1) {
            return 0;
        }
        if (gMcCardPort[port].result < 0) {
            return 0;
        }
        gMcCardPort[port].fd = gMcCardPort[port].result;
        gMcCardStep++;
        return 0;
    case 10:
        gMcCardPort[port].ret = (func_002A1FB8(gMcCardPort[port].fd)); if (gMcCardPort[port].ret < 0) { return 0; };
        gMcCardStep++;
        return 0;
    case 11:
        if (func_002A2498(1, 0, &gMcCardPort[port].result) == 0) { return 0; }; if (gMcCardPort[port].result < 0) { return 0; };
        gMcCardStep++;
        return 1;
    default:
        return 1;
    }
}






void McCardFile_SetNames(McCardFile *file, char *name, s32 num, s32 unused, s32 replay) {
    if (num >= 0) {
        memset(file->dir, 0, 0x80);
        sprintf(file->dir, "%s%s%02d", ((void * __ptr64)("BASLUS-21678")), ((void * __ptr64)(name)), num);
    } else {
        memset(file->dir, 0, 0x80);
        sprintf(file->dir, "%s%s", ((void * __ptr64)("BASLUS-21678")), ((void * __ptr64)(name)));
    }
    memset(file->sysPath, 0, 0x80);
    sprintf(file->sysPath, "/%s/icon.sys", ((void * __ptr64)(file->dir)));
    memset(file->iconPath[0], 0, 0x80);
    if (replay == 0) {
        sprintf(file->iconPath[0], "/%s/dbzsm.ico", ((void * __ptr64)(file->dir)));
    } else {
        sprintf(file->iconPath[0], "/%s/dbzsmr.ico", ((void * __ptr64)(file->dir)));
    }
    memset(file->iconPath[1], 0, 0x80);
    if (replay == 0) {
        sprintf(file->iconPath[1], "/%s/dbzsm.ico", ((void * __ptr64)(file->dir)));
    } else {
        sprintf(file->iconPath[1], "/%s/dbzsmr.ico", ((void * __ptr64)(file->dir)));
    }
    memset(file->iconPath[2], 0, 0x80);
    if (replay == 0) {
        sprintf(file->iconPath[2], "/%s/dbzsm.ico", ((void * __ptr64)(file->dir)));
    } else {
        sprintf(file->iconPath[2], "/%s/dbzsmr.ico", ((void * __ptr64)(file->dir)));
    }
    memset(file->dataPath, 0, 0x80);
    sprintf(file->dataPath, "/%s/%s", ((void * __ptr64)(file->dir)), ((void * __ptr64)(file->dir)));
    memset(file->iconName[0], 0, 0x40);
    if (replay == 0) {
        strcpy(file->iconName[0], "dbzsm.ico");
    } else {
        strcpy(file->iconName[0], "dbzsmr.ico");
    }
    memset(file->iconName[1], 0, 0x40);
    if (replay == 0) {
        strcpy(file->iconName[1], "dbzsm.ico");
    } else {
        strcpy(file->iconName[1], "dbzsmr.ico");
    }
    memset(file->iconName[2], 0, 0x40);
    if (replay == 0) {
        strcpy(file->iconName[2], "dbzsm.ico");
    } else {
        strcpy(file->iconName[2], "dbzsmr.ico");
    }
}


s32 McCard_IsFatalError(s32 code) {
    if (code >= -19 && code <= -11) {
        return 1;
    }
    if (code >= -49 && code <= -40) {
        return 1;
    }
    if (code >= -59 && code <= -50) {
        return 1;
    }
    if (code >= -79 && code <= -70) {
        return 1;
    }
    return 0;
}


s32 McCard_ReadDir(s32 port, s32 maxEntries, void *table) {
    s32 ret;

    if (gMcCardCmd != 0) { gMcCardStep = (gMcCardCmd == (22)) ? gMcCardStep : 0; };
    switch (gMcCardStep) {
    case 0:
        gMcCardPort[port].result = 0;
        gMcCardCmd = 22;
        ret = func_002A27A8(port, 0, "*", 0, maxEntries, table);
        gMcCardPort[port].ret = ret;
        if (ret < 0) {
            if (ret == -200) {
                func_002A2498(1, 0, 0);
                return 0;
            }
            return 0;
        }
        gMcCardStep++;
        return 0;
    case 1:
        if (func_002A2498(1, 0, &gMcCardPort[port].result) == 0) {
            return 0;
        }
        gMcCardStep = 0;
        gMcCardCmd = 0;
        return 1;
    default:
        gMcCardStep = 0;
        gMcCardCmd = 0;
        return 1;
    }
}


s32 McCard_FindSystemSave(s32 port) {
    s32 ret;

    if (gMcCardCmd != 0) { gMcCardStep = (gMcCardCmd == (23)) ? gMcCardStep : 0; };
    switch (gMcCardStep) {
    case 0:
        gMcCardPort[port].result = 0;
        gMcCardCmd = 23;
        ret = func_002A27A8(port, 0, "BASLUS-21678DBZT3", 0, -1, 0);
        gMcCardPort[port].ret = ret;
        if (ret < 0) {
            if (ret == -200) {
                func_002A2498(1, 0, 0);
                return 0;
            }
            return 0;
        }
        gMcCardStep++;
        return 0;
    case 1:
        if (func_002A2498(1, 0, &gMcCardPort[port].result) == 1) {
            gMcCardStep++;
            return 1;
        }
        return 0;
    }

}


s32 McCard_FindSave(s32 port, McCardFile *file) {
    s32 ret;

    if (gMcCardCmd != 0) { gMcCardStep = (gMcCardCmd == (23)) ? gMcCardStep : 0; };
    switch (gMcCardStep) {
    case 0:
        gMcCardPort[port].result = 0;
        gMcCardCmd = 23;
        ret = func_002A27A8(port, 0, file->dir, 0, -1, 0);
        gMcCardPort[port].ret = ret;
        if (ret < 0) {
            if (ret == -200) {
                func_002A2498(1, 0, 0);
                return 0;
            }
            return 0;
        }
        gMcCardStep++;
        return 0;
    case 1:
        if (func_002A2498(1, 0, &gMcCardPort[port].result) == 1) {
            gMcCardStep++;
            return 1;
        }
        return 0;
    }

}







s32 McCard_Checksum(u32 *buf, s32 size, s32 write) {
    u32 sum = 0;
    u8 * __ptr32 __uptr p;
    s32 i;

    if (size <= 0) {
        return 1;
    }
    p = (u8 * __ptr32 __uptr )buf + 8;
    size -= 8;
    if (write == 1) {
        buf[0] = 0;
        buf[1] = 0;
    }
    for (i = 0; i < size; i++) {
        if (i & 1) {
            sum += *p << 8;
        } else {
            sum += *p;
        }
        p++;
        sum -= (sum > 0xFFFF) * 0x10000;
    }
    if (write == 1) {
        buf[0] = sum >> 8;
        buf[1] = sum & 0xFF;
    } else {
        if (buf[0] != sum >> 8 && buf[1] != (sum & 0xFF)) {
            return 1;
        }
    }
    return 0;
}







s32 McCard_CalcNeed(s32 port, McCardFile *file, s32 replay) {
    s32 ret;
    s32 needData;
    s32 needSys;
    s32 needIcon;

    if (replay == 0) {
        needData = 0x10;
        needSys = 1;
        needIcon = 0x28;
    } else {
        needData = 0x6B;
        needSys = 1;
        needIcon = 0x30;
    }
    if (gMcCardCmd != 0) { gMcCardStep = (gMcCardCmd == (26)) ? gMcCardStep : 0; };
    switch (gMcCardStep) {
    case 0:
        gMcCardPort[port].size = 0;
        gMcCardPort[port].result = 0;
        gMcCardCmd = 26;
        ret = func_002A1E58(port, 0, file->dataPath, 1);
        gMcCardPort[port].ret = ret;
        if (ret < 0) {
            if (ret == -200) {
                func_002A2498(1, 0, 0);
                return 0;
            }
            return 0;
        }
        gMcCardStep++;
        return 0;
    case 1:
        if (func_002A2498(1, 0, &gMcCardPort[port].result) != 1) {
            return 0;
        }
        if (gMcCardPort[port].result < 0) {
            return 0;
        }
        gMcCardPort[port].fd = gMcCardPort[port].result;
        gMcCardStep++;
        return 0;
    case 2:
        gMcCardPort[port].ret = (func_002A2078(gMcCardPort[port].fd, 0, 2)); if (gMcCardPort[port].ret < 0) { return 0; };
        gMcCardStep++;
        return 0;
    case 3:
        if (func_002A2498(1, 0, &gMcCardPort[port].result) == 0) { return 0; }; if (gMcCardPort[port].result < 0) { return 0; };
        gMcCardPort[port].size += needData - (gMcCardPort[port].result + 0x3FF) / 0x400;
        gMcCardStep++;
        return 0;
    case 4:
        gMcCardPort[port].ret = (func_002A2078(gMcCardPort[port].fd, 0, 0)); if (gMcCardPort[port].ret < 0) { return 0; };
        gMcCardStep++;
        return 0;
    case 5:
        if (func_002A2498(1, 0, &gMcCardPort[port].result) == 0) { return 0; }; if (gMcCardPort[port].result < 0) { return 0; };
        gMcCardStep++;
        return 0;
    case 6:
        gMcCardPort[port].ret = (func_002A1FB8(gMcCardPort[port].fd)); if (gMcCardPort[port].ret < 0) { return 0; };
        gMcCardStep++;
        return 0;
    case 7:
        if (func_002A2498(1, 0, &gMcCardPort[port].result) == 0) { return 0; }; if (gMcCardPort[port].result < 0) { return 0; };
        gMcCardStep++;
        return 0;
    case 8:
        ret = func_002A1E58(port, 0, file->sysPath, 1);
        gMcCardPort[port].ret = ret;
        if (ret < 0) {
            if (ret == -200) {
                func_002A2498(1, 0, 0);
                return 0;
            }
            return 0;
        }
        gMcCardStep++;
        return 0;
    case 9:
        if (func_002A2498(1, 0, &gMcCardPort[port].result) != 1) {
            return 0;
        }
        if (gMcCardPort[port].result < 0) {
            return 0;
        }
        gMcCardPort[port].fd = gMcCardPort[port].result;
        gMcCardStep++;
        return 0;
    case 10:
        gMcCardPort[port].ret = (func_002A2078(gMcCardPort[port].fd, 0, 2)); if (gMcCardPort[port].ret < 0) { return 0; };
        gMcCardStep++;
        return 0;
    case 11:
        if (func_002A2498(1, 0, &gMcCardPort[port].result) == 0) { return 0; }; if (gMcCardPort[port].result < 0) { return 0; };
        gMcCardPort[port].size += needSys - (gMcCardPort[port].result + 0x3FF) / 0x400;
        gMcCardStep++;
        return 0;
    case 12:
        gMcCardPort[port].ret = (func_002A2078(gMcCardPort[port].fd, 0, 0)); if (gMcCardPort[port].ret < 0) { return 0; };
        gMcCardStep++;
        return 0;
    case 13:
        if (func_002A2498(1, 0, &gMcCardPort[port].result) == 0) { return 0; }; if (gMcCardPort[port].result < 0) { return 0; };
        gMcCardStep++;
        return 0;
    case 14:
        gMcCardPort[port].ret = (func_002A1FB8(gMcCardPort[port].fd)); if (gMcCardPort[port].ret < 0) { return 0; };
        gMcCardStep++;
        return 0;
    case 15:
        if (func_002A2498(1, 0, &gMcCardPort[port].result) == 0) { return 0; }; if (gMcCardPort[port].result < 0) { return 0; };
        gMcCardStep++;
        return 0;
    case 16:
        ret = func_002A1E58(port, 0, file->iconPath[0], 1);
        gMcCardPort[port].ret = ret;
        if (ret < 0) {
            if (ret == -200) {
                func_002A2498(1, 0, 0);
                return 0;
            }
            return 0;
        }
        gMcCardStep++;
        return 0;
    case 17:
        if (func_002A2498(1, 0, &gMcCardPort[port].result) != 1) {
            return 0;
        }
        if (gMcCardPort[port].result < 0) {
            return 0;
        }
        gMcCardPort[port].fd = gMcCardPort[port].result;
        gMcCardStep++;
        return 0;
    case 18:
        gMcCardPort[port].ret = (func_002A2078(gMcCardPort[port].fd, 0, 2)); if (gMcCardPort[port].ret < 0) { return 0; };
        gMcCardStep++;
        return 0;
    case 19:
        if (func_002A2498(1, 0, &gMcCardPort[port].result) == 0) { return 0; }; if (gMcCardPort[port].result < 0) { return 0; };
        gMcCardPort[port].size += needIcon - (gMcCardPort[port].result + 0x3FF) / 0x400;
        gMcCardStep++;
        return 0;
    case 20:
        gMcCardPort[port].ret = (func_002A2078(gMcCardPort[port].fd, 0, 0)); if (gMcCardPort[port].ret < 0) { return 0; };
        gMcCardStep++;
        return 0;
    case 21:
        if (func_002A2498(1, 0, &gMcCardPort[port].result) == 0) { return 0; }; if (gMcCardPort[port].result < 0) { return 0; };
        gMcCardStep++;
        return 0;
    case 22:
        gMcCardPort[port].ret = (func_002A1FB8(gMcCardPort[port].fd)); if (gMcCardPort[port].ret < 0) { return 0; };
        gMcCardStep++;
        return 0;
    case 23:
        if (func_002A2498(1, 0, &gMcCardPort[port].result) == 0) { return 0; }; if (gMcCardPort[port].result < 0) { return 0; };
        gMcCardStep++;
        return 1;
    default:
        return 1;
    }
}

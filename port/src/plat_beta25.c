#define __PORT_BETA25_SRC__
#include "plat_beta25.h"
#include "beta25_data.inc"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

extern const char *Port_FileRoot(void);

static int sIsBeta25 = -1;
static int sHasBeta25DLC = -1;

int Port_HasBeta25DLC(void) {
    if (sHasBeta25DLC >= 0) {
        return sHasBeta25DLC;
    }
    char path[512];
    FILE *fp;

    snprintf(path, sizeof(path), "%s/dlc/00000.bin", Port_FileRoot());
    fp = fopen(path, "rb");
    if (fp != NULL) {
        fclose(fp);
        sHasBeta25DLC = 1;
        return 1;
    }
    sHasBeta25DLC = 0;
    return 0;
}

int Port_IsBeta25(void) {
    if (sIsBeta25 >= 0) {
        return sIsBeta25;
    }
    char path[512];
    FILE *fp;

    /* Check for explicit marker */
    snprintf(path, sizeof(path), "%s/.is_beta25", Port_FileRoot());
    fp = fopen(path, "rb");
    if (fp != NULL) {
        fclose(fp);
        sIsBeta25 = 1;
        fprintf(stderr, "bt3: beta25: detected standalone Beta 2.5 installation (via .is_beta25)\n");
        return 1;
    }

    /* Check import-receipt.json for Beta 2.5 SHA-256 (342f756b) */
    snprintf(path, sizeof(path), "%s/import-receipt.json", Port_FileRoot());
    fp = fopen(path, "rb");
    if (fp != NULL) {
        char buf[1024];
        size_t n = fread(buf, 1, sizeof(buf) - 1, fp);
        fclose(fp);
        buf[n] = '\0';
        if (strstr(buf, "342f756b") != NULL) {
            sIsBeta25 = 1;
            fprintf(stderr, "bt3: beta25: detected standalone Beta 2.5 installation (via import-receipt.json)\n");
            return 1;
        }
    }

    /* Standalone disk checks */
    snprintf(path, sizeof(path), "%s/disc/BIN/MOD.BIN", Port_FileRoot());
    fp = fopen(path, "rb");
    if (fp != NULL) {
        fclose(fp);
        sIsBeta25 = 1;
        fprintf(stderr, "bt3: beta25: detected Beta 2.5 installation (via disc/BIN/MOD.BIN)\n");
        return 1;
    }

    snprintf(path, sizeof(path), "%s/DATA/DLC.AFS", Port_FileRoot());
    fp = fopen(path, "rb");
    if (fp != NULL) {
        fclose(fp);
        sIsBeta25 = 1;
        fprintf(stderr, "bt3: beta25: detected Beta 2.5 installation (via DATA/DLC.AFS)\n");
        return 1;
    }

    sIsBeta25 = 0;
    return 0;
}

/* Size of DLC entry `entry` (gamedata/dlc/NNNNN.bin), -1 when missing. */
long Port_Beta25EntrySize(int entry) {
    char path[512];
    FILE *fp;
    long n;

    snprintf(path, sizeof(path), "%s/dlc/%05d.bin", Port_FileRoot(), entry);
    fp = fopen(path, "rb");
    if (fp == NULL) {
        return -1;
    }
    fseek(fp, 0, SEEK_END);
    n = ftell(fp);
    fclose(fp);
    return n;
}

static long b25_entry_size(int entry) {
    return Port_Beta25EntrySize(entry);
}

int Port_Beta25FileIdDirect(int chara, int costume, int damaged, int kind) {
    if (chara < B25_FIRST_CID || chara > B25_LAST_CID) {
        return -1;
    }
    int base = (chara - B25_FIRST_CID) * B25_STRIDE;
    int entry;

    if (kind == 0) {
        /* Model: 0..3 normal, 4..7 damaged */
        int cost = (costume >= 0 && costume < 4) ? costume : 0;
        entry = base + cost + (damaged ? 4 : 0);
        if (b25_entry_size(entry) <= 16) {
            entry = base + cost; /* no damaged model of this costume */
        }
        if (b25_entry_size(entry) <= 16) {
            entry = base + (damaged && b25_entry_size(base + 4) > 16 ? 4 : 0); /* a costume it does not have */
        }
    } else if (kind == 1 || kind == 2 || kind == 3) {
        /* kind 1: animation, +8 + costume; kind 2 and 3: combat file (the stock +9), +12 + costume. An empty slot
           (a 16-byte file) falls back to costume 0's. */
        int first = kind == 1 ? 8 : 12;
        int cost = (costume >= 0 && costume < 4) ? costume : 0;
        entry = base + first + cost;
        if (cost != 0 && b25_entry_size(entry) <= 16) {
            entry = base + first;
        }
    } else if (kind == 4 || kind == 5) {
        /* Per-member block of side 0 / 1 (the stock BTL_FILE_CHARA_DATA + chara * 2 + side). */
        entry = base + 20 + (kind - 4);
    } else if (kind == 6) {
        /* Voice bank. */
        entry = base + 23;
    } else {
        return -1;
    }

    /* Transport ID: Volume 4 (DLC.AFS) in standalone Beta 2.5, Volume 5 (dlc/) in unified Beta 8 + 2.5 */
    {
        unsigned vol = Port_IsBeta25() ? 4u : 5u;
        return (int)(0x40000000u | (vol << 24) | ((unsigned)entry & 0xFFFFFFu));
    }
}

int Port_Beta25FileId(int chara, int costume, int damaged, int kind) {
    if (!Port_IsBeta25() || chara < B25_FIRST_CID || chara > B25_LAST_CID) {
        return -1;
    }
    return Port_Beta25FileIdDirect(chara, costume, damaged, kind);
}

/* 1 when DLC fighter `chara` has a model of color `costume` (0..3); fighters of the disc always do. */
int Port_Beta25HasCostume(int chara, int costume) {
    if (chara < B25_FIRST_CID || chara > B25_LAST_CID) {
        return 1;
    }
    if (costume < 0 || costume > 3) {
        return 0;
    }
    return b25_entry_size((chara - B25_FIRST_CID) * B25_STRIDE + costume) > 16;
}

/* Form tiers of the 2.5, noted from its select grid (ChrGrid_Build): cell + 1 and place in the cell's reel. */
static short sB25Family[300];
static signed char sB25Tier[300];

void Port_Beta25NoteCell(int cell, const int *forms, int count) {
    int j;

    if (!Port_IsBeta25() || forms == NULL || count < 2) {
        return;
    }
    for (j = 0; j < count && j < 8; j++) {
        if (forms[j] >= 0 && forms[j] < 300 && sB25Family[forms[j]] == 0) {
            sB25Family[forms[j]] = (short)(1000 + cell); /* (apart from the Beta 8 families of ct_tier) */
            sB25Tier[forms[j]] = (signed char)j;
        }
    }
}

int Port_Beta25Tier(int chara, int *family, int *tier) {
    if (chara < 0 || chara >= 300 || sB25Family[chara] == 0) {
        return 0;
    }
    *family = sB25Family[chara];
    *tier = sB25Tier[chara];
    return 1;
}

int Port_Beta25HasCharacter(int chara) {
    if (!Port_IsBeta25()) {
        return 0;
    }
    if (chara >= 0 && chara <= 160) {
        return 1;
    }
    if (chara >= B25_FIRST_CID && chara <= B25_LAST_CID) {
        return 1;
    }
    return 0;
}

int Port_Beta25CostumeCountDirect(int chara, int *costume) {
    if (chara < B25_FIRST_CID || chara > B25_LAST_CID) {
        return -1;
    }
    int n = 1, k;
    for (k = 0; k < 4; k++) {
        if (b25_entry_size((chara - B25_FIRST_CID) * B25_STRIDE + k) > 16) {
            n = k + 1;
        }
    }
    if (costume != NULL && (*costume < 0 || *costume >= n)) {
        *costume = 0;
    }
    return n;
}

int Port_Beta25CostumeCount(int chara, int *costume) {
    if (!Port_IsBeta25() || chara < B25_FIRST_CID || chara > B25_LAST_CID) {
        return -1;
    }
    return Port_Beta25CostumeCountDirect(chara, costume);
}

const char *Port_Beta25NameDirect(int chara) {
    const Beta25ChrInfo *info = b25_find(chara);
    return info != NULL ? info->name : "";
}

const char *Port_Beta25FormDirect(int chara) {
    const Beta25ChrInfo *info = b25_find(chara);
    return info != NULL ? info->form : "";
}

const char *Port_Beta25CharaName(int chara) {
    return Port_Beta25NameDirect(chara);
}

const char *Port_Beta25CharaForm(int chara) {
    return Port_Beta25FormDirect(chara);
}

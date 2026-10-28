#define __PORT_BETA25_SRC__
#include "plat_beta25.h"
#include "beta25_data.inc"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

extern const char *Port_FileRoot(void);

static int sIsBeta25 = -1;

int Port_IsBeta25(void) {
    if (sIsBeta25 >= 0) {
        return sIsBeta25;
    }
    char path[512];
    FILE *fp;

    /* Check for DLC directory, MOD.BIN or DLC.AFS */
    snprintf(path, sizeof(path), "%s/dlc/00000.bin", Port_FileRoot());
    fp = fopen(path, "rb");
    if (fp != NULL) {
        fclose(fp);
        sIsBeta25 = 1;
        fprintf(stderr, "bt3: beta25: detected Beta 2.5 installation (via dlc/00000.bin)\n");
        return 1;
    }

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

int Port_Beta25FileId(int chara, int costume, int damaged, int kind) {
    if (!Port_IsBeta25() || chara < B25_FIRST_CID || chara > B25_LAST_CID) {
        return -1;
    }
    int base = (chara - B25_FIRST_CID) * B25_STRIDE;
    int entry;

    if (kind == 0) {
        /* Model: 0..3 normal, 4..7 damaged */
        int cost = (costume >= 0 && costume < 4) ? costume : 0;
        entry = base + cost + (damaged ? 4 : 0);
    } else if (kind == 1 || kind == 2) {
        /* Animation: +8 */
        entry = base + 8;
    } else if (kind == 3) {
        /* Combat / BtlParam: +12 */
        entry = base + 12;
    } else {
        return -1;
    }

    /* Transport ID: Volume 4 (DLC.AFS) */
    return (int)(0x40000000u | (4u << 24) | ((unsigned)entry & 0xFFFFFFu));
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

int Port_Beta25CostumeCount(int chara, int *costume) {
    if (!Port_IsBeta25() || chara < B25_FIRST_CID || chara > B25_LAST_CID) {
        return -1;
    }
    if (costume != NULL) {
        *costume = 4;
    }
    return 4;
}

const char *Port_Beta25CharaName(int chara) {
    const Beta25ChrInfo *info = b25_find(chara);
    return info != NULL ? info->name : "";
}

const char *Port_Beta25CharaForm(int chara) {
    const Beta25ChrInfo *info = b25_find(chara);
    return info != NULL ? info->form : "";
}

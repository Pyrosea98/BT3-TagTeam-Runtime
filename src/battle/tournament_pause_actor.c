#include "common.h"
#include "battle/btl_char_mgr.h"
extern s32 BtlChar_GetCount(void);
extern BtlMgrChr *BtlChar_Get(s32);
s32 Port_PauseFighterObjId(s32 pad) {
    extern int Port_FusionConsumedActor(int);
    extern int Port_FusionControlPads(int, int *, int *);
    extern int Port_TargetHuman(int);
    s32 i;

    for (i = 0; i < BtlChar_GetCount(); i++) {
        BtlMgrChr *chr = BtlChar_Get(i);
        int move, attack;

        if (Port_FusionConsumedActor(i)) {
            continue;
        }
        if (Port_FusionControlPads(i, &move, &attack)) {
            if (pad == move || pad == attack) {
                return chr->objId;
            }
        } else if (chr->pad == pad && Port_TargetHuman(i)) {
            return chr->objId;
        }
    }
    return -1;
}


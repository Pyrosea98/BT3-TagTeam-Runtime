#include "ultimate_text.inc"

extern s32 BattleSide_GetMemberCount(s32 side);
extern s32 BattleSide_GetMemberChara(s32 side, s32 member);
extern s32 BattleSide_GetMemberCostume(s32 side, s32 member);

static void ultimate_result_opponents(UltimateResultView *v) {
    s32 i;
    if (v->outcome == 2)
        return;
    for (i = 0; i < BattleSide_GetMemberCount(1) && i < 5; ++i) {
        s32 chara = BattleSide_GetMemberChara(1, i);
        if (chara >= 0 && chara != 255) {
            v->foes[v->foeCount] = chara;
            v->costumes[v->foeCount++] = BattleSide_GetMemberCostume(1, i);
        }
    }
}

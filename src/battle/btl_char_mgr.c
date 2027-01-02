#include "common.h"
#include "battle/time_stop.h"
#ifdef PORT
extern int Port_StoryHeld(int);
#endif
#include "battle/battle.h"
#include "battle/battle_setup.h"
#include "battle/btl_char_mgr.h"
#include "battle/btl_scene.h"
#include "battle/btl_seq.h"
#include "sys/common.h"
#include "sys/heap.h"
#include "sys/save.h"

/*
 * Fighter manager, 0x1C0058..0x1C2FF0: the roster (gBtlChars), the per-fighter reset and the whole-roster
 * phases of a battle frame. Layouts: include/battle/btl_char_mgr.h.
 *
 * Lifecycle
 *   BtlChar_AllocAll(n)   Battle_Init, n = 2: the manager, n fighters of 0x1600 bytes and two side arrays, all
 *                         zeroed; caches six table pointers of common file 2; BtlChar_ResetAll(); BtlCharSnd_Init().
 *   BtlChar_ResetAll()    Battle_Restart, and BtlChars_CheckStart when the fight starts: releases what the
 *                         fighters hold, zeroes the manager's counters and every fighter, then per fighter
 *                         side / pad / index, BtlChar_BindObject, BtlChar_Reset.
 *   BtlChar_FreeAll()     Battle_Term.
 *
 * One frame (the callers are Battle_Loop and Battle_Update, src/battle/battle.c). "per fighter" means a loop
 * over the roster in index order, and every per-fighter body does nothing while the fighter is frozen
 * (chr->freeze > 0, BtlChar_IsFrozen).
 *
 *   1. BtlChars_CheckStart      before Pad_Update, paused or not. The first frame the sequence is in Ready or
 *                               Fight: BtlChar_ResetAll() (except in mode 1) and set BTL_CHARS_STARTED.
 *   2. BtlChars_SampleInput     skipped under PAUSE / LOADING. per fighter: stage 2, BtlInput_Sample.
 *   3. BtlChars_UpdateInput     skipped under PAUSE; under LOADING only BtlChars_ClearObjFlag2.
 *        frame counter          if started and BtlChars_IsTimeStopped() == 0: frame++, unk1C counts down
 *        BtlChars_CheckRoundReset
 *        BtlChars_UpdateFreeze  decides who is frozen this frame
 *        BtlCharSnd_ClearRequests          empties the manager's sound request list at +0xA0
 *        per fighter            BtlChar_BeginFrame: stage 3, previous-frame copies, per-frame clears,
 *                               BtlInput_Update, re-reads of member bonus / ability
 *        BtlChars_Snapshot(0)       snapshot 0 of every fighter's position
 *        BtlChars_UpdateSightFlag          two-fighter test that sets held flag 0xBA on both
 *        per fighter            BtlChar_UpdateSeqFlags: held flags 1..4 from the sequence state, 0x135
 *   4. BtlChars_UpdateMain      skipped under PAUSE / LOADING.
 *        per fighter            BtlChar_UpdateMotion: BtlMove_UpdateAction (the action state machine: BtlAct_Update
 *                               sets stages 4 and 5 itself), seven placement requests (BtlChar_PlaceRestart..), then
 *                               pose -> object, animation (BtlObjAnim_SamplePose, BtlObjAnim_UpdateEvents), matrices
 *                               (BtlObjPose_CalcMatrices), object -> pose
 *        per fighter            BtlChar_UpdateStage6: stage 6, BtlOpp_MirrorFlags, BtlPartner_Update
 *        BtlChars_UpdateHold          fighter against fighter push-out
 *        BtlChars_Snapshot(1)
 *        per fighter            BtlChar_UpdateStage7: stage 7, BtlMove_PushOut, BtlMove_ApplyOrbit, matrices
 *        BtlChars_Snapshot(2)
 *        per fighter            BtlChar_UpdateStage8: stage 8, BtlMove_ClampToStage (stage queries), matrices,
 *                               StgCol_UpdateFighter / StgGround_UpdateFighter on the object
 *        BtlChars_Snapshot(3)
 *        per fighter            BtlChar_UpdateStage9: stage 9, BtlColl_UpdateGround, matrices
 *        BtlChars_Snapshot(4)
 *        per fighter            BtlChar_UpdateCamera: ChrCam_StartCut, ChrCam_UpdateDemo, ChrCam_UpdateInput,
 *                               then the object's final placement, BtlChar_UpdateHead, matrices, BtlFx_UpdateAll
 *        BtlReplay_UpdateViewer, BtlFx_UpdateRoster, BtlMembers_UpdateQueuedDamage (gauges), BtlChars_UpdateCollision (hits)
 *        per fighter            BtlChar_UpdateStage10: stage 10, BtlPartner_UpdateEvents, BtlFx_UpdateAfterHits
 *        BtlClash_Update
 *      (Battle_Update then runs the effect scene: BtlScene_Update, EftDet_Update, BtlScene_PostUpdate)
 *   5. BtlChars_PostScene       skipped under PAUSE / LOADING. per fighter: BtlChar_PostScene (ChrCam_Update,
 *                               low-health state, the vector pushed onto the opponent).
 *      (Battle_Update: BtlScene_CheckStageChange, loader polls, stage, both cameras, BtlCam_UpdateOverride)
 *   6. BtlChars_EndFrame        skipped under LOADING. BtlChange_Update() runs even when paused; the rest is
 *                               skipped under PAUSE:
 *        per fighter            BtlChar_UpdateLate
 *        BtlChars_UpdateObjFlag2
 *        BtlCharSnd_PlayRequests          plays the sound request list at +0xA0
 *        per fighter            BtlChar_EndFrame: stage 11, BtlChar_RaiseEvents, BtlChar_UpdateVibration,
 *                               stage 12
 *        BtlChars_Snapshot(5)
 *
 * What the callees named func_XXXXXXXX do is from a first read of their code, not from matching C:
 *   BtlChar_SetStage(chr, n) sets the stage byte chr+0x1084 = n and moves the flag bits queued "for stage n"
 *                        from the pending arrays into the live ones (BtlChar_PromoteFlags)
 *   BtlChar_IsFlagRaised(chr, f) flag f went 0 -> 1 this frame;   BtlChar_IsFlagDropped(chr, f) went 1 -> 0
 *   BtlChar_SetFrameBits(chr, m) chr->frameBits |= m
 *   BtlAct_GetCurrent(chr)   chr->action;  BtlAct_GetCurrentClass(chr) a class number of the action
 *   BtlMember_Get(chr, n) &chr->members[n]; BtlMember_GetActive(chr) the current member; BtlMember_GetActiveGauge(chr) its gauge
 *   BtlMember_GetActiveIndex(chr)   chr->curMember; BtlMember_SetActiveIndex(chr, n) sets it; BtlMember_CountAlive(chr) members with health
 *   BtlMember_GetHealthRatio(chr)   health / healthMax of the current member; BtlMember_GetTeamHealthRatio(chr) the same over the team
 *   BtlMember_HasAbility(chr, n) the current member has ability bit n
 *   BtlMember_LoadParams(chr, member, init, variant, health)  loads a member's parameters
 *   BtlMember_AddHealth(chr, n) adds n health, clamped to the maximum
 *   BtlOpp_GetPlayer(chr)   the opponent's roster index (1 for side 0, else 0)
 *   BtlChars_IsTimeStopped()      gBtlChars + 0x274: non-zero while time is stopped
 *   BtlChar_PoseToObj(chr, f) writes the pose (position, rotation matrix) into the BtlObj
 *   BtlChar_ObjToPose(chr)   reads position / rotation back from the BtlObj into the pose
 *   BtlObjAnim_SamplePose, BtlObjAnim_UpdateEvents, BtlObjPose_CalcMatrices, BtlObjBody_Warp, BtlObjHit_BuildVolumes, BtlObj_SetColorPreset, BtlObj_BindCommonTables,
 *   BtlObj_SaveNodePositions, BtlObj_SetMoveVec, BtlObj_InitChains, BtlObj_UpdateChains   BtlObj (model / skeleton) updates
 *   BtlChars_Snapshot(n)     per fighter BtlChar_Snapshot(chr, &pose, &pose + 0x10, n): position snapshot n
 *   BtlParam_GetUnkAD(chr)   byte 0xAD of the object's parameter block (BtlObj + 0x91C)
 *   BtlAtk_GetId(chr)   id of the technique in use
 *   Vec4_SetZero(v)     zeroes a Vec4
 * BtlChar_GetObj / BtlChar_GetPos / BtlChar_IsFrozen / BtlUtil_Clamp / BtlUtil_Max and the ChrCam_ / BtlReplay_
 * names come from config/symbols (btl_replay.txt, btl_char_cam.txt); they are declared here with this
 * module's own view of the fighter.
 */

extern void *memset(void *dst, s32 c, u32 n);

extern s32 BtlChar_GetCount(void);
extern BtlMgrChr *BtlChar_Get(s32 idx);
extern void BtlChar_SetFlag(BtlMgrChr *chr, s32 flag);
extern s32 BtlChar_TestFlag(BtlMgrChr *chr, s32 flag);
extern void BtlChar_SetHeldFlag(BtlMgrChr *chr, s32 flag);
extern void BtlChar_ClearFlag(BtlMgrChr *chr, s32 flag);
extern void BtlInput_Init(BtlMgrChr *chr);
extern void BtlInput_Sample(BtlMgrChr *chr);
extern void BtlInput_Update(BtlMgrChr *chr);
extern void BtlInput_Stub(BtlMgrChr *chr);
extern s32 BtlInput_IsPressed(BtlMgrChr *chr, u32 mask);
extern s32 BtlCtrl_CanAct(s32 side);

extern void Vec4_SetZero(void *vec);
extern void BtlBodyHit_Update(void);
extern void StgGround_UpdateFighter(BtlMgrObj *obj);
extern void StgCol_UpdateFighter(BtlMgrObj *obj, s32 arg1, s32 arg2);
extern void BtlStat_ClearFrameMods(BtlMgrChr *chr);
extern void BtlStat_Reset(BtlMgrChr *chr);
extern void BtlStat_SetFrameMod(BtlMgrChr *chr, s32 idx, s32 val, s32 add);
extern void BtlAnim_Play(BtlMgrChr *chr, s32 arg1, f32 arg2);
extern void BtlAnim_FlushRequest(BtlMgrChr *chr);
extern void BtlAnim_SetObjRate(BtlMgrChr *chr, f32 rate);
extern void BtlAnim_SetRate(BtlMgrChr *chr, f32 rate);
extern s32 BtlAnim_GetId(BtlMgrChr *chr);
extern s32 BtlAnim_GetFlags(s32 idx);
extern void ChrCam_UpdateInput(BtlMgrChr *chr);
extern void ChrCam_Update(BtlMgrChr *chr);
extern void ChrCam_UpdateDemo(BtlMgrChr *chr);
extern void ChrCam_StartCut(BtlMgrChr *chr);
extern void BtlColl_Update(void);
extern void BtlColl_UpdateFrozen(BtlMgrChr *chr);
extern void BtlColl_UpdateGround(BtlMgrChr *chr);
extern void BtlColl_ClearActionBits(BtlMgrChr *chr);
extern void BtlMember_LoadParams(BtlMgrChr *chr, s32 member, s32 init, f32 health, s32 variant);
extern BtlMgrMember *BtlMember_Get(BtlMgrChr *chr, s32 idx);
extern BtlMgrMember *BtlMember_GetActive(BtlMgrChr *chr);
extern BtlMgrGauge *BtlMember_GetActiveGauge(BtlMgrChr *chr);
extern void BtlMember_SetActiveIndex(BtlMgrChr *chr, s32 member);
extern s32 BtlMember_CountAlive(BtlMgrChr *chr);
extern s32 BtlMember_GetActiveIndex(BtlMgrChr *chr);
extern s32 BtlMember_GetSwitchTarget(BtlMgrChr *chr);
extern void BtlMember_AddHealth(BtlMgrChr *chr, s32 amount);
extern f32 BtlMember_GetHealthRatio(BtlMgrChr *chr);
extern f32 BtlMember_GetTeamHealthRatio(BtlMgrChr *chr);
extern s32 BtlMember_HasAbility(BtlMgrChr *chr, s32 ability);
extern void BtlMembers_UpdateQueuedDamage(void);
extern void BtlFx_UpdateObjEvents(BtlMgrChr *chr);
extern void BtlFx_UpdateAll(BtlMgrChr *chr);
extern void BtlFx_UpdateAfterHits(BtlMgrChr *chr);
extern void BtlFx_UpdatePostScene(BtlMgrChr *chr);
extern void BtlFx_UpdateLate(BtlMgrChr *chr);
extern void BtlFx_UpdateRoster(void);
extern void BtlPartner_Release(BtlMgrChr *chr);
extern void BtlPartner_Update(BtlMgrChr *chr);
extern void BtlPartner_UpdateEvents(BtlMgrChr *chr);
extern void BtlChange_Reset(void);
extern void BtlChange_Update(void);
#ifdef PORT
extern void Port_ExtraFusionConsume(int side, int member); /* port/src/plat_fighters.c: the live extra of a fusion partner */
#endif
extern s32 BtlChars_IsTimeStopped(void);
extern void BtlChar_ResetLook(BtlMgrChr *chr);
extern void BtlChar_UpdateLookOffset(BtlMgrChr *chr);
extern void BtlChar_SetLookEnabled(BtlMgrChr *chr, s32 arg1);
extern void BtlChar_UpdateHead(BtlMgrChr *chr);
extern void BtlChar_ObjToPose(BtlMgrChr *chr);
extern void BtlChar_PoseToObj(BtlMgrChr *chr, s32 arg1);
extern void BtlChar_UpdateLean(BtlMgrChr *chr);
extern void BtlChar_PlaceAtStart(BtlMgrChr *chr);
extern void BtlChar_PlaceRestart(BtlMgrChr *chr);
extern void BtlChar_PlaceCenter(BtlMgrChr *chr);
extern void BtlChar_PlaceRelative(BtlMgrChr *chr);
extern void BtlChar_PlaceOnPath(BtlMgrChr *chr);
extern void BtlChar_PlaceCenterHigh(BtlMgrChr *chr);
extern void BtlChar_PlaceSaved(BtlMgrChr *chr);
extern void BtlChar_PlaceWarp(BtlMgrChr *chr);
extern void BtlChars_UpdateHold(void);
extern void BtlChar_ClearSnapshots(BtlMgrChr *chr);
extern void BtlChars_Snapshot(s32 pass);
extern void BtlChar_GetSnapDelta(BtlMgrChr *chr, void *vec, s32 arg2, s32 arg3);
extern void BtlChar_GetMoveSince(BtlMgrChr *chr, void *vec, s32 arg2);
extern void BtlReplay_Rewind(BtlMgrChr *chr);
extern void BtlReplay_ResetViewer(void);
extern void BtlReplay_UpdateViewer(void);
extern void BtlClash_Update(void);
extern void BtlCharSnd_Init(void);
extern void BtlCharSnd_ClearRequests(void);
extern void BtlCharSnd_PlayRequests(void);
extern void BtlCharSnd_PlayTechSounds(BtlMgrChr *chr);
extern void BtlChar_SetStage(BtlMgrChr *chr, s32 stage);
extern void BtlChar_ClearFlagRange(BtlMgrChr *chr, s32 first, s32 last);
extern s32 BtlChar_IsFlagRaised(BtlMgrChr *chr, s32 flag);
extern s32 BtlChar_IsFlagDropped(BtlMgrChr *chr, s32 flag);
extern void BtlChar_UpdateLockOn(BtlMgrChr *chr);
extern void BtlChars_UpdateSightFlag(void);
extern void BtlChar_SetFrameBits(BtlMgrChr *chr, u64 bits);
extern s32 BtlOpp_GetPlayer(BtlMgrChr *chr);
extern void BtlOpp_MirrorFlags(BtlMgrChr *chr);
extern s32 BtlUtil_Clamp(s32 val, s32 lo, s32 hi);
extern s32 BtlUtil_Max(s32 a, s32 b);
extern BtlMgrObj *BtlChar_GetObj(BtlMgrChr *chr);
extern BtlMgrPose *BtlChar_GetPos(BtlMgrChr *chr);
extern s32 BtlChar_IsFrozen(BtlMgrChr *chr);
extern s32 BtlChar_TestMemberUnk70(BtlMgrChr *chr);
extern void BtlChar_UpdateVibration(BtlMgrChr *chr);
extern void BtlChar_StopVoiceOnFlag(BtlMgrChr *chr);
extern void BtlChar_TickVoiceTimers(BtlMgrChr *chr);
extern void BtlMove_UpdateAnimVoice(BtlMgrChr *chr);
extern void BtlMove_UpdateAction(BtlMgrChr *chr);
extern void BtlMove_ClampToStage(BtlMgrChr *chr);
extern void BtlMove_ApplyOrbit(BtlMgrChr *chr);
extern void BtlMove_PushOut(BtlMgrChr *chr);
extern void BtlAct_ClearQueue(BtlMgrChr *chr);
extern s32 BtlAct_GetCurrent(BtlMgrChr *chr);
extern s32 BtlAct_GetCurrentClass(BtlMgrChr *chr);
extern s32 BtlCharApi_EnteredTechnique(s32 objId);
extern s32 BtlCharApi_IsSkillStart(s32 objId);
extern s32 BtlCharApi_IsChanging(s32 objId);
extern s32 BtlAtk_GetId(BtlMgrChr *chr);
extern s32 BtlParam_GetUnk0(BtlMgrChr *chr);
extern s32 BtlParam_GetUnkAD(BtlMgrChr *chr);
extern s32 BtlParam_GetAuraKind(BtlMgrChr *chr);
extern s32 BtlParam_GetUnk70(BtlMgrChr *chr);
extern s32 BtlParam_GetUnk72(BtlMgrChr *chr);
extern void BtlObjAnim_SamplePose(BtlMgrObj *obj);
extern void BtlObjAnim_UpdateEvents(BtlMgrObj *obj);
extern void BtlObjBody_Warp(BtlMgrObj *obj, void *vec);
extern void BtlObjHit_BuildVolumes(BtlMgrObj *obj);
extern void BtlObjPose_CalcMatrices(BtlMgrObj *obj);
extern void BtlObj_SetColorPreset(BtlMgrObj *obj, s32 arg1, s32 arg2);
extern void BtlObj_BindCommonTables(BtlMgrObj *obj);
extern void BtlObj_SaveNodePositions(BtlMgrObj *obj, s32 arg1);
extern void BtlObj_SetMoveVec(BtlMgrObj *obj, void *vec);
extern void BtlObj_InitChains(BtlMgrObj *obj);
extern void BtlObj_UpdateChains(BtlMgrObj *obj);

/* The word of the object's +0x1660 block that mirrors BtlChar_TestMemberUnk70(). */
#define OBJ_WORD_18028(obj) (*(s32 *)((obj)->unk1660 + 0x18028))

/* A table inside a data file: the header word gives its byte offset. */
#define FILE_TABLE(file, word) ((u32 *)(file) + ((u32 *)(file))[word] / 4)

/* Binds the fighter to its side's object and clears the state that belongs to the old object. */
void BtlChar_BindObject(BtlMgrChr *chr) {
    BtlMgrObj *obj;
    s32 i;

    chr->objId = BattleSide_GetObjId(chr->side);
#ifdef PORT
    {
        extern int gPortExtraObj[]; /* port/src/plat_stub.c */
        if (chr->side >= 2) { /* (an extra fighter has an object of its own) */
            chr->objId = gPortExtraObj[chr->side - 2];
        }
    }
#endif
    obj = BtlChar_GetObj(chr);
    chr->unk980 = -1;
    for (i = 0; i < 3; i++) {
        if (obj->file[i] != NULL) {
            chr->objTbl[i] = FILE_TABLE(obj->file[i], 3);
        }
    }
    BtlChar_ClearFlag(chr, 0xBE);
    BtlChar_ClearFlagRange(chr, 0x98, 0x99);
    BtlObj_InitChains(obj);
    memset(chr->unkE00, 0, 0x40);
    BtlStat_Reset(chr);
    OBJ_WORD_18028(obj) = 0;
}

/* Copies one member's seven bonus levels from the battle setup. */
void BtlChar_CopyMemberBonus(BtlMgrChr *chr, s32 idx) {
    BtlMgrMember *dst = &chr->members[idx];
    BattleMember *src = BattleSide_GetMember(chr->side, idx);

    dst->bonus[0] = src->bonus[1];
    dst->bonus[1] = src->bonus[2];
    dst->bonus[2] = src->bonus[3];
    dst->bonus[3] = src->bonus[4];
    dst->bonus[4] = src->bonus[5];
    dst->bonus[5] = src->bonus[6];
    dst->bonus[6] = src->bonus[7];
}

/* Copies every member's bonus levels. */
void BtlChar_CopyAllBonus(BtlMgrChr *chr) {
    s32 i;

    for (i = 0; i < chr->memberCount; i++) {
        BtlChar_CopyMemberBonus(chr, i);
    }
}

/* Copies one member's four ability words from the battle setup. */
void BtlChar_CopyMemberAbility(BtlMgrChr *chr, s32 idx) {
    BtlMgrMember *dst = &chr->members[idx];
    BattleMember *src = BattleSide_GetMember(chr->side, idx);
    s32 i;

    for (i = 0; i < 4; i++) {
        dst->ability[i] = src->ability[i];
    }
}

/* Copies every member's ability words. */
void BtlChar_CopyAllAbility(BtlMgrChr *chr) {
    s32 i;

    for (i = 0; i < chr->memberCount; i++) {
        BtlChar_CopyMemberAbility(chr, i);
    }
}

#ifdef PORT
/* The experiment of more than two fighters: an extra fighter that is a member of a side's team takes its items'
   bonus levels and abilities from that member (BtlChar_CopyMemberBonus and BtlChar_CopyMemberAbility read member 0
   of side 2 for it). */
static void Port_CopyMemberItems(BtlMgrChr *chr, BattleMember *src) {
    BtlMgrMember *dst = &chr->members[0];
    s32 i;

    for (i = 0; i < 7; i++) {
        dst->bonus[i] = src->bonus[i + 1];
    }
    for (i = 0; i < 4; i++) {
        dst->ability[i] = src->ability[i];
    }
}
#endif

#ifdef PORT
#include "mod_shadow_balance.h"
/* Initial load and later changes must install the same live recipes. */
#include "mod_dragon_absorb.h"
static int sEggDragonHeal[16];
void Port_EggDragonAbsorbBegin(int who,int count){if(who>=0&&who<16)sEggDragonHeal[who]=count;}

/* Admission/payment has already verified the source, target and feature gate. */
void Port_EggMergeDragonBonus(int who,int donor){
 BtlMgrChr *c=BtlChar_Get(who),*d=BtlChar_Get(donor);BtlMgrMember *m,*other;
 if(!c||!d||who==donor)return;m=BtlMember_GetActive(c);other=BtlMember_GetActive(d);
 if(!m||!other||m->chara!=146)return;
 DA_Merge(m->bonus,other->bonus);
}
static void Port_PatchFighterSkillData(BtlMgrChr *chr){
    extern void Port_PatchSkillText(int,int,void*,void*);
    BtlMgrObj *obj=BtlChar_GetObj(chr);BtlMgrMember *m=BtlMember_GetActive(chr);
    if(obj&&m){
        extern void Port_Beta8Ssj4Load(int,int,void*);
        Port_Beta8Ssj4Load(chr->objId,m->chara,*(void**)((u8*)obj+0x91c));
        Port_PatchSkillText(m->chara,m->costume,*(void**)((u8*)obj+0x91c),(u8*)obj+0xbc);
        extern int Port_R135Moves(int,int);const int moves=Port_R135Moves(m->chara,m->costume); /* Round 135 */
        SB_Apply(moves,*(void**)((u8*)obj+0x91c),*(void**)((u8*)obj+0x920),*(void**)((u8*)obj+0x924),*(void**)((u8*)obj+0x92c));
        {extern void Port_PatchFighterSuperData(s32,void*);Port_PatchFighterSuperData(moves,*(void**)((u8*)obj+0x92c));}
        {extern int Port_GiveBodyChange(void*,int,int);extern void Port_RenameUltimate(void*,const char*,const char*); /* Round 196 */
         if(Port_GiveBodyChange(obj,m->chara,m->costume))Port_RenameUltimate((u8*)obj+0xbc,"Cambio de cuerpo","Body Change");}
        /* Recipes are patched after model setup; discard pre-patch normalized copies. */
        {extern void Port_BattleScaleObjectChanged(void*);Port_BattleScaleObjectChanged(obj);}
    }
}
#endif

/* Resets one fighter from its side of the battle setup. */
#ifdef PORT
#include <stdio.h>
static void Port_EggDragonAbsorbFinish(BtlMgrChr *chr){
    if(chr->side>=0&&chr->side<16&&sEggDragonHeal[chr->side]){
        BtlMgrMember *absorber=BtlMember_GetActive(chr);
        if(absorber&&absorber->chara==147){
            absorber->gauge.health=absorber->gauge.healthMax;
            absorber->gauge.lowHealth=absorber->gauge.lowHealthIdle=0;
            fprintf(stderr,"bt3: Omega absorption actor%d siblings%d HP%d/%d bonus melee%d defence%d beam%d ultimate%d\n",chr->side,sEggDragonHeal[chr->side],absorber->gauge.health,absorber->gauge.healthMax,absorber->bonus[1],absorber->bonus[2],absorber->bonus[5],absorber->bonus[6]);
            sEggDragonHeal[chr->side]=0;
        }
    }
}
#include "mod_fusion_combat_trace.inc"
#endif

void BtlChar_Reset(BtlMgrChr *chr) {
    s32 side = chr->side;
    s32 i;
    BtlMgrObj *obj;
    BattleMember *m;
    BtlMgrMember *mem;
    BattleResult *res;

#ifdef PORT
    if(chr->side>=0&&chr->side<16)sEggDragonHeal[chr->side]=0;
#endif
    BtlChar_SetStage(chr, BTL_CHR_STAGE_RESET);
    chr->optA = BattleSide_GetOptionA(side);
    chr->optBOff = BattleSide_GetOptionB(side) == 0;
#ifdef PORT /* (a save flag of each of the two players: controllers 3 and 4 take player 1's) */
    chr->padFlagA = (gSaveData->flags & (2 << (chr->pad < 2 ? chr->pad : 0))) != 0;
#else
    chr->padFlagA = (gSaveData->flags & (2 << chr->pad)) != 0;
#endif
    chr->unk1590 = -1;
    chr->unk1594 = -1;
    BtlInput_Init(chr);
    BtlAct_ClearQueue(chr);
    chr->injectOn = BattleSide_IsCpu(side);
#ifdef PORT
    {
        extern int Port_ThirdAi(void); /* port/src/plat_stub.c: BT3_THIRD_AI, 1 unless set to 0 */
        extern int Port_FightPad(int k); /* port/src/plat_fighters.c: extra k's controller, -1 the computer */
        if (side >= 2) { /* (an extra fighter is the computer's, unless a controller was given to it) */
            chr->injectOn = Port_FightPad(side - 2) >= 0 ? 0 : Port_ThirdAi();
        }
        {
            extern void Port_PlayerLog(int fighter, int pad, int cpu); /* port/src/plat_fighters.c */
            Port_PlayerLog(side, chr->pad, chr->injectOn);
        }
    }
#endif
#ifdef PORT
    {extern void Port_TakeoverApply(void*);Port_TakeoverApply(chr);}
#endif
    BtlChar_PlaceAtStart(chr);
    BtlReplay_Rewind(chr);
    BtlChar_ResetLook(chr);
    BtlChar_SetHeldFlag(chr, 5);
    obj = BtlChar_GetObj(chr);
#ifdef PORT
    { extern void Port_ObjOwnerNote(void *, int, int); extern int Port_FightChara(int), Port_FightCostume(int); /* round 83 */
      Port_ObjOwnerNote(obj, side < 2 ? BattleSide_GetMemberChara(side, 0) : Port_FightChara(side - 2), side < 2 ? BattleSide_GetMemberCostume(side, 0) : Port_FightCostume(side - 2)); }
#endif
    BtlChar_PoseToObj(chr, 1);
    BtlAnim_Play(chr, 0, 0.0f);
    BtlObjAnim_SamplePose(obj);
    BtlObjPose_CalcMatrices(obj);
#ifdef PORT
    { extern int Port_ObjNoModel(void *); extern void Port_ModelBrokenNote(int, int, const char *); extern int Port_FightChara(int), Port_FightCostume(int); /* round 64 */
      if (Port_ObjNoModel(obj)) Port_ModelBrokenNote(side < 2 ? BattleSide_GetMemberChara(side, 0) : Port_FightChara(side - 2), side < 2 ? BattleSide_GetMemberCostume(side, 0) : Port_FightCostume(side - 2), "fight start"); }
#endif
    chr->memberCount = BattleSide_GetMemberCount(side);
    chr->unk1300 = BattleSide_GetUnk1FC(side);
    chr->unkCF4 = BattleSide_GetUnk200(side);
    BtlChar_CopyAllBonus(chr);
    BtlChar_CopyAllAbility(chr);
    for (i = 0; i < chr->memberCount; i++) {
        mem = &chr->members[i];
        mem->present = 1;
        mem->chara = BattleSide_GetMemberChara(side, i);
        mem->costume = BattleSide_GetMemberCostume(side, i);
        mem->cpuLevel = BattleSide_GetMember(side, i)->cpuLevel;
        mem->aiType = BattleSide_GetMember(side, i)->aiType;
        m = BattleSide_GetMember(side, i);
#ifdef PORT
        if (side >= 2) {
            /* The experiment of more than two fighters. A fighter that is not a side has no team in the battle
               setup: it was given side 2's, and so took itself for side 2's character (that one's health and
               gauge, and that one's model when it asked for its own again, the damaged costume). It is one
               member, the character it was made from, in its first costume. */
            extern int Port_FightChara(int k), Port_FightCostume(int k), Port_FightMember(int k); /* port/src/plat_fighters.c */
            s32 from = Port_FightMember(side - 2);

            chr->memberCount = 1;
            mem->chara = Port_FightChara(side - 2);
            mem->costume = Port_FightCostume(side - 2);
            if (from >= 0) {
                /* (a member of a side's team that fights beside it: Port_LoadExtras, battle_load.c. Its health,
                   its items' levels and abilities and its AI type are its own member's.) */
                m = BattleSide_GetMember(from >> 3, from & 7);
                mem->aiType = m->aiType;
                Port_CopyMemberItems(chr, m);
            }
            {
                extern int Port_ModSelectItems(int,unsigned short*);BattleItemSet set;
                if(Port_ModSelectItems(side,set.id)){BattleMember custom;BtlMember_Init(&custom,mem->chara,mem->costume,0,m->cpuLevel,m->health,&set);Port_CopyMemberItems(chr,&custom);mem->aiType=custom.aiType;}
            }
            BtlMember_LoadParams(chr, i, 1, m->health, 0);
            continue;
        }
#endif
        BtlMember_LoadParams(chr, i, 1, m->health, BattleSide_GetMemberVariant(side, i));
    }
    chr->unk99C = 0;
    if (BtlMember_HasAbility(chr, 0x1B)) {
        chr->unk99C = 100000;
    }
    res = BattleResult_GetPtr();
    res->unk1C[chr->side] = 0;
    res->unk24[chr->side] = 0;
    if (BtlMember_GetActiveGauge(chr)->unk20 != 0) {
        BtlChar_GetObj(chr)->flags |= 0x40000000;
    }
#ifdef PORT
    Port_PatchFighterSkillData(chr);
    {extern void Port_StoryCombatBind(void*,int);Port_StoryCombatBind(chr,1);}
    Port_FusionCombatTrace(chr,"bind");
#endif
}

#ifdef PORT
/* A source can consume its empty closing entry before the async result bind.
   Restart the closing clip on every committed fusion result, including Fin SSJ4. */
static int Port_GtBaseClosingReload(BtlMgrChr *chr) {
    BtlMgrMember *m = BtlMember_GetActive(chr);
    s32 action = BtlAct_GetCurrent(chr);
    return m && m->chara != chr->newChara &&
           (action == 0xF1 || action == 0xF2);
}
#endif
#ifdef PORT
void Port_FusionReloadCheckpoint(int who, const char *stage) {
    BtlMgrChr *c = BtlChar_Get(who);
    extern void Port_FusionStageLog(const char*,int,int,int,int,int,int,int,int);
    int action;
    if (!c) return;
    action = BtlAct_GetCurrent(c);
    if (action != 0xF1 && action != 0xF2) return;
    Port_FusionStageLog(stage,who,action,*(s32*)((u8*)c+0x964),BtlAnim_GetId(c),-1,c->objId,c->newChara,c->fusionMember);
}
#endif

/* Applies the form change of the current action once the new model is loaded. */
void BtlChar_OnModelLoaded(BtlMgrChr *chr) {
    BtlMgrObj *obj;
    BtlMgrMember *m;
    BtlMgrGauge *g;
    BtlMgrMember *other;
    BtlMgrGauge *og;
    f32 ratio;
    s32 i;
#ifdef PORT
    s32 gtBaseClosing = Port_GtBaseClosingReload(chr),storyOutfitLoaded=0;
    /* One line per change the port asked for: the frames the loops held the presentation (a -1 wait: a load
       with no earlier BtlChange_RequestChara, e.g. the fight's first model). */
    { extern int Port_ChangeWaited(s32); extern void Port_FusionStageLog(const char*,int,int,int,int,int,int,int,int);
      s32 p = *(s32*)chr;
      if (p >= 0 && p < 16) {
          Port_FusionStageLog("change-wait",p,BtlAct_GetCurrent(chr),Port_ChangeWaited(p),0,0,0,0,-1);
      } }
#endif

#ifdef PORT
    {extern void Port_BodyChangeBeforeLoaded(void*);Port_BodyChangeBeforeLoaded(chr);}
#endif
    BtlChar_BindObject(chr);
#ifdef PORT
    {extern int Port_StoryNappaOutfitLoaded(void*,int);
     storyOutfitLoaded=Port_StoryNappaOutfitLoaded(chr,chr->side);}
#endif
    obj = BtlChar_GetObj(chr);
    BtlChar_SetFlag(chr, 0x12B);
#ifdef PORT
    { extern void Port_ObjOwnerNote(void *, int, int); s32 a83 = BtlAct_GetCurrent(chr); BtlMgrMember *am83 = BtlMember_GetActive(chr); int tr83 = a83 >= 0xEC && a83 <= 0xF0; /* round 83 */
      Port_ObjOwnerNote(obj, tr83 ? chr->newChara : (am83 ? am83->chara : -1), tr83 ? chr->newCostume : (am83 ? am83->costume : 0)); }
    { extern int Port_ObjNoModel(void *); extern void Port_ModelBrokenNote(int, int, const char *); /* round 64 */
      if (Port_ObjNoModel(obj)) { s32 a = BtlAct_GetCurrent(chr); BtlMgrMember *am = BtlMember_GetActive(chr); int tr = a >= 0xEC && a <= 0xF0;
        Port_ModelBrokenNote(tr ? chr->newChara : (am ? am->chara : -1), tr ? chr->newCostume : (am ? am->costume : 0), tr ? "transformation" : "load"); } }
#endif
    #ifdef PORT
    if (storyOutfitLoaded) BtlAnim_Play(chr, 0, 0.0f); else
    if (gtBaseClosing) BtlAnim_Play(chr, 0x1A4, 0.0f); else
    #endif
    BtlAnim_FlushRequest(chr);
    BtlObjAnim_SamplePose(obj);
    BtlChar_PoseToObj(chr, 1);
    BtlObjPose_CalcMatrices(obj);
    s32 loadedAct = BtlAct_GetCurrent(chr);
#ifdef PORT
    {   /* round 133e: a change its fighter left behind is applied as the action that asked for it would */
        extern s32 Port_StrandAction(s32, s32 *, s32 *, s32 *);
        s32 sc, sk, sv, sa = Port_StrandAction(chr->side, &sc, &sk, &sv);
        if (sa >= 0) { loadedAct = sa; chr->newChara = sc; chr->newCostume = sk; chr->new20 = sv; }
    }
#endif
    switch (loadedAct) {
    case 0xEC:
    case 0xED:
    case 0xEE:
    case 0xEF:
    case 0xF0:
        /* transformation: keep the health ratio */
        m = BtlMember_GetActive(chr);
        m->chara = chr->newChara;
        g = &m->gauge;
        m->costume = chr->newCostume;
        g->unk20 = chr->new20;
#ifdef PORT
        s32 scenarioHp = 0;
        {extern int Port_ScenarioWeak(int);
         if(Port_ScenarioWeak(chr->side))scenarioHp=g->health;}
#endif
        ratio = BtlMember_GetHealthRatio(chr);
        BtlMember_LoadParams(chr, BtlMember_GetActiveIndex(chr), 0, 0.0f, 0);
        g->health = (f32)g->healthMax * ratio + 0.5f;
        if (BtlParam_GetUnkAD(chr) & 1) {
            g->health += 5000;
        }
        if (BtlParam_GetUnkAD(chr) & 2) {
            g->health += 10000;
        }
        if (BtlParam_GetUnkAD(chr) & 4) {
            g->ki = g->kiMax;
        }
        g->health = BtlUtil_Clamp(g->health, 1, g->healthMax);
#ifdef PORT
        /* A weakened Scenario donor keeps actual HP when changing form. */
        if(scenarioHp>0&&g->health>scenarioHp)g->health=scenarioHp;
#endif
        g->blast = BtlUtil_Clamp(g->blast, 0, g->blastMax);
        break;
    case 0xF3:
    case 0xF4:
    case 0xF5:
    case 0xF6:
    case 0xF7:
    case 0xF8:
        /* switch to another team member */
        BtlMember_SetActiveIndex(chr, chr->nextMember);
        BtlMember_GetSwitchTarget(chr);
        chr->unk99C = 0;
        g = &BtlMember_GetActive(chr)->gauge;
        if (BtlMember_HasAbility(chr, 0x43)) {
            BtlChar_SetHeldFlag(chr, 6);
            g->unk1C = 30000;
            g->ki = g->kiMax;
        } else {
            BtlChar_ClearFlag(chr, 6);
            g->unk1C = 0;
        }
        if (BtlMember_HasAbility(chr, 0x61)) {
            g->blast = g->blastMax;
        }
        if (BtlChar_TestMemberUnk70(chr)) {
            BtlObj_BindCommonTables(obj);
        }
        break;
    case 0xF1:
    case 0xF2:
        /* fusion: merge the partner member into the current one */
#ifdef PORT
        { extern void Port_FusionControlsCapture(void*,int);extern void Port_FusionClockCapture(void*,int,int,int);Port_FusionControlsCapture(chr,chr->fusionMember);Port_FusionClockCapture(chr,chr->fusionMember,BtlAct_GetCurrent(chr),chr->newChara); }
#endif
        m = BtlMember_GetActive(chr);
        g = &m->gauge;
        other = BtlMember_Get(chr, chr->fusionMember);
        if (other != NULL) {
            og = &other->gauge;
            m->bonus[0] = BtlUtil_Clamp(m->bonus[0] + other->bonus[0], -20, 40);
            m->bonus[1] = BtlUtil_Clamp(m->bonus[1] + other->bonus[1], -20, 40);
            m->bonus[2] = BtlUtil_Clamp(m->bonus[2] + other->bonus[2], -20, 40);
            m->bonus[3] = BtlUtil_Clamp(m->bonus[3] + other->bonus[3], -20, 40);
            m->bonus[4] = BtlUtil_Clamp(m->bonus[4] + other->bonus[4], -20, 40);
            m->bonus[5] = BtlUtil_Clamp(m->bonus[5] + other->bonus[5], -20, 40);
            m->bonus[6] = BtlUtil_Clamp(m->bonus[6] + other->bonus[6], -20, 40);
            for (i = 0; i < 4; i++) {
                m->ability[i] |= other->ability[i];
            }
            g->health += og->health;
            g->healthMax += og->healthMax;
            g->blastMax = gBtlChars->tbl[4][m->chara * 4 + 3] * 100000;
            if (BtlParam_GetUnkAD(chr) & 1) {
                g->health += 5000;
            }
            if (BtlParam_GetUnkAD(chr) & 2) {
                g->health += 10000;
            }
            if (BtlParam_GetUnkAD(chr) & 4) {
                g->ki = g->kiMax;
            }
            if (BtlParam_GetUnkAD(chr) & 8) {
                BtlChar_SetHeldFlag(chr, 6);
                g->unk1C = 30000;
                g->ki = g->kiMax;
            }
            g->health = BtlUtil_Clamp(g->health, 1, g->healthMax);
            g->blast = BtlUtil_Clamp(g->blast, 0, g->blastMax);
            other->present = 0;
            og->health = 0;
#ifdef PORT
            /* The partner may be one of the port's extra fighters (the SELECT team mode): take its live
               fighter out of the fight as well, or it would stand there next to the fused character. */
            Port_ExtraFusionConsume(chr->side, chr->fusionMember);
#endif
        }
        g->unk34 = 1;
        m->chara = chr->newChara;
        m->costume = chr->newCostume;
        g->unk20 = chr->new20;
        break;
    case 0x104:
    case 0x106:
    case 0x107:
    case 0x108:
    case 0x12D:
    case 0x12E:
    case 0x12F:
    case 0x139:
    case 0x13A:
    case 0x13B:
        m = BtlMember_GetActive(chr);
        m->chara = chr->newChara;
        g = &m->gauge;
        m->costume = chr->newCostume;
        g->unk20 = chr->new20;
        if (BtlChar_TestFlag(chr, 0xA6)) {
            g->unk30 = 1;
            BtlObj_BindCommonTables(obj);
            BtlMember_LoadParams(chr, BtlMember_GetActiveIndex(chr), 0, 0.0f, 0);
            g->health = g->healthMax;
        }
        break;
    }
    BtlObj_SetColorPreset(obj, BtlParam_GetAuraKind(chr), -1);
    if (BtlMember_GetActiveGauge(chr)->unk20 != 0) {
        obj->flags |= 0x40000000;
    } else {
        obj->flags &= ~0x40000000;
    }
#ifdef PORT
    Port_PatchFighterSkillData(chr);
    Port_EggDragonAbsorbFinish(chr);
    {extern void Port_StoryCombatBind(void*,int);extern int Port_StoryEraPower(int,int),Port_StoryEraHealth(int,int),Port_StoryTune(int,int*,int*,int*);
     BtlMgrMember*sm=BtlMember_GetActive(chr);Port_StoryCombatBind(chr,1);
     if(sm&&Port_StoryEraPower(chr->side,sm->chara)>0){int hp=100,atk=0,def=0,k;static const int slots[]={1,5,6};long long max;float ratio;
      BtlMgrGauge*sg=&sm->gauge;ratio=sg->healthMax>0?(float)sg->health/sg->healthMax:0;
      Port_StoryTune(chr->side,&hp,&atk,&def);max=(long long)Port_StoryEraHealth(chr->side,sg->healthMax)*hp/100;
      if(max<10000)max=10000;if(max>2000000000)max=2000000000;sg->healthMax=(int)max;sg->health=(int)(max*ratio+.5f);
      for(k=0;k<3;k++)sm->bonus[slots[k]]=atk;sm->bonus[2]=def;
     }}
    {extern void Port_ScenarioObserve(int,int);Port_ScenarioObserve(chr->side,BtlMember_GetActive(chr)->chara);}
    Port_FusionCombatTrace(chr,"bind");
    {extern void Port_BodyChangeLoaded(void*);Port_BodyChangeLoaded(chr);}
#endif
#ifdef PORT
    { extern void Port_FusionClockOnReload(void*);Port_FusionClockOnReload(chr); }
#endif

}

/* Clears the pose block and the per-stage state after a stage change. */
void BtlChar_OnStageLoaded(BtlMgrChr *chr) {
    BtlMgrObj *obj = BtlChar_GetObj(chr);

    memset(&chr->pose, 0, 0x2D0);
    BtlChar_PlaceAtStart(chr);
    BtlChar_ClearFlag(chr, 0xE);
    BtlChar_SetHeldFlag(chr, 0xF);
    chr->unk15D4[0] = 0;
    chr->unk15D4[1] = 0;
    chr->unk15D4[2] = 0;
    chr->unk15D4[3] = 0;
    chr->unk15D4[4] = 0;
    BtlChar_ResetLook(chr);
    BtlChar_PoseToObj(chr, 1);
    if ((BtlAnim_GetFlags(BtlAnim_GetId(chr)) & 0x10) || chr->unkFB0 >= 3) {
        BtlChar_SetHeldFlag(chr, 0x13A);
    } else {
        BtlChar_SetHeldFlag(chr, 0x139);
    }
    chr->unkFB0 = 1;
    BtlAnim_Play(chr, 0, 0.0f);
    BtlObjAnim_SamplePose(obj);
    BtlObjPose_CalcMatrices(obj);
}

/* Puts the fighter back to the round start action (0xF9) with its timers cleared. */
void BtlChar_ResetRound(BtlMgrChr *chr) {
    s32 prev;

    if (chr->unk1330 != 0) {
        BtlPartner_Release(chr);
    }
    BtlChar_ClearFlag(chr, 0xE);
    BtlChar_SetHeldFlag(chr, 0xF);
    BtlChar_SetHeldFlag(chr, 5);
    BtlChar_ClearFlag(chr, 0x125);
    BtlChar_PlaceAtStart(chr);
    chr->prevAction = chr->action;
    chr->action = 0xF9;
    chr->unk94C = -1;
    BtlAct_ClearQueue(chr);
    chr->unkFB0 = 1;
    chr->unkD58 = 0.5f;
    chr->unkD5C = 500.0f;
    chr->freezeNext = 0;
    chr->freezeDelay = 0;
    chr->freeze = 0;
    BtlChar_ResetLook(chr);
    if (Battle_GetMode() == 3 && chr->side == 0) {
        BtlMember_AddHealth(chr, 10000);
    }
}

/* Resets the work area of the fighter's object. */
void BtlChar_ResetObjWork(BtlMgrChr *chr) {
    BtlObj_InitChains(BtlChar_GetObj(chr));
}


#ifdef PORT
extern int Port_DefusionPresenting(int);
int Port_FormPresentationOwner(void){
 extern int Port_NetActive(void),BattleReplay_IsActive(void),Port_DefusionPresenting(int);
 static const int pending[5]={0x94c,0x954,0x958,0x95c,0x960};
 int i,pass,n=BtlChar_GetCount(),loadOwner;extern s32 Port_ChangeOwner(void);
 if(Port_NetActive()||BattleReplay_IsActive()||n<3)return -1;
 /* A prior damage/super model request must drain before a newly queued form
    presentation can freeze its owner. Otherwise both wait on each other. */
 loadOwner=Port_ChangeOwner();
 for(pass=0;pass<6;pass++)for(i=0;i<n&&i<16;i++){
  BtlMgrChr*c=BtlChar_Get(i);int a;if(!c)continue;
  {extern int Port_QuickTransformActive(int);if(Port_QuickTransformActive(i))continue;} /* round 31: nothing to wait for */
  if(!pass&&Port_DefusionPresenting(i))return loadOwner>=0&&loadOwner<n?loadOwner:i;
  a=pass?*(s32*)((u8*)c+pending[pass-1]):BtlAct_GetCurrent(c);
  if(a>=0xEC&&a<=0xF2)return loadOwner>=0&&loadOwner<n?loadOwner:i;
 }return -1;
}
#endif

/* Decides which fighters are frozen (hit-stop) and counts the freeze timers down. */
void BtlChars_UpdateFreeze(void) {
#ifdef PORT
    extern int Port_StoryActive(void),Port_StoryBeamPairActor(int);
#endif
#ifdef PORT
    s32 level[16]; /* (PORT_FIGHTER_MAX: one per fighter; the third's was written past the two) */
    s32 local[16]; /* (a hold that is not about a player: its target only) */
    extern s32 Port_AboutPlayer(s32 i); /* btl_char_api.c */
    extern s32 gPortTarget[];           /* btl_char_flag_opp.c */
#else
    s32 level[2];
#endif
    s32 i;
    s32 max;
    u8 *bytes;
    BtlMgrChr *chr;

    max = 0;
    bytes = (u8 *)level;
    memset(bytes, 0, sizeof(level));
    for (i = 0; i < BtlChar_GetCount(); i++) {
        chr = BtlChar_Get(i);
#ifdef PORT
        /* Removed/parked Story actors no longer update actions, so their old
           super-start flags must not hold a living fighter forever. */
        {extern int Port_StorySceneParked(int);
         if(Port_StorySceneParked(i)){local[i]=0;continue;}}
#endif
        if (BtlChar_TestFlag(chr, 0x125)) {
            level[i] = 2;
        } else if (BtlChar_TestFlag(chr, 0x126)) {
            level[i] = 1;
        }
#ifdef PORT
        {
            /* More than two fighters: while a model request is active only its owner holds the others still
               (btl_char_ctl_b.c, Port_ChangeOwner). */
            extern s32 Port_ChangeOwner(void);
            if (level[i] != 0 && BtlChar_GetCount() > 2 && Port_ChangeOwner() >= 0 && Port_ChangeOwner() != i) {
                level[i] = 0;
            }
            /* The start of a super holds every other fighter still (and BtlChars_UpdateObjFlag2 hides them): in
               the game that is its opponent, while its camera has the screen. With more than two fighters it
               holds only its target, below, whoever it is about: holding everyone stood the whole field still
               for every super of a player's or aimed at one, eight fighters with ten (the user: "only the
               attacker and the target are frozen"). Its camera still has the screen only when it is about a
               player (btl_char_api.c). */
            local[i] = 0;
            if (level[i] != 0 && BtlChar_GetCount() > 2 && !Port_StoryActive()) {
                local[i] = level[i];
                level[i] = 0;
            }
        }
#endif
        if (max < level[i]) {
            max = level[i];
        }
    }
#ifdef PORT
    {   /* (the experiment's tool) BT3_FREEZE_LOG=1: who holds the freeze, and what each fighter is doing */
        extern void Port_FreezeLog(int i, int level, int action, int frozen, int count);
        for (i = 0; i < BtlChar_GetCount(); i++) {
            chr = BtlChar_Get(i);
            Port_FreezeLog(i, level[i], chr->action, chr->freezeNext, BtlChar_GetCount());
        }
    }
#endif
    if (max > 0) {
        for (i = 0; i < BtlChar_GetCount(); i++) {
            chr = BtlChar_Get(i);
            chr->freezeNext = 1;
            chr->freezeDelay = 0;
        }
        for (i = 0; i < BtlChar_GetCount(); i++) {
            chr = BtlChar_Get(i);
            if (max == level[i]) {
                chr->freezeNext = 0;
                chr->freezeDelay = 0;
                if (max >= 2) {
                    break;
                }
            }
            if (BtlChar_TestFlag(chr, 0x127)) {
                if (max == 1) {
                    chr->freezeNext = 0;
                    chr->freezeDelay = 0;
                }
            }
        }
    }
#ifdef PORT
    for (i = 0; i < BtlChar_GetCount() && i < 16; i++) {
        s32 t = gPortTarget[i];

        if (local[i] > 0 && (u32)t < (u32)BtlChar_GetCount() && t != i && level[t] + local[t] < local[i]) {
            chr = BtlChar_Get(t);
            /* (a fighter busy with its own technique, 0x127, is not held: a beam stops while its fighter is
               frozen, and one fighter's super start stood another's beam still for its whole charge; the user:
               "the beam freezes until that one is done") */
            if (!BtlChar_TestFlag(chr, 0x127)) {
                extern void Port_HoldLog(int fighter, int target, int level);
                chr->freezeNext = 1;
                chr->freezeDelay = 0;
                Port_HoldLog(i, t, local[i]);
            }
        }
    }
#endif
#ifdef PORT
    { int owner=Port_FormPresentationOwner(),held=0,free_=0;extern s32 Port_SequencePartner(s32);extern int Port_FormFreezeWants(int,int);extern void Port_FormFreezeNote(int,int,int);
      /* Round 29 (T3): only the rivals near the transforming fighter (35) or fighting it, and anyone changing form
         themselves, wait; the rest of the fight goes on (transform_freeze_scope 0: everyone waits, as before) */
      if(owner>=0&&!Port_DefusionPresenting(owner))for(i=0;i<BtlChar_GetCount()&&i<16;i++){
       chr=BtlChar_Get(i);
       if(i==owner||Port_SequencePartner(owner)==i){chr->freezeNext=0; /* (193: the two of a rush move together) */chr->freezeDelay=0;}
       else if(Port_FormFreezeWants(i,owner)){chr->freezeNext=1;chr->freezeDelay=0;held++;}
       else free_++;
      }
      Port_FormFreezeNote(owner>=0&&!Port_DefusionPresenting(owner)?owner:-1,held,free_);
    }
#endif
#ifdef PORT
    /* Both authored beam owners must advance through their different startup
       actions together; freezing either one deadlocks the two-party charge gate. */
    for(i=0;i<BtlChar_GetCount()&&i<16;i++)if(Port_StoryBeamPairActor(i)){
      chr=BtlChar_Get(i);chr->freezeNext=chr->freezeDelay=chr->freeze=0;
    }
#endif
#ifdef PORT
    {   /* (the experiment's tool) BT3_FREEZE_COUNT=1: every frame in which three or more fighters are held at once */
        extern void Port_FreezeCount(int held, int count);
        s32 held = 0;
        for (i = 0; i < BtlChar_GetCount(); i++) {
            held += BtlChar_Get(i)->freezeNext != 0;
        }
        Port_FreezeCount(held, BtlChar_GetCount());
    }
#endif
    for (i = 0; i < BtlChar_GetCount(); i++) {
        chr = BtlChar_Get(i);
        if (chr->freeze > 0) {
            s32 v = chr->freeze - 1;

            if (v < 0) {
                v = 0;
            }
            chr->freeze = v;
        }
        if (chr->freezeNext != 0) {
            if (chr->freezeDelay != 0) {
                chr->freezeDelay--;
            } else {
                chr->freeze = chr->freezeNext;
                chr->freezeNext = 0;
            }
        }
    }
#ifdef PORT
    {   /* Round 27aq: a fighter held by a scene (a super's or a transformation's: everyone but its owner is frozen, renewed
           every frame while it runs) for 10 s is reported, and after 25 s let go: with up to 11 fighters on the field a
           scene whose end was missed (its owner knocked out, parked or swapped mid-scene) held the others for good. */
        static int frozenTicks[16];
        extern int Port_FusionConsumedActor(int), Port_FormPresentationOwner(void);
        for (i = 0; i < BtlChar_GetCount() && i < 16; i++) {
            chr = BtlChar_Get(i);
            if ((chr->freeze == 0 && chr->freezeNext == 0) || Port_FusionConsumedActor(i) || BtlMember_GetHealthRatio(chr) <= 0.0f) { frozenTicks[i] = 0; continue; } /* Round 28: not a knocked-out fighter */
            frozenTicks[i]++;
            s32 owner219 = Port_FormPresentationOwner(), act219 = owner219 >= 0 && owner219 < BtlChar_GetCount() ? BtlAct_GetCurrent((BtlMgrChr *)BtlChar_Get(owner219)) : 0;
            s32 tell219 = act219 >= 0xEC && act219 <= 0xF2 ? 450 : 300; /* Round 219: a fusion takes 13 s by itself: nothing is stuck before 15 */
            if (frozenTicks[i] == tell219 || frozenTicks[i] == 540) { /* Round 52: let go after 18 s (was 25) */
                fprintf(stderr, "bt3: freeze watchdog: actor%d held by a scene for %d s (action %d, presentation owner %d)%s\n", (int)i,
                        frozenTicks[i] / 30, (int)BtlAct_GetCurrent((BtlMgrChr *)chr), Port_FormPresentationOwner(),
                        frozenTicks[i] == 540 ? ": let go" : "");
                if (frozenTicks[i] == tell219) { /* round 208: and what the others are at */
                    s32 j;
                    for (j = 0; j < BtlChar_GetCount() && j < 16; j++) {
                        BtlMgrChr *o = BtlChar_Get(j);
                        if (BtlMember_GetHealthRatio(o) > 0.0f) fprintf(stderr, "bt3: freeze watchdog:   actor%d action 0x%X freeze %d next %d\n", (int)j, (int)BtlAct_GetCurrent(o), (int)o->freeze, (int)o->freezeNext);
                    }
                }
            }
            if (frozenTicks[i] >= 540) { chr->freeze = chr->freezeNext = chr->freezeDelay = 0; frozenTicks[i] = 0; }
        }
    }
#endif
}

/* Sets bit 1 of every fighter object's flags: for the fighter with flag 0x12A only, or for all without one. */
void BtlChars_UpdateObjFlag2(void) {
    s32 i;
    s32 found = -1;
    BtlMgrChr *chr;
#ifdef PORT
    /* More than two fighters (v0.4.2 B1/B2; the user: "all models disappear when an attack is being charged", and
       the ultimate assist's helpers vanished instead of standing behind the caster). The rule below draws only the
       fighter with flag 0x12A (the start of a super, a rush, a change) and hides every other one: in the game that
       is its one opponent. With more fighters it hid the whole field, the caster's own helpers, and anyone who was
       transforming meanwhile (its model looked empty). Here such a start hides only its target (gPortTarget, the
       one BtlChars_UpdateFreeze holds), as the game hides the opponent, and never a fighter that is starting a
       technique itself or changing (actions 0xEC..0xF8, or the form presentation's owner). 0x30 / 0xB as before. */
    if (BtlChar_GetCount() > 2) {
        extern s32 gPortTarget[];           /* btl_char_flag_opp.c */
        extern s32 Port_AboutPlayer(s32 i); /* btl_char_api.c */
        extern int Port_FormPresentationOwner(void);
        u8 hide[16];
        s32 owner = Port_FormPresentationOwner();

        memset(hide, 0, sizeof(hide));
        for (i = 0; i < BtlChar_GetCount() && i < 16; i++) {
            s32 t = gPortTarget[i];
            s32 a;

            if (!BtlChar_TestFlag(BtlChar_Get(i), 0x12A) || !Port_AboutPlayer(i)) {
                continue;
            }
            if ((u32)t >= (u32)BtlChar_GetCount() || t >= 16 || t == i || t == owner) {
                continue;
            }
            chr = BtlChar_Get(t);
            a = BtlAct_GetCurrent(chr);
            if (!BtlChar_TestFlag(chr, 0x12A) && !(a >= 0xEC && a <= 0xF8)) {
                hide[t] = 1;
            }
        }
        for (i = 0; i < BtlChar_GetCount(); i++) {
            extern s32 Port_TeamShotVisibility(s32 actor);
            extern int Port_FusionPresentationPartner(int);
            s32 visible = Port_TeamShotVisibility(i);
            if(Port_FusionPresentationPartner(i))visible=0;
            chr = BtlChar_Get(i);
            if (visible >= 0) {
                if (visible) BtlChar_GetObj(chr)->flags |= 2;
                else BtlChar_GetObj(chr)->flags &= ~2;
                continue;
            }
            if ((i < 16 && hide[i]) || BtlChar_TestFlag(chr, 0x30) || BtlChar_TestFlag(chr, 0xB)) {
                BtlChar_GetObj(chr)->flags &= ~2;
            } else {
                BtlChar_GetObj(chr)->flags |= 2;
            }
        }
        goto qte;
    }
#endif

    for (i = 0; i < BtlChar_GetCount(); i++) {
#ifdef PORT
        /* (only for a technique about a player: see BtlChars_UpdateFreeze) */
        extern s32 Port_AboutPlayer(s32 i);
        if (BtlChar_TestFlag(BtlChar_Get(i), 0x12A) && Port_AboutPlayer(i)) {
#else
        if (BtlChar_TestFlag(BtlChar_Get(i), 0x12A)) {
#endif
            found = i;
            break;
        }
    }
    if (found < 0) {
        for (i = 0; i < BtlChar_GetCount(); i++) {
            chr = BtlChar_Get(i);
            if (BtlChar_TestFlag(chr, 0x30) || BtlChar_TestFlag(chr, 0xB)) {
                BtlChar_GetObj(chr)->flags &= ~2;
            } else {
                BtlChar_GetObj(chr)->flags |= 2;
            }
        }
    } else {
        for (i = 0; i < BtlChar_GetCount(); i++) {
            chr = BtlChar_Get(i);
            if (i == found) {
                if (BtlChar_TestFlag(chr, 0x30) || BtlChar_TestFlag(chr, 0xB)) {
                    BtlChar_GetObj(chr)->flags &= ~2;
                } else {
                    BtlChar_GetObj(chr)->flags |= 2;
                }
            } else {
                BtlChar_GetObj(chr)->flags &= ~2;
            }
        }
    }
#ifdef PORT
qte:
    /* An ending can show its defeated actor without reviving him. The next normal
       visibility pass restores KO hiding as soon as this scoped scene ends. */
    /* Round 201: in a fight of two the winner of a dramatic finish stayed hidden when his last blow had just made him
       vanish (flag 0xB of a rush): the camera closed in on nobody. */
    {extern int Port_FinishAlone(int);int alone;
     for(i=0;i<BtlChar_GetCount();i++)if((alone=Port_FinishAlone(i))>=0){
       if(alone)BtlChar_GetObj(BtlChar_Get(i))->flags|=2;else BtlChar_GetObj(BtlChar_Get(i))->flags&=~2;}}
    {extern s32 Port_StorySceneActorShown(s32 side);
     for(i=0;i<BtlChar_GetCount();i++)if(Port_StorySceneActorShown(i))
       BtlChar_GetObj(BtlChar_Get(i))->flags|=2;}
    /* The native technique restores visibility late in the frame. Its hidden
       projectile donor must remain hidden after that pass, including charge shots. */
    {extern int Port_StoryHiddenAttackHelper(int);
     for(i=0;i<BtlChar_GetCount();i++)if(Port_StoryHiddenAttackHelper(i))
       BtlChar_GetObj(BtlChar_Get(i))->flags&=~2;}
    /* Only suppress a QTE helper when its leader vanishes. Native visibility
       is recalculated above each frame, so release needs no sticky restore. */
    {extern int Port_AssistQteLeader(int);int leader;
     for(i=0;i<BtlChar_GetCount();i++){
      chr=BtlChar_Get(i);leader=Port_AssistQteLeader(chr->objId);
      if(leader>=0&&BtlChar_TestFlag(BtlChar_Get(leader),0xB))
       BtlChar_GetObj(chr)->flags&=~2;
     }}
#endif
}

/* Clears bit 1 of every fighter object's flags. */
void BtlChars_ClearObjFlag2(void) {
    s32 i;

    for (i = 0; i < BtlChar_GetCount(); i++) {
        BtlChar_GetObj(BtlChar_Get(i))->flags &= ~2;
    }
}

#ifdef PORT
/* Passive, bounded trace of the real authored rush admission. In particular a
   frozen bystander can stop the native whole-roster melee pass while beams
   continue in the effect scene. Do not change that gate without evidence. */
static void st_rush_collision_audit(int nobodyFrozen){
 static int ticks,reports;int a,b,i,mask=0;extern int Port_StoryAuthoredVictim(int,int,int);
 extern int Port_StoryActive(void);extern int BtlMove_IsBlockedByOpponent(void*);
 if(!Port_StoryActive()){ticks=reports=0;return;}
 if(reports>=48)return;
 for(a=0;a<BtlChar_GetCount();a++)for(b=0;b<BtlChar_GetCount();b++){
  BtlMgrChr*x,*y;BtlMgrMember*m;
  if(!Port_StoryAuthoredVictim(a,b,3))continue;
  if(++ticks%15)return;reports++;x=BtlChar_Get(a);y=BtlChar_Get(b);m=BtlMember_GetActive(y);
  for(i=0;i<BtlChar_GetCount()&&i<16;i++)if(BtlChar_IsFrozen(BtlChar_Get(i)))mask|=1<<i;
  fprintf(stderr,"bt3: story rush admission by%d at%d actions%d/%d victimCostume%d damage%d meleePass%d frozenMask%X rush%d blocked%d warp%d victim42%d victim46%d\n",
   a,b,BtlAct_GetCurrent(x),BtlAct_GetCurrent(y),m?m->costume:-1,m?m->gauge.unk20:-1,nobodyFrozen,mask,
   BtlChar_TestFlag(x,0x49),BtlMove_IsBlockedByOpponent(x),BtlChar_TestFlag(x,0x3F),BtlChar_TestFlag(y,0x42),BtlChar_TestFlag(y,0x46));
  return;
 }
}
#endif

/* Runs the fighter-against-fighter pass, or the per-fighter fallback while somebody is frozen. */
void BtlChars_UpdateCollision(void) {
    s32 i;
    s32 nobodyFrozen = 1;

    for (i = 0; i < BtlChar_GetCount(); i++) {
#ifdef PORT
        /* A fusion-consumed partner is inert, not global hit-stop. Including it
           here suppresses melee detection AND leaves the last reaction latched. */
        {extern int Port_FusionConsumedActor(int);if(Port_FusionConsumedActor(i))continue;}
#endif
        if (BtlChar_IsFrozen(BtlChar_Get(i))) {
            nobodyFrozen = 0;
            break;
        }
    }
#ifdef PORT
    st_rush_collision_audit(nobodyFrozen);
#endif
    if (nobodyFrozen) {
        BtlBodyHit_Update();
        BtlColl_Update();
    } else {
        for (i = 0; i < BtlChar_GetCount(); i++) {
            BtlColl_UpdateFrozen(BtlChar_Get(i));
        }
    }
}

/* Raises this frame's battle events for one fighter. */
void BtlChar_RaiseEvents(BtlMgrChr *chr) {
    BtlMgrGauge *g = BtlMember_GetActiveGauge(chr);
    s32 lost = g->healthMax - g->health;
    s32 tech;

    if (lost >= 70000) {
        BtlEvent_Raise(chr->side, 0x1C);
    } else if (lost >= 60000) {
        BtlEvent_Raise(chr->side, 0x1B);
    } else if (lost >= 50000) {
        BtlEvent_Raise(chr->side, 0x1A);
    } else if (lost >= 40000) {
        BtlEvent_Raise(chr->side, 0x19);
    } else if (lost >= 30000) {
        BtlEvent_Raise(chr->side, 0x18);
    } else if (lost >= 20000) {
        BtlEvent_Raise(chr->side, 0x17);
    } else if (lost >= 10000) {
        BtlEvent_Raise(chr->side, 0x16);
    }
    if (g->ki == g->kiMax) {
        BtlEvent_Raise(chr->side, 0x1D);
    }
    if (g->blast == g->blastMax) {
        BtlEvent_Raise(chr->side, 0x1E);
    }
    if (BtlChar_IsFlagRaised(chr, 6)) {
        BtlEvent_Raise(chr->side, 0x1F);
    }
    if (BtlCharApi_EnteredTechnique(chr->objId)) {
        switch (BtlAct_GetCurrentClass(chr)) {
        case 2:
            BtlEvent_Raise(chr->side, 0x26);
            break;
        case 3:
            BtlEvent_Raise(chr->side, 0x27);
            break;
        case 4:
            BtlEvent_Raise(chr->side, 0x28);
            break;
        }
    }
    if (BtlCharApi_IsSkillStart(chr->objId)) {
        switch (BtlAct_GetCurrentClass(chr)) {
        case 0:
            BtlEvent_Raise(chr->side, 0x24);
            break;
        case 1:
            BtlEvent_Raise(chr->side, 0x25);
            break;
        }
    }
    if (BtlChar_TestFlag(chr, 8)) {
        switch (BtlAct_GetCurrent(chr)) {
        case 0x130:
        case 0x131:
        case 0x132:
            BtlEvent_Raise(chr->side, 0x14);
            break;
        case 0x89:
        case 0x8A:
        case 0x8B:
        case 0x8C:
            BtlEvent_Raise(chr->side, 0x42);
            break;
        case 0x41:
            BtlEvent_Raise(chr->side, 0x44);
            break;
        case 0x42:
            BtlEvent_Raise(chr->side, 0x45);
            break;
        case 0x19:
            if (chr->unkD68 > 0) {
                BtlEvent_Raise(chr->side, 0x31);
            }
            break;
        case 0xFA:
        case 0xFC:
            BtlEvent_Raise(chr->side, 0x15);
            break;
        case 0x43:
            BtlEvent_Raise(chr->side, 0x21);
            break;
        }
    }
    if (BtlChar_IsFlagRaised(chr, 0x5B)) {
        tech = BtlAtk_GetId(chr);
        switch (tech) {
        case 0x00:
        case 0x01:
        case 0x02:
        case 0x03:
        case 0x04:
        case 0x05:
        case 0x06:
        case 0x07:
        case 0x08:
        case 0x09:
        case 0x0A:
            BtlEvent_Raise(chr->side, 0x3D);
            break;
        case 0x67:
        case 0x68:
        case 0x69:
        case 0x6A:
        case 0x6B:
            BtlEvent_Raise(chr->side, 0x34);
            break;
        case 0x3E:
        case 0x3F:
        case 0x40:
        case 0x41:
        case 0x42:
            BtlEvent_Raise(chr->side, 0x3E);
            BtlChar_SetFrameBits(chr, 0x20);
            if (chr->unkD70 > 0) {
                BtlChar_SetFrameBits(chr, 0x100000);
            }
            break;
        case 0x43:
        case 0x44:
        case 0x45:
        case 0x46:
            BtlEvent_Raise(chr->side, 0x32);
            BtlChar_SetFrameBits(chr, 0x20);
            if (chr->unkD68 > 0) {
                BtlChar_SetFrameBits(chr, 0x100000);
            }
            break;
        case 0x55:
            BtlEvent_Raise(chr->side, 0x33);
            break;
        case 0x23:
        case 0x25:
        case 0x27:
            BtlEvent_Raise(chr->side, 0x40);
            break;
        case 0x29:
        case 0x2B:
        case 0x2D:
            BtlEvent_Raise(chr->side, 0x56);
            break;
        case 0x8A:
            BtlEvent_Raise(chr->side, 0x3F);
            break;
        case 0x53:
            BtlEvent_Raise(chr->side, 0x4B);
            BtlChar_SetFrameBits(chr, 0x80000);
            break;
        case 0x10:
        case 0x52:
        case 0x58:
        case 0x60:
        case 0x65:
        case 0x6F:
        case 0x72:
        case 0x74:
        case 0x7B:
        case 0x7D:
        case 0x90:
        case 0x92:
            BtlEvent_Raise(chr->side, 0x4B);
            break;
        case 0x75:
        case 0x76:
        case 0x77:
        case 0x78:
            BtlChar_SetFrameBits(chr, 0x2000000);
            break;
        }
        switch (tech) {
        case 0x1D:
        case 0x3E:
        case 0x67:
            BtlEvent_Raise(chr->side, 0x37);
            break;
        case 0x1E:
        case 0x3F:
        case 0x68:
            BtlEvent_Raise(chr->side, 0x38);
            break;
        case 0x1F:
        case 0x40:
        case 0x69:
            BtlEvent_Raise(chr->side, 0x39);
            break;
        case 0x20:
        case 0x41:
        case 0x6A:
            BtlEvent_Raise(chr->side, 0x3A);
            break;
        case 0x21:
        case 0x42:
        case 0x6B:
            BtlEvent_Raise(chr->side, 0x3B);
            break;
        }
    }
    if (BtlChar_TestFlag(chr, 0x70)) {
        BtlEvent_Raise(chr->side, 0x43);
    }
    if (BtlChar_IsFlagRaised(chr, 0xBE)) {
        BtlEvent_Raise(chr->side, 0x23);
    }
    if (BtlChar_TestFlag(chr, 0xBF)) {
        BtlEvent_Raise(chr->side, 0x47);
    }
    if (BtlChar_TestFlag(chr, 0xC1)) {
        BtlEvent_Raise(chr->side, 0x46);
        BtlChar_SetFrameBits(chr, 0x800000);
    }
    if (BtlChar_TestFlag(chr, 0x6C)) {
        BtlEvent_Raise(chr->side, 0x57);
    }
    if (BtlChar_TestFlag(chr, 3)) {
        BattleResult *res = BattleResult_GetPtr();
        s32 opp = BtlOpp_GetPlayer(chr);

        if (res->unk1C[opp] < chr->unkD40) {
            res->unk1C[opp] = chr->unkD40;
        }
        if (res->unk24[opp] < chr->unkD44) {
            res->unk24[opp] = chr->unkD44;
        }
        res->health[chr->side] = BtlMember_GetTeamHealthRatio(chr) * 100.0f;
        if (BtlMember_GetActiveGauge(chr)->health == 1) {
            if (BtlMember_CountAlive(BtlChar_Get(BtlOpp_GetPlayer(chr))) <= 0) {
                BtlEvent_Raise(chr->side, 0x54);
            }
        }
    }
    if (BtlInput_IsPressed(chr, 0x2000) && BtlCtrl_CanAct(chr->side)) {
        BtlEvent_Raise(chr->side, 0x50);
    }
    if (BtlChar_TestFlag(chr, 7)) {
        BtlEvent_Raise(chr->side, 0x49);
    }
    if (BtlChar_IsFlagRaised(chr, 0x84)) {
        BtlChar_SetFrameBits(chr, 0x4000000);
    }
    if (BtlChar_IsFlagRaised(chr, 0xA4)) {
        BtlChar_SetFrameBits(chr, 0x1000000);
    }
}

/* When any fighter raised flag 0xF9, resets every fighter for the next round and the 0x2000 effect tasks. */
void BtlChars_CheckRoundReset(void) {
    s32 i;
    s32 any = 0;

    for (i = 0; i < BtlChar_GetCount(); i++) {
        if (BtlChar_TestFlag(BtlChar_Get(i), 0xF9)) {
            any = 1;
            break;
        }
    }
    if (any) {
        for (i = 0; i < BtlChar_GetCount(); i++) {
            BtlChar_ResetRound(BtlChar_Get(i));
        }
        BtlScene_Reset(BTL_SCENE_RESET_2000);
    }
}

/* Re-reads the bonus levels of each member whose request flag (0x103 + n) is set. */
void BtlChar_ApplyBonusRequests(BtlMgrChr *chr) {
    s32 i;

    for (i = 0; i < BTL_CHR_MEMBER_MAX; i++) {
        if (BtlChar_TestFlag(chr, i + 0x103)) {
            BtlChar_CopyMemberBonus(chr, i);
            BtlChar_ClearFlag(chr, i + 0x103);
        }
    }
}

/* Re-reads the ability words of each member whose request flag (0x108 + n) is set. */
void BtlChar_ApplyAbilityRequests(BtlMgrChr *chr) {
    s32 i;

    for (i = 0; i < BTL_CHR_MEMBER_MAX; i++) {
        if (BtlChar_TestFlag(chr, i + 0x108)) {
            BtlChar_CopyMemberAbility(chr, i);
            BtlChar_ClearFlag(chr, i + 0x108);
        }
    }
}

/* Phase 2 body: builds this frame's input record from the pad. */
void BtlChar_SampleInput(BtlMgrChr *chr) {
    if (!BtlChar_IsFrozen(chr)) {
        BtlChar_SetStage(chr, BTL_CHR_STAGE_SAMPLE);
        BtlInput_Sample(chr);
    }
}

/* Phase 3 body: keeps last frame's values, clears the per-frame state and consumes the input record. */
void BtlChar_BeginFrame(BtlMgrChr *chr) {
    if (BtlChar_IsFrozen(chr)) {
        BtlInput_Stub(chr);
        return;
    }
    BtlChar_SetStage(chr, BTL_CHR_STAGE_INPUT);
    chr->prevPose = chr->pose;
    BtlChar_ObjToPose(chr);
    BtlChar_GetPos(chr)->unkA0 = 0;
    BtlChar_GetPos(chr)->unkA4 = 0;
    BtlChar_ClearSnapshots(chr);
    chr->prevAction = chr->action;
    chr->prev964 = chr->unk964;
    chr->prev974 = chr->unk974;
    BtlAnim_SetObjRate(chr, 1.0f);
    BtlAnim_SetRate(chr, 1.0f);
    chr->unkD4C = 0;
    chr->unkD50 = 0;
    BtlChar_SetLookEnabled(chr, 0);
    BtlChar_TickVoiceTimers(chr);
    BtlColl_ClearActionBits(chr);
    chr->prev1262 = chr->unk1262;
    memset(&chr->unk1262, 0, sizeof(chr->unk1262));
    if (BtlChar_TestFlag(chr, 6)) {
        chr->unkD6C = BtlParam_GetUnk70(chr);
        chr->unkD74 = BtlParam_GetUnk72(chr);
    } else {
        chr->unkD6C = 1;
        chr->unkD74 = 1;
    }
    if (BtlMember_HasAbility(chr, 1)) {
        chr->unkD6C += 2;
    } else if (BtlMember_HasAbility(chr, 0)) {
        chr->unkD6C += 1;
    }
    if (BtlMember_HasAbility(chr, 3)) {
        chr->unkD74 += 2;
    } else if (BtlMember_HasAbility(chr, 2)) {
        chr->unkD74 += 1;
    }
    chr->frameBits = 0;
    chr->unk1590 = -1;
    chr->unk1594 = -1;
    BtlInput_Update(chr);
    BtlChar_ApplyBonusRequests(chr);
    BtlChar_ApplyAbilityRequests(chr);
}

/* Phase 3 body: sets the held flag of the sequence state (1 intro, 2 ready, 3 fight, 4 after) and flag 0x135. */
void BtlChar_UpdateSeqFlags(BtlMgrChr *chr) {
    if (BtlChar_IsFrozen(chr)) {
        return;
    }
    BtlChar_ClearFlag(chr, 1);
    BtlChar_ClearFlag(chr, 2);
    BtlChar_ClearFlag(chr, 3);
    BtlChar_ClearFlag(chr, 4);
    switch (BtlSeq_GetState()) {
    case 0:
    case 1:
        BtlChar_SetHeldFlag(chr, 1);
        break;
    case 2:
        BtlChar_SetHeldFlag(chr, 2);
        break;
    case 3:
        BtlChar_SetHeldFlag(chr, 3);
        break;
    case 4:
    case 5:
    case 6:
        BtlChar_SetHeldFlag(chr, 4);
        break;
    }
    BtlChar_UpdateLockOn(chr);
    if (TIME_STOPPED_FOR(chr)) {
        BtlChar_SetHeldFlag(chr, 0x135);
    } else {
        BtlChar_ClearFlag(chr, 0x135);
    }
    if (BtlChar_IsFlagDropped(chr, 0x135)) {
        BtlChar_ResetObjWork(chr);
    }
    if (!BtlChar_TestFlag(chr, 0xAF)) {
        BtlChar_ClearFlag(chr, 0x80);
    }
}

/* Phase 4 body 1: seven BtlChar_PlaceRestart.. passes, then pose -> object, object update, object -> pose. */
void BtlChar_UpdateMotion(BtlMgrChr *chr) {
    BtlMgrObj *obj = BtlChar_GetObj(chr);

    if (BtlChar_IsFrozen(chr)) {
        return;
    }
#ifdef PORT
    /* A cinematic position hold must NOT skip the action dispatcher: action4 owns
       scripted motions and advances their animation/FX. Preserve only world position;
       the native warp pass below still applies this frame's authored placement. */
    { u64 at[2];int held=Port_StoryHeld(chr->side);
      if(held)memcpy(at,BtlChar_GetPos(chr),sizeof(at));
      {extern float Port_StoryAnimRate(int);float r=Port_StoryAnimRate(chr->side);if(r>0){BtlAnim_SetObjRate(chr,r); /* +0x988 is also body scale: slow only the object animation. */}
       else{extern float Port_ActorTimeRate(int);float tr=Port_ActorTimeRate(chr->side);if(tr!=1.0f)BtlAnim_SetObjRate(chr,tr);}} /* Round 93/94: Hit's time, Dyspo's light speed */
      BtlMove_UpdateAction(chr);
      if(held)memcpy(BtlChar_GetPos(chr),at,sizeof(at));
      {static int trace=-1,tick[16];extern char*getenv(const char*);extern void Port_Dbg3(const char*,int,int,int,int);extern float BtlAnim_GetProgress(BtlMgrChr*);
       if(trace<0)trace=getenv("BT3_STORY_SCENE_LOG")!=0;
       if(trace&&held&&chr->side>=0&&chr->side<16&&++tick[chr->side]%15==0)
         Port_Dbg3("story held animation",chr->side,BtlAct_GetCurrent(chr),BtlAnim_GetId(chr),(int)(BtlAnim_GetProgress(chr)*1000));}
    }
#else
    BtlMove_UpdateAction(chr);
#endif
    if (BtlChar_TestFlag(chr, 0x2B)) {
        BtlObj_SaveNodePositions(obj, 1);
    } else {
        BtlObj_SaveNodePositions(obj, 0);
    }
    BtlChar_PlaceRestart(chr);
    BtlChar_PlaceCenter(chr);
    BtlChar_PlaceRelative(chr);
    BtlChar_PlaceOnPath(chr);
    BtlChar_PlaceCenterHigh(chr);
    BtlChar_PlaceSaved(chr);
    BtlChar_PlaceWarp(chr);
#ifdef PORT
    {extern void Port_StoryRestoreEndingPlacement(int);Port_StoryRestoreEndingPlacement(chr->side);}
#endif
    BtlChar_PoseToObj(chr, 1);
    BtlObjAnim_SamplePose(obj);
    BtlObjAnim_UpdateEvents(obj);
    BtlChar_UpdateLean(chr);
    BtlFx_UpdateObjEvents(chr);
    BtlObjPose_CalcMatrices(obj);
    BtlChar_ObjToPose(chr);
    BtlChar_UpdateLookOffset(chr);
}

/* Phase 4 body 2 (stage 6). */
void BtlChar_UpdateStage6(BtlMgrChr *chr) {
    if (!BtlChar_IsFrozen(chr)) {
        BtlChar_SetStage(chr, BTL_CHR_STAGE_6);
        BtlOpp_MirrorFlags(chr);
        BtlPartner_Update(chr);
    }
}

/* Phase 4 body 3 (stage 7). */
void BtlChar_UpdateStage7(BtlMgrChr *chr) {
    BtlMgrObj *obj = BtlChar_GetObj(chr);

    if (!BtlChar_IsFrozen(chr)
#ifdef PORT
        && !Port_StoryHeld(chr->side)
#endif
    ) {
        BtlChar_SetStage(chr, BTL_CHR_STAGE_7);
        BtlMove_PushOut(chr);
        BtlMove_ApplyOrbit(chr);
        BtlChar_PoseToObj(chr, 0);
        BtlObjPose_CalcMatrices(obj);
        BtlChar_ObjToPose(chr);
    }
}

/* Phase 4 body 4 (stage 8). */
void BtlChar_UpdateStage8(BtlMgrChr *chr) {
    BtlMgrObj *obj;
    s32 flag = 1;
    s32 started;

    obj = BtlChar_GetObj(chr);
    if (BtlChar_IsFrozen(chr)) {
        return;
    }
#ifdef PORT
    if(Port_StoryHeld(chr->side)){
      extern void Port_StorySyncHeldBody(void*);
      BtlChar_SetStage(chr,BTL_CHR_STAGE_8);
      BtlChar_PoseToObj(chr,0);BtlObjPose_CalcMatrices(obj);
      Port_StorySyncHeldBody(obj);
      return; /* keep staged root; synchronize physics without stage push-out */
    }
#endif
    BtlChar_SetStage(chr, BTL_CHR_STAGE_8);
    BtlMove_ClampToStage(chr);
    BtlChar_PoseToObj(chr, 0);
    BtlObjPose_CalcMatrices(obj);
    if (BtlChar_TestFlag(chr, 0x55)) {
        BtlObjBody_Warp(obj, chr->unk1310);
        flag = 0;
    }
    started = 0;
    if (gBtlChars->flags & BTL_CHARS_STARTED) {
        started = 1;
    }
    if (TIME_STOPPED_FOR(chr)) {
        started = 0;
    }
    StgCol_UpdateFighter(obj, flag, BtlCharApi_IsChanging(chr->objId) ? 0 : started);
    StgGround_UpdateFighter(obj);
    BtlChar_ObjToPose(chr);
}

/* Phase 4 body 5 (stage 9). */
#ifdef PORT
/* Keep a measured world root across asset phase changes during cinematic phases. */
static struct {
    f32 pos[3];
    unsigned int frame;
    unsigned int until;
    unsigned int fxAt;
    unsigned int impactAt;
    int phase;
    int technique;
    int landing;
    int rising;
    int followingDown;
    int supportObject;
    f32 launchClearance;
    f32 rawY;
    int fxStage;
    int valid;
} sCase06Root[16];

extern int Port_Case06Support(const f32 *pos, f32 referenceY, f32 *floorY, int *object);
extern int Port_LocalCinematicsEnabled(void);

void Port_Case06BlendPhase(int object, unsigned int frame, int technique, int phase, int attacker) {
    if (Port_LocalCinematicsEnabled() && (u32)object < 16 && sCase06Root[object].valid &&
        frame - sCase06Root[object].frame <= 1 &&
        sCase06Root[object].until != frame + 18) {
        sCase06Root[object].until = frame + 18;
        sCase06Root[object].fxStage = 0;
        sCase06Root[object].technique = technique;
        sCase06Root[object].phase = phase;
        if (phase <= 1) {
            f32 floorY;
            const f32 *pos = sCase06Root[object].pos;
            sCase06Root[object].landing = 0;
            sCase06Root[object].rising = 0;
            sCase06Root[object].followingDown = 0;
            sCase06Root[object].supportObject = -1;
            sCase06Root[object].impactAt = 0;
            sCase06Root[object].launchClearance = -1.f;
            if (technique == 698 && attacker && Port_Case06Support(pos, pos[1], &floorY, NULL))
                sCase06Root[object].launchClearance = floorY - pos[1];
        }
    }
}

void Port_Case06TurlesFloorImpact(unsigned int frame) {
    int object;
    for (object = 0; object < 16; object++) {
        if (sCase06Root[object].technique == 698 && sCase06Root[object].phase == 4 &&
            frame - sCase06Root[object].frame <= 1 && !sCase06Root[object].impactAt)
            sCase06Root[object].impactAt = frame;
    }
}

int Port_Case06TurlesBodyContact(int object) {
    extern BtlMgrChr *BtlChar_FindByObjId(s32);
    BtlMgrChr *chr;
    int action, stage;
    if ((u32)object >= 16 || sCase06Root[object].technique != 698 ||
        !Port_LocalCinematicsEnabled())
        return 0;
    stage = Battle_GetStage();
    if (stage != 1 && stage != 5 && stage != 10)
        return 0;
    chr = BtlChar_FindByObjId(object);
    if (!chr)
        return 0;
    action = BtlAct_GetCurrent(chr);
    return action >= 0x12D && action <= 0x12F;
}

static void case06_continue_turles_height(BtlMgrChr *chr, int object, int action, f32 *pos) {
    extern unsigned int gGsFrame;
    extern void Port_Dbg3(const char *, int, int, int, int);
    const int phase = sCase06Root[object].phase;
    const f32 previous = sCase06Root[object].pos[1];
    const f32 raw = pos[1];
    f32 floorY;
    int supportObject;
    if (!Port_Case06Support(pos, raw < previous ? raw : previous, &floorY, &supportObject)) {
        sCase06Root[object].landing = 0;
        return;
    }
    if (action >= 0x139 && action <= 0x13B && phase >= 2) {
        if (!sCase06Root[object].landing && phase == 2 && raw > previous + 2.f) {
            sCase06Root[object].landing = 1;
            Port_Dbg3("case06 continuous descent frame object y100 floor100",
                      gGsFrame, object, (int)(raw * 100.f), (int)(floorY * 100.f));
        }
        if (sCase06Root[object].landing) {
            const f32 change = raw - sCase06Root[object].rawY;
            if (sCase06Root[object].impactAt && gGsFrame > sCase06Root[object].impactAt) {
                /* Keep the remate's upward impulse relative to the actual landing position. */
                pos[1] = previous + (change < -18.f ? -18.f : change);
            } else if (raw < previous) {
                pos[1] = previous;
            }
            if (pos[1] > floorY)
                pos[1] = floorY;
        }
    }
    if (action >= 0x12D && action <= 0x12F && phase >= 2) {
        const f32 launchClearance = sCase06Root[object].launchClearance;
        f32 goalY = floorY;
        int followsFall = 0;
        if (!sCase06Root[object].followingDown && (launchClearance > 8.f || phase == 4)) {
            BtlMgrChr *target = BtlChar_Get(BtlOpp_GetPlayer(chr));
            if (target && target != chr) {
                const f32 *targetPos = (const f32 *)BtlChar_GetPos(target);
                const f32 dx = targetPos[0] - pos[0];
                const f32 dz = targetPos[2] - pos[2];
                const int targetId = target->objId;
                f32 targetFloor;
                if ((u32)targetId < 16 && dx * dx + dz * dz <= 120.f * 120.f &&
                    (phase == 4 || (sCase06Root[targetId].technique == 698 &&
                                    sCase06Root[targetId].landing)) &&
                    Port_Case06Support(targetPos, targetPos[1], &targetFloor, NULL)) {
                    const f32 clearance = targetFloor - targetPos[1];
                    if (clearance >= -2.f && clearance <= 48.f) {
                        sCase06Root[object].followingDown = 1;
                        Port_Dbg3("case06 follows target down frame actor y100 floor100",
                                  gGsFrame, object, (int)(previous * 100.f), (int)(floorY * 100.f));
                    } else if (clearance > 48.f && launchClearance > 8.f && phase < 4) {
                        /* Advance alongside the fall before the next authored hit. */
                        goalY = targetPos[1] - 6.f;
                        followsFall = 1;
                    }
                }
            }
        }
        if (sCase06Root[object].supportObject != supportObject) {
            sCase06Root[object].supportObject = supportObject;
            Port_Dbg3("case06 caster support frame object surfaceY100 prop",
                      gGsFrame, object, (int)(floorY * 100.f), supportObject);
        }
        if (sCase06Root[object].followingDown ||
            (phase == 4 && launchClearance >= 0.f && launchClearance <= 8.f)) {
            extern int Port_Case06BreakSupport(const f32 *, f32, f32, int);
            /* Approach the floor over several frames and follow the crater as it forms. */
            pos[1] = previous + 6.f;
            if (supportObject >= 0 && pos[1] >= floorY &&
                Port_Case06BreakSupport(pos, previous, pos[1], supportObject) &&
                !Port_Case06Support(pos, previous, &floorY, NULL))
                floorY = previous;
            if (pos[1] > floorY)
                pos[1] = floorY;
            if (pos[1] == floorY && (previous < floorY - .1f || previous > floorY + .1f))
                Port_Dbg3("case06 attacker support frame object floor100 previous100",
                          gGsFrame, object, (int)(floorY * 100.f), (int)(previous * 100.f));
        } else if (followsFall) {
            pos[1] = previous;
            if (goalY > previous)
                pos[1] = goalY < previous + 8.f ? goalY : previous + 8.f;
            if (pos[1] > floorY)
                pos[1] = floorY;
        } else if (launchClearance > 8.f) {
            /* The victim's corrected fall no longer pulls an airborne caster down with it. */
            const f32 limit = floorY - .90f * launchClearance;
            if (pos[1] > limit) {
                if (previous > limit + 6.f)
                    pos[1] = previous - 6.f;
                else
                    pos[1] = limit;
            }
            if (pos[1] > previous + 12.f)
                pos[1] = previous + 12.f;
        }
    }
    sCase06Root[object].rawY = raw;
}

static void case06_show_fast_step(int object, unsigned int frame, int accelerated) {
    extern s32 Port_EftShotFx_StartCinematic(s32, u8);
    extern void Port_Dbg3(const char *, int, int, int, int);
    if (sCase06Root[object].technique != 698)
        return;
    if (accelerated && sCase06Root[object].fxStage == 0) {
        if (Port_EftShotFx_StartCinematic(object, 0)) {
            sCase06Root[object].fxStage = 1;
            sCase06Root[object].fxAt = frame;
            Port_Dbg3("case06 native vanish frame object kind accelerated", frame, object, 0, accelerated);
        }
    } else if (sCase06Root[object].fxStage == 1) {
        unsigned int age = frame - sCase06Root[object].fxAt;
        if (age >= 4 && (!accelerated || age >= 8) && Port_EftShotFx_StartCinematic(object, 1)) {
            sCase06Root[object].fxStage = 2;
            Port_Dbg3("case06 native vanish frame object kind accelerated", frame, object, 1, accelerated);
        }
    }
}

static void case06_update_phase_root(BtlMgrChr *chr) {
    extern unsigned int gGsFrame;
    extern f32 sqrtf(f32);
    const int object = chr->objId;
    f32 *pos;
    int axis;
    if (!Port_LocalCinematicsEnabled() || (u32)object >= 16)
        return;
    pos = (f32 *)BtlChar_GetPos(chr);
    if (sCase06Root[object].valid && gGsFrame - sCase06Root[object].frame <= 1 &&
        sCase06Root[object].until >= gGsFrame) {
        f32 delta[3];
        f32 length2 = 0.f;
        int action = BtlAct_GetCurrent(chr);
        if ((action >= 0x12D && action <= 0x12F) || (action >= 0x139 && action <= 0x13B)) {
            for (axis = 0; axis < 3; axis++) {
                delta[axis] = pos[axis] - sCase06Root[object].pos[axis];
                length2 += delta[axis] * delta[axis];
            }
            /* Visual effect from direction + Circle. Do not run that action or hide the victim. */
            if (action >= 0x12D && action <= 0x12F)
                case06_show_fast_step(object, gGsFrame, length2 > 324.f);
            if (length2 > 324.f) {
                const f32 rate = 18.f / sqrtf(length2);
                for (axis = 0; axis < 3; axis++)
                    pos[axis] = sCase06Root[object].pos[axis] + delta[axis] * rate;
            }
        } else {
            sCase06Root[object].until = 0;
        }
    }
    if (sCase06Root[object].technique == 616 &&
        gGsFrame - sCase06Root[object].frame <= 1) {
        const int action = BtlAct_GetCurrent(chr);
        if (action >= 0x139 && action <= 0x13B) {
            const f32 previous = sCase06Root[object].pos[1];
            if (pos[1] < previous - 2.f)
                sCase06Root[object].rising = 1;
            if (sCase06Root[object].rising && pos[1] > previous)
                pos[1] = previous;
        } else if (action >= 0x12D && action <= 0x12F) {
            f32 floorY;
            /* The lift belongs to the defender. The hold node can push the caster up
               when the defender's clip comes back to a lower reference. */
            pos[1] = sCase06Root[object].pos[1];
            if (Port_Case06Support(pos, pos[1], &floorY, NULL) && pos[1] > floorY)
                pos[1] = floorY;
        } else {
            sCase06Root[object].technique = 0;
        }
    }
    if (sCase06Root[object].technique == 698 &&
        gGsFrame - sCase06Root[object].frame <= 1 &&
        (Battle_GetStage() == 1 || Battle_GetStage() == 5 || Battle_GetStage() == 10)) {
        const int action = BtlAct_GetCurrent(chr);
        if ((action >= 0x12D && action <= 0x12F) || (action >= 0x139 && action <= 0x13B))
            case06_continue_turles_height(chr, object, action, pos);
        else
            sCase06Root[object].technique = 0;
    }
    for (axis = 0; axis < 3; axis++)
        sCase06Root[object].pos[axis] = pos[axis];
    sCase06Root[object].frame = gGsFrame;
    sCase06Root[object].valid = 1;
}
#endif

void BtlChar_UpdateStage9(BtlMgrChr *chr) {
    BtlMgrObj *obj = BtlChar_GetObj(chr);

    if (!BtlChar_IsFrozen(chr)) {
        BtlChar_SetStage(chr, BTL_CHR_STAGE_9);
#ifdef PORT
        /* A staged/held actor has not run Stage8's ground query at its new
           location. Do not snap it onto the cached floor of its old location. */
        {extern int Port_StoryScenePlacementOwned(int);
         if(!Port_StoryScenePlacementOwned(chr->side))BtlColl_UpdateGround(chr);}
#else
        BtlColl_UpdateGround(chr);
#endif
        { /* Restore authored roots after every native ground/placement writer. */
#ifdef PORT
          extern void Port_StoryRestoreEndingPlacement(int);Port_StoryRestoreEndingPlacement(chr->side);
#endif
        }
#ifdef PORT
        case06_update_phase_root(chr);
#endif
        BtlChar_PoseToObj(chr, 0);
        BtlObjPose_CalcMatrices(obj);
    }
}

/* Phase 4 body 6: the fighter's own camera, then the object's final placement. */
void BtlChar_UpdateCamera(BtlMgrChr *chr) {
    BtlMgrObj *obj = BtlChar_GetObj(chr);

    if (!BtlChar_IsFrozen(chr)) {
        ChrCam_StartCut(chr);
        ChrCam_UpdateDemo(chr);
#ifdef PORT
        {
            /* (more than two fighters: the player's camera looks at the chosen enemy, btl_char_flag_opp.c) */
            extern s32 gPortCamOf;
            gPortCamOf = chr->side;
            ChrCam_UpdateInput(chr);
            gPortCamOf = -1;
        }
#else
        ChrCam_UpdateInput(chr);
#endif
        BtlObj_SetMoveVec(obj, BtlChar_GetPos(chr)->unk30);
        BtlObj_UpdateChains(obj);
        BtlChar_UpdateHead(chr);
        BtlObjPose_CalcMatrices(obj);
#ifdef PORT
        {extern void Port_StoryFxFrame(int);Port_StoryFxFrame(chr->side);}
#endif
        BtlFx_UpdateAll(chr);
        BtlObjHit_BuildVolumes(obj);
    }
}

/* Phase 4 body 7 (stage 10). */
void BtlChar_UpdateStage10(BtlMgrChr *chr) {
    if (!BtlChar_IsFrozen(chr)) {
        BtlChar_SetStage(chr, BTL_CHR_STAGE_10);
        BtlPartner_UpdateEvents(chr);
        BtlFx_UpdateAfterHits(chr);
    }
}

/* Phase 5 body: after the effect scene: low-health state and the vector pushed onto the opponent. */
void BtlChar_PostScene(BtlMgrChr *chr) {
    BtlMgrChr *opp;

    if (BtlChar_IsFrozen(chr)) {
        return;
    }
    BtlChar_ObjToPose(chr);
#ifdef PORT
    {
        extern s32 gPortCamOf;
        gPortCamOf = chr->side;
        ChrCam_Update(chr);
        gPortCamOf = -1;
    }
#else
    ChrCam_Update(chr);
#endif
    BtlFx_UpdatePostScene(chr);
    if (BtlMember_GetActiveGauge(chr)->health < 10000) {
        BtlMember_GetActiveGauge(chr)->lowHealth = 1;
        if (!(BtlParam_GetUnk0(chr) & 0x80) && chr->unkE14 <= 0 && chr->unkE18 <= 0 && !BtlChar_TestFlag(chr, 6)) {
            BtlMember_GetActiveGauge(chr)->lowHealthIdle = 1;
        } else {
            BtlMember_GetActiveGauge(chr)->lowHealthIdle = 0;
        }
    } else {
        BtlMember_GetActiveGauge(chr)->lowHealthIdle = 0;
        BtlMember_GetActiveGauge(chr)->lowHealth = 0;
    }
    opp = BtlChar_Get(BtlOpp_GetPlayer(chr));
    if (BtlChar_TestFlag(chr, 0x97)) {
        if (!BtlChar_TestFlag(chr, 0x30)) {
            BtlChar_GetSnapDelta(chr, opp->unkF30, 1, 4);
        } else {
            Vec4_SetZero(opp->unkF30);
        }
    } else {
        Vec4_SetZero(opp->unkF30);
    }
}

/* Phase 6 body 1: late per-fighter updates and the status-table penalty while gauge.unk30 is on. */
void BtlChar_UpdateLate(BtlMgrChr *chr) {
    BtlMgrObj *obj = BtlChar_GetObj(chr);

    if (BtlChar_IsFrozen(chr)) {
        return;
    }
    BtlFx_UpdateLate(chr);
    BtlChar_StopVoiceOnFlag(chr);
    BtlCharSnd_PlayTechSounds(chr);
    BtlMove_UpdateAnimVoice(chr);
    BtlStat_ClearFrameMods(chr);
    if (BtlChar_TestMemberUnk70(chr)) {
        OBJ_WORD_18028(obj) = 1;
        BtlStat_SetFrameMod(chr, 0, -10, 1);
        BtlStat_SetFrameMod(chr, 1, -10, 1);
        BtlStat_SetFrameMod(chr, 2, -10, 1);
        BtlStat_SetFrameMod(chr, 3, -10, 1);
    } else {
        OBJ_WORD_18028(obj) = 0;
    }
}

/* Phase 6 body 2 (stages 11, 12): final pose vectors and the frame's battle events. */
void BtlChar_EndFrame(BtlMgrChr *chr) {
    BtlMgrPose *pose = BtlChar_GetPos(chr);

    if (BtlChar_IsFrozen(chr)) {
        return;
    }
#ifdef PORT
    Port_FusionCombatTrace(chr,"tick");
#endif
    BtlChar_SetStage(chr, BTL_CHR_STAGE_EVENTS);
    if (!BtlChar_TestFlag(chr, 0x24)) {
        BtlChar_GetSnapDelta(chr, pose->unk30, 0, 1);
        BtlChar_GetMoveSince(chr, pose->unk40, 0);
    } else {
        Vec4_SetZero(pose->unk30);
        Vec4_SetZero(pose->unk40);
    }
    BtlChar_RaiseEvents(chr);
    BtlChar_UpdateVibration(chr);
    BtlChar_SetStage(chr, BTL_CHR_STAGE_END);
}

/* Allocates the roster for `count` fighters and resets it. */
void BtlChar_AllocAll(s32 count) {
    gBtlChars = Heap_Alloc(sizeof(BtlCharMgr), 0x20, 0, HEAP_ANY);
    memset(gBtlChars, 0, sizeof(BtlCharMgr));
    gBtlChars->chars = Heap_Alloc(count * 0x1600, 0x20, 0, HEAP_ANY);
    memset(gBtlChars->chars, 0, count * 0x1600);
    gBtlChars->unk8 = Heap_Alloc(count * 0x34, 0x20, 0, HEAP_ANY);
    memset(gBtlChars->unk8, 0, count * 0x34);
    gBtlChars->unkC = Heap_Alloc(count * 0x34, 0x20, 0, HEAP_ANY);
    memset(gBtlChars->unkC, 0, count * 0x34);
    gBtlChars->count = count;
    gBtlChars->tbl[0] = FILE_TABLE(gCommonRes->data[0], 3);
    gBtlChars->tbl[1] = FILE_TABLE(gCommonRes->data[0], 5);
    gBtlChars->tbl[2] = FILE_TABLE(gCommonRes->data[0], 6);
    gBtlChars->tbl[3] = FILE_TABLE(gCommonRes->data[0], 7);
    gBtlChars->tbl[4] = FILE_TABLE(gCommonRes->data[0], 8);
    gBtlChars->tbl[5] = FILE_TABLE(gCommonRes->data[0], 9);
#ifdef PORT
    { extern void Port_InitMemberStats(void **tbl4_out, void *origTbl4, int origCount);
      Port_InitMemberStats((void **)&gBtlChars->tbl[4], gBtlChars->tbl[4], ((u8*)gBtlChars->tbl[5]-(u8*)gBtlChars->tbl[4])/16); }
    { extern int *Port_Beta8MultiverseGaugeRows(int*,int);
      extern int Port_IsBeta25(void);
      if (!Port_IsBeta25()) {
          gBtlChars->tbl[4] = Port_Beta8MultiverseGaugeRows((int*)gBtlChars->tbl[4], 2048); /* the whole table: with 1024 everybody from 330 on fought with the bars of Goku (Fin) */
      }
    }
#endif
    BtlChar_ResetAll();
    BtlCharSnd_Init();
}

/* Frees the roster. */
void BtlChar_FreeAll(void) {
#ifdef PORT
    {extern void Port_StorySbcReleaseRetained(void);Port_StorySbcReleaseRetained();}
#endif
    Heap_Free(gBtlChars->unkC);
    Heap_Free(gBtlChars->unk8);
    Heap_Free(gBtlChars->chars);
    Heap_Free(gBtlChars);
    gBtlChars = NULL;
}

/* Returns pointer to common table [0..5] stored in gBtlChars safely on 32/64-bit architectures. */
void *BtlChar_GetTable(s32 idx) {
    if (gBtlChars == NULL || idx < 0 || idx >= 6) {
        return NULL;
    }
    return gBtlChars->tbl[idx];
}

/* Zeroes the manager's state and every fighter, then sets each fighter up from the battle setup. */
void BtlChar_ResetAll(void) {
#ifdef PORT
    {extern void Port_StorySbcReleaseRetained(void);Port_StorySbcReleaseRetained();}
    { extern void Port_FusionClockReset(void),Port_ExtraRoundReset(void);Port_FusionClockReset();Port_ExtraRoundReset();{extern void Port_TakeoverReset(void);Port_TakeoverReset();{extern void Port_TrainingHealthReset(void);Port_TrainingHealthReset();}}{extern void Port_AssistReset(void);Port_AssistReset();}{extern void Port_ReviveReset(void);Port_ReviveReset();{extern void Port_CpuTacticsReset(void);Port_CpuTacticsReset();{extern void Port_FormExhaustionReset(void);Port_FormExhaustionReset();}}} }
#endif
    s32 i;
    BtlMgrChr *chr;
    s32 pad;

    for (i = 0; i < BtlChar_GetCount(); i++) {
        BtlPartner_Release(BtlChar_Get(i));
    }
#ifdef PORT
    {extern void Port_ScenarioRoundReset(void),Port_StoryCombatReset(void);Port_ScenarioRoundReset();Port_StoryCombatReset();}
#endif
    gBtlChars->frame = 0;
    gBtlChars->unk18 = 0;
    gBtlChars->flags = 0;
    gBtlChars->unk1C = 0;
    memset(gBtlChars->unkA0, 0, 0x90);
    memset(gBtlChars->unk138, 0, 0x140);
    memset(gBtlChars->unk40, 0, 0x60);
    gBtlChars->unk130 = 0;
    memset(gBtlChars->chars, 0, BtlChar_GetCount() * 0x1600);
    BtlChange_Reset();
    BtlReplay_ResetViewer();
    for (i = 0; i < BtlChar_GetCount(); i++) {
        chr = BtlChar_Get(i);
        chr->side = i;
        pad = BattleSide_GetPad(i);
        chr->index = i;
        chr->pad = pad;
#ifdef PORT
        if (i >= 2) {
            /* The experiment's third fighter. The second number of a fighter is the VIEW it belongs to (the
               screen's half in split screen; the screen filters, the radial blur and the like are kept per
               view, two of them): it has no view of its own and is given its side's. */
            extern int Port_FightPad(int k);
            chr->index = 1;
            if (Port_FightPad(i - 2) >= 0) {
                chr->pad = Port_FightPad(i - 2); /* (a player's: its controller) */
            }
        }
#endif
        BtlChar_BindObject(chr);
        BtlChar_Reset(chr);
#ifdef PORT
        {extern int Port_ScenarioWeak(int);extern void Port_ScenarioObserve(int,int);BtlMgrGauge*g=BtlMember_GetActiveGauge(chr);
         if(Port_ScenarioWeak(i))g->health=g->healthMax<25000?g->healthMax:25000;
         /* Dragon History story tune + difficulty (mod_story.h stTunes / stDifficulty): max HP (rounded to 1,000, at
            least 10,000, full health), attack and technique levels (the boss buff's slots 1, 5, 6) and defence
            (slot 2), kept in -20..40. Applied to this reset's fresh values, so a retry never compounds. */
         {extern int Port_StoryTune(int,int*,int*,int*);int hp,atk,def,j;
          if(Port_StoryTune(i,&hp,&atk,&def)){static const int slot[]={1,5,6};BtlMgrMember*mm=BtlMember_GetActive(chr);long long v=(long long)g->healthMax*hp/100;
           v=(v+500)/1000*1000;if(v<10000)v=10000;if(v>2000000000)v=2000000000;g->healthMax=(int)v;g->health=(int)v;
           for(j=0;j<3;j++){int b=mm->bonus[slot[j]]+atk;{extern int Port_StoryChapter(void);if(Port_StoryChapter()>=0)b=atk;}mm->bonus[slot[j]]=b<-20?-20:b>40?40:b;}
           {int b=mm->bonus[2]+def;{extern int Port_StoryChapter(void);if(Port_StoryChapter()>=0)b=def;}mm->bonus[2]=b<-20?-20:b>40?40:b;}
           fprintf(stderr,"bt3: story tune actor %d health %d attack %+d defence %+d\n",i,g->healthMax,atk,def);}}
         {extern int Port_ScenarioBossBuff(int);if(Port_ScenarioBossBuff(i)){static const int slots[]={1,2,5,6};BtlMgrMember*m=BtlMember_GetActive(chr);int j;for(j=0;j<4;j++){int value=m->bonus[slots[j]]+10;m->bonus[slots[j]]=value>40?40:value;}fprintf(stderr,"bt3: Scenario Cell boss HP%d/%d, attack/defence/techniques +10 native levels\n",g->health,g->healthMax);}}
         Port_ScenarioObserve(i,BtlMember_GetActive(chr)->chara);}
#endif
    }
}

/* Loader callback: a side's new character model is ready. */
void BtlChars_OnModelLoaded(s32 side) {
    BtlMgrChr *chr = BtlChar_Get(side);

    if (chr != NULL) {
        BtlChar_OnModelLoaded(chr);
#ifdef PORT
        /* Only after the native loader actually bound the files may a retired/parked
           Story owner's request finish. Its model remains hidden/removed. */
        {extern s32 Port_StoryRetired(s32),Port_StorySceneParked(s32);extern void BtlChange_SetDone(s32);
         if(Port_StoryRetired(side)||Port_StorySceneParked(side))BtlChange_SetDone(side);}
        {extern void Port_StrandLoaded(s32);Port_StrandLoaded(side);}
#endif
    }
}

/* Loader callback: a new stage is ready. */
void BtlChars_OnStageLoaded(void) {
    s32 i;

    for (i = 0; i < BtlChar_GetCount(); i++) {
        BtlChar_OnStageLoaded(BtlChar_Get(i));
    }
}

/* Phase 2: samples the pads into every fighter's input record. */
void BtlChars_SampleInput(void) {
    s32 i;

    if (Battle_GetWork()->flags & BATTLE_FLAG_PAUSE) {
        return;
    }
    if (Battle_GetWork()->flags & BATTLE_FLAG_LOADING) {
        return;
    }
    for (i = 0; i < BtlChar_GetCount(); i++) {
        BtlChar_SampleInput(BtlChar_Get(i));
    }
}

/* Phase 1: resets the roster the first frame the sequence reaches Ready or Fight; returns 1 when it did. */
s32 BtlChars_CheckStart(void) {
    s32 ret = 0;

    if (BtlSeq_GetState() == 2 || BtlSeq_GetState() == 3) {
        if (!(gBtlChars->flags & BTL_CHARS_STARTED)) {
            if (Battle_GetMode() != 1) {
#ifdef PORT
                /* Like native History, an authored opening may already have changed
                   the actual cast/form. Do not reset it back to the duel draft. */
                extern int Port_StoryActive(void);extern unsigned Port_StoryEvents(void);
                if(!(Port_StoryActive()&&Port_StoryEvents()!=0))
#endif
                {BtlChar_ResetAll();ret=1;}
            }
        }
        gBtlChars->flags |= BTL_CHARS_STARTED;
    }
    return ret;
}

/* Phase 3: frame counter, round reset, hit-stop, then input and per-frame clears for every fighter. */
void BtlChars_UpdateInput(void) {
    s32 i;

    if (Battle_GetWork()->flags & BATTLE_FLAG_PAUSE) {
        return;
    }
    if (Battle_GetWork()->flags & BATTLE_FLAG_LOADING) {
        BtlChars_ClearObjFlag2();
        return;
    }
    if ((gBtlChars->flags & BTL_CHARS_STARTED) && !BtlChars_IsTimeStopped()) {
        gBtlChars->frame++;
        gBtlChars->frame &= 0x3FFFFFFF;
        gBtlChars->unk1C = BtlUtil_Max(gBtlChars->unk1C - 1, 0);
    }
#ifdef PORT
    else if (gBtlChars->flags & BTL_CHARS_STARTED) { /* round 193: the frame count is the others' clock */
        extern s32 Port_TimeGoesOn(void);
        if (Port_TimeGoesOn()) gBtlChars->frame = (gBtlChars->frame + 1) & 0x3FFFFFFF;
    }
#endif
    BtlChars_CheckRoundReset();
    BtlChars_UpdateFreeze();
#ifdef PORT
    {extern void TimeStep(int);TimeStep(BtlChars_IsTimeStopped());} /* round 196 */
#endif
    BtlCharSnd_ClearRequests();
    for (i = 0; i < BtlChar_GetCount(); i++) {
        BtlChar_BeginFrame(BtlChar_Get(i));
    }
    BtlChars_Snapshot(0);
    BtlChars_UpdateSightFlag();
    for (i = 0; i < BtlChar_GetCount(); i++) {
        BtlChar_UpdateSeqFlags(BtlChar_Get(i));
    }
}

/* Phase 4: the simulation proper, as seven passes over the roster. */
#ifdef PORT
extern void Port_UpdateTarget(void); /* btl_char_flag_opp.c: the third-fighter experiment, player 1's target */
/* (for the code that tests fighter against fighter: the object of roster entry i, -1 past the roster) */
s32 Port_FighterObjId(s32 i) {
    return i >= 0 && i < BtlChar_GetCount() ? BtlChar_Get(i)->objId : -1;
}
#endif

#ifdef PORT
#include "place_r133.h"
/* Round 133f: a fighter whose place stops being a number goes back to its last good one (before, both ended in opposite
   corners of the map and the fight went on without them ever meeting). */
static BtlMgrPose sPortGoodPose[16];
static u8 sPortGoodPoseSet[16];

static int Port_KeepPlace(BtlMgrChr *c, s32 i) {
    f32 *at = (f32 *)BtlChar_GetPos(c);
    int k;

    if ((u32)i >= 16) return 0;
    if (place_pose_ok(at)) {
        sPortGoodPose[i] = *(BtlMgrPose *)at;
        sPortGoodPoseSet[i] = 1;
        return 0;
    }
    if (!sPortGoodPoseSet[i]) return 0;
    *(BtlMgrPose *)at = sPortGoodPose[i];
    for (k = 12; k < 32; k++) at[k] = 0.0f; /* its movements and impulse */
    at[38] = at[39] = 0.0f;                 /* its speeds */
    return 1;
}
#endif

void BtlChars_UpdateMain(void) {
    s32 i;

#ifdef PORT
    Port_UpdateTarget();
    {
        /* (the experiment's tool, BT3_HEAPCHK: what each fighter is doing, every five seconds) */
        extern void Port_Dbg3(const char *what, int a, int b, int c, int d);
        extern s32 BtlAct_GetCurrent(BtlMgrChr *chr);
        extern s32 BtlAnim_GetId(BtlMgrChr *chr);
        extern s32 BtlAct_GetPrev(BtlMgrChr *chr);
        extern s32 gPortTarget[];
        static s32 n;
        static s32 lost;
        for (i = 0; i < BtlChar_GetCount(); i++) { /* (a place far off the map, or not a number: said once a fighter) */
            BtlMgrChr *c = BtlChar_Get(i);
            f32 *at = (f32 *)BtlChar_GetPos(c);
            if (!(lost & (1 << i)) && !(at[0] > -1.0e6f && at[0] < 1.0e6f && at[1] > -1.0e6f && at[1] < 1.0e6f && at[2] > -1.0e6f && at[2] < 1.0e6f)) {
                lost |= 1 << i;
                Port_Dbg3("a fighter's place is not on the map: fighter / action / its target / that one's action", i, BtlAct_GetCurrent(c),
                          gPortTarget[i], BtlAct_GetCurrent(BtlChar_Get(gPortTarget[i])));
                Port_Dbg3("... frame / its animation / previous action / -", n, BtlAnim_GetId(c), BtlAct_GetPrev(c), 0);
            }
            if (Port_KeepPlace(c, i)) {
                static int said;
                if (said++ < 60) Port_Dbg3("a fighter without a place goes back to its last one: fighter / action / animation / -", i, BtlAct_GetCurrent(c), BtlAnim_GetId(c), 0);
            }
        }
        if (++n % 150 == 0) {
            for (i = 0; i < BtlChar_GetCount(); i++) {
                BtlMgrChr *c = BtlChar_Get(i);
                Port_Dbg3("fighter / action / animation / frozen", i, BtlAct_GetCurrent(c), BtlAnim_GetId(c), BtlChar_IsFrozen(c));
                {static int probe=-1;extern char*getenv(const char*);if(probe<0)probe=getenv("BT3_STORY_WAVE_PROBE")!=0;
                 if(probe){int f,mask=0;BtlMgrMember*m=BtlMember_GetActive(c);
                  const int bits[]={3,0x42,0x43,0x44,0x45,0x46,0x128,0xFA,0xFB};
                  for(f=0;f<9;f++)if(BtlChar_TestFlag(c,bits[f]))mask|=1<<f;
                  Port_Dbg3("story wave flags/hp/target",i,mask,m?m->gauge.health:-1,gPortTarget[i]);}}

            }
            Port_Dbg3("targets of 0, 1, 2 / time stopped", gPortTarget[0], gPortTarget[1], gPortTarget[2], BtlChars_IsTimeStopped());
            Port_Dbg3("fighters / the battle's flags / the sequence's state / -", BtlChar_GetCount(), (s32)Battle_GetWork()->flags, BtlSeq_GetState(), 0);
            {
                extern int Port_HeapFree(int *largest); /* port/src/plat_stub.c */
                s32 largest = 0;
                s32 all = Port_HeapFree(&largest);
                Port_Dbg3("the heap: fighters / free in all, bytes / the largest free block", BtlChar_GetCount(), all, largest, 0);
            }
        }
    }
    {
        /* (the experiment's tool, BT3_THIRD_DAMAGED=<frame>: at that frame of the fight the third fighter is told
           it was hit by a finishing technique, as the effect scene tells a fighter: action 0x104, which loads
           the damaged costume if it does not wear it. For showing that model change in a run without a window.) */
        extern int Port_ThirdDamagedDue(int frame); /* port/src/plat_stub.c: 1 once, when the frame has come */
        extern s32 BtlChar_FrameMod(s32 n);
        extern int Port_DamagedWho(void); /* (BT3_DAMAGED_WHO=<fighter>: another one than the third) */
        if (BtlChar_GetCount() > Port_DamagedWho() && Port_ThirdDamagedDue(BtlChar_FrameMod(0x7FFFFFFF))) {
            BtlChar_SetHeldFlag(BtlChar_Get(Port_DamagedWho()), 0xAB);
        }
    }
#endif
    if (Battle_GetWork()->flags & BATTLE_FLAG_PAUSE) {
        return;
    }
    if (Battle_GetWork()->flags & BATTLE_FLAG_LOADING) {
        return;
    }
    for (i = 0; i < BtlChar_GetCount(); i++) {
#ifdef PORT
        {extern int Port_FinishHold(int);if(Port_FinishHold(i))continue;} /* round 200 */
#endif
        BtlChar_UpdateMotion(BtlChar_Get(i));
    }
    for (i = 0; i < BtlChar_GetCount(); i++) {
        BtlChar_UpdateStage6(BtlChar_Get(i));
    }
    BtlChars_UpdateHold();
    BtlChars_Snapshot(1);
    for (i = 0; i < BtlChar_GetCount(); i++) {
        BtlChar_UpdateStage7(BtlChar_Get(i));
    }
    BtlChars_Snapshot(2);
    for (i = 0; i < BtlChar_GetCount(); i++) {
        BtlChar_UpdateStage8(BtlChar_Get(i));
    }
    BtlChars_Snapshot(3);
    for (i = 0; i < BtlChar_GetCount(); i++) {
        BtlChar_UpdateStage9(BtlChar_Get(i));
    }
    BtlChars_Snapshot(4);
    for (i = 0; i < BtlChar_GetCount(); i++) {
        BtlChar_UpdateCamera(BtlChar_Get(i));
    }
#ifdef PORT
    {extern void Port_StoryFinalizePairs(void);Port_StoryFinalizePairs();}
#endif
    BtlReplay_UpdateViewer();
    BtlFx_UpdateRoster();
    BtlMembers_UpdateQueuedDamage();
#ifdef PORT
    {extern int TimeContact(void);if(!TimeContact())BtlChars_UpdateCollision();} /* round 196 */
#else
    BtlChars_UpdateCollision();
#endif
    for (i = 0; i < BtlChar_GetCount(); i++) {
        BtlChar_UpdateStage10(BtlChar_Get(i));
    }
    BtlClash_Update();
#ifdef PORT
    {
        /* A fusion merged one of the port's extra allies away: keep it hidden (a knock-out change would show
           its model again) and out of the camera. */
        extern void Port_ExtraConsumedUpdate(void);
        Port_ExtraConsumedUpdate();
        { extern void Port_FusionClockTick(void),Port_FusionControlsTick(void);Port_FusionClockTick();Port_FusionControlsTick();{extern void Port_FusionConsentTick(void);Port_FusionConsentTick();}{extern void Port_ReviveTick(void);Port_ReviveTick();{extern void Port_CpuTacticsTick(void);Port_CpuTacticsTick();{extern void Port_AssistTick(void);Port_AssistTick();{extern void Port_TeamChaseTick(void),Port_CpuReviveTick(void);Port_TeamChaseTick();Port_CpuReviveTick();{extern void Port_FollowTick(void);Port_FollowTick();}}{extern void Port_TrainingHealthTick(void);Port_TrainingHealthTick();{extern void Port_FormExhaustionTick(void);Port_FormExhaustionTick();}}}}} }
    }
#endif
}

/* Phase 5: per-fighter pass after the effect scene. */
void BtlChars_PostScene(void) {
    s32 i;

    if (Battle_GetWork()->flags & BATTLE_FLAG_PAUSE) {
        return;
    }
    if (Battle_GetWork()->flags & BATTLE_FLAG_LOADING) {
        return;
    }
    for (i = 0; i < BtlChar_GetCount(); i++) {
        BtlChar_PostScene(BtlChar_Get(i));
    }
}

/* Phase 6: late updates, object flags, queued requests and the frame's battle events. */
void BtlChars_EndFrame(void) {
    s32 i;

    if (Battle_GetWork()->flags & BATTLE_FLAG_LOADING) {
        return;
    }
    BtlChange_Update();
    if (Battle_GetWork()->flags & BATTLE_FLAG_PAUSE) {
        return;
    }
    for (i = 0; i < BtlChar_GetCount(); i++) {
        BtlChar_UpdateLate(BtlChar_Get(i));
    }
    BtlChars_UpdateObjFlag2();
    BtlCharSnd_PlayRequests();
    for (i = 0; i < BtlChar_GetCount(); i++) {
        BtlChar_EndFrame(BtlChar_Get(i));
    }
    BtlChars_Snapshot(5);
}

#ifdef PORT
s32 Port_AssistCommitPosition(s32 who,const f32*position,f32 yaw){
 BtlMgrChr*c;BtlMgrObj*obj;f32*p;s32 j;if(who<0||who>=BtlChar_GetCount())return 0;
 c=BtlChar_Get(who);if(!c||BtlChar_IsFrozen(c))return 0;obj=BtlChar_GetObj(c);if(!obj)return 0;
 for(j=0;j<3;j++)if(!(position[j]>=-1000000&&position[j]<=1000000))return 0;if(!(yaw>=-1000000&&yaw<=1000000))return 0;
 p=(f32*)BtlChar_GetPos(c);for(j=0;j<3;j++)p[j]=position[j];p[3]=1;p[5]=yaw;p[0x98/4]=p[0x9c/4]=0;
 BtlMove_ClampToStage(c);BtlChar_PoseToObj(c,0);BtlObjPose_CalcMatrices(obj);return 1;
}
#endif

#ifdef PORT
/* Two independent native reveal flashes/ripples; never takes the global
   single-transformation effect, hides other fighters or adds a camera freeze. */
/* Round 49: the Kaioken step-up shockwave (Videl (U.9)'s wave, for every Kaioken): the screen ring of the defusion
   burst, wider and faster the higher the step, and from x40 a white flash on the body. Purely visual. */
void Port_KaiokenWave(int who,int step){
 extern int BtlObjFlash_Start(BtlMgrObj*,int),ScrWarp_Spawn(int,void*,float,float,float,float,float),Port_Setting(const char*,int);
 extern void BtlCharApi_GetNodePos(int,int,void*);BtlMgrChr*c;BtlMgrObj*obj;float point[4],s,rad;int j;
 if(!Port_Setting("kaioken_wave",1)||who<0||who>=BtlChar_GetCount())return;c=BtlChar_Get(who);obj=BtlChar_GetObj(c);if(!obj)return;
 if(step>=40)BtlObjFlash_Start(obj,1);BtlCharApi_GetNodePos(c->objId,3,point);
 for(j=0;j<3;j++)if(!(point[j]>=-1000000&&point[j]<=1000000))return;
 s=step>=100?.95f:step>=40?.8f:step>=10?.65f:.5f;rad=step>=100?56.f:step>=40?46.f:step>=10?38.f:30.f;
 ScrWarp_Spawn(c->objId,point,s,step>=40?8.f:6.f,rad,8.f,.15f);
}
void Port_DefusionBurst(int who){
 extern int BtlObjFlash_Start(BtlMgrObj*,int),ScrWarp_Spawn(int,void*,float,float,float,float,float);
 extern void BtlCharApi_GetNodePos(int,int,void*);BtlMgrChr*c;BtlMgrObj*obj;float point[4];int j;
 if(who<0||who>=BtlChar_GetCount())return;c=BtlChar_Get(who);obj=BtlChar_GetObj(c);if(!obj)return;
 BtlObjFlash_Start(obj,1);BtlCharApi_GetNodePos(c->objId,3,point);
 for(j=0;j<3;j++)if(!(point[j]>=-1000000&&point[j]<=1000000))return;
 ScrWarp_Spawn(c->objId,point,.55f,6.f,32.f,8.f,.15f);
}
#endif

#ifdef PORT
/* Sample the leader's native QTE strike phase, using the helper's own model. */
int Port_AssistQteSample(int objectId,int*anim,float*ratio){
 extern int Port_AssistQteLeader(int),BtlAnim_GetId(BtlMgrChr*);
 extern float BtlAnim_GetProgress(BtlMgrChr*);
 int leader=Port_AssistQteLeader(objectId),a;float p;BtlMgrChr*c;
 if(leader<0)return 0;c=BtlChar_Get(leader);a=BtlAnim_GetId(c);
 if(a!=0xF6&&a!=0x4C&&a!=0x3B&&a!=0x4F&&a!=0x40)return 0;
 p=BtlAnim_GetProgress(c);if(!(p>=0&&p<=1000000))return 0;
 *anim=a;*ratio=p>1?1:p;return 1;
}
#endif
#ifdef PORT
int Port_ScenarioActorForm(int who){BtlMgrChr*c=who>=0&&who<BtlChar_GetCount()?BtlChar_Get(who):NULL;return c?BtlMember_GetActive(c)->chara:-1;}
#endif

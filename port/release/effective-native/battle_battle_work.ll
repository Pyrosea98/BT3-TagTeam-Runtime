; ModuleID = '/tmp/bt3/src/battle/battle_work.c'
source_filename = "/tmp/bt3/src/battle/battle_work.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BattleWork = type { %struct.BattleSetup, %struct.BattleMemberPool, %struct.BattleResult, %struct.BattleEvents, i64, i32, i32 }
%struct.BattleSetup = type { [4 x i8], i32, %struct.BattleRule, %struct.BattleOption, i32, [2 x %struct.BattleSide], i32, i32 }
%struct.BattleRule = type { i32, i32, i32, i32, i32, i32, i32, i32, i32 }
%struct.BattleOption = type { i32, [2 x i32], [2 x i32], i32, [120 x i8] }
%struct.BattleSide = type { i32, [5 x %struct.BattleMember], i32, i32, i32, i32, i32, i32, %struct.BattleCharaBits, %struct.BattleForm, %struct.BattleForm, i32, i32 }
%struct.BattleMember = type { i32, i32, i32, i32, float, %struct.BattleItemSet, [8 x i32], i32, [4 x i32], i32, [2 x i32] }
%struct.BattleItemSet = type { [8 x i16] }
%struct.BattleCharaBits = type { [8 x i64] }
%struct.BattleForm = type { i32, i32, i32 }
%struct.BattleMemberPool = type { i32, i32, [50 x %struct.BattleMember] }
%struct.BattleResult = type { i32, i32, i32, i32, i64, i32, [2 x i32], [2 x i32], [2 x float], %struct.BtlClock, i32 }
%struct.BtlClock = type { i32, i16, i16, i16, i16, i16, i16 }
%struct.BattleEvents = type { i32, i32, [2 x %struct.BattleEventSet], i32, i32 }
%struct.BattleEventSet = type { [2 x i64], [2 x i64], [2 x i64] }

@gBattleWork = external global %struct.BattleWork, align 8
@gBtlScriptCommands = external global [0 x i32], align 4
@.str = private unnamed_addr constant [21 x i8] c"BT3_STORY_LOAD_TRACE\00", align 1, !dbg !0
@.str.1 = private unnamed_addr constant [37 x i8] c"story load resources complete %u ms\0A\00", align 1, !dbg !7
@gPortExtraSlot = external local_unnamed_addr global [0 x i32], align 4
@gPortExtraObj = external local_unnamed_addr global [0 x i32], align 4
@gPortExtraObjs = external local_unnamed_addr global i32, align 4

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef nonnull ptr @Battle_GetWork() local_unnamed_addr #0 !dbg !23 {
  ret ptr @gBattleWork, !dbg !199
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Battle_ClearWork() local_unnamed_addr #1 !dbg !200 {
    #dbg_value(i64 6656, !204, !DIExpression(), !207)
    #dbg_value(ptr @gBattleWork, !206, !DIExpression(), !207)
  %1 = tail call ptr @memset(ptr noundef nonnull @gBattleWork, i32 noundef 0, i32 noundef 6656) #5, !dbg !208
  tail call void @BattleSetup_Clear() #5, !dbg !209
  tail call void @BattleResult_Clear() #5, !dbg !210
  tail call void @BtlEvent_ClearAll() #5, !dbg !211
  ret void, !dbg !212
}

; Function Attrs: noimplicitfloat
declare !dbg !213 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !217 dso_local void @BattleSetup_Clear() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !219 dso_local void @BattleResult_Clear() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !221 dso_local void @BtlEvent_ClearAll() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Battle_ResetWork() local_unnamed_addr #1 !dbg !222 {
  tail call void @Adx_StopAll() #5, !dbg !226
  store i64 0, ptr getelementptr inbounds nuw (i8, ptr @gBattleWork, i64 6640), align 8, !dbg !227
  tail call void @BtlLoad_Reload() #5, !dbg !228
  tail call void @BattleReplay_ClearDataFlag() #5, !dbg !229
  tail call void @BattleResult_Clear() #5, !dbg !230
  tail call void @BtlEvent_Reset() #5, !dbg !231
  %1 = tail call i32 @Battle_GetBgm() #5, !dbg !232
  %2 = icmp sgt i32 %1, 25, !dbg !233
  br i1 %2, label %3, label %6, !dbg !234

3:                                                ; preds = %0
  %4 = tail call i32 @Battle_GetBgm() #5, !dbg !235
  %5 = icmp slt i32 %4, 282, !dbg !236
  br i1 %5, label %7, label %6, !dbg !237

6:                                                ; preds = %3, %0
  br label %7, !dbg !238

7:                                                ; preds = %3, %6
  %8 = phi i32 [ 68374, %6 ], [ 76374, %3 ]
  %9 = tail call i32 @Battle_GetBgm() #5, !dbg !239
  %10 = add nsw i32 %9, %8, !dbg !239
  tail call void @Bgm_Play(i32 noundef %10) #5, !dbg !240
  %11 = tail call i32 @Battle_GetMode() #5, !dbg !241
  %12 = icmp eq i32 %11, 1, !dbg !243
  br i1 %12, label %13, label %16, !dbg !244

13:                                               ; preds = %7
    #dbg_value(ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gBattleWork, i64 6528) to ptr addrspace(271)), !224, !DIExpression(), !245)
  tail call void @BtlScript_Restart() #5, !dbg !246
  %14 = load i32, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gBattleWork, i64 6528) to ptr addrspace(271)), align 8, !dbg !248
  %15 = tail call i32 @Gsc_StartMain(i32 noundef %14) #5, !dbg !249
  store i32 %15, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gBattleWork, i64 6528) to ptr addrspace(271)), i32 4), align 4, !dbg !250
  br label %16, !dbg !251

16:                                               ; preds = %13, %7
  ret void, !dbg !252
}

; Function Attrs: noimplicitfloat
declare !dbg !253 dso_local void @Adx_StopAll() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !255 dso_local void @BtlLoad_Reload() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !256 dso_local void @BattleReplay_ClearDataFlag() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !257 dso_local void @BtlEvent_Reset() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !258 dso_local void @Bgm_Play(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !261 dso_local i32 @Battle_GetBgm() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !264 dso_local i32 @Battle_GetMode() local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local nonnull ptr @Battle_GetEventWork() local_unnamed_addr #0 !dbg !265 {
  ret ptr getelementptr inbounds nuw (i8, ptr @gBattleWork, i64 6528), !dbg !269
}

; Function Attrs: noimplicitfloat
declare !dbg !270 dso_local void @BtlScript_Restart() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !271 dso_local i32 @Gsc_StartMain(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Battle_UpdateWork() local_unnamed_addr #1 !dbg !274 {
  %1 = load i64, ptr getelementptr inbounds nuw (i8, ptr @gBattleWork, i64 6640), align 8, !dbg !275
  %2 = and i64 %1, 256, !dbg !277
  %3 = icmp eq i64 %2, 0, !dbg !278
  br i1 %3, label %4, label %5, !dbg !279

4:                                                ; preds = %0
  tail call void @BattleResult_CountFrame() #5, !dbg !280
  tail call void @BtlEvent_Update() #5, !dbg !281
  br label %5, !dbg !282

5:                                                ; preds = %0, %4
  ret void, !dbg !283
}

; Function Attrs: noimplicitfloat
declare !dbg !284 dso_local void @BattleResult_CountFrame() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !285 dso_local void @BtlEvent_Update() local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef nonnull ptr @Battle_GetSetup() local_unnamed_addr #0 !dbg !286 {
  ret ptr @gBattleWork, !dbg !290
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local nonnull ptr @Battle_GetResult() local_unnamed_addr #0 !dbg !291 {
  ret ptr getelementptr inbounds nuw (i8, ptr @gBattleWork, i64 6456), !dbg !295
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local nonnull ptr @Battle_GetWork5A8() local_unnamed_addr #0 !dbg !296 {
  ret ptr getelementptr inbounds nuw (i8, ptr @gBattleWork, i64 1448), !dbg !300
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @Battle_Load() local_unnamed_addr #1 !dbg !301 {
  %1 = tail call i32 @Port_StoryPresentationClock() #5, !dbg !315
    #dbg_value(i32 %1, !303, !DIExpression(), !316)
  tail call void @BtlObj_Init(i32 noundef 1) #5, !dbg !317
  tail call void @Gsc_InitDefault(ptr noundef nonnull @gBtlScriptCommands) #5, !dbg !318
  tail call void @BtlScript_Init() #5, !dbg !319
  tail call void @BtlLoad_PushInitialJob() #5, !dbg !320
  tail call void @Load_RunBattleBlocking() #5, !dbg !321
  %2 = tail call ptr @getenv(ptr noundef nonnull @.str) #5, !dbg !322
  %3 = icmp eq ptr %2, null, !dbg !323
  br i1 %3, label %8, label %4, !dbg !324

4:                                                ; preds = %0
  %5 = tail call i32 @Port_StoryPresentationClock() #5, !dbg !325
  %6 = sub i32 %5, %1, !dbg !326
    #dbg_value(i32 %6, !304, !DIExpression(), !327)
    #dbg_value(ptr @.str.1, !307, !DIExpression(), !327)
  %7 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull @.str.1, i32 noundef %6) #5, !dbg !328
  br label %8, !dbg !329

8:                                                ; preds = %4, %0
  %9 = tail call i32 @BattleSide_GetModelSlot(i32 noundef 0) #5, !dbg !330
  %10 = tail call i32 @BtlObj_CreateChara(i32 noundef %9) #5, !dbg !331
    #dbg_value(i32 %10, !309, !DIExpression(), !332)
  tail call void @BattleSide_SetObjId(i32 noundef 0, i32 noundef %10) #5, !dbg !333
  %11 = tail call i32 @BattleSide_GetModelSlot(i32 noundef 1) #5, !dbg !334
  %12 = tail call i32 @BtlObj_CreateChara(i32 noundef %11) #5, !dbg !335
    #dbg_value(i32 %12, !311, !DIExpression(), !336)
  tail call void @BattleSide_SetObjId(i32 noundef 1, i32 noundef %12) #5, !dbg !337
    #dbg_value(i32 0, !313, !DIExpression(), !338)
  %13 = tail call i32 @Port_FightExtras() #5, !dbg !339
  %14 = icmp sgt i32 %13, 0, !dbg !341
  br i1 %14, label %15, label %32, !dbg !342

15:                                               ; preds = %8, %26
  %16 = phi i64 [ %27, %26 ], [ 0, %8 ]
    #dbg_value(i64 %16, !313, !DIExpression(), !338)
  %17 = getelementptr inbounds nuw i32, ptr @gPortExtraSlot, i64 %16, !dbg !343
  %18 = load i32, ptr %17, align 4, !dbg !343
  %19 = icmp sgt i32 %18, -1, !dbg !344
  br i1 %19, label %20, label %32, !dbg !345

20:                                               ; preds = %15
  %21 = tail call i32 @BtlObj_CreateChara(i32 noundef %18) #5, !dbg !346
  %22 = getelementptr inbounds nuw i32, ptr @gPortExtraObj, i64 %16, !dbg !348
  store i32 %21, ptr %22, align 4, !dbg !349
  %23 = add nuw nsw i64 %16, 2, !dbg !350
  %24 = zext i32 %21 to i64, !dbg !352
  %25 = icmp eq i64 %23, %24, !dbg !352
  br i1 %25, label %26, label %32, !dbg !353

26:                                               ; preds = %20
  %27 = add nuw nsw i64 %16, 1, !dbg !354
  %28 = trunc nuw nsw i64 %27 to i32, !dbg !355
  store i32 %28, ptr @gPortExtraObjs, align 4, !dbg !355
    #dbg_value(i64 %27, !313, !DIExpression(), !338)
  %29 = tail call i32 @Port_FightExtras() #5, !dbg !339
  %30 = sext i32 %29 to i64, !dbg !356
  %31 = icmp slt i64 %27, %30, !dbg !356
  br i1 %31, label %15, label %32, !dbg !357, !llvm.loop !358

32:                                               ; preds = %15, %20, %26, %8
  ret i32 1, !dbg !361
}

; Function Attrs: noimplicitfloat
declare !dbg !362 dso_local i32 @Port_StoryPresentationClock() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !365 dso_local void @BtlObj_Init(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !366 dso_local void @Gsc_InitDefault(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !370 dso_local void @BtlScript_Init() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !371 dso_local void @BtlLoad_PushInitialJob() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !372 dso_local void @Load_RunBattleBlocking() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !373 dso_local ptr @getenv(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !378 dso_local i32 @printf(ptr noundef, ...) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !381 dso_local i32 @BtlObj_CreateChara(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !382 dso_local i32 @BattleSide_GetModelSlot(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !383 dso_local void @BattleSide_SetObjId(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !386 dso_local i32 @Port_FightExtras() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @Battle_Unload() local_unnamed_addr #1 !dbg !389 {
  tail call void @BtlObj_Term() #5, !dbg !390
  tail call void @BtlLoad_FreeAll() #5, !dbg !391
  tail call void @BtlScript_Free() #5, !dbg !392
  tail call void @Gsc_Exit() #5, !dbg !393
  ret i32 1, !dbg !394
}

; Function Attrs: noimplicitfloat
declare !dbg !395 dso_local void @BtlObj_Term() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !396 dso_local void @BtlLoad_FreeAll() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !397 dso_local void @BtlScript_Free() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !398 dso_local void @Gsc_Exit() local_unnamed_addr #2

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 -2147483648, 9) i32 @Port_UltimatePoolRoster(ptr noundef writeonly captures(none) %0, ptr noundef writeonly captures(none) %1, i32 noundef %2) local_unnamed_addr #3 !dbg !399 {
    #dbg_value(ptr %0, !404, !DIExpression(), !412)
    #dbg_value(ptr %1, !405, !DIExpression(), !412)
    #dbg_value(i32 %2, !406, !DIExpression(), !412)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gBattleWork, i64 1448) to ptr addrspace(271)), !407, !DIExpression(), !412)
  %4 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gBattleWork, i64 1448) to ptr addrspace(271)), i32 4), align 4, !dbg !413
    #dbg_value(i32 %4, !410, !DIExpression(), !412)
  %5 = icmp eq i32 %2, 0, !dbg !414
  br i1 %5, label %12, label %6, !dbg !416

6:                                                ; preds = %3
  %7 = load i32, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gBattleWork, i64 1448) to ptr addrspace(271)), align 4, !dbg !417
  %8 = add nsw i32 %4, -1, !dbg !418
  %9 = icmp slt i32 %7, %8, !dbg !419
  %10 = add nsw i32 %7, 1
  %11 = select i1 %9, i32 %10, i32 %4, !dbg !420
  br label %12, !dbg !420

12:                                               ; preds = %6, %3
  %13 = phi i32 [ %4, %3 ], [ %11, %6 ], !dbg !412
    #dbg_value(i32 %13, !410, !DIExpression(), !412)
  %14 = tail call i32 @llvm.smin.i32(i32 %13, i32 8), !dbg !421
    #dbg_value(i32 %14, !410, !DIExpression(), !412)
    #dbg_value(i32 0, !411, !DIExpression(), !412)
  %15 = icmp sgt i32 %13, 0, !dbg !423
  br i1 %15, label %16, label %61, !dbg !425

16:                                               ; preds = %12
    #dbg_value(i64 0, !411, !DIExpression(), !412)
  %17 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gBattleWork, i64 1448) to ptr addrspace(271)), i32 8), align 4, !dbg !426
  store i32 %17, ptr %0, align 4, !dbg !428
  %18 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gBattleWork, i64 1448) to ptr addrspace(271)), i32 12), align 4, !dbg !429
  store i32 %18, ptr %1, align 4, !dbg !430
    #dbg_value(i64 1, !411, !DIExpression(), !412)
  %19 = icmp eq i32 %13, 1, !dbg !431
  br i1 %19, label %61, label %20, !dbg !432, !llvm.loop !433

20:                                               ; preds = %16
    #dbg_value(i64 1, !411, !DIExpression(), !412)
  %21 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gBattleWork, i64 1448) to ptr addrspace(271)), i32 108), align 4, !dbg !436
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !437
  store i32 %21, ptr %22, align 4, !dbg !438
  %23 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gBattleWork, i64 1448) to ptr addrspace(271)), i32 112), align 4, !dbg !439
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !440
  store i32 %23, ptr %24, align 4, !dbg !441
    #dbg_value(i64 2, !411, !DIExpression(), !412)
  %25 = icmp eq i32 %13, 2, !dbg !442
  br i1 %25, label %61, label %26, !dbg !443, !llvm.loop !433

26:                                               ; preds = %20
    #dbg_value(i64 2, !411, !DIExpression(), !412)
  %27 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gBattleWork, i64 1448) to ptr addrspace(271)), i32 208), align 4, !dbg !444
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !437
  store i32 %27, ptr %28, align 4, !dbg !445
  %29 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gBattleWork, i64 1448) to ptr addrspace(271)), i32 212), align 4, !dbg !446
  %30 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !440
  store i32 %29, ptr %30, align 4, !dbg !447
    #dbg_value(i64 3, !411, !DIExpression(), !412)
  %31 = icmp eq i32 %13, 3, !dbg !448
  br i1 %31, label %61, label %32, !dbg !449, !llvm.loop !433

32:                                               ; preds = %26
    #dbg_value(i64 3, !411, !DIExpression(), !412)
  %33 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gBattleWork, i64 1448) to ptr addrspace(271)), i32 308), align 4, !dbg !450
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !437
  store i32 %33, ptr %34, align 4, !dbg !451
  %35 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gBattleWork, i64 1448) to ptr addrspace(271)), i32 312), align 4, !dbg !452
  %36 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !440
  store i32 %35, ptr %36, align 4, !dbg !453
    #dbg_value(i64 4, !411, !DIExpression(), !412)
  %37 = icmp eq i32 %13, 4, !dbg !454
  br i1 %37, label %61, label %38, !dbg !455, !llvm.loop !433

38:                                               ; preds = %32
    #dbg_value(i64 4, !411, !DIExpression(), !412)
  %39 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gBattleWork, i64 1448) to ptr addrspace(271)), i32 408), align 4, !dbg !456
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !437
  store i32 %39, ptr %40, align 4, !dbg !457
  %41 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gBattleWork, i64 1448) to ptr addrspace(271)), i32 412), align 4, !dbg !458
  %42 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !440
  store i32 %41, ptr %42, align 4, !dbg !459
    #dbg_value(i64 5, !411, !DIExpression(), !412)
  %43 = icmp eq i32 %13, 5, !dbg !460
  br i1 %43, label %61, label %44, !dbg !461, !llvm.loop !433

44:                                               ; preds = %38
    #dbg_value(i64 5, !411, !DIExpression(), !412)
  %45 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gBattleWork, i64 1448) to ptr addrspace(271)), i32 508), align 4, !dbg !462
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !437
  store i32 %45, ptr %46, align 4, !dbg !463
  %47 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gBattleWork, i64 1448) to ptr addrspace(271)), i32 512), align 4, !dbg !464
  %48 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !440
  store i32 %47, ptr %48, align 4, !dbg !465
    #dbg_value(i64 6, !411, !DIExpression(), !412)
  %49 = icmp eq i32 %13, 6, !dbg !466
  br i1 %49, label %61, label %50, !dbg !467, !llvm.loop !433

50:                                               ; preds = %44
    #dbg_value(i64 6, !411, !DIExpression(), !412)
  %51 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gBattleWork, i64 1448) to ptr addrspace(271)), i32 608), align 4, !dbg !468
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !437
  store i32 %51, ptr %52, align 4, !dbg !469
  %53 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gBattleWork, i64 1448) to ptr addrspace(271)), i32 612), align 4, !dbg !470
  %54 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !440
  store i32 %53, ptr %54, align 4, !dbg !471
    #dbg_value(i64 7, !411, !DIExpression(), !412)
  %55 = icmp eq i32 %13, 7, !dbg !472
  br i1 %55, label %61, label %56, !dbg !473, !llvm.loop !433

56:                                               ; preds = %50
    #dbg_value(i64 7, !411, !DIExpression(), !412)
  %57 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gBattleWork, i64 1448) to ptr addrspace(271)), i32 708), align 4, !dbg !474
  %58 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !437
  store i32 %57, ptr %58, align 4, !dbg !475
  %59 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr getelementptr inbounds nuw (i8, ptr @gBattleWork, i64 1448) to ptr addrspace(271)), i32 712), align 4, !dbg !476
  %60 = getelementptr inbounds nuw i8, ptr %1, i64 28, !dbg !440
  store i32 %59, ptr %60, align 4, !dbg !477
    #dbg_value(i64 8, !411, !DIExpression(), !412)
  br label %61, !dbg !478

61:                                               ; preds = %16, %20, %26, %32, %38, %44, %50, %56, %12
  %62 = phi i32 [ 0, %12 ], [ %14, %56 ], [ %14, %50 ], [ %14, %44 ], [ %14, %38 ], [ %14, %32 ], [ %14, %26 ], [ %14, %20 ], [ %14, %16 ], !dbg !479
  ret i32 %62, !dbg !480
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smin.i32(i32, i32) #4

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { nofree noimplicitfloat norecurse nosync nounwind memory(read, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #5 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!12}
!llvm.module.flags = !{!15, !16, !17, !18, !19, !20, !21}
!llvm.ident = !{!22}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(scope: null, file: !2, line: 118, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "src/battle/battle_work.c", directory: "/tmp/bt3")
!3 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 168, elements: !5)
!4 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!5 = !{!6}
!6 = !DISubrange(count: 21)
!7 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression())
!8 = distinct !DIGlobalVariable(scope: null, file: !2, line: 118, type: !9, isLocal: true, isDefinition: true)
!9 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 296, elements: !10)
!10 = !{!11}
!11 = !DISubrange(count: 37)
!12 = distinct !DICompileUnit(language: DW_LANG_C89, file: !13, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, globals: !14, splitDebugInlining: false, nameTableKind: None)
!13 = !DIFile(filename: "/tmp/bt3/src/battle/battle_work.c", directory: "/tmp/bt3")
!14 = !{!0, !7}
!15 = !{i32 7, !"Dwarf Version", i32 4}
!16 = !{i32 2, !"Debug Info Version", i32 3}
!17 = !{i32 1, !"wchar_size", i32 2}
!18 = !{i32 8, !"PIC Level", i32 2}
!19 = !{i32 7, !"uwtable", i32 2}
!20 = !{i32 1, !"MaxTLSAlign", i32 65536}
!21 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!22 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!23 = distinct !DISubprogram(name: "Battle_GetWork", scope: !2, file: !2, line: 36, type: !24, scopeLine: 36, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, keyInstructions: true)
!24 = !DISubroutineType(types: !25)
!25 = !{!26}
!26 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !27, size: 64)
!27 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleWork", file: !28, line: 260, baseType: !29)
!28 = !DIFile(filename: "include/battle/battle.h", directory: "/tmp/bt3")
!29 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleWork", file: !28, line: 252, size: 53248, elements: !30)
!30 = !{!31, !139, !149, !179, !196, !197, !198}
!31 = !DIDerivedType(tag: DW_TAG_member, name: "setup", scope: !29, file: !28, line: 253, baseType: !32, size: 11584)
!32 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleSetup", file: !28, line: 210, baseType: !33)
!33 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleSetup", file: !28, line: 201, size: 11584, elements: !34)
!34 = !{!35, !42, !45, !58, !73, !74, !137, !138}
!35 = !DIDerivedType(tag: DW_TAG_member, name: "magic", scope: !33, file: !28, line: 202, baseType: !36, size: 32)
!36 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 32, elements: !40)
!37 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !38, line: 14, baseType: !39)
!38 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3")
!39 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!40 = !{!41}
!41 = !DISubrange(count: 4)
!42 = !DIDerivedType(tag: DW_TAG_member, name: "version", scope: !33, file: !28, line: 203, baseType: !43, size: 32, offset: 32)
!43 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !38, line: 17, baseType: !44)
!44 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!45 = !DIDerivedType(tag: DW_TAG_member, name: "rule", scope: !33, file: !28, line: 204, baseType: !46, size: 288, offset: 64)
!46 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleRule", file: !28, line: 189, baseType: !47)
!47 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleRule", file: !28, line: 179, size: 288, elements: !48)
!48 = !{!49, !50, !51, !52, !53, !54, !55, !56, !57}
!49 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !47, file: !28, line: 180, baseType: !43, size: 32)
!50 = !DIDerivedType(tag: DW_TAG_member, name: "bgm", scope: !47, file: !28, line: 181, baseType: !43, size: 32, offset: 32)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "timeLimit", scope: !47, file: !28, line: 182, baseType: !43, size: 32, offset: 64)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "announcer", scope: !47, file: !28, line: 183, baseType: !43, size: 32, offset: 96)
!53 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !47, file: !28, line: 184, baseType: !43, size: 32, offset: 128)
!54 = !DIDerivedType(tag: DW_TAG_member, name: "stage", scope: !47, file: !28, line: 185, baseType: !43, size: 32, offset: 160)
!55 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !47, file: !28, line: 186, baseType: !43, size: 32, offset: 192)
!56 = !DIDerivedType(tag: DW_TAG_member, name: "screenMode", scope: !47, file: !28, line: 187, baseType: !43, size: 32, offset: 224)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "curStage", scope: !47, file: !28, line: 188, baseType: !43, size: 32, offset: 256)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "option", scope: !33, file: !28, line: 205, baseType: !59, size: 1152, offset: 352)
!59 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleOption", file: !28, line: 198, baseType: !60)
!60 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleOption", file: !28, line: 192, size: 1152, elements: !61)
!61 = !{!62, !63, !67, !68, !69}
!62 = !DIDerivedType(tag: DW_TAG_member, name: "isSet", scope: !60, file: !28, line: 193, baseType: !43, size: 32)
!63 = !DIDerivedType(tag: DW_TAG_member, name: "optA", scope: !60, file: !28, line: 194, baseType: !64, size: 64, offset: 32)
!64 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 64, elements: !65)
!65 = !{!66}
!66 = !DISubrange(count: 2)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "optB", scope: !60, file: !28, line: 195, baseType: !64, size: 64, offset: 96)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !60, file: !28, line: 196, baseType: !43, size: 32, offset: 160)
!69 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !60, file: !28, line: 197, baseType: !70, size: 960, offset: 192)
!70 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 960, elements: !71)
!71 = !{!72}
!72 = !DISubrange(count: 120)
!73 = !DIDerivedType(tag: DW_TAG_member, name: "script", scope: !33, file: !28, line: 206, baseType: !43, size: 32, offset: 1504)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "sides", scope: !33, file: !28, line: 207, baseType: !75, size: 9984, offset: 1536)
!75 = !DICompositeType(tag: DW_TAG_array_type, baseType: !76, size: 9984, elements: !65)
!76 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleSide", file: !28, line: 176, baseType: !77)
!77 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleSide", file: !28, line: 162, size: 4992, elements: !78)
!78 = !{!79, !80, !113, !114, !115, !116, !117, !118, !119, !127, !134, !135, !136}
!79 = !DIDerivedType(tag: DW_TAG_member, name: "memberCount", scope: !77, file: !28, line: 163, baseType: !43, size: 32)
!80 = !DIDerivedType(tag: DW_TAG_member, name: "members", scope: !77, file: !28, line: 164, baseType: !81, size: 4000, offset: 32)
!81 = !DICompositeType(tag: DW_TAG_array_type, baseType: !82, size: 4000, elements: !111)
!82 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleMember", file: !28, line: 147, baseType: !83)
!83 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleMember", file: !28, line: 132, size: 800, elements: !84)
!84 = !{!85, !86, !87, !88, !89, !92, !102, !104, !105, !107, !109}
!85 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !83, file: !28, line: 133, baseType: !43, size: 32)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !83, file: !28, line: 134, baseType: !43, size: 32, offset: 32)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !83, file: !28, line: 135, baseType: !43, size: 32, offset: 64)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "cpuLevel", scope: !83, file: !28, line: 136, baseType: !43, size: 32, offset: 96)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !83, file: !28, line: 137, baseType: !90, size: 32, offset: 128)
!90 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !38, line: 21, baseType: !91)
!91 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "items", scope: !83, file: !28, line: 138, baseType: !93, size: 128, offset: 160)
!93 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleItemSet", file: !28, line: 129, baseType: !94)
!94 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleItemSet", file: !28, line: 127, size: 128, elements: !95)
!95 = !{!96}
!96 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !94, file: !28, line: 128, baseType: !97, size: 128)
!97 = !DICompositeType(tag: DW_TAG_array_type, baseType: !98, size: 128, elements: !100)
!98 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !38, line: 16, baseType: !99)
!99 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!100 = !{!101}
!101 = !DISubrange(count: 8)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "bonus", scope: !83, file: !28, line: 139, baseType: !103, size: 256, offset: 288)
!103 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 256, elements: !100)
!104 = !DIDerivedType(tag: DW_TAG_member, name: "aiType", scope: !83, file: !28, line: 141, baseType: !43, size: 32, offset: 544)
!105 = !DIDerivedType(tag: DW_TAG_member, name: "ability", scope: !83, file: !28, line: 143, baseType: !106, size: 128, offset: 576)
!106 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 128, elements: !40)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !83, file: !28, line: 144, baseType: !108, size: 32, offset: 704)
!108 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!109 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !83, file: !28, line: 146, baseType: !110, size: 64, offset: 736)
!110 = !DICompositeType(tag: DW_TAG_array_type, baseType: !108, size: 64, elements: !65)
!111 = !{!112}
!112 = !DISubrange(count: 5)
!113 = !DIDerivedType(tag: DW_TAG_member, name: "lead", scope: !77, file: !28, line: 165, baseType: !43, size: 32, offset: 4032)
!114 = !DIDerivedType(tag: DW_TAG_member, name: "unk1FC", scope: !77, file: !28, line: 166, baseType: !43, size: 32, offset: 4064)
!115 = !DIDerivedType(tag: DW_TAG_member, name: "unk200", scope: !77, file: !28, line: 167, baseType: !43, size: 32, offset: 4096)
!116 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !77, file: !28, line: 168, baseType: !43, size: 32, offset: 4128)
!117 = !DIDerivedType(tag: DW_TAG_member, name: "control", scope: !77, file: !28, line: 169, baseType: !43, size: 32, offset: 4160)
!118 = !DIDerivedType(tag: DW_TAG_member, name: "unk20C", scope: !77, file: !28, line: 170, baseType: !43, size: 32, offset: 4192)
!119 = !DIDerivedType(tag: DW_TAG_member, name: "charaBits", scope: !77, file: !28, line: 171, baseType: !120, size: 512, offset: 4224)
!120 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleCharaBits", file: !28, line: 159, baseType: !121)
!121 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleCharaBits", file: !28, line: 157, size: 512, elements: !122)
!122 = !{!123}
!123 = !DIDerivedType(tag: DW_TAG_member, name: "bits", scope: !121, file: !28, line: 158, baseType: !124, size: 512)
!124 = !DICompositeType(tag: DW_TAG_array_type, baseType: !125, size: 512, elements: !100)
!125 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !38, line: 20, baseType: !126)
!126 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!127 = !DIDerivedType(tag: DW_TAG_member, name: "startForm", scope: !77, file: !28, line: 172, baseType: !128, size: 96, offset: 4736)
!128 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleForm", file: !28, line: 154, baseType: !129)
!129 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleForm", file: !28, line: 150, size: 96, elements: !130)
!130 = !{!131, !132, !133}
!131 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !129, file: !28, line: 151, baseType: !43, size: 32)
!132 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !129, file: !28, line: 152, baseType: !43, size: 32, offset: 32)
!133 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !129, file: !28, line: 153, baseType: !43, size: 32, offset: 64)
!134 = !DIDerivedType(tag: DW_TAG_member, name: "form", scope: !77, file: !28, line: 173, baseType: !128, size: 96, offset: 4832)
!135 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !77, file: !28, line: 174, baseType: !43, size: 32, offset: 4928)
!136 = !DIDerivedType(tag: DW_TAG_member, name: "modelSlot", scope: !77, file: !28, line: 175, baseType: !43, size: 32, offset: 4960)
!137 = !DIDerivedType(tag: DW_TAG_member, name: "unk5A0", scope: !33, file: !28, line: 208, baseType: !43, size: 32, offset: 11520)
!138 = !DIDerivedType(tag: DW_TAG_member, name: "unk5A4", scope: !33, file: !28, line: 209, baseType: !43, size: 32, offset: 11552)
!139 = !DIDerivedType(tag: DW_TAG_member, name: "pool", scope: !29, file: !28, line: 254, baseType: !140, size: 40064, offset: 11584)
!140 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleMemberPool", file: !28, line: 217, baseType: !141)
!141 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleMemberPool", file: !28, line: 213, size: 40064, elements: !142)
!142 = !{!143, !144, !145}
!143 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !141, file: !28, line: 214, baseType: !43, size: 32)
!144 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !141, file: !28, line: 215, baseType: !43, size: 32, offset: 32)
!145 = !DIDerivedType(tag: DW_TAG_member, name: "members", scope: !141, file: !28, line: 216, baseType: !146, size: 40000, offset: 64)
!146 = !DICompositeType(tag: DW_TAG_array_type, baseType: !82, size: 40000, elements: !147)
!147 = !{!148}
!148 = !DISubrange(count: 50)
!149 = !DIDerivedType(tag: DW_TAG_member, name: "result", scope: !29, file: !28, line: 255, baseType: !150, size: 576, offset: 51648)
!150 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleResult", file: !28, line: 233, baseType: !151)
!151 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleResult", file: !28, line: 221, size: 576, elements: !152)
!152 = !{!153, !154, !155, !156, !157, !158, !159, !160, !161, !163, !178}
!153 = !DIDerivedType(tag: DW_TAG_member, name: "winner", scope: !151, file: !28, line: 222, baseType: !43, size: 32)
!154 = !DIDerivedType(tag: DW_TAG_member, name: "reason", scope: !151, file: !28, line: 223, baseType: !43, size: 32, offset: 32)
!155 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !151, file: !28, line: 224, baseType: !43, size: 32, offset: 64)
!156 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !151, file: !28, line: 225, baseType: !43, size: 32, offset: 96)
!157 = !DIDerivedType(tag: DW_TAG_member, name: "eventSummary", scope: !151, file: !28, line: 226, baseType: !125, size: 64, offset: 128)
!158 = !DIDerivedType(tag: DW_TAG_member, name: "frames", scope: !151, file: !28, line: 227, baseType: !43, size: 32, offset: 192)
!159 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !151, file: !28, line: 228, baseType: !64, size: 64, offset: 224)
!160 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !151, file: !28, line: 229, baseType: !64, size: 64, offset: 288)
!161 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !151, file: !28, line: 230, baseType: !162, size: 64, offset: 352)
!162 = !DICompositeType(tag: DW_TAG_array_type, baseType: !90, size: 64, elements: !65)
!163 = !DIDerivedType(tag: DW_TAG_member, name: "clock", scope: !151, file: !28, line: 231, baseType: !164, size: 128, offset: 416)
!164 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlClock", file: !28, line: 124, baseType: !165)
!165 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlClock", file: !28, line: 116, size: 128, elements: !166)
!166 = !{!167, !170, !173, !174, !175, !176, !177}
!167 = !DIDerivedType(tag: DW_TAG_member, name: "ticks", scope: !165, file: !28, line: 117, baseType: !168, size: 32)
!168 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !38, line: 18, baseType: !169)
!169 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!170 = !DIDerivedType(tag: DW_TAG_member, name: "hours", scope: !165, file: !28, line: 118, baseType: !171, size: 16, offset: 32)
!171 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !38, line: 15, baseType: !172)
!172 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!173 = !DIDerivedType(tag: DW_TAG_member, name: "minutes", scope: !165, file: !28, line: 119, baseType: !171, size: 16, offset: 48)
!174 = !DIDerivedType(tag: DW_TAG_member, name: "seconds", scope: !165, file: !28, line: 120, baseType: !171, size: 16, offset: 64)
!175 = !DIDerivedType(tag: DW_TAG_member, name: "ms", scope: !165, file: !28, line: 121, baseType: !171, size: 16, offset: 80)
!176 = !DIDerivedType(tag: DW_TAG_member, name: "timeLeft", scope: !165, file: !28, line: 122, baseType: !171, size: 16, offset: 96)
!177 = !DIDerivedType(tag: DW_TAG_member, name: "unkE", scope: !165, file: !28, line: 123, baseType: !171, size: 16, offset: 112)
!178 = !DIDerivedType(tag: DW_TAG_member, name: "unk44", scope: !151, file: !28, line: 232, baseType: !43, size: 32, offset: 544)
!179 = !DIDerivedType(tag: DW_TAG_member, name: "events", scope: !29, file: !28, line: 256, baseType: !180, size: 896, offset: 52224)
!180 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleEvents", file: !28, line: 249, baseType: !181)
!181 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleEvents", file: !28, line: 243, size: 896, elements: !182)
!182 = !{!183, !184, !185, !194, !195}
!183 = !DIDerivedType(tag: DW_TAG_member, name: "script", scope: !181, file: !28, line: 244, baseType: !43, size: 32)
!184 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !181, file: !28, line: 245, baseType: !43, size: 32, offset: 32)
!185 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !181, file: !28, line: 246, baseType: !186, size: 768, offset: 64)
!186 = !DICompositeType(tag: DW_TAG_array_type, baseType: !187, size: 768, elements: !65)
!187 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleEventSet", file: !28, line: 240, baseType: !188)
!188 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleEventSet", file: !28, line: 236, size: 384, elements: !189)
!189 = !{!190, !192, !193}
!190 = !DIDerivedType(tag: DW_TAG_member, name: "now", scope: !188, file: !28, line: 237, baseType: !191, size: 128)
!191 = !DICompositeType(tag: DW_TAG_array_type, baseType: !125, size: 128, elements: !65)
!192 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !188, file: !28, line: 238, baseType: !191, size: 128, offset: 128)
!193 = !DIDerivedType(tag: DW_TAG_member, name: "held", scope: !188, file: !28, line: 239, baseType: !191, size: 128, offset: 256)
!194 = !DIDerivedType(tag: DW_TAG_member, name: "interrupt", scope: !181, file: !28, line: 247, baseType: !43, size: 32, offset: 832)
!195 = !DIDerivedType(tag: DW_TAG_member, name: "waitFlag", scope: !181, file: !28, line: 248, baseType: !43, size: 32, offset: 864)
!196 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !29, file: !28, line: 257, baseType: !125, size: 64, offset: 53120)
!197 = !DIDerivedType(tag: DW_TAG_member, name: "running", scope: !29, file: !28, line: 258, baseType: !43, size: 32, offset: 53184)
!198 = !DIDerivedType(tag: DW_TAG_member, name: "unk19FC", scope: !29, file: !28, line: 259, baseType: !43, size: 32, offset: 53216)
!199 = !DILocation(line: 37, column: 5, scope: !23, atomGroup: 1, atomRank: 1)
!200 = distinct !DISubprogram(name: "Battle_ClearWork", scope: !2, file: !2, line: 41, type: !201, scopeLine: 41, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !203, keyInstructions: true)
!201 = !DISubroutineType(types: !202)
!202 = !{null}
!203 = !{!204, !206}
!204 = !DILocalVariable(name: "__r2l1", scope: !205, file: !2, line: 42, type: !126)
!205 = distinct !DILexicalBlock(scope: !200, file: !2, line: 42, column: 6)
!206 = !DILocalVariable(name: "__r2l2", scope: !205, file: !2, line: 42, type: !26)
!207 = !DILocation(line: 0, scope: !205)
!208 = !DILocation(line: 42, column: 92, scope: !205)
!209 = !DILocation(line: 43, column: 5, scope: !200)
!210 = !DILocation(line: 44, column: 5, scope: !200)
!211 = !DILocation(line: 45, column: 5, scope: !200)
!212 = !DILocation(line: 46, column: 1, scope: !200, atomGroup: 3, atomRank: 1)
!213 = !DISubprogram(name: "memset", scope: !2, file: !2, line: 20, type: !214, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!214 = !DISubroutineType(types: !215)
!215 = !{!216, !216, !43, !168}
!216 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!217 = !DISubprogram(name: "BattleSetup_Clear", scope: !218, file: !218, line: 128, type: !201, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!218 = !DIFile(filename: "include/battle/battle_setup.h", directory: "/tmp/bt3")
!219 = !DISubprogram(name: "BattleResult_Clear", scope: !220, file: !220, line: 198, type: !201, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!220 = !DIFile(filename: "include/battle/battle_work.h", directory: "/tmp/bt3")
!221 = !DISubprogram(name: "BtlEvent_ClearAll", scope: !218, file: !218, line: 110, type: !201, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!222 = distinct !DISubprogram(name: "Battle_ResetWork", scope: !2, file: !2, line: 49, type: !201, scopeLine: 49, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !223, keyInstructions: true)
!223 = !{!224}
!224 = !DILocalVariable(name: "ev", scope: !222, file: !2, line: 50, type: !225)
!225 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !180, size: 32)
!226 = !DILocation(line: 52, column: 5, scope: !222)
!227 = !DILocation(line: 53, column: 29, scope: !222, atomGroup: 1, atomRank: 1)
!228 = !DILocation(line: 54, column: 5, scope: !222)
!229 = !DILocation(line: 55, column: 5, scope: !222)
!230 = !DILocation(line: 56, column: 5, scope: !222)
!231 = !DILocation(line: 57, column: 5, scope: !222)
!232 = !DILocation(line: 59, column: 16, scope: !222)
!233 = !DILocation(line: 59, column: 33, scope: !222, atomGroup: 2, atomRank: 2)
!234 = !DILocation(line: 59, column: 41, scope: !222, atomGroup: 2, atomRank: 1)
!235 = !DILocation(line: 59, column: 45, scope: !222)
!236 = !DILocation(line: 59, column: 62, scope: !222, atomGroup: 3, atomRank: 2)
!237 = !DILocation(line: 59, column: 15, scope: !222, atomGroup: 3, atomRank: 1)
!238 = !DILocation(line: 59, column: 15, scope: !222)
!239 = !DILocation(line: 59, scope: !222)
!240 = !DILocation(line: 59, column: 5, scope: !222)
!241 = !DILocation(line: 63, column: 9, scope: !242)
!242 = distinct !DILexicalBlock(scope: !222, file: !2, line: 63, column: 9)
!243 = !DILocation(line: 63, column: 26, scope: !242, atomGroup: 4, atomRank: 2)
!244 = !DILocation(line: 63, column: 26, scope: !242, atomGroup: 4, atomRank: 1)
!245 = !DILocation(line: 0, scope: !222)
!246 = !DILocation(line: 65, column: 9, scope: !247)
!247 = distinct !DILexicalBlock(scope: !242, file: !2, line: 63, column: 32)
!248 = !DILocation(line: 66, column: 38, scope: !247)
!249 = !DILocation(line: 66, column: 20, scope: !247, atomGroup: 6, atomRank: 2)
!250 = !DILocation(line: 66, column: 18, scope: !247, atomGroup: 6, atomRank: 1)
!251 = !DILocation(line: 67, column: 5, scope: !247)
!252 = !DILocation(line: 68, column: 1, scope: !222, atomGroup: 7, atomRank: 1)
!253 = !DISubprogram(name: "Adx_StopAll", scope: !254, file: !254, line: 50, type: !201, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!254 = !DIFile(filename: "include/sys/adx.h", directory: "/tmp/bt3")
!255 = !DISubprogram(name: "BtlLoad_Reload", scope: !220, file: !220, line: 194, type: !201, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!256 = !DISubprogram(name: "BattleReplay_ClearDataFlag", scope: !218, file: !218, line: 129, type: !201, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!257 = !DISubprogram(name: "BtlEvent_Reset", scope: !218, file: !218, line: 111, type: !201, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!258 = !DISubprogram(name: "Bgm_Play", scope: !254, file: !254, line: 66, type: !259, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!259 = !DISubroutineType(types: !260)
!260 = !{null, !43}
!261 = !DISubprogram(name: "Battle_GetBgm", scope: !218, file: !218, line: 159, type: !262, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!262 = !DISubroutineType(types: !263)
!263 = !{!43}
!264 = !DISubprogram(name: "Battle_GetMode", scope: !28, file: !28, line: 270, type: !262, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!265 = distinct !DISubprogram(name: "Battle_GetEventWork", scope: !2, file: !2, line: 90, type: !266, scopeLine: 90, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, keyInstructions: true)
!266 = !DISubroutineType(types: !267)
!267 = !{!268}
!268 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !180, size: 64)
!269 = !DILocation(line: 91, column: 5, scope: !265, atomGroup: 1, atomRank: 1)
!270 = !DISubprogram(name: "BtlScript_Restart", scope: !2, file: !2, line: 32, type: !201, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!271 = !DISubprogram(name: "Gsc_StartMain", scope: !2, file: !2, line: 30, type: !272, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!272 = !DISubroutineType(types: !273)
!273 = !{!43, !43}
!274 = distinct !DISubprogram(name: "Battle_UpdateWork", scope: !2, file: !2, line: 71, type: !201, scopeLine: 71, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, keyInstructions: true)
!275 = !DILocation(line: 72, column: 27, scope: !276)
!276 = distinct !DILexicalBlock(scope: !274, file: !2, line: 72, column: 9)
!277 = !DILocation(line: 72, column: 33, scope: !276)
!278 = !DILocation(line: 72, column: 33, scope: !276, atomGroup: 1, atomRank: 2)
!279 = !DILocation(line: 72, column: 33, scope: !276, atomGroup: 1, atomRank: 1)
!280 = !DILocation(line: 75, column: 5, scope: !274)
!281 = !DILocation(line: 76, column: 5, scope: !274)
!282 = !DILocation(line: 77, column: 1, scope: !274)
!283 = !DILocation(line: 77, column: 1, scope: !274, atomGroup: 3, atomRank: 1)
!284 = !DISubprogram(name: "BattleResult_CountFrame", scope: !218, file: !218, line: 95, type: !201, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!285 = !DISubprogram(name: "BtlEvent_Update", scope: !218, file: !218, line: 115, type: !201, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!286 = distinct !DISubprogram(name: "Battle_GetSetup", scope: !2, file: !2, line: 80, type: !287, scopeLine: 80, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, keyInstructions: true)
!287 = !DISubroutineType(types: !288)
!288 = !{!289}
!289 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !32, size: 64)
!290 = !DILocation(line: 81, column: 5, scope: !286, atomGroup: 1, atomRank: 1)
!291 = distinct !DISubprogram(name: "Battle_GetResult", scope: !2, file: !2, line: 85, type: !292, scopeLine: 85, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, keyInstructions: true)
!292 = !DISubroutineType(types: !293)
!293 = !{!294}
!294 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !150, size: 64)
!295 = !DILocation(line: 86, column: 5, scope: !291, atomGroup: 1, atomRank: 1)
!296 = distinct !DISubprogram(name: "Battle_GetWork5A8", scope: !2, file: !2, line: 95, type: !297, scopeLine: 95, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, keyInstructions: true)
!297 = !DISubroutineType(types: !298)
!298 = !{!299}
!299 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !140, size: 64)
!300 = !DILocation(line: 96, column: 5, scope: !296, atomGroup: 1, atomRank: 1)
!301 = distinct !DISubprogram(name: "Battle_Load", scope: !2, file: !2, line: 100, type: !262, scopeLine: 100, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !302, keyInstructions: true)
!302 = !{!303, !304, !307, !309, !311, !313}
!303 = !DILocalVariable(name: "loadStart", scope: !301, file: !2, line: 105, type: !169)
!304 = !DILocalVariable(name: "__r2l3", scope: !305, file: !2, line: 118, type: !169)
!305 = distinct !DILexicalBlock(scope: !306, file: !2, line: 118, column: 40)
!306 = distinct !DILexicalBlock(scope: !301, file: !2, line: 118, column: 8)
!307 = !DILocalVariable(name: "__r2l4", scope: !305, file: !2, line: 118, type: !308)
!308 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!309 = !DILocalVariable(name: "__r2l5", scope: !310, file: !2, line: 120, type: !43)
!310 = distinct !DILexicalBlock(scope: !301, file: !2, line: 120, column: 6)
!311 = !DILocalVariable(name: "__r2l6", scope: !312, file: !2, line: 121, type: !43)
!312 = distinct !DILexicalBlock(scope: !301, file: !2, line: 121, column: 6)
!313 = !DILocalVariable(name: "k", scope: !314, file: !2, line: 130, type: !43)
!314 = distinct !DILexicalBlock(scope: !301, file: !2, line: 123, column: 5)
!315 = !DILocation(line: 105, column: 24, scope: !301, atomGroup: 1, atomRank: 2)
!316 = !DILocation(line: 0, scope: !301)
!317 = !DILocation(line: 107, column: 5, scope: !301)
!318 = !DILocation(line: 108, column: 5, scope: !301)
!319 = !DILocation(line: 109, column: 5, scope: !301)
!320 = !DILocation(line: 110, column: 5, scope: !301)
!321 = !DILocation(line: 113, column: 5, scope: !301)
!322 = !DILocation(line: 118, column: 8, scope: !306)
!323 = !DILocation(line: 118, column: 8, scope: !306, atomGroup: 2, atomRank: 2)
!324 = !DILocation(line: 118, column: 8, scope: !306, atomGroup: 2, atomRank: 1)
!325 = !DILocation(line: 118, column: 64, scope: !305)
!326 = !DILocation(line: 118, column: 93, scope: !305, atomGroup: 3, atomRank: 2)
!327 = !DILocation(line: 0, scope: !305)
!328 = !DILocation(line: 118, column: 170, scope: !305)
!329 = !DILocation(line: 118, column: 39, scope: !306)
!330 = !DILocation(line: 120, column: 49, scope: !310)
!331 = !DILocation(line: 120, column: 30, scope: !310, atomGroup: 5, atomRank: 2)
!332 = !DILocation(line: 0, scope: !310)
!333 = !DILocation(line: 120, column: 79, scope: !310)
!334 = !DILocation(line: 121, column: 49, scope: !312)
!335 = !DILocation(line: 121, column: 30, scope: !312, atomGroup: 6, atomRank: 2)
!336 = !DILocation(line: 0, scope: !312)
!337 = !DILocation(line: 121, column: 79, scope: !312)
!338 = !DILocation(line: 0, scope: !314)
!339 = !DILocation(line: 132, column: 25, scope: !340)
!340 = distinct !DILexicalBlock(scope: !314, file: !2, line: 132, column: 9)
!341 = !DILocation(line: 132, column: 23, scope: !340, atomGroup: 18, atomRank: 2)
!342 = !DILocation(line: 132, column: 44, scope: !340, atomGroup: 18, atomRank: 1)
!343 = !DILocation(line: 132, column: 47, scope: !340)
!344 = !DILocation(line: 132, column: 65, scope: !340)
!345 = !DILocation(line: 132, column: 9, scope: !314, atomGroup: 9, atomRank: 1)
!346 = !DILocation(line: 133, column: 32, scope: !347, atomGroup: 10, atomRank: 2)
!347 = distinct !DILexicalBlock(scope: !340, file: !2, line: 132, column: 76)
!348 = !DILocation(line: 133, column: 13, scope: !347)
!349 = !DILocation(line: 133, column: 30, scope: !347, atomGroup: 10, atomRank: 1)
!350 = !DILocation(line: 134, column: 39, scope: !351)
!351 = distinct !DILexicalBlock(scope: !347, file: !2, line: 134, column: 17)
!352 = !DILocation(line: 134, column: 34, scope: !351, atomGroup: 11, atomRank: 2)
!353 = !DILocation(line: 134, column: 34, scope: !351, atomGroup: 11, atomRank: 1)
!354 = !DILocation(line: 137, column: 32, scope: !347, atomGroup: 13, atomRank: 2)
!355 = !DILocation(line: 137, column: 28, scope: !347, atomGroup: 13, atomRank: 1)
!356 = !DILocation(line: 132, column: 23, scope: !340, atomGroup: 8, atomRank: 2)
!357 = !DILocation(line: 132, column: 44, scope: !340, atomGroup: 8, atomRank: 1)
!358 = distinct !{!358, !359, !360}
!359 = !DILocation(line: 132, column: 9, scope: !314)
!360 = !DILocation(line: 138, column: 9, scope: !314)
!361 = !DILocation(line: 141, column: 5, scope: !301, atomGroup: 17, atomRank: 1)
!362 = !DISubprogram(name: "Port_StoryPresentationClock", scope: !2, file: !2, line: 102, type: !363, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!363 = !DISubroutineType(types: !364)
!364 = !{!169}
!365 = !DISubprogram(name: "BtlObj_Init", scope: !2, file: !2, line: 26, type: !259, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!366 = !DISubprogram(name: "Gsc_InitDefault", scope: !2, file: !2, line: 28, type: !367, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!367 = !DISubroutineType(types: !368)
!368 = !{null, !369}
!369 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !43, size: 64)
!370 = !DISubprogram(name: "BtlScript_Init", scope: !2, file: !2, line: 31, type: !201, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!371 = !DISubprogram(name: "BtlLoad_PushInitialJob", scope: !220, file: !220, line: 195, type: !201, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!372 = !DISubprogram(name: "Load_RunBattleBlocking", scope: !2, file: !2, line: 112, type: !201, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!373 = !DISubprogram(name: "getenv", scope: !2, file: !2, line: 103, type: !374, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!374 = !DISubroutineType(types: !375)
!375 = !{!308, !376}
!376 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !377, size: 64)
!377 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4)
!378 = !DISubprogram(name: "printf", scope: !2, file: !2, line: 104, type: !379, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!379 = !DISubroutineType(types: !380)
!380 = !{!44, !376, null}
!381 = !DISubprogram(name: "BtlObj_CreateChara", scope: !2, file: !2, line: 25, type: !272, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!382 = !DISubprogram(name: "BattleSide_GetModelSlot", scope: !218, file: !218, line: 188, type: !272, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!383 = !DISubprogram(name: "BattleSide_SetObjId", scope: !218, file: !218, line: 189, type: !384, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!384 = !DISubroutineType(types: !385)
!385 = !{null, !43, !43}
!386 = !DISubprogram(name: "Port_FightExtras", scope: !2, file: !2, line: 129, type: !387, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!387 = !DISubroutineType(types: !388)
!388 = !{!44}
!389 = distinct !DISubprogram(name: "Battle_Unload", scope: !2, file: !2, line: 145, type: !262, scopeLine: 145, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, keyInstructions: true)
!390 = !DILocation(line: 146, column: 5, scope: !389)
!391 = !DILocation(line: 147, column: 5, scope: !389)
!392 = !DILocation(line: 148, column: 5, scope: !389)
!393 = !DILocation(line: 149, column: 5, scope: !389)
!394 = !DILocation(line: 150, column: 5, scope: !389, atomGroup: 1, atomRank: 1)
!395 = !DISubprogram(name: "BtlObj_Term", scope: !2, file: !2, line: 27, type: !201, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!396 = !DISubprogram(name: "BtlLoad_FreeAll", scope: !220, file: !220, line: 196, type: !201, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!397 = !DISubprogram(name: "BtlScript_Free", scope: !2, file: !2, line: 33, type: !201, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!398 = !DISubprogram(name: "Gsc_Exit", scope: !2, file: !2, line: 29, type: !201, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!399 = distinct !DISubprogram(name: "Port_UltimatePoolRoster", scope: !2, file: !2, line: 157, type: !400, scopeLine: 157, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !403, keyInstructions: true)
!400 = !DISubroutineType(types: !401)
!401 = !{!44, !402, !402, !44}
!402 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !44, size: 64)
!403 = !{!404, !405, !406, !407, !410, !411}
!404 = !DILocalVariable(name: "ids", arg: 1, scope: !399, file: !2, line: 157, type: !402)
!405 = !DILocalVariable(name: "costumes", arg: 2, scope: !399, file: !2, line: 157, type: !402)
!406 = !DILocalVariable(name: "foughtOnly", arg: 3, scope: !399, file: !2, line: 157, type: !44)
!407 = !DILocalVariable(name: "pool", scope: !399, file: !2, line: 158, type: !408)
!408 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !409, size: 32)
!409 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !140)
!410 = !DILocalVariable(name: "count", scope: !399, file: !2, line: 159, type: !44)
!411 = !DILocalVariable(name: "i", scope: !399, file: !2, line: 160, type: !44)
!412 = !DILocation(line: 0, scope: !399)
!413 = !DILocation(line: 159, column: 23, scope: !399, atomGroup: 2, atomRank: 2)
!414 = !DILocation(line: 161, column: 9, scope: !415, atomGroup: 3, atomRank: 2)
!415 = distinct !DILexicalBlock(scope: !399, file: !2, line: 161, column: 9)
!416 = !DILocation(line: 161, column: 20, scope: !415, atomGroup: 3, atomRank: 1)
!417 = !DILocation(line: 161, column: 29, scope: !415)
!418 = !DILocation(line: 161, column: 41, scope: !415)
!419 = !DILocation(line: 161, column: 33, scope: !415, atomGroup: 4, atomRank: 2)
!420 = !DILocation(line: 161, column: 20, scope: !415, atomGroup: 4, atomRank: 1)
!421 = !DILocation(line: 163, column: 15, scope: !422, atomGroup: 6, atomRank: 1)
!422 = distinct !DILexicalBlock(scope: !399, file: !2, line: 163, column: 9)
!423 = !DILocation(line: 165, column: 19, scope: !424, atomGroup: 19, atomRank: 1)
!424 = distinct !DILexicalBlock(scope: !399, file: !2, line: 165, column: 5)
!425 = !DILocation(line: 165, column: 5, scope: !399, atomGroup: 20, atomRank: 1)
!426 = !DILocation(line: 166, column: 35, scope: !427, atomGroup: 11, atomRank: 2)
!427 = distinct !DILexicalBlock(scope: !424, file: !2, line: 165, column: 33)
!428 = !DILocation(line: 166, column: 16, scope: !427, atomGroup: 11, atomRank: 1)
!429 = !DILocation(line: 167, column: 40, scope: !427, atomGroup: 12, atomRank: 2)
!430 = !DILocation(line: 167, column: 21, scope: !427, atomGroup: 12, atomRank: 1)
!431 = !DILocation(line: 165, column: 19, scope: !424, atomGroup: 9, atomRank: 1)
!432 = !DILocation(line: 165, column: 5, scope: !399, atomGroup: 10, atomRank: 1)
!433 = distinct !{!433, !434, !435}
!434 = !DILocation(line: 165, column: 5, scope: !399)
!435 = !DILocation(line: 168, column: 5, scope: !399)
!436 = !DILocation(line: 166, column: 35, scope: !427, atomGroup: 21, atomRank: 2)
!437 = !DILocation(line: 166, column: 9, scope: !427)
!438 = !DILocation(line: 166, column: 16, scope: !427, atomGroup: 21, atomRank: 1)
!439 = !DILocation(line: 167, column: 40, scope: !427, atomGroup: 22, atomRank: 2)
!440 = !DILocation(line: 167, column: 9, scope: !427)
!441 = !DILocation(line: 167, column: 21, scope: !427, atomGroup: 22, atomRank: 1)
!442 = !DILocation(line: 165, column: 19, scope: !424, atomGroup: 24, atomRank: 1)
!443 = !DILocation(line: 165, column: 5, scope: !399, atomGroup: 25, atomRank: 1)
!444 = !DILocation(line: 166, column: 35, scope: !427, atomGroup: 26, atomRank: 2)
!445 = !DILocation(line: 166, column: 16, scope: !427, atomGroup: 26, atomRank: 1)
!446 = !DILocation(line: 167, column: 40, scope: !427, atomGroup: 27, atomRank: 2)
!447 = !DILocation(line: 167, column: 21, scope: !427, atomGroup: 27, atomRank: 1)
!448 = !DILocation(line: 165, column: 19, scope: !424, atomGroup: 29, atomRank: 1)
!449 = !DILocation(line: 165, column: 5, scope: !399, atomGroup: 30, atomRank: 1)
!450 = !DILocation(line: 166, column: 35, scope: !427, atomGroup: 31, atomRank: 2)
!451 = !DILocation(line: 166, column: 16, scope: !427, atomGroup: 31, atomRank: 1)
!452 = !DILocation(line: 167, column: 40, scope: !427, atomGroup: 32, atomRank: 2)
!453 = !DILocation(line: 167, column: 21, scope: !427, atomGroup: 32, atomRank: 1)
!454 = !DILocation(line: 165, column: 19, scope: !424, atomGroup: 34, atomRank: 1)
!455 = !DILocation(line: 165, column: 5, scope: !399, atomGroup: 35, atomRank: 1)
!456 = !DILocation(line: 166, column: 35, scope: !427, atomGroup: 36, atomRank: 2)
!457 = !DILocation(line: 166, column: 16, scope: !427, atomGroup: 36, atomRank: 1)
!458 = !DILocation(line: 167, column: 40, scope: !427, atomGroup: 37, atomRank: 2)
!459 = !DILocation(line: 167, column: 21, scope: !427, atomGroup: 37, atomRank: 1)
!460 = !DILocation(line: 165, column: 19, scope: !424, atomGroup: 39, atomRank: 1)
!461 = !DILocation(line: 165, column: 5, scope: !399, atomGroup: 40, atomRank: 1)
!462 = !DILocation(line: 166, column: 35, scope: !427, atomGroup: 41, atomRank: 2)
!463 = !DILocation(line: 166, column: 16, scope: !427, atomGroup: 41, atomRank: 1)
!464 = !DILocation(line: 167, column: 40, scope: !427, atomGroup: 42, atomRank: 2)
!465 = !DILocation(line: 167, column: 21, scope: !427, atomGroup: 42, atomRank: 1)
!466 = !DILocation(line: 165, column: 19, scope: !424, atomGroup: 44, atomRank: 1)
!467 = !DILocation(line: 165, column: 5, scope: !399, atomGroup: 45, atomRank: 1)
!468 = !DILocation(line: 166, column: 35, scope: !427, atomGroup: 46, atomRank: 2)
!469 = !DILocation(line: 166, column: 16, scope: !427, atomGroup: 46, atomRank: 1)
!470 = !DILocation(line: 167, column: 40, scope: !427, atomGroup: 47, atomRank: 2)
!471 = !DILocation(line: 167, column: 21, scope: !427, atomGroup: 47, atomRank: 1)
!472 = !DILocation(line: 165, column: 19, scope: !424, atomGroup: 49, atomRank: 1)
!473 = !DILocation(line: 165, column: 5, scope: !399, atomGroup: 50, atomRank: 1)
!474 = !DILocation(line: 166, column: 35, scope: !427, atomGroup: 51, atomRank: 2)
!475 = !DILocation(line: 166, column: 16, scope: !427, atomGroup: 51, atomRank: 1)
!476 = !DILocation(line: 167, column: 40, scope: !427, atomGroup: 52, atomRank: 2)
!477 = !DILocation(line: 167, column: 21, scope: !427, atomGroup: 52, atomRank: 1)
!478 = !DILocation(line: 165, column: 5, scope: !399, atomGroup: 55, atomRank: 1)
!479 = !DILocation(line: 165, scope: !399, atomGroup: 8, atomRank: 1)
!480 = !DILocation(line: 169, column: 5, scope: !399, atomGroup: 16, atomRank: 1)

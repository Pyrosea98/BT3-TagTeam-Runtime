; ModuleID = '/src/src/battle/battle.c'
source_filename = "/src/src/battle/battle.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

@.str = private unnamed_addr constant [28 x i8] c"after Snd_StopBankAndResume\00", align 1, !dbg !0
@.str.1 = private unnamed_addr constant [23 x i8] c"after Battle_ResetWork\00", align 1, !dbg !7
@.str.2 = private unnamed_addr constant [21 x i8] c"after BtlScene_Reset\00", align 1, !dbg !12
@.str.3 = private unnamed_addr constant [18 x i8] c"after StgFx_Reset\00", align 1, !dbg !17
@.str.4 = private unnamed_addr constant [20 x i8] c"after BtlGame_Reset\00", align 1, !dbg !22
@.str.5 = private unnamed_addr constant [21 x i8] c"after BtlStage_Reset\00", align 1, !dbg !27
@.str.6 = private unnamed_addr constant [23 x i8] c"after BtlChar_ResetAll\00", align 1, !dbg !29
@.str.7 = private unnamed_addr constant [20 x i8] c"after Fade_ResetAll\00", align 1, !dbg !31
@.str.8 = private unnamed_addr constant [17 x i8] c"after Fade_Start\00", align 1, !dbg !33
@.str.9 = private unnamed_addr constant [18 x i8] c"after Battle_Load\00", align 1, !dbg !38
@.str.10 = private unnamed_addr constant [17 x i8] c"after StgFx_Init\00", align 1, !dbg !40
@.str.11 = private unnamed_addr constant [25 x i8] c"after StgModel_InitStage\00", align 1, !dbg !42
@.str.12 = private unnamed_addr constant [24 x i8] c"before BtlChar_AllocAll\00", align 1, !dbg !47
@gPortExtraObjs = external local_unnamed_addr global i32, align 4
@.str.13 = private unnamed_addr constant [20 x i8] c"after BtlAiMgr_Init\00", align 1, !dbg !52
@.str.14 = private unnamed_addr constant [18 x i8] c"after BtlCam_Init\00", align 1, !dbg !54
@.str.15 = private unnamed_addr constant [18 x i8] c"after StgNav_Init\00", align 1, !dbg !56
@.str.16 = private unnamed_addr constant [19 x i8] c"after BtlGame_Init\00", align 1, !dbg !58
@.str.17 = private unnamed_addr constant [14 x i8] c"after Ot_Init\00", align 1, !dbg !63
@.str.18 = private unnamed_addr constant [20 x i8] c"after BtlScene_Init\00", align 1, !dbg !68
@.str.19 = private unnamed_addr constant [21 x i8] c"after Battle_Restart\00", align 1, !dbg !70
@.str.20 = private unnamed_addr constant [35 x i8] c"update: after BtlChars_UpdateInput\00", align 1, !dbg !72
@.str.21 = private unnamed_addr constant [34 x i8] c"update: after BtlChars_UpdateMain\00", align 1, !dbg !77
@.str.22 = private unnamed_addr constant [30 x i8] c"update: after BtlScene_Update\00", align 1, !dbg !82
@.str.23 = private unnamed_addr constant [28 x i8] c"update: after EftDet_Update\00", align 1, !dbg !87
@.str.24 = private unnamed_addr constant [34 x i8] c"update: after BtlScene_PostUpdate\00", align 1, !dbg !89
@.str.25 = private unnamed_addr constant [33 x i8] c"update: after BtlChars_PostScene\00", align 1, !dbg !91
@.str.26 = private unnamed_addr constant [40 x i8] c"update: after BtlScene_CheckStageChange\00", align 1, !dbg !96
@.str.27 = private unnamed_addr constant [39 x i8] c"update: after BtlLoad_PollCharaRequest\00", align 1, !dbg !101
@.str.28 = private unnamed_addr constant [40 x i8] c"update: after BtlLoad_PollObjectRequest\00", align 1, !dbg !106
@.str.29 = private unnamed_addr constant [30 x i8] c"update: after BtlStage_Update\00", align 1, !dbg !108
@.str.30 = private unnamed_addr constant [32 x i8] c"update: after BtlCam_SelectView\00", align 1, !dbg !110
@.str.31 = private unnamed_addr constant [32 x i8] c"update: after BtlCam_UpdateView\00", align 1, !dbg !115
@.str.32 = private unnamed_addr constant [32 x i8] c"update: after BtlChars_EndFrame\00", align 1, !dbg !117
@.str.33 = private unnamed_addr constant [31 x i8] c"update: after BtlObj_UpdateAll\00", align 1, !dbg !119
@.str.34 = private unnamed_addr constant [31 x i8] c"update: after BtlCam_ApplyView\00", align 1, !dbg !124
@.str.35 = private unnamed_addr constant [38 x i8] c"update: after BtlObj_UpdateVisibility\00", align 1, !dbg !126
@.str.36 = private unnamed_addr constant [38 x i8] c"update: after BtlObj_FinishVisibility\00", align 1, !dbg !131
@.str.37 = private unnamed_addr constant [37 x i8] c"update: after BtlScene_SetSingleView\00", align 1, !dbg !133
@gBattleProf = external global [0 x i32], align 4
@gBtlCamView = external local_unnamed_addr global i32, align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @Battle_Restart() local_unnamed_addr #0 !dbg !149 {
  tail call void @PortPanels_SetSceneVisible(i32 noundef 0) #3, !dbg !155
  tail call void @Port_Fx_Clear() #3, !dbg !156
  tail call void @Snd_StopBankAndResume(i32 noundef 60) #3, !dbg !158
  %1 = tail call i32 @Port_HeapCheck(ptr noundef nonnull @.str) #3, !dbg !159
  tail call void @Battle_ResetWork() #3, !dbg !160
  %2 = tail call i32 @Port_HeapCheck(ptr noundef nonnull @.str.1) #3, !dbg !161
  tail call void @BtlScene_Reset(i32 noundef 0) #3, !dbg !162
  %3 = tail call i32 @Port_HeapCheck(ptr noundef nonnull @.str.2) #3, !dbg !163
  tail call void @StgFx_Reset() #3, !dbg !164
  %4 = tail call i32 @Port_HeapCheck(ptr noundef nonnull @.str.3) #3, !dbg !165
  tail call void @BtlGame_Reset() #3, !dbg !166
  %5 = tail call i32 @Port_HeapCheck(ptr noundef nonnull @.str.4) #3, !dbg !167
  tail call void @BtlStage_Reset() #3, !dbg !168
  %6 = tail call i32 @Port_HeapCheck(ptr noundef nonnull @.str.5) #3, !dbg !169
  tail call void @BtlChar_ResetAll() #3, !dbg !170
  %7 = tail call i32 @Port_HeapCheck(ptr noundef nonnull @.str.6) #3, !dbg !171
  tail call void @Fade_ResetAll() #3, !dbg !172
  %8 = tail call i32 @Port_HeapCheck(ptr noundef nonnull @.str.7) #3, !dbg !173
  tail call void @Fade_Start(i32 noundef 0, i32 noundef 1, float noundef 1.000000e+00) #3, !dbg !174
  %9 = tail call i32 @Port_HeapCheck(ptr noundef nonnull @.str.8) #3, !dbg !175
  tail call void @PortPanels_SetSceneVisible(i32 noundef 1) #3, !dbg !176
  ret i32 0, !dbg !177
}

; Function Attrs: noimplicitfloat
declare !dbg !178 dso_local void @PortPanels_SetSceneVisible(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !181 dso_local void @Port_Fx_Clear() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !184 dso_local void @Snd_StopBankAndResume(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !187 dso_local i32 @Port_HeapCheck(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !192 dso_local void @Battle_ResetWork() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !193 dso_local void @BtlScene_Reset(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !194 dso_local void @StgFx_Reset() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !195 dso_local void @BtlGame_Reset() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !196 dso_local void @BtlStage_Reset() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !197 dso_local void @BtlChar_ResetAll() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !198 dso_local void @Fade_ResetAll() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !199 dso_local void @Fade_Start(i32 noundef, i32 noundef, float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @Battle_Init() local_unnamed_addr #0 !dbg !204 {
  tail call void @Battle_Load() #3, !dbg !205
  %1 = tail call i32 @Port_HeapCheck(ptr noundef nonnull @.str.9) #3, !dbg !206
  tail call void @StgFx_Init() #3, !dbg !207
  %2 = tail call i32 @Port_HeapCheck(ptr noundef nonnull @.str.10) #3, !dbg !208
  tail call void @StgModel_InitStage() #3, !dbg !209
  %3 = tail call i32 @Port_HeapCheck(ptr noundef nonnull @.str.11) #3, !dbg !210
  %4 = tail call i32 @Port_HeapCheck(ptr noundef nonnull @.str.12) #3, !dbg !211
  %5 = load i32, ptr @gPortExtraObjs, align 4, !dbg !212
  %6 = add nsw i32 %5, 2, !dbg !214
  tail call void @BtlChar_AllocAll(i32 noundef %6) #3, !dbg !215
  tail call void @BtlAiMgr_Init() #3, !dbg !216
  %7 = tail call i32 @Port_HeapCheck(ptr noundef nonnull @.str.13) #3, !dbg !217
  tail call void @BtlCam_Init() #3, !dbg !218
  %8 = tail call i32 @Port_HeapCheck(ptr noundef nonnull @.str.14) #3, !dbg !219
  tail call void @StgNav_Init() #3, !dbg !220
  %9 = tail call i32 @Port_HeapCheck(ptr noundef nonnull @.str.15) #3, !dbg !221
  tail call void @BtlGame_Init() #3, !dbg !222
  %10 = tail call i32 @Port_HeapCheck(ptr noundef nonnull @.str.16) #3, !dbg !223
  tail call void @Ot_Init() #3, !dbg !224
  %11 = tail call i32 @Port_HeapCheck(ptr noundef nonnull @.str.17) #3, !dbg !225
  tail call void @BtlScene_Init(i32 noundef 0) #3, !dbg !226
  %12 = tail call i32 @Port_HeapCheck(ptr noundef nonnull @.str.18) #3, !dbg !227
  %13 = tail call i32 @Battle_Restart() #4, !dbg !228
  %14 = tail call i32 @Port_HeapCheck(ptr noundef nonnull @.str.19) #3, !dbg !229
  ret i32 0, !dbg !230
}

; Function Attrs: noimplicitfloat
declare !dbg !231 dso_local void @Battle_Load() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !232 dso_local void @StgFx_Init() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !233 dso_local void @StgModel_InitStage() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !234 dso_local void @BtlChar_AllocAll(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !235 dso_local void @BtlAiMgr_Init() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !236 dso_local void @BtlCam_Init() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !237 dso_local void @StgNav_Init() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !238 dso_local void @BtlGame_Init() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !239 dso_local void @Ot_Init() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !240 dso_local void @BtlScene_Init(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @Battle_Term() local_unnamed_addr #0 !dbg !241 {
  tail call void @BattleResult_Finish() #3, !dbg !242
  tail call void @Port_Fx_Clear() #3, !dbg !243
  tail call void @Adx_StopAll() #3, !dbg !245
  tail call void @BtlChar_FreeAll() #3, !dbg !246
  tail call void @BtlCam_Term() #3, !dbg !247
  tail call void @BtlScene_Term() #3, !dbg !248
  tail call void @Ot_Term() #3, !dbg !249
  tail call void @StgFx_Term() #3, !dbg !250
  tail call void @BtlStage_Term() #3, !dbg !251
  tail call void @BtlAiMgr_Term() #3, !dbg !252
  tail call void @StgNav_Term() #3, !dbg !253
  tail call void @BtlGame_Term() #3, !dbg !254
  tail call void @Battle_Unload() #3, !dbg !255
  tail call void @Fade_ResetAll() #3, !dbg !256
  tail call void @Dma_ResetBuffers() #3, !dbg !257
  tail call void @Job_Clear() #3, !dbg !258
  ret i32 0, !dbg !259
}

; Function Attrs: noimplicitfloat
declare !dbg !260 dso_local void @BattleResult_Finish() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !261 dso_local void @Adx_StopAll() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !263 dso_local void @BtlChar_FreeAll() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !264 dso_local void @BtlCam_Term() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !265 dso_local void @BtlScene_Term() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !266 dso_local void @Ot_Term() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !267 dso_local void @StgFx_Term() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !268 dso_local void @BtlStage_Term() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !269 dso_local void @BtlAiMgr_Term() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !270 dso_local void @StgNav_Term() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !271 dso_local void @BtlGame_Term() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !272 dso_local void @Battle_Unload() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !273 dso_local void @Dma_ResetBuffers() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !275 dso_local void @Job_Clear() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Battle_Update() local_unnamed_addr #0 !dbg !277 {
  tail call void @BtlChars_UpdateInput() #3, !dbg !281
  %1 = tail call i32 @Port_HeapCheck(ptr noundef nonnull @.str.20) #3, !dbg !282
  tail call void @BtlChars_UpdateMain() #3, !dbg !283
  %2 = tail call i32 @Port_HeapCheck(ptr noundef nonnull @.str.21) #3, !dbg !284
  tail call void @BtlScene_Update() #3, !dbg !285
  %3 = tail call i32 @Port_HeapCheck(ptr noundef nonnull @.str.22) #3, !dbg !286
  tail call void @EftDet_Update() #3, !dbg !287
  %4 = tail call i32 @Port_HeapCheck(ptr noundef nonnull @.str.23) #3, !dbg !288
  tail call void @BtlScene_PostUpdate() #3, !dbg !289
  %5 = tail call i32 @Port_HeapCheck(ptr noundef nonnull @.str.24) #3, !dbg !290
  tail call void @BtlChars_PostScene() #3, !dbg !291
  %6 = tail call i32 @Port_HeapCheck(ptr noundef nonnull @.str.25) #3, !dbg !292
  tail call void @BtlScene_CheckStageChange() #3, !dbg !293
  %7 = tail call i32 @Port_HeapCheck(ptr noundef nonnull @.str.26) #3, !dbg !294
  tail call void @BtlLoad_PollCharaRequest() #3, !dbg !295
  %8 = tail call i32 @Port_HeapCheck(ptr noundef nonnull @.str.27) #3, !dbg !296
  tail call void @BtlLoad_PollObjectRequest() #3, !dbg !297
  %9 = tail call i32 @Port_HeapCheck(ptr noundef nonnull @.str.28) #3, !dbg !298
  tail call void @BtlStage_Update() #3, !dbg !299
  %10 = tail call i32 @Port_HeapCheck(ptr noundef nonnull @.str.29) #3, !dbg !300
  tail call void @BtlCam_SelectView(i32 noundef 0) #3, !dbg !301
  %11 = tail call i32 @Port_HeapCheck(ptr noundef nonnull @.str.30) #3, !dbg !302
  tail call void @BtlCam_UpdateView(i32 noundef 0) #3, !dbg !303
  %12 = tail call i32 @Port_HeapCheck(ptr noundef nonnull @.str.31) #3, !dbg !304
  tail call void @BtlCam_SelectView(i32 noundef 1) #3, !dbg !305
  %13 = tail call i32 @Port_HeapCheck(ptr noundef nonnull @.str.30) #3, !dbg !306
  tail call void @BtlCam_UpdateView(i32 noundef 1) #3, !dbg !307
  %14 = tail call i32 @Port_HeapCheck(ptr noundef nonnull @.str.31) #3, !dbg !308
  %15 = tail call i32 @BtlCam_UpdateOverride() #3, !dbg !309
    #dbg_value(i32 %15, !280, !DIExpression(), !310)
  tail call void @BtlChars_EndFrame() #3, !dbg !311
  %16 = tail call i32 @Port_HeapCheck(ptr noundef nonnull @.str.32) #3, !dbg !312
  tail call void @BtlObj_UpdateAll() #3, !dbg !313
  tail call void @Port_StoryFinalizeGeometry() #3, !dbg !314
  tail call void @Port_ExtraConsumedUpdate() #3, !dbg !316
  %17 = tail call i32 @Port_HeapCheck(ptr noundef nonnull @.str.33) #3, !dbg !318
  %18 = tail call i32 @Battle_IsSplitScreen() #3, !dbg !319
  %19 = icmp eq i32 %18, 0, !dbg !321
  %20 = icmp ne i32 %15, 0
  %21 = select i1 %19, i1 true, i1 %20, !dbg !322
  br i1 %21, label %28, label %22, !dbg !322

22:                                               ; preds = %0
    #dbg_value(i32 0, !279, !DIExpression(), !310)
  tail call void @BtlCam_SelectView(i32 noundef 0) #3, !dbg !323
  %23 = tail call i32 @Port_HeapCheck(ptr noundef nonnull @.str.30) #3, !dbg !327
  tail call void @BtlCam_ApplyView(i32 noundef 0) #3, !dbg !328
  %24 = tail call i32 @Port_HeapCheck(ptr noundef nonnull @.str.34) #3, !dbg !329
  tail call void @BtlObj_UpdateVisibility(i32 noundef 0) #3, !dbg !330
  %25 = tail call i32 @Port_HeapCheck(ptr noundef nonnull @.str.35) #3, !dbg !331
    #dbg_value(i32 1, !279, !DIExpression(), !310)
  tail call void @BtlCam_SelectView(i32 noundef 1) #3, !dbg !323
  %26 = tail call i32 @Port_HeapCheck(ptr noundef nonnull @.str.30) #3, !dbg !327
  tail call void @BtlCam_ApplyView(i32 noundef 0) #3, !dbg !328
  %27 = tail call i32 @Port_HeapCheck(ptr noundef nonnull @.str.34) #3, !dbg !329
    #dbg_value(i32 2, !279, !DIExpression(), !310)
  br label %28, !dbg !332

28:                                               ; preds = %0, %22
  %29 = phi i32 [ 1, %22 ], [ 0, %0 ]
  tail call void @BtlObj_UpdateVisibility(i32 noundef %29) #3, !dbg !333
  %30 = tail call i32 @Port_HeapCheck(ptr noundef nonnull @.str.35) #3, !dbg !333
  tail call void @BtlObj_FinishVisibility(i32 noundef %29) #3, !dbg !333
  %31 = tail call i32 @Port_HeapCheck(ptr noundef nonnull @.str.36) #3, !dbg !333
  tail call void @BtlScene_SetSingleView(i32 noundef %15) #3, !dbg !334
  %32 = tail call i32 @Port_HeapCheck(ptr noundef nonnull @.str.37) #3, !dbg !335
  %33 = tail call ptr @Battle_GetWork() #3, !dbg !336
  %34 = getelementptr inbounds nuw i8, ptr %33, i64 6640, !dbg !339
  %35 = load i64, ptr %34, align 8, !dbg !339
  %36 = and i64 %35, 256, !dbg !340
  %37 = icmp eq i64 %36, 0, !dbg !341
  br i1 %37, label %38, label %39, !dbg !342

38:                                               ; preds = %28
  tail call void @Port_Fx_Tick() #3, !dbg !343
  tail call void @Port_BloodProgressTick() #3, !dbg !345
  br label %39, !dbg !346

39:                                               ; preds = %38, %28
  %40 = icmp eq i32 %15, 0, !dbg !347
  %41 = zext i1 %40 to i32, !dbg !348
  ret i32 %41, !dbg !349
}

; Function Attrs: noimplicitfloat
declare !dbg !350 dso_local void @BtlChars_UpdateInput() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !351 dso_local void @BtlChars_UpdateMain() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !352 dso_local void @BtlScene_Update() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !353 dso_local void @EftDet_Update() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !354 dso_local void @BtlScene_PostUpdate() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !355 dso_local void @BtlChars_PostScene() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !356 dso_local void @BtlScene_CheckStageChange() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !357 dso_local void @BtlLoad_PollCharaRequest() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !358 dso_local void @BtlLoad_PollObjectRequest() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !359 dso_local void @BtlStage_Update() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !360 dso_local void @BtlCam_SelectView(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !361 dso_local void @BtlCam_UpdateView(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !362 dso_local i32 @BtlCam_UpdateOverride() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !363 dso_local void @BtlChars_EndFrame() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !364 dso_local void @BtlObj_UpdateAll() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !365 dso_local void @Port_StoryFinalizeGeometry() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !366 dso_local void @Port_ExtraConsumedUpdate() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !367 dso_local i32 @Battle_IsSplitScreen() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !369 dso_local void @BtlCam_ApplyView(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !370 dso_local void @BtlObj_UpdateVisibility(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !371 dso_local void @BtlObj_FinishVisibility(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !372 dso_local void @BtlScene_SetSingleView(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !373 dso_local ptr @Battle_GetWork() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !543 dso_local void @Port_Fx_Tick() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !544 dso_local void @Port_BloodProgressTick() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @Battle_Draw() local_unnamed_addr #0 !dbg !545 {
    #dbg_value(ptr addrspace(271) poison, !547, !DIExpression(), !550)
  %1 = load i32, ptr @gBtlCamView, align 4, !dbg !551
    #dbg_value(i32 %1, !549, !DIExpression(), !550)
  tail call void @Dbg_ProfMark(ptr noundef nonnull @gBattleProf) #3, !dbg !552
  tail call void @Gfx_MarkPass(i32 noundef 1) #3, !dbg !553
  tail call void @Port_ModHudCaptureView(i32 noundef 0, i32 noundef 1) #3, !dbg !554
  tail call void @StgModel_Cull(i32 noundef %1) #3, !dbg !556
  tail call void @StgModel_Draw(i32 noundef %1) #3, !dbg !557
  tail call void @Dbg_ProfColor(ptr noundef nonnull @gBattleProf, i32 noundef -2130755520) #3, !dbg !558
  tail call void @Dbg_ProfMark(ptr noundef nonnull @gBattleProf) #3, !dbg !559
  tail call void @Gfx_MarkPass(i32 noundef 3) #3, !dbg !560
  tail call void @StgFx_DrawPre() #3, !dbg !561
  tail call void @Dbg_ProfColor(ptr noundef nonnull @gBattleProf, i32 noundef -2130706433) #3, !dbg !562
  tail call void @Dbg_ProfMark(ptr noundef nonnull @gBattleProf) #3, !dbg !563
  tail call void @Gfx_MarkPass(i32 noundef 2) #3, !dbg !564
  tail call void @BtlObjDraw_Draw() #3, !dbg !565
  tail call void @Dbg_ProfColor(ptr noundef nonnull @gBattleProf, i32 noundef -2143224000) #3, !dbg !566
  tail call void @Dbg_ProfMark(ptr noundef nonnull @gBattleProf) #3, !dbg !567
  tail call void @Gfx_MarkPass(i32 noundef 3) #3, !dbg !568
  tail call void @StgFx_DrawNop() #3, !dbg !569
  tail call void @Dbg_ProfColor(ptr noundef nonnull @gBattleProf, i32 noundef -2130706433) #3, !dbg !570
  tail call void @Dbg_ProfMark(ptr noundef nonnull @gBattleProf) #3, !dbg !571
  tail call void @Gfx_MarkPass(i32 noundef 4) #3, !dbg !572
  tail call void @Gfx_AddDefaultEnv() #3, !dbg !573
  tail call void @BtlScene_Draw(i32 noundef 1) #3, !dbg !574
  tail call void @Ot_Draw() #3, !dbg !575
  tail call void @Dbg_ProfColor(ptr noundef nonnull @gBattleProf, i32 noundef -2143272705) #3, !dbg !576
  tail call void @Dbg_ProfMark(ptr noundef nonnull @gBattleProf) #3, !dbg !577
  tail call void @Gfx_MarkPass(i32 noundef 3) #3, !dbg !578
  tail call void @StgFx_DrawPost() #3, !dbg !579
  tail call void @Dbg_ProfColor(ptr noundef nonnull @gBattleProf, i32 noundef -2130706433) #3, !dbg !580
  tail call void @Dbg_ProfMark(ptr noundef nonnull @gBattleProf) #3, !dbg !581
  tail call void @Gfx_MarkPass(i32 noundef 0) #3, !dbg !582
  tail call void @BtlGame_Draw() #3, !dbg !583
  tail call void @Dbg_ProfColor(ptr noundef nonnull @gBattleProf, i32 noundef -2130755329) #3, !dbg !584
  tail call void @Dbg_ProfMark(ptr noundef nonnull @gBattleProf) #3, !dbg !585
  tail call void @Gfx_MarkPass(i32 noundef 0) #3, !dbg !586
  tail call void @Font_FlushAll() #3, !dbg !587
  tail call void @FontIcon_Stub23D1E0() #3, !dbg !588
  tail call void @Dbg_ProfColor(ptr noundef nonnull @gBattleProf, i32 noundef -2130755329) #3, !dbg !589
  tail call void @Dbg_ProfMark(ptr noundef nonnull @gBattleProf) #3, !dbg !590
  tail call void @Gfx_MarkPass(i32 noundef 3) #3, !dbg !591
  tail call void @StgFx_DrawOverlay() #3, !dbg !592
  tail call void @Dbg_ProfColor(ptr noundef nonnull @gBattleProf, i32 noundef -2130706433) #3, !dbg !593
  tail call void @Gfx_MarkPass(i32 noundef 0) #3, !dbg !594
  ret i32 0, !dbg !595
}

; Function Attrs: noimplicitfloat
declare !dbg !596 dso_local void @Dbg_ProfMark(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !600 dso_local void @Gfx_MarkPass(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !601 dso_local void @Port_ModHudCaptureView(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !604 dso_local void @StgModel_Cull(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !605 dso_local void @StgModel_Draw(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !606 dso_local void @Dbg_ProfColor(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !609 dso_local void @StgFx_DrawPre() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !610 dso_local void @BtlObjDraw_Draw() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !611 dso_local void @StgFx_DrawNop() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !612 dso_local void @Gfx_AddDefaultEnv() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !613 dso_local void @BtlScene_Draw(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !614 dso_local void @Ot_Draw() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !615 dso_local void @StgFx_DrawPost() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !616 dso_local void @BtlGame_Draw() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !617 dso_local void @Font_FlushAll() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !618 dso_local void @FontIcon_Stub23D1E0() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !619 dso_local void @StgFx_DrawOverlay() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @Battle_DrawSplit() local_unnamed_addr #0 !dbg !620 {
  %1 = tail call i32 @Port_QuadMode() #3, !dbg !623
  %2 = icmp eq i32 %1, 0, !dbg !626
  tail call void @Dbg_ProfMark(ptr noundef nonnull @gBattleProf) #3, !dbg !627
  tail call void @Gfx_MarkPass(i32 noundef 1) #3, !dbg !627
  br i1 %2, label %45, label %3, !dbg !628

3:                                                ; preds = %0
    #dbg_value(i32 0, !629, !DIExpression(), !641)
  tail call void @Port_QuadCams(i32 noundef 0) #3, !dbg !644
    #dbg_value(i32 0, !632, !DIExpression(), !641)
  %4 = tail call i32 @Port_QuadPassViews(i32 noundef 0) #3, !dbg !645
  %5 = icmp sgt i32 %4, 0, !dbg !646
  br i1 %5, label %6, label %14, !dbg !647

6:                                                ; preds = %3, %6
  %7 = phi i32 [ %11, %6 ], [ 0, %3 ]
    #dbg_value(i32 %7, !632, !DIExpression(), !641)
  tail call void @BtlCam_SelectView(i32 noundef %7) #3, !dbg !648
  tail call void @BtlCam_ApplyView(i32 noundef 1) #3, !dbg !649
  %8 = tail call i32 @Port_HudPartCount() #3, !dbg !650
    #dbg_value(i32 %8, !633, !DIExpression(), !651)
    #dbg_value(i32 %7, !640, !DIExpression(), !651)
  tail call void @Port_ModHudCaptureView(i32 noundef %7, i32 noundef %8) #3, !dbg !652
  %9 = load i32, ptr @gBtlCamView, align 4, !dbg !653
  tail call void @StgModel_Cull(i32 noundef %9) #3, !dbg !654
  %10 = load i32, ptr @gBtlCamView, align 4, !dbg !655
  tail call void @StgModel_Draw(i32 noundef %10) #3, !dbg !656
  %11 = add nuw nsw i32 %7, 1, !dbg !657
    #dbg_value(i32 %11, !632, !DIExpression(), !641)
  %12 = tail call i32 @Port_QuadPassViews(i32 noundef 0) #3, !dbg !645
  %13 = icmp slt i32 %11, %12, !dbg !658
  br i1 %13, label %6, label %14, !dbg !659, !llvm.loop !660

14:                                               ; preds = %6, %3
    #dbg_value(i32 1, !629, !DIExpression(), !641)
  tail call void @Port_QuadCams(i32 noundef 1) #3, !dbg !644
    #dbg_value(i32 0, !632, !DIExpression(), !641)
  %15 = tail call i32 @Port_QuadPassViews(i32 noundef 1) #3, !dbg !645
  %16 = icmp sgt i32 %15, 0, !dbg !663
  br i1 %16, label %17, label %26, !dbg !664

17:                                               ; preds = %14, %17
  %18 = phi i32 [ %23, %17 ], [ 0, %14 ]
    #dbg_value(i32 %18, !632, !DIExpression(), !641)
  tail call void @BtlCam_SelectView(i32 noundef %18) #3, !dbg !648
  tail call void @BtlCam_ApplyView(i32 noundef 1) #3, !dbg !649
  %19 = tail call i32 @Port_HudPartCount() #3, !dbg !665
    #dbg_value(i32 %19, !633, !DIExpression(), !651)
  %20 = add nuw nsw i32 %18, 2, !dbg !666
    #dbg_value(i32 %20, !640, !DIExpression(), !651)
  tail call void @Port_ModHudCaptureView(i32 noundef %20, i32 noundef %19) #3, !dbg !652
  %21 = load i32, ptr @gBtlCamView, align 4, !dbg !653
  tail call void @StgModel_Cull(i32 noundef %21) #3, !dbg !654
  %22 = load i32, ptr @gBtlCamView, align 4, !dbg !655
  tail call void @StgModel_Draw(i32 noundef %22) #3, !dbg !656
  %23 = add nuw nsw i32 %18, 1, !dbg !667
    #dbg_value(i32 %23, !632, !DIExpression(), !641)
  %24 = tail call i32 @Port_QuadPassViews(i32 noundef 1) #3, !dbg !645
  %25 = icmp slt i32 %23, %24, !dbg !668
  br i1 %25, label %17, label %26, !dbg !669, !llvm.loop !670

26:                                               ; preds = %17, %14
    #dbg_value(i32 2, !629, !DIExpression(), !641)
  tail call void @Port_QuadCams(i32 noundef 0) #3, !dbg !671
  tail call void @Dbg_ProfColor(ptr noundef nonnull @gBattleProf, i32 noundef -2130755520) #3, !dbg !672
  tail call void @Dbg_ProfMark(ptr noundef nonnull @gBattleProf) #3, !dbg !673
  tail call void @Gfx_MarkPass(i32 noundef 3) #3, !dbg !674
  tail call void @StgFx_DrawPre() #3, !dbg !675
  tail call void @Dbg_ProfColor(ptr noundef nonnull @gBattleProf, i32 noundef -2130706433) #3, !dbg !676
  tail call void @Dbg_ProfMark(ptr noundef nonnull @gBattleProf) #3, !dbg !677
  tail call void @Gfx_MarkPass(i32 noundef 2) #3, !dbg !678
  tail call void @BtlObjDraw_Draw() #3, !dbg !679
  tail call void @Port_QuadViews(i32 noundef 1) #3, !dbg !680
  tail call void @BtlObjDraw_Draw() #3, !dbg !681
  tail call void @Dbg_ProfColor(ptr noundef nonnull @gBattleProf, i32 noundef -2143224000) #3, !dbg !682
  tail call void @Dbg_ProfMark(ptr noundef nonnull @gBattleProf) #3, !dbg !683
  tail call void @Gfx_MarkPass(i32 noundef 3) #3, !dbg !684
  tail call void @StgFx_DrawNop() #3, !dbg !685
  tail call void @Dbg_ProfColor(ptr noundef nonnull @gBattleProf, i32 noundef -2130706433) #3, !dbg !686
  tail call void @Dbg_ProfMark(ptr noundef nonnull @gBattleProf) #3, !dbg !687
  tail call void @Gfx_MarkPass(i32 noundef 4) #3, !dbg !688
  tail call void @Gfx_AddDefaultEnv() #3, !dbg !689
    #dbg_value(i32 0, !629, !DIExpression(), !641)
  tail call void @Port_QuadCams(i32 noundef 0) #3, !dbg !690
    #dbg_value(i32 0, !632, !DIExpression(), !641)
  %27 = tail call i32 @Port_QuadPassViews(i32 noundef 0) #3, !dbg !693
  %28 = icmp sgt i32 %27, 0, !dbg !695
  br i1 %28, label %29, label %36, !dbg !696

29:                                               ; preds = %26, %29
  %30 = phi i32 [ %33, %29 ], [ 0, %26 ]
    #dbg_value(i32 %30, !632, !DIExpression(), !641)
  tail call void @BtlCam_SelectView(i32 noundef %30) #3, !dbg !697
  tail call void @BtlCam_ApplyView(i32 noundef 1) #3, !dbg !699
  %31 = icmp eq i32 %30, 0, !dbg !700
  %32 = zext i1 %31 to i32, !dbg !701
  tail call void @BtlScene_Draw(i32 noundef %32) #3, !dbg !702
  tail call void @Ot_Draw() #3, !dbg !703
  %33 = add nuw nsw i32 %30, 1, !dbg !704
    #dbg_value(i32 %33, !632, !DIExpression(), !641)
  %34 = tail call i32 @Port_QuadPassViews(i32 noundef 0) #3, !dbg !693
  %35 = icmp slt i32 %33, %34, !dbg !705
  br i1 %35, label %29, label %36, !dbg !706, !llvm.loop !707

36:                                               ; preds = %29, %26
    #dbg_value(i32 1, !629, !DIExpression(), !641)
  tail call void @Port_QuadCams(i32 noundef 1) #3, !dbg !690
    #dbg_value(i32 0, !632, !DIExpression(), !641)
  %37 = tail call i32 @Port_QuadPassViews(i32 noundef 1) #3, !dbg !693
  %38 = icmp sgt i32 %37, 0, !dbg !710
  br i1 %38, label %39, label %44, !dbg !711

39:                                               ; preds = %36, %39
  %40 = phi i32 [ %41, %39 ], [ 0, %36 ]
    #dbg_value(i32 %40, !632, !DIExpression(), !641)
  tail call void @BtlCam_SelectView(i32 noundef %40) #3, !dbg !697
  tail call void @BtlCam_ApplyView(i32 noundef 1) #3, !dbg !699
  tail call void @BtlScene_Draw(i32 noundef 0) #3, !dbg !702
  tail call void @Ot_Draw() #3, !dbg !703
  %41 = add nuw nsw i32 %40, 1, !dbg !712
    #dbg_value(i32 %41, !632, !DIExpression(), !641)
  %42 = tail call i32 @Port_QuadPassViews(i32 noundef 1) #3, !dbg !693
  %43 = icmp slt i32 %41, %42, !dbg !713
  br i1 %43, label %39, label %44, !dbg !714, !llvm.loop !715

44:                                               ; preds = %39, %36
    #dbg_value(i32 2, !629, !DIExpression(), !641)
  tail call void @Port_QuadViews(i32 noundef 0) #3, !dbg !716
  br label %50, !dbg !717

45:                                               ; preds = %0
    #dbg_value(i32 0, !622, !DIExpression(), !627)
  tail call void @BtlCam_SelectView(i32 noundef 0) #3, !dbg !718
  tail call void @BtlCam_ApplyView(i32 noundef 1) #3, !dbg !721
  tail call void @Port_ModHudCaptureView(i32 noundef 0, i32 noundef 2) #3, !dbg !722
  %46 = load i32, ptr @gBtlCamView, align 4, !dbg !724
  tail call void @StgModel_Cull(i32 noundef %46) #3, !dbg !725
  %47 = load i32, ptr @gBtlCamView, align 4, !dbg !726
  tail call void @StgModel_Draw(i32 noundef %47) #3, !dbg !727
    #dbg_value(i32 1, !622, !DIExpression(), !627)
  tail call void @BtlCam_SelectView(i32 noundef 1) #3, !dbg !718
  tail call void @BtlCam_ApplyView(i32 noundef 1) #3, !dbg !721
  tail call void @Port_ModHudCaptureView(i32 noundef 1, i32 noundef 2) #3, !dbg !722
  %48 = load i32, ptr @gBtlCamView, align 4, !dbg !724
  tail call void @StgModel_Cull(i32 noundef %48) #3, !dbg !725
  %49 = load i32, ptr @gBtlCamView, align 4, !dbg !726
  tail call void @StgModel_Draw(i32 noundef %49) #3, !dbg !727
    #dbg_value(i32 2, !622, !DIExpression(), !627)
  tail call void @Dbg_ProfColor(ptr noundef nonnull @gBattleProf, i32 noundef -2130755520) #3, !dbg !728
  tail call void @Dbg_ProfMark(ptr noundef nonnull @gBattleProf) #3, !dbg !729
  tail call void @Gfx_MarkPass(i32 noundef 3) #3, !dbg !730
  tail call void @StgFx_DrawPre() #3, !dbg !731
  tail call void @Dbg_ProfColor(ptr noundef nonnull @gBattleProf, i32 noundef -2130706433) #3, !dbg !732
  tail call void @Dbg_ProfMark(ptr noundef nonnull @gBattleProf) #3, !dbg !733
  tail call void @Gfx_MarkPass(i32 noundef 2) #3, !dbg !734
  tail call void @BtlObjDraw_Draw() #3, !dbg !735
  tail call void @Dbg_ProfColor(ptr noundef nonnull @gBattleProf, i32 noundef -2143224000) #3, !dbg !736
  tail call void @Dbg_ProfMark(ptr noundef nonnull @gBattleProf) #3, !dbg !737
  tail call void @Gfx_MarkPass(i32 noundef 3) #3, !dbg !738
  tail call void @StgFx_DrawNop() #3, !dbg !739
  tail call void @Dbg_ProfColor(ptr noundef nonnull @gBattleProf, i32 noundef -2130706433) #3, !dbg !740
  tail call void @Dbg_ProfMark(ptr noundef nonnull @gBattleProf) #3, !dbg !741
  tail call void @Gfx_MarkPass(i32 noundef 4) #3, !dbg !742
  tail call void @Gfx_AddDefaultEnv() #3, !dbg !743
    #dbg_value(i32 0, !622, !DIExpression(), !627)
  tail call void @BtlCam_SelectView(i32 noundef 0) #3, !dbg !744
  tail call void @BtlCam_ApplyView(i32 noundef 1) #3, !dbg !747
  tail call void @BtlScene_Draw(i32 noundef 1) #3, !dbg !748
  tail call void @Ot_Draw() #3, !dbg !749
    #dbg_value(i32 1, !622, !DIExpression(), !627)
  tail call void @BtlCam_SelectView(i32 noundef 1) #3, !dbg !744
  tail call void @BtlCam_ApplyView(i32 noundef 1) #3, !dbg !747
  tail call void @BtlScene_Draw(i32 noundef 0) #3, !dbg !748
  tail call void @Ot_Draw() #3, !dbg !749
    #dbg_value(i32 2, !622, !DIExpression(), !627)
  br label %50, !dbg !750

50:                                               ; preds = %45, %44
  tail call void @Dbg_ProfColor(ptr noundef nonnull @gBattleProf, i32 noundef -2143272705) #3, !dbg !627
  tail call void @Dbg_ProfMark(ptr noundef nonnull @gBattleProf) #3, !dbg !627
  tail call void @Gfx_MarkPass(i32 noundef 3) #3, !dbg !627
  tail call void @StgFx_DrawPost() #3, !dbg !627
  tail call void @Dbg_ProfColor(ptr noundef nonnull @gBattleProf, i32 noundef -2130706433) #3, !dbg !627
  tail call void @Dbg_ProfMark(ptr noundef nonnull @gBattleProf) #3, !dbg !627
  tail call void @Gfx_MarkPass(i32 noundef 0) #3, !dbg !627
  tail call void @BtlGame_Draw() #3, !dbg !627
  tail call void @Dbg_ProfColor(ptr noundef nonnull @gBattleProf, i32 noundef -2130755329) #3, !dbg !627
  tail call void @Dbg_ProfMark(ptr noundef nonnull @gBattleProf) #3, !dbg !627
  tail call void @Gfx_MarkPass(i32 noundef 0) #3, !dbg !627
  tail call void @Font_FlushAll() #3, !dbg !627
  tail call void @FontIcon_Stub23D1E0() #3, !dbg !627
  tail call void @Dbg_ProfColor(ptr noundef nonnull @gBattleProf, i32 noundef -2130755329) #3, !dbg !627
  tail call void @Dbg_ProfMark(ptr noundef nonnull @gBattleProf) #3, !dbg !627
  tail call void @Gfx_MarkPass(i32 noundef 3) #3, !dbg !627
  tail call void @StgFx_DrawOverlay() #3, !dbg !627
  tail call void @Dbg_ProfColor(ptr noundef nonnull @gBattleProf, i32 noundef -2130706433) #3, !dbg !627
  tail call void @Gfx_MarkPass(i32 noundef 0) #3, !dbg !627
  ret i32 0, !dbg !751
}

; Function Attrs: noimplicitfloat
declare !dbg !752 dso_local i32 @Port_QuadMode() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Battle_Loop() local_unnamed_addr #0 !dbg !753 {
  br label %1, !dbg !757

1:                                                ; preds = %32, %0
  %2 = tail call ptr @Battle_GetWork() #3, !dbg !758
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 6640, !dbg !761
  %4 = load i64, ptr %3, align 8, !dbg !761
  %5 = and i64 %4, 32768, !dbg !762
  %6 = icmp eq i64 %5, 0, !dbg !763
  br i1 %6, label %13, label %7, !dbg !764

7:                                                ; preds = %1
  %8 = tail call i32 @Battle_Restart() #4, !dbg !765
  %9 = tail call ptr @Battle_GetWork() #3, !dbg !767
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 6640, !dbg !768
  %11 = load i64, ptr %10, align 8, !dbg !769
  %12 = and i64 %11, -32769, !dbg !770
  store i64 %12, ptr %10, align 8, !dbg !771
  br label %13, !dbg !772

13:                                               ; preds = %7, %1
  %14 = tail call i32 @Job_Run() #3, !dbg !773
  tail call void @Gfx_BeginFrame() #3, !dbg !774
  %15 = tail call ptr @Battle_GetWork() #3, !dbg !775
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 6640, !dbg !777
  %17 = load i64, ptr %16, align 8, !dbg !777
  %18 = and i64 %17, 256, !dbg !778
  %19 = icmp eq i64 %18, 0, !dbg !779
  br i1 %19, label %20, label %21, !dbg !780

20:                                               ; preds = %13
  tail call void @Gsc_Update() #3, !dbg !781
  tail call void @BtlScript_Update() #3, !dbg !783
  br label %21, !dbg !784

21:                                               ; preds = %20, %13
  tail call void @BtlChars_CheckStart() #3, !dbg !785
  tail call void @Pad_Update() #3, !dbg !786
  tail call void @Snd_Update() #3, !dbg !787
  tail call void @Snd_SendFighters() #3, !dbg !788
  tail call void @BtlGame_PreUpdate() #3, !dbg !789
  tail call void @Battle_UpdateWork() #3, !dbg !790
  tail call void @BtlAiMgr_Update() #3, !dbg !791
  tail call void @BtlChars_SampleInput() #3, !dbg !792
  %22 = tail call i32 @Battle_Update() #4, !dbg !793
    #dbg_value(i32 %22, !755, !DIExpression(), !794)
  %23 = tail call i32 @BtlGame_Update() #3, !dbg !795
    #dbg_value(i32 %23, !756, !DIExpression(), !794)
  %24 = tail call i32 @Battle_IsSplitScreen() #3, !dbg !796
  %25 = icmp ne i32 %24, 0, !dbg !798
  %26 = icmp ne i32 %22, 0
  %27 = select i1 %25, i1 %26, i1 false, !dbg !799
  br i1 %27, label %28, label %30, !dbg !799

28:                                               ; preds = %21
  %29 = tail call i32 @Battle_DrawSplit() #4, !dbg !800
  br label %32, !dbg !802

30:                                               ; preds = %21
  %31 = tail call i32 @Battle_Draw() #4, !dbg !803
  br label %32

32:                                               ; preds = %30, %28
  %33 = tail call i32 @Port_FightVsyncs() #3, !dbg !805
  tail call void @Gfx_EndFrame(i32 noundef %33) #3, !dbg !806
  tail call void @Dma_Flush() #3, !dbg !807
  %34 = icmp eq i32 %23, 0, !dbg !808
  br i1 %34, label %1, label %35, !dbg !809, !llvm.loop !810

35:                                               ; preds = %32
  ret void, !dbg !812
}

; Function Attrs: noimplicitfloat
declare !dbg !813 dso_local i32 @Job_Run() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !814 dso_local void @Gfx_BeginFrame() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !815 dso_local void @Gsc_Update() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !816 dso_local void @BtlScript_Update() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !817 dso_local void @BtlChars_CheckStart() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !818 dso_local void @Pad_Update() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !820 dso_local void @Snd_Update() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !821 dso_local void @Snd_SendFighters() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !822 dso_local void @BtlGame_PreUpdate() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !823 dso_local void @Battle_UpdateWork() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !824 dso_local void @BtlAiMgr_Update() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !825 dso_local void @BtlChars_SampleInput() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !826 dso_local i32 @BtlGame_Update() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !827 dso_local void @Gfx_EndFrame(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !828 dso_local i32 @Port_FightVsyncs() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !831 dso_local void @Dma_Flush() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @Battle_Main() local_unnamed_addr #0 !dbg !832 {
  tail call void @PortPanels_SetSceneVisible(i32 noundef 0) #3, !dbg !836
  %1 = tail call ptr @Battle_GetWork() #3, !dbg !837
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 6648, !dbg !838
  store i32 1, ptr %2, align 8, !dbg !839
  tail call void @Port_ModHudResetViews() #3, !dbg !840
  tail call void @Port_Beta8ChargeReset() #3, !dbg !842
  %3 = tail call i32 @Battle_Init() #4, !dbg !843
  %4 = tail call i32 @Battle_IsSplitScreen() #3, !dbg !844
  %5 = icmp eq i32 %4, 0, !dbg !845
  br i1 %5, label %10, label %6, !dbg !846

6:                                                ; preds = %0
  %7 = tail call i32 @Port_LocalPlayers() #3, !dbg !847
  %8 = tail call i32 @llvm.smax.i32(i32 %7, i32 1), !dbg !848
  %9 = tail call i32 @llvm.umin.i32(i32 %8, i32 4), !dbg !850
  br label %10, !dbg !844

10:                                               ; preds = %0, %6
  %11 = phi i32 [ %9, %6 ], [ 1, %0 ], !dbg !852
    #dbg_value(i32 %11, !834, !DIExpression(), !853)
    #dbg_value(i32 %11, !834, !DIExpression(), !853)
    #dbg_value(i32 %11, !834, !DIExpression(), !853)
  %12 = shl nsw i32 -1, %11, !dbg !854
  %13 = xor i32 %12, -1, !dbg !854
  tail call void @PortInput_KeyboardContext(i32 noundef %13) #3, !dbg !855
  tail call void @Battle_Loop() #4, !dbg !856
  tail call void @PortInput_KeyboardContext(i32 noundef 0) #3, !dbg !857
  tail call void @PortPanels_SetSceneVisible(i32 noundef 0) #3, !dbg !859
  %14 = tail call i32 @Battle_Term() #4, !dbg !860
  %15 = tail call ptr @Battle_GetWork() #3, !dbg !861
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 6648, !dbg !862
  store i32 0, ptr %16, align 8, !dbg !863
  ret i32 1, !dbg !864
}

; Function Attrs: noimplicitfloat
declare !dbg !865 dso_local void @Port_ModHudResetViews() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !866 dso_local void @Port_Beta8ChargeReset() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !867 dso_local i32 @Port_LocalPlayers() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !868 dso_local void @PortInput_KeyboardContext(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !871 dso_local void @Port_QuadCams(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !872 dso_local i32 @Port_QuadPassViews(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !875 dso_local i32 @Port_HudPartCount() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !876 dso_local void @Port_QuadViews(i32 noundef) local_unnamed_addr #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #2

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umin.i32(i32, i32) #2

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #3 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #4 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!138}
!llvm.module.flags = !{!141, !142, !143, !144, !145, !146, !147}
!llvm.ident = !{!148}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(scope: null, file: !2, line: 154, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "src/battle/battle.c", directory: "/src")
!3 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 224, elements: !5)
!4 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!5 = !{!6}
!6 = !DISubrange(count: 28)
!7 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression())
!8 = distinct !DIGlobalVariable(scope: null, file: !2, line: 156, type: !9, isLocal: true, isDefinition: true)
!9 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 184, elements: !10)
!10 = !{!11}
!11 = !DISubrange(count: 23)
!12 = !DIGlobalVariableExpression(var: !13, expr: !DIExpression())
!13 = distinct !DIGlobalVariable(scope: null, file: !2, line: 158, type: !14, isLocal: true, isDefinition: true)
!14 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 168, elements: !15)
!15 = !{!16}
!16 = !DISubrange(count: 21)
!17 = !DIGlobalVariableExpression(var: !18, expr: !DIExpression())
!18 = distinct !DIGlobalVariable(scope: null, file: !2, line: 160, type: !19, isLocal: true, isDefinition: true)
!19 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 144, elements: !20)
!20 = !{!21}
!21 = !DISubrange(count: 18)
!22 = !DIGlobalVariableExpression(var: !23, expr: !DIExpression())
!23 = distinct !DIGlobalVariable(scope: null, file: !2, line: 162, type: !24, isLocal: true, isDefinition: true)
!24 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 160, elements: !25)
!25 = !{!26}
!26 = !DISubrange(count: 20)
!27 = !DIGlobalVariableExpression(var: !28, expr: !DIExpression())
!28 = distinct !DIGlobalVariable(scope: null, file: !2, line: 164, type: !14, isLocal: true, isDefinition: true)
!29 = !DIGlobalVariableExpression(var: !30, expr: !DIExpression())
!30 = distinct !DIGlobalVariable(scope: null, file: !2, line: 166, type: !9, isLocal: true, isDefinition: true)
!31 = !DIGlobalVariableExpression(var: !32, expr: !DIExpression())
!32 = distinct !DIGlobalVariable(scope: null, file: !2, line: 168, type: !24, isLocal: true, isDefinition: true)
!33 = !DIGlobalVariableExpression(var: !34, expr: !DIExpression())
!34 = distinct !DIGlobalVariable(scope: null, file: !2, line: 170, type: !35, isLocal: true, isDefinition: true)
!35 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 136, elements: !36)
!36 = !{!37}
!37 = !DISubrange(count: 17)
!38 = !DIGlobalVariableExpression(var: !39, expr: !DIExpression())
!39 = distinct !DIGlobalVariable(scope: null, file: !2, line: 180, type: !19, isLocal: true, isDefinition: true)
!40 = !DIGlobalVariableExpression(var: !41, expr: !DIExpression())
!41 = distinct !DIGlobalVariable(scope: null, file: !2, line: 182, type: !35, isLocal: true, isDefinition: true)
!42 = !DIGlobalVariableExpression(var: !43, expr: !DIExpression())
!43 = distinct !DIGlobalVariable(scope: null, file: !2, line: 184, type: !44, isLocal: true, isDefinition: true)
!44 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 200, elements: !45)
!45 = !{!46}
!46 = !DISubrange(count: 25)
!47 = !DIGlobalVariableExpression(var: !48, expr: !DIExpression())
!48 = distinct !DIGlobalVariable(scope: null, file: !2, line: 186, type: !49, isLocal: true, isDefinition: true)
!49 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 192, elements: !50)
!50 = !{!51}
!51 = !DISubrange(count: 24)
!52 = !DIGlobalVariableExpression(var: !53, expr: !DIExpression())
!53 = distinct !DIGlobalVariable(scope: null, file: !2, line: 196, type: !24, isLocal: true, isDefinition: true)
!54 = !DIGlobalVariableExpression(var: !55, expr: !DIExpression())
!55 = distinct !DIGlobalVariable(scope: null, file: !2, line: 198, type: !19, isLocal: true, isDefinition: true)
!56 = !DIGlobalVariableExpression(var: !57, expr: !DIExpression())
!57 = distinct !DIGlobalVariable(scope: null, file: !2, line: 200, type: !19, isLocal: true, isDefinition: true)
!58 = !DIGlobalVariableExpression(var: !59, expr: !DIExpression())
!59 = distinct !DIGlobalVariable(scope: null, file: !2, line: 202, type: !60, isLocal: true, isDefinition: true)
!60 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 152, elements: !61)
!61 = !{!62}
!62 = !DISubrange(count: 19)
!63 = !DIGlobalVariableExpression(var: !64, expr: !DIExpression())
!64 = distinct !DIGlobalVariable(scope: null, file: !2, line: 204, type: !65, isLocal: true, isDefinition: true)
!65 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 112, elements: !66)
!66 = !{!67}
!67 = !DISubrange(count: 14)
!68 = !DIGlobalVariableExpression(var: !69, expr: !DIExpression())
!69 = distinct !DIGlobalVariable(scope: null, file: !2, line: 206, type: !24, isLocal: true, isDefinition: true)
!70 = !DIGlobalVariableExpression(var: !71, expr: !DIExpression())
!71 = distinct !DIGlobalVariable(scope: null, file: !2, line: 208, type: !14, isLocal: true, isDefinition: true)
!72 = !DIGlobalVariableExpression(var: !73, expr: !DIExpression())
!73 = distinct !DIGlobalVariable(scope: null, file: !2, line: 242, type: !74, isLocal: true, isDefinition: true)
!74 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 280, elements: !75)
!75 = !{!76}
!76 = !DISubrange(count: 35)
!77 = !DIGlobalVariableExpression(var: !78, expr: !DIExpression())
!78 = distinct !DIGlobalVariable(scope: null, file: !2, line: 244, type: !79, isLocal: true, isDefinition: true)
!79 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 272, elements: !80)
!80 = !{!81}
!81 = !DISubrange(count: 34)
!82 = !DIGlobalVariableExpression(var: !83, expr: !DIExpression())
!83 = distinct !DIGlobalVariable(scope: null, file: !2, line: 246, type: !84, isLocal: true, isDefinition: true)
!84 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 240, elements: !85)
!85 = !{!86}
!86 = !DISubrange(count: 30)
!87 = !DIGlobalVariableExpression(var: !88, expr: !DIExpression())
!88 = distinct !DIGlobalVariable(scope: null, file: !2, line: 248, type: !3, isLocal: true, isDefinition: true)
!89 = !DIGlobalVariableExpression(var: !90, expr: !DIExpression())
!90 = distinct !DIGlobalVariable(scope: null, file: !2, line: 250, type: !79, isLocal: true, isDefinition: true)
!91 = !DIGlobalVariableExpression(var: !92, expr: !DIExpression())
!92 = distinct !DIGlobalVariable(scope: null, file: !2, line: 252, type: !93, isLocal: true, isDefinition: true)
!93 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 264, elements: !94)
!94 = !{!95}
!95 = !DISubrange(count: 33)
!96 = !DIGlobalVariableExpression(var: !97, expr: !DIExpression())
!97 = distinct !DIGlobalVariable(scope: null, file: !2, line: 254, type: !98, isLocal: true, isDefinition: true)
!98 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 320, elements: !99)
!99 = !{!100}
!100 = !DISubrange(count: 40)
!101 = !DIGlobalVariableExpression(var: !102, expr: !DIExpression())
!102 = distinct !DIGlobalVariable(scope: null, file: !2, line: 256, type: !103, isLocal: true, isDefinition: true)
!103 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 312, elements: !104)
!104 = !{!105}
!105 = !DISubrange(count: 39)
!106 = !DIGlobalVariableExpression(var: !107, expr: !DIExpression())
!107 = distinct !DIGlobalVariable(scope: null, file: !2, line: 258, type: !98, isLocal: true, isDefinition: true)
!108 = !DIGlobalVariableExpression(var: !109, expr: !DIExpression())
!109 = distinct !DIGlobalVariable(scope: null, file: !2, line: 260, type: !84, isLocal: true, isDefinition: true)
!110 = !DIGlobalVariableExpression(var: !111, expr: !DIExpression())
!111 = distinct !DIGlobalVariable(scope: null, file: !2, line: 262, type: !112, isLocal: true, isDefinition: true)
!112 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 256, elements: !113)
!113 = !{!114}
!114 = !DISubrange(count: 32)
!115 = !DIGlobalVariableExpression(var: !116, expr: !DIExpression())
!116 = distinct !DIGlobalVariable(scope: null, file: !2, line: 264, type: !112, isLocal: true, isDefinition: true)
!117 = !DIGlobalVariableExpression(var: !118, expr: !DIExpression())
!118 = distinct !DIGlobalVariable(scope: null, file: !2, line: 271, type: !112, isLocal: true, isDefinition: true)
!119 = !DIGlobalVariableExpression(var: !120, expr: !DIExpression())
!120 = distinct !DIGlobalVariable(scope: null, file: !2, line: 279, type: !121, isLocal: true, isDefinition: true)
!121 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 248, elements: !122)
!122 = !{!123}
!123 = !DISubrange(count: 31)
!124 = !DIGlobalVariableExpression(var: !125, expr: !DIExpression())
!125 = distinct !DIGlobalVariable(scope: null, file: !2, line: 285, type: !121, isLocal: true, isDefinition: true)
!126 = !DIGlobalVariableExpression(var: !127, expr: !DIExpression())
!127 = distinct !DIGlobalVariable(scope: null, file: !2, line: 287, type: !128, isLocal: true, isDefinition: true)
!128 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 304, elements: !129)
!129 = !{!130}
!130 = !DISubrange(count: 38)
!131 = !DIGlobalVariableExpression(var: !132, expr: !DIExpression())
!132 = distinct !DIGlobalVariable(scope: null, file: !2, line: 290, type: !128, isLocal: true, isDefinition: true)
!133 = !DIGlobalVariableExpression(var: !134, expr: !DIExpression())
!134 = distinct !DIGlobalVariable(scope: null, file: !2, line: 298, type: !135, isLocal: true, isDefinition: true)
!135 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 296, elements: !136)
!136 = !{!137}
!137 = !DISubrange(count: 37)
!138 = distinct !DICompileUnit(language: DW_LANG_C89, file: !139, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, globals: !140, splitDebugInlining: false, nameTableKind: None)
!139 = !DIFile(filename: "/src/src/battle/battle.c", directory: "/src")
!140 = !{!0, !7, !12, !17, !22, !27, !29, !31, !33, !38, !40, !42, !47, !52, !54, !56, !58, !63, !68, !70, !72, !77, !82, !87, !89, !91, !96, !101, !106, !108, !110, !115, !117, !119, !124, !126, !131, !133}
!141 = !{i32 7, !"Dwarf Version", i32 4}
!142 = !{i32 2, !"Debug Info Version", i32 3}
!143 = !{i32 1, !"wchar_size", i32 2}
!144 = !{i32 8, !"PIC Level", i32 2}
!145 = !{i32 7, !"uwtable", i32 2}
!146 = !{i32 1, !"MaxTLSAlign", i32 65536}
!147 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!148 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!149 = distinct !DISubprogram(name: "Battle_Restart", scope: !2, file: !2, line: 146, type: !150, scopeLine: 146, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !138, keyInstructions: true)
!150 = !DISubroutineType(types: !151)
!151 = !{!152}
!152 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !153, line: 17, baseType: !154)
!153 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!154 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!155 = !DILocation(line: 149, column: 5, scope: !149)
!156 = !DILocation(line: 151, column: 38, scope: !157)
!157 = distinct !DILexicalBlock(scope: !149, file: !2, line: 151, column: 5)
!158 = !DILocation(line: 153, column: 5, scope: !149)
!159 = !DILocation(line: 154, column: 5, scope: !149)
!160 = !DILocation(line: 155, column: 5, scope: !149)
!161 = !DILocation(line: 156, column: 5, scope: !149)
!162 = !DILocation(line: 157, column: 5, scope: !149)
!163 = !DILocation(line: 158, column: 5, scope: !149)
!164 = !DILocation(line: 159, column: 5, scope: !149)
!165 = !DILocation(line: 160, column: 5, scope: !149)
!166 = !DILocation(line: 161, column: 5, scope: !149)
!167 = !DILocation(line: 162, column: 5, scope: !149)
!168 = !DILocation(line: 163, column: 5, scope: !149)
!169 = !DILocation(line: 164, column: 5, scope: !149)
!170 = !DILocation(line: 165, column: 5, scope: !149)
!171 = !DILocation(line: 166, column: 5, scope: !149)
!172 = !DILocation(line: 167, column: 5, scope: !149)
!173 = !DILocation(line: 168, column: 5, scope: !149)
!174 = !DILocation(line: 169, column: 5, scope: !149)
!175 = !DILocation(line: 170, column: 5, scope: !149)
!176 = !DILocation(line: 172, column: 5, scope: !149)
!177 = !DILocation(line: 174, column: 5, scope: !149, atomGroup: 1, atomRank: 1)
!178 = !DISubprogram(name: "PortPanels_SetSceneVisible", scope: !2, file: !2, line: 148, type: !179, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!179 = !DISubroutineType(types: !180)
!180 = !{null, !154}
!181 = !DISubprogram(name: "Port_Fx_Clear", scope: !2, file: !2, line: 151, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!182 = !DISubroutineType(types: !183)
!183 = !{null}
!184 = !DISubprogram(name: "Snd_StopBankAndResume", scope: !2, file: !2, line: 97, type: !185, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!185 = !DISubroutineType(types: !186)
!186 = !{null, !152}
!187 = !DISubprogram(name: "Port_HeapCheck", scope: !2, file: !2, line: 141, type: !188, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!188 = !DISubroutineType(types: !189)
!189 = !{!154, !190}
!190 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !191, size: 64)
!191 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4)
!192 = !DISubprogram(name: "Battle_ResetWork", scope: !2, file: !2, line: 65, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!193 = !DISubprogram(name: "BtlScene_Reset", scope: !2, file: !2, line: 106, type: !185, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!194 = !DISubprogram(name: "StgFx_Reset", scope: !2, file: !2, line: 127, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!195 = !DISubprogram(name: "BtlGame_Reset", scope: !2, file: !2, line: 81, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!196 = !DISubprogram(name: "BtlStage_Reset", scope: !2, file: !2, line: 124, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!197 = !DISubprogram(name: "BtlChar_ResetAll", scope: !2, file: !2, line: 72, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!198 = !DISubprogram(name: "Fade_ResetAll", scope: !2, file: !2, line: 61, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!199 = !DISubprogram(name: "Fade_Start", scope: !2, file: !2, line: 60, type: !200, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!200 = !DISubroutineType(types: !201)
!201 = !{null, !152, !152, !202}
!202 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !153, line: 21, baseType: !203)
!203 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!204 = distinct !DISubprogram(name: "Battle_Init", scope: !2, file: !2, line: 178, type: !150, scopeLine: 178, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !138, keyInstructions: true)
!205 = !DILocation(line: 179, column: 5, scope: !204)
!206 = !DILocation(line: 180, column: 5, scope: !204)
!207 = !DILocation(line: 181, column: 5, scope: !204)
!208 = !DILocation(line: 182, column: 5, scope: !204)
!209 = !DILocation(line: 183, column: 5, scope: !204)
!210 = !DILocation(line: 184, column: 5, scope: !204)
!211 = !DILocation(line: 186, column: 5, scope: !204)
!212 = !DILocation(line: 189, column: 30, scope: !213)
!213 = distinct !DILexicalBlock(scope: !204, file: !2, line: 187, column: 5)
!214 = !DILocation(line: 189, column: 28, scope: !213)
!215 = !DILocation(line: 189, column: 9, scope: !213)
!216 = !DILocation(line: 195, column: 5, scope: !204)
!217 = !DILocation(line: 196, column: 5, scope: !204)
!218 = !DILocation(line: 197, column: 5, scope: !204)
!219 = !DILocation(line: 198, column: 5, scope: !204)
!220 = !DILocation(line: 199, column: 5, scope: !204)
!221 = !DILocation(line: 200, column: 5, scope: !204)
!222 = !DILocation(line: 201, column: 5, scope: !204)
!223 = !DILocation(line: 202, column: 5, scope: !204)
!224 = !DILocation(line: 203, column: 5, scope: !204)
!225 = !DILocation(line: 204, column: 5, scope: !204)
!226 = !DILocation(line: 205, column: 5, scope: !204)
!227 = !DILocation(line: 206, column: 5, scope: !204)
!228 = !DILocation(line: 207, column: 5, scope: !204)
!229 = !DILocation(line: 208, column: 5, scope: !204)
!230 = !DILocation(line: 209, column: 5, scope: !204, atomGroup: 1, atomRank: 1)
!231 = !DISubprogram(name: "Battle_Load", scope: !2, file: !2, line: 66, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!232 = !DISubprogram(name: "StgFx_Init", scope: !2, file: !2, line: 128, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!233 = !DISubprogram(name: "StgModel_InitStage", scope: !2, file: !2, line: 94, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!234 = !DISubprogram(name: "BtlChar_AllocAll", scope: !2, file: !2, line: 70, type: !185, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!235 = !DISubprogram(name: "BtlAiMgr_Init", scope: !2, file: !2, line: 113, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!236 = !DISubprogram(name: "BtlCam_Init", scope: !2, file: !2, line: 74, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!237 = !DISubprogram(name: "StgNav_Init", scope: !2, file: !2, line: 112, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!238 = !DISubprogram(name: "BtlGame_Init", scope: !2, file: !2, line: 82, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!239 = !DISubprogram(name: "Ot_Init", scope: !2, file: !2, line: 90, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!240 = !DISubprogram(name: "BtlScene_Init", scope: !2, file: !2, line: 102, type: !185, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!241 = distinct !DISubprogram(name: "Battle_Term", scope: !2, file: !2, line: 213, type: !150, scopeLine: 213, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !138, keyInstructions: true)
!242 = !DILocation(line: 214, column: 5, scope: !241)
!243 = !DILocation(line: 216, column: 38, scope: !244)
!244 = distinct !DILexicalBlock(scope: !241, file: !2, line: 216, column: 5)
!245 = !DILocation(line: 218, column: 5, scope: !241)
!246 = !DILocation(line: 219, column: 5, scope: !241)
!247 = !DILocation(line: 220, column: 5, scope: !241)
!248 = !DILocation(line: 221, column: 5, scope: !241)
!249 = !DILocation(line: 222, column: 5, scope: !241)
!250 = !DILocation(line: 223, column: 5, scope: !241)
!251 = !DILocation(line: 224, column: 5, scope: !241)
!252 = !DILocation(line: 225, column: 5, scope: !241)
!253 = !DILocation(line: 226, column: 5, scope: !241)
!254 = !DILocation(line: 227, column: 5, scope: !241)
!255 = !DILocation(line: 228, column: 5, scope: !241)
!256 = !DILocation(line: 229, column: 5, scope: !241)
!257 = !DILocation(line: 230, column: 5, scope: !241)
!258 = !DILocation(line: 231, column: 5, scope: !241)
!259 = !DILocation(line: 232, column: 5, scope: !241, atomGroup: 1, atomRank: 1)
!260 = !DISubprogram(name: "BattleResult_Finish", scope: !2, file: !2, line: 101, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!261 = !DISubprogram(name: "Adx_StopAll", scope: !262, file: !262, line: 50, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!262 = !DIFile(filename: "include/sys/adx.h", directory: "/src")
!263 = !DISubprogram(name: "BtlChar_FreeAll", scope: !2, file: !2, line: 71, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!264 = !DISubprogram(name: "BtlCam_Term", scope: !2, file: !2, line: 75, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!265 = !DISubprogram(name: "BtlScene_Term", scope: !2, file: !2, line: 103, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!266 = !DISubprogram(name: "Ot_Term", scope: !2, file: !2, line: 91, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!267 = !DISubprogram(name: "StgFx_Term", scope: !2, file: !2, line: 129, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!268 = !DISubprogram(name: "BtlStage_Term", scope: !2, file: !2, line: 125, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!269 = !DISubprogram(name: "BtlAiMgr_Term", scope: !2, file: !2, line: 114, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!270 = !DISubprogram(name: "StgNav_Term", scope: !2, file: !2, line: 111, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!271 = !DISubprogram(name: "BtlGame_Term", scope: !2, file: !2, line: 83, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!272 = !DISubprogram(name: "Battle_Unload", scope: !2, file: !2, line: 67, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!273 = !DISubprogram(name: "Dma_ResetBuffers", scope: !274, file: !274, line: 127, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!274 = !DIFile(filename: "include/sys/dma.h", directory: "/src")
!275 = !DISubprogram(name: "Job_Clear", scope: !276, file: !276, line: 17, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!276 = !DIFile(filename: "include/sys/job.h", directory: "/src")
!277 = distinct !DISubprogram(name: "Battle_Update", scope: !2, file: !2, line: 236, type: !150, scopeLine: 236, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !138, retainedNodes: !278, keyInstructions: true)
!278 = !{!279, !280}
!279 = !DILocalVariable(name: "i", scope: !277, file: !2, line: 237, type: !152)
!280 = !DILocalVariable(name: "singleView", scope: !277, file: !2, line: 238, type: !152)
!281 = !DILocation(line: 240, column: 5, scope: !277)
!282 = !DILocation(line: 242, column: 5, scope: !277)
!283 = !DILocation(line: 243, column: 5, scope: !277)
!284 = !DILocation(line: 244, column: 5, scope: !277)
!285 = !DILocation(line: 245, column: 5, scope: !277)
!286 = !DILocation(line: 246, column: 5, scope: !277)
!287 = !DILocation(line: 247, column: 5, scope: !277)
!288 = !DILocation(line: 248, column: 5, scope: !277)
!289 = !DILocation(line: 249, column: 5, scope: !277)
!290 = !DILocation(line: 250, column: 5, scope: !277)
!291 = !DILocation(line: 251, column: 5, scope: !277)
!292 = !DILocation(line: 252, column: 5, scope: !277)
!293 = !DILocation(line: 253, column: 5, scope: !277)
!294 = !DILocation(line: 254, column: 5, scope: !277)
!295 = !DILocation(line: 255, column: 5, scope: !277)
!296 = !DILocation(line: 256, column: 5, scope: !277)
!297 = !DILocation(line: 257, column: 5, scope: !277)
!298 = !DILocation(line: 258, column: 5, scope: !277)
!299 = !DILocation(line: 259, column: 5, scope: !277)
!300 = !DILocation(line: 260, column: 5, scope: !277)
!301 = !DILocation(line: 261, column: 5, scope: !277)
!302 = !DILocation(line: 262, column: 5, scope: !277)
!303 = !DILocation(line: 263, column: 5, scope: !277)
!304 = !DILocation(line: 264, column: 5, scope: !277)
!305 = !DILocation(line: 265, column: 5, scope: !277)
!306 = !DILocation(line: 266, column: 5, scope: !277)
!307 = !DILocation(line: 267, column: 5, scope: !277)
!308 = !DILocation(line: 268, column: 5, scope: !277)
!309 = !DILocation(line: 269, column: 18, scope: !277, atomGroup: 1, atomRank: 2)
!310 = !DILocation(line: 0, scope: !277)
!311 = !DILocation(line: 270, column: 5, scope: !277)
!312 = !DILocation(line: 271, column: 5, scope: !277)
!313 = !DILocation(line: 272, column: 5, scope: !277)
!314 = !DILocation(line: 274, column: 51, scope: !315)
!315 = distinct !DILexicalBlock(scope: !277, file: !2, line: 274, column: 5)
!316 = !DILocation(line: 277, column: 49, scope: !317)
!317 = distinct !DILexicalBlock(scope: !277, file: !2, line: 277, column: 5)
!318 = !DILocation(line: 279, column: 5, scope: !277)
!319 = !DILocation(line: 280, column: 9, scope: !320)
!320 = distinct !DILexicalBlock(scope: !277, file: !2, line: 280, column: 9)
!321 = !DILocation(line: 280, column: 9, scope: !320, atomGroup: 2, atomRank: 2)
!322 = !DILocation(line: 280, column: 32, scope: !320, atomGroup: 2, atomRank: 1)
!323 = !DILocation(line: 282, column: 13, scope: !324)
!324 = distinct !DILexicalBlock(scope: !325, file: !2, line: 281, column: 33)
!325 = distinct !DILexicalBlock(scope: !326, file: !2, line: 281, column: 9)
!326 = distinct !DILexicalBlock(scope: !320, file: !2, line: 280, column: 48)
!327 = !DILocation(line: 283, column: 13, scope: !324)
!328 = !DILocation(line: 284, column: 13, scope: !324)
!329 = !DILocation(line: 285, column: 13, scope: !324)
!330 = !DILocation(line: 286, column: 13, scope: !324)
!331 = !DILocation(line: 287, column: 13, scope: !324)
!332 = !DILocation(line: 291, column: 5, scope: !326)
!333 = !DILocation(line: 0, scope: !320)
!334 = !DILocation(line: 297, column: 5, scope: !277)
!335 = !DILocation(line: 298, column: 5, scope: !277)
!336 = !DILocation(line: 305, column: 15, scope: !337)
!337 = distinct !DILexicalBlock(scope: !338, file: !2, line: 305, column: 13)
!338 = distinct !DILexicalBlock(scope: !277, file: !2, line: 302, column: 5)
!339 = !DILocation(line: 305, column: 33, scope: !337)
!340 = !DILocation(line: 305, column: 39, scope: !337)
!341 = !DILocation(line: 305, column: 39, scope: !337, atomGroup: 9, atomRank: 2)
!342 = !DILocation(line: 305, column: 13, scope: !337, atomGroup: 9, atomRank: 1)
!343 = !DILocation(line: 306, column: 13, scope: !344)
!344 = distinct !DILexicalBlock(scope: !337, file: !2, line: 305, column: 49)
!345 = !DILocation(line: 307, column: 13, scope: !344)
!346 = !DILocation(line: 308, column: 9, scope: !344)
!347 = !DILocation(line: 311, column: 23, scope: !277, atomGroup: 11, atomRank: 3)
!348 = !DILocation(line: 311, column: 23, scope: !277, atomGroup: 11, atomRank: 2)
!349 = !DILocation(line: 311, column: 5, scope: !277, atomGroup: 11, atomRank: 1)
!350 = !DISubprogram(name: "BtlChars_UpdateInput", scope: !2, file: !2, line: 118, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!351 = !DISubprogram(name: "BtlChars_UpdateMain", scope: !2, file: !2, line: 119, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!352 = !DISubprogram(name: "BtlScene_Update", scope: !2, file: !2, line: 104, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!353 = !DISubprogram(name: "EftDet_Update", scope: !2, file: !2, line: 110, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!354 = !DISubprogram(name: "BtlScene_PostUpdate", scope: !2, file: !2, line: 105, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!355 = !DISubprogram(name: "BtlChars_PostScene", scope: !2, file: !2, line: 120, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!356 = !DISubprogram(name: "BtlScene_CheckStageChange", scope: !2, file: !2, line: 109, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!357 = !DISubprogram(name: "BtlLoad_PollCharaRequest", scope: !2, file: !2, line: 100, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!358 = !DISubprogram(name: "BtlLoad_PollObjectRequest", scope: !2, file: !2, line: 99, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!359 = !DISubprogram(name: "BtlStage_Update", scope: !2, file: !2, line: 126, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!360 = !DISubprogram(name: "BtlCam_SelectView", scope: !2, file: !2, line: 76, type: !185, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!361 = !DISubprogram(name: "BtlCam_UpdateView", scope: !2, file: !2, line: 78, type: !185, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!362 = !DISubprogram(name: "BtlCam_UpdateOverride", scope: !2, file: !2, line: 79, type: !150, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!363 = !DISubprogram(name: "BtlChars_EndFrame", scope: !2, file: !2, line: 121, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!364 = !DISubprogram(name: "BtlObj_UpdateAll", scope: !2, file: !2, line: 134, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!365 = !DISubprogram(name: "Port_StoryFinalizeGeometry", scope: !2, file: !2, line: 274, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!366 = !DISubprogram(name: "Port_ExtraConsumedUpdate", scope: !2, file: !2, line: 277, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!367 = !DISubprogram(name: "Battle_IsSplitScreen", scope: !368, file: !368, line: 269, type: !150, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!368 = !DIFile(filename: "include/battle/battle.h", directory: "/src")
!369 = !DISubprogram(name: "BtlCam_ApplyView", scope: !2, file: !2, line: 77, type: !185, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!370 = !DISubprogram(name: "BtlObj_UpdateVisibility", scope: !2, file: !2, line: 135, type: !185, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!371 = !DISubprogram(name: "BtlObj_FinishVisibility", scope: !2, file: !2, line: 136, type: !185, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!372 = !DISubprogram(name: "BtlScene_SetSingleView", scope: !2, file: !2, line: 108, type: !185, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!373 = !DISubprogram(name: "Battle_GetWork", scope: !368, file: !368, line: 263, type: !374, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!374 = !DISubroutineType(types: !375)
!375 = !{!376}
!376 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !377, size: 64)
!377 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleWork", file: !368, line: 260, baseType: !378)
!378 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleWork", file: !368, line: 252, size: 53248, elements: !379)
!379 = !{!380, !483, !493, !523, !540, !541, !542}
!380 = !DIDerivedType(tag: DW_TAG_member, name: "setup", scope: !378, file: !368, line: 253, baseType: !381, size: 11584)
!381 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleSetup", file: !368, line: 210, baseType: !382)
!382 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleSetup", file: !368, line: 201, size: 11584, elements: !383)
!383 = !{!384, !390, !391, !404, !419, !420, !481, !482}
!384 = !DIDerivedType(tag: DW_TAG_member, name: "magic", scope: !382, file: !368, line: 202, baseType: !385, size: 32)
!385 = !DICompositeType(tag: DW_TAG_array_type, baseType: !386, size: 32, elements: !388)
!386 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !153, line: 14, baseType: !387)
!387 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!388 = !{!389}
!389 = !DISubrange(count: 4)
!390 = !DIDerivedType(tag: DW_TAG_member, name: "version", scope: !382, file: !368, line: 203, baseType: !152, size: 32, offset: 32)
!391 = !DIDerivedType(tag: DW_TAG_member, name: "rule", scope: !382, file: !368, line: 204, baseType: !392, size: 288, offset: 64)
!392 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleRule", file: !368, line: 189, baseType: !393)
!393 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleRule", file: !368, line: 179, size: 288, elements: !394)
!394 = !{!395, !396, !397, !398, !399, !400, !401, !402, !403}
!395 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !393, file: !368, line: 180, baseType: !152, size: 32)
!396 = !DIDerivedType(tag: DW_TAG_member, name: "bgm", scope: !393, file: !368, line: 181, baseType: !152, size: 32, offset: 32)
!397 = !DIDerivedType(tag: DW_TAG_member, name: "timeLimit", scope: !393, file: !368, line: 182, baseType: !152, size: 32, offset: 64)
!398 = !DIDerivedType(tag: DW_TAG_member, name: "announcer", scope: !393, file: !368, line: 183, baseType: !152, size: 32, offset: 96)
!399 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !393, file: !368, line: 184, baseType: !152, size: 32, offset: 128)
!400 = !DIDerivedType(tag: DW_TAG_member, name: "stage", scope: !393, file: !368, line: 185, baseType: !152, size: 32, offset: 160)
!401 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !393, file: !368, line: 186, baseType: !152, size: 32, offset: 192)
!402 = !DIDerivedType(tag: DW_TAG_member, name: "screenMode", scope: !393, file: !368, line: 187, baseType: !152, size: 32, offset: 224)
!403 = !DIDerivedType(tag: DW_TAG_member, name: "curStage", scope: !393, file: !368, line: 188, baseType: !152, size: 32, offset: 256)
!404 = !DIDerivedType(tag: DW_TAG_member, name: "option", scope: !382, file: !368, line: 205, baseType: !405, size: 1152, offset: 352)
!405 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleOption", file: !368, line: 198, baseType: !406)
!406 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleOption", file: !368, line: 192, size: 1152, elements: !407)
!407 = !{!408, !409, !413, !414, !415}
!408 = !DIDerivedType(tag: DW_TAG_member, name: "isSet", scope: !406, file: !368, line: 193, baseType: !152, size: 32)
!409 = !DIDerivedType(tag: DW_TAG_member, name: "optA", scope: !406, file: !368, line: 194, baseType: !410, size: 64, offset: 32)
!410 = !DICompositeType(tag: DW_TAG_array_type, baseType: !152, size: 64, elements: !411)
!411 = !{!412}
!412 = !DISubrange(count: 2)
!413 = !DIDerivedType(tag: DW_TAG_member, name: "optB", scope: !406, file: !368, line: 195, baseType: !410, size: 64, offset: 96)
!414 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !406, file: !368, line: 196, baseType: !152, size: 32, offset: 160)
!415 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !406, file: !368, line: 197, baseType: !416, size: 960, offset: 192)
!416 = !DICompositeType(tag: DW_TAG_array_type, baseType: !386, size: 960, elements: !417)
!417 = !{!418}
!418 = !DISubrange(count: 120)
!419 = !DIDerivedType(tag: DW_TAG_member, name: "script", scope: !382, file: !368, line: 206, baseType: !152, size: 32, offset: 1504)
!420 = !DIDerivedType(tag: DW_TAG_member, name: "sides", scope: !382, file: !368, line: 207, baseType: !421, size: 9984, offset: 1536)
!421 = !DICompositeType(tag: DW_TAG_array_type, baseType: !422, size: 9984, elements: !411)
!422 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleSide", file: !368, line: 176, baseType: !423)
!423 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleSide", file: !368, line: 162, size: 4992, elements: !424)
!424 = !{!425, !426, !457, !458, !459, !460, !461, !462, !463, !471, !478, !479, !480}
!425 = !DIDerivedType(tag: DW_TAG_member, name: "memberCount", scope: !423, file: !368, line: 163, baseType: !152, size: 32)
!426 = !DIDerivedType(tag: DW_TAG_member, name: "members", scope: !423, file: !368, line: 164, baseType: !427, size: 4000, offset: 32)
!427 = !DICompositeType(tag: DW_TAG_array_type, baseType: !428, size: 4000, elements: !455)
!428 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleMember", file: !368, line: 147, baseType: !429)
!429 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleMember", file: !368, line: 132, size: 800, elements: !430)
!430 = !{!431, !432, !433, !434, !435, !436, !446, !448, !449, !451, !453}
!431 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !429, file: !368, line: 133, baseType: !152, size: 32)
!432 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !429, file: !368, line: 134, baseType: !152, size: 32, offset: 32)
!433 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !429, file: !368, line: 135, baseType: !152, size: 32, offset: 64)
!434 = !DIDerivedType(tag: DW_TAG_member, name: "cpuLevel", scope: !429, file: !368, line: 136, baseType: !152, size: 32, offset: 96)
!435 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !429, file: !368, line: 137, baseType: !202, size: 32, offset: 128)
!436 = !DIDerivedType(tag: DW_TAG_member, name: "items", scope: !429, file: !368, line: 138, baseType: !437, size: 128, offset: 160)
!437 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleItemSet", file: !368, line: 129, baseType: !438)
!438 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleItemSet", file: !368, line: 127, size: 128, elements: !439)
!439 = !{!440}
!440 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !438, file: !368, line: 128, baseType: !441, size: 128)
!441 = !DICompositeType(tag: DW_TAG_array_type, baseType: !442, size: 128, elements: !444)
!442 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !153, line: 16, baseType: !443)
!443 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!444 = !{!445}
!445 = !DISubrange(count: 8)
!446 = !DIDerivedType(tag: DW_TAG_member, name: "bonus", scope: !429, file: !368, line: 139, baseType: !447, size: 256, offset: 288)
!447 = !DICompositeType(tag: DW_TAG_array_type, baseType: !152, size: 256, elements: !444)
!448 = !DIDerivedType(tag: DW_TAG_member, name: "aiType", scope: !429, file: !368, line: 141, baseType: !152, size: 32, offset: 544)
!449 = !DIDerivedType(tag: DW_TAG_member, name: "ability", scope: !429, file: !368, line: 143, baseType: !450, size: 128, offset: 576)
!450 = !DICompositeType(tag: DW_TAG_array_type, baseType: !152, size: 128, elements: !388)
!451 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !429, file: !368, line: 144, baseType: !452, size: 32, offset: 704)
!452 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!453 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !429, file: !368, line: 146, baseType: !454, size: 64, offset: 736)
!454 = !DICompositeType(tag: DW_TAG_array_type, baseType: !452, size: 64, elements: !411)
!455 = !{!456}
!456 = !DISubrange(count: 5)
!457 = !DIDerivedType(tag: DW_TAG_member, name: "lead", scope: !423, file: !368, line: 165, baseType: !152, size: 32, offset: 4032)
!458 = !DIDerivedType(tag: DW_TAG_member, name: "unk1FC", scope: !423, file: !368, line: 166, baseType: !152, size: 32, offset: 4064)
!459 = !DIDerivedType(tag: DW_TAG_member, name: "unk200", scope: !423, file: !368, line: 167, baseType: !152, size: 32, offset: 4096)
!460 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !423, file: !368, line: 168, baseType: !152, size: 32, offset: 4128)
!461 = !DIDerivedType(tag: DW_TAG_member, name: "control", scope: !423, file: !368, line: 169, baseType: !152, size: 32, offset: 4160)
!462 = !DIDerivedType(tag: DW_TAG_member, name: "unk20C", scope: !423, file: !368, line: 170, baseType: !152, size: 32, offset: 4192)
!463 = !DIDerivedType(tag: DW_TAG_member, name: "charaBits", scope: !423, file: !368, line: 171, baseType: !464, size: 512, offset: 4224)
!464 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleCharaBits", file: !368, line: 159, baseType: !465)
!465 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleCharaBits", file: !368, line: 157, size: 512, elements: !466)
!466 = !{!467}
!467 = !DIDerivedType(tag: DW_TAG_member, name: "bits", scope: !465, file: !368, line: 158, baseType: !468, size: 512)
!468 = !DICompositeType(tag: DW_TAG_array_type, baseType: !469, size: 512, elements: !444)
!469 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !153, line: 20, baseType: !470)
!470 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!471 = !DIDerivedType(tag: DW_TAG_member, name: "startForm", scope: !423, file: !368, line: 172, baseType: !472, size: 96, offset: 4736)
!472 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleForm", file: !368, line: 154, baseType: !473)
!473 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleForm", file: !368, line: 150, size: 96, elements: !474)
!474 = !{!475, !476, !477}
!475 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !473, file: !368, line: 151, baseType: !152, size: 32)
!476 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !473, file: !368, line: 152, baseType: !152, size: 32, offset: 32)
!477 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !473, file: !368, line: 153, baseType: !152, size: 32, offset: 64)
!478 = !DIDerivedType(tag: DW_TAG_member, name: "form", scope: !423, file: !368, line: 173, baseType: !472, size: 96, offset: 4832)
!479 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !423, file: !368, line: 174, baseType: !152, size: 32, offset: 4928)
!480 = !DIDerivedType(tag: DW_TAG_member, name: "modelSlot", scope: !423, file: !368, line: 175, baseType: !152, size: 32, offset: 4960)
!481 = !DIDerivedType(tag: DW_TAG_member, name: "unk5A0", scope: !382, file: !368, line: 208, baseType: !152, size: 32, offset: 11520)
!482 = !DIDerivedType(tag: DW_TAG_member, name: "unk5A4", scope: !382, file: !368, line: 209, baseType: !152, size: 32, offset: 11552)
!483 = !DIDerivedType(tag: DW_TAG_member, name: "pool", scope: !378, file: !368, line: 254, baseType: !484, size: 40064, offset: 11584)
!484 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleMemberPool", file: !368, line: 217, baseType: !485)
!485 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleMemberPool", file: !368, line: 213, size: 40064, elements: !486)
!486 = !{!487, !488, !489}
!487 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !485, file: !368, line: 214, baseType: !152, size: 32)
!488 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !485, file: !368, line: 215, baseType: !152, size: 32, offset: 32)
!489 = !DIDerivedType(tag: DW_TAG_member, name: "members", scope: !485, file: !368, line: 216, baseType: !490, size: 40000, offset: 64)
!490 = !DICompositeType(tag: DW_TAG_array_type, baseType: !428, size: 40000, elements: !491)
!491 = !{!492}
!492 = !DISubrange(count: 50)
!493 = !DIDerivedType(tag: DW_TAG_member, name: "result", scope: !378, file: !368, line: 255, baseType: !494, size: 576, offset: 51648)
!494 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleResult", file: !368, line: 233, baseType: !495)
!495 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleResult", file: !368, line: 221, size: 576, elements: !496)
!496 = !{!497, !498, !499, !500, !501, !502, !503, !504, !505, !507, !522}
!497 = !DIDerivedType(tag: DW_TAG_member, name: "winner", scope: !495, file: !368, line: 222, baseType: !152, size: 32)
!498 = !DIDerivedType(tag: DW_TAG_member, name: "reason", scope: !495, file: !368, line: 223, baseType: !152, size: 32, offset: 32)
!499 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !495, file: !368, line: 224, baseType: !152, size: 32, offset: 64)
!500 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !495, file: !368, line: 225, baseType: !152, size: 32, offset: 96)
!501 = !DIDerivedType(tag: DW_TAG_member, name: "eventSummary", scope: !495, file: !368, line: 226, baseType: !469, size: 64, offset: 128)
!502 = !DIDerivedType(tag: DW_TAG_member, name: "frames", scope: !495, file: !368, line: 227, baseType: !152, size: 32, offset: 192)
!503 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !495, file: !368, line: 228, baseType: !410, size: 64, offset: 224)
!504 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !495, file: !368, line: 229, baseType: !410, size: 64, offset: 288)
!505 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !495, file: !368, line: 230, baseType: !506, size: 64, offset: 352)
!506 = !DICompositeType(tag: DW_TAG_array_type, baseType: !202, size: 64, elements: !411)
!507 = !DIDerivedType(tag: DW_TAG_member, name: "clock", scope: !495, file: !368, line: 231, baseType: !508, size: 128, offset: 416)
!508 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlClock", file: !368, line: 124, baseType: !509)
!509 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlClock", file: !368, line: 116, size: 128, elements: !510)
!510 = !{!511, !514, !517, !518, !519, !520, !521}
!511 = !DIDerivedType(tag: DW_TAG_member, name: "ticks", scope: !509, file: !368, line: 117, baseType: !512, size: 32)
!512 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !153, line: 18, baseType: !513)
!513 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!514 = !DIDerivedType(tag: DW_TAG_member, name: "hours", scope: !509, file: !368, line: 118, baseType: !515, size: 16, offset: 32)
!515 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !153, line: 15, baseType: !516)
!516 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!517 = !DIDerivedType(tag: DW_TAG_member, name: "minutes", scope: !509, file: !368, line: 119, baseType: !515, size: 16, offset: 48)
!518 = !DIDerivedType(tag: DW_TAG_member, name: "seconds", scope: !509, file: !368, line: 120, baseType: !515, size: 16, offset: 64)
!519 = !DIDerivedType(tag: DW_TAG_member, name: "ms", scope: !509, file: !368, line: 121, baseType: !515, size: 16, offset: 80)
!520 = !DIDerivedType(tag: DW_TAG_member, name: "timeLeft", scope: !509, file: !368, line: 122, baseType: !515, size: 16, offset: 96)
!521 = !DIDerivedType(tag: DW_TAG_member, name: "unkE", scope: !509, file: !368, line: 123, baseType: !515, size: 16, offset: 112)
!522 = !DIDerivedType(tag: DW_TAG_member, name: "unk44", scope: !495, file: !368, line: 232, baseType: !152, size: 32, offset: 544)
!523 = !DIDerivedType(tag: DW_TAG_member, name: "events", scope: !378, file: !368, line: 256, baseType: !524, size: 896, offset: 52224)
!524 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleEvents", file: !368, line: 249, baseType: !525)
!525 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleEvents", file: !368, line: 243, size: 896, elements: !526)
!526 = !{!527, !528, !529, !538, !539}
!527 = !DIDerivedType(tag: DW_TAG_member, name: "script", scope: !525, file: !368, line: 244, baseType: !152, size: 32)
!528 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !525, file: !368, line: 245, baseType: !152, size: 32, offset: 32)
!529 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !525, file: !368, line: 246, baseType: !530, size: 768, offset: 64)
!530 = !DICompositeType(tag: DW_TAG_array_type, baseType: !531, size: 768, elements: !411)
!531 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleEventSet", file: !368, line: 240, baseType: !532)
!532 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleEventSet", file: !368, line: 236, size: 384, elements: !533)
!533 = !{!534, !536, !537}
!534 = !DIDerivedType(tag: DW_TAG_member, name: "now", scope: !532, file: !368, line: 237, baseType: !535, size: 128)
!535 = !DICompositeType(tag: DW_TAG_array_type, baseType: !469, size: 128, elements: !411)
!536 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !532, file: !368, line: 238, baseType: !535, size: 128, offset: 128)
!537 = !DIDerivedType(tag: DW_TAG_member, name: "held", scope: !532, file: !368, line: 239, baseType: !535, size: 128, offset: 256)
!538 = !DIDerivedType(tag: DW_TAG_member, name: "interrupt", scope: !525, file: !368, line: 247, baseType: !152, size: 32, offset: 832)
!539 = !DIDerivedType(tag: DW_TAG_member, name: "waitFlag", scope: !525, file: !368, line: 248, baseType: !152, size: 32, offset: 864)
!540 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !378, file: !368, line: 257, baseType: !469, size: 64, offset: 53120)
!541 = !DIDerivedType(tag: DW_TAG_member, name: "running", scope: !378, file: !368, line: 258, baseType: !152, size: 32, offset: 53184)
!542 = !DIDerivedType(tag: DW_TAG_member, name: "unk19FC", scope: !378, file: !368, line: 259, baseType: !152, size: 32, offset: 53216)
!543 = !DISubprogram(name: "Port_Fx_Tick", scope: !2, file: !2, line: 303, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!544 = !DISubprogram(name: "Port_BloodProgressTick", scope: !2, file: !2, line: 304, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!545 = distinct !DISubprogram(name: "Battle_Draw", scope: !2, file: !2, line: 315, type: !150, scopeLine: 315, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !138, retainedNodes: !546, keyInstructions: true)
!546 = !{!547, !549}
!547 = !DILocalVariable(name: "prof", scope: !545, file: !2, line: 316, type: !548)
!548 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !152, size: 32)
!549 = !DILocalVariable(name: "view", scope: !545, file: !2, line: 317, type: !152)
!550 = !DILocation(line: 0, scope: !545)
!551 = !DILocation(line: 317, column: 16, scope: !545, atomGroup: 2, atomRank: 2)
!552 = !DILocation(line: 319, column: 5, scope: !545)
!553 = !DILocation(line: 320, column: 5, scope: !545)
!554 = !DILocation(line: 322, column: 50, scope: !555)
!555 = distinct !DILexicalBlock(scope: !545, file: !2, line: 322, column: 5)
!556 = !DILocation(line: 324, column: 5, scope: !545)
!557 = !DILocation(line: 325, column: 5, scope: !545)
!558 = !DILocation(line: 326, column: 5, scope: !545)
!559 = !DILocation(line: 327, column: 5, scope: !545)
!560 = !DILocation(line: 328, column: 5, scope: !545)
!561 = !DILocation(line: 329, column: 5, scope: !545)
!562 = !DILocation(line: 330, column: 5, scope: !545)
!563 = !DILocation(line: 331, column: 5, scope: !545)
!564 = !DILocation(line: 332, column: 5, scope: !545)
!565 = !DILocation(line: 333, column: 5, scope: !545)
!566 = !DILocation(line: 334, column: 5, scope: !545)
!567 = !DILocation(line: 335, column: 5, scope: !545)
!568 = !DILocation(line: 336, column: 5, scope: !545)
!569 = !DILocation(line: 337, column: 5, scope: !545)
!570 = !DILocation(line: 338, column: 5, scope: !545)
!571 = !DILocation(line: 339, column: 5, scope: !545)
!572 = !DILocation(line: 340, column: 5, scope: !545)
!573 = !DILocation(line: 341, column: 5, scope: !545)
!574 = !DILocation(line: 342, column: 5, scope: !545)
!575 = !DILocation(line: 343, column: 5, scope: !545)
!576 = !DILocation(line: 344, column: 5, scope: !545)
!577 = !DILocation(line: 345, column: 5, scope: !545)
!578 = !DILocation(line: 346, column: 5, scope: !545)
!579 = !DILocation(line: 347, column: 5, scope: !545)
!580 = !DILocation(line: 348, column: 5, scope: !545)
!581 = !DILocation(line: 349, column: 5, scope: !545)
!582 = !DILocation(line: 350, column: 5, scope: !545)
!583 = !DILocation(line: 351, column: 5, scope: !545)
!584 = !DILocation(line: 352, column: 5, scope: !545)
!585 = !DILocation(line: 353, column: 5, scope: !545)
!586 = !DILocation(line: 354, column: 5, scope: !545)
!587 = !DILocation(line: 355, column: 5, scope: !545)
!588 = !DILocation(line: 356, column: 5, scope: !545)
!589 = !DILocation(line: 357, column: 5, scope: !545)
!590 = !DILocation(line: 358, column: 5, scope: !545)
!591 = !DILocation(line: 359, column: 5, scope: !545)
!592 = !DILocation(line: 360, column: 5, scope: !545)
!593 = !DILocation(line: 361, column: 5, scope: !545)
!594 = !DILocation(line: 362, column: 5, scope: !545)
!595 = !DILocation(line: 363, column: 5, scope: !545, atomGroup: 4, atomRank: 1)
!596 = !DISubprogram(name: "Dbg_ProfMark", scope: !2, file: !2, line: 62, type: !597, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!597 = !DISubroutineType(types: !598)
!598 = !{null, !599}
!599 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !152, size: 64)
!600 = !DISubprogram(name: "Gfx_MarkPass", scope: !2, file: !2, line: 89, type: !185, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!601 = !DISubprogram(name: "Port_ModHudCaptureView", scope: !2, file: !2, line: 322, type: !602, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!602 = !DISubroutineType(types: !603)
!603 = !{null, !152, !152}
!604 = !DISubprogram(name: "StgModel_Cull", scope: !2, file: !2, line: 95, type: !185, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!605 = !DISubprogram(name: "StgModel_Draw", scope: !2, file: !2, line: 96, type: !185, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!606 = !DISubprogram(name: "Dbg_ProfColor", scope: !2, file: !2, line: 63, type: !607, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!607 = !DISubroutineType(types: !608)
!608 = !{null, !599, !512}
!609 = !DISubprogram(name: "StgFx_DrawPre", scope: !2, file: !2, line: 130, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!610 = !DISubprogram(name: "BtlObjDraw_Draw", scope: !2, file: !2, line: 93, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!611 = !DISubprogram(name: "StgFx_DrawNop", scope: !2, file: !2, line: 131, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!612 = !DISubprogram(name: "Gfx_AddDefaultEnv", scope: !2, file: !2, line: 88, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!613 = !DISubprogram(name: "BtlScene_Draw", scope: !2, file: !2, line: 107, type: !185, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!614 = !DISubprogram(name: "Ot_Draw", scope: !2, file: !2, line: 92, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!615 = !DISubprogram(name: "StgFx_DrawPost", scope: !2, file: !2, line: 132, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!616 = !DISubprogram(name: "BtlGame_Draw", scope: !2, file: !2, line: 86, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!617 = !DISubprogram(name: "Font_FlushAll", scope: !2, file: !2, line: 122, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!618 = !DISubprogram(name: "FontIcon_Stub23D1E0", scope: !2, file: !2, line: 123, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!619 = !DISubprogram(name: "StgFx_DrawOverlay", scope: !2, file: !2, line: 133, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!620 = distinct !DISubprogram(name: "Battle_DrawSplit", scope: !2, file: !2, line: 442, type: !150, scopeLine: 442, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !138, retainedNodes: !621, keyInstructions: true)
!621 = !{!622}
!622 = !DILocalVariable(name: "i", scope: !620, file: !2, line: 443, type: !152)
!623 = !DILocation(line: 448, column: 13, scope: !624)
!624 = distinct !DILexicalBlock(scope: !625, file: !2, line: 448, column: 13)
!625 = distinct !DILexicalBlock(scope: !620, file: !2, line: 446, column: 5)
!626 = !DILocation(line: 448, column: 13, scope: !624, atomGroup: 1, atomRank: 2)
!627 = !DILocation(line: 0, scope: !620)
!628 = !DILocation(line: 448, column: 13, scope: !624, atomGroup: 1, atomRank: 1)
!629 = !DILocalVariable(name: "pass", scope: !630, file: !2, line: 376, type: !152)
!630 = distinct !DISubprogram(name: "Port_DrawQuad", scope: !2, file: !2, line: 372, type: !182, scopeLine: 372, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !138, retainedNodes: !631, keyInstructions: true)
!631 = !{!629, !632, !633, !640}
!632 = !DILocalVariable(name: "i", scope: !630, file: !2, line: 376, type: !152)
!633 = !DILocalVariable(name: "__r2l1", scope: !634, file: !2, line: 385, type: !152)
!634 = distinct !DILexicalBlock(scope: !635, file: !2, line: 385, column: 94)
!635 = distinct !DILexicalBlock(scope: !636, file: !2, line: 385, column: 13)
!636 = distinct !DILexicalBlock(scope: !637, file: !2, line: 382, column: 56)
!637 = distinct !DILexicalBlock(scope: !638, file: !2, line: 382, column: 9)
!638 = distinct !DILexicalBlock(scope: !639, file: !2, line: 380, column: 38)
!639 = distinct !DILexicalBlock(scope: !630, file: !2, line: 380, column: 5)
!640 = !DILocalVariable(name: "__r2l2", scope: !634, file: !2, line: 385, type: !154)
!641 = !DILocation(line: 0, scope: !630, inlinedAt: !642)
!642 = distinct !DILocation(line: 449, column: 13, scope: !643)
!643 = distinct !DILexicalBlock(scope: !624, file: !2, line: 448, column: 30)
!644 = !DILocation(line: 381, column: 9, scope: !638, inlinedAt: !642)
!645 = !DILocation(line: 382, column: 25, scope: !637, inlinedAt: !642)
!646 = !DILocation(line: 382, column: 23, scope: !637, inlinedAt: !642, atomGroup: 30, atomRank: 1)
!647 = !DILocation(line: 382, column: 9, scope: !638, inlinedAt: !642, atomGroup: 31, atomRank: 1)
!648 = !DILocation(line: 383, column: 13, scope: !636, inlinedAt: !642)
!649 = !DILocation(line: 384, column: 13, scope: !636, inlinedAt: !642)
!650 = !DILocation(line: 385, column: 118, scope: !634, inlinedAt: !642, atomGroup: 7, atomRank: 2)
!651 = !DILocation(line: 0, scope: !634, inlinedAt: !642)
!652 = !DILocation(line: 385, column: 173, scope: !634, inlinedAt: !642)
!653 = !DILocation(line: 386, column: 27, scope: !636, inlinedAt: !642)
!654 = !DILocation(line: 386, column: 13, scope: !636, inlinedAt: !642)
!655 = !DILocation(line: 387, column: 27, scope: !636, inlinedAt: !642)
!656 = !DILocation(line: 387, column: 13, scope: !636, inlinedAt: !642)
!657 = !DILocation(line: 382, column: 52, scope: !637, inlinedAt: !642, atomGroup: 9, atomRank: 2)
!658 = !DILocation(line: 382, column: 23, scope: !637, inlinedAt: !642, atomGroup: 5, atomRank: 1)
!659 = !DILocation(line: 382, column: 9, scope: !638, inlinedAt: !642, atomGroup: 6, atomRank: 1)
!660 = distinct !{!660, !661, !662}
!661 = !DILocation(line: 382, column: 9, scope: !638, inlinedAt: !642)
!662 = !DILocation(line: 388, column: 9, scope: !638, inlinedAt: !642)
!663 = !DILocation(line: 382, column: 23, scope: !637, inlinedAt: !642, atomGroup: 38, atomRank: 1)
!664 = !DILocation(line: 382, column: 9, scope: !638, inlinedAt: !642, atomGroup: 39, atomRank: 1)
!665 = !DILocation(line: 385, column: 118, scope: !634, inlinedAt: !642, atomGroup: 41, atomRank: 2)
!666 = !DILocation(line: 385, column: 168, scope: !634, inlinedAt: !642, atomGroup: 42, atomRank: 2)
!667 = !DILocation(line: 382, column: 52, scope: !637, inlinedAt: !642, atomGroup: 43, atomRank: 2)
!668 = !DILocation(line: 382, column: 23, scope: !637, inlinedAt: !642, atomGroup: 44, atomRank: 1)
!669 = !DILocation(line: 382, column: 9, scope: !638, inlinedAt: !642, atomGroup: 45, atomRank: 1)
!670 = distinct !{!670, !661, !662}
!671 = !DILocation(line: 390, column: 5, scope: !630, inlinedAt: !642)
!672 = !DILocation(line: 391, column: 5, scope: !630, inlinedAt: !642)
!673 = !DILocation(line: 392, column: 5, scope: !630, inlinedAt: !642)
!674 = !DILocation(line: 393, column: 5, scope: !630, inlinedAt: !642)
!675 = !DILocation(line: 394, column: 5, scope: !630, inlinedAt: !642)
!676 = !DILocation(line: 395, column: 5, scope: !630, inlinedAt: !642)
!677 = !DILocation(line: 396, column: 5, scope: !630, inlinedAt: !642)
!678 = !DILocation(line: 397, column: 5, scope: !630, inlinedAt: !642)
!679 = !DILocation(line: 398, column: 5, scope: !630, inlinedAt: !642)
!680 = !DILocation(line: 399, column: 5, scope: !630, inlinedAt: !642)
!681 = !DILocation(line: 400, column: 5, scope: !630, inlinedAt: !642)
!682 = !DILocation(line: 401, column: 5, scope: !630, inlinedAt: !642)
!683 = !DILocation(line: 402, column: 5, scope: !630, inlinedAt: !642)
!684 = !DILocation(line: 403, column: 5, scope: !630, inlinedAt: !642)
!685 = !DILocation(line: 404, column: 5, scope: !630, inlinedAt: !642)
!686 = !DILocation(line: 405, column: 5, scope: !630, inlinedAt: !642)
!687 = !DILocation(line: 406, column: 5, scope: !630, inlinedAt: !642)
!688 = !DILocation(line: 407, column: 5, scope: !630, inlinedAt: !642)
!689 = !DILocation(line: 408, column: 5, scope: !630, inlinedAt: !642)
!690 = !DILocation(line: 410, column: 9, scope: !691, inlinedAt: !642)
!691 = distinct !DILexicalBlock(scope: !692, file: !2, line: 409, column: 38)
!692 = distinct !DILexicalBlock(scope: !630, file: !2, line: 409, column: 5)
!693 = !DILocation(line: 411, column: 25, scope: !694, inlinedAt: !642)
!694 = distinct !DILexicalBlock(scope: !691, file: !2, line: 411, column: 9)
!695 = !DILocation(line: 411, column: 23, scope: !694, inlinedAt: !642, atomGroup: 34, atomRank: 1)
!696 = !DILocation(line: 411, column: 9, scope: !691, inlinedAt: !642, atomGroup: 35, atomRank: 1)
!697 = !DILocation(line: 412, column: 13, scope: !698, inlinedAt: !642)
!698 = distinct !DILexicalBlock(scope: !694, file: !2, line: 411, column: 56)
!699 = !DILocation(line: 413, column: 13, scope: !698, inlinedAt: !642)
!700 = !DILocation(line: 414, column: 34, scope: !698, inlinedAt: !642, atomGroup: 19, atomRank: 1)
!701 = !DILocation(line: 414, column: 34, scope: !698, inlinedAt: !642)
!702 = !DILocation(line: 414, column: 13, scope: !698, inlinedAt: !642)
!703 = !DILocation(line: 415, column: 13, scope: !698, inlinedAt: !642)
!704 = !DILocation(line: 411, column: 52, scope: !694, inlinedAt: !642, atomGroup: 20, atomRank: 2)
!705 = !DILocation(line: 411, column: 23, scope: !694, inlinedAt: !642, atomGroup: 17, atomRank: 1)
!706 = !DILocation(line: 411, column: 9, scope: !691, inlinedAt: !642, atomGroup: 18, atomRank: 1)
!707 = distinct !{!707, !708, !709}
!708 = !DILocation(line: 411, column: 9, scope: !691, inlinedAt: !642)
!709 = !DILocation(line: 416, column: 9, scope: !691, inlinedAt: !642)
!710 = !DILocation(line: 411, column: 23, scope: !694, inlinedAt: !642, atomGroup: 50, atomRank: 1)
!711 = !DILocation(line: 411, column: 9, scope: !691, inlinedAt: !642, atomGroup: 51, atomRank: 1)
!712 = !DILocation(line: 411, column: 52, scope: !694, inlinedAt: !642, atomGroup: 53, atomRank: 2)
!713 = !DILocation(line: 411, column: 23, scope: !694, inlinedAt: !642, atomGroup: 54, atomRank: 1)
!714 = !DILocation(line: 411, column: 9, scope: !691, inlinedAt: !642, atomGroup: 55, atomRank: 1)
!715 = distinct !{!715, !708, !709}
!716 = !DILocation(line: 418, column: 5, scope: !630, inlinedAt: !642)
!717 = !DILocation(line: 450, column: 13, scope: !643, atomGroup: 2, atomRank: 1)
!718 = !DILocation(line: 458, column: 9, scope: !719)
!719 = distinct !DILexicalBlock(scope: !720, file: !2, line: 457, column: 29)
!720 = distinct !DILexicalBlock(scope: !620, file: !2, line: 457, column: 5)
!721 = !DILocation(line: 459, column: 9, scope: !719)
!722 = !DILocation(line: 461, column: 54, scope: !723)
!723 = distinct !DILexicalBlock(scope: !719, file: !2, line: 461, column: 9)
!724 = !DILocation(line: 463, column: 23, scope: !719)
!725 = !DILocation(line: 463, column: 9, scope: !719)
!726 = !DILocation(line: 464, column: 23, scope: !719)
!727 = !DILocation(line: 464, column: 9, scope: !719)
!728 = !DILocation(line: 466, column: 5, scope: !620)
!729 = !DILocation(line: 467, column: 5, scope: !620)
!730 = !DILocation(line: 468, column: 5, scope: !620)
!731 = !DILocation(line: 469, column: 5, scope: !620)
!732 = !DILocation(line: 470, column: 5, scope: !620)
!733 = !DILocation(line: 471, column: 5, scope: !620)
!734 = !DILocation(line: 472, column: 5, scope: !620)
!735 = !DILocation(line: 473, column: 5, scope: !620)
!736 = !DILocation(line: 474, column: 5, scope: !620)
!737 = !DILocation(line: 475, column: 5, scope: !620)
!738 = !DILocation(line: 476, column: 5, scope: !620)
!739 = !DILocation(line: 477, column: 5, scope: !620)
!740 = !DILocation(line: 478, column: 5, scope: !620)
!741 = !DILocation(line: 479, column: 5, scope: !620)
!742 = !DILocation(line: 480, column: 5, scope: !620)
!743 = !DILocation(line: 481, column: 5, scope: !620)
!744 = !DILocation(line: 483, column: 9, scope: !745)
!745 = distinct !DILexicalBlock(scope: !746, file: !2, line: 482, column: 29)
!746 = distinct !DILexicalBlock(scope: !620, file: !2, line: 482, column: 5)
!747 = !DILocation(line: 484, column: 9, scope: !745)
!748 = !DILocation(line: 485, column: 9, scope: !745)
!749 = !DILocation(line: 486, column: 9, scope: !745)
!750 = !DILocation(line: 507, column: 5, scope: !620, atomGroup: 13, atomRank: 1)
!751 = !DILocation(line: 508, column: 1, scope: !620, atomGroup: 14, atomRank: 1)
!752 = !DISubprogram(name: "Port_QuadMode", scope: !2, file: !2, line: 447, type: !150, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!753 = distinct !DISubprogram(name: "Battle_Loop", scope: !2, file: !2, line: 511, type: !182, scopeLine: 511, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !138, retainedNodes: !754, keyInstructions: true)
!754 = !{!755, !756}
!755 = !DILocalVariable(name: "draw", scope: !753, file: !2, line: 512, type: !152)
!756 = !DILocalVariable(name: "done", scope: !753, file: !2, line: 513, type: !152)
!757 = !DILocation(line: 515, column: 5, scope: !753)
!758 = !DILocation(line: 516, column: 13, scope: !759)
!759 = distinct !DILexicalBlock(scope: !760, file: !2, line: 516, column: 13)
!760 = distinct !DILexicalBlock(scope: !753, file: !2, line: 515, column: 8)
!761 = !DILocation(line: 516, column: 31, scope: !759)
!762 = !DILocation(line: 516, column: 37, scope: !759)
!763 = !DILocation(line: 516, column: 37, scope: !759, atomGroup: 1, atomRank: 2)
!764 = !DILocation(line: 516, column: 37, scope: !759, atomGroup: 1, atomRank: 1)
!765 = !DILocation(line: 517, column: 13, scope: !766)
!766 = distinct !DILexicalBlock(scope: !759, file: !2, line: 516, column: 47)
!767 = !DILocation(line: 518, column: 13, scope: !766)
!768 = !DILocation(line: 518, column: 31, scope: !766)
!769 = !DILocation(line: 518, column: 37, scope: !766)
!770 = !DILocation(line: 518, column: 37, scope: !766, atomGroup: 2, atomRank: 2)
!771 = !DILocation(line: 518, column: 37, scope: !766, atomGroup: 2, atomRank: 1)
!772 = !DILocation(line: 519, column: 9, scope: !766)
!773 = !DILocation(line: 520, column: 9, scope: !760)
!774 = !DILocation(line: 521, column: 9, scope: !760)
!775 = !DILocation(line: 522, column: 15, scope: !776)
!776 = distinct !DILexicalBlock(scope: !760, file: !2, line: 522, column: 13)
!777 = !DILocation(line: 522, column: 33, scope: !776)
!778 = !DILocation(line: 522, column: 39, scope: !776)
!779 = !DILocation(line: 522, column: 39, scope: !776, atomGroup: 3, atomRank: 2)
!780 = !DILocation(line: 522, column: 13, scope: !776, atomGroup: 3, atomRank: 1)
!781 = !DILocation(line: 523, column: 13, scope: !782)
!782 = distinct !DILexicalBlock(scope: !776, file: !2, line: 522, column: 49)
!783 = !DILocation(line: 524, column: 13, scope: !782)
!784 = !DILocation(line: 525, column: 9, scope: !782)
!785 = !DILocation(line: 526, column: 9, scope: !760)
!786 = !DILocation(line: 527, column: 9, scope: !760)
!787 = !DILocation(line: 528, column: 9, scope: !760)
!788 = !DILocation(line: 529, column: 9, scope: !760)
!789 = !DILocation(line: 530, column: 9, scope: !760)
!790 = !DILocation(line: 531, column: 9, scope: !760)
!791 = !DILocation(line: 532, column: 9, scope: !760)
!792 = !DILocation(line: 533, column: 9, scope: !760)
!793 = !DILocation(line: 534, column: 16, scope: !760, atomGroup: 4, atomRank: 2)
!794 = !DILocation(line: 0, scope: !753)
!795 = !DILocation(line: 535, column: 16, scope: !760, atomGroup: 5, atomRank: 2)
!796 = !DILocation(line: 536, column: 13, scope: !797)
!797 = distinct !DILexicalBlock(scope: !760, file: !2, line: 536, column: 13)
!798 = !DILocation(line: 536, column: 13, scope: !797, atomGroup: 6, atomRank: 2)
!799 = !DILocation(line: 536, column: 36, scope: !797, atomGroup: 6, atomRank: 1)
!800 = !DILocation(line: 537, column: 13, scope: !801)
!801 = distinct !DILexicalBlock(scope: !797, file: !2, line: 536, column: 45)
!802 = !DILocation(line: 538, column: 9, scope: !801)
!803 = !DILocation(line: 539, column: 13, scope: !804)
!804 = distinct !DILexicalBlock(scope: !797, file: !2, line: 538, column: 16)
!805 = !DILocation(line: 542, column: 22, scope: !760)
!806 = !DILocation(line: 542, column: 9, scope: !760)
!807 = !DILocation(line: 546, column: 9, scope: !760)
!808 = !DILocation(line: 547, column: 14, scope: !753)
!809 = !DILocation(line: 547, column: 5, scope: !760, atomGroup: 9, atomRank: 1)
!810 = distinct !{!810, !757, !811}
!811 = !DILocation(line: 547, column: 19, scope: !753)
!812 = !DILocation(line: 548, column: 1, scope: !753, atomGroup: 10, atomRank: 1)
!813 = !DISubprogram(name: "Job_Run", scope: !276, file: !276, line: 20, type: !150, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!814 = !DISubprogram(name: "Gfx_BeginFrame", scope: !2, file: !2, line: 57, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!815 = !DISubprogram(name: "Gsc_Update", scope: !2, file: !2, line: 137, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!816 = !DISubprogram(name: "BtlScript_Update", scope: !2, file: !2, line: 138, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!817 = !DISubprogram(name: "BtlChars_CheckStart", scope: !2, file: !2, line: 117, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!818 = !DISubprogram(name: "Pad_Update", scope: !819, file: !819, line: 145, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!819 = !DIFile(filename: "include/sys/pad.h", directory: "/src")
!820 = !DISubprogram(name: "Snd_Update", scope: !2, file: !2, line: 59, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!821 = !DISubprogram(name: "Snd_SendFighters", scope: !2, file: !2, line: 98, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!822 = !DISubprogram(name: "BtlGame_PreUpdate", scope: !2, file: !2, line: 84, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!823 = !DISubprogram(name: "Battle_UpdateWork", scope: !2, file: !2, line: 68, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!824 = !DISubprogram(name: "BtlAiMgr_Update", scope: !2, file: !2, line: 115, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!825 = !DISubprogram(name: "BtlChars_SampleInput", scope: !2, file: !2, line: 116, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!826 = !DISubprogram(name: "BtlGame_Update", scope: !2, file: !2, line: 85, type: !150, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!827 = !DISubprogram(name: "Gfx_EndFrame", scope: !2, file: !2, line: 58, type: !185, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!828 = !DISubprogram(name: "Port_FightVsyncs", scope: !2, file: !2, line: 9, type: !829, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!829 = !DISubroutineType(types: !830)
!830 = !{!154}
!831 = !DISubprogram(name: "Dma_Flush", scope: !274, file: !274, line: 123, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!832 = distinct !DISubprogram(name: "Battle_Main", scope: !2, file: !2, line: 551, type: !150, scopeLine: 551, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !138, retainedNodes: !833, keyInstructions: true)
!833 = !{!834}
!834 = !DILocalVariable(name: "n", scope: !835, file: !2, line: 563, type: !152)
!835 = distinct !DILexicalBlock(scope: !832, file: !2, line: 562, column: 5)
!836 = !DILocation(line: 554, column: 5, scope: !832)
!837 = !DILocation(line: 556, column: 5, scope: !832)
!838 = !DILocation(line: 556, column: 23, scope: !832)
!839 = !DILocation(line: 556, column: 31, scope: !832, atomGroup: 1, atomRank: 1)
!840 = !DILocation(line: 558, column: 74, scope: !841)
!841 = distinct !DILexicalBlock(scope: !832, file: !2, line: 558, column: 5)
!842 = !DILocation(line: 558, column: 98, scope: !841)
!843 = !DILocation(line: 560, column: 5, scope: !832)
!844 = !DILocation(line: 563, column: 12, scope: !835)
!845 = !DILocation(line: 563, column: 12, scope: !835, atomGroup: 3, atomRank: 2)
!846 = !DILocation(line: 563, column: 12, scope: !835, atomGroup: 3, atomRank: 1)
!847 = !DILocation(line: 563, column: 35, scope: !835)
!848 = !DILocation(line: 563, column: 61, scope: !849, atomGroup: 4, atomRank: 1)
!849 = distinct !DILexicalBlock(scope: !835, file: !2, line: 563, column: 60)
!850 = !DILocation(line: 563, column: 72, scope: !851, atomGroup: 6, atomRank: 1)
!851 = distinct !DILexicalBlock(scope: !835, file: !2, line: 563, column: 71)
!852 = !DILocation(line: 563, column: 12, scope: !835, atomGroup: 2, atomRank: 2)
!853 = !DILocation(line: 0, scope: !835)
!854 = !DILocation(line: 564, column: 39, scope: !835)
!855 = !DILocation(line: 564, column: 6, scope: !835)
!856 = !DILocation(line: 566, column: 5, scope: !832)
!857 = !DILocation(line: 568, column: 49, scope: !858)
!858 = distinct !DILexicalBlock(scope: !832, file: !2, line: 568, column: 5)
!859 = !DILocation(line: 571, column: 5, scope: !832)
!860 = !DILocation(line: 573, column: 5, scope: !832)
!861 = !DILocation(line: 574, column: 5, scope: !832)
!862 = !DILocation(line: 574, column: 23, scope: !832)
!863 = !DILocation(line: 574, column: 31, scope: !832, atomGroup: 8, atomRank: 1)
!864 = !DILocation(line: 575, column: 5, scope: !832, atomGroup: 9, atomRank: 1)
!865 = !DISubprogram(name: "Port_ModHudResetViews", scope: !2, file: !2, line: 558, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!866 = !DISubprogram(name: "Port_Beta8ChargeReset", scope: !2, file: !2, line: 558, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!867 = !DISubprogram(name: "Port_LocalPlayers", scope: !2, file: !2, line: 562, type: !829, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!868 = !DISubprogram(name: "PortInput_KeyboardContext", scope: !2, file: !2, line: 562, type: !869, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!869 = !DISubroutineType(types: !870)
!870 = !{null, !512}
!871 = !DISubprogram(name: "Port_QuadCams", scope: !2, file: !2, line: 374, type: !185, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!872 = !DISubprogram(name: "Port_QuadPassViews", scope: !2, file: !2, line: 375, type: !873, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!873 = !DISubroutineType(types: !874)
!874 = !{!152, !152}
!875 = !DISubprogram(name: "Port_HudPartCount", scope: !2, file: !2, line: 385, type: !150, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!876 = !DISubprogram(name: "Port_QuadViews", scope: !2, file: !2, line: 373, type: !185, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)

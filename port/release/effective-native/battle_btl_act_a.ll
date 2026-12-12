; ModuleID = 'port/build/obj_win64/battle_btl_act_a.i'
source_filename = "port/build/obj_win64/battle_btl_act_a.i"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Vec4 = type { float, float, float, float }

@.str = private unnamed_addr constant [20 x i8] c"BT3_STORY_ACTOR_LOG\00", align 1, !dbg !0
@.str.1 = private unnamed_addr constant [24 x i8] c"story KO ground contact\00", align 1, !dbg !7
@switch.table.BtlAct_SmashFullHandler = private unnamed_addr constant [6 x i32] [i32 80, i32 83, i32 86, i32 89, i32 74, i32 77], align 4
@switch.table.BtlAct_SmashFullHandler.2 = private unnamed_addr constant [6 x i32] [i32 30, i32 31, i32 28, i32 29, i32 30, i32 30], align 4
@switch.table.BtlAct_DashSmashHandler = private unnamed_addr constant [5 x i32] [i32 101, i32 104, i32 95, i32 98, i32 92], align 4
@switch.table.BtlAct_SmashVanishHandler = private unnamed_addr constant [4 x i32] [i32 101, i32 104, i32 95, i32 98], align 4
@switch.table.BtlAct_Action6Bto6F = private unnamed_addr constant [5 x i32] [i32 103, i32 106, i32 97, i32 100, i32 94], align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_WaitHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !217 {
    #dbg_value(ptr %0, !293, !DIExpression(), !298)
    #dbg_value(i32 %1, !294, !DIExpression(), !298)
  switch i32 %1, label %32 [
    i32 0, label %3
    i32 1, label %19
    i32 2, label %24
  ], !dbg !299

3:                                                ; preds = %2
    #dbg_value(i32 0, !295, !DIExpression(), !298)
  %4 = tail call float @BtlAct_GetHeight(ptr noundef %0) #5, !dbg !301
  %5 = fcmp ogt float %4, 5.000000e+00, !dbg !303
    #dbg_value(i1 %5, !296, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !298)
  %6 = tail call i32 @BtlAct_GetCurrent(ptr noundef %0) #5, !dbg !304
  switch i32 %6, label %13 [
    i32 7, label %7
    i32 8, label %9
    i32 9, label %11
    i32 10, label %12
  ], !dbg !305

7:                                                ; preds = %3
  %8 = select i1 %5, i32 38, i32 0, !dbg !306
    #dbg_value(i32 %8, !295, !DIExpression(), !298)
  br label %13, !dbg !308

9:                                                ; preds = %3
  %10 = select i1 %5, i32 39, i32 1, !dbg !309
    #dbg_value(i32 %10, !295, !DIExpression(), !298)
  br label %13, !dbg !310

11:                                               ; preds = %3
    #dbg_value(i32 406, !295, !DIExpression(), !298)
  br label %13, !dbg !311

12:                                               ; preds = %3
    #dbg_value(i32 379, !295, !DIExpression(), !298)
  br label %13, !dbg !312

13:                                               ; preds = %3, %12, %11, %9, %7
  %14 = phi i32 [ 0, %3 ], [ %8, %7 ], [ %10, %9 ], [ 406, %11 ], [ 379, %12 ], !dbg !313
    #dbg_value(i32 %14, !295, !DIExpression(), !298)
    #dbg_value(float 0x400921FB40000000, !297, !DIExpression(), !298)
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %14, float noundef 0x3FC3333320000000) #5, !dbg !314
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 5) #5, !dbg !315
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 41) #5, !dbg !316
  %15 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #5, !dbg !317
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 152, !dbg !318
  store float 0.000000e+00, ptr %16, align 4, !dbg !319
  %17 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #5, !dbg !320
  %18 = getelementptr inbounds nuw i8, ptr %17, i64 156, !dbg !321
  store float 0.000000e+00, ptr %18, align 4, !dbg !322
  tail call void @BtlMove_TurnYaw(ptr noundef %0, i32 noundef 2, float noundef 0x400921FB40000000) #5, !dbg !323
  tail call void @BtlMove_TurnPitch(ptr noundef %0, i32 noundef 5, float noundef 0x400921FB40000000) #5, !dbg !324
  tail call void @BtlMove_TurnModelYaw(ptr noundef %0, float noundef 0x400921FB40000000, float noundef 1.000000e+00) #5, !dbg !325
  br label %32, !dbg !326

19:                                               ; preds = %2
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #5, !dbg !328
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 6, i32 noundef 7, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #5, !dbg !330
  tail call void @BtlMove_BrakeVertical(ptr noundef %0) #5, !dbg !331
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 90) #5, !dbg !332
  %20 = tail call float @BtlAct_GetHeight(ptr noundef %0) #5, !dbg !333
  %21 = fcmp ogt float %20, 5.000000e+00, !dbg !335
  br i1 %21, label %22, label %23, !dbg !336

22:                                               ; preds = %19
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 58) #5, !dbg !337
  br label %32, !dbg !339

23:                                               ; preds = %19
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 59) #5, !dbg !340
  br label %32

24:                                               ; preds = %2
  %25 = tail call i32 @BtlChar_IsFlagDropped(ptr noundef %0, i32 noundef 175) #5, !dbg !342
  %26 = icmp eq i32 %25, 0, !dbg !346
  br i1 %26, label %28, label %27, !dbg !347

27:                                               ; preds = %24
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #5, !dbg !348
  br label %28, !dbg !350

28:                                               ; preds = %27, %24
  %29 = tail call i32 @BtlChar_IsFlagDropped(ptr noundef %0, i32 noundef 176) #5, !dbg !351
  %30 = icmp eq i32 %29, 0, !dbg !353
  br i1 %30, label %32, label %31, !dbg !354

31:                                               ; preds = %28
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #5, !dbg !355
  br label %32, !dbg !357

32:                                               ; preds = %23, %22, %13, %2, %28, %31
  ret i32 undef, !dbg !358
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !359 dso_local float @BtlAct_GetHeight(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !362 dso_local i32 @BtlAct_GetCurrent(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !365 dso_local void @BtlAnim_Play(ptr noundef, i32 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !368 dso_local void @BtlChar_SetHeldFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !371 dso_local void @BtlChar_SetFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !372 dso_local ptr @BtlChar_GetPos(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !390 dso_local void @BtlMove_TurnYaw(ptr noundef, i32 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !391 dso_local void @BtlMove_TurnPitch(ptr noundef, i32 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !392 dso_local void @BtlMove_TurnModelYaw(ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !395 dso_local void @BtlAnim_AdvanceLoop(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !398 dso_local void @BtlMove_Step(ptr noundef, i32 noundef, i32 noundef, i32 noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !401 dso_local void @BtlMove_BrakeVertical(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !404 dso_local void @BtlChar_SetFxBit(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !405 dso_local i32 @BtlChar_IsFlagDropped(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !408 dso_local void @BtlAct_Request(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlAct_GetChargeRate(ptr noundef %0) local_unnamed_addr #0 !dbg !409 {
    #dbg_value(ptr %0, !411, !DIExpression(), !415)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 3456, !dbg !416
  %3 = load i32, ptr %2, align 4, !dbg !416
  %4 = sitofp i32 %3 to float, !dbg !417
  %5 = fdiv float %4, 1.000000e+05, !dbg !418
    #dbg_value(float %5, !412, !DIExpression(), !415)
  %6 = tail call float @BtlParam_GetChargeRateA(ptr noundef %0) #5, !dbg !419
    #dbg_value(float %6, !413, !DIExpression(), !415)
  %7 = tail call float @BtlParam_GetChargeRateB(ptr noundef %0) #5, !dbg !420
    #dbg_value(float %7, !414, !DIExpression(), !415)
  %8 = fsub float 1.000000e+00, %5, !dbg !421
  %9 = fmul float %6, %8, !dbg !422
  %10 = fmul float %5, %7, !dbg !423
  %11 = fadd float %10, %9, !dbg !424
  %12 = tail call float @BtlUtil_MaxF(float noundef %11, float noundef 0x3FB9999980000000) #5, !dbg !425
  ret float %12, !dbg !426
}

; Function Attrs: noimplicitfloat
declare !dbg !427 dso_local float @BtlParam_GetChargeRateA(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !428 dso_local float @BtlParam_GetChargeRateB(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !429 dso_local float @BtlUtil_MaxF(float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAct_StepCharge(ptr noundef %0) local_unnamed_addr #0 !dbg !432 {
    #dbg_value(ptr %0, !434, !DIExpression(), !436)
    #dbg_value(ptr %0, !411, !DIExpression(), !437)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 3456, !dbg !439
  %3 = load i32, ptr %2, align 4, !dbg !439
  %4 = sitofp i32 %3 to float, !dbg !440
  %5 = fdiv float %4, 1.000000e+05, !dbg !441
    #dbg_value(float %5, !412, !DIExpression(), !437)
  %6 = tail call float @BtlParam_GetChargeRateA(ptr noundef %0) #5, !dbg !442
    #dbg_value(float %6, !413, !DIExpression(), !437)
  %7 = tail call float @BtlParam_GetChargeRateB(ptr noundef %0) #5, !dbg !443
    #dbg_value(float %7, !414, !DIExpression(), !437)
  %8 = fsub float 1.000000e+00, %5, !dbg !444
  %9 = fmul float %6, %8, !dbg !445
  %10 = fmul float %5, %7, !dbg !446
  %11 = fadd float %10, %9, !dbg !447
  %12 = tail call float @BtlUtil_MaxF(float noundef %11, float noundef 0x3FB9999980000000) #5, !dbg !448
    #dbg_value(float %12, !435, !DIExpression(), !436)
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 3452, !dbg !449
  %14 = load float, ptr %13, align 4, !dbg !449
  %15 = fmul float %12, 0x3FA6C16C00000000, !dbg !450
  %16 = fadd float %14, %15, !dbg !451
  %17 = tail call float @BtlUtil_MinF(float noundef %16, float noundef 1.000000e+00) #5, !dbg !452
  store float %17, ptr %13, align 4, !dbg !453
  %18 = fcmp olt float %17, 1.000000e+00, !dbg !454
  %19 = fdiv float %17, %12, !dbg !456
  %20 = select i1 %18, float %19, float 1.000000e+00, !dbg !456
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 3448, !dbg !457
  store float %20, ptr %21, align 4, !dbg !457
  %22 = fcmp oge float %20, 1.000000e+00, !dbg !458
  %23 = zext i1 %22 to i32, !dbg !459
  ret i32 %23, !dbg !460
}

; Function Attrs: noimplicitfloat
declare !dbg !461 dso_local float @BtlUtil_MinF(float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAct_SetChargeFromAnim(ptr noundef %0) local_unnamed_addr #0 !dbg !462 {
    #dbg_value(ptr %0, !464, !DIExpression(), !465)
  %2 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #5, !dbg !466
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 3448, !dbg !467
  store float %2, ptr %3, align 4, !dbg !468
  ret void, !dbg !469
}

; Function Attrs: noimplicitfloat
declare !dbg !470 dso_local float @BtlAnim_GetProgress(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAct_SetChargeAnimDuration(ptr noundef %0) local_unnamed_addr #0 !dbg !471 {
    #dbg_value(ptr %0, !473, !DIExpression(), !480)
    #dbg_value(float 7.500000e-01, !476, !DIExpression(), !481)
    #dbg_value(ptr %0, !411, !DIExpression(), !482)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 3456, !dbg !484
  %3 = load i32, ptr %2, align 4, !dbg !484
  %4 = sitofp i32 %3 to float, !dbg !485
  %5 = fdiv float %4, 1.000000e+05, !dbg !486
    #dbg_value(float %5, !412, !DIExpression(), !482)
  %6 = tail call float @BtlParam_GetChargeRateA(ptr noundef %0) #5, !dbg !487
    #dbg_value(float %6, !413, !DIExpression(), !482)
  %7 = tail call float @BtlParam_GetChargeRateB(ptr noundef %0) #5, !dbg !488
    #dbg_value(float %7, !414, !DIExpression(), !482)
  %8 = fsub float 1.000000e+00, %5, !dbg !489
  %9 = fmul float %6, %8, !dbg !490
  %10 = fmul float %5, %7, !dbg !491
  %11 = fadd float %10, %9, !dbg !492
  %12 = tail call float @BtlUtil_MaxF(float noundef %11, float noundef 0x3FB9999980000000) #5, !dbg !493
  %13 = fdiv float 1.500000e+00, %12, !dbg !494
    #dbg_value(float %13, !478, !DIExpression(), !481)
  %14 = tail call float @BtlUtil_MaxF(float noundef %13, float noundef 7.500000e-01) #5, !dbg !495
    #dbg_value(float %14, !474, !DIExpression(), !496)
    #dbg_value(ptr %0, !479, !DIExpression(), !496)
  tail call void @BtlAnim_SetDuration(ptr noundef %0, float noundef %14) #5, !dbg !497
  ret void, !dbg !498
}

; Function Attrs: noimplicitfloat
declare !dbg !499 dso_local void @BtlAnim_SetDuration(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAct_SetChargeAnimStep(ptr noundef %0) local_unnamed_addr #0 !dbg !502 {
    #dbg_value(ptr %0, !504, !DIExpression(), !508)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 3456, !dbg !509
  %3 = load i32, ptr %2, align 4, !dbg !509
  %4 = sitofp i32 %3 to float, !dbg !510
  %5 = fdiv float %4, 1.000000e+05, !dbg !511
    #dbg_value(float %5, !505, !DIExpression(), !508)
  %6 = tail call float @BtlParam_GetChargeRateA(ptr noundef %0) #5, !dbg !512
    #dbg_value(float %6, !506, !DIExpression(), !508)
  %7 = tail call float @BtlParam_GetChargeRateB(ptr noundef %0) #5, !dbg !513
    #dbg_value(float %7, !507, !DIExpression(), !508)
  %8 = fsub float 1.000000e+00, %5, !dbg !514
  %9 = fmul float %6, %8, !dbg !515
  %10 = fmul float %5, %7, !dbg !516
  %11 = fadd float %10, %9, !dbg !517
  %12 = fmul float %11, 2.000000e+00, !dbg !518
  tail call void @BtlAnim_SetStep(ptr noundef %0, float noundef %12) #5, !dbg !519
  ret void, !dbg !520
}

; Function Attrs: noimplicitfloat
declare !dbg !521 dso_local void @BtlAnim_SetStep(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAct_CancelOnOppC9(ptr noundef %0, float noundef %1) local_unnamed_addr #0 !dbg !522 {
    #dbg_value(ptr %0, !524, !DIExpression(), !533)
    #dbg_value(float %1, !525, !DIExpression(), !533)
  %3 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 93) #5, !dbg !534
  %4 = icmp eq i32 %3, 0, !dbg !535
  br i1 %4, label %18, label %5, !dbg !536

5:                                                ; preds = %2
  %6 = tail call i32 @BtlOpp_GetSeenAction(ptr noundef %0) #5, !dbg !537
  %7 = icmp eq i32 %6, 201, !dbg !538
  br i1 %7, label %8, label %18, !dbg !539

8:                                                ; preds = %5
  %9 = tail call i32 @BtlAct_HasQueued(ptr noundef %0) #5, !dbg !540
  %10 = icmp eq i32 %9, 0, !dbg !542
  br i1 %10, label %11, label %13, !dbg !543

11:                                               ; preds = %8
  %12 = tail call i32 @BtlDecide_Attack(ptr noundef %0, i32 noundef 1) #5, !dbg !544
  br label %13, !dbg !546

13:                                               ; preds = %11, %8
  %14 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #5, !dbg !547
  %15 = fcmp olt float %1, %14, !dbg !548
  br i1 %15, label %16, label %18, !dbg !549

16:                                               ; preds = %13
  %17 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #5, !dbg !550
    #dbg_value(i32 %17, !526, !DIExpression(), !551)
    #dbg_value(ptr %0, !532, !DIExpression(), !551)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %17) #5, !dbg !552
  br label %18, !dbg !553

18:                                               ; preds = %13, %16, %5, %2
  ret void, !dbg !554
}

; Function Attrs: noimplicitfloat
declare !dbg !555 dso_local i32 @BtlChar_TestFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !556 dso_local i32 @BtlOpp_GetSeenAction(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !557 dso_local i32 @BtlAct_HasQueued(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !558 dso_local i32 @BtlDecide_Attack(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !559 dso_local i32 @BtlAct_GetQueued(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAct_PlayPickedVoice(ptr noundef %0) local_unnamed_addr #0 !dbg !560 {
    #dbg_value(ptr %0, !562, !DIExpression(), !564)
  %2 = tail call i32 @BtlAtk_GetVoiceKind(ptr noundef %0) #5, !dbg !565
    #dbg_value(i32 %2, !563, !DIExpression(), !564)
  %3 = icmp sgt i32 %2, -1, !dbg !566
  br i1 %3, label %4, label %5, !dbg !568

4:                                                ; preds = %1
  tail call void @BtlChar_PlayVoice(ptr noundef %0, i32 noundef %2) #5, !dbg !569
  br label %5, !dbg !571

5:                                                ; preds = %4, %1
  ret void, !dbg !572
}

; Function Attrs: noimplicitfloat
declare !dbg !573 dso_local i32 @BtlAtk_GetVoiceKind(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !574 dso_local void @BtlChar_PlayVoice(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 21, 46) i32 @BtlAct_StartSub19B(ptr noundef %0) local_unnamed_addr #0 !dbg !575 {
    #dbg_value(ptr %0, !577, !DIExpression(), !597)
    #dbg_value(i32 0, !578, !DIExpression(), !597)
  %2 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #5, !dbg !598
    #dbg_value(ptr addrspace(271) poison, !579, !DIExpression(), !597)
  tail call void @BtlAnim_PlaySub(ptr noundef %0, i32 noundef 411) #5, !dbg !599
  %3 = tail call i32 @BtlObjAnim_QueryEvent(ptr noundef %2, i64 noundef 1, i32 noundef 1, i32 noundef 6) #5, !dbg !600
    #dbg_value(i32 %3, !595, !DIExpression(), !597)
  br label %4, !dbg !601

4:                                                ; preds = %1, %12
  %5 = phi i32 [ 0, %1 ], [ %13, %12 ]
    #dbg_value(i32 %5, !578, !DIExpression(), !597)
  %6 = shl nuw i32 1, %5, !dbg !602
  %7 = and i32 %6, %3, !dbg !606
  %8 = icmp eq i32 %7, 0, !dbg !607
  br i1 %8, label %12, label %9, !dbg !608

9:                                                ; preds = %4
  %10 = tail call i32 @BtlObjAnim_MaskToNode(i32 noundef %7) #5, !dbg !609
  %11 = tail call i32 @BtlObj_GetNodeSide(i32 noundef %10) #5, !dbg !611
    #dbg_value(i32 %11, !596, !DIExpression(), !597)
  switch i32 %11, label %12 [
    i32 0, label %15
    i32 1, label %16
  ], !dbg !612

12:                                               ; preds = %9, %4
  %13 = add nuw nsw i32 %5, 1, !dbg !614
    #dbg_value(i32 %13, !578, !DIExpression(), !597)
  %14 = icmp eq i32 %13, 32, !dbg !615
  br i1 %14, label %16, label %4, !dbg !616, !llvm.loop !617

15:                                               ; preds = %9
  br label %16, !dbg !620

16:                                               ; preds = %12, %9, %15
  %17 = phi i32 [ 31, %9 ], [ 21, %12 ], [ 45, %15 ], !dbg !597
  ret i32 %17, !dbg !620
}

; Function Attrs: noimplicitfloat
declare !dbg !621 dso_local ptr @BtlChar_GetObj(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !625 dso_local void @BtlAnim_PlaySub(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !626 dso_local i32 @BtlObjAnim_QueryEvent(ptr noundef, i64 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !631 dso_local i32 @BtlObj_GetNodeSide(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !634 dso_local i32 @BtlObjAnim_MaskToNode(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAct_DecideAttackFollow(ptr noundef %0, ptr noundef captures(none) %1) local_unnamed_addr #0 !dbg !637 {
    #dbg_value(ptr %0, !642, !DIExpression(), !654)
    #dbg_value(ptr %1, !643, !DIExpression(), !654)
  %3 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 91) #5, !dbg !655
  %4 = icmp eq i32 %3, 0, !dbg !656
  br i1 %4, label %91, label %5, !dbg !657

5:                                                ; preds = %2
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 11
    #dbg_value(i32 0, !644, !DIExpression(), !654)
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 32
    #dbg_value(i64 0, !644, !DIExpression(), !654)
  %8 = load i8, ptr %6, align 1, !dbg !658
  %9 = icmp sgt i8 %8, -1, !dbg !662
  br i1 %9, label %10, label %16, !dbg !663

10:                                               ; preds = %5
  %11 = add nuw i8 %8, 112, !dbg !664
  %12 = zext i8 %11 to i32, !dbg !664
  %13 = tail call i32 @BtlDecide_QueueAttack(ptr noundef %0, i32 noundef %12) #5, !dbg !667
  %14 = icmp eq i32 %13, 0, !dbg !668
  br i1 %14, label %16, label %15, !dbg !669

15:                                               ; preds = %10
  store i32 1, ptr %7, align 4, !dbg !670
  br label %16, !dbg !672

16:                                               ; preds = %5, %15, %10
    #dbg_value(i64 1, !644, !DIExpression(), !654)
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !658
  %18 = load i8, ptr %17, align 1, !dbg !658
  %19 = icmp sgt i8 %18, -1, !dbg !673
  br i1 %19, label %20, label %26, !dbg !674

20:                                               ; preds = %16
  %21 = add nuw i8 %18, 112, !dbg !664
  %22 = zext i8 %21 to i32, !dbg !664
  %23 = tail call i32 @BtlDecide_QueueAttack(ptr noundef %0, i32 noundef %22) #5, !dbg !667
  %24 = icmp eq i32 %23, 0, !dbg !675
  br i1 %24, label %26, label %25, !dbg !676

25:                                               ; preds = %20
  store i32 1, ptr %7, align 4, !dbg !677
  br label %26, !dbg !672

26:                                               ; preds = %25, %20, %16
    #dbg_value(i64 2, !644, !DIExpression(), !654)
  %27 = load i32, ptr %1, align 4, !dbg !678
  %28 = and i32 %27, 1, !dbg !680
  %29 = icmp eq i32 %28, 0, !dbg !681
  br i1 %29, label %34, label %30, !dbg !682

30:                                               ; preds = %26
  %31 = tail call i32 @BtlDecide_Attack(ptr noundef %0, i32 noundef 524288) #5, !dbg !683
  %32 = icmp eq i32 %31, 0, !dbg !686
  br i1 %32, label %34, label %33, !dbg !687

33:                                               ; preds = %30
  store i32 0, ptr %7, align 4, !dbg !688
  br label %34, !dbg !690

34:                                               ; preds = %30, %33, %26
  %35 = load i32, ptr %1, align 4, !dbg !691
  %36 = and i32 %35, 2, !dbg !693
  %37 = icmp eq i32 %36, 0, !dbg !694
  br i1 %37, label %42, label %38, !dbg !695

38:                                               ; preds = %34
  %39 = tail call i32 @BtlDecide_Attack(ptr noundef %0, i32 noundef 1048576) #5, !dbg !696
  %40 = icmp eq i32 %39, 0, !dbg !699
  br i1 %40, label %42, label %41, !dbg !700

41:                                               ; preds = %38
  store i32 0, ptr %7, align 4, !dbg !701
  br label %42, !dbg !703

42:                                               ; preds = %38, %41, %34
  %43 = load i32, ptr %1, align 4, !dbg !704
  %44 = and i32 %43, 4, !dbg !706
  %45 = icmp eq i32 %44, 0, !dbg !707
  br i1 %45, label %50, label %46, !dbg !708

46:                                               ; preds = %42
  %47 = tail call i32 @BtlDecide_Attack(ptr noundef %0, i32 noundef 1) #5, !dbg !709
  %48 = icmp eq i32 %47, 0, !dbg !712
  br i1 %48, label %50, label %49, !dbg !713

49:                                               ; preds = %46
  store i32 0, ptr %7, align 4, !dbg !714
  br label %50, !dbg !716

50:                                               ; preds = %46, %49, %42
  %51 = load i32, ptr %1, align 4, !dbg !717
  %52 = and i32 %51, 8, !dbg !719
  %53 = icmp eq i32 %52, 0, !dbg !720
  br i1 %53, label %58, label %54, !dbg !721

54:                                               ; preds = %50
  %55 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 52, i32 noundef 1) #5, !dbg !722
  %56 = icmp eq i32 %55, 0, !dbg !725
  br i1 %56, label %58, label %57, !dbg !726

57:                                               ; preds = %54
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 70) #5, !dbg !727
  store i32 0, ptr %7, align 4, !dbg !729
  br label %58, !dbg !730

58:                                               ; preds = %54, %57, %50
  %59 = load i32, ptr %1, align 4, !dbg !731
  %60 = and i32 %59, 256, !dbg !733
  %61 = icmp eq i32 %60, 0, !dbg !734
  br i1 %61, label %66, label %62, !dbg !735

62:                                               ; preds = %58
  %63 = tail call i32 @BtlAct_QueueComboFinish(ptr noundef %0) #5, !dbg !736
  %64 = icmp eq i32 %63, 0, !dbg !739
  br i1 %64, label %66, label %65, !dbg !740

65:                                               ; preds = %62
  store i32 0, ptr %7, align 4, !dbg !741
  br label %66, !dbg !743

66:                                               ; preds = %62, %65, %58
  %67 = load i32, ptr %1, align 4, !dbg !744
  %68 = and i32 %67, 512, !dbg !746
  %69 = icmp eq i32 %68, 0, !dbg !747
  br i1 %69, label %74, label %70, !dbg !748

70:                                               ; preds = %66
  %71 = tail call i32 @BtlAct_QueueComboFinish(ptr noundef %0) #5, !dbg !749
  %72 = icmp eq i32 %71, 0, !dbg !752
  br i1 %72, label %74, label %73, !dbg !753

73:                                               ; preds = %70
  store i32 0, ptr %7, align 4, !dbg !754
  br label %74, !dbg !756

74:                                               ; preds = %70, %73, %66
  %75 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 93) #5, !dbg !757
  %76 = icmp eq i32 %75, 0, !dbg !758
  br i1 %76, label %77, label %91, !dbg !759

77:                                               ; preds = %74
  %78 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !760
  %79 = load float, ptr %78, align 4, !dbg !760
  %80 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #5, !dbg !761
  %81 = fcmp olt float %79, %80, !dbg !762
  br i1 %81, label %82, label %91, !dbg !763

82:                                               ; preds = %77
  %83 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #5, !dbg !764
    #dbg_value(i32 %83, !645, !DIExpression(), !765)
    #dbg_value(ptr %0, !653, !DIExpression(), !765)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %83) #5, !dbg !766
  %84 = load i32, ptr %7, align 4, !dbg !767
  %85 = icmp eq i32 %84, 0, !dbg !769
  br i1 %85, label %91, label %86, !dbg !770

86:                                               ; preds = %82
  %87 = load i32, ptr %1, align 4, !dbg !771
  %88 = and i32 %87, 16, !dbg !774
  %89 = icmp eq i32 %88, 0, !dbg !775
  br i1 %89, label %91, label %90, !dbg !776

90:                                               ; preds = %86
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 221) #5, !dbg !777
  br label %91, !dbg !779

91:                                               ; preds = %74, %82, %90, %86, %77, %2
  ret void, !dbg !780
}

; Function Attrs: noimplicitfloat
declare !dbg !781 dso_local i32 @BtlDecide_QueueAttack(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !782 dso_local i32 @BtlInput_TestAction(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !785 dso_local void @BtlAct_SetQueue(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !788 dso_local i32 @BtlAct_QueueComboFinish(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAct_RequestAttackEnd(ptr noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !789 {
    #dbg_value(ptr %0, !791, !DIExpression(), !794)
    #dbg_value(ptr %1, !792, !DIExpression(), !794)
    #dbg_value(i32 11, !793, !DIExpression(), !794)
  %3 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 92) #5, !dbg !795
  %4 = icmp eq i32 %3, 0, !dbg !797
  br i1 %4, label %10, label %5, !dbg !798

5:                                                ; preds = %2
  %6 = load i32, ptr %1, align 4, !dbg !799
  %7 = and i32 %6, 1024, !dbg !802
  %8 = icmp eq i32 %7, 0, !dbg !803
  %9 = select i1 %8, i32 11, i32 12, !dbg !804
  br label %10, !dbg !804

10:                                               ; preds = %5, %2
  %11 = phi i32 [ 11, %2 ], [ %9, %5 ], !dbg !794
    #dbg_value(i32 %11, !793, !DIExpression(), !794)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %11) #5, !dbg !805
  ret void, !dbg !806
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_RushHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !807 {
    #dbg_value(ptr %0, !809, !DIExpression(), !847)
    #dbg_value(i32 %1, !810, !DIExpression(), !847)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 1000, !dbg !848
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !849
    #dbg_value(ptr addrspace(271) %4, !811, !DIExpression(), !847)
  switch i32 %1, label %109 [
    i32 0, label %5
    i32 1, label %33
    i32 2, label %69
  ], !dbg !850

5:                                                ; preds = %2
  %6 = tail call i32 @BtlAct_TestPoweredSkill(ptr noundef %0, i32 noundef 16) #5, !dbg !852
  %7 = icmp eq i32 %6, 0, !dbg !855
  br i1 %7, label %14, label %8, !dbg !856

8:                                                ; preds = %5
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 3424, !dbg !857
  %10 = load i32, ptr %9, align 4, !dbg !857
  switch i32 %10, label %14 [
    i32 4, label %12
    i32 9, label %11
  ], !dbg !860

11:                                               ; preds = %8
  br label %12, !dbg !861

12:                                               ; preds = %8, %11
  %13 = phi i32 [ 0, %11 ], [ 5, %8 ]
  store i32 %13, ptr %9, align 4, !dbg !864
  br label %14, !dbg !865

14:                                               ; preds = %12, %8, %5
  %15 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 134) #5, !dbg !865
  %16 = icmp eq i32 %15, 0, !dbg !867
  br i1 %16, label %23, label %17, !dbg !868

17:                                               ; preds = %14
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 3424, !dbg !869
  %19 = load i32, ptr %18, align 4, !dbg !869
  %20 = icmp slt i32 %19, 5, !dbg !872
  br i1 %20, label %21, label %22, !dbg !873

21:                                               ; preds = %17
  store i32 5, ptr %18, align 4, !dbg !874
  br label %22, !dbg !876

22:                                               ; preds = %21, %17
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %0, i32 noundef 134) #5, !dbg !877
  br label %23, !dbg !878

23:                                               ; preds = %22, %14
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 3424, !dbg !879
  %25 = load i32, ptr %24, align 4, !dbg !879
  %26 = add nsw i32 %25, 55, !dbg !880
    #dbg_value(i32 %26, !816, !DIExpression(), !847)
  %27 = add nsw i32 %25, 1, !dbg !881
  %28 = srem i32 %27, 10, !dbg !882
  store i32 %28, ptr %24, align 4, !dbg !883
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %26, float noundef 0x3FB9999980000000) #5, !dbg !884
  tail call void @BtlMove_BeginRiseToOpponent(ptr noundef %0) #5, !dbg !885
  %29 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #5, !dbg !886
  %30 = addrspacecast ptr %29 to ptr addrspace(271), !dbg !887
    #dbg_value(ptr addrspace(271) %30, !812, !DIExpression(), !847)
  %31 = tail call float @BtlAtk_GetLaunchSpeed(ptr noundef %0) #5, !dbg !888
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 152, !dbg !889
  store float %31, ptr addrspace(271) %32, align 4, !dbg !890
  br label %109, !dbg !891

33:                                               ; preds = %2
  %34 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !892
    #dbg_value(i32 poison, !814, !DIExpression(), !847)
  %35 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !893
  switch i32 %35, label %57 [
    i32 55, label %36
    i32 56, label %36
    i32 57, label %36
    i32 58, label %36
    i32 60, label %36
    i32 61, label %36
    i32 62, label %36
    i32 63, label %36
    i32 59, label %40
    i32 64, label %40
    i32 0, label %50
    i32 38, label %50
  ], !dbg !894

36:                                               ; preds = %33, %33, %33, %33, %33, %33, %33, %33
  %37 = icmp eq i32 %34, 0, !dbg !892
  %38 = select i1 %37, i32 0, i32 38, !dbg !895
    #dbg_value(i32 %38, !814, !DIExpression(), !847)
  %39 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef %38, float noundef 0x3FD3333320000000, i32 noundef 0) #5, !dbg !896
  br label %55, !dbg !897

40:                                               ; preds = %33, %33
  %41 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #5, !dbg !898
  %42 = icmp eq i32 %41, 0, !dbg !900
  br i1 %42, label %44, label %43, !dbg !901

43:                                               ; preds = %40
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #5, !dbg !902
  br label %44, !dbg !904

44:                                               ; preds = %43, %40
  %45 = tail call float @BtlAnim_GetFrame(ptr noundef %0) #5, !dbg !905
  %46 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #5, !dbg !906
    #dbg_value(ptr %46, !817, !DIExpression(), !907)
  %47 = tail call i32 @BtlObjAnim_QueryEvent(ptr noundef %46, i64 noundef 2, i32 noundef 0, i32 noundef 2) #5, !dbg !908
  %48 = sitofp i32 %47 to float, !dbg !909
  %49 = fcmp olt float %45, %48, !dbg !910
  br i1 %49, label %55, label %57, !dbg !911

50:                                               ; preds = %33, %33
  %51 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 1) #5, !dbg !912
  %52 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 52) #5, !dbg !913
  %53 = icmp eq i32 %52, 0, !dbg !915
  br i1 %53, label %54, label %55, !dbg !916

54:                                               ; preds = %50
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #5, !dbg !917
  br label %55, !dbg !919

55:                                               ; preds = %50, %54, %44, %36
  %56 = phi i32 [ 64, %36 ], [ 64, %44 ], [ 135, %54 ], [ 135, %50 ]
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef %56) #5, !dbg !920
  br label %57, !dbg !921

57:                                               ; preds = %55, %44, %33
    #dbg_value(i32 6, !815, !DIExpression(), !847)
  %58 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 91) #5, !dbg !921
  %59 = icmp eq i32 %58, 0, !dbg !923
  br i1 %59, label %60, label %63, !dbg !924

60:                                               ; preds = %57
  %61 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 93) #5, !dbg !925
  %62 = icmp eq i32 %61, 0, !dbg !926
  br i1 %62, label %64, label %63, !dbg !927

63:                                               ; preds = %60, %57
    #dbg_value(i32 2, !815, !DIExpression(), !847)
  br label %64, !dbg !928

64:                                               ; preds = %63, %60
  %65 = phi i32 [ 2, %63 ], [ 6, %60 ], !dbg !930
    #dbg_value(i32 %65, !815, !DIExpression(), !847)
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef %65, i32 noundef 5, i32 noundef 2, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #5, !dbg !931
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #5, !dbg !932
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 213) #5, !dbg !933
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 136) #5, !dbg !934
  %66 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #5, !dbg !935
  %67 = icmp eq i32 %66, 0, !dbg !937
  br i1 %67, label %109, label %68, !dbg !938

68:                                               ; preds = %64
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !939
  br label %109, !dbg !941

69:                                               ; preds = %2
  %70 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !942
  switch i32 %70, label %109 [
    i32 55, label %71
    i32 56, label %71
    i32 57, label %71
    i32 58, label %71
    i32 60, label %71
    i32 61, label %71
    i32 62, label %71
    i32 63, label %71
    i32 59, label %78
    i32 38, label %105
    i32 0, label %105
  ], !dbg !943

71:                                               ; preds = %69, %69, %69, %69, %69, %69, %69, %69
  %72 = tail call i32 @BtlDecide_Main(ptr noundef %0, i32 noundef 139264) #5, !dbg !944
  %73 = tail call i32 @BtlDecide_Attack(ptr noundef %0, i32 noundef 2101363) #5, !dbg !945
  %74 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 49) #5, !dbg !946
  %75 = icmp eq i32 %74, 0, !dbg !947
  br i1 %75, label %109, label %76, !dbg !948

76:                                               ; preds = %71
  %77 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #5, !dbg !949
    #dbg_value(i32 %77, !823, !DIExpression(), !950)
    #dbg_value(ptr %0, !830, !DIExpression(), !950)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %77) #5, !dbg !951
  br label %109, !dbg !952

78:                                               ; preds = %69
  %79 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 91) #5, !dbg !953
  %80 = icmp eq i32 %79, 0, !dbg !954
  br i1 %80, label %109, label %81, !dbg !955

81:                                               ; preds = %78
  %82 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #5, !dbg !956
  %83 = fcmp ogt float %82, 0x3FD9999980000000, !dbg !957
  br i1 %83, label %84, label %91, !dbg !958

84:                                               ; preds = %81
  %85 = tail call float @BtlAct_GetHeightRatio(ptr noundef %0) #5, !dbg !959
  %86 = fcmp olt float %85, 5.000000e-01, !dbg !960
  %87 = select i1 %86, i32 123, i32 124, !dbg !961
    #dbg_value(i32 %87, !831, !DIExpression(), !962)
    #dbg_value(ptr %0, !838, !DIExpression(), !962)
  %88 = tail call i32 @BtlDecide_QueueAttack(ptr noundef %0, i32 noundef %87) #5, !dbg !963
  %89 = icmp eq i32 %88, 0, !dbg !964
  br i1 %89, label %91, label %90, !dbg !965

90:                                               ; preds = %84
  store float 0x3FE3333320000000, ptr addrspace(271) %4, align 4, !dbg !966
  br label %91, !dbg !968

91:                                               ; preds = %84, %90, %81
  %92 = tail call i32 @BtlParam_GetFlags2(ptr noundef %0) #5, !dbg !969
  %93 = and i32 %92, 2, !dbg !971
  %94 = icmp eq i32 %93, 0, !dbg !972
  br i1 %94, label %99, label %95, !dbg !973

95:                                               ; preds = %91
  %96 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 42, i32 noundef 1) #5, !dbg !974
  %97 = icmp eq i32 %96, 0, !dbg !977
  br i1 %97, label %99, label %98, !dbg !978

98:                                               ; preds = %95
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 31) #5, !dbg !979
  store float 5.000000e-01, ptr addrspace(271) %4, align 4, !dbg !981
  br label %99, !dbg !982

99:                                               ; preds = %95, %98, %91
  %100 = load float, ptr addrspace(271) %4, align 4, !dbg !983
  %101 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #5, !dbg !984
  %102 = fcmp olt float %100, %101, !dbg !985
  br i1 %102, label %103, label %109, !dbg !986

103:                                              ; preds = %99
  %104 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #5, !dbg !987
    #dbg_value(i32 %104, !839, !DIExpression(), !988)
    #dbg_value(ptr %0, !843, !DIExpression(), !988)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %104) #5, !dbg !989
  br label %109, !dbg !990

105:                                              ; preds = %69, %69
  %106 = tail call i32 @BtlDecide_Main(ptr noundef %0, i32 noundef 139264) #5, !dbg !991
  %107 = tail call i32 @BtlDecide_Attack(ptr noundef %0, i32 noundef 2101363) #5, !dbg !992
  %108 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #5, !dbg !993
    #dbg_value(i32 %108, !844, !DIExpression(), !994)
    #dbg_value(ptr %0, !846, !DIExpression(), !994)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %108) #5, !dbg !995
  br label %109, !dbg !996

109:                                              ; preds = %68, %64, %23, %2, %105, %69, %76, %71, %99, %103, %78
  ret i32 undef, !dbg !997
}

; Function Attrs: noimplicitfloat
declare !dbg !998 dso_local i32 @BtlAct_TestPoweredSkill(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !999 dso_local void @BtlChar_ClearFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1000 dso_local void @BtlMove_BeginRiseToOpponent(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1001 dso_local float @BtlAtk_GetLaunchSpeed(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1002 dso_local i32 @BtlAnim_GetId(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1003 dso_local i32 @BtlAnim_AdvanceThen(ptr noundef, i32 noundef, float noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1006 dso_local i32 @BtlAnim_Advance(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1007 dso_local float @BtlAnim_GetFrame(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1008 dso_local void @BtlMove_ApplyGravity(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1009 dso_local i32 @BtlDecide_Main(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1010 dso_local float @BtlAct_GetHeightRatio(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1011 dso_local i32 @BtlParam_GetFlags2(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_RushAutoHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1012 {
    #dbg_value(ptr %0, !1014, !DIExpression(), !1023)
    #dbg_value(i32 %1, !1015, !DIExpression(), !1023)
  switch i32 %1, label %41 [
    i32 0, label %3
    i32 1, label %12
  ], !dbg !1024

3:                                                ; preds = %2
  %4 = tail call i32 @BtlAct_GetPrev(ptr noundef %0) #5, !dbg !1026
  %5 = icmp eq i32 %4, 69, !dbg !1029
  br i1 %5, label %7, label %6, !dbg !1030

6:                                                ; preds = %3
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 55, float noundef 0x3FB9999980000000) #5, !dbg !1031
  br label %7, !dbg !1033

7:                                                ; preds = %6, %3
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 1192, !dbg !1034
  %9 = load float, ptr %8, align 4, !dbg !1034
  %10 = fcmp olt float %9, 0.000000e+00, !dbg !1035
  %11 = select i1 %10, i32 17, i32 18, !dbg !1036
  tail call void @ChrCam_RequestCut(ptr noundef %0, i32 noundef 1, i32 noundef %11) #5, !dbg !1037
  br label %41, !dbg !1038

12:                                               ; preds = %2
  %13 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !1039
  switch i32 %13, label %37 [
    i32 55, label %14
    i32 56, label %14
    i32 57, label %14
    i32 60, label %14
    i32 61, label %14
    i32 62, label %14
    i32 63, label %14
    i32 58, label %18
    i32 64, label %20
  ], !dbg !1040

14:                                               ; preds = %12, %12, %12, %12, %12, %12, %12
  tail call void @BtlAnim_SetStep(ptr noundef %0, float noundef 3.000000e+00) #5, !dbg !1041
    #dbg_value(float 0.000000e+00, !1016, !DIExpression(), !1042)
  %15 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !1043
  %16 = add nsw i32 %15, 1, !dbg !1044
    #dbg_value(i32 %16, !1021, !DIExpression(), !1042)
    #dbg_value(ptr %0, !1022, !DIExpression(), !1042)
  %17 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef %16, float noundef 0.000000e+00, i32 noundef 0) #5, !dbg !1045
  br label %37, !dbg !1046

18:                                               ; preds = %12
  tail call void @BtlAnim_SetStep(ptr noundef %0, float noundef 3.000000e+00) #5, !dbg !1047
  %19 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef 60, float noundef 0.000000e+00, i32 noundef 0) #5, !dbg !1048
  br label %37, !dbg !1049

20:                                               ; preds = %12
  %21 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #5, !dbg !1050
  %22 = icmp eq i32 %21, 0, !dbg !1052
  br i1 %22, label %24, label %23, !dbg !1053

23:                                               ; preds = %20
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #5, !dbg !1054
  br label %24, !dbg !1056

24:                                               ; preds = %23, %20
  %25 = tail call i32 @BtlAnim_IsNew(ptr noundef %0) #5, !dbg !1057
  %26 = icmp eq i32 %25, 0, !dbg !1059
  br i1 %26, label %27, label %37, !dbg !1060

27:                                               ; preds = %24
  %28 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #5, !dbg !1061
  %29 = getelementptr inbounds nuw i8, ptr %28, i64 3245, !dbg !1064
  %30 = load i8, ptr %29, align 1, !dbg !1064
  %31 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #5, !dbg !1065
  %32 = getelementptr inbounds nuw i8, ptr %31, i64 3244, !dbg !1066
  %33 = load i8, ptr %32, align 4, !dbg !1066
  %34 = xor i8 %33, %30, !dbg !1067
  %35 = icmp eq i8 %34, -1, !dbg !1067
  br i1 %35, label %36, label %37, !dbg !1068

36:                                               ; preds = %27
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 144) #5, !dbg !1069
  br label %37, !dbg !1071

37:                                               ; preds = %24, %36, %27, %12, %18, %14
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 2, i32 noundef 5, i32 noundef 2, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #5, !dbg !1072
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #5, !dbg !1073
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 213) #5, !dbg !1074
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 136) #5, !dbg !1075
  %38 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #5, !dbg !1076
  %39 = icmp eq i32 %38, 0, !dbg !1078
  br i1 %39, label %41, label %40, !dbg !1079

40:                                               ; preds = %37
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !1080
  br label %41, !dbg !1082

41:                                               ; preds = %7, %2, %37, %40
  ret i32 undef, !dbg !1083
}

; Function Attrs: noimplicitfloat
declare !dbg !1084 dso_local i32 @BtlAct_GetPrev(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1085 dso_local void @ChrCam_RequestCut(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1088 dso_local i32 @BtlAnim_IsNew(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_RushRapidHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1089 {
    #dbg_value(ptr %0, !1091, !DIExpression(), !1121)
    #dbg_value(i32 %1, !1092, !DIExpression(), !1121)
  switch i32 %1, label %86 [
    i32 0, label %3
    i32 1, label %27
    i32 2, label %58
  ], !dbg !1122

3:                                                ; preds = %2
  %4 = tail call i32 @BtlAct_GetPrev(ptr noundef %0) #5, !dbg !1123
  %5 = icmp eq i32 %4, 70, !dbg !1124
  br i1 %5, label %9, label %6, !dbg !1125

6:                                                ; preds = %3
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 3428, !dbg !1126
  store i32 0, ptr %7, align 4, !dbg !1127
  %8 = tail call i32 @BtlParam_GetDashSound(ptr noundef %0) #5, !dbg !1128
    #dbg_value(i32 %8, !1097, !DIExpression(), !1129)
    #dbg_value(ptr %0, !1103, !DIExpression(), !1129)
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef %8) #5, !dbg !1130
  tail call void @BtlChar_PlayVoice(ptr noundef %0, i32 noundef 7) #5, !dbg !1131
  br label %9, !dbg !1132

9:                                                ; preds = %6, %3
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 3428, !dbg !1133
  %11 = load i32, ptr %10, align 4, !dbg !1133
  %12 = tail call i32 @BtlUtil_Clamp(i32 noundef %11, i32 noundef 0, i32 noundef 4) #5, !dbg !1134
  store i32 %12, ptr %10, align 4, !dbg !1135
  %13 = add nsw i32 %12, 60, !dbg !1136
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %13, float noundef 0x3FB9999980000000) #5, !dbg !1137
  %14 = load i32, ptr %10, align 4, !dbg !1138
  %15 = add nsw i32 %14, 1, !dbg !1139
  store i32 %15, ptr %10, align 4, !dbg !1140
  tail call void @BtlMove_BeginRiseToOpponent(ptr noundef %0) #5, !dbg !1141
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !1142
  %16 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #5, !dbg !1143
  %17 = addrspacecast ptr %16 to ptr addrspace(271), !dbg !1144
    #dbg_value(ptr addrspace(271) %17, !1093, !DIExpression(), !1121)
  %18 = tail call float @BtlAtk_GetLaunchSpeed(ptr noundef %0) #5, !dbg !1145
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 152, !dbg !1146
  store float %18, ptr addrspace(271) %19, align 4, !dbg !1147
  %20 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 19) #5, !dbg !1148
  %21 = icmp eq i32 %20, 0, !dbg !1150
  br i1 %21, label %86, label %22, !dbg !1151

22:                                               ; preds = %9
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 1192, !dbg !1152
  %24 = load float, ptr %23, align 4, !dbg !1152
  %25 = fcmp olt float %24, 0.000000e+00, !dbg !1154
  %26 = select i1 %25, i32 26, i32 27, !dbg !1155
  tail call void @ChrCam_RequestCut(ptr noundef nonnull %0, i32 noundef 1, i32 noundef %26) #5, !dbg !1156
  br label %86, !dbg !1157

27:                                               ; preds = %2
  %28 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !1158
    #dbg_value(i32 poison, !1094, !DIExpression(), !1121)
  %29 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !1159
  switch i32 %29, label %57 [
    i32 60, label %30
    i32 61, label %30
    i32 62, label %30
    i32 63, label %30
    i32 64, label %34
    i32 0, label %52
    i32 38, label %52
  ], !dbg !1160

30:                                               ; preds = %27, %27, %27, %27
  %31 = icmp eq i32 %28, 0, !dbg !1158
  %32 = select i1 %31, i32 0, i32 38, !dbg !1161
    #dbg_value(i32 %32, !1094, !DIExpression(), !1121)
  tail call void @BtlAnim_SetStep(ptr noundef %0, float noundef 3.000000e+00) #5, !dbg !1162
  tail call void @BtlAnim_SetObjRate(ptr noundef %0, float noundef 2.000000e+00) #5, !dbg !1163
  %33 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef %32, float noundef 0x3FD3333320000000, i32 noundef 0) #5, !dbg !1164
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 9) #5, !dbg !1165
  br label %57, !dbg !1166

34:                                               ; preds = %27
  %35 = tail call float @BtlAnim_GetFrame(ptr noundef %0) #5, !dbg !1167
  %36 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #5, !dbg !1168
    #dbg_value(ptr %36, !1104, !DIExpression(), !1169)
  %37 = tail call i32 @BtlObjAnim_QueryEvent(ptr noundef %36, i64 noundef 1, i32 noundef 0, i32 noundef 0) #5, !dbg !1170
  %38 = sitofp i32 %37 to float, !dbg !1171
  %39 = fcmp olt float %35, %38, !dbg !1172
  br i1 %39, label %40, label %41, !dbg !1173

40:                                               ; preds = %34
  tail call void @BtlAnim_SetStep(ptr noundef %0, float noundef 3.000000e+00) #5, !dbg !1174
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 9) #5, !dbg !1176
  br label %42, !dbg !1177

41:                                               ; preds = %34
  tail call void @ChrCam_EndCut(ptr noundef %0) #5, !dbg !1178
  br label %42

42:                                               ; preds = %41, %40
  %43 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #5, !dbg !1180
  %44 = icmp eq i32 %43, 0, !dbg !1182
  br i1 %44, label %46, label %45, !dbg !1183

45:                                               ; preds = %42
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #5, !dbg !1184
  br label %46, !dbg !1186

46:                                               ; preds = %45, %42
  %47 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 91) #5, !dbg !1187
  %48 = icmp eq i32 %47, 0, !dbg !1189
  br i1 %48, label %57, label %49, !dbg !1190

49:                                               ; preds = %46
  %50 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #5, !dbg !1191
  %51 = getelementptr inbounds nuw i8, ptr %50, i64 152, !dbg !1193
  store float 0.000000e+00, ptr %51, align 4, !dbg !1194
  br label %57, !dbg !1195

52:                                               ; preds = %27, %27
  %53 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 1) #5, !dbg !1196
  %54 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 52) #5, !dbg !1197
  %55 = icmp eq i32 %54, 0, !dbg !1199
  br i1 %55, label %56, label %57, !dbg !1200

56:                                               ; preds = %52
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #5, !dbg !1201
  br label %57, !dbg !1203

57:                                               ; preds = %52, %56, %46, %49, %27, %30
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 2, i32 noundef 5, i32 noundef 2, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #5, !dbg !1204
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #5, !dbg !1205
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 213) #5, !dbg !1206
  br label %86, !dbg !1207

58:                                               ; preds = %2
    #dbg_value(i32 0, !1095, !DIExpression(), !1121)
    #dbg_value(i32 0, !1096, !DIExpression(), !1121)
  %59 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !1208
  switch i32 %59, label %86 [
    i32 60, label %60
    i32 61, label %60
    i32 62, label %60
    i32 63, label %60
    i32 0, label %63
    i32 38, label %63
  ], !dbg !1209

60:                                               ; preds = %58, %58, %58, %58
    #dbg_value(i32 1, !1095, !DIExpression(), !1121)
  %61 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 49) #5, !dbg !1210
  %62 = icmp eq i32 %61, 0, !dbg !1213
  br label %63, !dbg !1214

63:                                               ; preds = %58, %58, %60
  %64 = phi i1 [ %62, %60 ], [ false, %58 ], [ false, %58 ], !dbg !1215
    #dbg_value(i32 poison, !1095, !DIExpression(), !1121)
    #dbg_value(i32 poison, !1096, !DIExpression(), !1121)
  %65 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 6) #5, !dbg !1216
  %66 = icmp eq i32 %65, 0, !dbg !1218
  br i1 %66, label %73, label %67, !dbg !1219

67:                                               ; preds = %63
  %68 = tail call i32 @BtlAct_TestAttackSkill(ptr noundef %0, i32 noundef 60) #5, !dbg !1220
  %69 = icmp eq i32 %68, 0, !dbg !1221
  br i1 %69, label %73, label %70, !dbg !1222

70:                                               ; preds = %67
  %71 = tail call i32 @BtlChar_TestMemberUnk70(ptr noundef %0) #5, !dbg !1223
  %72 = icmp eq i32 %71, 0, !dbg !1224
  br i1 %72, label %74, label %73, !dbg !1225

73:                                               ; preds = %70, %67, %63
  br label %74

74:                                               ; preds = %70, %73
  %75 = phi i32 [ 157, %73 ], [ 172, %70 ]
  %76 = tail call i32 @BtlDecide_QueueAttack(ptr noundef %0, i32 noundef %75) #5, !dbg !1226
  %77 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 52, i32 noundef 1) #5, !dbg !1227
  %78 = icmp eq i32 %77, 0, !dbg !1229
  br i1 %78, label %80, label %79, !dbg !1230

79:                                               ; preds = %74
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 70) #5, !dbg !1231
  br label %80, !dbg !1233

80:                                               ; preds = %79, %74
  br i1 %64, label %86, label %81, !dbg !1234

81:                                               ; preds = %80
  %82 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 91) #5, !dbg !1235
  %83 = icmp eq i32 %82, 0, !dbg !1236
  br i1 %83, label %86, label %84, !dbg !1237

84:                                               ; preds = %81
  %85 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #5, !dbg !1238
    #dbg_value(i32 %85, !1110, !DIExpression(), !1239)
    #dbg_value(ptr %0, !1120, !DIExpression(), !1239)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %85) #5, !dbg !1240
  br label %86, !dbg !1241

86:                                               ; preds = %57, %22, %9, %58, %2, %81, %84, %80
  ret i32 undef, !dbg !1242
}

; Function Attrs: noimplicitfloat
declare !dbg !1243 dso_local i32 @BtlParam_GetDashSound(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1244 dso_local void @BtlCharSnd_PlayCommon(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1245 dso_local i32 @BtlUtil_Clamp(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1248 dso_local void @BtlAnim_SetObjRate(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1249 dso_local void @ChrCam_EndCut(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1250 dso_local i32 @BtlAct_TestAttackSkill(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1251 dso_local i32 @BtlChar_TestMemberUnk70(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_SmashChargeHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1252 {
    #dbg_value(ptr %0, !1254, !DIExpression(), !1307)
    #dbg_value(i32 %1, !1255, !DIExpression(), !1307)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 976, !dbg !1308
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 984, !dbg !1309
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !1310
    #dbg_value(ptr addrspace(271) %5, !1256, !DIExpression(), !1307)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 1000, !dbg !1311
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !1312
    #dbg_value(ptr addrspace(271) %7, !1258, !DIExpression(), !1307)
  switch i32 %1, label %210 [
    i32 0, label %8
    i32 1, label %18
    i32 2, label %135
  ], !dbg !1313

8:                                                ; preds = %2
    #dbg_value(i32 0, !1260, !DIExpression(), !1307)
  %9 = tail call i32 @BtlAct_GetCurrent(ptr noundef %0) #5, !dbg !1315
  %10 = add i32 %9, -71, !dbg !1317
  %11 = icmp ult i32 %10, 6, !dbg !1317
  br i1 %11, label %12, label %16, !dbg !1317

12:                                               ; preds = %8
  %13 = zext nneg i32 %10 to i64, !dbg !1317
  %14 = getelementptr inbounds nuw i32, ptr @switch.table.BtlAct_SmashFullHandler, i64 %13, !dbg !1317
  %15 = load i32, ptr %14, align 4, !dbg !1317
  br label %16, !dbg !1317

16:                                               ; preds = %12, %8
  %17 = phi i32 [ 0, %8 ], [ %15, %12 ], !dbg !1318
    #dbg_value(i32 %17, !1260, !DIExpression(), !1307)
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %17, float noundef 0x3FC3333320000000) #5, !dbg !1319
  tail call void @BtlMove_BeginRiseToOpponent(ptr noundef %0) #5, !dbg !1320
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 46) #5, !dbg !1321
  br label %210, !dbg !1322

18:                                               ; preds = %2
    #dbg_value(float 0.000000e+00, !1265, !DIExpression(), !1307)
    #dbg_value(float 0x3FEDA12F20000000, !1266, !DIExpression(), !1307)
    #dbg_value(float 0.000000e+00, !1267, !DIExpression(), !1307)
    #dbg_value(i32 6, !1261, !DIExpression(), !1307)
    #dbg_value(i32 5, !1262, !DIExpression(), !1307)
    #dbg_value(i32 0, !1263, !DIExpression(), !1307)
  %19 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 129) #5, !dbg !1323
  %20 = icmp eq i32 %19, 0, !dbg !1325
  %21 = select i1 %20, float 0.000000e+00, float 0x3FA015BF60000000, !dbg !1326
  %22 = select i1 %20, float 0.000000e+00, float 0x3FDDA12F20000000, !dbg !1326
  %23 = select i1 %20, i32 6, i32 2, !dbg !1326
    #dbg_value(i32 %23, !1261, !DIExpression(), !1307)
    #dbg_value(float %22, !1265, !DIExpression(), !1307)
    #dbg_value(float %21, !1267, !DIExpression(), !1307)
  %24 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !1327
  switch i32 %24, label %126 [
    i32 74, label %25
    i32 77, label %25
    i32 80, label %25
    i32 83, label %25
    i32 86, label %25
    i32 89, label %25
    i32 75, label %45
    i32 78, label %45
    i32 81, label %45
    i32 84, label %45
    i32 87, label %45
    i32 90, label %45
    i32 76, label %54
    i32 79, label %54
    i32 82, label %54
    i32 85, label %54
    i32 88, label %54
    i32 91, label %54
  ], !dbg !1328

25:                                               ; preds = %18, %18, %18, %18, %18, %18
    #dbg_value(ptr %0, !504, !DIExpression(), !1329)
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 3456, !dbg !1331
  %27 = load i32, ptr %26, align 4, !dbg !1331
  %28 = sitofp i32 %27 to float, !dbg !1332
  %29 = fdiv float %28, 1.000000e+05, !dbg !1333
    #dbg_value(float %29, !505, !DIExpression(), !1329)
  %30 = tail call float @BtlParam_GetChargeRateA(ptr noundef %0) #5, !dbg !1334
    #dbg_value(float %30, !506, !DIExpression(), !1329)
  %31 = tail call float @BtlParam_GetChargeRateB(ptr noundef %0) #5, !dbg !1335
    #dbg_value(float %31, !507, !DIExpression(), !1329)
  %32 = fsub float 1.000000e+00, %29, !dbg !1336
  %33 = fmul float %30, %32, !dbg !1337
  %34 = fmul float %29, %31, !dbg !1338
  %35 = fadd float %34, %33, !dbg !1339
  %36 = fmul float %35, 2.000000e+00, !dbg !1340
  tail call void @BtlAnim_SetStep(ptr noundef %0, float noundef %36) #5, !dbg !1341
  %37 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 132) #5, !dbg !1342
  %38 = icmp eq i32 %37, 0, !dbg !1343
  br i1 %38, label %39, label %43, !dbg !1344

39:                                               ; preds = %25
    #dbg_value(float 0.000000e+00, !1268, !DIExpression(), !1345)
  %40 = tail call i32 @BtlAnim_GetId(ptr noundef nonnull %0) #5, !dbg !1346
  %41 = add nsw i32 %40, 1, !dbg !1347
    #dbg_value(i32 %41, !1275, !DIExpression(), !1345)
    #dbg_value(ptr %0, !1276, !DIExpression(), !1345)
  %42 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef nonnull %0, i32 noundef %41, float noundef 0.000000e+00, i32 noundef 0) #5, !dbg !1348
  br label %88, !dbg !1349

43:                                               ; preds = %25
  %44 = tail call i32 @BtlAnim_Advance(ptr noundef nonnull %0, i32 noundef 0) #5, !dbg !1350
  br label %88

45:                                               ; preds = %18, %18, %18, %18, %18, %18
  tail call void @BtlAct_SetChargeAnimDuration(ptr noundef %0) #6, !dbg !1352
  %46 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 132) #5, !dbg !1353
  %47 = icmp ne i32 %46, 0, !dbg !1355
  %48 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #5, !dbg !1356
  %49 = icmp eq i32 %48, 0
  %50 = select i1 %47, i1 true, i1 %49, !dbg !1357
  br i1 %50, label %88, label %51, !dbg !1357

51:                                               ; preds = %45
  %52 = load i32, ptr %3, align 4, !dbg !1358
  %53 = or i32 %52, 1, !dbg !1362
  store i32 %53, ptr %3, align 4, !dbg !1363
  br label %88, !dbg !1364

54:                                               ; preds = %18, %18, %18, %18, %18, %18
  %55 = tail call i32 @BtlAnim_IsNew(ptr noundef %0) #5, !dbg !1365
  %56 = icmp eq i32 %55, 0, !dbg !1367
  br i1 %56, label %71, label %57, !dbg !1368

57:                                               ; preds = %54
  %58 = getelementptr inbounds nuw i8, ptr %0, i64 3448, !dbg !1369
  %59 = load float, ptr %58, align 4, !dbg !1369
  %60 = fcmp ogt float %59, 0x3FEFAE1460000000, !dbg !1372
  br i1 %60, label %61, label %62, !dbg !1373

61:                                               ; preds = %57
  tail call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef 47) #5, !dbg !1374
  tail call void @BtlChar_SetVibration(ptr noundef nonnull %0, float noundef 1.000000e+00, float noundef 0x3FD3333320000000) #5, !dbg !1376
  br label %62, !dbg !1377

62:                                               ; preds = %61, %57
    #dbg_value(ptr %0, !562, !DIExpression(), !1378)
  %63 = tail call i32 @BtlAtk_GetVoiceKind(ptr noundef nonnull %0) #5, !dbg !1380
    #dbg_value(i32 %63, !563, !DIExpression(), !1378)
  %64 = icmp sgt i32 %63, -1, !dbg !1381
  br i1 %64, label %65, label %66, !dbg !1382

65:                                               ; preds = %62
  tail call void @BtlChar_PlayVoice(ptr noundef nonnull %0, i32 noundef %63) #5, !dbg !1383
  br label %66, !dbg !1384

66:                                               ; preds = %62, %65
  %67 = tail call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #5, !dbg !1385
  %68 = addrspacecast ptr %67 to ptr addrspace(271), !dbg !1386
    #dbg_value(ptr addrspace(271) %68, !1259, !DIExpression(), !1307)
  %69 = tail call float @BtlAtk_GetLaunchSpeed(ptr noundef nonnull %0) #5, !dbg !1387
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 152, !dbg !1388
  store float %69, ptr addrspace(271) %70, align 4, !dbg !1389
  br label %71, !dbg !1390

71:                                               ; preds = %66, %54
  %72 = getelementptr inbounds nuw i8, ptr %0, i64 3448, !dbg !1391
  %73 = load float, ptr %72, align 4, !dbg !1391
  %74 = fadd float %73, 1.000000e+00, !dbg !1392
  tail call void @BtlAnim_SetObjRate(ptr noundef %0, float noundef %74) #5, !dbg !1393
  %75 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #5, !dbg !1394
  %76 = icmp eq i32 %75, 0, !dbg !1396
  br i1 %76, label %78, label %77, !dbg !1397

77:                                               ; preds = %71
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef 11) #5, !dbg !1398
  br label %78, !dbg !1400

78:                                               ; preds = %77, %71
    #dbg_value(float 0.000000e+00, !1265, !DIExpression(), !1307)
    #dbg_value(i32 6, !1261, !DIExpression(), !1307)
    #dbg_value(float 0.000000e+00, !1267, !DIExpression(), !1307)
  %79 = tail call i32 @BtlMove_IsBlockedByOpponent(ptr noundef nonnull %0) #5, !dbg !1401
  %80 = icmp eq i32 %79, 0, !dbg !1403
  br i1 %80, label %126, label %81, !dbg !1404

81:                                               ; preds = %78
  %82 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 91) #5, !dbg !1405
  %83 = icmp eq i32 %82, 0, !dbg !1408
  br i1 %83, label %84, label %87, !dbg !1409

84:                                               ; preds = %81
  %85 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 93) #5, !dbg !1410
  %86 = icmp eq i32 %85, 0, !dbg !1411
  br i1 %86, label %126, label %87, !dbg !1412

87:                                               ; preds = %84, %81
    #dbg_value(float 0x400921FB40000000, !1267, !DIExpression(), !1307)
    #dbg_value(i32 2, !1261, !DIExpression(), !1307)
  br label %126, !dbg !1413

88:                                               ; preds = %45, %39, %43, %51
    #dbg_value(i32 %23, !1261, !DIExpression(), !1307)
    #dbg_value(i32 poison, !1263, !DIExpression(), !1307)
    #dbg_value(float %22, !1265, !DIExpression(), !1307)
    #dbg_value(float %21, !1267, !DIExpression(), !1307)
  %89 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 132) #5, !dbg !1415
  %90 = icmp eq i32 %89, 0, !dbg !1416
  br i1 %90, label %91, label %103, !dbg !1417

91:                                               ; preds = %88
  %92 = tail call i32 @BtlAct_StepCharge(ptr noundef %0) #6, !dbg !1418
  %93 = icmp eq i32 %92, 0, !dbg !1421
  br i1 %93, label %126, label %94, !dbg !1422

94:                                               ; preds = %91
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 30) #5, !dbg !1423
  %95 = getelementptr inbounds nuw i8, ptr %0, i64 3460, !dbg !1425
  %96 = load i32, ptr %95, align 4, !dbg !1425
  %97 = icmp eq i32 %96, 0, !dbg !1427
  br i1 %97, label %98, label %100, !dbg !1428

98:                                               ; preds = %94
  tail call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef 19) #5, !dbg !1429
  tail call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef 15) #5, !dbg !1431
  %99 = load i32, ptr %95, align 4, !dbg !1432
  br label %100, !dbg !1433

100:                                              ; preds = %98, %94
  %101 = phi i32 [ %99, %98 ], [ %96, %94 ], !dbg !1432
  %102 = add nsw i32 %101, 1, !dbg !1434
  store i32 %102, ptr %95, align 4, !dbg !1435
  br label %126, !dbg !1436

103:                                              ; preds = %88
  %104 = load i32, ptr addrspace(271) %5, align 4, !dbg !1437
  %105 = icmp eq i32 %104, 0, !dbg !1439
  br i1 %105, label %106, label %108, !dbg !1440

106:                                              ; preds = %103
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 12) #5, !dbg !1441
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 32) #5, !dbg !1443
  %107 = load i32, ptr addrspace(271) %5, align 4, !dbg !1444
  br label %108, !dbg !1446

108:                                              ; preds = %106, %103
  %109 = phi i32 [ %107, %106 ], [ %104, %103 ], !dbg !1444
  %110 = icmp sgt i32 %109, 1, !dbg !1447
  br i1 %110, label %111, label %118, !dbg !1448

111:                                              ; preds = %108
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 11) #5, !dbg !1449
    #dbg_value(float 0x40403425C0000000, !1265, !DIExpression(), !1307)
    #dbg_value(i32 2, !1261, !DIExpression(), !1307)
    #dbg_value(float 1.000000e+04, !1266, !DIExpression(), !1307)
    #dbg_value(i32 4, !1262, !DIExpression(), !1307)
    #dbg_value(float 0x400921FB40000000, !1267, !DIExpression(), !1307)
  %112 = load i32, ptr addrspace(271) %5, align 4, !dbg !1451
  %113 = icmp sgt i32 %112, 5, !dbg !1452
  br i1 %113, label %114, label %118, !dbg !1453

114:                                              ; preds = %111
    #dbg_value(float 0.000000e+00, !1277, !DIExpression(), !1454)
  %115 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !1455
  %116 = add nsw i32 %115, 1, !dbg !1456
    #dbg_value(i32 %116, !1285, !DIExpression(), !1454)
    #dbg_value(ptr %0, !1286, !DIExpression(), !1454)
  tail call void @BtlAnim_Request(ptr noundef %0, i32 noundef %116, float noundef 0.000000e+00) #5, !dbg !1457
  %117 = load i32, ptr addrspace(271) %5, align 4, !dbg !1458
  br label %118, !dbg !1459

118:                                              ; preds = %108, %114, %111
  %119 = phi i32 [ 2, %114 ], [ 2, %111 ], [ %23, %108 ]
  %120 = phi i32 [ 4, %114 ], [ 4, %111 ], [ 5, %108 ]
  %121 = phi float [ 0x40403425C0000000, %114 ], [ 0x40403425C0000000, %111 ], [ %22, %108 ]
  %122 = phi float [ 1.000000e+04, %114 ], [ 1.000000e+04, %111 ], [ 0x3FEDA12F20000000, %108 ]
  %123 = phi float [ 0x400921FB40000000, %114 ], [ 0x400921FB40000000, %111 ], [ %21, %108 ]
  %124 = phi i32 [ %117, %114 ], [ %112, %111 ], [ %109, %108 ], !dbg !1458
  %125 = add nsw i32 %124, 1, !dbg !1460
  store i32 %125, ptr addrspace(271) %5, align 4, !dbg !1461
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 66) #5, !dbg !1462
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 67) #5, !dbg !1463
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 68) #5, !dbg !1464
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 69) #5, !dbg !1465
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 70) #5, !dbg !1466
  br label %126

126:                                              ; preds = %18, %84, %87, %78, %118, %100, %91
  %127 = phi float [ %123, %118 ], [ %21, %100 ], [ %21, %91 ], [ %21, %18 ], [ 0.000000e+00, %78 ], [ 0.000000e+00, %84 ], [ 0x400921FB40000000, %87 ], !dbg !1467
  %128 = phi float [ %122, %118 ], [ 0x3FEDA12F20000000, %100 ], [ 0x3FEDA12F20000000, %91 ], [ 0x3FEDA12F20000000, %18 ], [ 0x3FEDA12F20000000, %78 ], [ 0x3FEDA12F20000000, %84 ], [ 0x3FEDA12F20000000, %87 ], !dbg !1467
  %129 = phi float [ %121, %118 ], [ %22, %100 ], [ %22, %91 ], [ %22, %18 ], [ 0.000000e+00, %78 ], [ 0.000000e+00, %84 ], [ 0.000000e+00, %87 ], !dbg !1467
  %130 = phi i32 [ %120, %118 ], [ 5, %100 ], [ 5, %91 ], [ 5, %18 ], [ 5, %78 ], [ 5, %84 ], [ 5, %87 ], !dbg !1467
  %131 = phi i32 [ %119, %118 ], [ %23, %100 ], [ %23, %91 ], [ %23, %18 ], [ 6, %78 ], [ 6, %84 ], [ 2, %87 ], !dbg !1467
    #dbg_value(i32 %131, !1261, !DIExpression(), !1307)
    #dbg_value(i32 %130, !1262, !DIExpression(), !1307)
    #dbg_value(float %129, !1265, !DIExpression(), !1307)
    #dbg_value(float %128, !1266, !DIExpression(), !1307)
    #dbg_value(float %127, !1267, !DIExpression(), !1307)
  tail call void @BtlMove_TurnYaw(ptr noundef %0, i32 noundef %131, float noundef %127) #5, !dbg !1468
  tail call void @BtlMove_TurnPitch(ptr noundef %0, i32 noundef %130, float noundef 0x400921FB40000000) #5, !dbg !1469
  tail call void @BtlMove_TurnModelYaw(ptr noundef %0, float noundef 0x3FE41B2F40000000, float noundef 0x3FD3333320000000) #5, !dbg !1470
  tail call void @BtlMove_SetDirection(ptr noundef %0, i32 noundef 3) #5, !dbg !1471
  tail call void @BtlMove_Advance(ptr noundef %0, float noundef %129, float noundef %128) #5, !dbg !1472
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #5, !dbg !1473
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 213) #5, !dbg !1474
  %132 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #5, !dbg !1475
  %133 = icmp eq i32 %132, 0, !dbg !1477
  br i1 %133, label %210, label %134, !dbg !1478

134:                                              ; preds = %126
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !1479
  br label %210, !dbg !1481

135:                                              ; preds = %2
  %136 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !1482
  switch i32 %136, label %210 [
    i32 74, label %137
    i32 75, label %137
    i32 77, label %137
    i32 78, label %137
    i32 80, label %137
    i32 81, label %137
    i32 83, label %137
    i32 84, label %137
    i32 86, label %137
    i32 87, label %137
    i32 89, label %137
    i32 90, label %137
    i32 76, label %179
    i32 79, label %179
    i32 82, label %179
    i32 85, label %179
    i32 88, label %179
    i32 91, label %179
  ], !dbg !1483

137:                                              ; preds = %135, %135, %135, %135, %135, %135, %135, %135, %135, %135, %135, %135
  %138 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 132) #5, !dbg !1484
  %139 = icmp eq i32 %138, 0, !dbg !1485
  br i1 %139, label %140, label %210, !dbg !1486

140:                                              ; preds = %137
  %141 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 63, i32 noundef 1) #5, !dbg !1487
  %142 = icmp eq i32 %141, 0, !dbg !1489
  %143 = load i32, ptr %3, align 4, !dbg !1490
  br i1 %142, label %146, label %144, !dbg !1492

144:                                              ; preds = %140
  %145 = or i32 %143, 1, !dbg !1493
  store i32 %145, ptr %3, align 4, !dbg !1495
  br label %146, !dbg !1496

146:                                              ; preds = %144, %140
  %147 = phi i32 [ %145, %144 ], [ %143, %140 ], !dbg !1490
  %148 = and i32 %147, 1, !dbg !1497
  %149 = icmp eq i32 %148, 0, !dbg !1498
  br i1 %149, label %172, label %150, !dbg !1499

150:                                              ; preds = %146
  %151 = getelementptr inbounds nuw i8, ptr %0, i64 3460, !dbg !1500
  %152 = load i32, ptr %151, align 4, !dbg !1500
  %153 = icmp eq i32 %152, 1, !dbg !1503
  br i1 %153, label %154, label %155, !dbg !1504

154:                                              ; preds = %150
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 132) #5, !dbg !1505
  br label %172, !dbg !1507

155:                                              ; preds = %150
  %156 = icmp sgt i32 %152, 0, !dbg !1508
  br i1 %156, label %157, label %169, !dbg !1510

157:                                              ; preds = %155
  %158 = tail call i32 @BtlAct_TestPoweredSkill(ptr noundef nonnull %0, i32 noundef 512) #5, !dbg !1511
  %159 = icmp eq i32 %158, 0, !dbg !1512
  br i1 %159, label %169, label %160, !dbg !1513

160:                                              ; preds = %157
  %161 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 19) #5, !dbg !1514
  %162 = icmp eq i32 %161, 0, !dbg !1515
  br i1 %162, label %169, label %163, !dbg !1516

163:                                              ; preds = %160
    #dbg_value(i32 81, !1264, !DIExpression(), !1307)
  %164 = tail call i32 @BtlAct_GetCurrent(ptr noundef nonnull %0) #5, !dbg !1517
  %165 = add i32 %164, -71, !dbg !1519
  %166 = icmp ult i32 %165, 6, !dbg !1519
  %167 = add i32 %164, 6
  %168 = select i1 %166, i32 %167, i32 81, !dbg !1519
    #dbg_value(i32 %168, !1264, !DIExpression(), !1307)
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef %168) #5, !dbg !1520
  br label %172, !dbg !1521

169:                                              ; preds = %160, %157, %155
  %170 = load i32, ptr %3, align 4, !dbg !1522
  %171 = or i32 %170, 2, !dbg !1524
  store i32 %171, ptr %3, align 4, !dbg !1525
  br label %172

172:                                              ; preds = %154, %169, %163, %146
  %173 = load i32, ptr %3, align 4, !dbg !1526
  %174 = and i32 %173, 2, !dbg !1527
  %175 = icmp eq i32 %174, 0, !dbg !1528
  br i1 %175, label %210, label %176, !dbg !1529

176:                                              ; preds = %172
    #dbg_value(float 0.000000e+00, !1287, !DIExpression(), !1530)
  %177 = tail call i32 @BtlAnim_GetId(ptr noundef nonnull %0) #5, !dbg !1531
  %178 = add nsw i32 %177, 1, !dbg !1532
    #dbg_value(i32 %178, !1296, !DIExpression(), !1530)
    #dbg_value(ptr %0, !1297, !DIExpression(), !1530)
  tail call void @BtlAnim_Request(ptr noundef nonnull %0, i32 noundef %178, float noundef 0.000000e+00) #5, !dbg !1533
  br label %210, !dbg !1534

179:                                              ; preds = %135, %135, %135, %135, %135, %135
  %180 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 91) #5, !dbg !1535
  %181 = icmp eq i32 %180, 0, !dbg !1536
  br i1 %181, label %209, label %182, !dbg !1537

182:                                              ; preds = %179
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 61) #5, !dbg !1538
  %183 = tail call i32 @BtlOpp_GetSeenAction(ptr noundef %0) #5, !dbg !1539
  %184 = tail call i32 @BtlAct_HasQueued(ptr noundef %0) #5, !dbg !1540
  %185 = icmp eq i32 %184, 0, !dbg !1540
  switch i32 %183, label %194 [
    i32 213, label %186
    i32 212, label %190
  ], !dbg !1542

186:                                              ; preds = %182
  br i1 %185, label %187, label %200, !dbg !1543

187:                                              ; preds = %186
  %188 = tail call i32 @BtlDecide_Attack(ptr noundef %0, i32 noundef 1572864) #5, !dbg !1545
  %189 = icmp eq i32 %188, 0, !dbg !1548
  br i1 %189, label %200, label %198, !dbg !1549

190:                                              ; preds = %182
  br i1 %185, label %191, label %200, !dbg !1550

191:                                              ; preds = %190
  %192 = tail call i32 @BtlDecide_Main(ptr noundef %0, i32 noundef 8) #5, !dbg !1552
  %193 = icmp eq i32 %192, 0, !dbg !1555
  br i1 %193, label %200, label %198, !dbg !1556

194:                                              ; preds = %182
  br i1 %185, label %195, label %200, !dbg !1557

195:                                              ; preds = %194
  %196 = tail call i32 @BtlDecide_Attack(ptr noundef %0, i32 noundef 1) #5, !dbg !1559
  %197 = icmp eq i32 %196, 0, !dbg !1562
  br i1 %197, label %200, label %198, !dbg !1563

198:                                              ; preds = %195, %191, %187
  %199 = phi float [ 0x3FE6666660000000, %191 ], [ 0x3FE6666660000000, %187 ], [ 0x3FE3333320000000, %195 ]
  store float %199, ptr addrspace(271) %7, align 4, !dbg !1540
  br label %200, !dbg !1564

200:                                              ; preds = %198, %194, %195, %190, %191, %186, %187
  %201 = tail call i32 @BtlAct_HasQueued(ptr noundef %0) #5, !dbg !1564
  %202 = icmp eq i32 %201, 0, !dbg !1565
  br i1 %202, label %209, label %203, !dbg !1566

203:                                              ; preds = %200
  %204 = load float, ptr addrspace(271) %7, align 4, !dbg !1567
  %205 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #5, !dbg !1568
  %206 = fcmp olt float %204, %205, !dbg !1569
  br i1 %206, label %207, label %209, !dbg !1570

207:                                              ; preds = %203
  %208 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #5, !dbg !1571
    #dbg_value(i32 %208, !1298, !DIExpression(), !1572)
    #dbg_value(ptr %0, !1306, !DIExpression(), !1572)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %208) #5, !dbg !1573
  br label %209, !dbg !1574

209:                                              ; preds = %200, %207, %203, %179
  tail call void @BtlAct_CancelOnOppC9(ptr noundef %0, float noundef 0x3FE3333320000000) #6, !dbg !1575
  br label %210, !dbg !1576

210:                                              ; preds = %134, %126, %16, %2, %209, %135, %172, %176, %137
  ret i32 undef, !dbg !1577
}

; Function Attrs: noimplicitfloat
declare !dbg !1578 dso_local void @BtlChar_SetVibration(ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1579 dso_local i32 @BtlMove_IsBlockedByOpponent(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1580 dso_local void @BtlAnim_Request(ptr noundef, i32 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1581 dso_local void @BtlMove_SetDirection(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1582 dso_local void @BtlMove_Advance(ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_SmashFullHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1583 {
    #dbg_value(ptr %0, !1585, !DIExpression(), !1615)
    #dbg_value(i32 %1, !1586, !DIExpression(), !1615)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 1000, !dbg !1616
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !1617
    #dbg_value(ptr addrspace(271) %4, !1587, !DIExpression(), !1615)
  switch i32 %1, label %76 [
    i32 0, label %5
    i32 1, label %19
    i32 2, label %52
  ], !dbg !1618

5:                                                ; preds = %2
    #dbg_value(i32 0, !1589, !DIExpression(), !1615)
    #dbg_value(i32 0, !1590, !DIExpression(), !1615)
  %6 = tail call i32 @BtlAct_GetCurrent(ptr noundef %0) #5, !dbg !1620
  %7 = add i32 %6, -77, !dbg !1622
  %8 = icmp ult i32 %7, 6, !dbg !1622
  br i1 %8, label %9, label %16, !dbg !1622

9:                                                ; preds = %5
  %10 = zext nneg i32 %7 to i64, !dbg !1622
  %11 = getelementptr inbounds nuw i32, ptr @switch.table.BtlAct_SmashFullHandler, i64 %10, !dbg !1622
  %12 = load i32, ptr %11, align 4, !dbg !1622
  %13 = zext nneg i32 %7 to i64, !dbg !1622
  %14 = getelementptr inbounds nuw i32, ptr @switch.table.BtlAct_SmashFullHandler.2, i64 %13, !dbg !1622
  %15 = load i32, ptr %14, align 4, !dbg !1622
  br label %16, !dbg !1622

16:                                               ; preds = %9, %5
  %17 = phi i32 [ 0, %5 ], [ %12, %9 ], !dbg !1623
  %18 = phi i32 [ 0, %5 ], [ %15, %9 ], !dbg !1623
    #dbg_value(i32 %18, !1589, !DIExpression(), !1615)
    #dbg_value(i32 %17, !1590, !DIExpression(), !1615)
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %17, float noundef 0.000000e+00) #5, !dbg !1624
  tail call void @BtlMove_BeginRiseToOpponent(ptr noundef %0) #5, !dbg !1625
  tail call void @BtlChar_PlayVoice(ptr noundef %0, i32 noundef 7) #5, !dbg !1626
  tail call void @ChrCam_RequestCut(ptr noundef %0, i32 noundef 1, i32 noundef %18) #5, !dbg !1627
  br label %76, !dbg !1628

19:                                               ; preds = %2
    #dbg_value(i32 2, !1591, !DIExpression(), !1615)
  %20 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !1629
  switch i32 %20, label %47 [
    i32 75, label %21
    i32 78, label %21
    i32 81, label %21
    i32 84, label %21
    i32 87, label %21
    i32 90, label %21
    i32 74, label %26
    i32 77, label %26
    i32 80, label %26
    i32 83, label %26
    i32 86, label %26
    i32 89, label %26
    i32 76, label %31
    i32 79, label %31
    i32 82, label %31
    i32 85, label %31
    i32 88, label %31
    i32 91, label %31
  ], !dbg !1630

21:                                               ; preds = %19, %19, %19, %19, %19, %19
  tail call void @BtlAnim_SetDuration(ptr noundef %0, float noundef 0x3FC9999980000000) #5, !dbg !1631
    #dbg_value(float 0.000000e+00, !1592, !DIExpression(), !1632)
  %22 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !1633
  %23 = add nsw i32 %22, 1, !dbg !1634
    #dbg_value(i32 %23, !1597, !DIExpression(), !1632)
    #dbg_value(ptr %0, !1598, !DIExpression(), !1632)
  %24 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef %23, float noundef 0.000000e+00, i32 noundef 0) #5, !dbg !1635
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 293) #5, !dbg !1636
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 298) #5, !dbg !1637
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 3448, !dbg !1638
  store float 1.000000e+00, ptr %25, align 4, !dbg !1639
  br label %47, !dbg !1640

26:                                               ; preds = %19, %19, %19, %19, %19, %19
    #dbg_value(float 0.000000e+00, !1599, !DIExpression(), !1641)
  %27 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !1642
  %28 = add nsw i32 %27, 1, !dbg !1643
    #dbg_value(i32 %28, !1601, !DIExpression(), !1641)
    #dbg_value(ptr %0, !1602, !DIExpression(), !1641)
  %29 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef %28, float noundef 0.000000e+00, i32 noundef 0) #5, !dbg !1644
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 293) #5, !dbg !1645
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 298) #5, !dbg !1646
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 3448, !dbg !1647
  store float 1.000000e+00, ptr %30, align 4, !dbg !1648
  br label %47, !dbg !1649

31:                                               ; preds = %19, %19, %19, %19, %19, %19
  %32 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #5, !dbg !1650
  %33 = icmp eq i32 %32, 0, !dbg !1652
  br i1 %33, label %35, label %34, !dbg !1653

34:                                               ; preds = %31
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #5, !dbg !1654
  br label %35, !dbg !1656

35:                                               ; preds = %34, %31
  %36 = tail call i32 @BtlAnim_IsNew(ptr noundef %0) #5, !dbg !1657
  %37 = icmp eq i32 %36, 0, !dbg !1659
  br i1 %37, label %43, label %38, !dbg !1660

38:                                               ; preds = %35
  tail call void @ChrCam_EndCut(ptr noundef %0) #5, !dbg !1661
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 47) #5, !dbg !1663
  %39 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #5, !dbg !1664
  %40 = addrspacecast ptr %39 to ptr addrspace(271), !dbg !1665
    #dbg_value(ptr addrspace(271) %40, !1588, !DIExpression(), !1615)
  %41 = tail call float @BtlAtk_GetLaunchSpeed(ptr noundef %0) #5, !dbg !1666
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 152, !dbg !1667
  store float %41, ptr addrspace(271) %42, align 4, !dbg !1668
  tail call void @BtlChar_SetVibration(ptr noundef %0, float noundef 1.000000e+00, float noundef 0x3FD3333320000000) #5, !dbg !1669
  br label %43, !dbg !1670

43:                                               ; preds = %38, %35
  %44 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 92) #5, !dbg !1671
  %45 = icmp eq i32 %44, 0, !dbg !1673
  %46 = select i1 %45, i32 2, i32 6, !dbg !1674
  br label %47, !dbg !1674

47:                                               ; preds = %43, %19, %26, %21
  %48 = phi i32 [ 2, %19 ], [ 2, %21 ], [ 2, %26 ], [ %46, %43 ], !dbg !1675
    #dbg_value(i32 %48, !1591, !DIExpression(), !1615)
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef %48, i32 noundef 5, i32 noundef 2, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #5, !dbg !1676
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #5, !dbg !1677
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 213) #5, !dbg !1678
  %49 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #5, !dbg !1679
  %50 = icmp eq i32 %49, 0, !dbg !1681
  br i1 %50, label %76, label %51, !dbg !1682

51:                                               ; preds = %47
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !1683
  br label %76, !dbg !1685

52:                                               ; preds = %2
  %53 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !1686
  switch i32 %53, label %76 [
    i32 91, label %54
    i32 88, label %54
    i32 85, label %54
    i32 82, label %54
    i32 79, label %54
    i32 76, label %54
  ], !dbg !1687

54:                                               ; preds = %52, %52, %52, %52, %52, %52
  %55 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 91) #5, !dbg !1688
  %56 = icmp eq i32 %55, 0, !dbg !1689
  br i1 %56, label %76, label %57, !dbg !1690

57:                                               ; preds = %54
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 61) #5, !dbg !1691
  %58 = tail call i32 @BtlOpp_GetSeenAction(ptr noundef %0) #5, !dbg !1692
  %59 = icmp eq i32 %58, 213, !dbg !1694
  br i1 %59, label %60, label %67, !dbg !1695

60:                                               ; preds = %57
  %61 = tail call i32 @BtlAct_HasQueued(ptr noundef %0) #5, !dbg !1696
  %62 = icmp eq i32 %61, 0, !dbg !1699
  br i1 %62, label %63, label %67, !dbg !1700

63:                                               ; preds = %60
  %64 = tail call i32 @BtlDecide_Attack(ptr noundef %0, i32 noundef 1572864) #5, !dbg !1701
  %65 = icmp eq i32 %64, 0, !dbg !1704
  br i1 %65, label %67, label %66, !dbg !1705

66:                                               ; preds = %63
  store float 0x3FE6666660000000, ptr addrspace(271) %4, align 4, !dbg !1706
  br label %67, !dbg !1708

67:                                               ; preds = %60, %66, %63, %57
  %68 = tail call i32 @BtlAct_HasQueued(ptr noundef %0) #5, !dbg !1709
  %69 = icmp eq i32 %68, 0, !dbg !1710
  br i1 %69, label %76, label %70, !dbg !1711

70:                                               ; preds = %67
  %71 = load float, ptr addrspace(271) %4, align 4, !dbg !1712
  %72 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #5, !dbg !1713
  %73 = fcmp olt float %71, %72, !dbg !1714
  br i1 %73, label %74, label %76, !dbg !1715

74:                                               ; preds = %70
  %75 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #5, !dbg !1716
    #dbg_value(i32 %75, !1603, !DIExpression(), !1717)
    #dbg_value(ptr %0, !1614, !DIExpression(), !1717)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %75) #5, !dbg !1718
  br label %76, !dbg !1719

76:                                               ; preds = %51, %47, %16, %2, %52, %67, %74, %70, %54
  ret i32 undef, !dbg !1720
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_DashSmashHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1721 {
    #dbg_value(ptr %0, !1723, !DIExpression(), !1774)
    #dbg_value(i32 %1, !1724, !DIExpression(), !1774)
  switch i32 %1, label %163 [
    i32 0, label %3
    i32 1, label %13
    i32 2, label %108
  ], !dbg !1775

3:                                                ; preds = %2
    #dbg_value(i32 0, !1725, !DIExpression(), !1774)
  %4 = tail call i32 @BtlAct_GetCurrent(ptr noundef %0) #5, !dbg !1777
  %5 = add i32 %4, -83, !dbg !1779
  %6 = icmp ult i32 %5, 5, !dbg !1779
  br i1 %6, label %7, label %11, !dbg !1779

7:                                                ; preds = %3
  %8 = zext nneg i32 %5 to i64, !dbg !1779
  %9 = getelementptr inbounds nuw i32, ptr @switch.table.BtlAct_DashSmashHandler, i64 %8, !dbg !1779
  %10 = load i32, ptr %9, align 4, !dbg !1779
  br label %11, !dbg !1779

11:                                               ; preds = %7, %3
  %12 = phi i32 [ 0, %3 ], [ %10, %7 ], !dbg !1780
    #dbg_value(i32 %12, !1725, !DIExpression(), !1774)
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %12, float noundef 0x3FC3333320000000) #5, !dbg !1781
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !1782
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 46) #5, !dbg !1783
  br label %163, !dbg !1784

13:                                               ; preds = %2
  %14 = tail call float @BtlMoveParam_GetSpeed(ptr noundef %0, i32 noundef 6) #5, !dbg !1785
    #dbg_value(float %14, !1728, !DIExpression(), !1774)
    #dbg_value(float %14, !1730, !DIExpression(), !1774)
  %15 = tail call i32 @BtlMoveParam_GetKiCost(ptr noundef %0, i32 noundef 0) #5, !dbg !1786
    #dbg_value(i32 %15, !1726, !DIExpression(), !1774)
    #dbg_value(float 1.000000e+04, !1729, !DIExpression(), !1774)
    #dbg_value(i32 1, !1727, !DIExpression(), !1774)
  %16 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !1787
  switch i32 %16, label %90 [
    i32 92, label %17
    i32 95, label %17
    i32 98, label %17
    i32 101, label %17
    i32 104, label %17
    i32 93, label %21
    i32 96, label %21
    i32 99, label %21
    i32 102, label %21
    i32 105, label %21
    i32 94, label %41
    i32 97, label %41
    i32 100, label %41
    i32 103, label %41
    i32 106, label %41
  ], !dbg !1788

17:                                               ; preds = %13, %13, %13, %13, %13
    #dbg_value(float 0.000000e+00, !1736, !DIExpression(), !1789)
  %18 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !1790
  %19 = add nsw i32 %18, 1, !dbg !1791
    #dbg_value(i32 %19, !1741, !DIExpression(), !1789)
    #dbg_value(ptr %0, !1742, !DIExpression(), !1789)
  %20 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef %19, float noundef 0.000000e+00, i32 noundef 0) #5, !dbg !1792
  br label %88, !dbg !1793

21:                                               ; preds = %13, %13, %13, %13, %13
  tail call void @BtlAct_SetChargeAnimDuration(ptr noundef %0) #6, !dbg !1794
    #dbg_value(float 0.000000e+00, !1743, !DIExpression(), !1795)
  %22 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !1796
  %23 = add nsw i32 %22, 1, !dbg !1797
    #dbg_value(i32 %23, !1745, !DIExpression(), !1795)
    #dbg_value(ptr %0, !1746, !DIExpression(), !1795)
  %24 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef %23, float noundef 0.000000e+00, i32 noundef 0) #5, !dbg !1798
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 3432, !dbg !1799
  %26 = load i32, ptr %25, align 4, !dbg !1799
  %27 = icmp sgt i32 %26, 0, !dbg !1801
  %28 = tail call i32 @BtlAct_StepCharge(ptr noundef nonnull %0) #6, !dbg !1802
  br i1 %27, label %29, label %30, !dbg !1803

29:                                               ; preds = %21
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 30) #5, !dbg !1804
  br label %88, !dbg !1806

30:                                               ; preds = %21
  %31 = icmp eq i32 %28, 0, !dbg !1807
  br i1 %31, label %88, label %32, !dbg !1809

32:                                               ; preds = %30
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 3460, !dbg !1810
  %34 = load i32, ptr %33, align 4, !dbg !1810
  %35 = icmp eq i32 %34, 0, !dbg !1813
  br i1 %35, label %36, label %38, !dbg !1814

36:                                               ; preds = %32
  tail call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef 19) #5, !dbg !1815
  tail call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef 15) #5, !dbg !1817
  %37 = load i32, ptr %33, align 4, !dbg !1818
  br label %38, !dbg !1819

38:                                               ; preds = %36, %32
  %39 = phi i32 [ %37, %36 ], [ %34, %32 ], !dbg !1818
  %40 = add nsw i32 %39, 1, !dbg !1820
  store i32 %40, ptr %33, align 4, !dbg !1821
  br label %88, !dbg !1822

41:                                               ; preds = %13, %13, %13, %13, %13
  %42 = tail call i32 @BtlAnim_IsNew(ptr noundef %0) #5, !dbg !1823
  %43 = icmp eq i32 %42, 0, !dbg !1825
  br i1 %43, label %49, label %44, !dbg !1826

44:                                               ; preds = %41
    #dbg_value(ptr %0, !562, !DIExpression(), !1827)
  %45 = tail call i32 @BtlAtk_GetVoiceKind(ptr noundef %0) #5, !dbg !1830
    #dbg_value(i32 %45, !563, !DIExpression(), !1827)
  %46 = icmp sgt i32 %45, -1, !dbg !1831
  br i1 %46, label %47, label %48, !dbg !1832

47:                                               ; preds = %44
  tail call void @BtlChar_PlayVoice(ptr noundef %0, i32 noundef %45) #5, !dbg !1833
  br label %48, !dbg !1834

48:                                               ; preds = %44, %47
  tail call void @BtlChar_SetVibration(ptr noundef %0, float noundef 1.000000e+00, float noundef 0x3FD3333320000000) #5, !dbg !1835
  br label %49, !dbg !1836

49:                                               ; preds = %48, %41
  %50 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #5, !dbg !1837
  %51 = icmp eq i32 %50, 0, !dbg !1839
  br i1 %51, label %53, label %52, !dbg !1840

52:                                               ; preds = %49
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #5, !dbg !1841
  br label %53, !dbg !1843

53:                                               ; preds = %52, %49
  tail call void @BtlAnim_SetObjRate(ptr noundef %0, float noundef 2.000000e+00) #5, !dbg !1844
  %54 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 91) #5, !dbg !1845
  %55 = icmp eq i32 %54, 0, !dbg !1847
  br i1 %55, label %59, label %56, !dbg !1848

56:                                               ; preds = %53
    #dbg_value(float 0.000000e+00, !1728, !DIExpression(), !1774)
  %57 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #5, !dbg !1849
  %58 = getelementptr inbounds nuw i8, ptr %57, i64 152, !dbg !1851
  store float 0.000000e+00, ptr %58, align 4, !dbg !1852
  br label %59, !dbg !1853

59:                                               ; preds = %56, %53
  %60 = phi float [ 0.000000e+00, %56 ], [ %14, %53 ], !dbg !1854
    #dbg_value(float %60, !1728, !DIExpression(), !1774)
  %61 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 108) #5, !dbg !1855
  %62 = icmp eq i32 %61, 0, !dbg !1857
  %63 = getelementptr inbounds nuw i8, ptr %0, i64 976
  %64 = load i32, ptr %63, align 4, !dbg !1858
  br i1 %62, label %67, label %65, !dbg !1859

65:                                               ; preds = %59
  %66 = or i32 %64, 1, !dbg !1860
  store i32 %66, ptr %63, align 4, !dbg !1862
  br label %70, !dbg !1863

67:                                               ; preds = %59
  %68 = and i32 %64, 1, !dbg !1865
  %69 = icmp eq i32 %68, 0, !dbg !1866
  br i1 %69, label %73, label %70, !dbg !1863

70:                                               ; preds = %65, %67
    #dbg_value(float 0.000000e+00, !1728, !DIExpression(), !1774)
  %71 = tail call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #5, !dbg !1867
  %72 = getelementptr inbounds nuw i8, ptr %71, i64 152, !dbg !1869
  store float 0.000000e+00, ptr %72, align 4, !dbg !1870
  br label %73, !dbg !1871

73:                                               ; preds = %70, %67
  %74 = phi float [ 0.000000e+00, %70 ], [ %60, %67 ], !dbg !1858
    #dbg_value(float %74, !1728, !DIExpression(), !1774)
  %75 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 92) #5, !dbg !1872
  %76 = icmp eq i32 %75, 0, !dbg !1874
  br i1 %76, label %77, label %80, !dbg !1875

77:                                               ; preds = %73
  %78 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 93) #5, !dbg !1876
  %79 = icmp eq i32 %78, 0, !dbg !1877
  br i1 %79, label %90, label %80, !dbg !1878

80:                                               ; preds = %77, %73
    #dbg_value(float 0.000000e+00, !1728, !DIExpression(), !1774)
    #dbg_value(float 0x3FEDA12F20000000, !1729, !DIExpression(), !1774)
    #dbg_value(i32 0, !1727, !DIExpression(), !1774)
  %81 = tail call i32 @BtlMove_IsBlockedByOpponent(ptr noundef nonnull %0) #5, !dbg !1879
  %82 = icmp eq i32 %81, 0, !dbg !1882
  br i1 %82, label %86, label %83, !dbg !1883

83:                                               ; preds = %80
  %84 = tail call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #5, !dbg !1884
  %85 = getelementptr inbounds nuw i8, ptr %84, i64 152, !dbg !1886
  store float 0.000000e+00, ptr %85, align 4, !dbg !1887
  br label %86, !dbg !1888

86:                                               ; preds = %83, %80
    #dbg_value(i32 poison, !1727, !DIExpression(), !1774)
    #dbg_value(float 0.000000e+00, !1728, !DIExpression(), !1774)
    #dbg_value(float 0x3FEDA12F20000000, !1729, !DIExpression(), !1774)
  %87 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 5) #5, !dbg !1889
  br label %104, !dbg !1890

88:                                               ; preds = %29, %38, %30, %17
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 4) #5, !dbg !1858
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 9) #5, !dbg !1858
  tail call void @BtlChar_SetVibration(ptr noundef %0, float noundef 0x3FE6666660000000, float noundef 0x3FB9999980000000) #5, !dbg !1858
  %89 = tail call i32 @BtlMember_SpendKi(ptr noundef %0, i32 noundef %15, i32 noundef 0) #5, !dbg !1858
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 71) #5, !dbg !1858
  br label %90, !dbg !1889

90:                                               ; preds = %88, %77, %13
  %91 = phi float [ %14, %13 ], [ %74, %77 ], [ %14, %88 ], !dbg !1854
    #dbg_value(i32 poison, !1727, !DIExpression(), !1774)
    #dbg_value(float %91, !1728, !DIExpression(), !1774)
    #dbg_value(float 1.000000e+04, !1729, !DIExpression(), !1774)
  %92 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 5) #5, !dbg !1889
  %93 = icmp eq i32 %92, 0, !dbg !1891
  br i1 %93, label %104, label %94, !dbg !1892

94:                                               ; preds = %90
  %95 = tail call float @BtlMoveParam_GetTurnAccel(ptr noundef %0, i32 noundef 0) #5, !dbg !1893
    #dbg_value(float %95, !1731, !DIExpression(), !1774)
  %96 = tail call float @BtlMoveParam_GetTurnAccel(ptr noundef %0, i32 noundef 1) #5, !dbg !1894
    #dbg_value(float %96, !1732, !DIExpression(), !1774)
  %97 = tail call float @BtlMoveParam_GetTurnMax(ptr noundef %0, i32 noundef 0) #5, !dbg !1895
    #dbg_value(float %97, !1733, !DIExpression(), !1774)
  %98 = tail call float @BtlMoveParam_GetTurnMax(ptr noundef %0, i32 noundef 1) #5, !dbg !1896
    #dbg_value(float %98, !1734, !DIExpression(), !1774)
    #dbg_value(float 1.000000e+00, !1747, !DIExpression(), !1897)
  %99 = tail call float @BtlOpp_GetGapXZ(ptr noundef %0) #5, !dbg !1898
  %100 = fmul float %99, 0x3F847AE140000000, !dbg !1899
    #dbg_value(float %100, !1751, !DIExpression(), !1897)
  %101 = tail call float @BtlUtil_MinF(float noundef %100, float noundef 1.000000e+00) #5, !dbg !1900
    #dbg_value(float %101, !1735, !DIExpression(), !1774)
  %102 = fmul float %97, %101, !dbg !1901
  %103 = fmul float %98, %101, !dbg !1902
  tail call void @BtlMove_SteerAtOpponent(ptr noundef %0, float noundef %14, float noundef %95, float noundef %96, float noundef %102, float noundef %103, float noundef 0x400921FB40000000) #5, !dbg !1903
  tail call void @BtlMove_TurnModelYaw(ptr noundef %0, float noundef 0x3FE41B2F40000000, float noundef 1.000000e+00) #5, !dbg !1904
  tail call void @BtlMove_SetDirection(ptr noundef %0, i32 noundef 3) #5, !dbg !1905
  tail call void @BtlMove_Advance(ptr noundef %0, float noundef %91, float noundef 1.000000e+04) #5, !dbg !1906
  br label %107, !dbg !1907

104:                                              ; preds = %86, %90
  %105 = phi float [ 0.000000e+00, %86 ], [ %91, %90 ]
  %106 = phi float [ 0x3FEDA12F20000000, %86 ], [ 1.000000e+04, %90 ]
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 6, i32 noundef 3, float noundef %105, float noundef %106) #5, !dbg !1908
  br label %107

107:                                              ; preds = %104, %94
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #5, !dbg !1910
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 137) #5, !dbg !1911
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 9) #5, !dbg !1912
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 213) #5, !dbg !1913
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 58) #5, !dbg !1914
  br label %163, !dbg !1915

108:                                              ; preds = %2
  %109 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !1916
  switch i32 %109, label %163 [
    i32 92, label %110
    i32 95, label %110
    i32 98, label %110
    i32 101, label %110
    i32 104, label %110
    i32 93, label %117
    i32 96, label %117
    i32 99, label %117
    i32 102, label %117
    i32 105, label %117
    i32 94, label %137
    i32 97, label %137
    i32 100, label %137
    i32 103, label %137
    i32 106, label %137
  ], !dbg !1917

110:                                              ; preds = %108, %108, %108, %108, %108
  %111 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 63, i32 noundef 1) #5, !dbg !1918
  %112 = icmp eq i32 %111, 0, !dbg !1920
  br i1 %112, label %163, label %113, !dbg !1921

113:                                              ; preds = %110
  %114 = getelementptr inbounds nuw i8, ptr %0, i64 976, !dbg !1922
  %115 = load i32, ptr %114, align 4, !dbg !1924
  %116 = or i32 %115, 2, !dbg !1925
  store i32 %116, ptr %114, align 4, !dbg !1926
  br label %163, !dbg !1927

117:                                              ; preds = %108, %108, %108, %108, %108
  %118 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 63, i32 noundef 1) #5, !dbg !1928
  %119 = icmp eq i32 %118, 0, !dbg !1930
  br i1 %119, label %124, label %120, !dbg !1931

120:                                              ; preds = %117
  %121 = getelementptr inbounds nuw i8, ptr %0, i64 976, !dbg !1932
  %122 = load i32, ptr %121, align 4, !dbg !1934
  %123 = or i32 %122, 2, !dbg !1935
  store i32 %123, ptr %121, align 4, !dbg !1936
  br label %124, !dbg !1937

124:                                              ; preds = %120, %117
  %125 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 5) #5, !dbg !1938
  %126 = icmp eq i32 %125, 0, !dbg !1940
  %127 = getelementptr inbounds nuw i8, ptr %0, i64 976
  %128 = load i32, ptr %127, align 4, !dbg !1941
  br i1 %126, label %129, label %131, !dbg !1942

129:                                              ; preds = %124
  %130 = or i32 %128, 2, !dbg !1943
  store i32 %130, ptr %127, align 4, !dbg !1945
  br label %134, !dbg !1946

131:                                              ; preds = %124
  %132 = and i32 %128, 2, !dbg !1947
  %133 = icmp eq i32 %132, 0, !dbg !1948
  br i1 %133, label %163, label %134, !dbg !1946

134:                                              ; preds = %129, %131
    #dbg_value(float 0.000000e+00, !1752, !DIExpression(), !1949)
  %135 = tail call i32 @BtlAnim_GetId(ptr noundef nonnull %0) #5, !dbg !1950
  %136 = add nsw i32 %135, 1, !dbg !1951
    #dbg_value(i32 %136, !1759, !DIExpression(), !1949)
    #dbg_value(ptr %0, !1760, !DIExpression(), !1949)
  tail call void @BtlAnim_Request(ptr noundef nonnull %0, i32 noundef %136, float noundef 0.000000e+00) #5, !dbg !1952
  br label %163, !dbg !1953

137:                                              ; preds = %108, %108, %108, %108, %108
  %138 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 91) #5, !dbg !1954
  %139 = icmp eq i32 %138, 0, !dbg !1955
  br i1 %139, label %163, label %140, !dbg !1956

140:                                              ; preds = %137
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 61) #5, !dbg !1957
  %141 = tail call i32 @BtlOpp_GetSeenAction(ptr noundef %0) #5, !dbg !1958
  switch i32 %141, label %163 [
    i32 213, label %142
    i32 198, label %152
  ], !dbg !1959

142:                                              ; preds = %140
  %143 = tail call i32 @BtlAct_HasQueued(ptr noundef %0) #5, !dbg !1960
  %144 = icmp eq i32 %143, 0, !dbg !1962
  br i1 %144, label %145, label %147, !dbg !1963

145:                                              ; preds = %142
  %146 = tail call i32 @BtlDecide_Attack(ptr noundef %0, i32 noundef 1572864) #5, !dbg !1964
  br label %147, !dbg !1966

147:                                              ; preds = %145, %142
  %148 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #5, !dbg !1967
  %149 = fcmp ogt float %148, 0x3FE6666660000000, !dbg !1968
  br i1 %149, label %150, label %163, !dbg !1969

150:                                              ; preds = %147
  %151 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #5, !dbg !1970
    #dbg_value(i32 %151, !1761, !DIExpression(), !1971)
    #dbg_value(ptr %0, !1768, !DIExpression(), !1971)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %151) #5, !dbg !1972
  br label %163, !dbg !1973

152:                                              ; preds = %140
  %153 = tail call i32 @BtlAct_HasQueued(ptr noundef %0) #5, !dbg !1974
  %154 = icmp eq i32 %153, 0, !dbg !1976
  br i1 %154, label %155, label %158, !dbg !1977

155:                                              ; preds = %152
  %156 = tail call i32 @BtlDecide_Main(ptr noundef %0, i32 noundef 32768) #5, !dbg !1978
  %157 = tail call i32 @BtlDecide_Attack(ptr noundef %0, i32 noundef 1) #5, !dbg !1980
  br label %158, !dbg !1981

158:                                              ; preds = %155, %152
  %159 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #5, !dbg !1982
  %160 = fcmp ogt float %159, 0x3FE3333320000000, !dbg !1983
  br i1 %160, label %161, label %163, !dbg !1984

161:                                              ; preds = %158
  %162 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #5, !dbg !1985
    #dbg_value(i32 %162, !1769, !DIExpression(), !1986)
    #dbg_value(ptr %0, !1773, !DIExpression(), !1986)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %162) #5, !dbg !1987
  br label %163, !dbg !1988

163:                                              ; preds = %107, %11, %2, %108, %113, %110, %134, %131, %140, %150, %147, %161, %158, %137
  ret i32 undef, !dbg !1989
}

; Function Attrs: noimplicitfloat
declare !dbg !1990 dso_local float @BtlMoveParam_GetSpeed(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1993 dso_local i32 @BtlMoveParam_GetKiCost(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1994 dso_local i32 @BtlMember_SpendKi(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1995 dso_local float @BtlMoveParam_GetTurnAccel(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1996 dso_local float @BtlMoveParam_GetTurnMax(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1997 dso_local float @BtlOpp_GetGapXZ(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1998 dso_local void @BtlMove_SteerAtOpponent(ptr noundef, float noundef, float noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_FlyingKickHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2001 {
    #dbg_value(ptr %0, !2003, !DIExpression(), !2040)
    #dbg_value(i32 %1, !2004, !DIExpression(), !2040)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 1000, !dbg !2041
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !2042
    #dbg_value(ptr addrspace(271) %4, !2005, !DIExpression(), !2040)
  switch i32 %1, label %123 [
    i32 0, label %5
    i32 1, label %17
    i32 2, label %93
  ], !dbg !2043

5:                                                ; preds = %2
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 107, float noundef 0x3FC3333320000000) #5, !dbg !2045
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !2047
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 46) #5, !dbg !2048
  %6 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 5) #5, !dbg !2049
  %7 = icmp eq i32 %6, 0, !dbg !2051
  br i1 %7, label %123, label %8, !dbg !2052

8:                                                ; preds = %5
  %9 = tail call float @BtlOpp_GetYawFromFacing(ptr noundef %0) #5, !dbg !2053
  %10 = tail call float @llvm.fabs.f32(float %9), !dbg !2056
  %11 = tail call float @BtlMoveParam_GetAngle58(ptr noundef %0) #5, !dbg !2057
  %12 = fcmp olt float %10, %11, !dbg !2058
  br i1 %12, label %13, label %123, !dbg !2059

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 976, !dbg !2060
  %15 = load i32, ptr %14, align 4, !dbg !2062
  %16 = or i32 %15, 1, !dbg !2063
  store i32 %16, ptr %14, align 4, !dbg !2064
  br label %123, !dbg !2065

17:                                               ; preds = %2
    #dbg_value(float 0.000000e+00, !2008, !DIExpression(), !2040)
  %18 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #5, !dbg !2066
  %19 = icmp eq i32 %18, 0, !dbg !2066
  %20 = select i1 %19, i32 4, i32 5, !dbg !2067
    #dbg_value(i32 %20, !2013, !DIExpression(), !2068)
    #dbg_value(ptr %0, !2017, !DIExpression(), !2068)
  %21 = tail call float @BtlMoveParam_GetSpeed(ptr noundef %0, i32 noundef %20) #5, !dbg !2069
    #dbg_value(float %21, !2009, !DIExpression(), !2040)
    #dbg_value(float %21, !2010, !DIExpression(), !2040)
    #dbg_value(i32 0, !2006, !DIExpression(), !2040)
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 976, !dbg !2070
  %23 = load i32, ptr %22, align 4, !dbg !2072
  %24 = and i32 %23, 1, !dbg !2073
    #dbg_value(i32 %24, !2006, !DIExpression(), !2040)
  %25 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !2074
  switch i32 %25, label %70 [
    i32 107, label %26
    i32 108, label %28
    i32 109, label %35
  ], !dbg !2075

26:                                               ; preds = %17
  %27 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef nonnull %0, i32 noundef 108, float noundef 0.000000e+00, i32 noundef 0) #5, !dbg !2076
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 11) #5, !dbg !2078
    #dbg_value(float 1.000000e+00, !2008, !DIExpression(), !2040)
  br label %70, !dbg !2079

28:                                               ; preds = %17
  %29 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef nonnull %0, i32 noundef 109, float noundef 0.000000e+00, i32 noundef 0) #5, !dbg !2080
  %30 = icmp eq i32 %29, 0, !dbg !2082
  br i1 %30, label %32, label %31, !dbg !2083

31:                                               ; preds = %28
  tail call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef 47) #5, !dbg !2084
  tail call void @BtlChar_SetVibration(ptr noundef nonnull %0, float noundef 1.000000e+00, float noundef 0x3FD3333320000000) #5, !dbg !2086
  br label %32, !dbg !2087

32:                                               ; preds = %31, %28
    #dbg_value(ptr %0, !464, !DIExpression(), !2088)
  %33 = tail call float @BtlAnim_GetProgress(ptr noundef nonnull %0) #5, !dbg !2090
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 3448, !dbg !2091
  store float %33, ptr %34, align 4, !dbg !2092
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 11) #5, !dbg !2093
    #dbg_value(float 1.000000e+00, !2008, !DIExpression(), !2040)
  br label %70, !dbg !2094

35:                                               ; preds = %17
  %36 = tail call i32 @BtlAnim_Advance(ptr noundef nonnull %0, i32 noundef 0) #5, !dbg !2095
  %37 = icmp eq i32 %36, 0, !dbg !2097
  br i1 %37, label %39, label %38, !dbg !2098

38:                                               ; preds = %35
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef 11) #5, !dbg !2099
  br label %39, !dbg !2101

39:                                               ; preds = %38, %35
  %40 = tail call i32 @BtlAnim_IsNew(ptr noundef nonnull %0) #5, !dbg !2102
  %41 = icmp eq i32 %40, 0, !dbg !2104
  br i1 %41, label %46, label %42, !dbg !2105

42:                                               ; preds = %39
    #dbg_value(ptr %0, !562, !DIExpression(), !2106)
  %43 = tail call i32 @BtlAtk_GetVoiceKind(ptr noundef nonnull %0) #5, !dbg !2109
    #dbg_value(i32 %43, !563, !DIExpression(), !2106)
  %44 = icmp sgt i32 %43, -1, !dbg !2110
  br i1 %44, label %45, label %46, !dbg !2111

45:                                               ; preds = %42
  tail call void @BtlChar_PlayVoice(ptr noundef nonnull %0, i32 noundef %43) #5, !dbg !2112
  br label %46, !dbg !2113

46:                                               ; preds = %45, %42, %39
  %47 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 91) #5, !dbg !2114
  %48 = icmp eq i32 %47, 0, !dbg !2116
  br i1 %48, label %52, label %49, !dbg !2117

49:                                               ; preds = %46
    #dbg_value(float 0.000000e+00, !2009, !DIExpression(), !2040)
  %50 = tail call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #5, !dbg !2118
  %51 = getelementptr inbounds nuw i8, ptr %50, i64 152, !dbg !2120
  store float 0.000000e+00, ptr %51, align 4, !dbg !2121
  br label %65, !dbg !2122

52:                                               ; preds = %46
  %53 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 92) #5, !dbg !2123
  %54 = icmp eq i32 %53, 0, !dbg !2125
  br i1 %54, label %55, label %58, !dbg !2126

55:                                               ; preds = %52
  %56 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 93) #5, !dbg !2127
  %57 = icmp eq i32 %56, 0, !dbg !2128
  br i1 %57, label %64, label %58, !dbg !2129

58:                                               ; preds = %55, %52
    #dbg_value(float 0.000000e+00, !2009, !DIExpression(), !2040)
    #dbg_value(i32 0, !2006, !DIExpression(), !2040)
  %59 = tail call i32 @BtlMove_IsBlockedByOpponent(ptr noundef nonnull %0) #5, !dbg !2130
  %60 = icmp eq i32 %59, 0, !dbg !2133
  br i1 %60, label %65, label %61, !dbg !2134

61:                                               ; preds = %58
  %62 = tail call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #5, !dbg !2135
  %63 = getelementptr inbounds nuw i8, ptr %62, i64 152, !dbg !2137
  store float 0.000000e+00, ptr %63, align 4, !dbg !2138
  br label %65, !dbg !2139

64:                                               ; preds = %55
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 11) #5, !dbg !2140
  br label %65

65:                                               ; preds = %64, %61, %58, %49
  %66 = phi float [ 0.000000e+00, %49 ], [ 0.000000e+00, %61 ], [ 0.000000e+00, %58 ], [ %21, %64 ], !dbg !2142
  %67 = phi i32 [ %24, %49 ], [ 0, %61 ], [ 0, %58 ], [ %24, %64 ], !dbg !2142
    #dbg_value(i32 %67, !2006, !DIExpression(), !2040)
    #dbg_value(float %66, !2009, !DIExpression(), !2040)
  %68 = tail call float @BtlAnim_GetProgress(ptr noundef nonnull %0) #5, !dbg !2143
  %69 = fsub float 1.000000e+00, %68, !dbg !2144
    #dbg_value(float %69, !2008, !DIExpression(), !2040)
  br label %70, !dbg !2145

70:                                               ; preds = %17, %65, %32, %26
  %71 = phi float [ %21, %17 ], [ %21, %26 ], [ %21, %32 ], [ %66, %65 ], !dbg !2142
  %72 = phi float [ 0.000000e+00, %17 ], [ 1.000000e+00, %26 ], [ 1.000000e+00, %32 ], [ %69, %65 ], !dbg !2142
  %73 = phi i32 [ %24, %17 ], [ %24, %26 ], [ %24, %32 ], [ %67, %65 ], !dbg !2146
    #dbg_value(i32 %73, !2006, !DIExpression(), !2040)
    #dbg_value(float %72, !2008, !DIExpression(), !2040)
    #dbg_value(float %71, !2009, !DIExpression(), !2040)
  %74 = icmp eq i32 %73, 0, !dbg !2147
  br i1 %74, label %87, label %75, !dbg !2148

75:                                               ; preds = %70
  %76 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 5) #5, !dbg !2149
  %77 = icmp eq i32 %76, 0, !dbg !2150
  br i1 %77, label %87, label %78, !dbg !2151

78:                                               ; preds = %75
    #dbg_value(float 0x3FC41B2F40000000, !2011, !DIExpression(), !2040)
  %79 = getelementptr inbounds nuw i8, ptr %0, i64 2404, !dbg !2152
  %80 = load i32, ptr %79, align 4, !dbg !2152
  %81 = icmp eq i32 %80, 0, !dbg !2154
  %82 = select i1 %81, float 0x400921FB40000000, float 0x3FC41B2F40000000, !dbg !2155
    #dbg_value(float %82, !2011, !DIExpression(), !2040)
    #dbg_value(float 1.000000e+00, !2018, !DIExpression(), !2156)
  %83 = tail call float @BtlOpp_GetGapXZ(ptr noundef nonnull %0) #5, !dbg !2157
  %84 = fmul float %83, 0x3F847AE140000000, !dbg !2158
    #dbg_value(float %84, !2022, !DIExpression(), !2156)
  %85 = tail call float @BtlUtil_MinF(float noundef %84, float noundef 1.000000e+00) #5, !dbg !2159
    #dbg_value(float %85, !2012, !DIExpression(), !2040)
  %86 = fmul float %85, 0x3FEE28C6E0000000, !dbg !2160
  tail call void @BtlMove_SteerAtOpponent(ptr noundef nonnull %0, float noundef %21, float noundef %82, float noundef 0.000000e+00, float noundef %86, float noundef 0.000000e+00, float noundef 0x400921FB40000000) #5, !dbg !2161
  tail call void @BtlMove_TurnModelYaw(ptr noundef nonnull %0, float noundef 0x3FE41B2F40000000, float noundef 5.000000e-01) #5, !dbg !2162
  tail call void @BtlMove_SetDirection(ptr noundef nonnull %0, i32 noundef 3) #5, !dbg !2163
  tail call void @BtlMove_Advance(ptr noundef nonnull %0, float noundef %71, float noundef 0x3FEDA12F20000000) #5, !dbg !2164
  br label %88, !dbg !2165

87:                                               ; preds = %75, %70
  tail call void @BtlMove_Step(ptr noundef nonnull %0, i32 noundef 6, i32 noundef 6, i32 noundef 3, float noundef %71, float noundef 0x3FEDA12F20000000) #5, !dbg !2166
  br label %88

88:                                               ; preds = %87, %78
  tail call void @BtlMove_ApplyGravity(ptr noundef nonnull %0) #5, !dbg !2168
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 213) #5, !dbg !2169
  %89 = tail call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #5, !dbg !2170
  %90 = getelementptr inbounds nuw i8, ptr %89, i64 144, !dbg !2171
  %91 = load float, ptr %90, align 4, !dbg !2171
  %92 = fmul float %72, %91, !dbg !2172
    #dbg_value(float %92, !2023, !DIExpression(), !2173)
    #dbg_value(ptr %0, !2025, !DIExpression(), !2173)
  tail call void @BtlMove_SetLeanX(ptr noundef nonnull %0, float noundef %92) #5, !dbg !2174
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 58) #5, !dbg !2175
  br label %123, !dbg !2176

93:                                               ; preds = %2
  %94 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !2177
  switch i32 %94, label %123 [
    i32 109, label %99
    i32 108, label %95
  ], !dbg !2178

95:                                               ; preds = %93
  %96 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 65, i32 noundef 1) #5, !dbg !2179
  %97 = icmp eq i32 %96, 0, !dbg !2181
  br i1 %97, label %123, label %98, !dbg !2182

98:                                               ; preds = %95
  tail call void @BtlAnim_Request(ptr noundef %0, i32 noundef 109, float noundef 0.000000e+00) #5, !dbg !2183
  br label %123, !dbg !2185

99:                                               ; preds = %93
  %100 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 91) #5, !dbg !2186
  %101 = icmp eq i32 %100, 0, !dbg !2187
  br i1 %101, label %122, label %102, !dbg !2188

102:                                              ; preds = %99
    #dbg_value(i64 0, !2007, !DIExpression(), !2040)
  %103 = tail call i32 @BtlDecide_QueueAttack(ptr noundef %0, i32 noundef 135) #5, !dbg !2189
  %104 = icmp eq i32 %103, 0, !dbg !2193
    #dbg_value(i64 0, !2007, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2040)
  br i1 %104, label %105, label %108, !dbg !2194

105:                                              ; preds = %102
    #dbg_value(i64 1, !2007, !DIExpression(), !2040)
  %106 = tail call i32 @BtlDecide_QueueAttack(ptr noundef %0, i32 noundef 119) #5, !dbg !2189
  %107 = icmp eq i32 %106, 0, !dbg !2195
    #dbg_value(i64 1, !2007, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2040)
  br i1 %107, label %109, label %108, !dbg !2196

108:                                              ; preds = %105, %102
  store float 0x3FD9999980000000, ptr addrspace(271) %4, align 4, !dbg !2197
  br label %109, !dbg !2199

109:                                              ; preds = %105, %108
  %110 = tail call i32 @BtlDecide_Attack(ptr noundef %0, i32 noundef 1) #5, !dbg !2200
  %111 = icmp eq i32 %110, 0, !dbg !2202
  br i1 %111, label %113, label %112, !dbg !2203

112:                                              ; preds = %109
  store float 0x3FE3333320000000, ptr addrspace(271) %4, align 4, !dbg !2204
  br label %113, !dbg !2206

113:                                              ; preds = %112, %109
  %114 = tail call i32 @BtlAct_HasQueued(ptr noundef %0) #5, !dbg !2207
  %115 = icmp eq i32 %114, 0, !dbg !2208
  br i1 %115, label %122, label %116, !dbg !2209

116:                                              ; preds = %113
  %117 = load float, ptr addrspace(271) %4, align 4, !dbg !2210
  %118 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #5, !dbg !2211
  %119 = fcmp olt float %117, %118, !dbg !2212
  br i1 %119, label %120, label %122, !dbg !2213

120:                                              ; preds = %116
  %121 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #5, !dbg !2214
    #dbg_value(i32 %121, !2033, !DIExpression(), !2215)
    #dbg_value(ptr %0, !2039, !DIExpression(), !2215)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %121) #5, !dbg !2216
  br label %122, !dbg !2217

122:                                              ; preds = %113, %120, %116, %99
  tail call void @BtlAct_CancelOnOppC9(ptr noundef %0, float noundef 0x3FE3333320000000) #6, !dbg !2218
  br label %123, !dbg !2219

123:                                              ; preds = %88, %8, %13, %5, %2, %122, %93, %98, %95
  ret i32 undef, !dbg !2220
}

; Function Attrs: noimplicitfloat
declare !dbg !2221 dso_local float @BtlOpp_GetYawFromFacing(ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fabs.f32(float) #3

; Function Attrs: noimplicitfloat
declare !dbg !2222 dso_local float @BtlMoveParam_GetAngle58(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2223 dso_local void @BtlMove_SetLeanX(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_LiftStrikeHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2224 {
    #dbg_value(ptr %0, !2226, !DIExpression(), !2246)
    #dbg_value(i32 %1, !2227, !DIExpression(), !2246)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 1000, !dbg !2247
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !2248
    #dbg_value(ptr addrspace(271) %4, !2228, !DIExpression(), !2246)
  switch i32 %1, label %118 [
    i32 0, label %5
    i32 1, label %26
    i32 2, label %87
  ], !dbg !2249

5:                                                ; preds = %2
  %6 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #5, !dbg !2251
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !2253
    #dbg_value(ptr addrspace(271) %7, !2229, !DIExpression(), !2246)
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 110, float noundef 0x3FC3333320000000) #5, !dbg !2254
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !2255
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 46) #5, !dbg !2256
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 156, !dbg !2257
  store float 0.000000e+00, ptr addrspace(271) %8, align 4, !dbg !2258
  %9 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 5) #5, !dbg !2259
  %10 = icmp eq i32 %9, 0, !dbg !2261
  br i1 %10, label %23, label %11, !dbg !2262

11:                                               ; preds = %5
  %12 = tail call float @BtlOpp_GetYawFromFacing(ptr noundef %0) #5, !dbg !2263
  %13 = tail call float @llvm.fabs.f32(float %12), !dbg !2264
  %14 = tail call float @BtlMoveParam_GetAngle58(ptr noundef %0) #5, !dbg !2265
  %15 = fcmp olt float %13, %14, !dbg !2266
  br i1 %15, label %16, label %23, !dbg !2267

16:                                               ; preds = %11
    #dbg_value(float 0x400921FB40000000, !2233, !DIExpression(), !2246)
  tail call void @BtlMove_TurnYaw(ptr noundef %0, i32 noundef 2, float noundef 0x400921FB40000000) #5, !dbg !2268
  tail call void @BtlMove_TurnPitch(ptr noundef %0, i32 noundef 1, float noundef 0x400921FB40000000) #5, !dbg !2270
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 144, !dbg !2271
  %18 = load float, ptr addrspace(271) %17, align 4, !dbg !2271
  %19 = tail call float @BtlUtil_ClampF(float noundef %18, float noundef 0xBFF69E9540000000, float noundef 0xBFDE28C6E0000000) #5, !dbg !2272
  store float %19, ptr addrspace(271) %17, align 4, !dbg !2273
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 976, !dbg !2274
  %21 = load i32, ptr %20, align 4, !dbg !2275
  %22 = or i32 %21, 1, !dbg !2276
  store i32 %22, ptr %20, align 4, !dbg !2277
  br label %118, !dbg !2278

23:                                               ; preds = %11, %5
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 148, !dbg !2279
  %25 = load float, ptr addrspace(271) %24, align 4, !dbg !2279
  tail call void @BtlMove_SetHeading(ptr noundef %0, float noundef %25, float noundef 0xBFE41B2F40000000) #5, !dbg !2281
  br label %118

26:                                               ; preds = %2
  %27 = tail call float @BtlMoveParam_GetSpeed(ptr noundef %0, i32 noundef 4) #5, !dbg !2282
    #dbg_value(float %27, !2232, !DIExpression(), !2246)
    #dbg_value(i32 0, !2230, !DIExpression(), !2246)
    #dbg_value(i32 1, !2231, !DIExpression(), !2246)
  %28 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !2285
  switch i32 %28, label %75 [
    i32 110, label %29
    i32 111, label %31
    i32 112, label %38
  ], !dbg !2286

29:                                               ; preds = %26
  %30 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef 111, float noundef 0.000000e+00, i32 noundef 0) #5, !dbg !2287
  br label %75, !dbg !2289

31:                                               ; preds = %26
  %32 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef 112, float noundef 0.000000e+00, i32 noundef 0) #5, !dbg !2290
  %33 = icmp eq i32 %32, 0, !dbg !2292
  br i1 %33, label %35, label %34, !dbg !2293

34:                                               ; preds = %31
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 47) #5, !dbg !2294
  tail call void @BtlChar_SetVibration(ptr noundef %0, float noundef 1.000000e+00, float noundef 0x3FD3333320000000) #5, !dbg !2296
  br label %35, !dbg !2297

35:                                               ; preds = %34, %31
    #dbg_value(ptr %0, !464, !DIExpression(), !2298)
  %36 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #5, !dbg !2300
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 3448, !dbg !2301
  store float %36, ptr %37, align 4, !dbg !2302
  br label %75, !dbg !2303

38:                                               ; preds = %26
  %39 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #5, !dbg !2304
  %40 = icmp eq i32 %39, 0, !dbg !2306
  br i1 %40, label %42, label %41, !dbg !2307

41:                                               ; preds = %38
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #5, !dbg !2308
  br label %42, !dbg !2310

42:                                               ; preds = %41, %38
  %43 = tail call i32 @BtlAnim_IsNew(ptr noundef %0) #5, !dbg !2311
  %44 = icmp eq i32 %43, 0, !dbg !2313
  br i1 %44, label %49, label %45, !dbg !2314

45:                                               ; preds = %42
    #dbg_value(ptr %0, !562, !DIExpression(), !2315)
  %46 = tail call i32 @BtlAtk_GetVoiceKind(ptr noundef %0) #5, !dbg !2318
    #dbg_value(i32 %46, !563, !DIExpression(), !2315)
  %47 = icmp sgt i32 %46, -1, !dbg !2319
  br i1 %47, label %48, label %49, !dbg !2320

48:                                               ; preds = %45
  tail call void @BtlChar_PlayVoice(ptr noundef %0, i32 noundef %46) #5, !dbg !2321
  br label %49, !dbg !2322

49:                                               ; preds = %48, %45, %42
    #dbg_value(float 0.000000e+00, !2232, !DIExpression(), !2246)
    #dbg_value(i32 1, !2230, !DIExpression(), !2246)
  %50 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 91) #5, !dbg !2323
  %51 = icmp ne i32 %50, 0, !dbg !2325
  br i1 %51, label %61, label %52, !dbg !2326

52:                                               ; preds = %49
  %53 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 92) #5, !dbg !2327
  %54 = icmp eq i32 %53, 0, !dbg !2329
  br i1 %54, label %55, label %58, !dbg !2330

55:                                               ; preds = %52
  %56 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 93) #5, !dbg !2331
  %57 = icmp eq i32 %56, 0, !dbg !2332
  br i1 %57, label %64, label %58, !dbg !2333

58:                                               ; preds = %55, %52
    #dbg_value(i32 0, !2231, !DIExpression(), !2246)
  %59 = tail call i32 @BtlMove_IsBlockedByOpponent(ptr noundef %0) #5, !dbg !2334
  %60 = icmp eq i32 %59, 0, !dbg !2337
  br i1 %60, label %64, label %61, !dbg !2338

61:                                               ; preds = %58, %49
  %62 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #5, !dbg !2339
  %63 = getelementptr inbounds nuw i8, ptr %62, i64 152, !dbg !2339
  store float 0.000000e+00, ptr %63, align 4, !dbg !2339
  br label %64, !dbg !2340

64:                                               ; preds = %61, %58, %55
  %65 = phi i1 [ true, %55 ], [ false, %58 ], [ %51, %61 ], !dbg !2341
    #dbg_value(i32 poison, !2230, !DIExpression(), !2246)
    #dbg_value(i32 poison, !2231, !DIExpression(), !2246)
    #dbg_value(float 0.000000e+00, !2232, !DIExpression(), !2246)
  %66 = getelementptr inbounds nuw i8, ptr %0, i64 976, !dbg !2340
  %67 = load i32, ptr %66, align 4, !dbg !2342
  %68 = and i32 %67, 1, !dbg !2343
  %69 = icmp ne i32 %68, 0, !dbg !2344
  %70 = and i1 %65, %69, !dbg !2345
  %71 = select i1 %70, i32 2, i32 6, !dbg !2346
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef %71, i32 noundef 6, i32 noundef 3, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #5, !dbg !2347
  %72 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !2348
  %73 = icmp eq i32 %72, 0, !dbg !2350
  br i1 %73, label %74, label %81, !dbg !2351

74:                                               ; preds = %64
  tail call void @BtlMove_Fall(ptr noundef nonnull %0) #5, !dbg !2352
  br label %82, !dbg !2354

75:                                               ; preds = %35, %29, %26
    #dbg_value(i32 poison, !2230, !DIExpression(), !2246)
    #dbg_value(i32 poison, !2231, !DIExpression(), !2246)
    #dbg_value(float 0.000000e+00, !2232, !DIExpression(), !2246)
  %76 = getelementptr inbounds nuw i8, ptr %0, i64 976, !dbg !2340
  %77 = load i32, ptr %76, align 4, !dbg !2342
  %78 = and i32 %77, 1, !dbg !2343
  %79 = icmp eq i32 %78, 0, !dbg !2355
  %80 = select i1 %79, i32 6, i32 2, !dbg !2346
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef %80, i32 noundef 6, i32 noundef 3, float noundef %27, float noundef 0x3FEDA12F20000000) #5, !dbg !2347
  br label %81, !dbg !2356

81:                                               ; preds = %75, %64
  tail call void @BtlMove_BrakeVertical(ptr noundef nonnull %0) #5, !dbg !2357
  br label %82

82:                                               ; preds = %81, %74
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 213) #5, !dbg !2359
  %83 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 17) #5, !dbg !2360
  %84 = icmp eq i32 %83, 0, !dbg !2362
  br i1 %84, label %86, label %85, !dbg !2363

85:                                               ; preds = %82
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 14) #5, !dbg !2364
  br label %86, !dbg !2366

86:                                               ; preds = %85, %82
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 58) #5, !dbg !2367
  br label %118, !dbg !2368

87:                                               ; preds = %2
  %88 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !2369
  switch i32 %88, label %118 [
    i32 112, label %93
    i32 111, label %89
  ], !dbg !2370

89:                                               ; preds = %87
  %90 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 65, i32 noundef 1) #5, !dbg !2371
  %91 = icmp eq i32 %90, 0, !dbg !2373
  br i1 %91, label %118, label %92, !dbg !2374

92:                                               ; preds = %89
  tail call void @BtlAnim_Request(ptr noundef %0, i32 noundef 112, float noundef 0.000000e+00) #5, !dbg !2375
  br label %118, !dbg !2377

93:                                               ; preds = %87
  %94 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 91) #5, !dbg !2378
  %95 = icmp eq i32 %94, 0, !dbg !2379
  br i1 %95, label %117, label %96, !dbg !2380

96:                                               ; preds = %93
  %97 = tail call i32 @BtlParam_GetFlags2(ptr noundef %0) #5, !dbg !2381
  %98 = and i32 %97, 4194304, !dbg !2383
  %99 = icmp eq i32 %98, 0, !dbg !2384
  br i1 %99, label %104, label %100, !dbg !2385

100:                                              ; preds = %96
  tail call void @BtlColl_AddActionBit(ptr noundef %0, i32 noundef 95) #5, !dbg !2386
  %101 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 80, i32 noundef 1) #5, !dbg !2388
  %102 = icmp eq i32 %101, 0, !dbg !2390
  br i1 %102, label %104, label %103, !dbg !2391

103:                                              ; preds = %100
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 95) #5, !dbg !2392
  store float 0x3FD3333320000000, ptr addrspace(271) %4, align 4, !dbg !2394
  br label %104, !dbg !2395

104:                                              ; preds = %100, %103, %96
  %105 = tail call i32 @BtlDecide_Attack(ptr noundef %0, i32 noundef 1) #5, !dbg !2396
  %106 = icmp eq i32 %105, 0, !dbg !2398
  br i1 %106, label %108, label %107, !dbg !2399

107:                                              ; preds = %104
  store float 0x3FE3333320000000, ptr addrspace(271) %4, align 4, !dbg !2400
  br label %108, !dbg !2402

108:                                              ; preds = %107, %104
  %109 = tail call i32 @BtlAct_HasQueued(ptr noundef %0) #5, !dbg !2403
  %110 = icmp eq i32 %109, 0, !dbg !2404
  br i1 %110, label %117, label %111, !dbg !2405

111:                                              ; preds = %108
  %112 = load float, ptr addrspace(271) %4, align 4, !dbg !2406
  %113 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #5, !dbg !2407
  %114 = fcmp olt float %112, %113, !dbg !2408
  br i1 %114, label %115, label %117, !dbg !2409

115:                                              ; preds = %111
  %116 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #5, !dbg !2410
    #dbg_value(i32 %116, !2234, !DIExpression(), !2411)
    #dbg_value(ptr %0, !2245, !DIExpression(), !2411)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %116) #5, !dbg !2412
  br label %117, !dbg !2413

117:                                              ; preds = %108, %115, %111, %93
  tail call void @BtlAct_CancelOnOppC9(ptr noundef %0, float noundef 0x3FE3333320000000) #6, !dbg !2414
  br label %118, !dbg !2415

118:                                              ; preds = %86, %23, %16, %2, %117, %87, %92, %89
  ret i32 undef, !dbg !2416
}

; Function Attrs: noimplicitfloat
declare !dbg !2417 dso_local float @BtlUtil_ClampF(float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2420 dso_local void @BtlMove_SetHeading(ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2421 dso_local void @BtlMove_Fall(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2422 dso_local void @BtlColl_AddActionBit(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_SmashVanishHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2423 {
    #dbg_value(ptr %0, !2425, !DIExpression(), !2456)
    #dbg_value(i32 %1, !2426, !DIExpression(), !2456)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 976, !dbg !2457
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 992, !dbg !2458
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !2459
    #dbg_value(ptr addrspace(271) %5, !2427, !DIExpression(), !2456)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 984, !dbg !2460
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !2461
    #dbg_value(ptr addrspace(271) %7, !2428, !DIExpression(), !2456)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 1000, !dbg !2462
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !2463
    #dbg_value(ptr addrspace(271) %9, !2429, !DIExpression(), !2456)
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 988, !dbg !2464
  %11 = addrspacecast ptr %10 to ptr addrspace(271), !dbg !2465
    #dbg_value(ptr addrspace(271) %11, !2430, !DIExpression(), !2456)
  switch i32 %1, label %141 [
    i32 0, label %12
    i32 1, label %34
    i32 2, label %121
  ], !dbg !2466

12:                                               ; preds = %2
  %13 = tail call i32 @BtlAct_GetCurrent(ptr noundef %0) #5, !dbg !2468
  %14 = add i32 %13, -90, !dbg !2470
  %15 = icmp ult i32 %14, 4, !dbg !2470
  br i1 %15, label %16, label %20, !dbg !2470

16:                                               ; preds = %12
  %17 = zext nneg i32 %14 to i64, !dbg !2470
  %18 = getelementptr inbounds nuw i32, ptr @switch.table.BtlAct_SmashVanishHandler, i64 %17, !dbg !2470
  %19 = load i32, ptr %18, align 4, !dbg !2470
  store i32 %19, ptr addrspace(271) %5, align 4, !dbg !2471
  br label %20, !dbg !2473

20:                                               ; preds = %12, %16
  %21 = tail call i32 @BtlAct_GetPrev(ptr noundef %0) #5, !dbg !2473
  %22 = add i32 %21, -71, !dbg !2474
  %23 = icmp ult i32 %22, 6, !dbg !2474
  %24 = select i1 %23, i32 29, i32 5, !dbg !2475
  tail call void @BtlChar_PlayVoice(ptr noundef %0, i32 noundef %24) #5, !dbg !2475
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 12) #5, !dbg !2477
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 32) #5, !dbg !2478
  tail call void @BtlChar_SetSmallVibration(ptr noundef %0, float noundef 0x3FC9999980000000) #5, !dbg !2479
  %25 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #5, !dbg !2480
  %26 = getelementptr inbounds nuw i8, ptr %25, i64 152, !dbg !2481
  store float 0.000000e+00, ptr %26, align 4, !dbg !2482
  %27 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #5, !dbg !2483
  %28 = getelementptr inbounds nuw i8, ptr %27, i64 156, !dbg !2484
  store float 0.000000e+00, ptr %28, align 4, !dbg !2485
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !2486
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 3440, !dbg !2487
  %30 = load i32, ptr %29, align 4, !dbg !2488
  %31 = add nsw i32 %30, 1, !dbg !2489
  store i32 %31, ptr %29, align 4, !dbg !2490
  %32 = tail call i32 @BtlAct_GetCurrent(ptr noundef %0) #5, !dbg !2491
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 3472, !dbg !2492
  store i32 %32, ptr %33, align 4, !dbg !2493
  br label %141, !dbg !2494

34:                                               ; preds = %2
  %35 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #5, !dbg !2495
  %36 = addrspacecast ptr %35 to ptr addrspace(271), !dbg !2496
    #dbg_value(ptr addrspace(271) %36, !2431, !DIExpression(), !2456)
  %37 = load i32, ptr addrspace(271) %7, align 4, !dbg !2497
  switch i32 %37, label %120 [
    i32 0, label %38
    i32 1, label %79
    i32 2, label %82
    i32 3, label %87
  ], !dbg !2498

38:                                               ; preds = %34
  %39 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #5, !dbg !2499
  %40 = load i32, ptr addrspace(271) %11, align 4, !dbg !2500
  %41 = add nsw i32 %40, 1, !dbg !2501
  store i32 %41, ptr addrspace(271) %11, align 4, !dbg !2502
  %42 = icmp eq i32 %40, 0, !dbg !2503
  br i1 %42, label %43, label %52, !dbg !2505

43:                                               ; preds = %38
  %44 = load i32, ptr addrspace(271) %5, align 4, !dbg !2506
  tail call void @BtlAnim_PlaySub(ptr noundef %0, i32 noundef %44) #5, !dbg !2508
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 3036, !dbg !2509
  %46 = load float, ptr addrspace(271) %45, align 4, !dbg !2509
  %47 = fmul float %46, 3.000000e+01, !dbg !2510
  %48 = fdiv float %47, 6.000000e+01, !dbg !2511
  %49 = load float, ptr addrspace(271) %9, align 4, !dbg !2512
  %50 = fadd float %49, %48, !dbg !2513
  store float %50, ptr addrspace(271) %9, align 4, !dbg !2514
  %51 = load i32, ptr addrspace(271) %11, align 4, !dbg !2515
  br label %52, !dbg !2517

52:                                               ; preds = %43, %38
  %53 = phi i32 [ %51, %43 ], [ %41, %38 ], !dbg !2515
  %54 = icmp eq i32 %53, 2, !dbg !2518
  br i1 %54, label %55, label %70, !dbg !2519

55:                                               ; preds = %52
  %56 = load i32, ptr addrspace(271) %5, align 4, !dbg !2520
  %57 = add nsw i32 %56, 2, !dbg !2522
  tail call void @BtlAnim_PlaySub(ptr noundef %0, i32 noundef %57) #5, !dbg !2523
  %58 = tail call i32 @BtlObjAnim_QueryEvent(ptr noundef %35, i64 noundef 1, i32 noundef 1, i32 noundef 0) #5, !dbg !2524
    #dbg_value(i32 %58, !2433, !DIExpression(), !2456)
  %59 = tail call i32 @BtlObjAnim_QueryEvent(ptr noundef %35, i64 noundef 2, i32 noundef 1, i32 noundef 0) #5, !dbg !2525
  %60 = add nsw i32 %59, %58, !dbg !2526
    #dbg_value(i32 %60, !2433, !DIExpression(), !2456)
  %61 = sitofp i32 %60 to float, !dbg !2527
  %62 = fmul float %61, 5.000000e-01, !dbg !2528
  %63 = fmul float %62, 3.000000e+01, !dbg !2529
  %64 = fdiv float %63, 6.000000e+01, !dbg !2530
  %65 = load float, ptr addrspace(271) %9, align 4, !dbg !2531
  %66 = fadd float %65, %64, !dbg !2532
  store float %66, ptr addrspace(271) %9, align 4, !dbg !2533
  %67 = fadd float %66, 5.000000e-01, !dbg !2534
  %68 = tail call float @Port_floorf(float noundef %67) #5, !dbg !2535
  store float %68, ptr addrspace(271) %9, align 4, !dbg !2536
  %69 = load i32, ptr addrspace(271) %11, align 4, !dbg !2537
  br label %70, !dbg !2539

70:                                               ; preds = %55, %52
  %71 = phi i32 [ %69, %55 ], [ %53, %52 ], !dbg !2537
  %72 = icmp sgt i32 %71, 3, !dbg !2540
  br i1 %72, label %73, label %120, !dbg !2541

73:                                               ; preds = %70
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 11) #5, !dbg !2542
  %74 = load i32, ptr addrspace(271) %11, align 4, !dbg !2544
  %75 = icmp sgt i32 %74, 7, !dbg !2546
  br i1 %75, label %76, label %120, !dbg !2547

76:                                               ; preds = %73
  store i32 0, ptr addrspace(271) %11, align 4, !dbg !2548
  %77 = load i32, ptr addrspace(271) %7, align 4, !dbg !2550
  %78 = add nsw i32 %77, 1, !dbg !2551
  store i32 %78, ptr addrspace(271) %7, align 4, !dbg !2552
  br label %120, !dbg !2553

79:                                               ; preds = %34
  tail call void @BtlMove_SnapToOpponent(ptr noundef %0) #5, !dbg !2554
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 11) #5, !dbg !2555
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 204) #5, !dbg !2556
  %80 = load i32, ptr addrspace(271) %7, align 4, !dbg !2557
  %81 = add nsw i32 %80, 1, !dbg !2558
  store i32 %81, ptr addrspace(271) %7, align 4, !dbg !2559
  br label %120, !dbg !2560

82:                                               ; preds = %34
    #dbg_value(float 0x400921FB40000000, !2434, !DIExpression(), !2456)
  %83 = load float, ptr addrspace(271) %9, align 4, !dbg !2561
  tail call void @BtlMove_WarpAheadOfOpponent(ptr noundef %0, float noundef %83) #5, !dbg !2562
  tail call void @BtlMove_TurnYaw(ptr noundef %0, i32 noundef 2, float noundef 0x400921FB40000000) #5, !dbg !2563
  tail call void @BtlMove_TurnPitch(ptr noundef %0, i32 noundef 1, float noundef 0x400921FB40000000) #5, !dbg !2564
  tail call void @BtlMove_TurnModelYaw(ptr noundef %0, float noundef 0x400921FB40000000, float noundef 1.000000e+00) #5, !dbg !2565
  tail call void @BtlMove_SetDirection(ptr noundef %0, i32 noundef 3) #5, !dbg !2566
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 63) #5, !dbg !2567
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 11) #5, !dbg !2568
  %84 = load i32, ptr addrspace(271) %5, align 4, !dbg !2569
  tail call void @BtlAnim_Request(ptr noundef %0, i32 noundef %84, float noundef 0.000000e+00) #5, !dbg !2570
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 13) #5, !dbg !2571
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 204) #5, !dbg !2572
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 36) #5, !dbg !2573
  %85 = load i32, ptr addrspace(271) %7, align 4, !dbg !2574
  %86 = add nsw i32 %85, 1, !dbg !2575
  store i32 %86, ptr addrspace(271) %7, align 4, !dbg !2576
  br label %120, !dbg !2577

87:                                               ; preds = %34
    #dbg_value(i32 1, !2432, !DIExpression(), !2456)
  %88 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !2578
  switch i32 %88, label %118 [
    i32 95, label %89
    i32 98, label %89
    i32 101, label %89
    i32 104, label %89
    i32 97, label %101
    i32 100, label %101
    i32 103, label %101
    i32 106, label %101
  ], !dbg !2579

89:                                               ; preds = %87, %87, %87, %87
    #dbg_value(float 0.000000e+00, !2435, !DIExpression(), !2580)
  %90 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !2581
  %91 = add nsw i32 %90, 2, !dbg !2582
    #dbg_value(i32 %91, !2441, !DIExpression(), !2580)
    #dbg_value(ptr %0, !2442, !DIExpression(), !2580)
  %92 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef %91, float noundef 0.000000e+00, i32 noundef 0) #5, !dbg !2583
  %93 = getelementptr inbounds nuw i8, ptr %0, i64 3448, !dbg !2584
  store float 1.000000e+00, ptr %93, align 4, !dbg !2585
  %94 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #5, !dbg !2586
  %95 = fcmp olt float %94, 0x3FE6666660000000, !dbg !2588
  br i1 %95, label %96, label %97, !dbg !2589

96:                                               ; preds = %89
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 11) #5, !dbg !2590
  br label %97, !dbg !2592

97:                                               ; preds = %96, %89
  %98 = tail call i32 @BtlAnim_IsNew(ptr noundef nonnull %0) #5, !dbg !2593
  %99 = icmp eq i32 %98, 0, !dbg !2595
  br i1 %99, label %118, label %100, !dbg !2596

100:                                              ; preds = %97
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 205) #5, !dbg !2597
  br label %118, !dbg !2599

101:                                              ; preds = %87, %87, %87, %87
  %102 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #5, !dbg !2600
  %103 = icmp eq i32 %102, 0, !dbg !2602
  br i1 %103, label %109, label %104, !dbg !2603

104:                                              ; preds = %101
  %105 = tail call i32 @BtlOpp_GetSeenAction(ptr noundef %0) #5, !dbg !2604
  %106 = add i32 %105, -137, !dbg !2606
  %107 = icmp ult i32 %106, 4, !dbg !2606
  %108 = select i1 %107, i32 12, i32 11, !dbg !2607
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %108) #5, !dbg !2607
  br label %109, !dbg !2609

109:                                              ; preds = %104, %101
  tail call void @BtlAnim_SetObjRate(ptr noundef %0, float noundef 3.000000e+00) #5, !dbg !2609
  %110 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 91) #5, !dbg !2610
  %111 = icmp eq i32 %110, 0, !dbg !2612
  br i1 %111, label %115, label %112, !dbg !2613

112:                                              ; preds = %109
  %113 = load i32, ptr %3, align 4, !dbg !2614
  %114 = or i32 %113, 1, !dbg !2616
  store i32 %114, ptr %3, align 4, !dbg !2617
  br label %115, !dbg !2618

115:                                              ; preds = %112, %109
  %116 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 92) #5, !dbg !2619
  %117 = icmp eq i32 %116, 0, !dbg !2620
    #dbg_value(i32 poison, !2432, !DIExpression(), !2456)
  br i1 %117, label %118, label %119, !dbg !2621

118:                                              ; preds = %87, %100, %97, %115
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 2, i32 noundef 1, i32 noundef 5, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #5, !dbg !2623
  br label %120, !dbg !2625

119:                                              ; preds = %115
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 6, i32 noundef 5, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #5, !dbg !2626
  br label %120

120:                                              ; preds = %70, %118, %119, %73, %76, %34, %82, %79
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 58) #5, !dbg !2628
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 137) #5, !dbg !2629
  br label %141, !dbg !2630

121:                                              ; preds = %2
  %122 = load i32, ptr %3, align 4, !dbg !2631
  %123 = and i32 %122, 1, !dbg !2632
  %124 = icmp eq i32 %123, 0, !dbg !2633
  br i1 %124, label %141, label %125, !dbg !2634

125:                                              ; preds = %121
  %126 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 91) #5, !dbg !2635
  %127 = icmp eq i32 %126, 0, !dbg !2636
  br i1 %127, label %141, label %128, !dbg !2637

128:                                              ; preds = %125
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 61) #5, !dbg !2638
  %129 = tail call i32 @BtlOpp_GetSeenAction(ptr noundef nonnull %0) #5, !dbg !2639
  %130 = icmp eq i32 %129, 213, !dbg !2640
  br i1 %130, label %131, label %141, !dbg !2641

131:                                              ; preds = %128
  %132 = tail call i32 @BtlAct_HasQueued(ptr noundef nonnull %0) #5, !dbg !2642
  %133 = icmp eq i32 %132, 0, !dbg !2644
  br i1 %133, label %134, label %136, !dbg !2645

134:                                              ; preds = %131
  %135 = tail call i32 @BtlDecide_Attack(ptr noundef nonnull %0, i32 noundef 1572864) #5, !dbg !2646
  br label %136, !dbg !2648

136:                                              ; preds = %134, %131
  %137 = tail call float @BtlAnim_GetProgress(ptr noundef nonnull %0) #5, !dbg !2649
  %138 = fcmp ogt float %137, 0x3FE6666660000000, !dbg !2650
  br i1 %138, label %139, label %141, !dbg !2651

139:                                              ; preds = %136
  %140 = tail call i32 @BtlAct_GetQueued(ptr noundef nonnull %0) #5, !dbg !2652
    #dbg_value(i32 %140, !2443, !DIExpression(), !2653)
    #dbg_value(ptr %0, !2455, !DIExpression(), !2653)
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef %140) #5, !dbg !2654
  br label %141, !dbg !2655

141:                                              ; preds = %120, %20, %2, %121, %128, %139, %136, %125
  ret i32 undef, !dbg !2656
}

; Function Attrs: noimplicitfloat
declare !dbg !2657 dso_local void @BtlChar_SetSmallVibration(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2658 dso_local float @Port_floorf(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2661 dso_local void @BtlMove_SnapToOpponent(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2662 dso_local void @BtlMove_WarpAheadOfOpponent(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_RushFinishHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2663 {
  %3 = alloca [8 x i32], align 16, !DIAssignID !2735
    #dbg_assign(i1 poison, !2670, !DIExpression(), !2735, ptr %3, !DIExpression(), !2736)
    #dbg_value(ptr %0, !2665, !DIExpression(), !2736)
    #dbg_value(i32 %1, !2666, !DIExpression(), !2736)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 1000, !dbg !2737
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !2738
    #dbg_value(ptr addrspace(271) %5, !2667, !DIExpression(), !2736)
  %6 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #5, !dbg !2739
    #dbg_value(ptr addrspace(271) poison, !2668, !DIExpression(), !2736)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #7, !dbg !2740
  switch i32 %1, label %259 [
    i32 0, label %7
    i32 1, label %38
    i32 2, label %146
    i32 3, label %255
  ], !dbg !2741

7:                                                ; preds = %2
    #dbg_value(i32 0, !2672, !DIExpression(), !2736)
  %8 = tail call i32 @BtlAct_GetCurrent(ptr noundef %0) #5, !dbg !2743
  switch i32 %8, label %16 [
    i32 94, label %9
    i32 95, label %10
    i32 96, label %11
    i32 97, label %12
    i32 98, label %12
    i32 102, label %13
    i32 100, label %14
    i32 101, label %15
  ], !dbg !2745

9:                                                ; preds = %7
    #dbg_value(i32 65, !2672, !DIExpression(), !2736)
  br label %16, !dbg !2746

10:                                               ; preds = %7
    #dbg_value(i32 68, !2672, !DIExpression(), !2736)
  br label %16, !dbg !2748

11:                                               ; preds = %7
    #dbg_value(i32 71, !2672, !DIExpression(), !2736)
  br label %16, !dbg !2749

12:                                               ; preds = %7, %7
    #dbg_value(i32 144, !2672, !DIExpression(), !2736)
  br label %16, !dbg !2750

13:                                               ; preds = %7
    #dbg_value(i32 409, !2672, !DIExpression(), !2736)
  br label %16, !dbg !2751

14:                                               ; preds = %7
    #dbg_value(i32 86, !2672, !DIExpression(), !2736)
  tail call void @BtlChar_ToggleHeldFlag(ptr noundef %0, i32 noundef 143) #5, !dbg !2752
  br label %16, !dbg !2753

15:                                               ; preds = %7
    #dbg_value(i32 89, !2672, !DIExpression(), !2736)
  tail call void @BtlChar_ToggleHeldFlag(ptr noundef %0, i32 noundef 143) #5, !dbg !2754
  br label %16, !dbg !2755

16:                                               ; preds = %7, %15, %14, %13, %12, %11, %10, %9
  %17 = phi i32 [ 0, %7 ], [ 65, %9 ], [ 68, %10 ], [ 71, %11 ], [ 144, %12 ], [ 409, %13 ], [ 86, %14 ], [ 89, %15 ], !dbg !2756
    #dbg_value(i32 %17, !2672, !DIExpression(), !2736)
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %17, float noundef 0x3FB9999980000000) #5, !dbg !2757
  tail call void @BtlMove_BeginRiseToOpponent(ptr noundef %0) #5, !dbg !2758
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 46) #5, !dbg !2759
  %18 = tail call i32 @BtlAct_GetCurrent(ptr noundef %0) #5, !dbg !2760
  %19 = icmp eq i32 %18, 102, !dbg !2762
  br i1 %19, label %20, label %259, !dbg !2763

20:                                               ; preds = %16
    #dbg_value(ptr %0, !577, !DIExpression(), !2764)
    #dbg_value(i32 0, !578, !DIExpression(), !2764)
  %21 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #5, !dbg !2767
    #dbg_value(ptr addrspace(271) poison, !579, !DIExpression(), !2764)
  tail call void @BtlAnim_PlaySub(ptr noundef %0, i32 noundef 411) #5, !dbg !2768
  %22 = tail call i32 @BtlObjAnim_QueryEvent(ptr noundef %21, i64 noundef 1, i32 noundef 1, i32 noundef 6) #5, !dbg !2769
    #dbg_value(i32 %22, !595, !DIExpression(), !2764)
  br label %23, !dbg !2770

23:                                               ; preds = %31, %20
  %24 = phi i32 [ 0, %20 ], [ %32, %31 ]
    #dbg_value(i32 %24, !578, !DIExpression(), !2764)
  %25 = shl nuw i32 1, %24, !dbg !2771
  %26 = and i32 %25, %22, !dbg !2772
  %27 = icmp eq i32 %26, 0, !dbg !2773
  br i1 %27, label %31, label %28, !dbg !2774

28:                                               ; preds = %23
  %29 = tail call i32 @BtlObjAnim_MaskToNode(i32 noundef %26) #5, !dbg !2775
  %30 = tail call i32 @BtlObj_GetNodeSide(i32 noundef %29) #5, !dbg !2776
    #dbg_value(i32 %30, !596, !DIExpression(), !2764)
  switch i32 %30, label %31 [
    i32 0, label %35
    i32 1, label %34
  ], !dbg !2777

31:                                               ; preds = %28, %23
  %32 = add nuw nsw i32 %24, 1, !dbg !2778
    #dbg_value(i32 %32, !578, !DIExpression(), !2764)
  %33 = icmp eq i32 %32, 32, !dbg !2779
  br i1 %33, label %35, label %23, !dbg !2780, !llvm.loop !2781

34:                                               ; preds = %28
  br label %35, !dbg !2784

35:                                               ; preds = %31, %28, %34
  %36 = phi i32 [ 45, %28 ], [ 21, %31 ], [ 31, %34 ], !dbg !2764
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 4948, !dbg !2784
  store i32 %36, ptr %37, align 4, !dbg !2785
  br label %259, !dbg !2786

38:                                               ; preds = %2
    #dbg_value(float 0.000000e+00, !2676, !DIExpression(), !2736)
    #dbg_value(i32 6, !2673, !DIExpression(), !2736)
    #dbg_value(float 0.000000e+00, !2677, !DIExpression(), !2736)
  %39 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 129) #5, !dbg !2787
  %40 = icmp eq i32 %39, 0, !dbg !2789
  %41 = select i1 %40, float 0.000000e+00, float 0x3FA015BF60000000, !dbg !2790
  %42 = select i1 %40, float 0.000000e+00, float 0x3FDDA12F20000000, !dbg !2790
  %43 = select i1 %40, i32 6, i32 2, !dbg !2790
    #dbg_value(i32 %43, !2673, !DIExpression(), !2736)
    #dbg_value(float %42, !2676, !DIExpression(), !2736)
    #dbg_value(float %41, !2677, !DIExpression(), !2736)
  %44 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !2791
  switch i32 %44, label %139 [
    i32 65, label %45
    i32 68, label %45
    i32 71, label %45
    i32 86, label %45
    i32 89, label %45
    i32 144, label %45
    i32 409, label %45
    i32 66, label %60
    i32 69, label %60
    i32 72, label %60
    i32 87, label %60
    i32 90, label %60
    i32 145, label %60
    i32 410, label %60
    i32 67, label %83
    i32 70, label %83
    i32 73, label %83
    i32 88, label %83
    i32 91, label %83
    i32 146, label %83
    i32 411, label %83
    i32 412, label %131
  ], !dbg !2792

45:                                               ; preds = %38, %38, %38, %38, %38, %38, %38
    #dbg_value(ptr %0, !504, !DIExpression(), !2793)
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 3456, !dbg !2795
  %47 = load i32, ptr %46, align 4, !dbg !2795
  %48 = sitofp i32 %47 to float, !dbg !2796
  %49 = fdiv float %48, 1.000000e+05, !dbg !2797
    #dbg_value(float %49, !505, !DIExpression(), !2793)
  %50 = tail call float @BtlParam_GetChargeRateA(ptr noundef %0) #5, !dbg !2798
    #dbg_value(float %50, !506, !DIExpression(), !2793)
  %51 = tail call float @BtlParam_GetChargeRateB(ptr noundef %0) #5, !dbg !2799
    #dbg_value(float %51, !507, !DIExpression(), !2793)
  %52 = fsub float 1.000000e+00, %49, !dbg !2800
  %53 = fmul float %50, %52, !dbg !2801
  %54 = fmul float %49, %51, !dbg !2802
  %55 = fadd float %54, %53, !dbg !2803
  %56 = fmul float %55, 2.000000e+00, !dbg !2804
  tail call void @BtlAnim_SetStep(ptr noundef %0, float noundef %56) #5, !dbg !2805
    #dbg_value(float 0.000000e+00, !2678, !DIExpression(), !2806)
  %57 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !2807
  %58 = add nsw i32 %57, 1, !dbg !2808
    #dbg_value(i32 %58, !2683, !DIExpression(), !2806)
    #dbg_value(ptr %0, !2684, !DIExpression(), !2806)
  %59 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef %58, float noundef 0.000000e+00, i32 noundef 0) #5, !dbg !2809
  br label %139, !dbg !2810

60:                                               ; preds = %38, %38, %38, %38, %38, %38, %38
    #dbg_value(ptr %0, !504, !DIExpression(), !2811)
  %61 = getelementptr inbounds nuw i8, ptr %0, i64 3456, !dbg !2813
  %62 = load i32, ptr %61, align 4, !dbg !2813
  %63 = sitofp i32 %62 to float, !dbg !2814
  %64 = fdiv float %63, 1.000000e+05, !dbg !2815
    #dbg_value(float %64, !505, !DIExpression(), !2811)
  %65 = tail call float @BtlParam_GetChargeRateA(ptr noundef %0) #5, !dbg !2816
    #dbg_value(float %65, !506, !DIExpression(), !2811)
  %66 = tail call float @BtlParam_GetChargeRateB(ptr noundef %0) #5, !dbg !2817
    #dbg_value(float %66, !507, !DIExpression(), !2811)
  %67 = fsub float 1.000000e+00, %64, !dbg !2818
  %68 = fmul float %65, %67, !dbg !2819
  %69 = fmul float %64, %66, !dbg !2820
  %70 = fadd float %69, %68, !dbg !2821
  %71 = fmul float %70, 2.000000e+00, !dbg !2822
  tail call void @BtlAnim_SetStep(ptr noundef %0, float noundef %71) #5, !dbg !2823
    #dbg_value(float 0.000000e+00, !2685, !DIExpression(), !2824)
  %72 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !2825
  %73 = add nsw i32 %72, 1, !dbg !2826
    #dbg_value(i32 %73, !2687, !DIExpression(), !2824)
    #dbg_value(ptr %0, !2688, !DIExpression(), !2824)
  %74 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef %73, float noundef 0.000000e+00, i32 noundef 0) #5, !dbg !2827
    #dbg_value(ptr %0, !464, !DIExpression(), !2828)
  %75 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #5, !dbg !2830
  %76 = getelementptr inbounds nuw i8, ptr %0, i64 3448, !dbg !2831
  store float %75, ptr %76, align 4, !dbg !2832
  %77 = tail call i32 @BtlAct_GetCurrent(ptr noundef %0) #5, !dbg !2833
  %78 = icmp eq i32 %77, 102, !dbg !2835
  br i1 %78, label %79, label %139, !dbg !2836

79:                                               ; preds = %60
  %80 = tail call i32 @BtlAnim_IsNew(ptr noundef nonnull %0) #5, !dbg !2837
  %81 = icmp eq i32 %80, 0, !dbg !2840
  br i1 %81, label %139, label %82, !dbg !2841

82:                                               ; preds = %79
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 40) #5, !dbg !2842
  br label %139, !dbg !2844

83:                                               ; preds = %38, %38, %38, %38, %38, %38, %38
    #dbg_value(float 0.000000e+00, !2676, !DIExpression(), !2736)
    #dbg_value(float 0.000000e+00, !2677, !DIExpression(), !2736)
    #dbg_value(i32 6, !2673, !DIExpression(), !2736)
  %84 = tail call i32 @BtlAct_GetCurrent(ptr noundef %0) #5, !dbg !2845
  %85 = icmp eq i32 %84, 102, !dbg !2846
  %86 = tail call i32 @BtlAnim_IsNew(ptr noundef %0) #5, !dbg !2847
  %87 = icmp eq i32 %86, 0, !dbg !2847
  br i1 %85, label %88, label %102, !dbg !2848

88:                                               ; preds = %83
  br i1 %87, label %94, label %89, !dbg !2849

89:                                               ; preds = %88
    #dbg_value(ptr %0, !562, !DIExpression(), !2851)
  %90 = tail call i32 @BtlAtk_GetVoiceKind(ptr noundef %0) #5, !dbg !2854
    #dbg_value(i32 %90, !563, !DIExpression(), !2851)
  %91 = icmp sgt i32 %90, -1, !dbg !2855
  br i1 %91, label %92, label %93, !dbg !2856

92:                                               ; preds = %89
  tail call void @BtlChar_PlayVoice(ptr noundef %0, i32 noundef %90) #5, !dbg !2857
  br label %93, !dbg !2858

93:                                               ; preds = %89, %92
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 41) #5, !dbg !2859
  br label %94, !dbg !2860

94:                                               ; preds = %93, %88
  tail call void @BtlChar_SetVibration(ptr noundef %0, float noundef 1.000000e+00, float noundef 0x3FB9999980000000) #5, !dbg !2861
    #dbg_value(float 0.000000e+00, !2689, !DIExpression(), !2862)
  %95 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !2863
  %96 = add nsw i32 %95, 1, !dbg !2864
    #dbg_value(i32 %96, !2693, !DIExpression(), !2862)
    #dbg_value(ptr %0, !2694, !DIExpression(), !2862)
  %97 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef %96, float noundef 0.000000e+00, i32 noundef 0) #5, !dbg !2865
  %98 = tail call float @BtlAtk_GetLaunchSpeed(ptr noundef %0) #5, !dbg !2866
    #dbg_value(float %98, !2676, !DIExpression(), !2736)
  %99 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 19) #5, !dbg !2867
  %100 = icmp eq i32 %99, 0, !dbg !2869
  br i1 %100, label %120, label %101, !dbg !2870

101:                                              ; preds = %94
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 220) #5, !dbg !2871
  br label %120, !dbg !2873

102:                                              ; preds = %83
  br i1 %87, label %116, label %103, !dbg !2874

103:                                              ; preds = %102
    #dbg_value(ptr %0, !562, !DIExpression(), !2877)
  %104 = tail call i32 @BtlAtk_GetVoiceKind(ptr noundef %0) #5, !dbg !2880
    #dbg_value(i32 %104, !563, !DIExpression(), !2877)
  %105 = icmp sgt i32 %104, -1, !dbg !2881
  br i1 %105, label %106, label %107, !dbg !2882

106:                                              ; preds = %103
  tail call void @BtlChar_PlayVoice(ptr noundef %0, i32 noundef %104) #5, !dbg !2883
  br label %107, !dbg !2884

107:                                              ; preds = %103, %106
  %108 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #5, !dbg !2885
  %109 = addrspacecast ptr %108 to ptr addrspace(271), !dbg !2886
    #dbg_value(ptr addrspace(271) %109, !2669, !DIExpression(), !2736)
  %110 = tail call float @BtlAtk_GetLaunchSpeed(ptr noundef %0) #5, !dbg !2887
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %109, i32 152, !dbg !2888
  store float %110, ptr addrspace(271) %111, align 4, !dbg !2889
  %112 = getelementptr inbounds nuw i8, ptr %0, i64 3448, !dbg !2890
  %113 = load float, ptr %112, align 4, !dbg !2890
  %114 = fcmp ogt float %113, 0x3FEFAE1460000000, !dbg !2892
  br i1 %114, label %115, label %116, !dbg !2893

115:                                              ; preds = %107
  tail call void @BtlChar_SetVibration(ptr noundef nonnull %0, float noundef 1.000000e+00, float noundef 0x3FD3333320000000) #5, !dbg !2894
  br label %116, !dbg !2896

116:                                              ; preds = %107, %115, %102
  %117 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #5, !dbg !2897
  %118 = icmp eq i32 %117, 0, !dbg !2899
  br i1 %118, label %120, label %119, !dbg !2900

119:                                              ; preds = %116
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #5, !dbg !2901
  br label %120, !dbg !2903

120:                                              ; preds = %116, %119, %94, %101
  %121 = phi float [ %98, %101 ], [ %98, %94 ], [ 0.000000e+00, %119 ], [ 0.000000e+00, %116 ], !dbg !2904
    #dbg_value(float %121, !2676, !DIExpression(), !2736)
  %122 = tail call i32 @BtlMove_IsBlockedByOpponent(ptr noundef %0) #5, !dbg !2905
  %123 = icmp eq i32 %122, 0, !dbg !2907
  br i1 %123, label %139, label %124, !dbg !2908

124:                                              ; preds = %120
  %125 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 91) #5, !dbg !2909
  %126 = icmp eq i32 %125, 0, !dbg !2912
  br i1 %126, label %127, label %130, !dbg !2913

127:                                              ; preds = %124
  %128 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 93) #5, !dbg !2914
  %129 = icmp eq i32 %128, 0, !dbg !2915
  br i1 %129, label %139, label %130, !dbg !2916

130:                                              ; preds = %127, %124
    #dbg_value(float 0x400921FB40000000, !2677, !DIExpression(), !2736)
    #dbg_value(i32 2, !2673, !DIExpression(), !2736)
  br label %139, !dbg !2917

131:                                              ; preds = %38
  %132 = tail call i32 @BtlAnim_IsNew(ptr noundef %0) #5, !dbg !2919
  %133 = icmp eq i32 %132, 0, !dbg !2921
  br i1 %133, label %135, label %134, !dbg !2922

134:                                              ; preds = %131
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 42) #5, !dbg !2923
  br label %135, !dbg !2925

135:                                              ; preds = %134, %131
  tail call void @BtlAnim_SetDuration(ptr noundef %0, float noundef 5.000000e-01) #5, !dbg !2926
  %136 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #5, !dbg !2927
  %137 = icmp eq i32 %136, 0, !dbg !2929
  br i1 %137, label %139, label %138, !dbg !2930

138:                                              ; preds = %135
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #5, !dbg !2931
  br label %139, !dbg !2933

139:                                              ; preds = %135, %138, %120, %130, %127, %60, %82, %79, %38, %45
  %140 = phi float [ %41, %38 ], [ %41, %45 ], [ %41, %82 ], [ %41, %79 ], [ %41, %60 ], [ 0x400921FB40000000, %130 ], [ 0.000000e+00, %127 ], [ 0.000000e+00, %120 ], [ 0.000000e+00, %138 ], [ 0.000000e+00, %135 ], !dbg !2934
  %141 = phi float [ %42, %38 ], [ %42, %45 ], [ %42, %82 ], [ %42, %79 ], [ %42, %60 ], [ %121, %130 ], [ %121, %127 ], [ %121, %120 ], [ 0.000000e+00, %138 ], [ 0.000000e+00, %135 ], !dbg !2934
  %142 = phi i32 [ %43, %38 ], [ %43, %45 ], [ %43, %82 ], [ %43, %79 ], [ %43, %60 ], [ 2, %130 ], [ 6, %127 ], [ 6, %120 ], [ 6, %138 ], [ 6, %135 ], !dbg !2934
    #dbg_value(i32 %142, !2673, !DIExpression(), !2736)
    #dbg_value(float %141, !2676, !DIExpression(), !2736)
    #dbg_value(float %140, !2677, !DIExpression(), !2736)
  tail call void @BtlMove_TurnYaw(ptr noundef %0, i32 noundef %142, float noundef %140) #5, !dbg !2935
  tail call void @BtlMove_TurnPitch(ptr noundef %0, i32 noundef 5, float noundef 0x400921FB40000000) #5, !dbg !2936
  tail call void @BtlMove_TurnModelYaw(ptr noundef %0, float noundef 0x3FE41B2F40000000, float noundef 0x3FD3333320000000) #5, !dbg !2937
  tail call void @BtlMove_SetDirection(ptr noundef %0, i32 noundef 2) #5, !dbg !2938
  tail call void @BtlMove_Advance(ptr noundef %0, float noundef %141, float noundef 0x3FEDA12F20000000) #5, !dbg !2939
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #5, !dbg !2940
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 213) #5, !dbg !2941
  %143 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #5, !dbg !2942
  %144 = icmp eq i32 %143, 0, !dbg !2944
  br i1 %144, label %259, label %145, !dbg !2945

145:                                              ; preds = %139
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !2946
  br label %259, !dbg !2948

146:                                              ; preds = %2
  %147 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !2949
  switch i32 %147, label %259 [
    i32 412, label %226
    i32 146, label %180
    i32 91, label %180
    i32 88, label %180
    i32 73, label %180
    i32 70, label %180
    i32 67, label %154
    i32 66, label %148
    i32 69, label %148
    i32 72, label %148
    i32 87, label %148
    i32 90, label %148
    i32 145, label %148
    i32 410, label %148
  ], !dbg !2950

148:                                              ; preds = %146, %146, %146, %146, %146, %146, %146
  %149 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 67, i32 noundef 1) #5, !dbg !2951
  %150 = icmp eq i32 %149, 0, !dbg !2952
  br i1 %150, label %259, label %151, !dbg !2953

151:                                              ; preds = %148
    #dbg_value(float 0.000000e+00, !2695, !DIExpression(), !2954)
  %152 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !2955
  %153 = add nsw i32 %152, 1, !dbg !2956
    #dbg_value(i32 %153, !2702, !DIExpression(), !2954)
    #dbg_value(ptr %0, !2703, !DIExpression(), !2954)
  tail call void @BtlAnim_Request(ptr noundef %0, i32 noundef %153, float noundef 0.000000e+00) #5, !dbg !2957
  br label %259, !dbg !2958

154:                                              ; preds = %146
  %155 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 91) #5, !dbg !2959
  %156 = icmp eq i32 %155, 0, !dbg !2960
  br i1 %156, label %179, label %157, !dbg !2961

157:                                              ; preds = %154
  %158 = tail call i32 @BtlOpp_GetSeenAction(ptr noundef %0) #5, !dbg !2962
  %159 = icmp eq i32 %158, 206, !dbg !2964
  br i1 %159, label %160, label %170, !dbg !2965

160:                                              ; preds = %157
  tail call void @BtlColl_AddActionBit(ptr noundef %0, i32 noundef 52) #5, !dbg !2966
  %161 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 42, i32 noundef 1) #5, !dbg !2968
  %162 = icmp eq i32 %161, 0, !dbg !2970
  br i1 %162, label %170, label %163, !dbg !2971

163:                                              ; preds = %160
  %164 = tail call i32 @BtlObjAnim_QueryEvent(ptr noundef %6, i64 noundef 1, i32 noundef 0, i32 noundef 0) #5, !dbg !2972
  %165 = sitofp i32 %164 to float, !dbg !2974
    #dbg_value(float %165, !2676, !DIExpression(), !2736)
  %166 = tail call float @BtlAnim_GetLength(ptr noundef %0) #5, !dbg !2975
    #dbg_value(float %166, !2677, !DIExpression(), !2736)
  %167 = fadd float %165, 2.000000e+01, !dbg !2976
    #dbg_value(float %167, !2676, !DIExpression(), !2736)
  %168 = fdiv float %167, %166, !dbg !2977
    #dbg_value(float %168, !2676, !DIExpression(), !2736)
  store float %168, ptr addrspace(271) %5, align 4, !dbg !2978
  %169 = tail call float @BtlUtil_ClampF(float noundef %168, float noundef 0x3FC9999980000000, float noundef 0x3FE9999980000000) #5, !dbg !2979
  store float %169, ptr addrspace(271) %5, align 4, !dbg !2980
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 52) #5, !dbg !2981
  br label %170, !dbg !2982

170:                                              ; preds = %160, %163, %157
  %171 = tail call i32 @BtlAct_HasQueued(ptr noundef %0) #5, !dbg !2983
  %172 = icmp eq i32 %171, 0, !dbg !2984
  br i1 %172, label %179, label %173, !dbg !2985

173:                                              ; preds = %170
  %174 = load float, ptr addrspace(271) %5, align 4, !dbg !2986
  %175 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #5, !dbg !2987
  %176 = fcmp olt float %174, %175, !dbg !2988
  br i1 %176, label %177, label %179, !dbg !2989

177:                                              ; preds = %173
  %178 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #5, !dbg !2990
    #dbg_value(i32 %178, !2704, !DIExpression(), !2991)
    #dbg_value(ptr %0, !2712, !DIExpression(), !2991)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %178) #5, !dbg !2992
  br label %179, !dbg !2993

179:                                              ; preds = %170, %177, %173, %154
  tail call void @BtlAct_CancelOnOppC9(ptr noundef %0, float noundef 0x3FE3333320000000) #6, !dbg !2994
  br label %259, !dbg !2995

180:                                              ; preds = %146, %146, %146, %146, %146
  %181 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 91) #5, !dbg !2996
  %182 = icmp eq i32 %181, 0, !dbg !2997
  br i1 %182, label %183, label %184, !dbg !2998

183:                                              ; preds = %180
  tail call void @BtlAct_CancelOnOppC9(ptr noundef %0, float noundef 0x3FE3333320000000) #6, !dbg !2999
  br label %259, !dbg !3000

184:                                              ; preds = %180
    #dbg_value(i32 0, !2674, !DIExpression(), !2736)
  %185 = tail call i32 @BtlAct_GetCurrent(ptr noundef %0) #5, !dbg !3002
  switch i32 %185, label %213 [
    i32 101, label %199
    i32 95, label %186
    i32 96, label %188
    i32 97, label %190
    i32 98, label %196
    i32 100, label %197
  ], !dbg !3003

186:                                              ; preds = %184
  store i32 128, ptr %3, align 16, !dbg !3004, !DIAssignID !3006
    #dbg_assign(i32 128, !2670, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3006, ptr %3, !DIExpression(), !2736)
  %187 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !3007
  store i32 112, ptr %187, align 4, !dbg !3008, !DIAssignID !3009
    #dbg_assign(i32 112, !2670, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3009, ptr %187, !DIExpression(), !2736)
    #dbg_value(i32 2, !2674, !DIExpression(), !2736)
  br label %201, !dbg !3010

188:                                              ; preds = %184
  store i32 126, ptr %3, align 16, !dbg !3011, !DIAssignID !3012
    #dbg_assign(i32 126, !2670, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3012, ptr %3, !DIExpression(), !2736)
  %189 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !3013
  store i32 116, ptr %189, align 4, !dbg !3014, !DIAssignID !3015
    #dbg_assign(i32 116, !2670, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3015, ptr %189, !DIExpression(), !2736)
    #dbg_value(i32 2, !2674, !DIExpression(), !2736)
  br label %201, !dbg !3016

190:                                              ; preds = %184
  %191 = getelementptr inbounds nuw i8, ptr %0, i64 3448, !dbg !3017
  %192 = load float, ptr %191, align 4, !dbg !3017
  %193 = fcmp ogt float %192, 0x3FEFAE1460000000, !dbg !3019
  br i1 %193, label %194, label %213, !dbg !3020

194:                                              ; preds = %190
  store i32 115, ptr %3, align 16, !dbg !3021, !DIAssignID !3023
    #dbg_assign(i32 115, !2670, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3023, ptr %3, !DIExpression(), !2736)
  %195 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !3024
  store i32 150, ptr %195, align 4, !dbg !3025, !DIAssignID !3026
    #dbg_assign(i32 150, !2670, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3026, ptr %195, !DIExpression(), !2736)
    #dbg_value(i32 2, !2674, !DIExpression(), !2736)
  br label %201, !dbg !3027

196:                                              ; preds = %184
  store i32 130, ptr %3, align 16, !dbg !3028, !DIAssignID !3029
    #dbg_assign(i32 130, !2670, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3029, ptr %3, !DIExpression(), !2736)
    #dbg_value(i32 1, !2674, !DIExpression(), !2736)
  br label %201, !dbg !3030

197:                                              ; preds = %184
  store i32 153, ptr %3, align 16, !dbg !3031, !DIAssignID !3032
    #dbg_assign(i32 153, !2670, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3032, ptr %3, !DIExpression(), !2736)
  %198 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !3033
  store i32 133, ptr %198, align 4, !dbg !3034, !DIAssignID !3035
    #dbg_assign(i32 133, !2670, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3035, ptr %198, !DIExpression(), !2736)
    #dbg_value(i32 2, !2674, !DIExpression(), !2736)
  br label %201, !dbg !3036

199:                                              ; preds = %184
  store i32 153, ptr %3, align 16, !dbg !3037, !DIAssignID !3038
    #dbg_assign(i32 153, !2670, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3038, ptr %3, !DIExpression(), !2736)
  %200 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !3039
  store i32 132, ptr %200, align 4, !dbg !3040, !DIAssignID !3041
    #dbg_assign(i32 132, !2670, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3041, ptr %200, !DIExpression(), !2736)
    #dbg_value(i32 2, !2674, !DIExpression(), !2736)
  br label %201, !dbg !3042

201:                                              ; preds = %199, %186, %188, %194, %196, %197
  %202 = phi i64 [ 2, %197 ], [ 1, %196 ], [ 2, %194 ], [ 2, %188 ], [ 2, %186 ], [ 2, %199 ]
    #dbg_value(i64 %202, !2674, !DIExpression(), !2736)
    #dbg_value(i32 0, !2675, !DIExpression(), !2736)
  br label %206, !dbg !3043

203:                                              ; preds = %206
  %204 = add nuw nsw i64 %207, 1, !dbg !3044
    #dbg_value(i64 %204, !2675, !DIExpression(), !2736)
  %205 = icmp eq i64 %204, %202, !dbg !3046
  br i1 %205, label %213, label %206, !dbg !3047, !llvm.loop !3048

206:                                              ; preds = %201, %203
  %207 = phi i64 [ 0, %201 ], [ %204, %203 ]
    #dbg_value(i64 %207, !2675, !DIExpression(), !2736)
  %208 = getelementptr inbounds nuw i32, ptr %3, i64 %207, !dbg !3050
  %209 = load i32, ptr %208, align 4, !dbg !3050
  %210 = tail call i32 @BtlDecide_QueueAttack(ptr noundef %0, i32 noundef %209) #5, !dbg !3053
  %211 = icmp eq i32 %210, 0, !dbg !3054
    #dbg_value(i64 %207, !2675, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2736)
  br i1 %211, label %203, label %212, !dbg !3055

212:                                              ; preds = %206
  store float 0x3FD9999980000000, ptr addrspace(271) %5, align 4, !dbg !3056
  br label %213, !dbg !3058

213:                                              ; preds = %203, %184, %190, %212
  %214 = tail call i32 @BtlDecide_Attack(ptr noundef %0, i32 noundef 3) #5, !dbg !3059
  %215 = icmp eq i32 %214, 0, !dbg !3061
  br i1 %215, label %217, label %216, !dbg !3062

216:                                              ; preds = %213
  store float 0x3FE3333320000000, ptr addrspace(271) %5, align 4, !dbg !3063
  br label %217, !dbg !3065

217:                                              ; preds = %216, %213
  %218 = tail call i32 @BtlAct_HasQueued(ptr noundef %0) #5, !dbg !3066
  %219 = icmp eq i32 %218, 0, !dbg !3067
  br i1 %219, label %253, label %220, !dbg !3068

220:                                              ; preds = %217
  %221 = load float, ptr addrspace(271) %5, align 4, !dbg !3069
  %222 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #5, !dbg !3070
  %223 = fcmp olt float %221, %222, !dbg !3071
  br i1 %223, label %224, label %253, !dbg !3072

224:                                              ; preds = %220
  %225 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #5, !dbg !3073
    #dbg_value(i32 %225, !2713, !DIExpression(), !3074)
    #dbg_value(ptr %0, !2721, !DIExpression(), !3074)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %225) #5, !dbg !3075
  br label %253, !dbg !3076

226:                                              ; preds = %146
  %227 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 91) #5, !dbg !3077
  %228 = icmp eq i32 %227, 0, !dbg !3078
  br i1 %228, label %252, label %229, !dbg !3079

229:                                              ; preds = %226
  %230 = tail call float @BtlAtk_GetLaunchAngleBOf(ptr noundef %0, i32 noundef 134) #5, !dbg !3080
  %231 = fcmp uge float %230, 0x3FC6571820000000, !dbg !3081
  %232 = select i1 %231, i32 147, i32 163, !dbg !3082
    #dbg_value(i32 %232, !2722, !DIExpression(), !3083)
    #dbg_value(ptr %0, !2727, !DIExpression(), !3083)
  %233 = tail call i32 @BtlDecide_QueueAttack(ptr noundef %0, i32 noundef %232) #5, !dbg !3084
  %234 = icmp eq i32 %233, 0, !dbg !3085
  br i1 %234, label %236, label %235, !dbg !3086

235:                                              ; preds = %229
  store float 0x3FECCCCCC0000000, ptr addrspace(271) %5, align 4, !dbg !3087
  br label %236, !dbg !3089

236:                                              ; preds = %235, %229
  %237 = tail call i32 @BtlOpp_GetSeenAction(ptr noundef %0) #5, !dbg !3090
  %238 = icmp eq i32 %237, 213, !dbg !3092
  br i1 %238, label %243, label %239, !dbg !3093

239:                                              ; preds = %236
  %240 = tail call i32 @BtlDecide_Attack(ptr noundef %0, i32 noundef 3) #5, !dbg !3094
  %241 = icmp eq i32 %240, 0, !dbg !3097
  br i1 %241, label %243, label %242, !dbg !3098

242:                                              ; preds = %239
  store float 0x3FE3333320000000, ptr addrspace(271) %5, align 4, !dbg !3099
  br label %243, !dbg !3101

243:                                              ; preds = %239, %242, %236
  %244 = tail call i32 @BtlAct_HasQueued(ptr noundef %0) #5, !dbg !3102
  %245 = icmp eq i32 %244, 0, !dbg !3103
  br i1 %245, label %252, label %246, !dbg !3104

246:                                              ; preds = %243
  %247 = load float, ptr addrspace(271) %5, align 4, !dbg !3105
  %248 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #5, !dbg !3106
  %249 = fcmp olt float %247, %248, !dbg !3107
  br i1 %249, label %250, label %252, !dbg !3108

250:                                              ; preds = %246
  %251 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #5, !dbg !3109
    #dbg_value(i32 %251, !2728, !DIExpression(), !3110)
    #dbg_value(ptr %0, !2734, !DIExpression(), !3110)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %251) #5, !dbg !3111
  br label %252, !dbg !3112

252:                                              ; preds = %243, %250, %246, %226
  tail call void @BtlAct_CancelOnOppC9(ptr noundef %0, float noundef 0x3FE3333320000000) #6, !dbg !3113
  br label %259, !dbg !3114

253:                                              ; preds = %220, %224, %217
  tail call void @BtlAct_CancelOnOppC9(ptr noundef %0, float noundef 0x3FE3333320000000) #6, !dbg !2999
  %254 = icmp eq i32 %1, 3, !dbg !3115
  br i1 %254, label %255, label %259, !dbg !3116

255:                                              ; preds = %2, %253
  %256 = tail call i32 @BtlAct_GetCurrent(ptr noundef %0) #5, !dbg !3117
  %257 = icmp eq i32 %256, 102, !dbg !3120
  br i1 %257, label %258, label %259, !dbg !3121

258:                                              ; preds = %255
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 42) #5, !dbg !3122
  br label %259, !dbg !3124

259:                                              ; preds = %35, %148, %151, %146, %252, %179, %16, %183, %145, %139, %2, %255, %258, %253
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #7, !dbg !3125
  ret i32 undef, !dbg !3126
}

; Function Attrs: noimplicitfloat
declare !dbg !3127 dso_local void @BtlChar_ToggleHeldFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3128 dso_local float @BtlAnim_GetLength(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3129 dso_local float @BtlAtk_GetLaunchAngleBOf(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_Action63(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !3130 {
    #dbg_value(ptr %0, !3132, !DIExpression(), !3141)
    #dbg_value(i32 %1, !3133, !DIExpression(), !3141)
  switch i32 %1, label %21 [
    i32 0, label %3
    i32 1, label %7
    i32 2, label %15
  ], !dbg !3142

3:                                                ; preds = %2
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 147, float noundef 0x3FB9999980000000) #5, !dbg !3144
  tail call void @BtlMove_BeginRiseToOpponent(ptr noundef %0) #5, !dbg !3146
    #dbg_value(ptr %0, !562, !DIExpression(), !3147)
  %4 = tail call i32 @BtlAtk_GetVoiceKind(ptr noundef %0) #5, !dbg !3149
    #dbg_value(i32 %4, !563, !DIExpression(), !3147)
  %5 = icmp sgt i32 %4, -1, !dbg !3150
  br i1 %5, label %6, label %21, !dbg !3151

6:                                                ; preds = %3
  tail call void @BtlChar_PlayVoice(ptr noundef %0, i32 noundef %4) #5, !dbg !3152
  br label %21, !dbg !3153

7:                                                ; preds = %2
  %8 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #5, !dbg !3154
  %9 = icmp eq i32 %8, 0, !dbg !3158
  br i1 %9, label %11, label %10, !dbg !3159

10:                                               ; preds = %7
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #5, !dbg !3160
  br label %11, !dbg !3162

11:                                               ; preds = %10, %7
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 5, i32 noundef 2, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #5, !dbg !3163
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #5, !dbg !3164
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 213) #5, !dbg !3165
  %12 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #5, !dbg !3166
  %13 = icmp eq i32 %12, 0, !dbg !3168
  br i1 %13, label %21, label %14, !dbg !3169

14:                                               ; preds = %11
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !3170
  br label %21, !dbg !3172

15:                                               ; preds = %2
  %16 = tail call i32 @BtlDecide_Attack(ptr noundef %0, i32 noundef 3) #5, !dbg !3173
  %17 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #5, !dbg !3174
  %18 = fcmp ogt float %17, 0x3FECCCCCC0000000, !dbg !3175
  br i1 %18, label %19, label %21, !dbg !3176

19:                                               ; preds = %15
  %20 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #5, !dbg !3177
    #dbg_value(i32 %20, !3134, !DIExpression(), !3178)
    #dbg_value(ptr %0, !3140, !DIExpression(), !3178)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %20) #5, !dbg !3179
  br label %21, !dbg !3180

21:                                               ; preds = %14, %11, %6, %3, %2, %15, %19
  ret i32 undef, !dbg !3181
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_AttackHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !3182 {
    #dbg_value(ptr %0, !3184, !DIExpression(), !3194)
    #dbg_value(i32 %1, !3185, !DIExpression(), !3194)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 3320, !dbg !3195
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !3196
    #dbg_value(ptr addrspace(271) %4, !3186, !DIExpression(), !3194)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 984, !dbg !3197
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !3198
    #dbg_value(ptr addrspace(271) %6, !3188, !DIExpression(), !3194)
  switch i32 %1, label %119 [
    i32 0, label %7
    i32 1, label %44
    i32 2, label %118
  ], !dbg !3199

7:                                                ; preds = %2
  tail call void @BtlAct_LatchAttack(ptr noundef %0) #5, !dbg !3201
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !3203
  %9 = load i16, ptr addrspace(271) %8, align 4, !dbg !3204
  %10 = sext i16 %9 to i32, !dbg !3204
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %10, float noundef 0x3FC3333320000000) #5, !dbg !3205
  tail call void @BtlMove_BeginRiseToOpponent(ptr noundef %0) #5, !dbg !3206
  %11 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef %0) #5, !dbg !3207
    #dbg_value(ptr addrspace(271) %11, !3189, !DIExpression(), !3194)
  %12 = tail call float @BtlAtk_GetLaunchSpeed(ptr noundef %0) #5, !dbg !3208
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 152, !dbg !3209
  store float %12, ptr addrspace(271) %13, align 4, !dbg !3210
    #dbg_value(ptr %0, !562, !DIExpression(), !3211)
  %14 = tail call i32 @BtlAtk_GetVoiceKind(ptr noundef %0) #5, !dbg !3213
    #dbg_value(i32 %14, !563, !DIExpression(), !3211)
  %15 = icmp sgt i32 %14, -1, !dbg !3214
  br i1 %15, label %16, label %17, !dbg !3215

16:                                               ; preds = %7
  tail call void @BtlChar_PlayVoice(ptr noundef %0, i32 noundef %14) #5, !dbg !3216
  br label %17, !dbg !3217

17:                                               ; preds = %7, %16
  %18 = load i32, ptr addrspace(271) %4, align 4, !dbg !3218
  %19 = and i32 %18, 128, !dbg !3220
  %20 = icmp eq i32 %19, 0, !dbg !3221
  br i1 %20, label %22, label %21, !dbg !3222

21:                                               ; preds = %17
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 205) #5, !dbg !3223
  br label %22, !dbg !3225

22:                                               ; preds = %21, %17
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 10, !dbg !3226
  %24 = load i8, ptr addrspace(271) %23, align 2, !dbg !3226
  %25 = icmp sgt i8 %24, -1, !dbg !3228
  br i1 %25, label %26, label %38, !dbg !3229

26:                                               ; preds = %22
    #dbg_value(i32 0, !3190, !DIExpression(), !3194)
  %27 = tail call i32 @BtlOpp_GetSeenAction(ptr noundef %0) #5, !dbg !3230
  %28 = tail call i32 @BtlAct_IsAttackId(i32 noundef %27) #5, !dbg !3233
  %29 = icmp eq i32 %28, 0, !dbg !3234
  br i1 %29, label %35, label %30, !dbg !3235

30:                                               ; preds = %26
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 2404, !dbg !3236
  %32 = load i32, ptr %31, align 4, !dbg !3236
  %33 = tail call i32 @BtlOpp_GetSeenUnk964(ptr noundef %0) #5, !dbg !3237
  %34 = icmp slt i32 %32, %33, !dbg !3238
  br i1 %34, label %35, label %38, !dbg !3239

35:                                               ; preds = %30, %26
    #dbg_value(i32 poison, !3190, !DIExpression(), !3194)
  %36 = load i8, ptr addrspace(271) %23, align 2, !dbg !3240
  %37 = sext i8 %36 to i32, !dbg !3243
  tail call void @ChrCam_RequestCut(ptr noundef %0, i32 noundef 1, i32 noundef %37) #5, !dbg !3244
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 39) #5, !dbg !3245
  br label %38, !dbg !3246

38:                                               ; preds = %30, %35, %22
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 9, !dbg !3247
  %40 = load i8, ptr addrspace(271) %39, align 1, !dbg !3248
  %41 = add i8 %40, -1, !dbg !3249
  %42 = icmp ult i8 %41, 3, !dbg !3249
  br i1 %42, label %43, label %119, !dbg !3249

43:                                               ; preds = %38
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 13) #5, !dbg !3250
  br label %119, !dbg !3252

44:                                               ; preds = %2
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 3448, !dbg !3253
  store float 1.000000e+00, ptr %45, align 4, !dbg !3256
  %46 = load i32, ptr addrspace(271) %6, align 4, !dbg !3257
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !3259
  %48 = load i8, ptr addrspace(271) %47, align 4, !dbg !3259
  %49 = sext i8 %48 to i32, !dbg !3260
  %50 = add nsw i32 %49, -1, !dbg !3261
  %51 = icmp slt i32 %46, %50, !dbg !3262
  br i1 %51, label %52, label %66, !dbg !3263

52:                                               ; preds = %44
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 16, !dbg !3264
  %54 = load float, ptr addrspace(271) %53, align 4, !dbg !3264
  %55 = fmul float %54, 2.000000e+00, !dbg !3266
  tail call void @BtlAnim_SetStep(ptr noundef nonnull %0, float noundef %55) #5, !dbg !3267
  %56 = load i32, ptr addrspace(271) %6, align 4, !dbg !3268
  %57 = getelementptr i8, ptr addrspace(271) %4, i32 6, !dbg !3270
  %58 = getelementptr i16, ptr addrspace(271) %57, i32 %56, !dbg !3270
  %59 = load i16, ptr addrspace(271) %58, align 2, !dbg !3270
  %60 = sext i16 %59 to i32, !dbg !3270
  %61 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef nonnull %0, i32 noundef %60, float noundef 0.000000e+00, i32 noundef 0) #5, !dbg !3271
  %62 = icmp eq i32 %61, 0, !dbg !3272
  br i1 %62, label %79, label %63, !dbg !3273

63:                                               ; preds = %52
  %64 = load i32, ptr addrspace(271) %6, align 4, !dbg !3274
  %65 = add nsw i32 %64, 1, !dbg !3276
  store i32 %65, ptr addrspace(271) %6, align 4, !dbg !3277
  br label %79, !dbg !3278

66:                                               ; preds = %44
  %67 = tail call i32 @BtlAnim_Advance(ptr noundef nonnull %0, i32 noundef 0) #5, !dbg !3279
  %68 = icmp eq i32 %67, 0, !dbg !3281
  br i1 %68, label %79, label %69, !dbg !3282

69:                                               ; preds = %66
    #dbg_value(ptr %0, !791, !DIExpression(), !3283)
    #dbg_value(ptr %3, !792, !DIExpression(), !3283)
    #dbg_value(i32 11, !793, !DIExpression(), !3283)
  %70 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 92) #5, !dbg !3286
  %71 = icmp eq i32 %70, 0, !dbg !3287
  br i1 %71, label %77, label %72, !dbg !3288

72:                                               ; preds = %69
  %73 = load i32, ptr %3, align 4, !dbg !3289
  %74 = and i32 %73, 1024, !dbg !3290
  %75 = icmp eq i32 %74, 0, !dbg !3291
  %76 = select i1 %75, i32 11, i32 12, !dbg !3292
  br label %77, !dbg !3292

77:                                               ; preds = %69, %72
  %78 = phi i32 [ 11, %69 ], [ %76, %72 ], !dbg !3283
    #dbg_value(i32 %78, !793, !DIExpression(), !3283)
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef %78) #5, !dbg !3293
  br label %79, !dbg !3294

79:                                               ; preds = %66, %77, %52, %63
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 28, !dbg !3295
  %81 = load float, ptr addrspace(271) %80, align 4, !dbg !3295
  %82 = fcmp olt float %81, 0x3F1A36E2E0000000, !dbg !3297
  %83 = select i1 %82, float 0.000000e+00, float %81
    #dbg_value(float poison, !3193, !DIExpression(), !3194)
    #dbg_value(float %83, !3192, !DIExpression(), !3194)
    #dbg_value(i1 %82, !3191, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !3194)
  %84 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 91) #5, !dbg !3298
  %85 = icmp eq i32 %84, 0, !dbg !3300
  br i1 %85, label %89, label %86, !dbg !3301

86:                                               ; preds = %79
    #dbg_value(float 0.000000e+00, !3192, !DIExpression(), !3194)
  %87 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef nonnull %0) #5, !dbg !3302
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 152, !dbg !3304
  store float 0.000000e+00, ptr addrspace(271) %88, align 4, !dbg !3305
  br label %89, !dbg !3306

89:                                               ; preds = %86, %79
  %90 = phi float [ 0.000000e+00, %86 ], [ %83, %79 ], !dbg !3307
    #dbg_value(float %90, !3192, !DIExpression(), !3194)
  %91 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 92) #5, !dbg !3308
  %92 = icmp eq i32 %91, 0, !dbg !3310
  br i1 %92, label %93, label %96, !dbg !3311

93:                                               ; preds = %89
  %94 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 93) #5, !dbg !3312
  %95 = icmp eq i32 %94, 0, !dbg !3313
  br i1 %95, label %102, label %96, !dbg !3314

96:                                               ; preds = %93, %89
    #dbg_value(float 0.000000e+00, !3192, !DIExpression(), !3194)
    #dbg_value(float 0x3FEDA12F20000000, !3193, !DIExpression(), !3194)
    #dbg_value(i32 0, !3191, !DIExpression(), !3194)
  %97 = tail call i32 @BtlMove_IsBlockedByOpponent(ptr noundef nonnull %0) #5, !dbg !3315
  %98 = icmp eq i32 %97, 0, !dbg !3318
  br i1 %98, label %104, label %99, !dbg !3319

99:                                               ; preds = %96
  %100 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef nonnull %0) #5, !dbg !3320
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 152, !dbg !3322
  store float 0.000000e+00, ptr addrspace(271) %101, align 4, !dbg !3323
  br label %104, !dbg !3324

102:                                              ; preds = %93
    #dbg_value(float poison, !3193, !DIExpression(), !3194)
    #dbg_value(float %90, !3192, !DIExpression(), !3194)
    #dbg_value(i1 %82, !3191, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !3194)
  br i1 %82, label %104, label %103, !dbg !3325

103:                                              ; preds = %102
  tail call void @BtlMove_Step(ptr noundef nonnull %0, i32 noundef 2, i32 noundef 1, i32 noundef 3, float noundef %90, float noundef 1.000000e+04) #5, !dbg !3327
  br label %106, !dbg !3329

104:                                              ; preds = %96, %99, %102
  %105 = phi float [ %90, %102 ], [ 0.000000e+00, %99 ], [ 0.000000e+00, %96 ]
  tail call void @BtlMove_Step(ptr noundef nonnull %0, i32 noundef 6, i32 noundef 6, i32 noundef 3, float noundef %105, float noundef 0x3FEDA12F20000000) #5, !dbg !3330
  br label %106

106:                                              ; preds = %104, %103
  tail call void @BtlMove_ApplyGravity(ptr noundef nonnull %0) #5, !dbg !3332
  tail call void @BtlAnim_SetObjRate(ptr noundef nonnull %0, float noundef 2.000000e+00) #5, !dbg !3333
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 213) #5, !dbg !3334
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 58) #5, !dbg !3335
  %107 = load i32, ptr addrspace(271) %4, align 4, !dbg !3336
  %108 = and i32 %107, 64, !dbg !3338
  %109 = icmp eq i32 %108, 0, !dbg !3339
  br i1 %109, label %119, label %110, !dbg !3340

110:                                              ; preds = %106
  %111 = tail call i32 @BtlChar_IsFlagRaised(ptr noundef nonnull %0, i32 noundef 91) #5, !dbg !3341
  %112 = icmp eq i32 %111, 0, !dbg !3344
  br i1 %112, label %119, label %113, !dbg !3345

113:                                              ; preds = %110
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 10, !dbg !3346
  %115 = load i8, ptr addrspace(271) %114, align 2, !dbg !3346
  %116 = icmp sgt i8 %115, -1, !dbg !3349
  br i1 %116, label %117, label %119, !dbg !3350

117:                                              ; preds = %113
  tail call void @ChrCam_EndCut(ptr noundef nonnull %0) #5, !dbg !3351
  br label %119, !dbg !3353

118:                                              ; preds = %2
  tail call void @BtlAct_DecideAttackFollow(ptr noundef %0, ptr noundef nonnull %3) #5, !dbg !3354
  br label %119, !dbg !3357

119:                                              ; preds = %110, %117, %113, %106, %43, %38, %2, %118
  ret i32 undef, !dbg !3358
}

; Function Attrs: noimplicitfloat
declare !dbg !3359 dso_local void @BtlAct_LatchAttack(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3360 dso_local i32 @BtlAct_IsAttackId(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3361 dso_local i32 @BtlOpp_GetSeenUnk964(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3362 dso_local i32 @BtlChar_IsFlagRaised(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_Action67to69(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !3363 {
    #dbg_value(ptr %0, !3365, !DIExpression(), !3389)
    #dbg_value(i32 %1, !3366, !DIExpression(), !3389)
  switch i32 %1, label %40 [
    i32 0, label %3
    i32 1, label %4
    i32 2, label %29
  ], !dbg !3390

3:                                                ; preds = %2
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 247, float noundef 0x3FC3333320000000) #5, !dbg !3392
  tail call void @BtlChar_PlayVoice(ptr noundef %0, i32 noundef 5) #5, !dbg !3394
  br label %40, !dbg !3395

4:                                                ; preds = %2
  %5 = tail call i32 @BtlParam_GetKiDrain67(ptr noundef %0) #5, !dbg !3396
    #dbg_value(i32 %5, !3367, !DIExpression(), !3397)
    #dbg_value(ptr %0, !3371, !DIExpression(), !3397)
  %6 = tail call i32 @BtlMember_SpendKi(ptr noundef %0, i32 noundef %5, i32 noundef 0) #5, !dbg !3398
  %7 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #5, !dbg !3399
  %8 = icmp eq i32 %7, 0, !dbg !3401
  br i1 %8, label %17, label %9, !dbg !3402

9:                                                ; preds = %4
  %10 = tail call i32 @BtlMember_IsKiEmpty(ptr noundef %0) #5, !dbg !3403
  %11 = icmp eq i32 %10, 0, !dbg !3406
  br i1 %11, label %13, label %12, !dbg !3407

12:                                               ; preds = %9
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 56) #5, !dbg !3408
  br label %13, !dbg !3410

13:                                               ; preds = %12, %9
  %14 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 34, i32 noundef 0) #5, !dbg !3411
  %15 = icmp eq i32 %14, 0, !dbg !3413
  br i1 %15, label %17, label %16, !dbg !3414

16:                                               ; preds = %13
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #5, !dbg !3415
  br label %17, !dbg !3417

17:                                               ; preds = %13, %16, %4
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 6, i32 noundef 7, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #5, !dbg !3418
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #5, !dbg !3419
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 213) #5, !dbg !3420
  tail call void @BtlChar_SetVibration(ptr noundef %0, float noundef 0x3FE6666660000000, float noundef 0x3FB9999980000000) #5, !dbg !3421
  %18 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #5, !dbg !3422
  %19 = icmp eq i32 %18, 0, !dbg !3424
  br i1 %19, label %21, label %20, !dbg !3425

20:                                               ; preds = %17
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !3426
  br label %21, !dbg !3428

21:                                               ; preds = %20, %17
  %22 = tail call i32 @BtlAct_GetCurrent(ptr noundef %0) #5, !dbg !3429
  %23 = icmp eq i32 %22, 103, !dbg !3431
  br i1 %23, label %24, label %40, !dbg !3432

24:                                               ; preds = %21
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 2404, !dbg !3433
  %26 = load i32, ptr %25, align 4, !dbg !3433
  %27 = icmp slt i32 %26, 10, !dbg !3434
  br i1 %27, label %28, label %40, !dbg !3435

28:                                               ; preds = %24
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 78) #5, !dbg !3436
  br label %40, !dbg !3438

29:                                               ; preds = %2
  %30 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 112) #5, !dbg !3439
  %31 = icmp eq i32 %30, 0, !dbg !3440
  br i1 %31, label %40, label %32, !dbg !3441

32:                                               ; preds = %29
  %33 = tail call i32 @BtlAct_GetCurrent(ptr noundef %0) #5, !dbg !3442
  switch i32 %33, label %40 [
    i32 103, label %34
    i32 104, label %34
    i32 105, label %37
  ], !dbg !3443

34:                                               ; preds = %32, %32
  %35 = tail call i32 @BtlParam_GetUnk88(ptr noundef %0, i32 noundef 0) #5, !dbg !3444
    #dbg_value(i32 %35, !3379, !DIExpression(), !3445)
    #dbg_value(ptr %0, !3381, !DIExpression(), !3445)
  %36 = tail call i32 @BtlAct_GetChainAction(ptr noundef %0, i32 noundef %35) #5, !dbg !3446
    #dbg_value(i32 %36, !3372, !DIExpression(), !3447)
    #dbg_value(ptr %0, !3382, !DIExpression(), !3447)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %36) #5, !dbg !3448
  br label %40, !dbg !3449

37:                                               ; preds = %32
  %38 = tail call i32 @BtlParam_GetUnk88(ptr noundef %0, i32 noundef 1) #5, !dbg !3450
    #dbg_value(i32 %38, !3385, !DIExpression(), !3451)
    #dbg_value(ptr %0, !3387, !DIExpression(), !3451)
  %39 = tail call i32 @BtlAct_GetChainAction(ptr noundef %0, i32 noundef %38) #5, !dbg !3452
    #dbg_value(i32 %39, !3383, !DIExpression(), !3453)
    #dbg_value(ptr %0, !3388, !DIExpression(), !3453)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %39) #5, !dbg !3454
  br label %40, !dbg !3455

40:                                               ; preds = %28, %24, %21, %3, %2, %29, %32, %37, %34
  ret i32 undef, !dbg !3456
}

; Function Attrs: noimplicitfloat
declare !dbg !3457 dso_local i32 @BtlParam_GetKiDrain67(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3458 dso_local i32 @BtlMember_IsKiEmpty(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3459 dso_local i32 @BtlParam_GetUnk88(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3460 dso_local i32 @BtlAct_GetChainAction(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_Action6A(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !3461 {
    #dbg_value(ptr %0, !3463, !DIExpression(), !3474)
    #dbg_value(i32 %1, !3464, !DIExpression(), !3474)
  switch i32 %1, label %24 [
    i32 0, label %3
    i32 1, label %6
    i32 2, label %15
  ], !dbg !3475

3:                                                ; preds = %2
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 248, float noundef 0x3FC3333320000000) #5, !dbg !3477
  %4 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef %0) #5, !dbg !3479
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 152, !dbg !3480
  store float 0x402284BD80000000, ptr addrspace(271) %5, align 4, !dbg !3481
  br label %24, !dbg !3482

6:                                                ; preds = %2
  %7 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #5, !dbg !3484
  %8 = icmp eq i32 %7, 0, !dbg !3487
  br i1 %8, label %10, label %9, !dbg !3488

9:                                                ; preds = %6
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #5, !dbg !3489
  br label %10, !dbg !3491

10:                                               ; preds = %9, %6
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 3448, !dbg !3492
  store float 1.000000e+00, ptr %11, align 4, !dbg !3493
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 2, i32 noundef 5, i32 noundef 2, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #5, !dbg !3494
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #5, !dbg !3495
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 213) #5, !dbg !3496
  %12 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #5, !dbg !3497
  %13 = icmp eq i32 %12, 0, !dbg !3499
  br i1 %13, label %24, label %14, !dbg !3500

14:                                               ; preds = %10
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 14) #5, !dbg !3501
  br label %24, !dbg !3503

15:                                               ; preds = %2
  %16 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 91) #5, !dbg !3504
  %17 = icmp eq i32 %16, 0, !dbg !3505
  br i1 %17, label %24, label %18, !dbg !3506

18:                                               ; preds = %15
  %19 = tail call i32 @BtlDecide_QueueAttack(ptr noundef %0, i32 noundef 162) #5, !dbg !3507
  %20 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #5, !dbg !3508
  %21 = fcmp ogt float %20, 0x3FE3333320000000, !dbg !3509
  br i1 %21, label %22, label %24, !dbg !3510

22:                                               ; preds = %18
  %23 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #5, !dbg !3511
    #dbg_value(i32 %23, !3465, !DIExpression(), !3512)
    #dbg_value(ptr %0, !3473, !DIExpression(), !3512)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %23) #5, !dbg !3513
  br label %24, !dbg !3514

24:                                               ; preds = %14, %10, %3, %2, %15, %22, %18
  ret i32 undef, !dbg !3515
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAct_AttackDashHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !3516 {
    #dbg_value(ptr %0, !3518, !DIExpression(), !3541)
    #dbg_value(i32 %1, !3519, !DIExpression(), !3541)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 3320, !dbg !3542
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !3543
    #dbg_value(ptr addrspace(271) %4, !3520, !DIExpression(), !3541)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 984, !dbg !3544
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !3545
    #dbg_value(ptr addrspace(271) %6, !3521, !DIExpression(), !3541)
  switch i32 %1, label %97 [
    i32 0, label %7
    i32 1, label %29
    i32 2, label %73
    i32 3, label %96
  ], !dbg !3546

7:                                                ; preds = %2
  tail call void @BtlAct_LatchAttack(ptr noundef %0) #5, !dbg !3547
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 407, float noundef 0.000000e+00) #5, !dbg !3548
    #dbg_value(ptr %0, !562, !DIExpression(), !3549)
  %8 = tail call i32 @BtlAtk_GetVoiceKind(ptr noundef %0) #5, !dbg !3551
    #dbg_value(i32 %8, !563, !DIExpression(), !3549)
  %9 = icmp sgt i32 %8, -1, !dbg !3552
  br i1 %9, label %10, label %11, !dbg !3553

10:                                               ; preds = %7
  tail call void @BtlChar_PlayVoice(ptr noundef %0, i32 noundef %8) #5, !dbg !3554
  br label %11, !dbg !3555

11:                                               ; preds = %7, %10
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !3556
  %12 = tail call i32 @BtlParam_GetDashSound(ptr noundef %0) #5, !dbg !3557
    #dbg_value(i32 %12, !3527, !DIExpression(), !3558)
    #dbg_value(ptr %0, !3531, !DIExpression(), !3558)
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef %12) #5, !dbg !3559
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 79) #5, !dbg !3560
  %13 = load i32, ptr addrspace(271) %4, align 4, !dbg !3561
  %14 = and i32 %13, 128, !dbg !3563
  %15 = icmp eq i32 %14, 0, !dbg !3564
  br i1 %15, label %17, label %16, !dbg !3565

16:                                               ; preds = %11
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 205) #5, !dbg !3566
  br label %17, !dbg !3568

17:                                               ; preds = %16, %11
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 10, !dbg !3569
  %19 = load i8, ptr addrspace(271) %18, align 2, !dbg !3569
  %20 = icmp sgt i8 %19, -1, !dbg !3571
  br i1 %20, label %21, label %23, !dbg !3572

21:                                               ; preds = %17
  %22 = zext nneg i8 %19 to i32, !dbg !3573
  tail call void @ChrCam_RequestCut(ptr noundef %0, i32 noundef 1, i32 noundef %22) #5, !dbg !3574
  br label %23, !dbg !3576

23:                                               ; preds = %21, %17
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 9, !dbg !3577
  %25 = load i8, ptr addrspace(271) %24, align 1, !dbg !3578
  %26 = add i8 %25, -1, !dbg !3579
  %27 = icmp ult i8 %26, 3, !dbg !3579
  br i1 %27, label %28, label %97, !dbg !3579

28:                                               ; preds = %23
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 13) #5, !dbg !3580
  br label %97, !dbg !3582

29:                                               ; preds = %2
    #dbg_value(float 0.000000e+00, !3522, !DIExpression(), !3541)
    #dbg_value(float 0x3FEDA12F20000000, !3523, !DIExpression(), !3541)
    #dbg_value(float 0.000000e+00, !3524, !DIExpression(), !3541)
  %30 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !3583
  switch i32 %30, label %50 [
    i32 407, label %31
    i32 408, label %34
  ], !dbg !3584

31:                                               ; preds = %29
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #5, !dbg !3585
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 28, !dbg !3587
  %33 = load float, ptr addrspace(271) %32, align 4, !dbg !3588
    #dbg_value(float %33, !3524, !DIExpression(), !3541)
    #dbg_value(float 1.000000e+00, !3522, !DIExpression(), !3541)
    #dbg_value(float 1.000000e+04, !3523, !DIExpression(), !3541)
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 9) #5, !dbg !3589
  br label %50, !dbg !3590

34:                                               ; preds = %29
  tail call void @BtlAnim_SetDuration(ptr noundef %0, float noundef 0x3FD3333320000000) #5, !dbg !3591
  %35 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #5, !dbg !3592
  %36 = icmp eq i32 %35, 0, !dbg !3594
  br i1 %36, label %47, label %37, !dbg !3595

37:                                               ; preds = %34
    #dbg_value(ptr %0, !791, !DIExpression(), !3596)
    #dbg_value(ptr %3, !792, !DIExpression(), !3596)
    #dbg_value(i32 11, !793, !DIExpression(), !3596)
  %38 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 92) #5, !dbg !3599
  %39 = icmp eq i32 %38, 0, !dbg !3600
  br i1 %39, label %45, label %40, !dbg !3601

40:                                               ; preds = %37
  %41 = load i32, ptr %3, align 4, !dbg !3602
  %42 = and i32 %41, 1024, !dbg !3603
  %43 = icmp eq i32 %42, 0, !dbg !3604
  %44 = select i1 %43, i32 11, i32 12, !dbg !3605
  br label %45, !dbg !3605

45:                                               ; preds = %37, %40
  %46 = phi i32 [ 11, %37 ], [ %44, %40 ], !dbg !3596
    #dbg_value(i32 %46, !793, !DIExpression(), !3596)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %46) #5, !dbg !3606
  br label %47, !dbg !3607

47:                                               ; preds = %45, %34
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 63) #5, !dbg !3608
  %48 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #5, !dbg !3609
  %49 = fsub float 1.000000e+00, %48, !dbg !3610
    #dbg_value(float %49, !3522, !DIExpression(), !3541)
  br label %50, !dbg !3611

50:                                               ; preds = %29, %47, %31
  %51 = phi float [ 0.000000e+00, %29 ], [ %33, %31 ], [ 0.000000e+00, %47 ], !dbg !3612
  %52 = phi float [ 0x3FEDA12F20000000, %29 ], [ 1.000000e+04, %31 ], [ 0x3FEDA12F20000000, %47 ], !dbg !3612
  %53 = phi float [ 0.000000e+00, %29 ], [ 1.000000e+00, %31 ], [ %49, %47 ], !dbg !3612
    #dbg_value(float %53, !3522, !DIExpression(), !3541)
    #dbg_value(float %52, !3523, !DIExpression(), !3541)
    #dbg_value(float %51, !3524, !DIExpression(), !3541)
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 6, i32 noundef 3, float noundef %51, float noundef %52) #5, !dbg !3613
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #5, !dbg !3614
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 26) #5, !dbg !3615
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 213) #5, !dbg !3616
  %54 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef %0) #5, !dbg !3617
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 144, !dbg !3618
  %56 = load float, ptr addrspace(271) %55, align 4, !dbg !3619
    #dbg_value(float %56, !3525, !DIExpression(), !3541)
  %57 = fadd float %56, 0x3FE921FB40000000, !dbg !3620
    #dbg_value(float %57, !3536, !DIExpression(), !3621)
  %58 = fadd float %56, 0xBFE921FB40000000, !dbg !3622
    #dbg_value(float %58, !3538, !DIExpression(), !3621)
  %59 = tail call float @BtlOpp_GetPitchAdjusted(ptr noundef %0) #5, !dbg !3623
    #dbg_value(float %59, !3539, !DIExpression(), !3621)
  %60 = tail call float @BtlUtil_ClampF(float noundef %59, float noundef %58, float noundef %57) #5, !dbg !3624
  %61 = fmul float %53, %60, !dbg !3625
    #dbg_value(float %61, !3532, !DIExpression(), !3626)
    #dbg_value(ptr %0, !3540, !DIExpression(), !3626)
  tail call void @BtlMove_SetLeanX(ptr noundef %0, float noundef %61) #5, !dbg !3627
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 40) #5, !dbg !3628
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 58) #5, !dbg !3629
  %62 = load i32, ptr addrspace(271) %4, align 4, !dbg !3630
  %63 = and i32 %62, 64, !dbg !3632
  %64 = icmp eq i32 %63, 0, !dbg !3633
  br i1 %64, label %97, label %65, !dbg !3634

65:                                               ; preds = %50
  %66 = tail call i32 @BtlChar_IsFlagRaised(ptr noundef %0, i32 noundef 91) #5, !dbg !3635
  %67 = icmp eq i32 %66, 0, !dbg !3638
  br i1 %67, label %97, label %68, !dbg !3639

68:                                               ; preds = %65
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 10, !dbg !3640
  %70 = load i8, ptr addrspace(271) %69, align 2, !dbg !3640
  %71 = icmp sgt i8 %70, -1, !dbg !3643
  br i1 %71, label %72, label %97, !dbg !3644

72:                                               ; preds = %68
  tail call void @ChrCam_EndCut(ptr noundef %0) #5, !dbg !3645
  br label %97, !dbg !3647

73:                                               ; preds = %2
  %74 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !3648
  switch i32 %74, label %97 [
    i32 407, label %75
    i32 408, label %95
  ], !dbg !3651

75:                                               ; preds = %73
    #dbg_value(i32 0, !3526, !DIExpression(), !3541)
  %76 = load i32, ptr addrspace(271) %6, align 4, !dbg !3652
  %77 = add nsw i32 %76, 1, !dbg !3655
  store i32 %77, ptr addrspace(271) %6, align 4, !dbg !3656
  %78 = icmp slt i32 %76, 20, !dbg !3657
  br i1 %78, label %84, label %79, !dbg !3658

79:                                               ; preds = %75
    #dbg_value(i32 1, !3526, !DIExpression(), !3541)
  %80 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef %0) #5, !dbg !3659
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 152, !dbg !3661
  %82 = load float, ptr addrspace(271) %81, align 4, !dbg !3662
  %83 = fmul float %82, 5.000000e-01, !dbg !3663
  store float %83, ptr addrspace(271) %81, align 4, !dbg !3664
  br label %84, !dbg !3665

84:                                               ; preds = %79, %75
    #dbg_value(i32 poison, !3526, !DIExpression(), !3541)
  %85 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 91) #5, !dbg !3666
  %86 = icmp eq i32 %85, 0, !dbg !3668
  br i1 %86, label %87, label %90, !dbg !3669

87:                                               ; preds = %84
  %88 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 93) #5, !dbg !3670
  %89 = icmp eq i32 %88, 0, !dbg !3671
  br i1 %89, label %93, label %90, !dbg !3672

90:                                               ; preds = %84, %87
    #dbg_value(i32 1, !3526, !DIExpression(), !3541)
  %91 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef %0) #5, !dbg !3673
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 152, !dbg !3675
  store float 0.000000e+00, ptr addrspace(271) %92, align 4, !dbg !3676
  br label %94, !dbg !3677

93:                                               ; preds = %87
    #dbg_value(i32 poison, !3526, !DIExpression(), !3541)
  br i1 %78, label %97, label %94, !dbg !3679

94:                                               ; preds = %90, %93
  tail call void @BtlAnim_Request(ptr noundef %0, i32 noundef 408, float noundef 0.000000e+00) #5, !dbg !3680
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 79) #5, !dbg !3682
  br label %97, !dbg !3683

95:                                               ; preds = %73
  tail call void @BtlAct_DecideAttackFollow(ptr noundef %0, ptr noundef nonnull %3) #5, !dbg !3684
  br label %97, !dbg !3685

96:                                               ; preds = %2
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 79) #5, !dbg !3686
  br label %97, !dbg !3689

97:                                               ; preds = %93, %94, %73, %95, %65, %72, %68, %50, %28, %23, %2, %96
  ret void, !dbg !3690
}

; Function Attrs: noimplicitfloat
declare !dbg !3691 dso_local float @BtlOpp_GetPitchAdjusted(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAct_AttackVolleyDashHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !3692 {
    #dbg_value(ptr %0, !3694, !DIExpression(), !3716)
    #dbg_value(i32 %1, !3695, !DIExpression(), !3716)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 3320, !dbg !3717
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !3718
    #dbg_value(ptr addrspace(271) %4, !3696, !DIExpression(), !3716)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 988, !dbg !3719
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !3720
    #dbg_value(ptr addrspace(271) %6, !3697, !DIExpression(), !3716)
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 992, !dbg !3721
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !3722
    #dbg_value(ptr addrspace(271) %8, !3698, !DIExpression(), !3716)
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 984, !dbg !3723
  %10 = addrspacecast ptr %9 to ptr addrspace(271), !dbg !3724
    #dbg_value(ptr addrspace(271) %10, !3699, !DIExpression(), !3716)
  switch i32 %1, label %112 [
    i32 0, label %11
    i32 1, label %32
    i32 2, label %84
    i32 3, label %111
  ], !dbg !3725

11:                                               ; preds = %2
  tail call void @BtlAct_LatchAttack(ptr noundef %0) #5, !dbg !3727
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 45, float noundef 0x3FC3333320000000) #5, !dbg !3729
    #dbg_value(ptr %0, !562, !DIExpression(), !3730)
  %12 = tail call i32 @BtlAtk_GetVoiceKind(ptr noundef %0) #5, !dbg !3732
    #dbg_value(i32 %12, !563, !DIExpression(), !3730)
  %13 = icmp sgt i32 %12, -1, !dbg !3733
  br i1 %13, label %14, label %15, !dbg !3734

14:                                               ; preds = %11
  tail call void @BtlChar_PlayVoice(ptr noundef %0, i32 noundef %12) #5, !dbg !3735
  br label %15, !dbg !3736

15:                                               ; preds = %11, %14
  tail call void @BtlChar_SetVibration(ptr noundef %0, float noundef 1.000000e+00, float noundef 0x3FD3333320000000) #5, !dbg !3737
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !3738
  %16 = load i32, ptr addrspace(271) %4, align 4, !dbg !3739
  %17 = and i32 %16, 128, !dbg !3741
  %18 = icmp eq i32 %17, 0, !dbg !3742
  br i1 %18, label %20, label %19, !dbg !3743

19:                                               ; preds = %15
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 205) #5, !dbg !3744
  br label %20, !dbg !3746

20:                                               ; preds = %19, %15
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 10, !dbg !3747
  %22 = load i8, ptr addrspace(271) %21, align 2, !dbg !3747
  %23 = icmp sgt i8 %22, -1, !dbg !3749
  br i1 %23, label %24, label %26, !dbg !3750

24:                                               ; preds = %20
  %25 = zext nneg i8 %22 to i32, !dbg !3751
  tail call void @ChrCam_RequestCut(ptr noundef %0, i32 noundef 1, i32 noundef %25) #5, !dbg !3752
  br label %26, !dbg !3754

26:                                               ; preds = %24, %20
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 9, !dbg !3755
  %28 = load i8, ptr addrspace(271) %27, align 1, !dbg !3756
  %29 = add i8 %28, -1, !dbg !3757
  %30 = icmp ult i8 %29, 3, !dbg !3757
  br i1 %30, label %31, label %112, !dbg !3757

31:                                               ; preds = %26
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 13) #5, !dbg !3758
  br label %112, !dbg !3760

32:                                               ; preds = %2
    #dbg_value(float 0.000000e+00, !3700, !DIExpression(), !3716)
    #dbg_value(float 0x3FEDA12F20000000, !3701, !DIExpression(), !3716)
    #dbg_value(float 0.000000e+00, !3702, !DIExpression(), !3716)
  %33 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !3761
  switch i32 %33, label %65 [
    i32 45, label %34
    i32 25, label %36
    i32 26, label %44
  ], !dbg !3762

34:                                               ; preds = %32
  %35 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef 25, float noundef 0x3FB9999980000000, i32 noundef 0) #5, !dbg !3763
    #dbg_value(float 0.000000e+00, !3700, !DIExpression(), !3716)
  br label %65, !dbg !3764

36:                                               ; preds = %32
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #5, !dbg !3765
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 28, !dbg !3766
  %38 = load float, ptr addrspace(271) %37, align 4, !dbg !3767
    #dbg_value(float %38, !3700, !DIExpression(), !3716)
    #dbg_value(float 1.000000e+04, !3701, !DIExpression(), !3716)
    #dbg_value(float 1.000000e+00, !3702, !DIExpression(), !3716)
  %39 = tail call i32 @BtlAnim_IsNew(ptr noundef %0) #5, !dbg !3768
  %40 = icmp eq i32 %39, 0, !dbg !3769
  br i1 %40, label %43, label %41, !dbg !3770

41:                                               ; preds = %36
  %42 = tail call i32 @BtlParam_GetDashSound(ptr noundef %0) #5, !dbg !3771
    #dbg_value(i32 %42, !3705, !DIExpression(), !3772)
    #dbg_value(ptr %0, !3712, !DIExpression(), !3772)
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef %42) #5, !dbg !3773
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 79) #5, !dbg !3774
  br label %43, !dbg !3775

43:                                               ; preds = %41, %36
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 9) #5, !dbg !3776
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 4) #5, !dbg !3777
  br label %65, !dbg !3778

44:                                               ; preds = %32
  tail call void @BtlAnim_SetDuration(ptr noundef %0, float noundef 0x3FD3333320000000) #5, !dbg !3779
  %45 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #5, !dbg !3780
  %46 = icmp eq i32 %45, 0, !dbg !3782
  br i1 %46, label %57, label %47, !dbg !3783

47:                                               ; preds = %44
    #dbg_value(ptr %0, !791, !DIExpression(), !3784)
    #dbg_value(ptr %3, !792, !DIExpression(), !3784)
    #dbg_value(i32 11, !793, !DIExpression(), !3784)
  %48 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 92) #5, !dbg !3787
  %49 = icmp eq i32 %48, 0, !dbg !3788
  br i1 %49, label %55, label %50, !dbg !3789

50:                                               ; preds = %47
  %51 = load i32, ptr %3, align 4, !dbg !3790
  %52 = and i32 %51, 1024, !dbg !3791
  %53 = icmp eq i32 %52, 0, !dbg !3792
  %54 = select i1 %53, i32 11, i32 12, !dbg !3793
  br label %55, !dbg !3793

55:                                               ; preds = %47, %50
  %56 = phi i32 [ 11, %47 ], [ %54, %50 ], !dbg !3784
    #dbg_value(i32 %56, !793, !DIExpression(), !3784)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %56) #5, !dbg !3794
  br label %57, !dbg !3795

57:                                               ; preds = %55, %44
    #dbg_value(float 0.000000e+00, !3700, !DIExpression(), !3716)
  %58 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #5, !dbg !3796
  %59 = fsub float 1.000000e+00, %58, !dbg !3797
    #dbg_value(float %59, !3702, !DIExpression(), !3716)
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 79) #5, !dbg !3798
  %60 = tail call i32 @BtlMove_IsBlockedByOpponent(ptr noundef %0) #5, !dbg !3799
  %61 = icmp eq i32 %60, 0, !dbg !3801
  br i1 %61, label %65, label %62, !dbg !3802

62:                                               ; preds = %57
  %63 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef %0) #5, !dbg !3803
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 152, !dbg !3805
  store float 0.000000e+00, ptr addrspace(271) %64, align 4, !dbg !3806
  br label %65, !dbg !3807

65:                                               ; preds = %57, %62, %32, %43, %34
  %66 = phi float [ 0.000000e+00, %32 ], [ 0.000000e+00, %34 ], [ 1.000000e+00, %43 ], [ %59, %62 ], [ %59, %57 ], !dbg !3808
  %67 = phi float [ 0x3FEDA12F20000000, %32 ], [ 0x3FEDA12F20000000, %34 ], [ 1.000000e+04, %43 ], [ 0x3FEDA12F20000000, %62 ], [ 0x3FEDA12F20000000, %57 ], !dbg !3808
  %68 = phi float [ 0.000000e+00, %32 ], [ 0.000000e+00, %34 ], [ %38, %43 ], [ 0.000000e+00, %62 ], [ 0.000000e+00, %57 ], !dbg !3808
    #dbg_value(float %68, !3700, !DIExpression(), !3716)
    #dbg_value(float %67, !3701, !DIExpression(), !3716)
    #dbg_value(float %66, !3702, !DIExpression(), !3716)
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 2, i32 noundef 1, i32 noundef 3, float noundef %68, float noundef %67) #5, !dbg !3809
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #5, !dbg !3810
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 26) #5, !dbg !3811
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 213) #5, !dbg !3812
  %69 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef %0) #5, !dbg !3813
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 144, !dbg !3814
  %71 = load float, ptr addrspace(271) %70, align 4, !dbg !3814
  %72 = fmul float %66, %71, !dbg !3815
    #dbg_value(float %72, !3713, !DIExpression(), !3816)
    #dbg_value(ptr %0, !3715, !DIExpression(), !3816)
  tail call void @BtlMove_SetLeanX(ptr noundef %0, float noundef %72) #5, !dbg !3817
  %73 = load i32, ptr addrspace(271) %4, align 4, !dbg !3818
  %74 = and i32 %73, 64, !dbg !3820
  %75 = icmp eq i32 %74, 0, !dbg !3821
  br i1 %75, label %112, label %76, !dbg !3822

76:                                               ; preds = %65
  %77 = tail call i32 @BtlChar_IsFlagRaised(ptr noundef %0, i32 noundef 91) #5, !dbg !3823
  %78 = icmp eq i32 %77, 0, !dbg !3826
  br i1 %78, label %112, label %79, !dbg !3827

79:                                               ; preds = %76
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 10, !dbg !3828
  %81 = load i8, ptr addrspace(271) %80, align 2, !dbg !3828
  %82 = icmp sgt i8 %81, -1, !dbg !3831
  br i1 %82, label %83, label %112, !dbg !3832

83:                                               ; preds = %79
  tail call void @ChrCam_EndCut(ptr noundef %0) #5, !dbg !3833
  br label %112, !dbg !3835

84:                                               ; preds = %2
  %85 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !3836
  switch i32 %85, label %112 [
    i32 25, label %86
    i32 26, label %110
  ], !dbg !3839

86:                                               ; preds = %84
    #dbg_value(i32 0, !3703, !DIExpression(), !3716)
  %87 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 79) #5, !dbg !3840
  %88 = icmp eq i32 %87, 0, !dbg !3843
  br i1 %88, label %89, label %100, !dbg !3844

89:                                               ; preds = %86
  %90 = load i32, ptr addrspace(271) %6, align 4, !dbg !3845
  %91 = icmp sgt i32 %90, 0, !dbg !3848
  br i1 %91, label %92, label %96, !dbg !3849

92:                                               ; preds = %89
  %93 = add nsw i32 %90, -1, !dbg !3850
  store i32 %93, ptr addrspace(271) %6, align 4, !dbg !3853
  %94 = icmp eq i32 %90, 1, !dbg !3854
  br i1 %94, label %95, label %100, !dbg !3855

95:                                               ; preds = %92
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 79) #5, !dbg !3856
  br label %100, !dbg !3858

96:                                               ; preds = %89
  store i32 2, ptr addrspace(271) %6, align 4, !dbg !3859
  %97 = load i32, ptr addrspace(271) %8, align 4, !dbg !3861
  %98 = add nsw i32 %97, 1, !dbg !3862
  store i32 %98, ptr addrspace(271) %8, align 4, !dbg !3863
  %99 = icmp slt i32 %97, 3, !dbg !3864
    #dbg_value(i1 %99, !3704, !DIExpression(DW_OP_not, DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !3716)
    #dbg_value(i1 %99, !3703, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !3716)
  br label %100

100:                                              ; preds = %96, %95, %92, %86
  %101 = phi i1 [ true, %86 ], [ true, %95 ], [ true, %92 ], [ %99, %96 ], !dbg !3865
    #dbg_value(i32 poison, !3703, !DIExpression(), !3716)
  %102 = load i32, ptr addrspace(271) %10, align 4, !dbg !3866
  %103 = add nsw i32 %102, 1, !dbg !3868
  store i32 %103, ptr addrspace(271) %10, align 4, !dbg !3869
  %104 = icmp slt i32 %102, 23, !dbg !3870
    #dbg_value(i32 poison, !3703, !DIExpression(), !3716)
  %105 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 92) #5, !dbg !3871
  %106 = icmp eq i32 %105, 0, !dbg !3873
    #dbg_value(i32 poison, !3703, !DIExpression(), !3716)
  %107 = select i1 %106, i1 %104, i1 false, !dbg !3874
  %108 = select i1 %107, i1 %101, i1 false, !dbg !3874
  br i1 %108, label %112, label %109, !dbg !3876

109:                                              ; preds = %100
  tail call void @BtlAnim_Request(ptr noundef %0, i32 noundef 26, float noundef 0x3FC3333320000000) #5, !dbg !3877
  br label %112, !dbg !3879

110:                                              ; preds = %84
  tail call void @BtlAct_DecideAttackFollow(ptr noundef %0, ptr noundef nonnull %3) #5, !dbg !3880
  br label %112, !dbg !3881

111:                                              ; preds = %2
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 79) #5, !dbg !3882
  br label %112, !dbg !3885

112:                                              ; preds = %100, %109, %84, %110, %76, %83, %79, %65, %31, %26, %2, %111
  ret void, !dbg !3886
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_Action6Bto6F(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !3887 {
    #dbg_value(ptr %0, !3889, !DIExpression(), !3910)
    #dbg_value(i32 %1, !3890, !DIExpression(), !3910)
  switch i32 %1, label %70 [
    i32 0, label %3
    i32 1, label %18
    i32 2, label %44
  ], !dbg !3911

3:                                                ; preds = %2
    #dbg_value(i32 0, !3891, !DIExpression(), !3910)
  %4 = tail call i32 @BtlAct_GetCurrent(ptr noundef %0) #5, !dbg !3913
  %5 = add i32 %4, -107, !dbg !3915
  %6 = icmp ult i32 %5, 5, !dbg !3915
  br i1 %6, label %7, label %11, !dbg !3915

7:                                                ; preds = %3
  %8 = zext nneg i32 %5 to i64, !dbg !3915
  %9 = getelementptr inbounds nuw i32, ptr @switch.table.BtlAct_Action6Bto6F, i64 %8, !dbg !3915
  %10 = load i32, ptr %9, align 4, !dbg !3915
  br label %11, !dbg !3915

11:                                               ; preds = %7, %3
  %12 = phi i32 [ 0, %3 ], [ %10, %7 ], !dbg !3916
    #dbg_value(i32 %12, !3891, !DIExpression(), !3910)
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %12, float noundef 0x3FB9999980000000) #5, !dbg !3917
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 3432, !dbg !3918
  %14 = load i32, ptr %13, align 4, !dbg !3918
  %15 = icmp sgt i32 %14, 0, !dbg !3920
  br i1 %15, label %16, label %17, !dbg !3921

16:                                               ; preds = %11
  tail call void @ChrCam_RequestCut(ptr noundef nonnull %0, i32 noundef 1, i32 noundef 32) #5, !dbg !3922
  br label %17, !dbg !3924

17:                                               ; preds = %16, %11
  tail call void @BtlChar_SetVibration(ptr noundef nonnull %0, float noundef 1.000000e+00, float noundef 0x3FD3333320000000) #5, !dbg !3925
  br label %70, !dbg !3926

18:                                               ; preds = %2
  %19 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #5, !dbg !3928
  %20 = icmp eq i32 %19, 0, !dbg !3931
  br i1 %20, label %22, label %21, !dbg !3932

21:                                               ; preds = %18
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #5, !dbg !3933
  br label %22, !dbg !3935

22:                                               ; preds = %21, %18
    #dbg_value(float 0x402BC71C40000000, !3893, !DIExpression(), !3910)
    #dbg_value(float 1.000000e+04, !3894, !DIExpression(), !3910)
    #dbg_value(i32 1, !3892, !DIExpression(), !3910)
  %23 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 91) #5, !dbg !3936
  %24 = icmp eq i32 %23, 0, !dbg !3938
  br i1 %24, label %28, label %25, !dbg !3939

25:                                               ; preds = %22
    #dbg_value(float 0.000000e+00, !3893, !DIExpression(), !3910)
  %26 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef %0) #5, !dbg !3940
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 152, !dbg !3942
  store float 0.000000e+00, ptr addrspace(271) %27, align 4, !dbg !3943
  br label %28, !dbg !3944

28:                                               ; preds = %25, %22
  %29 = phi float [ 0.000000e+00, %25 ], [ 0x402BC71C40000000, %22 ], !dbg !3945
    #dbg_value(float %29, !3893, !DIExpression(), !3910)
  %30 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 92) #5, !dbg !3946
  %31 = icmp eq i32 %30, 0, !dbg !3948
  br i1 %31, label %32, label %35, !dbg !3949

32:                                               ; preds = %28
  %33 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 93) #5, !dbg !3950
  %34 = icmp eq i32 %33, 0, !dbg !3951
  br i1 %34, label %41, label %35, !dbg !3952

35:                                               ; preds = %32, %28
    #dbg_value(float 0.000000e+00, !3893, !DIExpression(), !3910)
    #dbg_value(float 0x3FEDA12F20000000, !3894, !DIExpression(), !3910)
    #dbg_value(i32 0, !3892, !DIExpression(), !3910)
  %36 = tail call i32 @BtlMove_IsBlockedByOpponent(ptr noundef %0) #5, !dbg !3953
  %37 = icmp eq i32 %36, 0, !dbg !3956
  br i1 %37, label %42, label %38, !dbg !3957

38:                                               ; preds = %35
  %39 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef %0) #5, !dbg !3958
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 152, !dbg !3960
  store float 0.000000e+00, ptr addrspace(271) %40, align 4, !dbg !3961
  br label %42, !dbg !3962

41:                                               ; preds = %32
    #dbg_value(i32 poison, !3892, !DIExpression(), !3910)
    #dbg_value(float %29, !3893, !DIExpression(), !3910)
    #dbg_value(float 1.000000e+04, !3894, !DIExpression(), !3910)
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 2, i32 noundef 1, i32 noundef 3, float noundef %29, float noundef 1.000000e+04) #5, !dbg !3963
  br label %43, !dbg !3966

42:                                               ; preds = %38, %35
    #dbg_value(i32 poison, !3892, !DIExpression(), !3910)
    #dbg_value(float 0.000000e+00, !3893, !DIExpression(), !3910)
    #dbg_value(float 0x3FEDA12F20000000, !3894, !DIExpression(), !3910)
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 6, i32 noundef 3, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #5, !dbg !3967
  br label %43

43:                                               ; preds = %42, %41
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #5, !dbg !3969
  tail call void @BtlAnim_SetObjRate(ptr noundef %0, float noundef 2.000000e+00) #5, !dbg !3970
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 137) #5, !dbg !3971
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 9) #5, !dbg !3972
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 213) #5, !dbg !3973
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 58) #5, !dbg !3974
  br label %70, !dbg !3975

44:                                               ; preds = %2
  %45 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 91) #5, !dbg !3976
  %46 = icmp eq i32 %45, 0, !dbg !3977
  br i1 %46, label %70, label %47, !dbg !3978

47:                                               ; preds = %44
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 61) #5, !dbg !3979
  %48 = tail call i32 @BtlOpp_GetSeenAction(ptr noundef %0) #5, !dbg !3980
  switch i32 %48, label %70 [
    i32 213, label %49
    i32 198, label %59
  ], !dbg !3981

49:                                               ; preds = %47
  %50 = tail call i32 @BtlAct_HasQueued(ptr noundef %0) #5, !dbg !3982
  %51 = icmp eq i32 %50, 0, !dbg !3984
  br i1 %51, label %52, label %54, !dbg !3985

52:                                               ; preds = %49
  %53 = tail call i32 @BtlDecide_Attack(ptr noundef %0, i32 noundef 1572864) #5, !dbg !3986
  br label %54, !dbg !3988

54:                                               ; preds = %52, %49
  %55 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #5, !dbg !3989
  %56 = fcmp ogt float %55, 0x3FE6666660000000, !dbg !3990
  br i1 %56, label %57, label %70, !dbg !3991

57:                                               ; preds = %54
  %58 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #5, !dbg !3992
    #dbg_value(i32 %58, !3895, !DIExpression(), !3993)
    #dbg_value(ptr %0, !3904, !DIExpression(), !3993)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %58) #5, !dbg !3994
  br label %70, !dbg !3995

59:                                               ; preds = %47
  %60 = tail call i32 @BtlAct_HasQueued(ptr noundef %0) #5, !dbg !3996
  %61 = icmp eq i32 %60, 0, !dbg !3998
  br i1 %61, label %62, label %65, !dbg !3999

62:                                               ; preds = %59
  %63 = tail call i32 @BtlDecide_Main(ptr noundef %0, i32 noundef 32768) #5, !dbg !4000
  %64 = tail call i32 @BtlDecide_Attack(ptr noundef %0, i32 noundef 1) #5, !dbg !4002
  br label %65, !dbg !4003

65:                                               ; preds = %62, %59
  %66 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #5, !dbg !4004
  %67 = fcmp ogt float %66, 0x3FE3333320000000, !dbg !4005
  br i1 %67, label %68, label %70, !dbg !4006

68:                                               ; preds = %65
  %69 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #5, !dbg !4007
    #dbg_value(i32 %69, !3905, !DIExpression(), !4008)
    #dbg_value(ptr %0, !3909, !DIExpression(), !4008)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %69) #5, !dbg !4009
  br label %70, !dbg !4010

70:                                               ; preds = %43, %17, %2, %44, %65, %68, %54, %57, %47
  ret i32 undef, !dbg !4011
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local range(i32 -2147483646, 2147483647) i32 @BtlActB_NextVariant(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #4 !dbg !4012 {
    #dbg_value(ptr %0, !4014, !DIExpression(), !4016)
    #dbg_value(i32 %1, !4015, !DIExpression(), !4016)
  %3 = icmp slt i32 %1, 2, !dbg !4017
  br i1 %3, label %9, label %4, !dbg !4019

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 4024, !dbg !4020
  %6 = load i32, ptr %5, align 4, !dbg !4021
  %7 = add nsw i32 %6, 1, !dbg !4022
  %8 = srem i32 %7, %1, !dbg !4023
  store i32 %8, ptr %5, align 4, !dbg !4024
  br label %9, !dbg !4025

9:                                                ; preds = %2, %4
  %10 = phi i32 [ %8, %4 ], [ 0, %2 ], !dbg !4016
  ret i32 %10, !dbg !4026
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlActB_SetReactionFlags(ptr noundef %0) local_unnamed_addr #0 !dbg !4027 {
    #dbg_value(ptr %0, !4029, !DIExpression(), !4030)
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 213) #5, !dbg !4031
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 149) #5, !dbg !4032
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 150) #5, !dbg !4033
  %2 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #5, !dbg !4034
  %3 = icmp eq i32 %2, 0, !dbg !4036
  br i1 %3, label %5, label %4, !dbg !4037

4:                                                ; preds = %1
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !4038
  br label %5, !dbg !4040

5:                                                ; preds = %4, %1
  ret void, !dbg !4041
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 210, 217) i32 @BtlActB_PickDownAnim(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !4042 {
    #dbg_value(ptr %0, !4044, !DIExpression(), !4048)
    #dbg_value(i32 %1, !4045, !DIExpression(), !4048)
  %3 = tail call i32 @BtlAct_IsAirMotion(ptr noundef %0, i32 noundef 0) #5, !dbg !4049
    #dbg_value(i32 %3, !4046, !DIExpression(), !4048)
  %4 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #5, !dbg !4050
  %5 = icmp eq i32 %4, 0, !dbg !4052
  br i1 %5, label %9, label %6, !dbg !4053

6:                                                ; preds = %2
  %7 = icmp eq i32 %3, 0, !dbg !4054
  %8 = select i1 %7, i32 215, i32 216, !dbg !4056
    #dbg_value(i32 %8, !4047, !DIExpression(), !4048)
  br label %20, !dbg !4057

9:                                                ; preds = %2
  %10 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef %0) #5, !dbg !4058
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 64, !dbg !4060
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !4061
  %13 = tail call float @Vec3_Length(ptr noundef %12) #5, !dbg !4062
  %14 = fcmp ogt float %13, 0x400638E360000000, !dbg !4063
  %15 = icmp eq i32 %3, 0, !dbg !4064
  br i1 %14, label %16, label %18, !dbg !4065

16:                                               ; preds = %9
  %17 = select i1 %15, i32 210, i32 211, !dbg !4066
    #dbg_value(i32 %17, !4047, !DIExpression(), !4048)
  br label %20, !dbg !4068

18:                                               ; preds = %9
  %19 = select i1 %15, i32 213, i32 214, !dbg !4069
    #dbg_value(i32 %19, !4047, !DIExpression(), !4048)
  br label %20

20:                                               ; preds = %16, %18, %6
  %21 = phi i32 [ %8, %6 ], [ %17, %16 ], [ %19, %18 ], !dbg !4071
    #dbg_value(i32 %21, !4047, !DIExpression(), !4048)
  ret i32 %21, !dbg !4072
}

; Function Attrs: noimplicitfloat
declare !dbg !4073 dso_local i32 @BtlAct_IsAirMotion(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4074 dso_local float @Vec3_Length(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlActB_UpdateMashRate(ptr noundef %0, ptr noundef captures(none) %1, i32 noundef %2) local_unnamed_addr #0 !dbg !4078 {
    #dbg_value(ptr %0, !4083, !DIExpression(), !4088)
    #dbg_value(ptr %1, !4084, !DIExpression(), !4088)
    #dbg_value(i32 %2, !4085, !DIExpression(), !4088)
    #dbg_value(float 1.000000e+00, !4086, !DIExpression(), !4088)
  %4 = icmp eq i32 %2, 0, !dbg !4089
  br i1 %4, label %14, label %5, !dbg !4091

5:                                                ; preds = %3
  %6 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #5, !dbg !4092
  %7 = fcmp ogt float %6, 0x3FC9999980000000, !dbg !4095
  br i1 %7, label %8, label %14, !dbg !4096

8:                                                ; preds = %5
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 4040, !dbg !4097
  %10 = load float, ptr %9, align 4, !dbg !4097
  %11 = fsub float 1.000000e+00, %10, !dbg !4099
  %12 = fmul float %11, 5.000000e-01, !dbg !4100
  %13 = fadd float %12, 5.000000e-01, !dbg !4101
    #dbg_value(float %13, !4086, !DIExpression(), !4088)
  br label %14, !dbg !4102

14:                                               ; preds = %5, %8, %3
  %15 = phi float [ %13, %8 ], [ 1.000000e+00, %5 ], [ 1.000000e+00, %3 ], !dbg !4088
    #dbg_value(float %15, !4086, !DIExpression(), !4088)
    #dbg_value(float poison, !4087, !DIExpression(), !4088)
  %16 = tail call i32 @BtlChar_IsFree(ptr noundef %0) #5, !dbg !4103
  %17 = icmp eq i32 %16, 0, !dbg !4105
  br i1 %17, label %18, label %20, !dbg !4106

18:                                               ; preds = %14
  %19 = load float, ptr %1, align 4, !dbg !4107
  br label %26, !dbg !4106

20:                                               ; preds = %14
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 231) #5, !dbg !4108
  %21 = tail call i32 @BtlInput_IsPressed(ptr noundef %0, i32 noundef 1048576) #5, !dbg !4110
  %22 = icmp eq i32 %21, 0, !dbg !4112
  %23 = load float, ptr %1, align 4, !dbg !4107
  br i1 %22, label %26, label %24, !dbg !4113

24:                                               ; preds = %20
  %25 = fadd float %15, %23, !dbg !4114
  store float %25, ptr %1, align 4, !dbg !4116
  br label %26, !dbg !4117

26:                                               ; preds = %18, %20, %24
  %27 = phi float [ %19, %18 ], [ %23, %20 ], [ %25, %24 ], !dbg !4107
  %28 = fmul float %15, 2.000000e+00, !dbg !4118
    #dbg_value(float %28, !4087, !DIExpression(), !4088)
  %29 = tail call float @BtlUtil_ClampF(float noundef %27, float noundef 1.000000e+00, float noundef 4.000000e+00) #5, !dbg !4119
  store float %29, ptr %1, align 4, !dbg !4120
  tail call void @BtlAnim_SetStep(ptr noundef %0, float noundef %29) #5, !dbg !4121
  %30 = load float, ptr %1, align 4, !dbg !4122
  %31 = tail call float @BtlUtil_ApproachF(float noundef %30, float noundef %28, float noundef 0x3FC1111100000000) #5, !dbg !4123
  store float %31, ptr %1, align 4, !dbg !4124
  ret void, !dbg !4125
}

; Function Attrs: noimplicitfloat
declare !dbg !4126 dso_local i32 @BtlChar_IsFree(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4127 dso_local i32 @BtlInput_IsPressed(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4128 dso_local float @BtlUtil_ApproachF(float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlActB_TickMemberChange(ptr noundef %0, ptr noundef captures(address_is_null) %1) local_unnamed_addr #0 !dbg !4129 {
    #dbg_value(ptr %0, !4134, !DIExpression(), !4136)
    #dbg_value(ptr %1, !4135, !DIExpression(), !4136)
  %3 = tail call i32 @Battle_GetMode() #5, !dbg !4137
  %4 = icmp eq i32 %3, 1, !dbg !4139
  br i1 %4, label %5, label %8, !dbg !4140

5:                                                ; preds = %2
  %6 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 270) #5, !dbg !4141
  %7 = icmp eq i32 %6, 0, !dbg !4142
  br i1 %7, label %27, label %8, !dbg !4143

8:                                                ; preds = %5, %2
  %9 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 3) #5, !dbg !4144
  %10 = icmp eq i32 %9, 0, !dbg !4146
  br i1 %10, label %27, label %11, !dbg !4147

11:                                               ; preds = %8
  %12 = tail call i32 @BtlChar_IsDead(ptr noundef %0) #5, !dbg !4148
  %13 = icmp eq i32 %12, 0, !dbg !4150
  br i1 %13, label %27, label %14, !dbg !4151

14:                                               ; preds = %11
  %15 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 175) #5, !dbg !4152
  %16 = icmp eq i32 %15, 0, !dbg !4154
  br i1 %16, label %17, label %27, !dbg !4155

17:                                               ; preds = %14
  %18 = tail call i32 @Port_TagBenchAlive(ptr noundef %0) #5, !dbg !4156
  %19 = icmp sgt i32 %18, 0, !dbg !4159
  br i1 %19, label %20, label %26, !dbg !4160

20:                                               ; preds = %17
  %21 = icmp eq ptr %1, null, !dbg !4161
  br i1 %21, label %27, label %22, !dbg !4164

22:                                               ; preds = %20
  %23 = load i32, ptr %1, align 4, !dbg !4165
  %24 = add nsw i32 %23, 1, !dbg !4166
  store i32 %24, ptr %1, align 4, !dbg !4167
  %25 = icmp sgt i32 %23, 29, !dbg !4168
  br i1 %25, label %27, label %26, !dbg !4169

26:                                               ; preds = %22, %17
  br label %27, !dbg !4170

27:                                               ; preds = %20, %22, %14, %11, %8, %5, %26
  %28 = phi i32 [ 0, %11 ], [ 0, %14 ], [ 0, %26 ], [ 0, %8 ], [ 0, %5 ], [ 1, %22 ], [ 1, %20 ], !dbg !4136
  ret i32 %28, !dbg !4171
}

; Function Attrs: noimplicitfloat
declare !dbg !4172 dso_local i32 @Battle_GetMode() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4175 dso_local i32 @BtlChar_IsDead(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4176 dso_local i32 @Port_TagBenchAlive(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_HitStaggerHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !4181 {
    #dbg_value(ptr %0, !4183, !DIExpression(), !4213)
    #dbg_value(i32 %1, !4184, !DIExpression(), !4213)
  switch i32 %1, label %92 [
    i32 0, label %3
    i32 1, label %53
    i32 2, label %72
    i32 3, label %90
  ], !dbg !4214

3:                                                ; preds = %2
    #dbg_value(i32 0, !4185, !DIExpression(), !4213)
  %4 = tail call i32 @BtlAct_IsAirMotion(ptr noundef %0, i32 noundef 1) #5, !dbg !4216
    #dbg_value(i32 %4, !4186, !DIExpression(), !4213)
  %5 = tail call i32 @BtlAct_GetCurrent(ptr noundef %0) #5, !dbg !4218
  switch i32 %5, label %47 [
    i32 192, label %6
    i32 193, label %14
    i32 194, label %22
    i32 195, label %25
    i32 196, label %28
    i32 197, label %31
    i32 198, label %34
    i32 199, label %42
    i32 200, label %43
    i32 201, label %44
    i32 202, label %45
    i32 189, label %46
  ], !dbg !4219

6:                                                ; preds = %3
    #dbg_value(ptr %0, !4014, !DIExpression(), !4220)
    #dbg_value(i32 4, !4015, !DIExpression(), !4220)
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 4024, !dbg !4223
  %8 = load i32, ptr %7, align 4, !dbg !4224
  %9 = add nsw i32 %8, 1, !dbg !4225
  %10 = srem i32 %9, 4, !dbg !4226
  store i32 %10, ptr %7, align 4, !dbg !4227
  %11 = icmp eq i32 %4, 0, !dbg !4228
  %12 = select i1 %11, i32 158, i32 162, !dbg !4228
  %13 = add nsw i32 %10, %12, !dbg !4229
    #dbg_value(i32 %13, !4185, !DIExpression(), !4213)
  br label %47, !dbg !4230

14:                                               ; preds = %3
    #dbg_value(ptr %0, !4014, !DIExpression(), !4231)
    #dbg_value(i32 4, !4015, !DIExpression(), !4231)
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 4024, !dbg !4233
  %16 = load i32, ptr %15, align 4, !dbg !4234
  %17 = add nsw i32 %16, 1, !dbg !4235
  %18 = srem i32 %17, 4, !dbg !4236
  store i32 %18, ptr %15, align 4, !dbg !4237
  %19 = icmp eq i32 %4, 0, !dbg !4238
  %20 = select i1 %19, i32 166, i32 170, !dbg !4238
  %21 = add nsw i32 %18, %20, !dbg !4239
    #dbg_value(i32 %21, !4185, !DIExpression(), !4213)
  br label %47, !dbg !4240

22:                                               ; preds = %3
  %23 = icmp eq i32 %4, 0, !dbg !4241
  %24 = select i1 %23, i32 179, i32 177, !dbg !4242
    #dbg_value(i32 %24, !4185, !DIExpression(), !4213)
  br label %47, !dbg !4243

25:                                               ; preds = %3
  %26 = icmp eq i32 %4, 0, !dbg !4244
  %27 = select i1 %26, i32 180, i32 177, !dbg !4245
    #dbg_value(i32 %27, !4185, !DIExpression(), !4213)
  br label %47, !dbg !4246

28:                                               ; preds = %3
  %29 = icmp eq i32 %4, 0, !dbg !4247
  %30 = select i1 %29, i32 176, i32 177, !dbg !4248
    #dbg_value(i32 %30, !4185, !DIExpression(), !4213)
  br label %47, !dbg !4249

31:                                               ; preds = %3
  %32 = icmp eq i32 %4, 0, !dbg !4250
  %33 = select i1 %32, i32 178, i32 177, !dbg !4251
    #dbg_value(i32 %33, !4185, !DIExpression(), !4213)
  br label %47, !dbg !4252

34:                                               ; preds = %3
  %35 = icmp eq i32 %4, 0, !dbg !4253
  br i1 %35, label %36, label %47, !dbg !4254

36:                                               ; preds = %34
    #dbg_value(ptr %0, !4014, !DIExpression(), !4255)
    #dbg_value(i32 2, !4015, !DIExpression(), !4255)
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 4024, !dbg !4257
  %38 = load i32, ptr %37, align 4, !dbg !4258
  %39 = add nsw i32 %38, 1, !dbg !4259
  %40 = srem i32 %39, 2, !dbg !4260
  store i32 %40, ptr %37, align 4, !dbg !4261
  %41 = add nsw i32 %40, 181, !dbg !4262
  br label %47, !dbg !4263

42:                                               ; preds = %3
    #dbg_value(i32 224, !4185, !DIExpression(), !4213)
  br label %47, !dbg !4264

43:                                               ; preds = %3
    #dbg_value(i32 225, !4185, !DIExpression(), !4213)
  br label %47, !dbg !4265

44:                                               ; preds = %3
    #dbg_value(i32 184, !4185, !DIExpression(), !4213)
  br label %47, !dbg !4266

45:                                               ; preds = %3
    #dbg_value(i32 223, !4185, !DIExpression(), !4213)
  br label %47, !dbg !4267

46:                                               ; preds = %3
    #dbg_value(i32 156, !4185, !DIExpression(), !4213)
  br label %47, !dbg !4268

47:                                               ; preds = %36, %34, %3, %46, %45, %44, %43, %42, %31, %28, %25, %22, %14, %6
  %48 = phi i32 [ 0, %3 ], [ %13, %6 ], [ %21, %14 ], [ %24, %22 ], [ %27, %25 ], [ %30, %28 ], [ %33, %31 ], [ 156, %46 ], [ 224, %42 ], [ 225, %43 ], [ 184, %44 ], [ 223, %45 ], [ %41, %36 ], [ 177, %34 ], !dbg !4269
    #dbg_value(i32 %48, !4185, !DIExpression(), !4213)
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %48, float noundef 0.000000e+00) #5, !dbg !4270
  %49 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef %0) #5, !dbg !4271
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 152, !dbg !4272
  store float 0.000000e+00, ptr addrspace(271) %50, align 4, !dbg !4273
  %51 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef %0) #5, !dbg !4274
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 156, !dbg !4275
  store float 0.000000e+00, ptr addrspace(271) %52, align 4, !dbg !4276
  br label %92, !dbg !4277

53:                                               ; preds = %2
  %54 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #5, !dbg !4278
  %55 = icmp eq i32 %54, 0, !dbg !4279
  br i1 %55, label %58, label %56, !dbg !4280

56:                                               ; preds = %53
  %57 = tail call i32 @BtlAct_GetIdleFollowUp(ptr noundef %0) #5, !dbg !4281
    #dbg_value(i32 %57, !4187, !DIExpression(), !4282)
    #dbg_value(ptr %0, !4193, !DIExpression(), !4282)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %57) #5, !dbg !4283
  br label %58, !dbg !4284

58:                                               ; preds = %56, %53
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 5, i32 noundef 2, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #5, !dbg !4285
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #5, !dbg !4286
    #dbg_value(ptr %0, !4029, !DIExpression(), !4287)
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 213) #5, !dbg !4289
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 149) #5, !dbg !4290
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 150) #5, !dbg !4291
  %59 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #5, !dbg !4292
  %60 = icmp eq i32 %59, 0, !dbg !4293
  br i1 %60, label %62, label %61, !dbg !4294

61:                                               ; preds = %58
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !4295
  br label %62, !dbg !4296

62:                                               ; preds = %58, %61
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 65) #5, !dbg !4297
  %63 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 15) #5, !dbg !4298
  %64 = icmp eq i32 %63, 0, !dbg !4300
  br i1 %64, label %92, label %65, !dbg !4301

65:                                               ; preds = %62
  %66 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef %0) #5, !dbg !4302
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 64, !dbg !4305
  %68 = addrspacecast ptr addrspace(271) %67 to ptr, !dbg !4306
  %69 = tail call float @Vec3_Length(ptr noundef %68) #5, !dbg !4307
  %70 = fcmp ogt float %69, 0x3FFDA12F20000000, !dbg !4308
  br i1 %70, label %71, label %92, !dbg !4309

71:                                               ; preds = %65
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 50) #5, !dbg !4310
  br label %92, !dbg !4312

72:                                               ; preds = %2
  %73 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 49) #5, !dbg !4313
  %74 = icmp eq i32 %73, 0, !dbg !4314
  br i1 %74, label %77, label %75, !dbg !4315

75:                                               ; preds = %72
  %76 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #5, !dbg !4316
    #dbg_value(i32 %76, !4194, !DIExpression(), !4317)
    #dbg_value(ptr %0, !4200, !DIExpression(), !4317)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %76) #5, !dbg !4318
  br label %77, !dbg !4319

77:                                               ; preds = %75, %72
  %78 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 19) #5, !dbg !4320
  %79 = icmp eq i32 %78, 0, !dbg !4321
  br i1 %79, label %85, label %80, !dbg !4322

80:                                               ; preds = %77
  %81 = tail call i32 @BtlDecide_Main(ptr noundef %0, i32 noundef 268435456) #5, !dbg !4323
  %82 = icmp eq i32 %81, 0, !dbg !4324
  br i1 %82, label %85, label %83, !dbg !4325

83:                                               ; preds = %80
  %84 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #5, !dbg !4326
    #dbg_value(i32 %84, !4201, !DIExpression(), !4327)
    #dbg_value(ptr %0, !4207, !DIExpression(), !4327)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %84) #5, !dbg !4328
  br label %85, !dbg !4329

85:                                               ; preds = %80, %83, %77
  %86 = tail call i32 @BtlDecide_Main(ptr noundef %0, i32 noundef 8650752) #5, !dbg !4330
  %87 = icmp eq i32 %86, 0, !dbg !4331
  br i1 %87, label %92, label %88, !dbg !4332

88:                                               ; preds = %85
  %89 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #5, !dbg !4333
    #dbg_value(i32 %89, !4208, !DIExpression(), !4334)
    #dbg_value(ptr %0, !4212, !DIExpression(), !4334)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %89) #5, !dbg !4335
  br label %92, !dbg !4336

90:                                               ; preds = %2
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 51) #5, !dbg !4337
  %91 = getelementptr inbounds nuw i8, ptr %0, i64 4080, !dbg !4340
  store i32 15, ptr %91, align 4, !dbg !4341
  br label %92, !dbg !4342

92:                                               ; preds = %88, %85, %65, %71, %62, %47, %2, %90
  ret i32 undef, !dbg !4343
}

; Function Attrs: noimplicitfloat
declare !dbg !4344 dso_local i32 @BtlAct_GetIdleFollowUp(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_ActionCBtoCC(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !4345 {
    #dbg_value(ptr %0, !4347, !DIExpression(), !4378)
    #dbg_value(i32 %1, !4348, !DIExpression(), !4378)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 1000, !dbg !4379
    #dbg_value(ptr addrspace(271) poison, !4349, !DIExpression(), !4378)
  switch i32 %1, label %51 [
    i32 0, label %4
    i32 1, label %17
    i32 2, label %39
    i32 3, label %49
  ], !dbg !4380

4:                                                ; preds = %2
  %5 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !4382
    #dbg_value(ptr addrspace(271) %5, !4349, !DIExpression(), !4378)
    #dbg_value(i32 0, !4350, !DIExpression(), !4378)
  %6 = tail call i32 @BtlAct_IsAirMotion(ptr noundef %0, i32 noundef 1) #5, !dbg !4383
    #dbg_value(i32 %6, !4351, !DIExpression(), !4378)
  %7 = tail call i32 @BtlAct_GetCurrent(ptr noundef %0) #5, !dbg !4385
  %8 = add i32 %7, -203, !dbg !4386
  %9 = icmp ult i32 %8, 2, !dbg !4386
  %10 = icmp eq i32 %6, 0, !dbg !4386
  %11 = select i1 %10, i32 174, i32 175, !dbg !4386
  %12 = select i1 %9, i32 %11, i32 0, !dbg !4386
    #dbg_value(i32 %12, !4350, !DIExpression(), !4378)
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %12, float noundef 0.000000e+00) #5, !dbg !4387
  %13 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef %0) #5, !dbg !4388
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 152, !dbg !4389
  store float 0.000000e+00, ptr addrspace(271) %14, align 4, !dbg !4390
  %15 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef %0) #5, !dbg !4391
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 156, !dbg !4392
  store float 0.000000e+00, ptr addrspace(271) %16, align 4, !dbg !4393
  store float 2.000000e+00, ptr addrspace(271) %5, align 4, !dbg !4394
  br label %51, !dbg !4395

17:                                               ; preds = %2
  %18 = tail call i32 @BtlAct_IsAirMotion(ptr noundef %0, i32 noundef 0) #5, !dbg !4396
    #dbg_value(i32 %18, !4352, !DIExpression(), !4378)
  %19 = tail call i32 @BtlAct_GetCurrent(ptr noundef %0) #5, !dbg !4397
  %20 = icmp eq i32 %19, 203, !dbg !4398
  %21 = zext i1 %20 to i32, !dbg !4399
    #dbg_value(i32 %21, !4355, !DIExpression(), !4400)
    #dbg_value(ptr addrspace(271) poison, !4359, !DIExpression(), !4400)
    #dbg_value(ptr %0, !4360, !DIExpression(), !4400)
  tail call void @BtlActB_UpdateMashRate(ptr noundef %0, ptr noundef nonnull %3, i32 noundef %21) #6, !dbg !4401
  %22 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #5, !dbg !4402
  %23 = icmp eq i32 %22, 0, !dbg !4403
  br i1 %23, label %26, label %24, !dbg !4404

24:                                               ; preds = %17
  %25 = tail call i32 @BtlAct_GetIdleFollowUp(ptr noundef nonnull %0) #5, !dbg !4405
    #dbg_value(i32 %25, !4361, !DIExpression(), !4406)
    #dbg_value(ptr %0, !4365, !DIExpression(), !4406)
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef %25) #5, !dbg !4407
  br label %26, !dbg !4408

26:                                               ; preds = %24, %17
  tail call void @BtlMove_Step(ptr noundef nonnull %0, i32 noundef 6, i32 noundef 5, i32 noundef 2, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #5, !dbg !4409
  tail call void @BtlMove_ApplyGravity(ptr noundef nonnull %0) #5, !dbg !4410
    #dbg_value(ptr %0, !4029, !DIExpression(), !4411)
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 213) #5, !dbg !4413
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 149) #5, !dbg !4414
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 150) #5, !dbg !4415
  %27 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 17) #5, !dbg !4416
  %28 = icmp eq i32 %27, 0, !dbg !4417
  br i1 %28, label %30, label %29, !dbg !4418

29:                                               ; preds = %26
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 14) #5, !dbg !4419
  br label %30, !dbg !4420

30:                                               ; preds = %26, %29
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 65) #5, !dbg !4421
  %31 = tail call i32 @BtlAct_GetCurrent(ptr noundef nonnull %0) #5, !dbg !4422
  %32 = icmp eq i32 %31, 204, !dbg !4424
  br i1 %32, label %33, label %51, !dbg !4425

33:                                               ; preds = %30
  %34 = tail call float @BtlAnim_GetProgress(ptr noundef nonnull %0) #5, !dbg !4426
  %35 = fsub float 1.000000e+00, %34, !dbg !4428
    #dbg_value(float %35, !4353, !DIExpression(), !4378)
    #dbg_value(float poison, !4354, !DIExpression(), !4378)
  %36 = icmp eq i32 %18, 0, !dbg !4429
  %37 = select i1 %36, float 0xBFF921FB40000000, float 0x3FE921FB40000000, !dbg !4431
  %38 = fmul float %37, %35, !dbg !4431
    #dbg_value(float %38, !4354, !DIExpression(), !4378)
  tail call void @BtlMove_SetLeanX(ptr noundef nonnull %0, float noundef %38) #5, !dbg !4432
  br label %51, !dbg !4433

39:                                               ; preds = %2
  %40 = tail call i32 @BtlDecide_Main(ptr noundef %0, i32 noundef 268435456) #5, !dbg !4434
  %41 = icmp eq i32 %40, 0, !dbg !4435
  br i1 %41, label %44, label %42, !dbg !4436

42:                                               ; preds = %39
  %43 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #5, !dbg !4437
    #dbg_value(i32 %43, !4366, !DIExpression(), !4438)
    #dbg_value(ptr %0, !4372, !DIExpression(), !4438)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %43) #5, !dbg !4439
  br label %44, !dbg !4440

44:                                               ; preds = %42, %39
  %45 = tail call i32 @BtlDecide_Main(ptr noundef %0, i32 noundef 8388608) #5, !dbg !4441
  %46 = icmp eq i32 %45, 0, !dbg !4442
  br i1 %46, label %51, label %47, !dbg !4443

47:                                               ; preds = %44
  %48 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #5, !dbg !4444
    #dbg_value(i32 %48, !4373, !DIExpression(), !4445)
    #dbg_value(ptr %0, !4377, !DIExpression(), !4445)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %48) #5, !dbg !4446
  br label %51, !dbg !4447

49:                                               ; preds = %2
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 4080, !dbg !4448
  store i32 15, ptr %50, align 4, !dbg !4451
  br label %51, !dbg !4452

51:                                               ; preds = %47, %44, %33, %30, %4, %2, %49
  ret i32 undef, !dbg !4453
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_GroundBounceHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !4454 {
    #dbg_value(ptr %0, !4456, !DIExpression(), !4468)
    #dbg_value(i32 %1, !4457, !DIExpression(), !4468)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 976, !dbg !4469
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 1000, !dbg !4470
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !4471
    #dbg_value(ptr addrspace(271) %5, !4458, !DIExpression(), !4468)
  switch i32 %1, label %85 [
    i32 0, label %6
    i32 1, label %13
    i32 2, label %37
  ], !dbg !4472

6:                                                ; preds = %2
  %7 = tail call i32 @BtlAct_IsAirMotion(ptr noundef %0, i32 noundef 1) #5, !dbg !4474
  %8 = icmp eq i32 %7, 0, !dbg !4477
  br i1 %8, label %12, label %9, !dbg !4478

9:                                                ; preds = %6
  %10 = load i32, ptr %3, align 4, !dbg !4479
  %11 = or i32 %10, 1, !dbg !4481
  store i32 %11, ptr %3, align 4, !dbg !4482
  br label %12, !dbg !4483

12:                                               ; preds = %9, %6
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 220, float noundef 0.000000e+00) #5, !dbg !4484
  store float 2.000000e+00, ptr addrspace(271) %5, align 4, !dbg !4485
  br label %85, !dbg !4486

13:                                               ; preds = %2
  tail call void @BtlActB_UpdateMashRate(ptr noundef %0, ptr noundef nonnull %4, i32 noundef 1) #6, !dbg !4488
  %14 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !4490
  switch i32 %14, label %22 [
    i32 220, label %15
    i32 221, label %17
  ], !dbg !4491

15:                                               ; preds = %13
  %16 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef nonnull %0, i32 noundef 221, float noundef 0.000000e+00, i32 noundef 0) #5, !dbg !4492
  br label %22, !dbg !4494

17:                                               ; preds = %13
  %18 = tail call i32 @BtlAnim_Advance(ptr noundef nonnull %0, i32 noundef 0) #5, !dbg !4495
  %19 = icmp eq i32 %18, 0, !dbg !4497
  br i1 %19, label %22, label %20, !dbg !4498

20:                                               ; preds = %17
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !4499
  store i32 1, ptr %21, align 4, !dbg !4501
  br label %22, !dbg !4502

22:                                               ; preds = %17, %20, %13, %15
  %23 = load i32, ptr %3, align 4, !dbg !4503
  %24 = and i32 %23, 1, !dbg !4504
  %25 = icmp eq i32 %24, 0, !dbg !4505
  %26 = select i1 %25, i32 4, i32 2, !dbg !4505
  tail call void @BtlMove_Step(ptr noundef nonnull %0, i32 noundef 6, i32 noundef 5, i32 noundef %26, float noundef 0x3FDDA12F20000000, float noundef 0x3FEDA12F20000000) #5, !dbg !4506
  tail call void @BtlMove_ApplyGravity(ptr noundef nonnull %0) #5, !dbg !4507
    #dbg_value(ptr %0, !4029, !DIExpression(), !4508)
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 213) #5, !dbg !4510
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 149) #5, !dbg !4511
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 150) #5, !dbg !4512
  %27 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 17) #5, !dbg !4513
  %28 = icmp eq i32 %27, 0, !dbg !4514
  br i1 %28, label %30, label %29, !dbg !4515

29:                                               ; preds = %22
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 14) #5, !dbg !4516
  br label %30, !dbg !4517

30:                                               ; preds = %22, %29
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 65) #5, !dbg !4518
  %31 = tail call i32 @BtlChar_IsStage4Or27() #5, !dbg !4519
  %32 = icmp eq i32 %31, 0, !dbg !4521
  br i1 %32, label %85, label %33, !dbg !4522

33:                                               ; preds = %30
  %34 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 23) #5, !dbg !4523
  %35 = icmp eq i32 %34, 0, !dbg !4526
  br i1 %35, label %85, label %36, !dbg !4527

36:                                               ; preds = %33
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 14) #5, !dbg !4528
  br label %85, !dbg !4530

37:                                               ; preds = %2
  %38 = tail call i32 @BtlDecide_Main(ptr noundef %0, i32 noundef 268435456) #5, !dbg !4531
  %39 = icmp eq i32 %38, 0, !dbg !4532
  br i1 %39, label %42, label %40, !dbg !4533

40:                                               ; preds = %37
  %41 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #5, !dbg !4534
    #dbg_value(i32 %41, !4461, !DIExpression(), !4535)
    #dbg_value(ptr %0, !4467, !DIExpression(), !4535)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %41) #5, !dbg !4536
  br label %42, !dbg !4537

42:                                               ; preds = %40, %37
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !4538
  %44 = load i32, ptr %43, align 4, !dbg !4538
  %45 = icmp eq i32 %44, 0, !dbg !4540
  br i1 %45, label %85, label %46, !dbg !4541

46:                                               ; preds = %42
    #dbg_value(i32 219, !4459, !DIExpression(), !4468)
  %47 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 14) #5, !dbg !4542
  %48 = icmp eq i32 %47, 0, !dbg !4545
  %49 = tail call i32 @BtlChar_IsFree(ptr noundef nonnull %0) #5, !dbg !4546
  %50 = icmp eq i32 %49, 0, !dbg !4546
  br i1 %48, label %53, label %51, !dbg !4547

51:                                               ; preds = %46
  %52 = select i1 %50, i32 217, i32 230, !dbg !4548
    #dbg_value(i32 %52, !4459, !DIExpression(), !4468)
  br label %83, !dbg !4550

53:                                               ; preds = %46
  br i1 %50, label %83, label %54, !dbg !4551

54:                                               ; preds = %53
  %55 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 30) #5, !dbg !4553
  %56 = icmp eq i32 %55, 0, !dbg !4556
  br i1 %56, label %57, label %83, !dbg !4557

57:                                               ; preds = %54
    #dbg_value(i32 -1, !4460, !DIExpression(), !4468)
  %58 = tail call i32 @BtlInput_IsHeld(ptr noundef nonnull %0, i32 noundef 32) #5, !dbg !4558
  %59 = icmp eq i32 %58, 0, !dbg !4561
    #dbg_value(i32 poison, !4460, !DIExpression(), !4468)
  %60 = tail call i32 @BtlInput_IsHeld(ptr noundef nonnull %0, i32 noundef 16) #5, !dbg !4562
  %61 = icmp eq i32 %60, 0, !dbg !4564
  %62 = select i1 %61, i1 %59, i1 false, !dbg !4565
  %63 = select i1 %62, i32 -1, i32 37, !dbg !4565
    #dbg_value(i32 %63, !4460, !DIExpression(), !4468)
  %64 = tail call i32 @BtlInput_IsHeld(ptr noundef nonnull %0, i32 noundef 64) #5, !dbg !4566
  %65 = icmp eq i32 %64, 0, !dbg !4568
  %66 = select i1 %65, i32 %63, i32 226, !dbg !4569
    #dbg_value(i32 %66, !4460, !DIExpression(), !4468)
  %67 = tail call i32 @BtlInput_IsHeld(ptr noundef nonnull %0, i32 noundef 128) #5, !dbg !4570
  %68 = icmp eq i32 %67, 0, !dbg !4572
  %69 = select i1 %68, i32 %66, i32 227, !dbg !4573
    #dbg_value(i32 %69, !4460, !DIExpression(), !4468)
  %70 = icmp sgt i32 %69, -1, !dbg !4574
  br i1 %70, label %71, label %83, !dbg !4576

71:                                               ; preds = %57
  %72 = load i32, ptr %3, align 4, !dbg !4577
  %73 = and i32 %72, 1, !dbg !4580
  %74 = icmp eq i32 %73, 0, !dbg !4581
  br i1 %74, label %83, label %75, !dbg !4582

75:                                               ; preds = %71
  %76 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef nonnull %0) #5, !dbg !4583
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 148, !dbg !4585
  %78 = load float, ptr addrspace(271) %77, align 4, !dbg !4585
  %79 = fadd float %78, 0x400921FB40000000, !dbg !4586
  %80 = tail call float @BtlUtil_WrapAngle(float noundef %79) #5, !dbg !4587
  %81 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef nonnull %0) #5, !dbg !4588
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 148, !dbg !4589
  store float %80, ptr addrspace(271) %82, align 4, !dbg !4590
  br label %83, !dbg !4591

83:                                               ; preds = %71, %75, %53, %57, %54, %51
  %84 = phi i32 [ %52, %51 ], [ 219, %54 ], [ 219, %53 ], [ 219, %57 ], [ %69, %75 ], [ %69, %71 ], !dbg !4592
    #dbg_value(i32 %84, !4459, !DIExpression(), !4468)
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef %84) #5, !dbg !4593
  br label %85, !dbg !4594

85:                                               ; preds = %33, %36, %30, %12, %2, %42, %83
  ret i32 undef, !dbg !4595
}

; Function Attrs: noimplicitfloat
declare !dbg !4596 dso_local i32 @BtlChar_IsStage4Or27() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4597 dso_local i32 @BtlInput_IsHeld(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4598 dso_local float @BtlUtil_WrapAngle(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_LaunchedHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !4601 {
    #dbg_value(ptr %0, !4603, !DIExpression(), !4619)
    #dbg_value(i32 %1, !4604, !DIExpression(), !4619)
  switch i32 %1, label %156 [
    i32 0, label %3
    i32 1, label %18
    i32 2, label %37
  ], !dbg !4620

3:                                                ; preds = %2
  %4 = tail call i32 @BtlAct_IsAirMotion(ptr noundef %0, i32 noundef 1) #5, !dbg !4622
  %5 = icmp eq i32 %4, 0, !dbg !4625
  br i1 %5, label %10, label %6, !dbg !4626

6:                                                ; preds = %3
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 976, !dbg !4627
  %8 = load i32, ptr %7, align 4, !dbg !4629
  %9 = or i32 %8, 1, !dbg !4630
  store i32 %9, ptr %7, align 4, !dbg !4631
  br label %10, !dbg !4632

10:                                               ; preds = %6, %3
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 218, float noundef 0.000000e+00) #5, !dbg !4633
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 4040, !dbg !4634
  %12 = load float, ptr %11, align 4, !dbg !4634
  %13 = fmul float %12, 0x3FD3333320000000, !dbg !4635
  %14 = fadd float %13, 0x3FE6666660000000, !dbg !4636
  %15 = fmul float %14, 0xC02638E360000000, !dbg !4637
  %16 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef %0) #5, !dbg !4638
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 156, !dbg !4639
  store float %15, ptr addrspace(271) %17, align 4, !dbg !4640
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !4641
  br label %156, !dbg !4642

18:                                               ; preds = %2
  tail call void @BtlMove_Fall(ptr noundef %0) #5, !dbg !4644
  %19 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !4646
  switch i32 %19, label %27 [
    i32 218, label %20
    i32 219, label %26
  ], !dbg !4647

20:                                               ; preds = %18
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #5, !dbg !4648
  %21 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef %0) #5, !dbg !4650
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 156, !dbg !4652
  %23 = load float, ptr addrspace(271) %22, align 4, !dbg !4652
  %24 = fcmp ogt float %23, 0.000000e+00, !dbg !4653
  br i1 %24, label %25, label %27, !dbg !4654

25:                                               ; preds = %20
  tail call void @BtlAnim_Request(ptr noundef %0, i32 noundef 219, float noundef 0x3FD9999980000000) #5, !dbg !4655
  br label %27, !dbg !4657

26:                                               ; preds = %18
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #5, !dbg !4658
  br label %27, !dbg !4659

27:                                               ; preds = %20, %25, %18, %26
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 976, !dbg !4660
  %29 = load i32, ptr %28, align 4, !dbg !4661
  %30 = and i32 %29, 1, !dbg !4662
  %31 = icmp eq i32 %30, 0, !dbg !4663
  %32 = select i1 %31, i32 4, i32 2, !dbg !4663
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 5, i32 noundef %32, float noundef 0x402284BD80000000, float noundef 0x3FEDA12F20000000) #5, !dbg !4664
    #dbg_value(ptr %0, !4029, !DIExpression(), !4665)
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 213) #5, !dbg !4667
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 149) #5, !dbg !4668
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 150) #5, !dbg !4669
  %33 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #5, !dbg !4670
  %34 = icmp eq i32 %33, 0, !dbg !4671
  br i1 %34, label %36, label %35, !dbg !4672

35:                                               ; preds = %27
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 14) #5, !dbg !4673
  br label %36, !dbg !4674

36:                                               ; preds = %27, %35
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 59) #5, !dbg !4675
  br label %156, !dbg !4676

37:                                               ; preds = %2
  %38 = tail call i32 @BtlDecide_Main(ptr noundef %0, i32 noundef 268435456) #5, !dbg !4677
  %39 = icmp eq i32 %38, 0, !dbg !4678
  br i1 %39, label %42, label %40, !dbg !4679

40:                                               ; preds = %37
  %41 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #5, !dbg !4680
    #dbg_value(i32 %41, !4605, !DIExpression(), !4681)
    #dbg_value(ptr %0, !4611, !DIExpression(), !4681)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %41) #5, !dbg !4682
  br label %42, !dbg !4683

42:                                               ; preds = %40, %37
  %43 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !4684
  %44 = icmp eq i32 %43, 219, !dbg !4685
  br i1 %44, label %45, label %141, !dbg !4686

45:                                               ; preds = %42
  %46 = tail call float @BtlAct_GetFramesToGround(ptr noundef %0) #5, !dbg !4687
  %47 = fcmp olt float %46, 2.000000e+00, !dbg !4689
  br i1 %47, label %51, label %48, !dbg !4690

48:                                               ; preds = %45
  %49 = tail call i32 @BtlMove_IsHeadingIntoFloor(ptr noundef %0, float noundef 0xC01921FB40000000) #5, !dbg !4691
  %50 = icmp eq i32 %49, 0, !dbg !4692
  br i1 %50, label %75, label %51, !dbg !4693

51:                                               ; preds = %48, %45
  %52 = tail call i32 @BtlChar_IsStage4Or27() #5, !dbg !4694
  %53 = icmp eq i32 %52, 0, !dbg !4697
  br i1 %53, label %57, label %54, !dbg !4698

54:                                               ; preds = %51
  %55 = tail call float @BtlAct_GetGroundY(ptr noundef %0) #5, !dbg !4699
  %56 = fcmp olt float %55, -1.000000e+01, !dbg !4700
  br i1 %56, label %57, label %70, !dbg !4701

57:                                               ; preds = %54, %51
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 220) #5, !dbg !4702
  %58 = tail call i32 @BtlChar_IsFree(ptr noundef %0) #5, !dbg !4704
  %59 = icmp eq i32 %58, 0, !dbg !4706
  br i1 %59, label %75, label %60, !dbg !4707

60:                                               ; preds = %57
  %61 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 30) #5, !dbg !4708
  %62 = icmp eq i32 %61, 0, !dbg !4709
  br i1 %62, label %63, label %75, !dbg !4710

63:                                               ; preds = %60
  %64 = tail call i32 @BtlInput_IsHeld(ptr noundef %0, i32 noundef 240) #5, !dbg !4711
  %65 = icmp eq i32 %64, 0, !dbg !4712
  br i1 %65, label %75, label %66, !dbg !4713

66:                                               ; preds = %63
  %67 = tail call i32 @BtlParam_CanFly(ptr noundef %0) #5, !dbg !4714
  %68 = icmp eq i32 %67, 0, !dbg !4717
  %69 = select i1 %68, i32 37, i32 39
  br label %73

70:                                               ; preds = %54
  %71 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 7) #5, !dbg !4718
  %72 = icmp eq i32 %71, 0, !dbg !4720
  br i1 %72, label %75, label %73, !dbg !4721

73:                                               ; preds = %70, %66
  %74 = phi i32 [ %69, %66 ], [ 220, %70 ]
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %74) #5, !dbg !4722
  br label %75, !dbg !4723

75:                                               ; preds = %73, %63, %60, %57, %70, %48
  %76 = tail call i32 @BtlMove_IsHeadingIntoWall(ptr noundef %0, float noundef 0xC01921FB40000000) #5, !dbg !4723
  %77 = icmp eq i32 %76, 0, !dbg !4725
  br i1 %77, label %119, label %78, !dbg !4726

78:                                               ; preds = %75
  %79 = tail call ptr addrspace(271) @BtlChar_GetObj(ptr noundef %0) #5, !dbg !4727
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 5728, !dbg !4730
  %81 = load ptr addrspace(271), ptr addrspace(271) %80, align 4, !dbg !4730
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 98400, !dbg !4731
  %83 = load i32, ptr addrspace(271) %82, align 4, !dbg !4731
  %84 = and i32 %83, 64, !dbg !4732
  %85 = icmp eq i32 %84, 0, !dbg !4733
  br i1 %85, label %90, label %86, !dbg !4734

86:                                               ; preds = %78
  %87 = tail call i32 @BtlChar_IsFree(ptr noundef %0) #5, !dbg !4735
  %88 = icmp eq i32 %87, 0, !dbg !4738
  %89 = select i1 %88, i32 231, i32 232
  br label %117

90:                                               ; preds = %78
  %91 = getelementptr inbounds nuw i8, ptr %0, i64 976, !dbg !4739
  %92 = load i32, ptr %91, align 4, !dbg !4741
  %93 = and i32 %92, 1, !dbg !4742
  %94 = icmp eq i32 %93, 0, !dbg !4743
  br i1 %94, label %108, label %95, !dbg !4744

95:                                               ; preds = %90
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef 220) #5, !dbg !4745
  %96 = tail call i32 @BtlChar_IsFree(ptr noundef nonnull %0) #5, !dbg !4747
  %97 = icmp eq i32 %96, 0, !dbg !4749
  br i1 %97, label %119, label %98, !dbg !4750

98:                                               ; preds = %95
  %99 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 30) #5, !dbg !4751
  %100 = icmp eq i32 %99, 0, !dbg !4752
  br i1 %100, label %101, label %119, !dbg !4753

101:                                              ; preds = %98
  %102 = tail call i32 @BtlInput_IsHeld(ptr noundef nonnull %0, i32 noundef 240) #5, !dbg !4754
  %103 = icmp eq i32 %102, 0, !dbg !4755
  br i1 %103, label %119, label %104, !dbg !4756

104:                                              ; preds = %101
  %105 = tail call i32 @BtlParam_CanFly(ptr noundef nonnull %0) #5, !dbg !4757
  %106 = icmp eq i32 %105, 0, !dbg !4760
  %107 = select i1 %106, i32 37, i32 39
  br label %117

108:                                              ; preds = %90
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef 231) #5, !dbg !4761
  %109 = tail call i32 @BtlChar_IsFree(ptr noundef nonnull %0) #5, !dbg !4763
  %110 = icmp eq i32 %109, 0, !dbg !4765
  br i1 %110, label %119, label %111, !dbg !4766

111:                                              ; preds = %108
  %112 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 30) #5, !dbg !4767
  %113 = icmp eq i32 %112, 0, !dbg !4768
  br i1 %113, label %114, label %119, !dbg !4769

114:                                              ; preds = %111
  %115 = tail call i32 @BtlInput_IsHeld(ptr noundef nonnull %0, i32 noundef 240) #5, !dbg !4770
  %116 = icmp eq i32 %115, 0, !dbg !4771
  br i1 %116, label %119, label %117, !dbg !4772

117:                                              ; preds = %114, %104, %86
  %118 = phi i32 [ %107, %104 ], [ %89, %86 ], [ 41, %114 ]
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %118) #5, !dbg !4773
  br label %119, !dbg !4774

119:                                              ; preds = %117, %108, %111, %114, %95, %98, %101, %75
  %120 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #5, !dbg !4774
  %121 = icmp eq i32 %120, 0, !dbg !4775
  br i1 %121, label %124, label %122, !dbg !4776

122:                                              ; preds = %119
  %123 = tail call i32 @BtlAct_GetDownAction(ptr noundef %0) #5, !dbg !4777
    #dbg_value(i32 %123, !4612, !DIExpression(), !4778)
    #dbg_value(ptr %0, !4618, !DIExpression(), !4778)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %123) #5, !dbg !4779
  br label %124, !dbg !4780

124:                                              ; preds = %122, %119
  %125 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 22) #5, !dbg !4781
  %126 = icmp eq i32 %125, 0, !dbg !4783
  br i1 %126, label %131, label %127, !dbg !4784

127:                                              ; preds = %124
  %128 = tail call i32 @BtlChar_IsFree(ptr noundef %0) #5, !dbg !4785
  %129 = icmp eq i32 %128, 0, !dbg !4788
  br i1 %129, label %131, label %130, !dbg !4789

130:                                              ; preds = %127
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 230) #5, !dbg !4790
  br label %131, !dbg !4792

131:                                              ; preds = %127, %130, %124
  %132 = tail call i32 @BtlChar_IsStage4Or27() #5, !dbg !4793
  %133 = icmp eq i32 %132, 0, !dbg !4795
  br i1 %133, label %141, label %134, !dbg !4796

134:                                              ; preds = %131
  %135 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 23) #5, !dbg !4797
  %136 = icmp eq i32 %135, 0, !dbg !4800
  br i1 %136, label %141, label %137, !dbg !4801

137:                                              ; preds = %134
  %138 = tail call i32 @BtlChar_IsFree(ptr noundef %0) #5, !dbg !4802
  %139 = icmp eq i32 %138, 0, !dbg !4805
  br i1 %139, label %141, label %140, !dbg !4806

140:                                              ; preds = %137
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 230) #5, !dbg !4807
  br label %141, !dbg !4809

141:                                              ; preds = %131, %137, %140, %134, %42
  %142 = getelementptr inbounds nuw i8, ptr %0, i64 2404, !dbg !4810
  %143 = load i32, ptr %142, align 4, !dbg !4810
  %144 = icmp sgt i32 %143, 8, !dbg !4812
  br i1 %144, label %145, label %156, !dbg !4813

145:                                              ; preds = %141
  %146 = tail call i32 @BtlChar_IsFree(ptr noundef nonnull %0) #5, !dbg !4814
  %147 = icmp eq i32 %146, 0, !dbg !4817
  br i1 %147, label %156, label %148, !dbg !4818

148:                                              ; preds = %145
  %149 = tail call i32 @BtlInput_TestAction(ptr noundef nonnull %0, i32 noundef 47, i32 noundef 1) #5, !dbg !4819
  %150 = icmp eq i32 %149, 0, !dbg !4822
  br i1 %150, label %152, label %151, !dbg !4823

151:                                              ; preds = %148
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef 230) #5, !dbg !4824
  br label %152, !dbg !4826

152:                                              ; preds = %151, %148
  %153 = tail call i32 @BtlInput_TestAction(ptr noundef nonnull %0, i32 noundef 48, i32 noundef 1) #5, !dbg !4827
  %154 = icmp eq i32 %153, 0, !dbg !4829
  br i1 %154, label %156, label %155, !dbg !4830

155:                                              ; preds = %152
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 14) #5, !dbg !4831
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef 104) #5, !dbg !4833
  br label %156, !dbg !4834

156:                                              ; preds = %36, %10, %2, %141, %152, %155, %145
  ret i32 undef, !dbg !4835
}

; Function Attrs: noimplicitfloat
declare !dbg !4836 dso_local float @BtlAct_GetFramesToGround(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4837 dso_local i32 @BtlMove_IsHeadingIntoFloor(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4840 dso_local float @BtlAct_GetGroundY(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4841 dso_local i32 @BtlParam_CanFly(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4842 dso_local i32 @BtlMove_IsHeadingIntoWall(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4843 dso_local i32 @BtlAct_GetDownAction(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_ActionCFtoD1(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !4844 {
    #dbg_value(ptr %0, !4846, !DIExpression(), !4869)
    #dbg_value(i32 %1, !4847, !DIExpression(), !4869)
  switch i32 %1, label %99 [
    i32 0, label %3
    i32 1, label %30
    i32 2, label %48
  ], !dbg !4870

3:                                                ; preds = %2
    #dbg_value(i32 197, !4848, !DIExpression(), !4869)
  %4 = tail call i32 @BtlAct_IsAirMotion(ptr noundef %0, i32 noundef 1) #5, !dbg !4872
    #dbg_value(i32 %4, !4849, !DIExpression(), !4869)
  %5 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef %0) #5, !dbg !4874
    #dbg_value(ptr addrspace(271) %5, !4850, !DIExpression(), !4869)
  %6 = tail call i32 @BtlAct_GetCurrent(ptr noundef %0) #5, !dbg !4875
  switch i32 %6, label %28 [
    i32 207, label %7
    i32 208, label %10
    i32 209, label %25
  ], !dbg !4876

7:                                                ; preds = %3
  %8 = icmp eq i32 %4, 0, !dbg !4877
  %9 = select i1 %8, i32 187, i32 188, !dbg !4879
    #dbg_value(i32 %9, !4848, !DIExpression(), !4869)
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !4880
  br label %28, !dbg !4881

10:                                               ; preds = %3
  %11 = icmp eq i32 %4, 0, !dbg !4882
  br i1 %11, label %24, label %12, !dbg !4884

12:                                               ; preds = %10
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 20, !dbg !4885
  %14 = load float, ptr addrspace(271) %13, align 4, !dbg !4885
  %15 = fadd float %14, 0x400921FB40000000, !dbg !4887
  %16 = tail call float @BtlUtil_WrapAngle(float noundef %15) #5, !dbg !4888
  store float %16, ptr addrspace(271) %13, align 4, !dbg !4889
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 148, !dbg !4890
  %18 = load float, ptr addrspace(271) %17, align 4, !dbg !4890
  %19 = fadd float %18, 0x400921FB40000000, !dbg !4891
  %20 = tail call float @BtlUtil_WrapAngle(float noundef %19) #5, !dbg !4892
  store float %20, ptr addrspace(271) %17, align 4, !dbg !4893
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 144, !dbg !4894
  %22 = load float, ptr addrspace(271) %21, align 4, !dbg !4894
  %23 = fneg float %22, !dbg !4895
  store float %23, ptr addrspace(271) %21, align 4, !dbg !4896
  br label %24, !dbg !4897

24:                                               ; preds = %12, %10
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !4898
  br label %28, !dbg !4899

25:                                               ; preds = %3
  %26 = icmp eq i32 %4, 0, !dbg !4900
  %27 = select i1 %26, i32 380, i32 381, !dbg !4901
    #dbg_value(i32 %27, !4848, !DIExpression(), !4869)
  br label %28, !dbg !4902

28:                                               ; preds = %3, %25, %24, %7
  %29 = phi i32 [ 197, %3 ], [ %9, %7 ], [ 197, %24 ], [ %27, %25 ], !dbg !4903
    #dbg_value(i32 %29, !4848, !DIExpression(), !4869)
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %29, float noundef 0.000000e+00) #5, !dbg !4904
  br label %99, !dbg !4905

30:                                               ; preds = %2
    #dbg_value(float 0.000000e+00, !4851, !DIExpression(), !4869)
  %31 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #5, !dbg !4906
  %32 = tail call i32 @BtlAct_GetCurrent(ptr noundef %0) #5, !dbg !4907
  %33 = add i32 %32, -207, !dbg !4908
  %34 = icmp ult i32 %33, 2, !dbg !4908
  %35 = select i1 %34, float 0x401284BD80000000, float 0.000000e+00, !dbg !4908
    #dbg_value(float %35, !4851, !DIExpression(), !4869)
    #dbg_value(float 0x3FEDA12F20000000, !4853, !DIExpression(), !4909)
    #dbg_value(float %35, !4857, !DIExpression(), !4909)
  %36 = tail call i32 @BtlAct_IsAirMotion(ptr noundef %0, i32 noundef 0) #5, !dbg !4910
  %37 = icmp eq i32 %36, 0, !dbg !4910
  %38 = select i1 %37, i32 5, i32 3, !dbg !4911
    #dbg_value(i32 %38, !4858, !DIExpression(), !4909)
    #dbg_value(ptr %0, !4859, !DIExpression(), !4909)
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 6, i32 noundef %38, float noundef %35, float noundef 0x3FEDA12F20000000) #5, !dbg !4912
  %39 = tail call float @BtlAct_GetHeight(ptr noundef %0) #5, !dbg !4913
  %40 = fcmp ogt float %39, 1.000000e+01, !dbg !4915
  br i1 %40, label %41, label %42, !dbg !4916

41:                                               ; preds = %30
  tail call void @BtlMove_BrakeVertical(ptr noundef %0) #5, !dbg !4917
  br label %43, !dbg !4919

42:                                               ; preds = %30
  tail call void @BtlMove_Fall(ptr noundef %0) #5, !dbg !4920
  br label %43

43:                                               ; preds = %42, %41
    #dbg_value(ptr %0, !4029, !DIExpression(), !4922)
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 213) #5, !dbg !4924
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 149) #5, !dbg !4925
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 150) #5, !dbg !4926
  %44 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #5, !dbg !4927
  %45 = icmp eq i32 %44, 0, !dbg !4928
  br i1 %45, label %47, label %46, !dbg !4929

46:                                               ; preds = %43
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !4930
  br label %47, !dbg !4931

47:                                               ; preds = %43, %46
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 59) #5, !dbg !4932
  br label %99, !dbg !4933

48:                                               ; preds = %2
  %49 = tail call i32 @BtlChar_IsFree(ptr noundef %0) #5, !dbg !4934
  %50 = icmp eq i32 %49, 0, !dbg !4935
  br i1 %50, label %60, label %51, !dbg !4936

51:                                               ; preds = %48
  %52 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 30) #5, !dbg !4937
  %53 = icmp eq i32 %52, 0, !dbg !4939
  br i1 %53, label %54, label %55, !dbg !4940

54:                                               ; preds = %51
  tail call void @BtlColl_AddActionBit(ptr noundef %0, i32 noundef 37) #5, !dbg !4941
  tail call void @BtlColl_AddActionBit(ptr noundef %0, i32 noundef 38) #5, !dbg !4943
  br label %55, !dbg !4944

55:                                               ; preds = %54, %51
  %56 = tail call i32 @BtlDecide_Main(ptr noundef %0, i32 noundef 268435456) #5, !dbg !4945
  %57 = icmp eq i32 %56, 0, !dbg !4946
  br i1 %57, label %60, label %58, !dbg !4947

58:                                               ; preds = %55
  %59 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #5, !dbg !4948
    #dbg_value(i32 %59, !4860, !DIExpression(), !4949)
    #dbg_value(ptr %0, !4868, !DIExpression(), !4949)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %59) #5, !dbg !4950
  br label %60, !dbg !4951

60:                                               ; preds = %55, %58, %48
  %61 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 49) #5, !dbg !4952
  %62 = icmp ne i32 %61, 0, !dbg !4953
    #dbg_value(i1 %62, !4852, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !4869)
  %63 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #5, !dbg !4954
  %64 = fcmp ogt float %63, 0x3FE6666660000000, !dbg !4956
  br i1 %64, label %65, label %69, !dbg !4957

65:                                               ; preds = %60
  %66 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 15) #5, !dbg !4958
  %67 = icmp eq i32 %66, 0, !dbg !4961
  %68 = select i1 %67, i1 true, i1 %62, !dbg !4962
    #dbg_value(i1 %68, !4852, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !4869)
  br i1 %68, label %70, label %99, !dbg !4963

69:                                               ; preds = %60
    #dbg_value(i1 %62, !4852, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !4869)
  br i1 %62, label %70, label %99, !dbg !4965

70:                                               ; preds = %65, %69
  %71 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 15) #5, !dbg !4966
  %72 = icmp eq i32 %71, 0, !dbg !4969
  br i1 %72, label %73, label %79, !dbg !4970

73:                                               ; preds = %70
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 217) #5, !dbg !4971
  %74 = tail call i32 @BtlChar_IsStage4Or27() #5, !dbg !4973
  %75 = icmp eq i32 %74, 0, !dbg !4975
  br i1 %75, label %81, label %76, !dbg !4976

76:                                               ; preds = %73
  %77 = tail call i32 @BtlChar_IsFree(ptr noundef %0) #5, !dbg !4977
  %78 = icmp eq i32 %77, 0, !dbg !4980
  br i1 %78, label %81, label %79, !dbg !4981

79:                                               ; preds = %76, %70
  %80 = phi i32 [ 219, %70 ], [ 230, %76 ]
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %80) #5, !dbg !4982
  br label %81, !dbg !4983

81:                                               ; preds = %79, %73, %76
  %82 = tail call i32 @BtlChar_IsFree(ptr noundef %0) #5, !dbg !4983
  %83 = icmp eq i32 %82, 0, !dbg !4985
  br i1 %83, label %99, label %84, !dbg !4986

84:                                               ; preds = %81
  %85 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 30) #5, !dbg !4987
  %86 = icmp eq i32 %85, 0, !dbg !4990
  br i1 %86, label %87, label %99, !dbg !4991

87:                                               ; preds = %84
  %88 = tail call i32 @BtlInput_IsHeld(ptr noundef %0, i32 noundef 16) #5, !dbg !4992
  %89 = icmp eq i32 %88, 0, !dbg !4995
  br i1 %89, label %91, label %90, !dbg !4996

90:                                               ; preds = %87
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !4997
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 38) #5, !dbg !4999
  br label %99, !dbg !5000

91:                                               ; preds = %87
  %92 = tail call i32 @BtlInput_IsHeld(ptr noundef %0, i32 noundef 32) #5, !dbg !5001
  %93 = icmp eq i32 %92, 0, !dbg !5003
  br i1 %93, label %99, label %94, !dbg !5004

94:                                               ; preds = %91
  %95 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 15) #5, !dbg !5005
  %96 = icmp eq i32 %95, 0, !dbg !5008
  br i1 %96, label %98, label %97, !dbg !5009

97:                                               ; preds = %94
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 37) #5, !dbg !5010
  br label %99, !dbg !5012

98:                                               ; preds = %94
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 230) #5, !dbg !5013
  br label %99

99:                                               ; preds = %65, %47, %28, %2, %69, %84, %91, %98, %97, %90, %81
  ret i32 undef, !dbg !5015
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_ActionD2(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !5016 {
    #dbg_value(ptr %0, !5018, !DIExpression(), !5027)
    #dbg_value(i32 %1, !5019, !DIExpression(), !5027)
  switch i32 %1, label %24 [
    i32 0, label %3
    i32 1, label %8
  ], !dbg !5028

3:                                                ; preds = %2
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 217, float noundef 0.000000e+00) #5, !dbg !5030
  %4 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef %0) #5, !dbg !5032
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 152, !dbg !5033
  store float 0.000000e+00, ptr addrspace(271) %5, align 4, !dbg !5034
  %6 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef %0) #5, !dbg !5035
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 156, !dbg !5036
  store float 0.000000e+00, ptr addrspace(271) %7, align 4, !dbg !5037
  br label %24, !dbg !5038

8:                                                ; preds = %2
  %9 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #5, !dbg !5039
  %10 = icmp eq i32 %9, 0, !dbg !5040
  br i1 %10, label %13, label %11, !dbg !5041

11:                                               ; preds = %8
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !5042
  %12 = tail call i32 @BtlAct_GetDownAction(ptr noundef %0) #5, !dbg !5043
    #dbg_value(i32 %12, !5020, !DIExpression(), !5044)
    #dbg_value(ptr %0, !5026, !DIExpression(), !5044)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %12) #5, !dbg !5045
  br label %13, !dbg !5046

13:                                               ; preds = %11, %8
  %14 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 15) #5, !dbg !5047
  %15 = icmp eq i32 %14, 0, !dbg !5049
  br i1 %15, label %16, label %20, !dbg !5050

16:                                               ; preds = %13
  %17 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #5, !dbg !5051
  %18 = fcmp ogt float %17, 0x3FD9999980000000, !dbg !5054
  br i1 %18, label %19, label %20, !dbg !5055

19:                                               ; preds = %16
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 217) #5, !dbg !5056
  br label %20, !dbg !5058

20:                                               ; preds = %16, %19, %13
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 6, i32 noundef 6, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #5, !dbg !5059
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #5, !dbg !5060
    #dbg_value(ptr %0, !4029, !DIExpression(), !5061)
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 213) #5, !dbg !5063
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 149) #5, !dbg !5064
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 150) #5, !dbg !5065
  %21 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #5, !dbg !5066
  %22 = icmp eq i32 %21, 0, !dbg !5067
  br i1 %22, label %24, label %23, !dbg !5068

23:                                               ; preds = %20
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !5069
  br label %24, !dbg !5070

24:                                               ; preds = %23, %20, %3, %2
  ret i32 undef, !dbg !5071
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_KnockBackHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !5072 {
    #dbg_value(ptr %0, !5074, !DIExpression(), !5120)
    #dbg_value(i32 %1, !5075, !DIExpression(), !5120)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 976, !dbg !5121
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 984, !dbg !5122
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !5123
    #dbg_value(ptr addrspace(271) %5, !5076, !DIExpression(), !5120)
  switch i32 %1, label %108 [
    i32 0, label %6
    i32 1, label %30
    i32 2, label %103
  ], !dbg !5124

6:                                                ; preds = %2
    #dbg_value(float 0.000000e+00, !5079, !DIExpression(), !5125)
  %7 = tail call i32 @BtlAct_IsAirMotion(ptr noundef %0, i32 noundef 1) #5, !dbg !5126
  %8 = icmp eq i32 %7, 0, !dbg !5126
  %9 = select i1 %8, i32 189, i32 192, !dbg !5127
    #dbg_value(i32 %9, !5083, !DIExpression(), !5125)
    #dbg_value(ptr %0, !5084, !DIExpression(), !5125)
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %9, float noundef 0.000000e+00) #5, !dbg !5128
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 4040, !dbg !5129
  %11 = load float, ptr %10, align 4, !dbg !5129
  %12 = fmul float %11, 1.500000e+01, !dbg !5130
  %13 = fptosi float %12 to i32, !dbg !5131
  store i32 %13, ptr addrspace(271) %5, align 4, !dbg !5132
  %14 = tail call i32 @PortStages_TournamentRecovery() #5, !dbg !5133
  %15 = icmp eq i32 %14, 0, !dbg !5135
  br i1 %15, label %23, label %16, !dbg !5136

16:                                               ; preds = %6
  %17 = load i32, ptr addrspace(271) %5, align 4, !dbg !5137
  %18 = sitofp i32 %17 to float, !dbg !5137
  %19 = tail call float @BtlMember_GetHealthRatio(ptr noundef nonnull %0) #5, !dbg !5139
  %20 = fsub float 1.000000e+00, %19, !dbg !5140
  %21 = fmul float %20, %18, !dbg !5141
  %22 = fptosi float %21 to i32, !dbg !5142
  store i32 %22, ptr addrspace(271) %5, align 4, !dbg !5143
  br label %23, !dbg !5144

23:                                               ; preds = %16, %6
  %24 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef nonnull %0) #5, !dbg !5145
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 156, !dbg !5146
  store float 0.000000e+00, ptr addrspace(271) %25, align 4, !dbg !5147
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %0, i32 noundef 14) #5, !dbg !5148
  %26 = tail call i32 @BtlAct_GetPrev(ptr noundef nonnull %0) #5, !dbg !5149
  switch i32 %26, label %108 [
    i32 184, label %27
    i32 186, label %27
  ], !dbg !5150

27:                                               ; preds = %23, %23
  %28 = load i32, ptr %3, align 4, !dbg !5151
  %29 = or i32 %28, 1, !dbg !5153
  store i32 %29, ptr %3, align 4, !dbg !5154
  br label %108, !dbg !5155

30:                                               ; preds = %2
    #dbg_value(float 0x4019ED0940000000, !5077, !DIExpression(), !5120)
  %31 = tail call i32 @PortStages_TournamentRecovery() #5, !dbg !5156
  %32 = icmp eq i32 %31, 0, !dbg !5158
  br i1 %32, label %39, label %33, !dbg !5159

33:                                               ; preds = %30
  %34 = tail call float @BtlMember_GetHealthRatio(ptr noundef %0) #5, !dbg !5160
  %35 = fsub float 1.000000e+00, %34, !dbg !5162
  %36 = fmul float %35, 5.000000e-01, !dbg !5163
  %37 = fadd float %36, 5.000000e-01, !dbg !5164
  %38 = fmul float %37, 0x4019ED0940000000, !dbg !5165
    #dbg_value(float %38, !5077, !DIExpression(), !5120)
  br label %39, !dbg !5166

39:                                               ; preds = %33, %30
  %40 = phi float [ %38, %33 ], [ 0x4019ED0940000000, %30 ], !dbg !5167
    #dbg_value(float %40, !5077, !DIExpression(), !5120)
  %41 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !5168
  switch i32 %41, label %91 [
    i32 189, label %42
    i32 192, label %42
    i32 190, label %46
    i32 193, label %46
    i32 191, label %76
    i32 194, label %76
  ], !dbg !5169

42:                                               ; preds = %39, %39
    #dbg_value(float 0.000000e+00, !5085, !DIExpression(), !5170)
  %43 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !5171
  %44 = add nsw i32 %43, 1, !dbg !5172
    #dbg_value(i32 %44, !5090, !DIExpression(), !5170)
    #dbg_value(ptr %0, !5091, !DIExpression(), !5170)
  %45 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef %44, float noundef 0.000000e+00, i32 noundef 0) #5, !dbg !5173
  br label %91, !dbg !5174

46:                                               ; preds = %39, %39
  %47 = load i32, ptr addrspace(271) %5, align 4, !dbg !5175
  %48 = icmp sgt i32 %47, 0, !dbg !5176
  br i1 %48, label %49, label %52, !dbg !5177

49:                                               ; preds = %46
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #5, !dbg !5178
  %50 = load i32, ptr addrspace(271) %5, align 4, !dbg !5180
  %51 = add nsw i32 %50, -1, !dbg !5181
  store i32 %51, ptr addrspace(271) %5, align 4, !dbg !5182
  br label %70, !dbg !5183

52:                                               ; preds = %46
    #dbg_value(float 0.000000e+00, !5092, !DIExpression(), !5184)
  %53 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !5185
  %54 = add nsw i32 %53, 1, !dbg !5186
    #dbg_value(i32 %54, !5096, !DIExpression(), !5184)
    #dbg_value(ptr %0, !5097, !DIExpression(), !5184)
  %55 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef %54, float noundef 0.000000e+00, i32 noundef 0) #5, !dbg !5187
  %56 = icmp eq i32 %55, 0, !dbg !5188
  br i1 %56, label %70, label %57, !dbg !5189

57:                                               ; preds = %52
  %58 = tail call i32 @BtlChar_IsFree(ptr noundef %0) #5, !dbg !5190
  %59 = icmp eq i32 %58, 0, !dbg !5193
  br i1 %59, label %70, label %60, !dbg !5194

60:                                               ; preds = %57
  %61 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 29) #5, !dbg !5195
  %62 = icmp eq i32 %61, 0, !dbg !5198
  br i1 %62, label %63, label %70, !dbg !5199

63:                                               ; preds = %60
  %64 = tail call i32 @BtlInput_IsHeld(ptr noundef %0, i32 noundef 240) #5, !dbg !5200
  %65 = icmp eq i32 %64, 0, !dbg !5203
  br i1 %65, label %66, label %69, !dbg !5204

66:                                               ; preds = %63
  %67 = tail call i32 @PortStages_TournamentRecovery() #5, !dbg !5205
  %68 = icmp eq i32 %67, 0, !dbg !5206
  br i1 %68, label %70, label %69, !dbg !5207

69:                                               ; preds = %66, %63
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 230) #5, !dbg !5208
  br label %70, !dbg !5210

70:                                               ; preds = %52, %60, %69, %66, %57, %49
  %71 = getelementptr inbounds nuw i8, ptr %0, i64 2404, !dbg !5211
  %72 = load i32, ptr %71, align 4, !dbg !5211
  %73 = icmp sgt i32 %72, 0, !dbg !5212
  br i1 %73, label %74, label %91, !dbg !5213

74:                                               ; preds = %70
  %75 = tail call i32 @BtlAct_IsAirMotion(ptr noundef nonnull %0, i32 noundef 0) #5, !dbg !5214
    #dbg_value(i32 %75, !5098, !DIExpression(), !5215)
    #dbg_value(ptr %0, !5102, !DIExpression(), !5215)
  tail call void @BtlMove_DeflectAtStageLimit(ptr noundef nonnull %0, i32 noundef %75) #5, !dbg !5216
  br label %91, !dbg !5217

76:                                               ; preds = %39, %39
  %77 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #5, !dbg !5218
  %78 = icmp eq i32 %77, 0, !dbg !5219
  br i1 %78, label %81, label %79, !dbg !5220

79:                                               ; preds = %76
  %80 = tail call i32 @BtlAct_GetDownAction(ptr noundef %0) #5, !dbg !5221
    #dbg_value(i32 %80, !5103, !DIExpression(), !5222)
    #dbg_value(ptr %0, !5107, !DIExpression(), !5222)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %80) #5, !dbg !5223
  tail call void @BtlCharSnd_PlayBank8(ptr noundef %0, i32 noundef 2) #5, !dbg !5224
  br label %81, !dbg !5225

81:                                               ; preds = %79, %76
  %82 = tail call float @BtlAct_GetHeight(ptr noundef %0) #5, !dbg !5226
    #dbg_value(float %82, !5078, !DIExpression(), !5120)
  %83 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !5227
  %84 = load i32, ptr %83, align 4, !dbg !5227
  %85 = tail call float @BtlCharApi_GetHeight(i32 noundef %84) #5, !dbg !5229
  %86 = fcmp olt float %85, %82, !dbg !5230
  br i1 %86, label %87, label %91, !dbg !5231

87:                                               ; preds = %81
  %88 = tail call float @BtlAnim_GetProgress(ptr noundef nonnull %0) #5, !dbg !5232
  %89 = fcmp ogt float %88, 0x3FE3333320000000, !dbg !5235
  br i1 %89, label %90, label %91, !dbg !5236

90:                                               ; preds = %87
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef 217) #5, !dbg !5237
  br label %91, !dbg !5239

91:                                               ; preds = %81, %90, %87, %70, %74, %39, %42
    #dbg_value(float 1.000000e+04, !5108, !DIExpression(), !5240)
    #dbg_value(float %40, !5110, !DIExpression(), !5240)
  %92 = tail call i32 @BtlAct_IsAirMotion(ptr noundef %0, i32 noundef 0) #5, !dbg !5241
  %93 = icmp eq i32 %92, 0, !dbg !5241
  %94 = select i1 %93, i32 5, i32 3, !dbg !5242
    #dbg_value(i32 %94, !5111, !DIExpression(), !5240)
    #dbg_value(ptr %0, !5112, !DIExpression(), !5240)
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 6, i32 noundef %94, float noundef %40, float noundef 1.000000e+04) #5, !dbg !5243
  tail call void @BtlMove_BrakeVertical(ptr noundef %0) #5, !dbg !5244
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 27) #5, !dbg !5245
    #dbg_value(ptr %0, !4029, !DIExpression(), !5246)
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 213) #5, !dbg !5248
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 149) #5, !dbg !5249
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 150) #5, !dbg !5250
  %95 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #5, !dbg !5251
  %96 = icmp eq i32 %95, 0, !dbg !5252
  br i1 %96, label %98, label %97, !dbg !5253

97:                                               ; preds = %91
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !5254
  br label %98, !dbg !5255

98:                                               ; preds = %91, %97
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 59) #5, !dbg !5256
  %99 = load i32, ptr %3, align 4, !dbg !5257
  %100 = and i32 %99, 1, !dbg !5259
  %101 = icmp eq i32 %100, 0, !dbg !5260
  br i1 %101, label %108, label %102, !dbg !5261

102:                                              ; preds = %98
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 312) #5, !dbg !5262
  br label %108, !dbg !5264

103:                                              ; preds = %2
  %104 = tail call i32 @BtlDecide_Main(ptr noundef %0, i32 noundef 268435456) #5, !dbg !5265
  %105 = icmp eq i32 %104, 0, !dbg !5266
  br i1 %105, label %108, label %106, !dbg !5267

106:                                              ; preds = %103
  %107 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #5, !dbg !5268
    #dbg_value(i32 %107, !5113, !DIExpression(), !5269)
    #dbg_value(ptr %0, !5119, !DIExpression(), !5269)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %107) #5, !dbg !5270
  br label %108, !dbg !5271

108:                                              ; preds = %102, %98, %23, %27, %2, %103, %106
  ret i32 undef, !dbg !5272
}

; Function Attrs: noimplicitfloat
declare !dbg !5273 dso_local i32 @PortStages_TournamentRecovery() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5276 dso_local float @BtlMember_GetHealthRatio(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5277 dso_local void @BtlMove_DeflectAtStageLimit(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5278 dso_local void @BtlCharSnd_PlayBank8(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5279 dso_local float @BtlCharApi_GetHeight(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_BlowAwayHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !5282 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !5373
    #dbg_assign(i1 poison, !5294, !DIExpression(), !5373, ptr %3, !DIExpression(), !5374)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !5375
    #dbg_assign(i1 poison, !5295, !DIExpression(), !5375, ptr %4, !DIExpression(), !5374)
    #dbg_value(ptr %0, !5284, !DIExpression(), !5374)
    #dbg_value(i32 %1, !5285, !DIExpression(), !5374)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 976, !dbg !5376
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 984, !dbg !5377
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !5378
    #dbg_value(ptr addrspace(271) %7, !5286, !DIExpression(), !5374)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 988, !dbg !5379
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !5380
    #dbg_value(ptr addrspace(271) %9, !5287, !DIExpression(), !5374)
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 1000, !dbg !5381
  %11 = addrspacecast ptr %10 to ptr addrspace(271), !dbg !5382
    #dbg_value(ptr addrspace(271) %11, !5288, !DIExpression(), !5374)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #7, !dbg !5383
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #7, !dbg !5384
  switch i32 %1, label %240 [
    i32 0, label %12
    i32 1, label %50
    i32 2, label %109
    i32 3, label %235
  ], !dbg !5385

12:                                               ; preds = %2
    #dbg_value(i32 0, !5289, !DIExpression(), !5374)
  %13 = tail call i32 @BtlAct_IsAirMotion(ptr noundef %0, i32 noundef 1) #5, !dbg !5387
    #dbg_value(i32 %13, !5290, !DIExpression(), !5374)
    #dbg_value(float 0.000000e+00, !5292, !DIExpression(), !5374)
  %14 = tail call i32 @BtlAct_GetPrev(ptr noundef %0) #5, !dbg !5389
  %15 = icmp eq i32 %14, 184, !dbg !5391
  %16 = select i1 %15, float 0x3FC3333320000000, float 0.000000e+00, !dbg !5392
    #dbg_value(float %16, !5292, !DIExpression(), !5374)
  %17 = tail call i32 @BtlAct_GetCurrent(ptr noundef %0) #5, !dbg !5393
  switch i32 %17, label %32 [
    i32 213, label %18
    i32 214, label %21
    i32 223, label %24
  ], !dbg !5394

18:                                               ; preds = %12
  store i32 50, ptr addrspace(271) %7, align 4, !dbg !5395
  %19 = icmp eq i32 %13, 0, !dbg !5397
  %20 = select i1 %19, i32 195, i32 196, !dbg !5398
    #dbg_value(i32 %20, !5289, !DIExpression(), !5374)
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 72) #5, !dbg !5399
  br label %27, !dbg !5400

21:                                               ; preds = %12
  store i32 15, ptr addrspace(271) %7, align 4, !dbg !5401
  %22 = icmp eq i32 %13, 0, !dbg !5402
  %23 = select i1 %22, i32 195, i32 196, !dbg !5403
    #dbg_value(i32 %23, !5289, !DIExpression(), !5374)
  br label %27, !dbg !5404

24:                                               ; preds = %12
  store i32 32, ptr addrspace(271) %7, align 4, !dbg !5405
  %25 = icmp eq i32 %13, 0, !dbg !5406
  %26 = select i1 %25, i32 198, i32 199, !dbg !5407
    #dbg_value(i32 %26, !5289, !DIExpression(), !5374)
  br label %27, !dbg !5408

27:                                               ; preds = %18, %21, %24
  %28 = phi i32 [ 8, %24 ], [ 6, %21 ], [ 3, %18 ]
  %29 = phi i32 [ %26, %24 ], [ %23, %21 ], [ %20, %18 ]
  %30 = load i32, ptr %5, align 4, !dbg !5409
  %31 = or i32 %30, %28, !dbg !5409
  store i32 %31, ptr %5, align 4, !dbg !5409
  br label %32, !dbg !5410

32:                                               ; preds = %27, %12
  %33 = phi i32 [ 0, %12 ], [ %29, %27 ], !dbg !5412
    #dbg_value(i32 %33, !5289, !DIExpression(), !5374)
  %34 = tail call i32 @PortStages_TournamentRecovery() #5, !dbg !5410
  %35 = icmp eq i32 %34, 0, !dbg !5413
  br i1 %35, label %43, label %36, !dbg !5414

36:                                               ; preds = %32
  %37 = load i32, ptr addrspace(271) %7, align 4, !dbg !5415
  %38 = sitofp i32 %37 to float, !dbg !5415
  %39 = tail call float @BtlMember_GetHealthRatio(ptr noundef %0) #5, !dbg !5417
  %40 = fsub float 1.000000e+00, %39, !dbg !5418
  %41 = fmul float %40, %38, !dbg !5419
  %42 = fptosi float %41 to i32, !dbg !5420
  store i32 %42, ptr addrspace(271) %7, align 4, !dbg !5421
  br label %43, !dbg !5422

43:                                               ; preds = %36, %32
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %33, float noundef %16) #5, !dbg !5423
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !5424
  %44 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef %0) #5, !dbg !5425
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 156, !dbg !5426
  store float 0.000000e+00, ptr addrspace(271) %45, align 4, !dbg !5427
  %46 = tail call i32 @BtlAct_GetPrev(ptr noundef %0) #5, !dbg !5428
  switch i32 %46, label %240 [
    i32 184, label %47
    i32 186, label %47
  ], !dbg !5429

47:                                               ; preds = %43, %43
  %48 = load i32, ptr %5, align 4, !dbg !5430
  %49 = or i32 %48, 1, !dbg !5432
  store i32 %49, ptr %5, align 4, !dbg !5433
  br label %240, !dbg !5434

50:                                               ; preds = %2
  %51 = tail call i32 @BtlAct_IsAirMotion(ptr noundef %0, i32 noundef 0) #5, !dbg !5435
    #dbg_value(i32 %51, !5290, !DIExpression(), !5374)
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #5, !dbg !5436
  %52 = load i32, ptr addrspace(271) %7, align 4, !dbg !5437
  %53 = add nsw i32 %52, -1, !dbg !5439
  store i32 %53, ptr addrspace(271) %7, align 4, !dbg !5440
  %54 = icmp slt i32 %52, 1, !dbg !5441
  br i1 %54, label %55, label %64, !dbg !5442

55:                                               ; preds = %50
  %56 = tail call i32 @PortStages_TournamentRecovery() #5, !dbg !5443
  %57 = icmp eq i32 %56, 0, !dbg !5446
  br i1 %57, label %61, label %58, !dbg !5447

58:                                               ; preds = %55
  %59 = tail call i32 @BtlChar_IsFree(ptr noundef %0) #5, !dbg !5448
  %60 = icmp eq i32 %59, 0, !dbg !5449
  br i1 %60, label %61, label %62, !dbg !5450

61:                                               ; preds = %58, %55
  br label %62

62:                                               ; preds = %58, %61
  %63 = phi i32 [ 217, %61 ], [ 230, %58 ]
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %63) #5, !dbg !5451
  br label %64, !dbg !5452

64:                                               ; preds = %62, %50
  %65 = getelementptr inbounds nuw i8, ptr %0, i64 2404, !dbg !5452
  %66 = load i32, ptr %65, align 4, !dbg !5452
  %67 = icmp sgt i32 %66, 0, !dbg !5453
  br i1 %67, label %68, label %70, !dbg !5454

68:                                               ; preds = %64
  %69 = tail call i32 @BtlAct_IsAirMotion(ptr noundef nonnull %0, i32 noundef 0) #5, !dbg !5455
    #dbg_value(i32 %69, !5296, !DIExpression(), !5456)
    #dbg_value(ptr %0, !5302, !DIExpression(), !5456)
  tail call void @BtlMove_DeflectAtStageLimit(ptr noundef nonnull %0, i32 noundef %69) #5, !dbg !5457
  br label %70, !dbg !5458

70:                                               ; preds = %68, %64
  %71 = icmp eq i32 %51, 0, !dbg !5459
  %72 = select i1 %71, i32 5, i32 3, !dbg !5460
    #dbg_value(i32 %72, !5289, !DIExpression(), !5374)
    #dbg_value(float 0.000000e+00, !5293, !DIExpression(), !5374)
  %73 = tail call i32 @PortStages_TournamentRecovery() #5, !dbg !5461
  %74 = icmp eq i32 %73, 0, !dbg !5463
  %75 = tail call i32 @BtlAct_GetCurrent(ptr noundef nonnull %0) #5, !dbg !5464
  br i1 %74, label %78, label %76, !dbg !5465

76:                                               ; preds = %70
  switch i32 %75, label %81 [
    i32 213, label %77
    i32 214, label %77
    i32 223, label %77
  ], !dbg !5466

77:                                               ; preds = %76, %76, %76
    #dbg_value(float 0x402284BD80000000, !5293, !DIExpression(), !5374)
  br label %81, !dbg !5468

78:                                               ; preds = %70
  switch i32 %75, label %81 [
    i32 213, label %79
    i32 214, label %80
    i32 223, label %80
  ], !dbg !5470

79:                                               ; preds = %78
    #dbg_value(float 0x402284BD80000000, !5293, !DIExpression(), !5374)
  br label %81, !dbg !5472

80:                                               ; preds = %78, %78
    #dbg_value(float 0x403284BD80000000, !5293, !DIExpression(), !5374)
  br label %81, !dbg !5474

81:                                               ; preds = %79, %80, %78, %77, %76
  %82 = phi float [ 0.000000e+00, %76 ], [ 0x402284BD80000000, %77 ], [ 0x402284BD80000000, %79 ], [ 0x403284BD80000000, %80 ], [ 0.000000e+00, %78 ], !dbg !5475
    #dbg_value(float %82, !5293, !DIExpression(), !5374)
  tail call void @BtlMove_Step(ptr noundef nonnull %0, i32 noundef 6, i32 noundef 6, i32 noundef %72, float noundef %82, float noundef 1.000000e+04) #5, !dbg !5476
  tail call void @BtlMove_ApplyGravity(ptr noundef nonnull %0) #5, !dbg !5477
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 27) #5, !dbg !5478
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 10) #5, !dbg !5479
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 42) #5, !dbg !5480
    #dbg_value(ptr %0, !4029, !DIExpression(), !5481)
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 213) #5, !dbg !5483
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 149) #5, !dbg !5484
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 150) #5, !dbg !5485
  %83 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 17) #5, !dbg !5486
  %84 = icmp eq i32 %83, 0, !dbg !5487
  br i1 %84, label %86, label %85, !dbg !5488

85:                                               ; preds = %81
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 14) #5, !dbg !5489
  br label %86, !dbg !5490

86:                                               ; preds = %81, %85
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 59) #5, !dbg !5491
  %87 = load i32, ptr %5, align 4, !dbg !5492
  %88 = and i32 %87, 2, !dbg !5493
  %89 = icmp eq i32 %88, 0, !dbg !5494
  br i1 %89, label %95, label %90, !dbg !5495

90:                                               ; preds = %86
  %91 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef nonnull %0) #5, !dbg !5496
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 144, !dbg !5497
  %93 = load float, ptr addrspace(271) %92, align 4, !dbg !5498
    #dbg_value(float %93, !5303, !DIExpression(), !5499)
    #dbg_value(ptr %0, !5307, !DIExpression(), !5499)
  tail call void @BtlMove_SetLeanX(ptr noundef nonnull %0, float noundef %93) #5, !dbg !5500
  %94 = load i32, ptr %5, align 4, !dbg !5501
  br label %95, !dbg !5503

95:                                               ; preds = %90, %86
  %96 = phi i32 [ %94, %90 ], [ %87, %86 ], !dbg !5501
  %97 = and i32 %96, 4, !dbg !5504
  %98 = icmp eq i32 %97, 0, !dbg !5505
  br i1 %98, label %104, label %99, !dbg !5506

99:                                               ; preds = %95
  %100 = load float, ptr addrspace(271) %11, align 4, !dbg !5507
  %101 = fadd float %100, 0x3FEACEE9C0000000, !dbg !5509
  %102 = tail call float @BtlUtil_WrapAngle(float noundef %101) #5, !dbg !5510
  store float %102, ptr addrspace(271) %11, align 4, !dbg !5511
  tail call void @BtlMove_SetLeanZ(ptr noundef nonnull %0, float noundef %102) #5, !dbg !5512
  %103 = load i32, ptr %5, align 4, !dbg !5513
  br label %104, !dbg !5515

104:                                              ; preds = %99, %95
  %105 = phi i32 [ %103, %99 ], [ %96, %95 ], !dbg !5513
  %106 = and i32 %105, 1, !dbg !5516
  %107 = icmp eq i32 %106, 0, !dbg !5517
  br i1 %107, label %240, label %108, !dbg !5518

108:                                              ; preds = %104
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 312) #5, !dbg !5519
  br label %240, !dbg !5521

109:                                              ; preds = %2
  %110 = tail call i32 @BtlChar_IsFree(ptr noundef %0) #5, !dbg !5522
  %111 = icmp eq i32 %110, 0, !dbg !5523
  br i1 %111, label %156, label %112, !dbg !5524

112:                                              ; preds = %109
  %113 = tail call i32 @BtlDecide_Main(ptr noundef %0, i32 noundef 268435456) #5, !dbg !5525
  %114 = icmp eq i32 %113, 0, !dbg !5526
  br i1 %114, label %117, label %115, !dbg !5527

115:                                              ; preds = %112
  %116 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #5, !dbg !5528
    #dbg_value(i32 %116, !5308, !DIExpression(), !5529)
    #dbg_value(ptr %0, !5316, !DIExpression(), !5529)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %116) #5, !dbg !5530
  br label %117, !dbg !5531

117:                                              ; preds = %115, %112
  %118 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 30) #5, !dbg !5532
  %119 = icmp eq i32 %118, 0, !dbg !5533
  br i1 %119, label %120, label %136, !dbg !5534

120:                                              ; preds = %117
  %121 = getelementptr inbounds nuw i8, ptr %0, i64 2404, !dbg !5535
  %122 = load i32, ptr %121, align 4, !dbg !5535
  %123 = icmp sgt i32 %122, 8, !dbg !5536
  br i1 %123, label %124, label %136, !dbg !5537

124:                                              ; preds = %120
  %125 = tail call i32 @BtlParam_GetRecoverKiCost(ptr noundef nonnull %0) #5, !dbg !5538
    #dbg_value(i32 %125, !5317, !DIExpression(), !5539)
    #dbg_value(ptr %0, !5322, !DIExpression(), !5539)
  %126 = tail call i32 @BtlMember_HasKi(ptr noundef nonnull %0, i32 noundef %125) #5, !dbg !5540
  %127 = icmp eq i32 %126, 0, !dbg !5541
  br i1 %127, label %136, label %128, !dbg !5542

128:                                              ; preds = %124
  tail call void @BtlColl_AddActionBit(ptr noundef nonnull %0, i32 noundef 37) #5, !dbg !5543
  tail call void @BtlColl_AddActionBit(ptr noundef nonnull %0, i32 noundef 42) #5, !dbg !5545
  %129 = tail call i32 @BtlInput_TestAction(ptr noundef nonnull %0, i32 noundef 40, i32 noundef 1) #5, !dbg !5546
  %130 = icmp eq i32 %129, 0, !dbg !5548
  br i1 %130, label %132, label %131, !dbg !5549

131:                                              ; preds = %128
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 33) #5, !dbg !5550
  br label %132, !dbg !5552

132:                                              ; preds = %131, %128
  %133 = tail call i32 @BtlInput_TestAction(ptr noundef nonnull %0, i32 noundef 41, i32 noundef 1) #5, !dbg !5553
  %134 = icmp eq i32 %133, 0, !dbg !5555
  br i1 %134, label %136, label %135, !dbg !5556

135:                                              ; preds = %132
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 34) #5, !dbg !5557
  br label %136, !dbg !5559

136:                                              ; preds = %124, %135, %132, %120, %117
  %137 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 29) #5, !dbg !5560
  %138 = icmp eq i32 %137, 0, !dbg !5562
  br i1 %138, label %139, label %156, !dbg !5563

139:                                              ; preds = %136
  %140 = tail call i32 @BtlParam_GetFlags2(ptr noundef %0) #5, !dbg !5564
  %141 = and i32 %140, 64, !dbg !5567
  %142 = icmp eq i32 %141, 0, !dbg !5568
  br i1 %142, label %156, label %143, !dbg !5569

143:                                              ; preds = %139
  tail call void @BtlColl_AddActionBit(ptr noundef %0, i32 noundef 215) #5, !dbg !5570
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 231) #5, !dbg !5572
  %144 = tail call i32 @BtlInput_IsPressed(ptr noundef %0, i32 noundef 1048576) #5, !dbg !5573
  %145 = icmp eq i32 %144, 0, !dbg !5575
  br i1 %145, label %156, label %146, !dbg !5576

146:                                              ; preds = %143
  %147 = load i32, ptr addrspace(271) %9, align 4, !dbg !5577
  %148 = add nsw i32 %147, 1, !dbg !5579
  store i32 %148, ptr addrspace(271) %9, align 4, !dbg !5580
  %149 = tail call float @BtlMember_GetHealthRatio(ptr noundef %0) #5, !dbg !5581
  %150 = fsub float 1.000000e+00, %149, !dbg !5583
  %151 = fmul float %150, 1.200000e+01, !dbg !5584
  %152 = fptosi float %151 to i32, !dbg !5585
  %153 = add nsw i32 %152, 3, !dbg !5586
  %154 = icmp slt i32 %147, %153, !dbg !5586
  br i1 %154, label %156, label %155, !dbg !5587

155:                                              ; preds = %146
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 215) #5, !dbg !5588
  br label %156, !dbg !5590

156:                                              ; preds = %136, %143, %155, %146, %139, %109
  %157 = tail call i32 @BtlMove_IsHeadingIntoFloor(ptr noundef %0, float noundef 0x3FF38C3520000000) #5, !dbg !5591
  %158 = icmp eq i32 %157, 0, !dbg !5592
  br i1 %158, label %177, label %159, !dbg !5593

159:                                              ; preds = %156
  %160 = tail call i32 @BtlAct_QueueFlag21Action(ptr noundef %0) #5, !dbg !5594
  %161 = icmp eq i32 %160, 0, !dbg !5595
  br i1 %161, label %164, label %162, !dbg !5596

162:                                              ; preds = %159
  %163 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #5, !dbg !5597
    #dbg_value(i32 %163, !5323, !DIExpression(), !5598)
    #dbg_value(ptr %0, !5329, !DIExpression(), !5598)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %163) #5, !dbg !5599
  br label %240, !dbg !5600

164:                                              ; preds = %159
  %165 = tail call i32 @BtlMember_Damage(ptr noundef %0, i32 noundef 500, i32 noundef 0) #5, !dbg !5601
    #dbg_value(float 0x3FD9999980000000, !5330, !DIExpression(), !5602)
    #dbg_value(float 3.000000e+00, !5333, !DIExpression(), !5602)
    #dbg_value(float 1.000000e+03, !5334, !DIExpression(), !5602)
    #dbg_value(float 1.000000e+02, !5335, !DIExpression(), !5602)
  %166 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef %0) #5, !dbg !5603
    #dbg_value(ptr addrspace(271) %166, !5336, !DIExpression(), !5602)
  %167 = addrspacecast ptr addrspace(271) %166 to ptr, !dbg !5604
  tail call void @BtlCharApi_ShakeCamsNear(ptr noundef %167, float noundef 1.000000e+02, float noundef 1.000000e+03, float noundef 3.000000e+00, float noundef 0x3FD9999980000000) #5, !dbg !5605
    #dbg_value(float 0x3FC9999980000000, !5338, !DIExpression(), !5606)
    #dbg_value(float 0x3FE9999980000000, !5340, !DIExpression(), !5606)
    #dbg_value(float 1.000000e+03, !5341, !DIExpression(), !5606)
    #dbg_value(float 1.000000e+02, !5342, !DIExpression(), !5606)
  %168 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef %0) #5, !dbg !5607
    #dbg_value(ptr addrspace(271) %168, !5343, !DIExpression(), !5606)
  %169 = addrspacecast ptr addrspace(271) %168 to ptr, !dbg !5608
  tail call void @BtlCharApi_RumbleNear(ptr noundef %169, float noundef 1.000000e+02, float noundef 1.000000e+03, float noundef 0x3FE9999980000000, float noundef 0x3FC9999980000000) #5, !dbg !5609
  %170 = load i32, ptr %5, align 4, !dbg !5610
  %171 = and i32 %170, 8, !dbg !5612
  %172 = icmp eq i32 %171, 0, !dbg !5613
  br i1 %172, label %176, label %173, !dbg !5614

173:                                              ; preds = %164
  %174 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef nonnull %0) #5, !dbg !5615
  %175 = getelementptr inbounds nuw i8, ptr addrspace(271) %174, i32 152, !dbg !5617
  store float 0.000000e+00, ptr addrspace(271) %175, align 4, !dbg !5618
  br label %176, !dbg !5619

176:                                              ; preds = %173, %164
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef 221) #5, !dbg !5620
  br label %240

177:                                              ; preds = %156
  %178 = tail call i32 @BtlMove_IsHeadingIntoWall(ptr noundef %0, float noundef 0x3FF38C3520000000) #5, !dbg !5621
  %179 = icmp eq i32 %178, 0, !dbg !5622
  br i1 %179, label %204, label %180, !dbg !5623

180:                                              ; preds = %177
  %181 = tail call ptr addrspace(271) @BtlChar_GetObj(ptr noundef %0) #5, !dbg !5624
  %182 = getelementptr inbounds nuw i8, ptr addrspace(271) %181, i32 5728, !dbg !5625
  %183 = load ptr addrspace(271), ptr addrspace(271) %182, align 4, !dbg !5625
  %184 = getelementptr inbounds nuw i8, ptr addrspace(271) %183, i32 98400, !dbg !5626
  %185 = load i32, ptr addrspace(271) %184, align 4, !dbg !5626
  %186 = and i32 %185, 64, !dbg !5627
  %187 = icmp eq i32 %186, 0, !dbg !5628
  br i1 %187, label %193, label %188, !dbg !5629

188:                                              ; preds = %180
  %189 = tail call i32 @BtlChar_IsFree(ptr noundef %0) #5, !dbg !5630
  %190 = icmp eq i32 %189, 0, !dbg !5633
  br i1 %190, label %192, label %191, !dbg !5634

191:                                              ; preds = %188
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 232) #5, !dbg !5635
  br label %240, !dbg !5637

192:                                              ; preds = %188
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 231) #5, !dbg !5638
  br label %240

193:                                              ; preds = %180
  %194 = tail call i32 @BtlAct_QueueFlag21ActionB(ptr noundef %0) #5, !dbg !5640
  %195 = icmp eq i32 %194, 0, !dbg !5641
  br i1 %195, label %198, label %196, !dbg !5642

196:                                              ; preds = %193
  %197 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #5, !dbg !5643
    #dbg_value(i32 %197, !5344, !DIExpression(), !5644)
    #dbg_value(ptr %0, !5351, !DIExpression(), !5644)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %197) #5, !dbg !5645
  br label %240, !dbg !5646

198:                                              ; preds = %193
  %199 = tail call i32 @BtlMember_Damage(ptr noundef %0, i32 noundef 500, i32 noundef 0) #5, !dbg !5647
    #dbg_value(float 0x3FD9999980000000, !5352, !DIExpression(), !5648)
    #dbg_value(float 3.000000e+00, !5355, !DIExpression(), !5648)
    #dbg_value(float 1.000000e+03, !5356, !DIExpression(), !5648)
    #dbg_value(float 1.000000e+02, !5357, !DIExpression(), !5648)
  %200 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef %0) #5, !dbg !5649
    #dbg_value(ptr addrspace(271) %200, !5358, !DIExpression(), !5648)
  %201 = addrspacecast ptr addrspace(271) %200 to ptr, !dbg !5650
  tail call void @BtlCharApi_ShakeCamsNear(ptr noundef %201, float noundef 1.000000e+02, float noundef 1.000000e+03, float noundef 3.000000e+00, float noundef 0x3FD9999980000000) #5, !dbg !5651
    #dbg_value(float 0x3FC9999980000000, !5359, !DIExpression(), !5652)
    #dbg_value(float 0x3FE9999980000000, !5361, !DIExpression(), !5652)
    #dbg_value(float 1.000000e+03, !5362, !DIExpression(), !5652)
    #dbg_value(float 1.000000e+02, !5363, !DIExpression(), !5652)
  %202 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef %0) #5, !dbg !5653
    #dbg_value(ptr addrspace(271) %202, !5364, !DIExpression(), !5652)
  %203 = addrspacecast ptr addrspace(271) %202 to ptr, !dbg !5654
  tail call void @BtlCharApi_RumbleNear(ptr noundef %203, float noundef 1.000000e+02, float noundef 1.000000e+03, float noundef 0x3FE9999980000000, float noundef 0x3FC9999980000000) #5, !dbg !5655
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 231) #5, !dbg !5656
  br label %240

204:                                              ; preds = %177
  %205 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 20) #5, !dbg !5657
  %206 = icmp eq i32 %205, 0, !dbg !5658
  br i1 %206, label %220, label %207, !dbg !5659

207:                                              ; preds = %204
  %208 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef %0) #5, !dbg !5660
    #dbg_value(ptr addrspace(271) %208, !5365, !DIExpression(), !5661)
    #dbg_value(ptr %3, !5369, !DIExpression(), !5661)
  %209 = addrspacecast ptr addrspace(271) %208 to ptr, !dbg !5662
  call void @Vec3_Normalize(ptr noundef nonnull %3, ptr noundef %209) #5, !dbg !5663
  %210 = call ptr addrspace(271) @BtlChar_GetPos(ptr noundef %0) #5, !dbg !5664
  %211 = getelementptr inbounds nuw i8, ptr addrspace(271) %210, i32 48, !dbg !5665
    #dbg_value(ptr addrspace(271) %211, !5370, !DIExpression(), !5666)
    #dbg_value(ptr %4, !5372, !DIExpression(), !5666)
  %212 = addrspacecast ptr addrspace(271) %211 to ptr, !dbg !5667
  call void @Vec3_Normalize(ptr noundef nonnull %4, ptr noundef %212) #5, !dbg !5668
  %213 = call float @Vec3_Dot(ptr noundef nonnull %3, ptr noundef nonnull %4) #5, !dbg !5669
  %214 = fcmp ogt float %213, 0x3FE6666660000000, !dbg !5671
  br i1 %214, label %215, label %240, !dbg !5672

215:                                              ; preds = %207
  %216 = call i32 @BtlChar_IsFree(ptr noundef %0) #5, !dbg !5673
  %217 = icmp eq i32 %216, 0, !dbg !5676
  br i1 %217, label %219, label %218, !dbg !5677

218:                                              ; preds = %215
  call void @BtlAct_Request(ptr noundef %0, i32 noundef 232) #5, !dbg !5678
  br label %240, !dbg !5680

219:                                              ; preds = %215
  call void @BtlAct_Request(ptr noundef %0, i32 noundef 231) #5, !dbg !5681
  br label %240

220:                                              ; preds = %204
  %221 = tail call i32 @BtlMove_IsBlockedByOpponent(ptr noundef %0) #5, !dbg !5683
  %222 = icmp eq i32 %221, 0, !dbg !5685
  br i1 %222, label %240, label %223, !dbg !5686

223:                                              ; preds = %220
  %224 = tail call i32 @BtlAct_IsAirMotion(ptr noundef %0, i32 noundef 0) #5, !dbg !5687
    #dbg_value(i32 %224, !5289, !DIExpression(), !5374)
  %225 = tail call float @BtlOpp_GetYawFromFacing(ptr noundef %0) #5, !dbg !5689
  %226 = tail call float @llvm.fabs.f32(float %225), !dbg !5691
  %227 = fcmp olt float %226, 0x3FF921FB40000000, !dbg !5692
  %228 = icmp ne i32 %224, 0, !dbg !5693
  %229 = xor i1 %228, %227, !dbg !5693
    #dbg_value(i32 poison, !5291, !DIExpression(), !5374)
  br i1 %229, label %240, label %230, !dbg !5694

230:                                              ; preds = %223
  %231 = tail call i32 @BtlChar_IsFree(ptr noundef %0) #5, !dbg !5696
  %232 = icmp eq i32 %231, 0, !dbg !5699
  br i1 %232, label %234, label %233, !dbg !5700

233:                                              ; preds = %230
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 233) #5, !dbg !5701
  br label %240, !dbg !5703

234:                                              ; preds = %230
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 231) #5, !dbg !5704
  br label %240

235:                                              ; preds = %2
  %236 = load i32, ptr %5, align 4, !dbg !5706
  %237 = and i32 %236, 1, !dbg !5710
  %238 = icmp eq i32 %237, 0, !dbg !5711
  br i1 %238, label %240, label %239, !dbg !5712

239:                                              ; preds = %235
  tail call void @BtlCharSnd_StopCommon(ptr noundef nonnull %0, i32 noundef 72) #5, !dbg !5713
  br label %240, !dbg !5715

240:                                              ; preds = %196, %198, %191, %192, %220, %233, %234, %223, %207, %219, %218, %162, %176, %108, %104, %43, %47, %2, %235, %239
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #7, !dbg !5716
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #7, !dbg !5716
  ret i32 undef, !dbg !5717
}

; Function Attrs: noimplicitfloat
declare !dbg !5718 dso_local void @BtlMove_SetLeanZ(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5719 dso_local i32 @BtlParam_GetRecoverKiCost(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5720 dso_local i32 @BtlMember_HasKi(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5721 dso_local i32 @BtlAct_QueueFlag21Action(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5722 dso_local i32 @BtlMember_Damage(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5723 dso_local void @BtlCharApi_ShakeCamsNear(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5726 dso_local void @BtlCharApi_RumbleNear(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5727 dso_local i32 @BtlAct_QueueFlag21ActionB(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5728 dso_local void @Vec3_Normalize(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5731 dso_local float @Vec3_Dot(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5734 dso_local void @BtlCharSnd_StopCommon(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_BlowRecoverHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !5735 {
    #dbg_value(ptr %0, !5737, !DIExpression(), !5753)
    #dbg_value(i32 %1, !5738, !DIExpression(), !5753)
  switch i32 %1, label %28 [
    i32 0, label %3
    i32 1, label %11
  ], !dbg !5754

3:                                                ; preds = %2
    #dbg_value(float 0x3FC3333320000000, !5742, !DIExpression(), !5755)
  %4 = tail call i32 @BtlAct_IsAirMotion(ptr noundef %0, i32 noundef 0) #5, !dbg !5756
  %5 = icmp eq i32 %4, 0, !dbg !5756
  %6 = select i1 %5, i32 397, i32 398, !dbg !5757
    #dbg_value(i32 %6, !5746, !DIExpression(), !5755)
    #dbg_value(ptr %0, !5747, !DIExpression(), !5755)
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %6, float noundef 0x3FC3333320000000) #5, !dbg !5758
  %7 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef %0) #5, !dbg !5759
    #dbg_value(ptr addrspace(271) %7, !5739, !DIExpression(), !5753)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 152, !dbg !5760
  %9 = load float, ptr addrspace(271) %8, align 4, !dbg !5761
  %10 = fmul float %9, 5.000000e-01, !dbg !5762
  store float %10, ptr addrspace(271) %8, align 4, !dbg !5763
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 31) #5, !dbg !5764
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !5765
  br label %28, !dbg !5766

11:                                               ; preds = %2
  %12 = tail call i32 @BtlAct_IsAirMotion(ptr noundef %0, i32 noundef 0) #5, !dbg !5767
    #dbg_value(i32 %12, !5740, !DIExpression(), !5753)
  %13 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #5, !dbg !5768
  %14 = icmp eq i32 %13, 0, !dbg !5770
  br i1 %14, label %19, label %15, !dbg !5771

15:                                               ; preds = %11
  %16 = tail call i32 @BtlInput_IsHeld(ptr noundef %0, i32 noundef 16) #5, !dbg !5772
  %17 = icmp eq i32 %16, 0, !dbg !5775
  %18 = select i1 %17, i32 11, i32 25
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %18) #5, !dbg !5776
  br label %19, !dbg !5777

19:                                               ; preds = %15, %11
  %20 = icmp eq i32 %12, 0, !dbg !5777
  %21 = select i1 %20, i32 5, i32 3, !dbg !5777
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 6, i32 noundef %21, float noundef 0.000000e+00, float noundef 0x3FDDA12F20000000) #5, !dbg !5778
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #5, !dbg !5779
  %22 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #5, !dbg !5780
  %23 = fsub float 1.000000e+00, %22, !dbg !5781
    #dbg_value(float %23, !5741, !DIExpression(), !5753)
  %24 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef %0) #5, !dbg !5782
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 144, !dbg !5783
  %26 = load float, ptr addrspace(271) %25, align 4, !dbg !5783
  %27 = fmul float %23, %26, !dbg !5784
    #dbg_value(float %27, !5748, !DIExpression(), !5785)
    #dbg_value(ptr %0, !5752, !DIExpression(), !5785)
  tail call void @BtlMove_SetLeanX(ptr noundef %0, float noundef %27) #5, !dbg !5786
  br label %28, !dbg !5787

28:                                               ; preds = %3, %2, %19
  ret i32 undef, !dbg !5788
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_LieDownHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !5789 {
    #dbg_value(ptr %0, !5791, !DIExpression(), !5819)
    #dbg_value(i32 %1, !5792, !DIExpression(), !5819)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 984, !dbg !5820
    #dbg_value(ptr addrspace(271) poison, !5793, !DIExpression(), !5819)
  switch i32 %1, label %171 [
    i32 0, label %4
    i32 1, label %31
    i32 2, label %114
  ], !dbg !5821

4:                                                ; preds = %2
    #dbg_value(float 0x3FC3333320000000, !5799, !DIExpression(), !5822)
  %5 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !5823
    #dbg_value(i32 %5, !5804, !DIExpression(), !5824)
    #dbg_value(ptr %0, !5806, !DIExpression(), !5824)
    #dbg_value(ptr %0, !4044, !DIExpression(), !5825)
    #dbg_value(i32 %5, !4045, !DIExpression(), !5825)
  %6 = tail call i32 @BtlAct_IsAirMotion(ptr noundef %0, i32 noundef 0) #5, !dbg !5827
    #dbg_value(i32 %6, !4046, !DIExpression(), !5825)
  %7 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #5, !dbg !5828
  %8 = icmp eq i32 %7, 0, !dbg !5829
  br i1 %8, label %12, label %9, !dbg !5830

9:                                                ; preds = %4
  %10 = icmp eq i32 %6, 0, !dbg !5831
  %11 = select i1 %10, i32 215, i32 216, !dbg !5832
    #dbg_value(i32 %11, !4047, !DIExpression(), !5825)
  br label %23, !dbg !5833

12:                                               ; preds = %4
  %13 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef %0) #5, !dbg !5834
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 64, !dbg !5835
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !5836
  %16 = tail call float @Vec3_Length(ptr noundef %15) #5, !dbg !5837
  %17 = fcmp ogt float %16, 0x400638E360000000, !dbg !5838
  %18 = icmp eq i32 %6, 0, !dbg !5839
  br i1 %17, label %19, label %21, !dbg !5840

19:                                               ; preds = %12
  %20 = select i1 %18, i32 210, i32 211, !dbg !5841
    #dbg_value(i32 %20, !4047, !DIExpression(), !5825)
  br label %23, !dbg !5842

21:                                               ; preds = %12
  %22 = select i1 %18, i32 213, i32 214, !dbg !5843
    #dbg_value(i32 %22, !4047, !DIExpression(), !5825)
  br label %23

23:                                               ; preds = %9, %19, %21
  %24 = phi i32 [ %11, %9 ], [ %20, %19 ], [ %22, %21 ], !dbg !5844
    #dbg_value(i32 %24, !4047, !DIExpression(), !5825)
    #dbg_value(i32 %24, !5803, !DIExpression(), !5822)
    #dbg_value(ptr %0, !5807, !DIExpression(), !5822)
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %24, float noundef 0x3FC3333320000000) #5, !dbg !5845
  %25 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #5, !dbg !5846
  %26 = icmp eq i32 %25, 0, !dbg !5848
  br i1 %26, label %28, label %27, !dbg !5849

27:                                               ; preds = %23
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !5850
  br label %29, !dbg !5852

28:                                               ; preds = %23
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !5853
  br label %29

29:                                               ; preds = %28, %27
  %30 = load i32, ptr %0, align 4, !dbg !5855
  tail call void @BtlEvent_Raise(i32 noundef %30, i32 noundef 34) #5, !dbg !5856
  br label %171, !dbg !5857

31:                                               ; preds = %2
    #dbg_value(float 0x3FEDA12F20000000, !5797, !DIExpression(), !5819)
    #dbg_value(i32 0, !5796, !DIExpression(), !5819)
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #5, !dbg !5859
  %32 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 52) #5, !dbg !5861
  %33 = icmp eq i32 %32, 0, !dbg !5863
  br i1 %33, label %34, label %57, !dbg !5864

34:                                               ; preds = %31
  %35 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !5865
    #dbg_value(i32 %35, !5794, !DIExpression(), !5819)
    #dbg_value(ptr %0, !4044, !DIExpression(), !5867)
    #dbg_value(i32 %35, !4045, !DIExpression(), !5867)
  %36 = tail call i32 @BtlAct_IsAirMotion(ptr noundef %0, i32 noundef 0) #5, !dbg !5869
    #dbg_value(i32 %36, !4046, !DIExpression(), !5867)
  %37 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #5, !dbg !5870
  %38 = icmp eq i32 %37, 0, !dbg !5871
  br i1 %38, label %42, label %39, !dbg !5872

39:                                               ; preds = %34
  %40 = icmp eq i32 %36, 0, !dbg !5873
  %41 = select i1 %40, i32 215, i32 216, !dbg !5874
    #dbg_value(i32 %41, !4047, !DIExpression(), !5867)
  br label %53, !dbg !5875

42:                                               ; preds = %34
  %43 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef %0) #5, !dbg !5876
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 64, !dbg !5877
  %45 = addrspacecast ptr addrspace(271) %44 to ptr, !dbg !5878
  %46 = tail call float @Vec3_Length(ptr noundef %45) #5, !dbg !5879
  %47 = fcmp ogt float %46, 0x400638E360000000, !dbg !5880
  %48 = icmp eq i32 %36, 0, !dbg !5881
  br i1 %47, label %49, label %51, !dbg !5882

49:                                               ; preds = %42
  %50 = select i1 %48, i32 210, i32 211, !dbg !5883
    #dbg_value(i32 %50, !4047, !DIExpression(), !5867)
  br label %53, !dbg !5884

51:                                               ; preds = %42
  %52 = select i1 %48, i32 213, i32 214, !dbg !5885
    #dbg_value(i32 %52, !4047, !DIExpression(), !5867)
  br label %53

53:                                               ; preds = %39, %49, %51
  %54 = phi i32 [ %41, %39 ], [ %50, %49 ], [ %52, %51 ], !dbg !5886
    #dbg_value(i32 %54, !4047, !DIExpression(), !5867)
    #dbg_value(i32 %54, !5795, !DIExpression(), !5819)
  %55 = icmp eq i32 %35, %54, !dbg !5887
  br i1 %55, label %57, label %56, !dbg !5889

56:                                               ; preds = %53
  tail call void @BtlAnim_Request(ptr noundef %0, i32 noundef %54, float noundef 0x3FC3333320000000) #5, !dbg !5890
  br label %57, !dbg !5892

57:                                               ; preds = %53, %56, %31
  %58 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !5893
  switch i32 %58, label %65 [
    i32 213, label %59
    i32 214, label %59
    i32 210, label %60
    i32 211, label %60
    i32 215, label %64
    i32 216, label %64
  ], !dbg !5894

59:                                               ; preds = %57, %57
  tail call void @BtlMove_Fall(ptr noundef %0) #5, !dbg !5895
    #dbg_value(i32 1, !5796, !DIExpression(), !5819)
  br label %65, !dbg !5897

60:                                               ; preds = %57, %57
    #dbg_value(float 0x3FC3C0CA00000000, !5797, !DIExpression(), !5819)
  tail call void @BtlMove_Fall(ptr noundef %0) #5, !dbg !5898
  %61 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 15) #5, !dbg !5899
  %62 = icmp eq i32 %61, 0, !dbg !5901
  br i1 %62, label %65, label %63, !dbg !5902

63:                                               ; preds = %60
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 51) #5, !dbg !5903
  br label %65, !dbg !5905

64:                                               ; preds = %57, %57
  tail call void @BtlMove_MoveVertical(ptr noundef %0, float noundef 0x3FD1C71C40000000, float noundef 0x3FEDA12F20000000) #5, !dbg !5906
    #dbg_value(i32 1, !5796, !DIExpression(), !5819)
  br label %65, !dbg !5907

65:                                               ; preds = %60, %63, %57, %64, %59
  %66 = phi float [ 0x3FEDA12F20000000, %57 ], [ 0x3FEDA12F20000000, %59 ], [ 0x3FC3C0CA00000000, %63 ], [ 0x3FC3C0CA00000000, %60 ], [ 0x3FEDA12F20000000, %64 ], !dbg !5908
  %67 = phi i1 [ true, %57 ], [ false, %59 ], [ true, %63 ], [ true, %60 ], [ false, %64 ], !dbg !5908
    #dbg_value(i32 poison, !5796, !DIExpression(), !5819)
    #dbg_value(float %66, !5797, !DIExpression(), !5819)
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 5, i32 noundef 6, float noundef 0.000000e+00, float noundef %66) #5, !dbg !5909
  %68 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #5, !dbg !5910
  %69 = icmp eq i32 %68, 0, !dbg !5912
  br i1 %69, label %71, label %70, !dbg !5913

70:                                               ; preds = %65
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !5914
  br label %71, !dbg !5916

71:                                               ; preds = %70, %65
  %72 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef %0) #5, !dbg !5917
  %73 = getelementptr inbounds nuw i8, ptr %72, i64 40, !dbg !5919
  %74 = load i32, ptr %73, align 4, !dbg !5919
  %75 = icmp eq i32 %74, 0, !dbg !5920
  br i1 %75, label %86, label %76, !dbg !5921

76:                                               ; preds = %71
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 150) #5, !dbg !5922
  %77 = tail call i32 @BtlChar_IsFree(ptr noundef %0) #5, !dbg !5924
  %78 = icmp eq i32 %77, 0, !dbg !5926
  br i1 %78, label %86, label %79, !dbg !5927

79:                                               ; preds = %76
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 231) #5, !dbg !5928
  %80 = tail call i32 @BtlInput_IsPressed(ptr noundef %0, i32 noundef 1048576) #5, !dbg !5930
  %81 = icmp eq i32 %80, 0, !dbg !5932
  br i1 %81, label %86, label %82, !dbg !5933

82:                                               ; preds = %79
  %83 = getelementptr inbounds nuw i8, ptr %0, i64 4096, !dbg !5934
  %84 = load i32, ptr %83, align 4, !dbg !5936
  %85 = add nsw i32 %84, -1, !dbg !5937
  store i32 %85, ptr %83, align 4, !dbg !5938
  br label %86, !dbg !5939

86:                                               ; preds = %76, %82, %79, %71
  %87 = tail call i32 @BtlChar_IsDead(ptr noundef %0) #5, !dbg !5940
  %88 = icmp eq i32 %87, 0, !dbg !5942
  br i1 %88, label %90, label %89, !dbg !5943

89:                                               ; preds = %86
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 311) #5, !dbg !5944
  br label %90, !dbg !5946

90:                                               ; preds = %89, %86
  br i1 %67, label %171, label %91, !dbg !5947

91:                                               ; preds = %90
    #dbg_value(ptr %0, !4134, !DIExpression(), !5949)
    #dbg_value(ptr %3, !4135, !DIExpression(), !5949)
  %92 = tail call i32 @Battle_GetMode() #5, !dbg !5953
  %93 = icmp eq i32 %92, 1, !dbg !5954
  br i1 %93, label %94, label %97, !dbg !5955

94:                                               ; preds = %91
  %95 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 270) #5, !dbg !5956
  %96 = icmp eq i32 %95, 0, !dbg !5957
  br i1 %96, label %171, label %97, !dbg !5958

97:                                               ; preds = %94, %91
  %98 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 3) #5, !dbg !5959
  %99 = icmp eq i32 %98, 0, !dbg !5960
  br i1 %99, label %171, label %100, !dbg !5961

100:                                              ; preds = %97
  %101 = tail call i32 @BtlChar_IsDead(ptr noundef %0) #5, !dbg !5962
  %102 = icmp eq i32 %101, 0, !dbg !5963
  br i1 %102, label %171, label %103, !dbg !5964

103:                                              ; preds = %100
  %104 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 175) #5, !dbg !5965
  %105 = icmp eq i32 %104, 0, !dbg !5966
  br i1 %105, label %106, label %171, !dbg !5967

106:                                              ; preds = %103
  %107 = tail call i32 @Port_TagBenchAlive(ptr noundef %0) #5, !dbg !5968
  %108 = icmp sgt i32 %107, 0, !dbg !5969
  br i1 %108, label %109, label %171, !dbg !5970

109:                                              ; preds = %106
  %110 = load i32, ptr %3, align 4, !dbg !5971
  %111 = add nsw i32 %110, 1, !dbg !5972
  store i32 %111, ptr %3, align 4, !dbg !5973
  %112 = icmp sgt i32 %110, 29, !dbg !5974
  br i1 %112, label %113, label %171, !dbg !5975

113:                                              ; preds = %109
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef 246) #5, !dbg !5976
  br label %171, !dbg !5978

114:                                              ; preds = %2
  %115 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 15) #5, !dbg !5979
  %116 = icmp eq i32 %115, 0, !dbg !5981
  br i1 %116, label %117, label %134, !dbg !5982

117:                                              ; preds = %114
  %118 = tail call i32 @BtlChar_TestPrevFlag(ptr noundef %0, i32 noundef 15) #5, !dbg !5983
  %119 = icmp eq i32 %118, 0, !dbg !5984
  br i1 %119, label %120, label %134, !dbg !5985

120:                                              ; preds = %117
  %121 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 31) #5, !dbg !5986
  %122 = icmp eq i32 %121, 0, !dbg !5987
  br i1 %122, label %123, label %134, !dbg !5988

123:                                              ; preds = %120
  %124 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #5, !dbg !5989
  %125 = icmp eq i32 %124, 0, !dbg !5990
  br i1 %125, label %126, label %134, !dbg !5991

126:                                              ; preds = %123
  %127 = tail call float @BtlAct_GetHeight(ptr noundef %0) #5, !dbg !5992
    #dbg_value(float %127, !5798, !DIExpression(), !5819)
  %128 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !5994
  %129 = load i32, ptr %128, align 4, !dbg !5994
  %130 = tail call float @BtlCharApi_GetHeight(i32 noundef %129) #5, !dbg !5996
  %131 = fmul float %130, 0x3FD3333320000000, !dbg !5997
  %132 = fcmp olt float %131, %127, !dbg !5998
  br i1 %132, label %133, label %134, !dbg !5999

133:                                              ; preds = %126
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef 217) #5, !dbg !6000
  br label %134, !dbg !6002

134:                                              ; preds = %126, %133, %123, %120, %117, %114
  %135 = tail call i32 @BtlChar_IsFree(ptr noundef %0) #5, !dbg !6003
  %136 = icmp eq i32 %135, 0, !dbg !6004
  br i1 %136, label %166, label %137, !dbg !6005

137:                                              ; preds = %134
  %138 = getelementptr inbounds nuw i8, ptr %0, i64 2404, !dbg !6006
  %139 = load i32, ptr %138, align 4, !dbg !6006
  %140 = icmp sgt i32 %139, 90, !dbg !6008
  br i1 %140, label %141, label %145, !dbg !6009

141:                                              ; preds = %137
  %142 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 17) #5, !dbg !6010
  %143 = icmp eq i32 %142, 0, !dbg !6013
  %144 = select i1 %143, i32 225, i32 230
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef %144) #5, !dbg !6014
  br label %145, !dbg !6015

145:                                              ; preds = %141, %137
  %146 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef nonnull %0) #5, !dbg !6015
  %147 = getelementptr inbounds nuw i8, ptr %146, i64 40, !dbg !6016
  %148 = load i32, ptr %147, align 4, !dbg !6016
  %149 = icmp eq i32 %148, 0, !dbg !6017
  br i1 %149, label %154, label %150, !dbg !6018

150:                                              ; preds = %145
  %151 = getelementptr inbounds nuw i8, ptr %0, i64 4096, !dbg !6019
  %152 = load i32, ptr %151, align 4, !dbg !6019
  %153 = icmp slt i32 %152, 1, !dbg !6020
  br i1 %153, label %154, label %159, !dbg !6021

154:                                              ; preds = %150, %145
  %155 = tail call i32 @BtlAct_CheckRecoveryInput(ptr noundef nonnull %0, i32 noundef 0) #5, !dbg !6022
  %156 = icmp eq i32 %155, 0, !dbg !6023
  br i1 %156, label %159, label %157, !dbg !6024

157:                                              ; preds = %154
  %158 = tail call i32 @BtlAct_GetQueued(ptr noundef nonnull %0) #5, !dbg !6025
    #dbg_value(i32 %158, !5808, !DIExpression(), !6026)
    #dbg_value(ptr %0, !5818, !DIExpression(), !6026)
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef %158) #5, !dbg !6027
  br label %159, !dbg !6028

159:                                              ; preds = %154, %157, %150
  %160 = tail call i32 @BtlChar_IsStage4Or27() #5, !dbg !6029
  %161 = icmp eq i32 %160, 0, !dbg !6031
  br i1 %161, label %166, label %162, !dbg !6032

162:                                              ; preds = %159
  %163 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 23) #5, !dbg !6033
  %164 = icmp eq i32 %163, 0, !dbg !6036
  br i1 %164, label %166, label %165, !dbg !6037

165:                                              ; preds = %162
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef 230) #5, !dbg !6038
  br label %166, !dbg !6040

166:                                              ; preds = %159, %165, %162, %134
  %167 = getelementptr inbounds nuw i8, ptr %0, i64 4064, !dbg !6041
  %168 = load i32, ptr %167, align 4, !dbg !6041
  %169 = icmp sgt i32 %168, 0, !dbg !6043
  br i1 %169, label %170, label %171, !dbg !6044

170:                                              ; preds = %166
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef 224) #5, !dbg !6045
  br label %171, !dbg !6047

171:                                              ; preds = %106, %109, %94, %97, %103, %100, %113, %90, %29, %2, %166, %170
  ret i32 undef, !dbg !6048
}

; Function Attrs: noimplicitfloat
declare !dbg !6049 dso_local void @BtlEvent_Raise(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !6052 dso_local void @BtlMove_MoveVertical(ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !6053 dso_local ptr @BtlMember_GetActiveGauge(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !6065 dso_local i32 @BtlChar_TestPrevFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !6066 dso_local i32 @BtlAct_CheckRecoveryInput(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_FallHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !6067 {
    #dbg_value(ptr %0, !6069, !DIExpression(), !6084)
    #dbg_value(i32 %1, !6070, !DIExpression(), !6084)
  switch i32 %1, label %155 [
    i32 0, label %3
    i32 1, label %10
    i32 2, label %32
  ], !dbg !6085

3:                                                ; preds = %2
    #dbg_value(float 0x3FC3333320000000, !6074, !DIExpression(), !6084)
  %4 = tail call i32 @BtlAct_IsAirMotion(ptr noundef %0, i32 noundef 1) #5, !dbg !6087
    #dbg_value(i32 %4, !6072, !DIExpression(), !6084)
  %5 = tail call i32 @BtlAct_GetPrev(ptr noundef %0) #5, !dbg !6089
  %6 = icmp eq i32 %5, 213, !dbg !6091
  %7 = select i1 %6, float 0x3FD3333320000000, float 0x3FC3333320000000, !dbg !6092
    #dbg_value(float %7, !6074, !DIExpression(), !6084)
  %8 = icmp eq i32 %4, 0, !dbg !6093
  %9 = select i1 %8, i32 198, i32 199, !dbg !6093
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %9, float noundef %7) #5, !dbg !6094
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !6095
  br label %155, !dbg !6096

10:                                               ; preds = %2
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #5, !dbg !6098
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 5, i32 noundef 7, float noundef 0.000000e+00, float noundef 0x3FC3C0CA00000000) #5, !dbg !6100
  tail call void @BtlMove_Fall(ptr noundef %0) #5, !dbg !6101
    #dbg_value(ptr %0, !4029, !DIExpression(), !6102)
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 213) #5, !dbg !6104
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 149) #5, !dbg !6105
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 150) #5, !dbg !6106
  %11 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #5, !dbg !6107
  %12 = icmp eq i32 %11, 0, !dbg !6108
  br i1 %12, label %14, label %13, !dbg !6109

13:                                               ; preds = %10
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !6110
  br label %14, !dbg !6111

14:                                               ; preds = %10, %13
  %15 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef %0) #5, !dbg !6112
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 40, !dbg !6114
  %17 = load i32, ptr %16, align 4, !dbg !6114
  %18 = icmp eq i32 %17, 0, !dbg !6115
  br i1 %18, label %155, label %19, !dbg !6116

19:                                               ; preds = %14
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 150) #5, !dbg !6117
  %20 = tail call i32 @BtlChar_IsFree(ptr noundef %0) #5, !dbg !6119
  %21 = icmp eq i32 %20, 0, !dbg !6121
  br i1 %21, label %155, label %22, !dbg !6122

22:                                               ; preds = %19
  %23 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 29) #5, !dbg !6123
  %24 = icmp eq i32 %23, 0, !dbg !6126
  br i1 %24, label %25, label %155, !dbg !6127

25:                                               ; preds = %22
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 231) #5, !dbg !6128
  %26 = tail call i32 @BtlInput_IsPressed(ptr noundef %0, i32 noundef 1048576) #5, !dbg !6130
  %27 = icmp eq i32 %26, 0, !dbg !6132
  br i1 %27, label %155, label %28, !dbg !6133

28:                                               ; preds = %25
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 4096, !dbg !6134
  %30 = load i32, ptr %29, align 4, !dbg !6136
  %31 = add nsw i32 %30, -1, !dbg !6137
  store i32 %31, ptr %29, align 4, !dbg !6138
  br label %155, !dbg !6139

32:                                               ; preds = %2
    #dbg_value(i32 0, !6073, !DIExpression(), !6084)
  %33 = tail call i32 @BtlChar_IsStage4Or27() #5, !dbg !6140
  %34 = icmp eq i32 %33, 0, !dbg !6142
  br i1 %34, label %45, label %35, !dbg !6143

35:                                               ; preds = %32
  %36 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 15) #5, !dbg !6144
  %37 = icmp eq i32 %36, 0, !dbg !6147
  br i1 %37, label %38, label %78, !dbg !6148

38:                                               ; preds = %35
  %39 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 23) #5, !dbg !6149
  %40 = icmp eq i32 %39, 0, !dbg !6151
  br i1 %40, label %54, label %41, !dbg !6152

41:                                               ; preds = %38
  %42 = tail call i32 @BtlChar_IsFree(ptr noundef %0) #5, !dbg !6153
  %43 = icmp eq i32 %42, 0, !dbg !6156
  br i1 %43, label %54, label %44, !dbg !6157

44:                                               ; preds = %41
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 230) #5, !dbg !6158
  br label %54, !dbg !6160

45:                                               ; preds = %32
  %46 = tail call float @BtlAct_GetFramesToGround(ptr noundef %0) #5, !dbg !6161
  %47 = fcmp olt float %46, 2.000000e+00, !dbg !6164
  br i1 %47, label %78, label %48, !dbg !6165

48:                                               ; preds = %45
  %49 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 15) #5, !dbg !6166
  %50 = icmp eq i32 %49, 0, !dbg !6167
  br i1 %50, label %51, label %78, !dbg !6168

51:                                               ; preds = %48
  %52 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 31) #5, !dbg !6169
  %53 = icmp eq i32 %52, 0, !dbg !6170
  br i1 %53, label %54, label %78, !dbg !6171

54:                                               ; preds = %51, %41, %44, %38
    #dbg_value(i32 poison, !6073, !DIExpression(), !6084)
  %55 = tail call float @BtlAct_GetHeight(ptr noundef %0) #5, !dbg !6172
    #dbg_value(float %55, !6075, !DIExpression(), !6173)
  %56 = tail call i32 @Port_StoryActive() #5, !dbg !6174
  %57 = icmp eq i32 %56, 0, !dbg !6176
  br i1 %57, label %124, label %58, !dbg !6177

58:                                               ; preds = %54
  %59 = tail call i32 @BtlChar_IsDead(ptr noundef %0) #5, !dbg !6178
  %60 = icmp eq i32 %59, 0, !dbg !6179
  br i1 %60, label %124, label %61, !dbg !6180

61:                                               ; preds = %58
  %62 = getelementptr inbounds nuw i8, ptr %0, i64 2404, !dbg !6181
  %63 = load i32, ptr %62, align 4, !dbg !6181
  %64 = icmp sgt i32 %63, 6, !dbg !6182
  br i1 %64, label %65, label %124, !dbg !6183

65:                                               ; preds = %61
  %66 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 17) #5, !dbg !6184
  %67 = icmp eq i32 %66, 0, !dbg !6185
  %68 = tail call float @llvm.fabs.f32(float %55), !dbg !6186
  %69 = fcmp ole float %68, 0x3FB9999980000000, !dbg !6186
  %70 = select i1 %67, i1 %69, i1 false, !dbg !6186
  br i1 %70, label %71, label %124, !dbg !6186

71:                                               ; preds = %65
    #dbg_value(i32 1, !6073, !DIExpression(), !6084)
  %72 = tail call ptr @getenv(ptr noundef nonnull @.str) #5, !dbg !6187
  %73 = icmp eq ptr %72, null, !dbg !6191
  br i1 %73, label %80, label %74, !dbg !6192

74:                                               ; preds = %71
  %75 = load i32, ptr %0, align 4, !dbg !6193
  %76 = fmul float %55, 1.000000e+03, !dbg !6194
  %77 = fptosi float %76 to i32, !dbg !6195
  tail call void @Port_Dbg3(ptr noundef nonnull @.str.1, i32 noundef %75, i32 noundef %77, i32 noundef 217, i32 noundef 220) #5, !dbg !6196
  br label %80, !dbg !6196

78:                                               ; preds = %45, %48, %51, %35
    #dbg_value(i32 poison, !6073, !DIExpression(), !6084)
  %79 = tail call float @BtlAct_GetHeight(ptr noundef %0) #5, !dbg !6197
    #dbg_value(float %55, !6075, !DIExpression(), !6173)
  br label %80, !dbg !6198

80:                                               ; preds = %71, %74, %78
    #dbg_value(i32 poison, !6073, !DIExpression(), !6084)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 220) #5, !dbg !6199
  %81 = tail call i32 @BtlChar_IsFree(ptr noundef %0) #5, !dbg !6202
  %82 = icmp eq i32 %81, 0, !dbg !6204
  br i1 %82, label %93, label %83, !dbg !6205

83:                                               ; preds = %80
  %84 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 30) #5, !dbg !6206
  %85 = icmp eq i32 %84, 0, !dbg !6207
  br i1 %85, label %86, label %93, !dbg !6208

86:                                               ; preds = %83
  tail call void @BtlColl_AddActionBit(ptr noundef %0, i32 noundef 37) #5, !dbg !6209
  %87 = tail call i32 @BtlInput_IsHeld(ptr noundef %0, i32 noundef 240) #5, !dbg !6211
  %88 = icmp eq i32 %87, 0, !dbg !6213
  br i1 %88, label %93, label %89, !dbg !6214

89:                                               ; preds = %86
  %90 = tail call i32 @BtlParam_CanFly(ptr noundef %0) #5, !dbg !6215
  %91 = icmp eq i32 %90, 0, !dbg !6218
  %92 = select i1 %91, i32 37, i32 39
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %92) #5, !dbg !6219
  br label %93, !dbg !6220

93:                                               ; preds = %89, %86, %83, %80
  %94 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef %0) #5, !dbg !6220
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 208, !dbg !6222
  %96 = load i32, ptr addrspace(271) %95, align 4, !dbg !6222
  %97 = and i32 %96, 64, !dbg !6223
  %98 = icmp eq i32 %97, 0, !dbg !6224
  br i1 %98, label %124, label %99, !dbg !6225

99:                                               ; preds = %93
  %100 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef %0) #5, !dbg !6226
    #dbg_value(ptr addrspace(271) %100, !6071, !DIExpression(), !6084)
  %101 = tail call float @BtlStage_GetBottom() #5, !dbg !6228
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 4, !dbg !6230
  %103 = load float, ptr addrspace(271) %102, align 4, !dbg !6230
  %104 = fcmp olt float %101, %103, !dbg !6231
  br i1 %104, label %105, label %124, !dbg !6232

105:                                              ; preds = %99
    #dbg_value(ptr %0, !4134, !DIExpression(), !6233)
    #dbg_value(ptr null, !4135, !DIExpression(), !6233)
  %106 = tail call i32 @Battle_GetMode() #5, !dbg !6237
  %107 = icmp eq i32 %106, 1, !dbg !6238
  br i1 %107, label %108, label %111, !dbg !6239

108:                                              ; preds = %105
  %109 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 270) #5, !dbg !6240
  %110 = icmp eq i32 %109, 0, !dbg !6241
  br i1 %110, label %124, label %111, !dbg !6242

111:                                              ; preds = %108, %105
  %112 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 3) #5, !dbg !6243
  %113 = icmp eq i32 %112, 0, !dbg !6244
  br i1 %113, label %124, label %114, !dbg !6245

114:                                              ; preds = %111
  %115 = tail call i32 @BtlChar_IsDead(ptr noundef %0) #5, !dbg !6246
  %116 = icmp eq i32 %115, 0, !dbg !6247
  br i1 %116, label %124, label %117, !dbg !6248

117:                                              ; preds = %114
  %118 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 175) #5, !dbg !6249
  %119 = icmp eq i32 %118, 0, !dbg !6250
  br i1 %119, label %120, label %124, !dbg !6251

120:                                              ; preds = %117
  %121 = tail call i32 @Port_TagBenchAlive(ptr noundef %0) #5, !dbg !6252
  %122 = icmp sgt i32 %121, 0, !dbg !6253
  br i1 %122, label %123, label %124, !dbg !6254

123:                                              ; preds = %120
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 246) #5, !dbg !6255
  br label %124, !dbg !6257

124:                                              ; preds = %120, %108, %111, %117, %114, %54, %58, %61, %65, %93, %123, %99
  %125 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #5, !dbg !6258
  %126 = icmp eq i32 %125, 0, !dbg !6259
  br i1 %126, label %129, label %127, !dbg !6260

127:                                              ; preds = %124
  %128 = tail call i32 @BtlAct_GetDownAction(ptr noundef %0) #5, !dbg !6261
    #dbg_value(i32 %128, !6079, !DIExpression(), !6262)
    #dbg_value(ptr %0, !6083, !DIExpression(), !6262)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %128) #5, !dbg !6263
  br label %129, !dbg !6264

129:                                              ; preds = %127, %124
  %130 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 22) #5, !dbg !6265
  %131 = icmp eq i32 %130, 0, !dbg !6267
  br i1 %131, label %136, label %132, !dbg !6268

132:                                              ; preds = %129
  %133 = tail call i32 @BtlChar_IsFree(ptr noundef %0) #5, !dbg !6269
  %134 = icmp eq i32 %133, 0, !dbg !6272
  br i1 %134, label %136, label %135, !dbg !6273

135:                                              ; preds = %132
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 230) #5, !dbg !6274
  br label %136, !dbg !6276

136:                                              ; preds = %132, %135, %129
  %137 = tail call i32 @BtlInput_IsPressed(ptr noundef %0, i32 noundef 1048576) #5, !dbg !6277
  %138 = icmp eq i32 %137, 0, !dbg !6279
  br i1 %138, label %155, label %139, !dbg !6280

139:                                              ; preds = %136
  %140 = tail call i32 @BtlChar_IsFree(ptr noundef %0) #5, !dbg !6281
  %141 = icmp eq i32 %140, 0, !dbg !6284
  br i1 %141, label %155, label %142, !dbg !6285

142:                                              ; preds = %139
  %143 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 29) #5, !dbg !6286
  %144 = icmp eq i32 %143, 0, !dbg !6289
  br i1 %144, label %145, label %155, !dbg !6290

145:                                              ; preds = %142
  %146 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef %0) #5, !dbg !6291
  %147 = getelementptr inbounds nuw i8, ptr %146, i64 40, !dbg !6294
  %148 = load i32, ptr %147, align 4, !dbg !6294
  %149 = icmp eq i32 %148, 0, !dbg !6295
  br i1 %149, label %154, label %150, !dbg !6296

150:                                              ; preds = %145
  %151 = getelementptr inbounds nuw i8, ptr %0, i64 4096, !dbg !6297
  %152 = load i32, ptr %151, align 4, !dbg !6297
  %153 = icmp slt i32 %152, 1, !dbg !6298
  br i1 %153, label %154, label %155, !dbg !6299

154:                                              ; preds = %150, %145
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 230) #5, !dbg !6300
  br label %155, !dbg !6302

155:                                              ; preds = %19, %25, %28, %22, %14, %3, %2, %136, %142, %154, %150, %139
  ret i32 undef, !dbg !6303
}

; Function Attrs: noimplicitfloat
declare !dbg !6304 dso_local i32 @Port_StoryActive() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !6305 dso_local ptr @getenv(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !6311 dso_local void @Port_Dbg3(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !6314 dso_local float @BtlStage_GetBottom() local_unnamed_addr #2

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #6 = { nobuiltin noimplicitfloat "no-builtins" }
attributes #7 = { nounwind }

!llvm.dbg.cu = !{!12}
!llvm.module.flags = !{!209, !210, !211, !212, !213, !214, !215}
!llvm.ident = !{!216}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(scope: null, file: !2, line: 3555, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "/src/src/battle/btl_act_a.c", directory: "")
!3 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 160, elements: !5)
!4 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!5 = !{!6}
!6 = !DISubrange(count: 20)
!7 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression())
!8 = distinct !DIGlobalVariable(scope: null, file: !2, line: 3555, type: !9, isLocal: true, isDefinition: true)
!9 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 192, elements: !10)
!10 = !{!11}
!11 = !DISubrange(count: 24)
!12 = distinct !DICompileUnit(language: DW_LANG_C89, file: !13, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !14, globals: !208, splitDebugInlining: false, nameTableKind: None)
!13 = !DIFile(filename: "port/build/obj_win64/battle_btl_act_a.i", directory: "/tmp/bt3")
!14 = !{!15, !18, !104, !107, !110, !113, !116, !121, !124, !127, !166, !169, !172, !175, !179, !182, !185, !186, !204, !27, !28}
!15 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !16, line: 21, baseType: !17)
!16 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3")
!17 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 32)
!19 = !DISubroutineType(types: !20)
!20 = !{null, !21, !27, !15}
!21 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !22, size: 64)
!22 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlActBChr", file: !23, line: 97, baseType: !24)
!23 = !DIFile(filename: "include/battle/btl_act_b.h", directory: "/tmp/bt3")
!24 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlActBChr", file: !23, line: 69, size: 45056, elements: !25)
!25 = !{!26, !29, !30, !31, !32, !38, !40, !44, !45, !49, !76, !80, !81, !85, !86, !90, !91, !92, !93, !95, !96, !97, !98, !99, !100}
!26 = !DIDerivedType(tag: DW_TAG_member, name: "player", scope: !24, file: !23, line: 70, baseType: !27, size: 32)
!27 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !16, line: 17, baseType: !28)
!28 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!29 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !24, file: !23, line: 71, baseType: !27, size: 32, offset: 32)
!30 = !DIDerivedType(tag: DW_TAG_member, name: "side", scope: !24, file: !23, line: 72, baseType: !27, size: 32, offset: 64)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !24, file: !23, line: 73, baseType: !27, size: 32, offset: 96)
!32 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !24, file: !23, line: 74, baseType: !33, size: 7680, offset: 128)
!33 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 7680, elements: !36)
!34 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !16, line: 14, baseType: !35)
!35 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!36 = !{!37}
!37 = !DISubrange(count: 960)
!38 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !24, file: !23, line: 75, baseType: !39, size: 640, offset: 7808)
!39 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 640, elements: !5)
!40 = !DIDerivedType(tag: DW_TAG_member, name: "unk420", scope: !24, file: !23, line: 77, baseType: !41, size: 10784, offset: 8448)
!41 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 10784, elements: !42)
!42 = !{!43}
!43 = !DISubrange(count: 1348)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "actionFrame", scope: !24, file: !23, line: 78, baseType: !27, size: 32, offset: 19232)
!45 = !DIDerivedType(tag: DW_TAG_member, name: "unk968", scope: !24, file: !23, line: 79, baseType: !46, size: 7296, offset: 19264)
!46 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 7296, elements: !47)
!47 = !{!48}
!48 = !DISubrange(count: 912)
!49 = !DIDerivedType(tag: DW_TAG_member, name: "attack", scope: !24, file: !23, line: 80, baseType: !50, size: 288, offset: 26560)
!50 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlActBAttack", file: !23, line: 55, baseType: !51)
!51 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlActBAttack", file: !23, line: 42, size: 288, elements: !52)
!52 = !{!53, !54, !60, !63, !64, !65, !67, !71, !72, !73, !74, !75}
!53 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !51, file: !23, line: 43, baseType: !27, size: 32)
!54 = !DIDerivedType(tag: DW_TAG_member, name: "motion", scope: !51, file: !23, line: 44, baseType: !55, size: 32, offset: 32)
!55 = !DICompositeType(tag: DW_TAG_array_type, baseType: !56, size: 32, elements: !58)
!56 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !16, line: 15, baseType: !57)
!57 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!58 = !{!59}
!59 = !DISubrange(count: 2)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "parts", scope: !51, file: !23, line: 45, baseType: !61, size: 8, offset: 64)
!61 = !DIDerivedType(tag: DW_TAG_typedef, name: "s8", file: !16, line: 13, baseType: !62)
!62 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!63 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !51, file: !23, line: 46, baseType: !61, size: 8, offset: 72)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "cut", scope: !51, file: !23, line: 47, baseType: !61, size: 8, offset: 80)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "follow", scope: !51, file: !23, line: 48, baseType: !66, size: 16, offset: 88)
!66 = !DICompositeType(tag: DW_TAG_array_type, baseType: !61, size: 16, elements: !58)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "padD", scope: !51, file: !23, line: 49, baseType: !68, size: 24, offset: 104)
!68 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 24, elements: !69)
!69 = !{!70}
!70 = !DISubrange(count: 3)
!71 = !DIDerivedType(tag: DW_TAG_member, name: "rate", scope: !51, file: !23, line: 50, baseType: !15, size: 32, offset: 128)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !51, file: !23, line: 51, baseType: !15, size: 32, offset: 160)
!73 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !51, file: !23, line: 52, baseType: !15, size: 32, offset: 192)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !51, file: !23, line: 53, baseType: !15, size: 32, offset: 224)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !51, file: !23, line: 54, baseType: !27, size: 32, offset: 256)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "unkD1C", scope: !24, file: !23, line: 81, baseType: !77, size: 608, offset: 26848)
!77 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 608, elements: !78)
!78 = !{!79}
!79 = !DISubrange(count: 76)
!80 = !DIDerivedType(tag: DW_TAG_member, name: "unkD68", scope: !24, file: !23, line: 82, baseType: !27, size: 32, offset: 27456)
!81 = !DIDerivedType(tag: DW_TAG_member, name: "unkD6C", scope: !24, file: !23, line: 83, baseType: !82, size: 96, offset: 27488)
!82 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 96, elements: !83)
!83 = !{!84}
!84 = !DISubrange(count: 12)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "unkD78", scope: !24, file: !23, line: 84, baseType: !15, size: 32, offset: 27584)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "unkD7C", scope: !24, file: !23, line: 85, baseType: !87, size: 4576, offset: 27616)
!87 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 4576, elements: !88)
!88 = !{!89}
!89 = !DISubrange(count: 572)
!90 = !DIDerivedType(tag: DW_TAG_member, name: "animCycle", scope: !24, file: !23, line: 86, baseType: !27, size: 32, offset: 32192)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "unkFBC", scope: !24, file: !23, line: 87, baseType: !82, size: 96, offset: 32224)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "unkFC8", scope: !24, file: !23, line: 88, baseType: !15, size: 32, offset: 32320)
!93 = !DIDerivedType(tag: DW_TAG_member, name: "unkFCC", scope: !24, file: !23, line: 90, baseType: !94, size: 160, offset: 32352)
!94 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 160, elements: !5)
!95 = !DIDerivedType(tag: DW_TAG_member, name: "unkFE0", scope: !24, file: !23, line: 91, baseType: !27, size: 32, offset: 32512)
!96 = !DIDerivedType(tag: DW_TAG_member, name: "unkFE4", scope: !24, file: !23, line: 92, baseType: !82, size: 96, offset: 32544)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "unkFF0", scope: !24, file: !23, line: 93, baseType: !27, size: 32, offset: 32640)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "unkFF4", scope: !24, file: !23, line: 94, baseType: !82, size: 96, offset: 32672)
!99 = !DIDerivedType(tag: DW_TAG_member, name: "unk1000", scope: !24, file: !23, line: 95, baseType: !27, size: 32, offset: 32768)
!100 = !DIDerivedType(tag: DW_TAG_member, name: "unk1004", scope: !24, file: !23, line: 96, baseType: !101, size: 12256, offset: 32800)
!101 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 12256, elements: !102)
!102 = !{!103}
!103 = !DISubrange(count: 1532)
!104 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !105, size: 32)
!105 = !DISubroutineType(types: !106)
!106 = !{null, !21}
!107 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !108, size: 32)
!108 = !DISubroutineType(types: !109)
!109 = !{!27, !21, !27}
!110 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !111, size: 32)
!111 = !DISubroutineType(types: !112)
!112 = !{null, !21, !27}
!113 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !114, size: 32)
!114 = !DISubroutineType(types: !115)
!115 = !{null, !21, !27, !27, !27, !15, !15}
!116 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !117, size: 32)
!117 = !DISubroutineType(types: !118)
!118 = !{!27, !21, !119}
!119 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !16, line: 18, baseType: !120)
!120 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!121 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !122, size: 32)
!122 = !DISubroutineType(types: !123)
!123 = !{!15, !21}
!124 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !125, size: 32)
!125 = !DISubroutineType(types: !126)
!126 = !{!27, !21}
!127 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !128, size: 32)
!128 = !DISubroutineType(types: !129)
!129 = !{!130, !21}
!130 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !131, size: 32)
!131 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlActBPose", file: !23, line: 33, baseType: !132)
!132 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlActBPose", file: !23, line: 14, size: 1696, elements: !133)
!133 = !{!134, !143, !144, !145, !146, !147, !151, !152, !153, !154, !155, !156, !157, !158, !159, !163, !164, !165}
!134 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !132, file: !23, line: 15, baseType: !135, size: 128)
!135 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !136, line: 13, baseType: !137)
!136 = !DIFile(filename: "include/sys/math3d.h", directory: "/tmp/bt3")
!137 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !136, line: 8, size: 128, elements: !138)
!138 = !{!139, !140, !141, !142}
!139 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !137, file: !136, line: 9, baseType: !17, size: 32)
!140 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !137, file: !136, line: 10, baseType: !17, size: 32, offset: 32)
!141 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !137, file: !136, line: 11, baseType: !17, size: 32, offset: 64)
!142 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !137, file: !136, line: 12, baseType: !17, size: 32, offset: 96)
!143 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !132, file: !23, line: 16, baseType: !135, size: 128, offset: 128)
!144 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !132, file: !23, line: 17, baseType: !135, size: 128, offset: 256)
!145 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !132, file: !23, line: 18, baseType: !135, size: 128, offset: 384)
!146 = !DIDerivedType(tag: DW_TAG_member, name: "moved", scope: !132, file: !23, line: 19, baseType: !135, size: 128, offset: 512)
!147 = !DIDerivedType(tag: DW_TAG_member, name: "unk50", scope: !132, file: !23, line: 20, baseType: !148, size: 256, offset: 640)
!148 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 256, elements: !149)
!149 = !{!150}
!150 = !DISubrange(count: 32)
!151 = !DIDerivedType(tag: DW_TAG_member, name: "impulse", scope: !132, file: !23, line: 21, baseType: !135, size: 128, offset: 896)
!152 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !132, file: !23, line: 22, baseType: !135, size: 128, offset: 1024)
!153 = !DIDerivedType(tag: DW_TAG_member, name: "pitch", scope: !132, file: !23, line: 23, baseType: !15, size: 32, offset: 1152)
!154 = !DIDerivedType(tag: DW_TAG_member, name: "yaw", scope: !132, file: !23, line: 24, baseType: !15, size: 32, offset: 1184)
!155 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !132, file: !23, line: 25, baseType: !15, size: 32, offset: 1216)
!156 = !DIDerivedType(tag: DW_TAG_member, name: "fallSpeed", scope: !132, file: !23, line: 26, baseType: !15, size: 32, offset: 1248)
!157 = !DIDerivedType(tag: DW_TAG_member, name: "leanX", scope: !132, file: !23, line: 27, baseType: !15, size: 32, offset: 1280)
!158 = !DIDerivedType(tag: DW_TAG_member, name: "leanZ", scope: !132, file: !23, line: 28, baseType: !15, size: 32, offset: 1312)
!159 = !DIDerivedType(tag: DW_TAG_member, name: "unkA8", scope: !132, file: !23, line: 29, baseType: !160, size: 64, offset: 1344)
!160 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 64, elements: !161)
!161 = !{!162}
!162 = !DISubrange(count: 8)
!163 = !DIDerivedType(tag: DW_TAG_member, name: "ground", scope: !132, file: !23, line: 30, baseType: !135, size: 128, offset: 1408)
!164 = !DIDerivedType(tag: DW_TAG_member, name: "groundNormal", scope: !132, file: !23, line: 31, baseType: !135, size: 128, offset: 1536)
!165 = !DIDerivedType(tag: DW_TAG_member, name: "groundFlags", scope: !132, file: !23, line: 32, baseType: !27, size: 32, offset: 1664)
!166 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !167, size: 32)
!167 = !DISubroutineType(types: !168)
!168 = !{null, !21, !27, !27}
!169 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !170, size: 32)
!170 = !DISubroutineType(types: !171)
!171 = !{null, !21, !15}
!172 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !173, size: 32)
!173 = !DISubroutineType(types: !174)
!174 = !{!27, !21, !27, !15, !27}
!175 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !176, size: 32)
!176 = !DISubroutineType(types: !177)
!177 = !{null, !21, !178}
!178 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !50, size: 64)
!179 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !180, size: 32)
!180 = !DISubroutineType(types: !181)
!181 = !{!27, !21, !27, !27}
!182 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !183, size: 32)
!183 = !DISubroutineType(types: !184)
!184 = !{null, !21, !15, !15}
!185 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 32)
!186 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !187, size: 32)
!187 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlActBObj", file: !23, line: 66, baseType: !188)
!188 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlActBObj", file: !23, line: 63, size: 45856, elements: !189)
!189 = !{!190, !194}
!190 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !188, file: !23, line: 64, baseType: !191, size: 45824)
!191 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 45824, elements: !192)
!192 = !{!193}
!193 = !DISubrange(count: 5728)
!194 = !DIDerivedType(tag: DW_TAG_member, name: "unk1660", scope: !188, file: !23, line: 65, baseType: !195, size: 32, offset: 45824)
!195 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !196, size: 32)
!196 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlActBObjSub", file: !23, line: 61, baseType: !197)
!197 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlActBObjSub", file: !23, line: 58, size: 787232, elements: !198)
!198 = !{!199, !203}
!199 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !197, file: !23, line: 59, baseType: !200, size: 787200)
!200 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 787200, elements: !201)
!201 = !{!202}
!202 = !DISubrange(count: 98400)
!203 = !DIDerivedType(tag: DW_TAG_member, name: "unk18060", scope: !197, file: !23, line: 60, baseType: !27, size: 32, offset: 787200)
!204 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !205, size: 32)
!205 = !DISubroutineType(types: !206)
!206 = !{!207, !21}
!207 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!208 = !{!0, !7}
!209 = !{i32 7, !"Dwarf Version", i32 4}
!210 = !{i32 2, !"Debug Info Version", i32 3}
!211 = !{i32 1, !"wchar_size", i32 2}
!212 = !{i32 8, !"PIC Level", i32 2}
!213 = !{i32 7, !"uwtable", i32 2}
!214 = !{i32 1, !"MaxTLSAlign", i32 65536}
!215 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!216 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!217 = distinct !DISubprogram(name: "BtlAct_WaitHandler", scope: !2, file: !2, line: 114, type: !218, scopeLine: 114, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !292, keyInstructions: true)
!218 = !DISubroutineType(types: !219)
!219 = !{!27, !220, !27}
!220 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !221, size: 64)
!221 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlActAChr", file: !222, line: 82, baseType: !223)
!222 = !DIFile(filename: "include/battle/btl_act_a.h", directory: "/tmp/bt3")
!223 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlActAChr", file: !222, line: 51, size: 45056, elements: !224)
!224 = !{!225, !226, !227, !228, !229, !230, !234, !238, !242, !243, !247, !248, !249, !266, !270, !271, !272, !273, !274, !275, !276, !277, !278, !279, !280, !281, !282, !283, !287, !288}
!225 = !DIDerivedType(tag: DW_TAG_member, name: "player", scope: !223, file: !222, line: 52, baseType: !27, size: 32)
!226 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !223, file: !222, line: 53, baseType: !27, size: 32, offset: 32)
!227 = !DIDerivedType(tag: DW_TAG_member, name: "side", scope: !223, file: !222, line: 54, baseType: !27, size: 32, offset: 64)
!228 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !223, file: !222, line: 55, baseType: !27, size: 32, offset: 96)
!229 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !223, file: !222, line: 56, baseType: !33, size: 7680, offset: 128)
!230 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !223, file: !222, line: 57, baseType: !231, size: 192, offset: 7808)
!231 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 192, elements: !232)
!232 = !{!233}
!233 = !DISubrange(count: 6)
!234 = !DIDerivedType(tag: DW_TAG_member, name: "workF", scope: !223, file: !222, line: 58, baseType: !235, size: 448, offset: 8000)
!235 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 448, elements: !236)
!236 = !{!237}
!237 = !DISubrange(count: 14)
!238 = !DIDerivedType(tag: DW_TAG_member, name: "unk420", scope: !223, file: !222, line: 59, baseType: !239, size: 1088, offset: 8448)
!239 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 1088, elements: !240)
!240 = !{!241}
!241 = !DISubrange(count: 136)
!242 = !DIDerivedType(tag: DW_TAG_member, name: "camSide", scope: !223, file: !222, line: 60, baseType: !15, size: 32, offset: 9536)
!243 = !DIDerivedType(tag: DW_TAG_member, name: "unk4AC", scope: !223, file: !222, line: 61, baseType: !244, size: 9664, offset: 9568)
!244 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 9664, elements: !245)
!245 = !{!246}
!246 = !DISubrange(count: 1208)
!247 = !DIDerivedType(tag: DW_TAG_member, name: "actionFrame", scope: !223, file: !222, line: 62, baseType: !27, size: 32, offset: 19232)
!248 = !DIDerivedType(tag: DW_TAG_member, name: "unk968", scope: !223, file: !222, line: 63, baseType: !46, size: 7296, offset: 19264)
!249 = !DIDerivedType(tag: DW_TAG_member, name: "attack", scope: !223, file: !222, line: 64, baseType: !250, size: 288, offset: 26560)
!250 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlActAAttack", file: !222, line: 39, baseType: !251)
!251 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlActAAttack", file: !222, line: 25, size: 288, elements: !252)
!252 = !{!253, !254, !255, !256, !257, !258, !259, !260, !261, !262, !263, !264, !265}
!253 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !251, file: !222, line: 26, baseType: !27, size: 32)
!254 = !DIDerivedType(tag: DW_TAG_member, name: "motion", scope: !251, file: !222, line: 27, baseType: !56, size: 16, offset: 32)
!255 = !DIDerivedType(tag: DW_TAG_member, name: "motion2", scope: !251, file: !222, line: 28, baseType: !56, size: 16, offset: 48)
!256 = !DIDerivedType(tag: DW_TAG_member, name: "parts", scope: !251, file: !222, line: 29, baseType: !61, size: 8, offset: 64)
!257 = !DIDerivedType(tag: DW_TAG_member, name: "unk9", scope: !251, file: !222, line: 30, baseType: !34, size: 8, offset: 72)
!258 = !DIDerivedType(tag: DW_TAG_member, name: "cut", scope: !251, file: !222, line: 31, baseType: !61, size: 8, offset: 80)
!259 = !DIDerivedType(tag: DW_TAG_member, name: "follow", scope: !251, file: !222, line: 32, baseType: !66, size: 16, offset: 88)
!260 = !DIDerivedType(tag: DW_TAG_member, name: "padD", scope: !251, file: !222, line: 33, baseType: !68, size: 24, offset: 104)
!261 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !251, file: !222, line: 34, baseType: !15, size: 32, offset: 128)
!262 = !DIDerivedType(tag: DW_TAG_member, name: "cancelAt", scope: !251, file: !222, line: 35, baseType: !15, size: 32, offset: 160)
!263 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !251, file: !222, line: 36, baseType: !15, size: 32, offset: 192)
!264 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !251, file: !222, line: 37, baseType: !15, size: 32, offset: 224)
!265 = !DIDerivedType(tag: DW_TAG_member, name: "chained", scope: !251, file: !222, line: 38, baseType: !27, size: 32, offset: 256)
!266 = !DIDerivedType(tag: DW_TAG_member, name: "unkD1C", scope: !223, file: !222, line: 65, baseType: !267, size: 544, offset: 26848)
!267 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 544, elements: !268)
!268 = !{!269}
!269 = !DISubrange(count: 68)
!270 = !DIDerivedType(tag: DW_TAG_member, name: "unkD60", scope: !223, file: !222, line: 66, baseType: !27, size: 32, offset: 27392)
!271 = !DIDerivedType(tag: DW_TAG_member, name: "unkD64", scope: !223, file: !222, line: 67, baseType: !27, size: 32, offset: 27424)
!272 = !DIDerivedType(tag: DW_TAG_member, name: "unkD68", scope: !223, file: !222, line: 68, baseType: !27, size: 32, offset: 27456)
!273 = !DIDerivedType(tag: DW_TAG_member, name: "unkD6C", scope: !223, file: !222, line: 69, baseType: !27, size: 32, offset: 27488)
!274 = !DIDerivedType(tag: DW_TAG_member, name: "unkD70", scope: !223, file: !222, line: 70, baseType: !27, size: 32, offset: 27520)
!275 = !DIDerivedType(tag: DW_TAG_member, name: "unkD74", scope: !223, file: !222, line: 71, baseType: !27, size: 32, offset: 27552)
!276 = !DIDerivedType(tag: DW_TAG_member, name: "unkD78", scope: !223, file: !222, line: 72, baseType: !15, size: 32, offset: 27584)
!277 = !DIDerivedType(tag: DW_TAG_member, name: "unkD7C", scope: !223, file: !222, line: 73, baseType: !15, size: 32, offset: 27616)
!278 = !DIDerivedType(tag: DW_TAG_member, name: "unkD80", scope: !223, file: !222, line: 74, baseType: !27, size: 32, offset: 27648)
!279 = !DIDerivedType(tag: DW_TAG_member, name: "unkD84", scope: !223, file: !222, line: 75, baseType: !27, size: 32, offset: 27680)
!280 = !DIDerivedType(tag: DW_TAG_member, name: "unkD88", scope: !223, file: !222, line: 76, baseType: !27, size: 32, offset: 27712)
!281 = !DIDerivedType(tag: DW_TAG_member, name: "unkD8C", scope: !223, file: !222, line: 77, baseType: !27, size: 32, offset: 27744)
!282 = !DIDerivedType(tag: DW_TAG_member, name: "attackId", scope: !223, file: !222, line: 78, baseType: !27, size: 32, offset: 27776)
!283 = !DIDerivedType(tag: DW_TAG_member, name: "unkD94", scope: !223, file: !222, line: 79, baseType: !284, size: 11776, offset: 27808)
!284 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 11776, elements: !285)
!285 = !{!286}
!286 = !DISubrange(count: 1472)
!287 = !DIDerivedType(tag: DW_TAG_member, name: "unk1354", scope: !223, file: !222, line: 80, baseType: !27, size: 32, offset: 39584)
!288 = !DIDerivedType(tag: DW_TAG_member, name: "unk1358", scope: !223, file: !222, line: 81, baseType: !289, size: 5440, offset: 39616)
!289 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 5440, elements: !290)
!290 = !{!291}
!291 = !DISubrange(count: 680)
!292 = !{!293, !294, !295, !296, !297}
!293 = !DILocalVariable(name: "chr", arg: 1, scope: !217, file: !2, line: 114, type: !220)
!294 = !DILocalVariable(name: "phase", arg: 2, scope: !217, file: !2, line: 114, type: !27)
!295 = !DILocalVariable(name: "anim", scope: !217, file: !2, line: 115, type: !27)
!296 = !DILocalVariable(name: "air", scope: !217, file: !2, line: 116, type: !27)
!297 = !DILocalVariable(name: "turn", scope: !217, file: !2, line: 117, type: !15)
!298 = !DILocation(line: 0, scope: !217)
!299 = !DILocation(line: 119, column: 15, scope: !300, atomGroup: 1, atomRank: 1)
!300 = distinct !DILexicalBlock(scope: !217, file: !2, line: 119, column: 9)
!301 = !DILocation(line: 121, column: 31, scope: !302)
!302 = distinct !DILexicalBlock(scope: !300, file: !2, line: 119, column: 21)
!303 = !DILocation(line: 121, column: 29, scope: !302, atomGroup: 3, atomRank: 3)
!304 = !DILocation(line: 122, column: 17, scope: !302, atomGroup: 4, atomRank: 2)
!305 = !DILocation(line: 122, column: 9, scope: !302, atomGroup: 4, atomRank: 1)
!306 = !DILocation(line: 124, column: 24, scope: !307, atomGroup: 5, atomRank: 2)
!307 = distinct !DILexicalBlock(scope: !302, file: !2, line: 122, column: 41)
!308 = !DILocation(line: 125, column: 17, scope: !307, atomGroup: 6, atomRank: 1)
!309 = !DILocation(line: 127, column: 24, scope: !307, atomGroup: 7, atomRank: 2)
!310 = !DILocation(line: 128, column: 17, scope: !307, atomGroup: 8, atomRank: 1)
!311 = !DILocation(line: 131, column: 17, scope: !307, atomGroup: 10, atomRank: 1)
!312 = !DILocation(line: 134, column: 17, scope: !307, atomGroup: 12, atomRank: 1)
!313 = !DILocation(line: 0, scope: !302)
!314 = !DILocation(line: 137, column: 9, scope: !302)
!315 = !DILocation(line: 138, column: 9, scope: !302)
!316 = !DILocation(line: 139, column: 9, scope: !302)
!317 = !DILocation(line: 140, column: 9, scope: !302)
!318 = !DILocation(line: 140, column: 30, scope: !302)
!319 = !DILocation(line: 140, column: 36, scope: !302, atomGroup: 14, atomRank: 1)
!320 = !DILocation(line: 141, column: 9, scope: !302)
!321 = !DILocation(line: 141, column: 30, scope: !302)
!322 = !DILocation(line: 141, column: 37, scope: !302, atomGroup: 15, atomRank: 1)
!323 = !DILocation(line: 142, column: 9, scope: !302)
!324 = !DILocation(line: 143, column: 9, scope: !302)
!325 = !DILocation(line: 144, column: 9, scope: !302)
!326 = !DILocation(line: 146, column: 15, scope: !327, atomGroup: 16, atomRank: 1)
!327 = distinct !DILexicalBlock(scope: !217, file: !2, line: 146, column: 9)
!328 = !DILocation(line: 147, column: 9, scope: !329)
!329 = distinct !DILexicalBlock(scope: !327, file: !2, line: 146, column: 21)
!330 = !DILocation(line: 148, column: 9, scope: !329)
!331 = !DILocation(line: 149, column: 9, scope: !329)
!332 = !DILocation(line: 150, column: 9, scope: !329)
!333 = !DILocation(line: 151, column: 29, scope: !334)
!334 = distinct !DILexicalBlock(scope: !329, file: !2, line: 151, column: 13)
!335 = !DILocation(line: 151, column: 27, scope: !334, atomGroup: 17, atomRank: 2)
!336 = !DILocation(line: 151, column: 27, scope: !334, atomGroup: 17, atomRank: 1)
!337 = !DILocation(line: 152, column: 13, scope: !338)
!338 = distinct !DILexicalBlock(scope: !334, file: !2, line: 151, column: 52)
!339 = !DILocation(line: 153, column: 9, scope: !338)
!340 = !DILocation(line: 154, column: 13, scope: !341)
!341 = distinct !DILexicalBlock(scope: !334, file: !2, line: 153, column: 16)
!342 = !DILocation(line: 158, column: 13, scope: !343)
!343 = distinct !DILexicalBlock(scope: !344, file: !2, line: 158, column: 13)
!344 = distinct !DILexicalBlock(scope: !345, file: !2, line: 157, column: 21)
!345 = distinct !DILexicalBlock(scope: !217, file: !2, line: 157, column: 9)
!346 = !DILocation(line: 158, column: 13, scope: !343, atomGroup: 19, atomRank: 2)
!347 = !DILocation(line: 158, column: 13, scope: !343, atomGroup: 19, atomRank: 1)
!348 = !DILocation(line: 159, column: 13, scope: !349)
!349 = distinct !DILexicalBlock(scope: !343, file: !2, line: 158, column: 47)
!350 = !DILocation(line: 160, column: 9, scope: !349)
!351 = !DILocation(line: 161, column: 13, scope: !352)
!352 = distinct !DILexicalBlock(scope: !344, file: !2, line: 161, column: 13)
!353 = !DILocation(line: 161, column: 13, scope: !352, atomGroup: 20, atomRank: 2)
!354 = !DILocation(line: 161, column: 13, scope: !352, atomGroup: 20, atomRank: 1)
!355 = !DILocation(line: 162, column: 13, scope: !356)
!356 = distinct !DILexicalBlock(scope: !352, file: !2, line: 161, column: 47)
!357 = !DILocation(line: 163, column: 9, scope: !356)
!358 = !DILocation(line: 165, column: 1, scope: !217, atomGroup: 21, atomRank: 1)
!359 = !DISubprogram(name: "BtlAct_GetHeight", scope: !2, file: !2, line: 26, type: !360, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!360 = !DISubroutineType(types: !361)
!361 = !{!15, !220}
!362 = !DISubprogram(name: "BtlAct_GetCurrent", scope: !2, file: !2, line: 25, type: !363, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!363 = !DISubroutineType(types: !364)
!364 = !{!27, !220}
!365 = !DISubprogram(name: "BtlAnim_Play", scope: !2, file: !2, line: 44, type: !366, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!366 = !DISubroutineType(types: !367)
!367 = !{null, !220, !27, !15}
!368 = !DISubprogram(name: "BtlChar_SetHeldFlag", scope: !2, file: !2, line: 57, type: !369, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!369 = !DISubroutineType(types: !370)
!370 = !{null, !220, !119}
!371 = !DISubprogram(name: "BtlChar_SetFlag", scope: !2, file: !2, line: 55, type: !369, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!372 = !DISubprogram(name: "BtlChar_GetPos", scope: !2, file: !2, line: 52, type: !373, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!373 = !DISubroutineType(types: !374)
!374 = !{!375, !220}
!375 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !376, size: 64)
!376 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlActAPose", file: !222, line: 22, baseType: !377)
!377 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlActAPose", file: !222, line: 13, size: 1280, elements: !378)
!378 = !{!379, !380, !381, !385, !386, !387, !388, !389}
!379 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !377, file: !222, line: 14, baseType: !135, size: 128)
!380 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !377, file: !222, line: 15, baseType: !135, size: 128, offset: 128)
!381 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !377, file: !222, line: 16, baseType: !382, size: 768, offset: 256)
!382 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 768, elements: !383)
!383 = !{!384}
!384 = !DISubrange(count: 96)
!385 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !377, file: !222, line: 17, baseType: !135, size: 128, offset: 1024)
!386 = !DIDerivedType(tag: DW_TAG_member, name: "pitch", scope: !377, file: !222, line: 18, baseType: !15, size: 32, offset: 1152)
!387 = !DIDerivedType(tag: DW_TAG_member, name: "yaw", scope: !377, file: !222, line: 19, baseType: !15, size: 32, offset: 1184)
!388 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !377, file: !222, line: 20, baseType: !15, size: 32, offset: 1216)
!389 = !DIDerivedType(tag: DW_TAG_member, name: "vspeed", scope: !377, file: !222, line: 21, baseType: !15, size: 32, offset: 1248)
!390 = !DISubprogram(name: "BtlMove_TurnYaw", scope: !2, file: !2, line: 81, type: !366, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!391 = !DISubprogram(name: "BtlMove_TurnPitch", scope: !2, file: !2, line: 80, type: !366, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!392 = !DISubprogram(name: "BtlMove_TurnModelYaw", scope: !2, file: !2, line: 79, type: !393, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!393 = !DISubroutineType(types: !394)
!394 = !{null, !220, !15, !15}
!395 = !DISubprogram(name: "BtlAnim_AdvanceLoop", scope: !2, file: !2, line: 36, type: !396, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!396 = !DISubroutineType(types: !397)
!397 = !{null, !220, !27}
!398 = !DISubprogram(name: "BtlMove_Step", scope: !2, file: !2, line: 78, type: !399, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!399 = !DISubroutineType(types: !400)
!400 = !{null, !220, !27, !27, !27, !15, !15}
!401 = !DISubprogram(name: "BtlMove_BrakeVertical", scope: !2, file: !2, line: 70, type: !402, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!402 = !DISubroutineType(types: !403)
!403 = !{null, !220}
!404 = !DISubprogram(name: "BtlChar_SetFxBit", scope: !2, file: !2, line: 56, type: !396, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!405 = !DISubprogram(name: "BtlChar_IsFlagDropped", scope: !2, file: !2, line: 53, type: !406, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!406 = !DISubroutineType(types: !407)
!407 = !{!27, !220, !119}
!408 = !DISubprogram(name: "BtlAct_Request", scope: !2, file: !2, line: 31, type: !396, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!409 = distinct !DISubprogram(name: "BtlAct_GetChargeRate", scope: !2, file: !2, line: 168, type: !360, scopeLine: 168, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !410, keyInstructions: true)
!410 = !{!411, !412, !413, !414}
!411 = !DILocalVariable(name: "chr", arg: 1, scope: !409, file: !2, line: 168, type: !220)
!412 = !DILocalVariable(name: "t", scope: !409, file: !2, line: 169, type: !15)
!413 = !DILocalVariable(name: "a", scope: !409, file: !2, line: 170, type: !15)
!414 = !DILocalVariable(name: "b", scope: !409, file: !2, line: 171, type: !15)
!415 = !DILocation(line: 0, scope: !409)
!416 = !DILocation(line: 169, column: 23, scope: !409)
!417 = !DILocation(line: 169, column: 13, scope: !409)
!418 = !DILocation(line: 169, column: 30, scope: !409, atomGroup: 1, atomRank: 2)
!419 = !DILocation(line: 170, column: 13, scope: !409, atomGroup: 2, atomRank: 2)
!420 = !DILocation(line: 171, column: 13, scope: !409, atomGroup: 3, atomRank: 2)
!421 = !DILocation(line: 173, column: 40, scope: !409)
!422 = !DILocation(line: 173, column: 45, scope: !409)
!423 = !DILocation(line: 173, column: 53, scope: !409)
!424 = !DILocation(line: 173, column: 49, scope: !409)
!425 = !DILocation(line: 173, column: 12, scope: !409, atomGroup: 5, atomRank: 2)
!426 = !DILocation(line: 173, column: 5, scope: !409, atomGroup: 5, atomRank: 1)
!427 = !DISubprogram(name: "BtlParam_GetChargeRateA", scope: !2, file: !2, line: 101, type: !360, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!428 = !DISubprogram(name: "BtlParam_GetChargeRateB", scope: !2, file: !2, line: 102, type: !360, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!429 = !DISubprogram(name: "BtlUtil_MaxF", scope: !2, file: !2, line: 88, type: !430, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!430 = !DISubroutineType(types: !431)
!431 = !{!15, !15, !15}
!432 = distinct !DISubprogram(name: "BtlAct_StepCharge", scope: !2, file: !2, line: 177, type: !363, scopeLine: 177, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !433, keyInstructions: true)
!433 = !{!434, !435}
!434 = !DILocalVariable(name: "chr", arg: 1, scope: !432, file: !2, line: 177, type: !220)
!435 = !DILocalVariable(name: "rate", scope: !432, file: !2, line: 178, type: !15)
!436 = !DILocation(line: 0, scope: !432)
!437 = !DILocation(line: 0, scope: !409, inlinedAt: !438)
!438 = distinct !DILocation(line: 178, column: 16, scope: !432)
!439 = !DILocation(line: 169, column: 23, scope: !409, inlinedAt: !438)
!440 = !DILocation(line: 169, column: 13, scope: !409, inlinedAt: !438)
!441 = !DILocation(line: 169, column: 30, scope: !409, inlinedAt: !438, atomGroup: 1, atomRank: 2)
!442 = !DILocation(line: 170, column: 13, scope: !409, inlinedAt: !438, atomGroup: 2, atomRank: 2)
!443 = !DILocation(line: 171, column: 13, scope: !409, inlinedAt: !438, atomGroup: 3, atomRank: 2)
!444 = !DILocation(line: 173, column: 40, scope: !409, inlinedAt: !438)
!445 = !DILocation(line: 173, column: 45, scope: !409, inlinedAt: !438)
!446 = !DILocation(line: 173, column: 53, scope: !409, inlinedAt: !438)
!447 = !DILocation(line: 173, column: 49, scope: !409, inlinedAt: !438)
!448 = !DILocation(line: 173, column: 12, scope: !409, inlinedAt: !438, atomGroup: 5, atomRank: 2)
!449 = !DILocation(line: 180, column: 37, scope: !432)
!450 = !DILocation(line: 180, column: 51, scope: !432)
!451 = !DILocation(line: 180, column: 44, scope: !432)
!452 = !DILocation(line: 180, column: 19, scope: !432, atomGroup: 2, atomRank: 2)
!453 = !DILocation(line: 180, column: 17, scope: !432, atomGroup: 2, atomRank: 1)
!454 = !DILocation(line: 181, column: 21, scope: !455, atomGroup: 3, atomRank: 2)
!455 = distinct !DILexicalBlock(scope: !432, file: !2, line: 181, column: 9)
!456 = !DILocation(line: 181, column: 21, scope: !455, atomGroup: 3, atomRank: 1)
!457 = !DILocation(line: 0, scope: !455)
!458 = !DILocation(line: 186, column: 26, scope: !432, atomGroup: 7, atomRank: 3)
!459 = !DILocation(line: 186, column: 26, scope: !432, atomGroup: 7, atomRank: 2)
!460 = !DILocation(line: 186, column: 5, scope: !432, atomGroup: 7, atomRank: 1)
!461 = !DISubprogram(name: "BtlUtil_MinF", scope: !2, file: !2, line: 89, type: !430, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!462 = distinct !DISubprogram(name: "BtlAct_SetChargeFromAnim", scope: !2, file: !2, line: 190, type: !402, scopeLine: 190, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !463, keyInstructions: true)
!463 = !{!464}
!464 = !DILocalVariable(name: "chr", arg: 1, scope: !462, file: !2, line: 190, type: !220)
!465 = !DILocation(line: 0, scope: !462)
!466 = !DILocation(line: 191, column: 19, scope: !462, atomGroup: 1, atomRank: 2)
!467 = !DILocation(line: 191, column: 10, scope: !462)
!468 = !DILocation(line: 191, column: 17, scope: !462, atomGroup: 1, atomRank: 1)
!469 = !DILocation(line: 192, column: 1, scope: !462, atomGroup: 2, atomRank: 1)
!470 = !DISubprogram(name: "BtlAnim_GetProgress", scope: !2, file: !2, line: 42, type: !360, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!471 = distinct !DISubprogram(name: "BtlAct_SetChargeAnimDuration", scope: !2, file: !2, line: 195, type: !402, scopeLine: 195, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !472, keyInstructions: true)
!472 = !{!473, !474, !476, !478, !479}
!473 = !DILocalVariable(name: "chr", arg: 1, scope: !471, file: !2, line: 195, type: !220)
!474 = !DILocalVariable(name: "__r2l213", scope: !475, file: !2, line: 196, type: !15)
!475 = distinct !DILexicalBlock(scope: !471, file: !2, line: 196, column: 6)
!476 = !DILocalVariable(name: "__r2l1", scope: !477, file: !2, line: 196, type: !17)
!477 = distinct !DILexicalBlock(scope: !475, file: !2, line: 196, column: 33)
!478 = !DILocalVariable(name: "__r2l2", scope: !477, file: !2, line: 196, type: !17)
!479 = !DILocalVariable(name: "__r2l214", scope: !475, file: !2, line: 196, type: !220)
!480 = !DILocation(line: 0, scope: !471)
!481 = !DILocation(line: 0, scope: !477)
!482 = !DILocation(line: 0, scope: !409, inlinedAt: !483)
!483 = distinct !DILocation(line: 196, column: 111, scope: !477)
!484 = !DILocation(line: 169, column: 23, scope: !409, inlinedAt: !483)
!485 = !DILocation(line: 169, column: 13, scope: !409, inlinedAt: !483)
!486 = !DILocation(line: 169, column: 30, scope: !409, inlinedAt: !483, atomGroup: 1, atomRank: 2)
!487 = !DILocation(line: 170, column: 13, scope: !409, inlinedAt: !483, atomGroup: 2, atomRank: 2)
!488 = !DILocation(line: 171, column: 13, scope: !409, inlinedAt: !483, atomGroup: 3, atomRank: 2)
!489 = !DILocation(line: 173, column: 40, scope: !409, inlinedAt: !483)
!490 = !DILocation(line: 173, column: 45, scope: !409, inlinedAt: !483)
!491 = !DILocation(line: 173, column: 53, scope: !409, inlinedAt: !483)
!492 = !DILocation(line: 173, column: 49, scope: !409, inlinedAt: !483)
!493 = !DILocation(line: 173, column: 12, scope: !409, inlinedAt: !483, atomGroup: 5, atomRank: 2)
!494 = !DILocation(line: 196, column: 109, scope: !477, atomGroup: 3, atomRank: 2)
!495 = !DILocation(line: 196, column: 139, scope: !477, atomGroup: 1, atomRank: 2)
!496 = !DILocation(line: 0, scope: !475)
!497 = !DILocation(line: 196, column: 204, scope: !475)
!498 = !DILocation(line: 197, column: 1, scope: !471, atomGroup: 5, atomRank: 1)
!499 = !DISubprogram(name: "BtlAnim_SetDuration", scope: !2, file: !2, line: 47, type: !500, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!500 = !DISubroutineType(types: !501)
!501 = !{null, !220, !15}
!502 = distinct !DISubprogram(name: "BtlAct_SetChargeAnimStep", scope: !2, file: !2, line: 200, type: !402, scopeLine: 200, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !503, keyInstructions: true)
!503 = !{!504, !505, !506, !507}
!504 = !DILocalVariable(name: "chr", arg: 1, scope: !502, file: !2, line: 200, type: !220)
!505 = !DILocalVariable(name: "t", scope: !502, file: !2, line: 201, type: !15)
!506 = !DILocalVariable(name: "a", scope: !502, file: !2, line: 202, type: !15)
!507 = !DILocalVariable(name: "b", scope: !502, file: !2, line: 203, type: !15)
!508 = !DILocation(line: 0, scope: !502)
!509 = !DILocation(line: 201, column: 23, scope: !502)
!510 = !DILocation(line: 201, column: 13, scope: !502)
!511 = !DILocation(line: 201, column: 30, scope: !502, atomGroup: 1, atomRank: 2)
!512 = !DILocation(line: 202, column: 13, scope: !502, atomGroup: 2, atomRank: 2)
!513 = !DILocation(line: 203, column: 13, scope: !502, atomGroup: 3, atomRank: 2)
!514 = !DILocation(line: 205, column: 42, scope: !502)
!515 = !DILocation(line: 205, column: 47, scope: !502)
!516 = !DILocation(line: 205, column: 55, scope: !502)
!517 = !DILocation(line: 205, column: 51, scope: !502)
!518 = !DILocation(line: 205, column: 60, scope: !502)
!519 = !DILocation(line: 205, column: 5, scope: !502)
!520 = !DILocation(line: 206, column: 1, scope: !502, atomGroup: 4, atomRank: 1)
!521 = !DISubprogram(name: "BtlAnim_SetStep", scope: !2, file: !2, line: 49, type: !500, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!522 = distinct !DISubprogram(name: "BtlAct_CancelOnOppC9", scope: !2, file: !2, line: 209, type: !500, scopeLine: 209, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !523, keyInstructions: true)
!523 = !{!524, !525, !526, !532}
!524 = !DILocalVariable(name: "chr", arg: 1, scope: !522, file: !2, line: 209, type: !220)
!525 = !DILocalVariable(name: "after", arg: 2, scope: !522, file: !2, line: 209, type: !15)
!526 = !DILocalVariable(name: "__r2l3", scope: !527, file: !2, line: 215, type: !27)
!527 = distinct !DILexicalBlock(scope: !528, file: !2, line: 215, column: 14)
!528 = distinct !DILexicalBlock(scope: !529, file: !2, line: 214, column: 47)
!529 = distinct !DILexicalBlock(scope: !530, file: !2, line: 214, column: 13)
!530 = distinct !DILexicalBlock(scope: !531, file: !2, line: 210, column: 75)
!531 = distinct !DILexicalBlock(scope: !522, file: !2, line: 210, column: 9)
!532 = !DILocalVariable(name: "__r2l4", scope: !527, file: !2, line: 215, type: !220)
!533 = !DILocation(line: 0, scope: !522)
!534 = !DILocation(line: 210, column: 9, scope: !531)
!535 = !DILocation(line: 210, column: 9, scope: !531, atomGroup: 1, atomRank: 2)
!536 = !DILocation(line: 210, column: 37, scope: !531, atomGroup: 1, atomRank: 1)
!537 = !DILocation(line: 210, column: 40, scope: !531)
!538 = !DILocation(line: 210, column: 66, scope: !531, atomGroup: 2, atomRank: 2)
!539 = !DILocation(line: 210, column: 37, scope: !531, atomGroup: 2, atomRank: 1)
!540 = !DILocation(line: 211, column: 14, scope: !541)
!541 = distinct !DILexicalBlock(scope: !530, file: !2, line: 211, column: 13)
!542 = !DILocation(line: 211, column: 14, scope: !541, atomGroup: 3, atomRank: 2)
!543 = !DILocation(line: 211, column: 13, scope: !541, atomGroup: 3, atomRank: 1)
!544 = !DILocation(line: 212, column: 13, scope: !545)
!545 = distinct !DILexicalBlock(scope: !541, file: !2, line: 211, column: 37)
!546 = !DILocation(line: 213, column: 9, scope: !545)
!547 = !DILocation(line: 214, column: 21, scope: !529)
!548 = !DILocation(line: 214, column: 19, scope: !529, atomGroup: 4, atomRank: 2)
!549 = !DILocation(line: 214, column: 19, scope: !529, atomGroup: 4, atomRank: 1)
!550 = !DILocation(line: 215, column: 38, scope: !527, atomGroup: 5, atomRank: 2)
!551 = !DILocation(line: 0, scope: !527)
!552 = !DILocation(line: 215, column: 90, scope: !527)
!553 = !DILocation(line: 216, column: 9, scope: !528)
!554 = !DILocation(line: 218, column: 1, scope: !522, atomGroup: 7, atomRank: 1)
!555 = !DISubprogram(name: "BtlChar_TestFlag", scope: !2, file: !2, line: 61, type: !406, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!556 = !DISubprogram(name: "BtlOpp_GetSeenAction", scope: !2, file: !2, line: 84, type: !363, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!557 = !DISubprogram(name: "BtlAct_HasQueued", scope: !2, file: !2, line: 30, type: !363, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!558 = !DISubprogram(name: "BtlDecide_Attack", scope: !2, file: !2, line: 94, type: !406, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!559 = !DISubprogram(name: "BtlAct_GetQueued", scope: !2, file: !2, line: 29, type: !363, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!560 = distinct !DISubprogram(name: "BtlAct_PlayPickedVoice", scope: !2, file: !2, line: 221, type: !402, scopeLine: 221, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !561, keyInstructions: true)
!561 = !{!562, !563}
!562 = !DILocalVariable(name: "chr", arg: 1, scope: !560, file: !2, line: 221, type: !220)
!563 = !DILocalVariable(name: "kind", scope: !560, file: !2, line: 222, type: !27)
!564 = !DILocation(line: 0, scope: !560)
!565 = !DILocation(line: 222, column: 16, scope: !560, atomGroup: 1, atomRank: 2)
!566 = !DILocation(line: 224, column: 14, scope: !567, atomGroup: 2, atomRank: 2)
!567 = distinct !DILexicalBlock(scope: !560, file: !2, line: 224, column: 9)
!568 = !DILocation(line: 224, column: 14, scope: !567, atomGroup: 2, atomRank: 1)
!569 = !DILocation(line: 225, column: 9, scope: !570)
!570 = distinct !DILexicalBlock(scope: !567, file: !2, line: 224, column: 20)
!571 = !DILocation(line: 226, column: 5, scope: !570)
!572 = !DILocation(line: 227, column: 1, scope: !560, atomGroup: 3, atomRank: 1)
!573 = !DISubprogram(name: "BtlAtk_GetVoiceKind", scope: !2, file: !2, line: 99, type: !363, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!574 = !DISubprogram(name: "BtlChar_PlayVoice", scope: !2, file: !2, line: 54, type: !396, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!575 = distinct !DISubprogram(name: "BtlAct_StartSub19B", scope: !2, file: !2, line: 230, type: !363, scopeLine: 230, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !576, keyInstructions: true)
!576 = !{!577, !578, !579, !595, !596}
!577 = !DILocalVariable(name: "chr", arg: 1, scope: !575, file: !2, line: 230, type: !220)
!578 = !DILocalVariable(name: "i", scope: !575, file: !2, line: 231, type: !27)
!579 = !DILocalVariable(name: "obj", scope: !575, file: !2, line: 232, type: !580)
!580 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !581, size: 32)
!581 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlActAObj", file: !222, line: 48, baseType: !582)
!582 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlActAObj", file: !222, line: 42, size: 25984, elements: !583)
!583 = !{!584, !588, !589, !593, !594}
!584 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !582, file: !222, line: 43, baseType: !585, size: 24288)
!585 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 24288, elements: !586)
!586 = !{!587}
!587 = !DISubrange(count: 3036)
!588 = !DIDerivedType(tag: DW_TAG_member, name: "unkBDC", scope: !582, file: !222, line: 44, baseType: !15, size: 32, offset: 24288)
!589 = !DIDerivedType(tag: DW_TAG_member, name: "unkBE0", scope: !582, file: !222, line: 45, baseType: !590, size: 1632, offset: 24320)
!590 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 1632, elements: !591)
!591 = !{!592}
!592 = !DISubrange(count: 204)
!593 = !DIDerivedType(tag: DW_TAG_member, name: "unkCAC", scope: !582, file: !222, line: 46, baseType: !61, size: 8, offset: 25952)
!594 = !DIDerivedType(tag: DW_TAG_member, name: "unkCAD", scope: !582, file: !222, line: 47, baseType: !61, size: 8, offset: 25960)
!595 = !DILocalVariable(name: "mask", scope: !575, file: !2, line: 233, type: !119)
!596 = !DILocalVariable(name: "kind", scope: !575, file: !2, line: 234, type: !27)
!597 = !DILocation(line: 0, scope: !575)
!598 = !DILocation(line: 237, column: 11, scope: !575, atomGroup: 2, atomRank: 3)
!599 = !DILocation(line: 238, column: 5, scope: !575)
!600 = !DILocation(line: 239, column: 12, scope: !575, atomGroup: 3, atomRank: 2)
!601 = !DILocation(line: 240, column: 5, scope: !575, atomGroup: 152, atomRank: 1)
!602 = !DILocation(line: 241, column: 23, scope: !603)
!603 = distinct !DILexicalBlock(scope: !604, file: !2, line: 241, column: 13)
!604 = distinct !DILexicalBlock(scope: !605, file: !2, line: 240, column: 25)
!605 = distinct !DILexicalBlock(scope: !575, file: !2, line: 240, column: 5)
!606 = !DILocation(line: 241, column: 18, scope: !603)
!607 = !DILocation(line: 241, column: 18, scope: !603, atomGroup: 6, atomRank: 2)
!608 = !DILocation(line: 241, column: 18, scope: !603, atomGroup: 6, atomRank: 1)
!609 = !DILocation(line: 242, column: 39, scope: !610)
!610 = distinct !DILexicalBlock(scope: !603, file: !2, line: 241, column: 30)
!611 = !DILocation(line: 242, column: 20, scope: !610, atomGroup: 7, atomRank: 2)
!612 = !DILocation(line: 243, column: 22, scope: !613, atomGroup: 8, atomRank: 1)
!613 = distinct !DILexicalBlock(scope: !610, file: !2, line: 243, column: 17)
!614 = !DILocation(line: 240, column: 21, scope: !605, atomGroup: 12, atomRank: 2)
!615 = !DILocation(line: 240, column: 14, scope: !605, atomGroup: 4, atomRank: 1)
!616 = !DILocation(line: 240, column: 5, scope: !575, atomGroup: 5, atomRank: 1)
!617 = distinct !{!617, !618, !619}
!618 = !DILocation(line: 240, column: 5, scope: !575)
!619 = !DILocation(line: 250, column: 5, scope: !575)
!620 = !DILocation(line: 252, column: 1, scope: !575, atomGroup: 15, atomRank: 1)
!621 = !DISubprogram(name: "BtlChar_GetObj", scope: !2, file: !2, line: 51, type: !622, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!622 = !DISubroutineType(types: !623)
!623 = !{!624, !220}
!624 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !581, size: 64)
!625 = !DISubprogram(name: "BtlAnim_PlaySub", scope: !2, file: !2, line: 45, type: !396, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!626 = !DISubprogram(name: "BtlObjAnim_QueryEvent", scope: !2, file: !2, line: 104, type: !627, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!627 = !DISubroutineType(types: !628)
!628 = !{!27, !624, !629, !27, !27}
!629 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !16, line: 20, baseType: !630)
!630 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!631 = !DISubprogram(name: "BtlObj_GetNodeSide", scope: !2, file: !2, line: 111, type: !632, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!632 = !DISubroutineType(types: !633)
!633 = !{!27, !27}
!634 = !DISubprogram(name: "BtlObjAnim_MaskToNode", scope: !2, file: !2, line: 103, type: !635, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!635 = !DISubroutineType(types: !636)
!636 = !{!27, !119}
!637 = distinct !DISubprogram(name: "BtlAct_DecideAttackFollow", scope: !2, file: !2, line: 255, type: !638, scopeLine: 255, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !641, keyInstructions: true)
!638 = !DISubroutineType(types: !639)
!639 = !{null, !220, !640}
!640 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !250, size: 64)
!641 = !{!642, !643, !644, !645, !653}
!642 = !DILocalVariable(name: "chr", arg: 1, scope: !637, file: !2, line: 255, type: !220)
!643 = !DILocalVariable(name: "atk", arg: 2, scope: !637, file: !2, line: 255, type: !640)
!644 = !DILocalVariable(name: "i", scope: !637, file: !2, line: 256, type: !27)
!645 = !DILocalVariable(name: "__r2l5", scope: !646, file: !2, line: 299, type: !27)
!646 = distinct !DILexicalBlock(scope: !647, file: !2, line: 299, column: 18)
!647 = distinct !DILexicalBlock(scope: !648, file: !2, line: 298, column: 59)
!648 = distinct !DILexicalBlock(scope: !649, file: !2, line: 298, column: 17)
!649 = distinct !DILexicalBlock(scope: !650, file: !2, line: 297, column: 43)
!650 = distinct !DILexicalBlock(scope: !651, file: !2, line: 297, column: 13)
!651 = distinct !DILexicalBlock(scope: !652, file: !2, line: 258, column: 38)
!652 = distinct !DILexicalBlock(scope: !637, file: !2, line: 258, column: 9)
!653 = !DILocalVariable(name: "__r2l6", scope: !646, file: !2, line: 299, type: !220)
!654 = !DILocation(line: 0, scope: !637)
!655 = !DILocation(line: 258, column: 9, scope: !652)
!656 = !DILocation(line: 258, column: 9, scope: !652, atomGroup: 1, atomRank: 2)
!657 = !DILocation(line: 258, column: 9, scope: !652, atomGroup: 1, atomRank: 1)
!658 = !DILocation(line: 260, column: 17, scope: !659)
!659 = distinct !DILexicalBlock(scope: !660, file: !2, line: 260, column: 17)
!660 = distinct !DILexicalBlock(scope: !661, file: !2, line: 259, column: 33)
!661 = distinct !DILexicalBlock(scope: !651, file: !2, line: 259, column: 9)
!662 = !DILocation(line: 260, column: 32, scope: !659, atomGroup: 5, atomRank: 2)
!663 = !DILocation(line: 260, column: 32, scope: !659, atomGroup: 5, atomRank: 1)
!664 = !DILocation(line: 261, column: 63, scope: !665)
!665 = distinct !DILexicalBlock(scope: !666, file: !2, line: 261, column: 21)
!666 = distinct !DILexicalBlock(scope: !659, file: !2, line: 260, column: 38)
!667 = !DILocation(line: 261, column: 21, scope: !665)
!668 = !DILocation(line: 261, column: 21, scope: !665, atomGroup: 6, atomRank: 2)
!669 = !DILocation(line: 261, column: 21, scope: !665, atomGroup: 6, atomRank: 1)
!670 = !DILocation(line: 262, column: 34, scope: !671, atomGroup: 7, atomRank: 1)
!671 = distinct !DILexicalBlock(scope: !665, file: !2, line: 261, column: 72)
!672 = !DILocation(line: 263, column: 17, scope: !671)
!673 = !DILocation(line: 260, column: 32, scope: !659, atomGroup: 155, atomRank: 2)
!674 = !DILocation(line: 260, column: 32, scope: !659, atomGroup: 155, atomRank: 1)
!675 = !DILocation(line: 261, column: 21, scope: !665, atomGroup: 156, atomRank: 2)
!676 = !DILocation(line: 261, column: 21, scope: !665, atomGroup: 156, atomRank: 1)
!677 = !DILocation(line: 262, column: 34, scope: !671, atomGroup: 157, atomRank: 1)
!678 = !DILocation(line: 266, column: 18, scope: !679)
!679 = distinct !DILexicalBlock(scope: !651, file: !2, line: 266, column: 13)
!680 = !DILocation(line: 266, column: 24, scope: !679)
!681 = !DILocation(line: 266, column: 24, scope: !679, atomGroup: 10, atomRank: 2)
!682 = !DILocation(line: 266, column: 24, scope: !679, atomGroup: 10, atomRank: 1)
!683 = !DILocation(line: 267, column: 17, scope: !684)
!684 = distinct !DILexicalBlock(scope: !685, file: !2, line: 267, column: 17)
!685 = distinct !DILexicalBlock(scope: !679, file: !2, line: 266, column: 29)
!686 = !DILocation(line: 267, column: 17, scope: !684, atomGroup: 11, atomRank: 2)
!687 = !DILocation(line: 267, column: 17, scope: !684, atomGroup: 11, atomRank: 1)
!688 = !DILocation(line: 268, column: 30, scope: !689, atomGroup: 12, atomRank: 1)
!689 = distinct !DILexicalBlock(scope: !684, file: !2, line: 267, column: 49)
!690 = !DILocation(line: 269, column: 13, scope: !689)
!691 = !DILocation(line: 271, column: 18, scope: !692)
!692 = distinct !DILexicalBlock(scope: !651, file: !2, line: 271, column: 13)
!693 = !DILocation(line: 271, column: 24, scope: !692)
!694 = !DILocation(line: 271, column: 24, scope: !692, atomGroup: 13, atomRank: 2)
!695 = !DILocation(line: 271, column: 24, scope: !692, atomGroup: 13, atomRank: 1)
!696 = !DILocation(line: 272, column: 17, scope: !697)
!697 = distinct !DILexicalBlock(scope: !698, file: !2, line: 272, column: 17)
!698 = distinct !DILexicalBlock(scope: !692, file: !2, line: 271, column: 29)
!699 = !DILocation(line: 272, column: 17, scope: !697, atomGroup: 14, atomRank: 2)
!700 = !DILocation(line: 272, column: 17, scope: !697, atomGroup: 14, atomRank: 1)
!701 = !DILocation(line: 273, column: 30, scope: !702, atomGroup: 15, atomRank: 1)
!702 = distinct !DILexicalBlock(scope: !697, file: !2, line: 272, column: 50)
!703 = !DILocation(line: 274, column: 13, scope: !702)
!704 = !DILocation(line: 276, column: 18, scope: !705)
!705 = distinct !DILexicalBlock(scope: !651, file: !2, line: 276, column: 13)
!706 = !DILocation(line: 276, column: 24, scope: !705)
!707 = !DILocation(line: 276, column: 24, scope: !705, atomGroup: 16, atomRank: 2)
!708 = !DILocation(line: 276, column: 24, scope: !705, atomGroup: 16, atomRank: 1)
!709 = !DILocation(line: 277, column: 17, scope: !710)
!710 = distinct !DILexicalBlock(scope: !711, file: !2, line: 277, column: 17)
!711 = distinct !DILexicalBlock(scope: !705, file: !2, line: 276, column: 29)
!712 = !DILocation(line: 277, column: 17, scope: !710, atomGroup: 17, atomRank: 2)
!713 = !DILocation(line: 277, column: 17, scope: !710, atomGroup: 17, atomRank: 1)
!714 = !DILocation(line: 278, column: 30, scope: !715, atomGroup: 18, atomRank: 1)
!715 = distinct !DILexicalBlock(scope: !710, file: !2, line: 277, column: 43)
!716 = !DILocation(line: 279, column: 13, scope: !715)
!717 = !DILocation(line: 281, column: 18, scope: !718)
!718 = distinct !DILexicalBlock(scope: !651, file: !2, line: 281, column: 13)
!719 = !DILocation(line: 281, column: 24, scope: !718)
!720 = !DILocation(line: 281, column: 24, scope: !718, atomGroup: 19, atomRank: 2)
!721 = !DILocation(line: 281, column: 24, scope: !718, atomGroup: 19, atomRank: 1)
!722 = !DILocation(line: 282, column: 17, scope: !723)
!723 = distinct !DILexicalBlock(scope: !724, file: !2, line: 282, column: 17)
!724 = distinct !DILexicalBlock(scope: !718, file: !2, line: 281, column: 29)
!725 = !DILocation(line: 282, column: 17, scope: !723, atomGroup: 20, atomRank: 2)
!726 = !DILocation(line: 282, column: 17, scope: !723, atomGroup: 20, atomRank: 1)
!727 = !DILocation(line: 283, column: 17, scope: !728)
!728 = distinct !DILexicalBlock(scope: !723, file: !2, line: 282, column: 52)
!729 = !DILocation(line: 284, column: 30, scope: !728, atomGroup: 21, atomRank: 1)
!730 = !DILocation(line: 285, column: 13, scope: !728)
!731 = !DILocation(line: 287, column: 18, scope: !732)
!732 = distinct !DILexicalBlock(scope: !651, file: !2, line: 287, column: 13)
!733 = !DILocation(line: 287, column: 24, scope: !732)
!734 = !DILocation(line: 287, column: 24, scope: !732, atomGroup: 22, atomRank: 2)
!735 = !DILocation(line: 287, column: 24, scope: !732, atomGroup: 22, atomRank: 1)
!736 = !DILocation(line: 288, column: 17, scope: !737)
!737 = distinct !DILexicalBlock(scope: !738, file: !2, line: 288, column: 17)
!738 = distinct !DILexicalBlock(scope: !732, file: !2, line: 287, column: 33)
!739 = !DILocation(line: 288, column: 17, scope: !737, atomGroup: 23, atomRank: 2)
!740 = !DILocation(line: 288, column: 17, scope: !737, atomGroup: 23, atomRank: 1)
!741 = !DILocation(line: 289, column: 30, scope: !742, atomGroup: 24, atomRank: 1)
!742 = distinct !DILexicalBlock(scope: !737, file: !2, line: 288, column: 47)
!743 = !DILocation(line: 290, column: 13, scope: !742)
!744 = !DILocation(line: 292, column: 18, scope: !745)
!745 = distinct !DILexicalBlock(scope: !651, file: !2, line: 292, column: 13)
!746 = !DILocation(line: 292, column: 24, scope: !745)
!747 = !DILocation(line: 292, column: 24, scope: !745, atomGroup: 25, atomRank: 2)
!748 = !DILocation(line: 292, column: 24, scope: !745, atomGroup: 25, atomRank: 1)
!749 = !DILocation(line: 293, column: 17, scope: !750)
!750 = distinct !DILexicalBlock(scope: !751, file: !2, line: 293, column: 17)
!751 = distinct !DILexicalBlock(scope: !745, file: !2, line: 292, column: 33)
!752 = !DILocation(line: 293, column: 17, scope: !750, atomGroup: 26, atomRank: 2)
!753 = !DILocation(line: 293, column: 17, scope: !750, atomGroup: 26, atomRank: 1)
!754 = !DILocation(line: 294, column: 30, scope: !755, atomGroup: 27, atomRank: 1)
!755 = distinct !DILexicalBlock(scope: !750, file: !2, line: 293, column: 47)
!756 = !DILocation(line: 295, column: 13, scope: !755)
!757 = !DILocation(line: 297, column: 14, scope: !650)
!758 = !DILocation(line: 297, column: 14, scope: !650, atomGroup: 28, atomRank: 2)
!759 = !DILocation(line: 297, column: 13, scope: !650, atomGroup: 28, atomRank: 1)
!760 = !DILocation(line: 298, column: 22, scope: !648)
!761 = !DILocation(line: 298, column: 33, scope: !648)
!762 = !DILocation(line: 298, column: 31, scope: !648, atomGroup: 29, atomRank: 2)
!763 = !DILocation(line: 298, column: 31, scope: !648, atomGroup: 29, atomRank: 1)
!764 = !DILocation(line: 299, column: 42, scope: !646, atomGroup: 30, atomRank: 2)
!765 = !DILocation(line: 0, scope: !646)
!766 = !DILocation(line: 299, column: 94, scope: !646)
!767 = !DILocation(line: 300, column: 26, scope: !768)
!768 = distinct !DILexicalBlock(scope: !647, file: !2, line: 300, column: 21)
!769 = !DILocation(line: 300, column: 21, scope: !768, atomGroup: 32, atomRank: 2)
!770 = !DILocation(line: 300, column: 21, scope: !768, atomGroup: 32, atomRank: 1)
!771 = !DILocation(line: 301, column: 30, scope: !772)
!772 = distinct !DILexicalBlock(scope: !773, file: !2, line: 301, column: 25)
!773 = distinct !DILexicalBlock(scope: !768, file: !2, line: 300, column: 35)
!774 = !DILocation(line: 301, column: 36, scope: !772)
!775 = !DILocation(line: 301, column: 36, scope: !772, atomGroup: 33, atomRank: 2)
!776 = !DILocation(line: 301, column: 36, scope: !772, atomGroup: 33, atomRank: 1)
!777 = !DILocation(line: 302, column: 25, scope: !778)
!778 = distinct !DILexicalBlock(scope: !772, file: !2, line: 301, column: 44)
!779 = !DILocation(line: 303, column: 21, scope: !778)
!780 = !DILocation(line: 308, column: 1, scope: !637, atomGroup: 34, atomRank: 1)
!781 = !DISubprogram(name: "BtlDecide_QueueAttack", scope: !2, file: !2, line: 95, type: !218, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!782 = !DISubprogram(name: "BtlInput_TestAction", scope: !2, file: !2, line: 65, type: !783, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!783 = !DISubroutineType(types: !784)
!784 = !{!27, !220, !27, !27}
!785 = !DISubprogram(name: "BtlAct_SetQueue", scope: !2, file: !2, line: 32, type: !786, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!786 = !DISubroutineType(types: !787)
!787 = !{null, !220, !119, !27}
!788 = !DISubprogram(name: "BtlAct_QueueComboFinish", scope: !2, file: !2, line: 96, type: !363, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!789 = distinct !DISubprogram(name: "BtlAct_RequestAttackEnd", scope: !2, file: !2, line: 311, type: !638, scopeLine: 311, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !790, keyInstructions: true)
!790 = !{!791, !792, !793}
!791 = !DILocalVariable(name: "chr", arg: 1, scope: !789, file: !2, line: 311, type: !220)
!792 = !DILocalVariable(name: "atk", arg: 2, scope: !789, file: !2, line: 311, type: !640)
!793 = !DILocalVariable(name: "id", scope: !789, file: !2, line: 312, type: !27)
!794 = !DILocation(line: 0, scope: !789)
!795 = !DILocation(line: 314, column: 9, scope: !796)
!796 = distinct !DILexicalBlock(scope: !789, file: !2, line: 314, column: 9)
!797 = !DILocation(line: 314, column: 9, scope: !796, atomGroup: 2, atomRank: 2)
!798 = !DILocation(line: 314, column: 9, scope: !796, atomGroup: 2, atomRank: 1)
!799 = !DILocation(line: 315, column: 18, scope: !800)
!800 = distinct !DILexicalBlock(scope: !801, file: !2, line: 315, column: 13)
!801 = distinct !DILexicalBlock(scope: !796, file: !2, line: 314, column: 38)
!802 = !DILocation(line: 315, column: 24, scope: !800)
!803 = !DILocation(line: 315, column: 24, scope: !800, atomGroup: 3, atomRank: 2)
!804 = !DILocation(line: 315, column: 24, scope: !800, atomGroup: 3, atomRank: 1)
!805 = !DILocation(line: 319, column: 5, scope: !789)
!806 = !DILocation(line: 320, column: 1, scope: !789, atomGroup: 5, atomRank: 1)
!807 = distinct !DISubprogram(name: "BtlAct_RushHandler", scope: !2, file: !2, line: 323, type: !218, scopeLine: 323, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !808, keyInstructions: true)
!808 = !{!809, !810, !811, !812, !814, !815, !816, !817, !823, !830, !831, !838, !839, !843, !844, !846}
!809 = !DILocalVariable(name: "chr", arg: 1, scope: !807, file: !2, line: 323, type: !220)
!810 = !DILocalVariable(name: "phase", arg: 2, scope: !807, file: !2, line: 323, type: !27)
!811 = !DILocalVariable(name: "cancelAt", scope: !807, file: !2, line: 324, type: !185)
!812 = !DILocalVariable(name: "pose", scope: !807, file: !2, line: 325, type: !813)
!813 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !376, size: 32)
!814 = !DILocalVariable(name: "next", scope: !807, file: !2, line: 326, type: !27)
!815 = !DILocalVariable(name: "mode", scope: !807, file: !2, line: 327, type: !27)
!816 = !DILocalVariable(name: "anim", scope: !807, file: !2, line: 328, type: !27)
!817 = !DILocalVariable(name: "__r2l7", scope: !818, file: !2, line: 372, type: !624)
!818 = distinct !DILexicalBlock(scope: !819, file: !2, line: 372, column: 51)
!819 = distinct !DILexicalBlock(scope: !820, file: !2, line: 372, column: 21)
!820 = distinct !DILexicalBlock(scope: !821, file: !2, line: 355, column: 37)
!821 = distinct !DILexicalBlock(scope: !822, file: !2, line: 353, column: 21)
!822 = distinct !DILexicalBlock(scope: !807, file: !2, line: 353, column: 9)
!823 = !DILocalVariable(name: "__r2l8", scope: !824, file: !2, line: 410, type: !27)
!824 = distinct !DILexicalBlock(scope: !825, file: !2, line: 410, column: 22)
!825 = distinct !DILexicalBlock(scope: !826, file: !2, line: 409, column: 50)
!826 = distinct !DILexicalBlock(scope: !827, file: !2, line: 409, column: 21)
!827 = distinct !DILexicalBlock(scope: !828, file: !2, line: 398, column: 37)
!828 = distinct !DILexicalBlock(scope: !829, file: !2, line: 397, column: 21)
!829 = distinct !DILexicalBlock(scope: !807, file: !2, line: 397, column: 9)
!830 = !DILocalVariable(name: "__r2l9", scope: !824, file: !2, line: 410, type: !220)
!831 = !DILocalVariable(name: "__r2l10", scope: !832, file: !2, line: 416, type: !28)
!832 = distinct !DILexicalBlock(scope: !833, file: !2, line: 416, column: 30)
!833 = distinct !DILexicalBlock(scope: !834, file: !2, line: 416, column: 29)
!834 = distinct !DILexicalBlock(scope: !835, file: !2, line: 415, column: 67)
!835 = distinct !DILexicalBlock(scope: !836, file: !2, line: 415, column: 25)
!836 = distinct !DILexicalBlock(scope: !837, file: !2, line: 414, column: 50)
!837 = distinct !DILexicalBlock(scope: !827, file: !2, line: 414, column: 21)
!838 = !DILocalVariable(name: "__r2l11", scope: !832, file: !2, line: 416, type: !220)
!839 = !DILocalVariable(name: "__r2l12", scope: !840, file: !2, line: 427, type: !27)
!840 = distinct !DILexicalBlock(scope: !841, file: !2, line: 427, column: 26)
!841 = distinct !DILexicalBlock(scope: !842, file: !2, line: 426, column: 63)
!842 = distinct !DILexicalBlock(scope: !836, file: !2, line: 426, column: 25)
!843 = !DILocalVariable(name: "__r2l13", scope: !840, file: !2, line: 427, type: !220)
!844 = !DILocalVariable(name: "__r2l14", scope: !845, file: !2, line: 437, type: !27)
!845 = distinct !DILexicalBlock(scope: !827, file: !2, line: 437, column: 18)
!846 = !DILocalVariable(name: "__r2l15", scope: !845, file: !2, line: 437, type: !220)
!847 = !DILocation(line: 0, scope: !807)
!848 = !DILocation(line: 324, column: 43, scope: !807)
!849 = !DILocation(line: 324, column: 37, scope: !807, atomGroup: 1, atomRank: 2)
!850 = !DILocation(line: 330, column: 15, scope: !851, atomGroup: 2, atomRank: 1)
!851 = distinct !DILexicalBlock(scope: !807, file: !2, line: 330, column: 9)
!852 = !DILocation(line: 331, column: 13, scope: !853)
!853 = distinct !DILexicalBlock(scope: !854, file: !2, line: 331, column: 13)
!854 = distinct !DILexicalBlock(scope: !851, file: !2, line: 330, column: 21)
!855 = !DILocation(line: 331, column: 13, scope: !853, atomGroup: 3, atomRank: 2)
!856 = !DILocation(line: 331, column: 13, scope: !853, atomGroup: 3, atomRank: 1)
!857 = !DILocation(line: 332, column: 22, scope: !858)
!858 = distinct !DILexicalBlock(scope: !859, file: !2, line: 332, column: 17)
!859 = distinct !DILexicalBlock(scope: !853, file: !2, line: 331, column: 49)
!860 = !DILocation(line: 332, column: 29, scope: !858, atomGroup: 4, atomRank: 1)
!861 = !DILocation(line: 337, column: 13, scope: !862)
!862 = distinct !DILexicalBlock(scope: !863, file: !2, line: 335, column: 35)
!863 = distinct !DILexicalBlock(scope: !859, file: !2, line: 335, column: 17)
!864 = !DILocation(line: 0, scope: !859)
!865 = !DILocation(line: 339, column: 13, scope: !866)
!866 = distinct !DILexicalBlock(scope: !854, file: !2, line: 339, column: 13)
!867 = !DILocation(line: 339, column: 13, scope: !866, atomGroup: 8, atomRank: 2)
!868 = !DILocation(line: 339, column: 13, scope: !866, atomGroup: 8, atomRank: 1)
!869 = !DILocation(line: 340, column: 22, scope: !870)
!870 = distinct !DILexicalBlock(scope: !871, file: !2, line: 340, column: 17)
!871 = distinct !DILexicalBlock(scope: !866, file: !2, line: 339, column: 42)
!872 = !DILocation(line: 340, column: 29, scope: !870, atomGroup: 9, atomRank: 2)
!873 = !DILocation(line: 340, column: 29, scope: !870, atomGroup: 9, atomRank: 1)
!874 = !DILocation(line: 341, column: 29, scope: !875, atomGroup: 10, atomRank: 1)
!875 = distinct !DILexicalBlock(scope: !870, file: !2, line: 340, column: 34)
!876 = !DILocation(line: 342, column: 13, scope: !875)
!877 = !DILocation(line: 343, column: 13, scope: !871)
!878 = !DILocation(line: 344, column: 9, scope: !871)
!879 = !DILocation(line: 345, column: 21, scope: !854)
!880 = !DILocation(line: 345, column: 28, scope: !854, atomGroup: 11, atomRank: 2)
!881 = !DILocation(line: 346, column: 20, scope: !854, atomGroup: 12, atomRank: 2)
!882 = !DILocation(line: 347, column: 21, scope: !854, atomGroup: 13, atomRank: 2)
!883 = !DILocation(line: 347, column: 21, scope: !854, atomGroup: 13, atomRank: 1)
!884 = !DILocation(line: 348, column: 9, scope: !854)
!885 = !DILocation(line: 349, column: 9, scope: !854)
!886 = !DILocation(line: 350, column: 16, scope: !854, atomGroup: 14, atomRank: 3)
!887 = !DILocation(line: 350, column: 16, scope: !854, atomGroup: 14, atomRank: 2)
!888 = !DILocation(line: 351, column: 23, scope: !854, atomGroup: 15, atomRank: 2)
!889 = !DILocation(line: 351, column: 15, scope: !854)
!890 = !DILocation(line: 351, column: 21, scope: !854, atomGroup: 15, atomRank: 1)
!891 = !DILocation(line: 353, column: 15, scope: !822, atomGroup: 16, atomRank: 1)
!892 = !DILocation(line: 354, column: 16, scope: !821)
!893 = !DILocation(line: 355, column: 17, scope: !821, atomGroup: 18, atomRank: 2)
!894 = !DILocation(line: 355, column: 9, scope: !821, atomGroup: 18, atomRank: 1)
!895 = !DILocation(line: 354, column: 16, scope: !821, atomGroup: 17, atomRank: 2)
!896 = !DILocation(line: 364, column: 17, scope: !820)
!897 = !DILocation(line: 366, column: 17, scope: !820, atomGroup: 19, atomRank: 1)
!898 = !DILocation(line: 369, column: 21, scope: !899)
!899 = distinct !DILexicalBlock(scope: !820, file: !2, line: 369, column: 21)
!900 = !DILocation(line: 369, column: 21, scope: !899, atomGroup: 20, atomRank: 2)
!901 = !DILocation(line: 369, column: 21, scope: !899, atomGroup: 20, atomRank: 1)
!902 = !DILocation(line: 370, column: 21, scope: !903)
!903 = distinct !DILexicalBlock(scope: !899, file: !2, line: 369, column: 46)
!904 = !DILocation(line: 371, column: 17, scope: !903)
!905 = !DILocation(line: 372, column: 21, scope: !819)
!906 = !DILocation(line: 372, column: 75, scope: !818, atomGroup: 21, atomRank: 2)
!907 = !DILocation(line: 0, scope: !818)
!908 = !DILocation(line: 372, column: 97, scope: !818)
!909 = !DILocation(line: 372, column: 45, scope: !819)
!910 = !DILocation(line: 372, column: 43, scope: !819, atomGroup: 22, atomRank: 2)
!911 = !DILocation(line: 372, column: 43, scope: !819, atomGroup: 22, atomRank: 1)
!912 = !DILocation(line: 378, column: 17, scope: !820)
!913 = !DILocation(line: 379, column: 22, scope: !914)
!914 = distinct !DILexicalBlock(scope: !820, file: !2, line: 379, column: 21)
!915 = !DILocation(line: 379, column: 22, scope: !914, atomGroup: 24, atomRank: 2)
!916 = !DILocation(line: 379, column: 21, scope: !914, atomGroup: 24, atomRank: 1)
!917 = !DILocation(line: 380, column: 21, scope: !918)
!918 = distinct !DILexicalBlock(scope: !914, file: !2, line: 379, column: 51)
!919 = !DILocation(line: 381, column: 17, scope: !918)
!920 = !DILocation(line: 0, scope: !820)
!921 = !DILocation(line: 386, column: 13, scope: !922)
!922 = distinct !DILexicalBlock(scope: !821, file: !2, line: 386, column: 13)
!923 = !DILocation(line: 386, column: 13, scope: !922, atomGroup: 27, atomRank: 2)
!924 = !DILocation(line: 386, column: 41, scope: !922, atomGroup: 27, atomRank: 1)
!925 = !DILocation(line: 386, column: 44, scope: !922)
!926 = !DILocation(line: 386, column: 44, scope: !922, atomGroup: 28, atomRank: 2)
!927 = !DILocation(line: 386, column: 41, scope: !922, atomGroup: 28, atomRank: 1)
!928 = !DILocation(line: 388, column: 9, scope: !929)
!929 = distinct !DILexicalBlock(scope: !922, file: !2, line: 386, column: 73)
!930 = !DILocation(line: 0, scope: !821)
!931 = !DILocation(line: 389, column: 9, scope: !821)
!932 = !DILocation(line: 390, column: 9, scope: !821)
!933 = !DILocation(line: 391, column: 9, scope: !821)
!934 = !DILocation(line: 392, column: 9, scope: !821)
!935 = !DILocation(line: 393, column: 13, scope: !936)
!936 = distinct !DILexicalBlock(scope: !821, file: !2, line: 393, column: 13)
!937 = !DILocation(line: 393, column: 13, scope: !936, atomGroup: 30, atomRank: 2)
!938 = !DILocation(line: 393, column: 13, scope: !936, atomGroup: 30, atomRank: 1)
!939 = !DILocation(line: 394, column: 13, scope: !940)
!940 = distinct !DILexicalBlock(scope: !936, file: !2, line: 393, column: 42)
!941 = !DILocation(line: 395, column: 9, scope: !940)
!942 = !DILocation(line: 398, column: 17, scope: !828, atomGroup: 32, atomRank: 2)
!943 = !DILocation(line: 398, column: 9, scope: !828, atomGroup: 32, atomRank: 1)
!944 = !DILocation(line: 407, column: 17, scope: !827)
!945 = !DILocation(line: 408, column: 17, scope: !827)
!946 = !DILocation(line: 409, column: 21, scope: !826)
!947 = !DILocation(line: 409, column: 21, scope: !826, atomGroup: 33, atomRank: 2)
!948 = !DILocation(line: 409, column: 21, scope: !826, atomGroup: 33, atomRank: 1)
!949 = !DILocation(line: 410, column: 46, scope: !824, atomGroup: 34, atomRank: 2)
!950 = !DILocation(line: 0, scope: !824)
!951 = !DILocation(line: 410, column: 98, scope: !824)
!952 = !DILocation(line: 411, column: 17, scope: !825)
!953 = !DILocation(line: 414, column: 21, scope: !837)
!954 = !DILocation(line: 414, column: 21, scope: !837, atomGroup: 37, atomRank: 2)
!955 = !DILocation(line: 414, column: 21, scope: !837, atomGroup: 37, atomRank: 1)
!956 = !DILocation(line: 415, column: 41, scope: !835)
!957 = !DILocation(line: 415, column: 39, scope: !835, atomGroup: 38, atomRank: 2)
!958 = !DILocation(line: 415, column: 39, scope: !835, atomGroup: 38, atomRank: 1)
!959 = !DILocation(line: 416, column: 55, scope: !832)
!960 = !DILocation(line: 416, column: 82, scope: !832)
!961 = !DILocation(line: 416, column: 55, scope: !832, atomGroup: 39, atomRank: 2)
!962 = !DILocation(line: 0, scope: !832)
!963 = !DILocation(line: 416, column: 143, scope: !832)
!964 = !DILocation(line: 416, column: 29, scope: !833, atomGroup: 41, atomRank: 2)
!965 = !DILocation(line: 416, column: 29, scope: !833, atomGroup: 41, atomRank: 1)
!966 = !DILocation(line: 417, column: 39, scope: !967, atomGroup: 42, atomRank: 1)
!967 = distinct !DILexicalBlock(scope: !833, file: !2, line: 416, column: 188)
!968 = !DILocation(line: 418, column: 25, scope: !967)
!969 = !DILocation(line: 420, column: 25, scope: !970)
!970 = distinct !DILexicalBlock(scope: !836, file: !2, line: 420, column: 25)
!971 = !DILocation(line: 420, column: 49, scope: !970)
!972 = !DILocation(line: 420, column: 49, scope: !970, atomGroup: 43, atomRank: 2)
!973 = !DILocation(line: 420, column: 49, scope: !970, atomGroup: 43, atomRank: 1)
!974 = !DILocation(line: 421, column: 29, scope: !975)
!975 = distinct !DILexicalBlock(scope: !976, file: !2, line: 421, column: 29)
!976 = distinct !DILexicalBlock(scope: !970, file: !2, line: 420, column: 54)
!977 = !DILocation(line: 421, column: 29, scope: !975, atomGroup: 44, atomRank: 2)
!978 = !DILocation(line: 421, column: 29, scope: !975, atomGroup: 44, atomRank: 1)
!979 = !DILocation(line: 422, column: 29, scope: !980)
!980 = distinct !DILexicalBlock(scope: !975, file: !2, line: 421, column: 64)
!981 = !DILocation(line: 423, column: 39, scope: !980, atomGroup: 45, atomRank: 1)
!982 = !DILocation(line: 424, column: 25, scope: !980)
!983 = !DILocation(line: 426, column: 25, scope: !842)
!984 = !DILocation(line: 426, column: 37, scope: !842)
!985 = !DILocation(line: 426, column: 35, scope: !842, atomGroup: 46, atomRank: 2)
!986 = !DILocation(line: 426, column: 35, scope: !842, atomGroup: 46, atomRank: 1)
!987 = !DILocation(line: 427, column: 51, scope: !840, atomGroup: 47, atomRank: 2)
!988 = !DILocation(line: 0, scope: !840)
!989 = !DILocation(line: 427, column: 104, scope: !840)
!990 = !DILocation(line: 428, column: 21, scope: !841)
!991 = !DILocation(line: 435, column: 17, scope: !827)
!992 = !DILocation(line: 436, column: 17, scope: !827)
!993 = !DILocation(line: 437, column: 43, scope: !845, atomGroup: 50, atomRank: 2)
!994 = !DILocation(line: 0, scope: !845)
!995 = !DILocation(line: 437, column: 96, scope: !845)
!996 = !DILocation(line: 438, column: 17, scope: !827, atomGroup: 52, atomRank: 1)
!997 = !DILocation(line: 441, column: 1, scope: !807, atomGroup: 53, atomRank: 1)
!998 = !DISubprogram(name: "BtlAct_TestPoweredSkill", scope: !2, file: !2, line: 34, type: !406, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!999 = !DISubprogram(name: "BtlChar_ClearFlag", scope: !2, file: !2, line: 50, type: !369, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1000 = !DISubprogram(name: "BtlMove_BeginRiseToOpponent", scope: !2, file: !2, line: 69, type: !402, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1001 = !DISubprogram(name: "BtlAtk_GetLaunchSpeed", scope: !2, file: !2, line: 97, type: !360, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1002 = !DISubprogram(name: "BtlAnim_GetId", scope: !2, file: !2, line: 40, type: !363, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1003 = !DISubprogram(name: "BtlAnim_AdvanceThen", scope: !2, file: !2, line: 38, type: !1004, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1004 = !DISubroutineType(types: !1005)
!1005 = !{!27, !220, !27, !15, !27}
!1006 = !DISubprogram(name: "BtlAnim_Advance", scope: !2, file: !2, line: 35, type: !218, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1007 = !DISubprogram(name: "BtlAnim_GetFrame", scope: !2, file: !2, line: 39, type: !360, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1008 = !DISubprogram(name: "BtlMove_ApplyGravity", scope: !2, file: !2, line: 68, type: !402, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1009 = !DISubprogram(name: "BtlDecide_Main", scope: !2, file: !2, line: 93, type: !406, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1010 = !DISubprogram(name: "BtlAct_GetHeightRatio", scope: !2, file: !2, line: 27, type: !360, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1011 = !DISubprogram(name: "BtlParam_GetFlags2", scope: !2, file: !2, line: 100, type: !363, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1012 = distinct !DISubprogram(name: "BtlAct_RushAutoHandler", scope: !2, file: !2, line: 444, type: !218, scopeLine: 444, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !1013, keyInstructions: true)
!1013 = !{!1014, !1015, !1016, !1021, !1022}
!1014 = !DILocalVariable(name: "chr", arg: 1, scope: !1012, file: !2, line: 444, type: !220)
!1015 = !DILocalVariable(name: "phase", arg: 2, scope: !1012, file: !2, line: 444, type: !27)
!1016 = !DILocalVariable(name: "__r2l16", scope: !1017, file: !2, line: 461, type: !17)
!1017 = distinct !DILexicalBlock(scope: !1018, file: !2, line: 461, column: 18)
!1018 = distinct !DILexicalBlock(scope: !1019, file: !2, line: 452, column: 37)
!1019 = distinct !DILexicalBlock(scope: !1020, file: !2, line: 451, column: 21)
!1020 = distinct !DILexicalBlock(scope: !1012, file: !2, line: 451, column: 9)
!1021 = !DILocalVariable(name: "__r2l17", scope: !1017, file: !2, line: 461, type: !28)
!1022 = !DILocalVariable(name: "__r2l18", scope: !1017, file: !2, line: 461, type: !220)
!1023 = !DILocation(line: 0, scope: !1012)
!1024 = !DILocation(line: 445, column: 15, scope: !1025, atomGroup: 1, atomRank: 1)
!1025 = distinct !DILexicalBlock(scope: !1012, file: !2, line: 445, column: 9)
!1026 = !DILocation(line: 446, column: 13, scope: !1027)
!1027 = distinct !DILexicalBlock(scope: !1028, file: !2, line: 446, column: 13)
!1028 = distinct !DILexicalBlock(scope: !1025, file: !2, line: 445, column: 21)
!1029 = !DILocation(line: 446, column: 33, scope: !1027, atomGroup: 2, atomRank: 2)
!1030 = !DILocation(line: 446, column: 33, scope: !1027, atomGroup: 2, atomRank: 1)
!1031 = !DILocation(line: 447, column: 13, scope: !1032)
!1032 = distinct !DILexicalBlock(scope: !1027, file: !2, line: 446, column: 42)
!1033 = !DILocation(line: 448, column: 9, scope: !1032)
!1034 = !DILocation(line: 449, column: 40, scope: !1028)
!1035 = !DILocation(line: 449, column: 48, scope: !1028)
!1036 = !DILocation(line: 449, column: 35, scope: !1028)
!1037 = !DILocation(line: 449, column: 9, scope: !1028)
!1038 = !DILocation(line: 451, column: 15, scope: !1020, atomGroup: 3, atomRank: 1)
!1039 = !DILocation(line: 452, column: 17, scope: !1019, atomGroup: 4, atomRank: 2)
!1040 = !DILocation(line: 452, column: 9, scope: !1019, atomGroup: 4, atomRank: 1)
!1041 = !DILocation(line: 460, column: 17, scope: !1018)
!1042 = !DILocation(line: 0, scope: !1017)
!1043 = !DILocation(line: 461, column: 75, scope: !1017)
!1044 = !DILocation(line: 461, column: 94, scope: !1017, atomGroup: 6, atomRank: 2)
!1045 = !DILocation(line: 461, column: 129, scope: !1017)
!1046 = !DILocation(line: 462, column: 17, scope: !1018, atomGroup: 8, atomRank: 1)
!1047 = !DILocation(line: 464, column: 17, scope: !1018)
!1048 = !DILocation(line: 465, column: 17, scope: !1018)
!1049 = !DILocation(line: 466, column: 17, scope: !1018, atomGroup: 9, atomRank: 1)
!1050 = !DILocation(line: 468, column: 21, scope: !1051)
!1051 = distinct !DILexicalBlock(scope: !1018, file: !2, line: 468, column: 21)
!1052 = !DILocation(line: 468, column: 21, scope: !1051, atomGroup: 10, atomRank: 2)
!1053 = !DILocation(line: 468, column: 21, scope: !1051, atomGroup: 10, atomRank: 1)
!1054 = !DILocation(line: 469, column: 21, scope: !1055)
!1055 = distinct !DILexicalBlock(scope: !1051, file: !2, line: 468, column: 46)
!1056 = !DILocation(line: 470, column: 17, scope: !1055)
!1057 = !DILocation(line: 471, column: 22, scope: !1058)
!1058 = distinct !DILexicalBlock(scope: !1018, file: !2, line: 471, column: 21)
!1059 = !DILocation(line: 471, column: 22, scope: !1058, atomGroup: 11, atomRank: 2)
!1060 = !DILocation(line: 471, column: 21, scope: !1058, atomGroup: 11, atomRank: 1)
!1061 = !DILocation(line: 472, column: 25, scope: !1062)
!1062 = distinct !DILexicalBlock(scope: !1063, file: !2, line: 472, column: 25)
!1063 = distinct !DILexicalBlock(scope: !1058, file: !2, line: 471, column: 42)
!1064 = !DILocation(line: 472, column: 46, scope: !1062)
!1065 = !DILocation(line: 472, column: 57, scope: !1062)
!1066 = !DILocation(line: 472, column: 78, scope: !1062)
!1067 = !DILocation(line: 472, column: 53, scope: !1062, atomGroup: 12, atomRank: 2)
!1068 = !DILocation(line: 472, column: 53, scope: !1062, atomGroup: 12, atomRank: 1)
!1069 = !DILocation(line: 473, column: 25, scope: !1070)
!1070 = distinct !DILexicalBlock(scope: !1062, file: !2, line: 472, column: 86)
!1071 = !DILocation(line: 474, column: 21, scope: !1070)
!1072 = !DILocation(line: 480, column: 9, scope: !1019)
!1073 = !DILocation(line: 481, column: 9, scope: !1019)
!1074 = !DILocation(line: 482, column: 9, scope: !1019)
!1075 = !DILocation(line: 483, column: 9, scope: !1019)
!1076 = !DILocation(line: 484, column: 13, scope: !1077)
!1077 = distinct !DILexicalBlock(scope: !1019, file: !2, line: 484, column: 13)
!1078 = !DILocation(line: 484, column: 13, scope: !1077, atomGroup: 14, atomRank: 2)
!1079 = !DILocation(line: 484, column: 13, scope: !1077, atomGroup: 14, atomRank: 1)
!1080 = !DILocation(line: 485, column: 13, scope: !1081)
!1081 = distinct !DILexicalBlock(scope: !1077, file: !2, line: 484, column: 42)
!1082 = !DILocation(line: 486, column: 9, scope: !1081)
!1083 = !DILocation(line: 488, column: 1, scope: !1012, atomGroup: 15, atomRank: 1)
!1084 = !DISubprogram(name: "BtlAct_GetPrev", scope: !2, file: !2, line: 28, type: !363, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1085 = !DISubprogram(name: "ChrCam_RequestCut", scope: !2, file: !2, line: 91, type: !1086, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1086 = !DISubroutineType(types: !1087)
!1087 = !{null, !220, !27, !27}
!1088 = !DISubprogram(name: "BtlAnim_IsNew", scope: !2, file: !2, line: 43, type: !363, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1089 = distinct !DISubprogram(name: "BtlAct_RushRapidHandler", scope: !2, file: !2, line: 491, type: !218, scopeLine: 491, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !1090, keyInstructions: true)
!1090 = !{!1091, !1092, !1093, !1094, !1095, !1096, !1097, !1103, !1104, !1110, !1120}
!1091 = !DILocalVariable(name: "chr", arg: 1, scope: !1089, file: !2, line: 491, type: !220)
!1092 = !DILocalVariable(name: "phase", arg: 2, scope: !1089, file: !2, line: 491, type: !27)
!1093 = !DILocalVariable(name: "pose", scope: !1089, file: !2, line: 492, type: !813)
!1094 = !DILocalVariable(name: "next", scope: !1089, file: !2, line: 493, type: !27)
!1095 = !DILocalVariable(name: "can", scope: !1089, file: !2, line: 494, type: !27)
!1096 = !DILocalVariable(name: "go", scope: !1089, file: !2, line: 495, type: !27)
!1097 = !DILocalVariable(name: "__r2l19", scope: !1098, file: !2, line: 500, type: !27)
!1098 = distinct !DILexicalBlock(scope: !1099, file: !2, line: 500, column: 14)
!1099 = distinct !DILexicalBlock(scope: !1100, file: !2, line: 498, column: 42)
!1100 = distinct !DILexicalBlock(scope: !1101, file: !2, line: 498, column: 13)
!1101 = distinct !DILexicalBlock(scope: !1102, file: !2, line: 497, column: 21)
!1102 = distinct !DILexicalBlock(scope: !1089, file: !2, line: 497, column: 9)
!1103 = !DILocalVariable(name: "__r2l20", scope: !1098, file: !2, line: 500, type: !220)
!1104 = !DILocalVariable(name: "__r2l21", scope: !1105, file: !2, line: 527, type: !624)
!1105 = distinct !DILexicalBlock(scope: !1106, file: !2, line: 527, column: 51)
!1106 = distinct !DILexicalBlock(scope: !1107, file: !2, line: 527, column: 21)
!1107 = distinct !DILexicalBlock(scope: !1108, file: !2, line: 516, column: 37)
!1108 = distinct !DILexicalBlock(scope: !1109, file: !2, line: 514, column: 21)
!1109 = distinct !DILexicalBlock(scope: !1089, file: !2, line: 514, column: 9)
!1110 = !DILocalVariable(name: "__r2l22", scope: !1111, file: !2, line: 582, type: !27)
!1111 = distinct !DILexicalBlock(scope: !1112, file: !2, line: 582, column: 22)
!1112 = distinct !DILexicalBlock(scope: !1113, file: !2, line: 581, column: 50)
!1113 = distinct !DILexicalBlock(scope: !1114, file: !2, line: 581, column: 21)
!1114 = distinct !DILexicalBlock(scope: !1115, file: !2, line: 580, column: 21)
!1115 = distinct !DILexicalBlock(scope: !1116, file: !2, line: 580, column: 17)
!1116 = distinct !DILexicalBlock(scope: !1117, file: !2, line: 571, column: 18)
!1117 = distinct !DILexicalBlock(scope: !1118, file: !2, line: 571, column: 13)
!1118 = distinct !DILexicalBlock(scope: !1119, file: !2, line: 552, column: 21)
!1119 = distinct !DILexicalBlock(scope: !1089, file: !2, line: 552, column: 9)
!1120 = !DILocalVariable(name: "__r2l23", scope: !1111, file: !2, line: 582, type: !220)
!1121 = !DILocation(line: 0, scope: !1089)
!1122 = !DILocation(line: 497, column: 15, scope: !1102, atomGroup: 1, atomRank: 1)
!1123 = !DILocation(line: 498, column: 13, scope: !1100)
!1124 = !DILocation(line: 498, column: 33, scope: !1100, atomGroup: 2, atomRank: 2)
!1125 = !DILocation(line: 498, column: 33, scope: !1100, atomGroup: 2, atomRank: 1)
!1126 = !DILocation(line: 499, column: 18, scope: !1099)
!1127 = !DILocation(line: 499, column: 25, scope: !1099, atomGroup: 3, atomRank: 1)
!1128 = !DILocation(line: 500, column: 39, scope: !1098, atomGroup: 4, atomRank: 2)
!1129 = !DILocation(line: 0, scope: !1098)
!1130 = !DILocation(line: 500, column: 97, scope: !1098)
!1131 = !DILocation(line: 501, column: 13, scope: !1099)
!1132 = !DILocation(line: 502, column: 9, scope: !1099)
!1133 = !DILocation(line: 503, column: 42, scope: !1101)
!1134 = !DILocation(line: 503, column: 23, scope: !1101, atomGroup: 6, atomRank: 2)
!1135 = !DILocation(line: 503, column: 21, scope: !1101, atomGroup: 6, atomRank: 1)
!1136 = !DILocation(line: 504, column: 39, scope: !1101)
!1137 = !DILocation(line: 504, column: 9, scope: !1101)
!1138 = !DILocation(line: 505, column: 20, scope: !1101)
!1139 = !DILocation(line: 505, column: 20, scope: !1101, atomGroup: 7, atomRank: 2)
!1140 = !DILocation(line: 505, column: 20, scope: !1101, atomGroup: 7, atomRank: 1)
!1141 = !DILocation(line: 506, column: 9, scope: !1101)
!1142 = !DILocation(line: 507, column: 9, scope: !1101)
!1143 = !DILocation(line: 508, column: 16, scope: !1101, atomGroup: 8, atomRank: 3)
!1144 = !DILocation(line: 508, column: 16, scope: !1101, atomGroup: 8, atomRank: 2)
!1145 = !DILocation(line: 509, column: 23, scope: !1101, atomGroup: 9, atomRank: 2)
!1146 = !DILocation(line: 509, column: 15, scope: !1101)
!1147 = !DILocation(line: 509, column: 21, scope: !1101, atomGroup: 9, atomRank: 1)
!1148 = !DILocation(line: 510, column: 13, scope: !1149)
!1149 = distinct !DILexicalBlock(scope: !1101, file: !2, line: 510, column: 13)
!1150 = !DILocation(line: 510, column: 13, scope: !1149, atomGroup: 10, atomRank: 2)
!1151 = !DILocation(line: 510, column: 13, scope: !1149, atomGroup: 10, atomRank: 1)
!1152 = !DILocation(line: 511, column: 44, scope: !1153)
!1153 = distinct !DILexicalBlock(scope: !1149, file: !2, line: 510, column: 42)
!1154 = !DILocation(line: 511, column: 52, scope: !1153)
!1155 = !DILocation(line: 511, column: 39, scope: !1153)
!1156 = !DILocation(line: 511, column: 13, scope: !1153)
!1157 = !DILocation(line: 512, column: 9, scope: !1153)
!1158 = !DILocation(line: 515, column: 16, scope: !1108)
!1159 = !DILocation(line: 516, column: 17, scope: !1108, atomGroup: 13, atomRank: 2)
!1160 = !DILocation(line: 516, column: 9, scope: !1108, atomGroup: 13, atomRank: 1)
!1161 = !DILocation(line: 515, column: 16, scope: !1108, atomGroup: 12, atomRank: 2)
!1162 = !DILocation(line: 521, column: 17, scope: !1107)
!1163 = !DILocation(line: 522, column: 17, scope: !1107)
!1164 = !DILocation(line: 523, column: 17, scope: !1107)
!1165 = !DILocation(line: 524, column: 17, scope: !1107)
!1166 = !DILocation(line: 525, column: 17, scope: !1107, atomGroup: 14, atomRank: 1)
!1167 = !DILocation(line: 527, column: 21, scope: !1106)
!1168 = !DILocation(line: 527, column: 76, scope: !1105, atomGroup: 15, atomRank: 2)
!1169 = !DILocation(line: 0, scope: !1105)
!1170 = !DILocation(line: 527, column: 98, scope: !1105)
!1171 = !DILocation(line: 527, column: 45, scope: !1106)
!1172 = !DILocation(line: 527, column: 43, scope: !1106, atomGroup: 16, atomRank: 2)
!1173 = !DILocation(line: 527, column: 43, scope: !1106, atomGroup: 16, atomRank: 1)
!1174 = !DILocation(line: 528, column: 21, scope: !1175)
!1175 = distinct !DILexicalBlock(scope: !1106, file: !2, line: 527, column: 143)
!1176 = !DILocation(line: 529, column: 21, scope: !1175)
!1177 = !DILocation(line: 530, column: 17, scope: !1175)
!1178 = !DILocation(line: 531, column: 21, scope: !1179)
!1179 = distinct !DILexicalBlock(scope: !1106, file: !2, line: 530, column: 24)
!1180 = !DILocation(line: 533, column: 21, scope: !1181)
!1181 = distinct !DILexicalBlock(scope: !1107, file: !2, line: 533, column: 21)
!1182 = !DILocation(line: 533, column: 21, scope: !1181, atomGroup: 17, atomRank: 2)
!1183 = !DILocation(line: 533, column: 21, scope: !1181, atomGroup: 17, atomRank: 1)
!1184 = !DILocation(line: 534, column: 21, scope: !1185)
!1185 = distinct !DILexicalBlock(scope: !1181, file: !2, line: 533, column: 46)
!1186 = !DILocation(line: 535, column: 17, scope: !1185)
!1187 = !DILocation(line: 536, column: 21, scope: !1188)
!1188 = distinct !DILexicalBlock(scope: !1107, file: !2, line: 536, column: 21)
!1189 = !DILocation(line: 536, column: 21, scope: !1188, atomGroup: 18, atomRank: 2)
!1190 = !DILocation(line: 536, column: 21, scope: !1188, atomGroup: 18, atomRank: 1)
!1191 = !DILocation(line: 537, column: 21, scope: !1192)
!1192 = distinct !DILexicalBlock(scope: !1188, file: !2, line: 536, column: 50)
!1193 = !DILocation(line: 537, column: 42, scope: !1192)
!1194 = !DILocation(line: 537, column: 48, scope: !1192, atomGroup: 19, atomRank: 1)
!1195 = !DILocation(line: 538, column: 17, scope: !1192)
!1196 = !DILocation(line: 542, column: 17, scope: !1107)
!1197 = !DILocation(line: 543, column: 22, scope: !1198)
!1198 = distinct !DILexicalBlock(scope: !1107, file: !2, line: 543, column: 21)
!1199 = !DILocation(line: 543, column: 22, scope: !1198, atomGroup: 21, atomRank: 2)
!1200 = !DILocation(line: 543, column: 21, scope: !1198, atomGroup: 21, atomRank: 1)
!1201 = !DILocation(line: 544, column: 21, scope: !1202)
!1202 = distinct !DILexicalBlock(scope: !1198, file: !2, line: 543, column: 51)
!1203 = !DILocation(line: 545, column: 17, scope: !1202)
!1204 = !DILocation(line: 548, column: 9, scope: !1108)
!1205 = !DILocation(line: 549, column: 9, scope: !1108)
!1206 = !DILocation(line: 550, column: 9, scope: !1108)
!1207 = !DILocation(line: 552, column: 15, scope: !1119, atomGroup: 23, atomRank: 1)
!1208 = !DILocation(line: 555, column: 17, scope: !1118, atomGroup: 26, atomRank: 2)
!1209 = !DILocation(line: 555, column: 9, scope: !1118, atomGroup: 26, atomRank: 1)
!1210 = !DILocation(line: 561, column: 21, scope: !1211)
!1211 = distinct !DILexicalBlock(scope: !1212, file: !2, line: 561, column: 21)
!1212 = distinct !DILexicalBlock(scope: !1118, file: !2, line: 555, column: 37)
!1213 = !DILocation(line: 561, column: 21, scope: !1211, atomGroup: 28, atomRank: 2)
!1214 = !DILocation(line: 561, column: 21, scope: !1211, atomGroup: 28, atomRank: 1)
!1215 = !DILocation(line: 0, scope: !1118)
!1216 = !DILocation(line: 572, column: 17, scope: !1217)
!1217 = distinct !DILexicalBlock(scope: !1116, file: !2, line: 572, column: 17)
!1218 = !DILocation(line: 572, column: 17, scope: !1217, atomGroup: 35, atomRank: 2)
!1219 = !DILocation(line: 572, column: 42, scope: !1217, atomGroup: 35, atomRank: 1)
!1220 = !DILocation(line: 572, column: 45, scope: !1217)
!1221 = !DILocation(line: 572, column: 45, scope: !1217, atomGroup: 36, atomRank: 2)
!1222 = !DILocation(line: 572, column: 79, scope: !1217, atomGroup: 36, atomRank: 1)
!1223 = !DILocation(line: 572, column: 83, scope: !1217)
!1224 = !DILocation(line: 572, column: 83, scope: !1217, atomGroup: 37, atomRank: 2)
!1225 = !DILocation(line: 572, column: 79, scope: !1217, atomGroup: 37, atomRank: 1)
!1226 = !DILocation(line: 0, scope: !1217)
!1227 = !DILocation(line: 577, column: 17, scope: !1228)
!1228 = distinct !DILexicalBlock(scope: !1116, file: !2, line: 577, column: 17)
!1229 = !DILocation(line: 577, column: 17, scope: !1228, atomGroup: 38, atomRank: 2)
!1230 = !DILocation(line: 577, column: 17, scope: !1228, atomGroup: 38, atomRank: 1)
!1231 = !DILocation(line: 578, column: 17, scope: !1232)
!1232 = distinct !DILexicalBlock(scope: !1228, file: !2, line: 577, column: 52)
!1233 = !DILocation(line: 579, column: 13, scope: !1232)
!1234 = !DILocation(line: 580, column: 17, scope: !1115, atomGroup: 39, atomRank: 1)
!1235 = !DILocation(line: 581, column: 21, scope: !1113)
!1236 = !DILocation(line: 581, column: 21, scope: !1113, atomGroup: 40, atomRank: 2)
!1237 = !DILocation(line: 581, column: 21, scope: !1113, atomGroup: 40, atomRank: 1)
!1238 = !DILocation(line: 582, column: 47, scope: !1111, atomGroup: 41, atomRank: 2)
!1239 = !DILocation(line: 0, scope: !1111)
!1240 = !DILocation(line: 582, column: 100, scope: !1111)
!1241 = !DILocation(line: 583, column: 17, scope: !1112)
!1242 = !DILocation(line: 587, column: 1, scope: !1089, atomGroup: 43, atomRank: 1)
!1243 = !DISubprogram(name: "BtlParam_GetDashSound", scope: !2, file: !2, line: 105, type: !363, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1244 = !DISubprogram(name: "BtlCharSnd_PlayCommon", scope: !2, file: !2, line: 60, type: !396, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1245 = !DISubprogram(name: "BtlUtil_Clamp", scope: !2, file: !2, line: 86, type: !1246, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1246 = !DISubroutineType(types: !1247)
!1247 = !{!27, !27, !27, !27}
!1248 = !DISubprogram(name: "BtlAnim_SetObjRate", scope: !2, file: !2, line: 48, type: !500, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1249 = !DISubprogram(name: "ChrCam_EndCut", scope: !2, file: !2, line: 90, type: !402, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1250 = !DISubprogram(name: "BtlAct_TestAttackSkill", scope: !2, file: !2, line: 33, type: !218, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1251 = !DISubprogram(name: "BtlChar_TestMemberUnk70", scope: !2, file: !2, line: 62, type: !363, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1252 = distinct !DISubprogram(name: "BtlAct_SmashChargeHandler", scope: !2, file: !2, line: 590, type: !218, scopeLine: 590, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !1253, keyInstructions: true)
!1253 = !{!1254, !1255, !1256, !1258, !1259, !1260, !1261, !1262, !1263, !1264, !1265, !1266, !1267, !1268, !1275, !1276, !1277, !1285, !1286, !1287, !1296, !1297, !1298, !1306}
!1254 = !DILocalVariable(name: "chr", arg: 1, scope: !1252, file: !2, line: 590, type: !220)
!1255 = !DILocalVariable(name: "phase", arg: 2, scope: !1252, file: !2, line: 590, type: !27)
!1256 = !DILocalVariable(name: "frames", scope: !1252, file: !2, line: 591, type: !1257)
!1257 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !27, size: 32)
!1258 = !DILocalVariable(name: "cancelAt", scope: !1252, file: !2, line: 592, type: !185)
!1259 = !DILocalVariable(name: "pose", scope: !1252, file: !2, line: 593, type: !813)
!1260 = !DILocalVariable(name: "anim", scope: !1252, file: !2, line: 594, type: !27)
!1261 = !DILocalVariable(name: "yawMode", scope: !1252, file: !2, line: 595, type: !27)
!1262 = !DILocalVariable(name: "pitchMode", scope: !1252, file: !2, line: 596, type: !27)
!1263 = !DILocalVariable(name: "charging", scope: !1252, file: !2, line: 597, type: !27)
!1264 = !DILocalVariable(name: "id", scope: !1252, file: !2, line: 598, type: !27)
!1265 = !DILocalVariable(name: "speed", scope: !1252, file: !2, line: 599, type: !15)
!1266 = !DILocalVariable(name: "accel", scope: !1252, file: !2, line: 600, type: !15)
!1267 = !DILocalVariable(name: "turn", scope: !1252, file: !2, line: 601, type: !15)
!1268 = !DILocalVariable(name: "__r2l24", scope: !1269, file: !2, line: 650, type: !17)
!1269 = distinct !DILexicalBlock(scope: !1270, file: !2, line: 650, column: 22)
!1270 = distinct !DILexicalBlock(scope: !1271, file: !2, line: 649, column: 51)
!1271 = distinct !DILexicalBlock(scope: !1272, file: !2, line: 649, column: 21)
!1272 = distinct !DILexicalBlock(scope: !1273, file: !2, line: 641, column: 37)
!1273 = distinct !DILexicalBlock(scope: !1274, file: !2, line: 629, column: 21)
!1274 = distinct !DILexicalBlock(scope: !1252, file: !2, line: 629, column: 9)
!1275 = !DILocalVariable(name: "__r2l25", scope: !1269, file: !2, line: 650, type: !28)
!1276 = !DILocalVariable(name: "__r2l26", scope: !1269, file: !2, line: 650, type: !220)
!1277 = !DILocalVariable(name: "__r2l27", scope: !1278, file: !2, line: 726, type: !17)
!1278 = distinct !DILexicalBlock(scope: !1279, file: !2, line: 726, column: 22)
!1279 = distinct !DILexicalBlock(scope: !1280, file: !2, line: 725, column: 35)
!1280 = distinct !DILexicalBlock(scope: !1281, file: !2, line: 725, column: 21)
!1281 = distinct !DILexicalBlock(scope: !1282, file: !2, line: 712, column: 20)
!1282 = distinct !DILexicalBlock(scope: !1283, file: !2, line: 703, column: 17)
!1283 = distinct !DILexicalBlock(scope: !1284, file: !2, line: 702, column: 23)
!1284 = distinct !DILexicalBlock(scope: !1273, file: !2, line: 702, column: 13)
!1285 = !DILocalVariable(name: "__r2l28", scope: !1278, file: !2, line: 726, type: !28)
!1286 = !DILocalVariable(name: "__r2l29", scope: !1278, file: !2, line: 726, type: !220)
!1287 = !DILocalVariable(name: "__r2l30", scope: !1288, file: !2, line: 796, type: !17)
!1288 = distinct !DILexicalBlock(scope: !1289, file: !2, line: 796, column: 26)
!1289 = distinct !DILexicalBlock(scope: !1290, file: !2, line: 795, column: 43)
!1290 = distinct !DILexicalBlock(scope: !1291, file: !2, line: 795, column: 25)
!1291 = distinct !DILexicalBlock(scope: !1292, file: !2, line: 761, column: 51)
!1292 = distinct !DILexicalBlock(scope: !1293, file: !2, line: 761, column: 21)
!1293 = distinct !DILexicalBlock(scope: !1294, file: !2, line: 748, column: 37)
!1294 = distinct !DILexicalBlock(scope: !1295, file: !2, line: 747, column: 21)
!1295 = distinct !DILexicalBlock(scope: !1252, file: !2, line: 747, column: 9)
!1296 = !DILocalVariable(name: "__r2l31", scope: !1288, file: !2, line: 796, type: !28)
!1297 = !DILocalVariable(name: "__r2l32", scope: !1288, file: !2, line: 796, type: !220)
!1298 = !DILocalVariable(name: "__r2l33", scope: !1299, file: !2, line: 833, type: !27)
!1299 = distinct !DILexicalBlock(scope: !1300, file: !2, line: 833, column: 30)
!1300 = distinct !DILexicalBlock(scope: !1301, file: !2, line: 832, column: 67)
!1301 = distinct !DILexicalBlock(scope: !1302, file: !2, line: 832, column: 29)
!1302 = distinct !DILexicalBlock(scope: !1303, file: !2, line: 831, column: 48)
!1303 = distinct !DILexicalBlock(scope: !1304, file: !2, line: 831, column: 25)
!1304 = distinct !DILexicalBlock(scope: !1305, file: !2, line: 806, column: 50)
!1305 = distinct !DILexicalBlock(scope: !1293, file: !2, line: 806, column: 21)
!1306 = !DILocalVariable(name: "__r2l34", scope: !1299, file: !2, line: 833, type: !220)
!1307 = !DILocation(line: 0, scope: !1252)
!1308 = !DILocation(line: 591, column: 41, scope: !1252)
!1309 = !DILocation(line: 591, column: 36, scope: !1252, atomGroup: 1, atomRank: 3)
!1310 = !DILocation(line: 591, column: 35, scope: !1252, atomGroup: 1, atomRank: 2)
!1311 = !DILocation(line: 592, column: 43, scope: !1252)
!1312 = !DILocation(line: 592, column: 37, scope: !1252, atomGroup: 2, atomRank: 2)
!1313 = !DILocation(line: 603, column: 15, scope: !1314, atomGroup: 3, atomRank: 1)
!1314 = distinct !DILexicalBlock(scope: !1252, file: !2, line: 603, column: 9)
!1315 = !DILocation(line: 605, column: 17, scope: !1316, atomGroup: 5, atomRank: 2)
!1316 = distinct !DILexicalBlock(scope: !1314, file: !2, line: 603, column: 21)
!1317 = !DILocation(line: 605, column: 9, scope: !1316, atomGroup: 5, atomRank: 1)
!1318 = !DILocation(line: 0, scope: !1316)
!1319 = !DILocation(line: 625, column: 9, scope: !1316)
!1320 = !DILocation(line: 626, column: 9, scope: !1316)
!1321 = !DILocation(line: 627, column: 9, scope: !1316)
!1322 = !DILocation(line: 629, column: 15, scope: !1274, atomGroup: 18, atomRank: 1)
!1323 = !DILocation(line: 636, column: 13, scope: !1324)
!1324 = distinct !DILexicalBlock(scope: !1273, file: !2, line: 636, column: 13)
!1325 = !DILocation(line: 636, column: 13, scope: !1324, atomGroup: 25, atomRank: 2)
!1326 = !DILocation(line: 636, column: 13, scope: !1324, atomGroup: 25, atomRank: 1)
!1327 = !DILocation(line: 641, column: 17, scope: !1273, atomGroup: 29, atomRank: 2)
!1328 = !DILocation(line: 641, column: 9, scope: !1273, atomGroup: 29, atomRank: 1)
!1329 = !DILocation(line: 0, scope: !502, inlinedAt: !1330)
!1330 = distinct !DILocation(line: 648, column: 17, scope: !1272)
!1331 = !DILocation(line: 201, column: 23, scope: !502, inlinedAt: !1330)
!1332 = !DILocation(line: 201, column: 13, scope: !502, inlinedAt: !1330)
!1333 = !DILocation(line: 201, column: 30, scope: !502, inlinedAt: !1330, atomGroup: 1, atomRank: 2)
!1334 = !DILocation(line: 202, column: 13, scope: !502, inlinedAt: !1330, atomGroup: 2, atomRank: 2)
!1335 = !DILocation(line: 203, column: 13, scope: !502, inlinedAt: !1330, atomGroup: 3, atomRank: 2)
!1336 = !DILocation(line: 205, column: 42, scope: !502, inlinedAt: !1330)
!1337 = !DILocation(line: 205, column: 47, scope: !502, inlinedAt: !1330)
!1338 = !DILocation(line: 205, column: 55, scope: !502, inlinedAt: !1330)
!1339 = !DILocation(line: 205, column: 51, scope: !502, inlinedAt: !1330)
!1340 = !DILocation(line: 205, column: 60, scope: !502, inlinedAt: !1330)
!1341 = !DILocation(line: 205, column: 5, scope: !502, inlinedAt: !1330)
!1342 = !DILocation(line: 649, column: 22, scope: !1271)
!1343 = !DILocation(line: 649, column: 22, scope: !1271, atomGroup: 30, atomRank: 2)
!1344 = !DILocation(line: 649, column: 21, scope: !1271, atomGroup: 30, atomRank: 1)
!1345 = !DILocation(line: 0, scope: !1269)
!1346 = !DILocation(line: 650, column: 79, scope: !1269)
!1347 = !DILocation(line: 650, column: 98, scope: !1269, atomGroup: 32, atomRank: 2)
!1348 = !DILocation(line: 650, column: 133, scope: !1269)
!1349 = !DILocation(line: 651, column: 17, scope: !1270)
!1350 = !DILocation(line: 652, column: 21, scope: !1351)
!1351 = distinct !DILexicalBlock(scope: !1271, file: !2, line: 651, column: 24)
!1352 = !DILocation(line: 662, column: 17, scope: !1272)
!1353 = !DILocation(line: 663, column: 22, scope: !1354)
!1354 = distinct !DILexicalBlock(scope: !1272, file: !2, line: 663, column: 21)
!1355 = !DILocation(line: 663, column: 22, scope: !1354, atomGroup: 36, atomRank: 2)
!1356 = !DILocation(line: 0, scope: !1354)
!1357 = !DILocation(line: 663, column: 21, scope: !1354, atomGroup: 36, atomRank: 1)
!1358 = !DILocation(line: 665, column: 38, scope: !1359)
!1359 = distinct !DILexicalBlock(scope: !1360, file: !2, line: 664, column: 50)
!1360 = distinct !DILexicalBlock(scope: !1361, file: !2, line: 664, column: 25)
!1361 = distinct !DILexicalBlock(scope: !1354, file: !2, line: 663, column: 51)
!1362 = !DILocation(line: 665, column: 38, scope: !1359, atomGroup: 38, atomRank: 2)
!1363 = !DILocation(line: 665, column: 38, scope: !1359, atomGroup: 38, atomRank: 1)
!1364 = !DILocation(line: 666, column: 21, scope: !1359)
!1365 = !DILocation(line: 678, column: 21, scope: !1366)
!1366 = distinct !DILexicalBlock(scope: !1272, file: !2, line: 678, column: 21)
!1367 = !DILocation(line: 678, column: 21, scope: !1366, atomGroup: 41, atomRank: 2)
!1368 = !DILocation(line: 678, column: 21, scope: !1366, atomGroup: 41, atomRank: 1)
!1369 = !DILocation(line: 679, column: 46, scope: !1370)
!1370 = distinct !DILexicalBlock(scope: !1371, file: !2, line: 679, column: 25)
!1371 = distinct !DILexicalBlock(scope: !1366, file: !2, line: 678, column: 41)
!1372 = !DILocation(line: 679, column: 39, scope: !1370, atomGroup: 42, atomRank: 2)
!1373 = !DILocation(line: 679, column: 39, scope: !1370, atomGroup: 42, atomRank: 1)
!1374 = !DILocation(line: 680, column: 25, scope: !1375)
!1375 = distinct !DILexicalBlock(scope: !1370, file: !2, line: 679, column: 54)
!1376 = !DILocation(line: 681, column: 25, scope: !1375)
!1377 = !DILocation(line: 682, column: 21, scope: !1375)
!1378 = !DILocation(line: 0, scope: !560, inlinedAt: !1379)
!1379 = distinct !DILocation(line: 683, column: 21, scope: !1371)
!1380 = !DILocation(line: 222, column: 16, scope: !560, inlinedAt: !1379, atomGroup: 1, atomRank: 2)
!1381 = !DILocation(line: 224, column: 14, scope: !567, inlinedAt: !1379, atomGroup: 2, atomRank: 2)
!1382 = !DILocation(line: 224, column: 14, scope: !567, inlinedAt: !1379, atomGroup: 2, atomRank: 1)
!1383 = !DILocation(line: 225, column: 9, scope: !570, inlinedAt: !1379)
!1384 = !DILocation(line: 226, column: 5, scope: !570, inlinedAt: !1379)
!1385 = !DILocation(line: 684, column: 28, scope: !1371, atomGroup: 43, atomRank: 3)
!1386 = !DILocation(line: 684, column: 28, scope: !1371, atomGroup: 43, atomRank: 2)
!1387 = !DILocation(line: 685, column: 35, scope: !1371, atomGroup: 44, atomRank: 2)
!1388 = !DILocation(line: 685, column: 27, scope: !1371)
!1389 = !DILocation(line: 685, column: 33, scope: !1371, atomGroup: 44, atomRank: 1)
!1390 = !DILocation(line: 686, column: 17, scope: !1371)
!1391 = !DILocation(line: 687, column: 46, scope: !1272)
!1392 = !DILocation(line: 687, column: 53, scope: !1272)
!1393 = !DILocation(line: 687, column: 17, scope: !1272)
!1394 = !DILocation(line: 688, column: 21, scope: !1395)
!1395 = distinct !DILexicalBlock(scope: !1272, file: !2, line: 688, column: 21)
!1396 = !DILocation(line: 688, column: 21, scope: !1395, atomGroup: 45, atomRank: 2)
!1397 = !DILocation(line: 688, column: 21, scope: !1395, atomGroup: 45, atomRank: 1)
!1398 = !DILocation(line: 689, column: 21, scope: !1399)
!1399 = distinct !DILexicalBlock(scope: !1395, file: !2, line: 688, column: 46)
!1400 = !DILocation(line: 690, column: 17, scope: !1399)
!1401 = !DILocation(line: 694, column: 21, scope: !1402)
!1402 = distinct !DILexicalBlock(scope: !1272, file: !2, line: 694, column: 21)
!1403 = !DILocation(line: 694, column: 21, scope: !1402, atomGroup: 49, atomRank: 2)
!1404 = !DILocation(line: 694, column: 21, scope: !1402, atomGroup: 49, atomRank: 1)
!1405 = !DILocation(line: 695, column: 25, scope: !1406)
!1406 = distinct !DILexicalBlock(scope: !1407, file: !2, line: 695, column: 25)
!1407 = distinct !DILexicalBlock(scope: !1402, file: !2, line: 694, column: 55)
!1408 = !DILocation(line: 695, column: 25, scope: !1406, atomGroup: 50, atomRank: 2)
!1409 = !DILocation(line: 695, column: 53, scope: !1406, atomGroup: 50, atomRank: 1)
!1410 = !DILocation(line: 695, column: 56, scope: !1406)
!1411 = !DILocation(line: 695, column: 56, scope: !1406, atomGroup: 51, atomRank: 2)
!1412 = !DILocation(line: 695, column: 53, scope: !1406, atomGroup: 51, atomRank: 1)
!1413 = !DILocation(line: 698, column: 21, scope: !1414)
!1414 = distinct !DILexicalBlock(scope: !1406, file: !2, line: 695, column: 85)
!1415 = !DILocation(line: 703, column: 18, scope: !1282)
!1416 = !DILocation(line: 703, column: 18, scope: !1282, atomGroup: 56, atomRank: 2)
!1417 = !DILocation(line: 703, column: 17, scope: !1282, atomGroup: 56, atomRank: 1)
!1418 = !DILocation(line: 704, column: 21, scope: !1419)
!1419 = distinct !DILexicalBlock(scope: !1420, file: !2, line: 704, column: 21)
!1420 = distinct !DILexicalBlock(scope: !1282, file: !2, line: 703, column: 47)
!1421 = !DILocation(line: 704, column: 21, scope: !1419, atomGroup: 57, atomRank: 2)
!1422 = !DILocation(line: 704, column: 21, scope: !1419, atomGroup: 57, atomRank: 1)
!1423 = !DILocation(line: 705, column: 21, scope: !1424)
!1424 = distinct !DILexicalBlock(scope: !1419, file: !2, line: 704, column: 45)
!1425 = !DILocation(line: 706, column: 30, scope: !1426)
!1426 = distinct !DILexicalBlock(scope: !1424, file: !2, line: 706, column: 25)
!1427 = !DILocation(line: 706, column: 37, scope: !1426, atomGroup: 58, atomRank: 2)
!1428 = !DILocation(line: 706, column: 37, scope: !1426, atomGroup: 58, atomRank: 1)
!1429 = !DILocation(line: 707, column: 25, scope: !1430)
!1430 = distinct !DILexicalBlock(scope: !1426, file: !2, line: 706, column: 43)
!1431 = !DILocation(line: 708, column: 25, scope: !1430)
!1432 = !DILocation(line: 710, column: 32, scope: !1424)
!1433 = !DILocation(line: 709, column: 21, scope: !1430)
!1434 = !DILocation(line: 710, column: 32, scope: !1424, atomGroup: 59, atomRank: 2)
!1435 = !DILocation(line: 710, column: 32, scope: !1424, atomGroup: 59, atomRank: 1)
!1436 = !DILocation(line: 711, column: 17, scope: !1424)
!1437 = !DILocation(line: 713, column: 21, scope: !1438)
!1438 = distinct !DILexicalBlock(scope: !1281, file: !2, line: 713, column: 21)
!1439 = !DILocation(line: 713, column: 29, scope: !1438, atomGroup: 60, atomRank: 2)
!1440 = !DILocation(line: 713, column: 29, scope: !1438, atomGroup: 60, atomRank: 1)
!1441 = !DILocation(line: 714, column: 21, scope: !1442)
!1442 = distinct !DILexicalBlock(scope: !1438, file: !2, line: 713, column: 35)
!1443 = !DILocation(line: 715, column: 21, scope: !1442)
!1444 = !DILocation(line: 717, column: 21, scope: !1445)
!1445 = distinct !DILexicalBlock(scope: !1281, file: !2, line: 717, column: 21)
!1446 = !DILocation(line: 716, column: 17, scope: !1442)
!1447 = !DILocation(line: 717, column: 29, scope: !1445, atomGroup: 61, atomRank: 2)
!1448 = !DILocation(line: 717, column: 29, scope: !1445, atomGroup: 61, atomRank: 1)
!1449 = !DILocation(line: 718, column: 21, scope: !1450)
!1450 = distinct !DILexicalBlock(scope: !1445, file: !2, line: 717, column: 35)
!1451 = !DILocation(line: 725, column: 21, scope: !1280)
!1452 = !DILocation(line: 725, column: 29, scope: !1280, atomGroup: 67, atomRank: 2)
!1453 = !DILocation(line: 725, column: 29, scope: !1280, atomGroup: 67, atomRank: 1)
!1454 = !DILocation(line: 0, scope: !1278)
!1455 = !DILocation(line: 726, column: 79, scope: !1278)
!1456 = !DILocation(line: 726, column: 98, scope: !1278, atomGroup: 69, atomRank: 2)
!1457 = !DILocation(line: 726, column: 133, scope: !1278)
!1458 = !DILocation(line: 728, column: 26, scope: !1281)
!1459 = !DILocation(line: 727, column: 17, scope: !1279)
!1460 = !DILocation(line: 728, column: 26, scope: !1281, atomGroup: 71, atomRank: 2)
!1461 = !DILocation(line: 728, column: 26, scope: !1281, atomGroup: 71, atomRank: 1)
!1462 = !DILocation(line: 729, column: 17, scope: !1281)
!1463 = !DILocation(line: 730, column: 17, scope: !1281)
!1464 = !DILocation(line: 731, column: 17, scope: !1281)
!1465 = !DILocation(line: 732, column: 17, scope: !1281)
!1466 = !DILocation(line: 733, column: 17, scope: !1281)
!1467 = !DILocation(line: 0, scope: !1273)
!1468 = !DILocation(line: 736, column: 9, scope: !1273)
!1469 = !DILocation(line: 737, column: 9, scope: !1273)
!1470 = !DILocation(line: 738, column: 9, scope: !1273)
!1471 = !DILocation(line: 739, column: 9, scope: !1273)
!1472 = !DILocation(line: 740, column: 9, scope: !1273)
!1473 = !DILocation(line: 741, column: 9, scope: !1273)
!1474 = !DILocation(line: 742, column: 9, scope: !1273)
!1475 = !DILocation(line: 743, column: 13, scope: !1476)
!1476 = distinct !DILexicalBlock(scope: !1273, file: !2, line: 743, column: 13)
!1477 = !DILocation(line: 743, column: 13, scope: !1476, atomGroup: 72, atomRank: 2)
!1478 = !DILocation(line: 743, column: 13, scope: !1476, atomGroup: 72, atomRank: 1)
!1479 = !DILocation(line: 744, column: 13, scope: !1480)
!1480 = distinct !DILexicalBlock(scope: !1476, file: !2, line: 743, column: 42)
!1481 = !DILocation(line: 745, column: 9, scope: !1480)
!1482 = !DILocation(line: 748, column: 17, scope: !1294, atomGroup: 74, atomRank: 2)
!1483 = !DILocation(line: 748, column: 9, scope: !1294, atomGroup: 74, atomRank: 1)
!1484 = !DILocation(line: 761, column: 22, scope: !1292)
!1485 = !DILocation(line: 761, column: 22, scope: !1292, atomGroup: 75, atomRank: 2)
!1486 = !DILocation(line: 761, column: 21, scope: !1292, atomGroup: 75, atomRank: 1)
!1487 = !DILocation(line: 762, column: 25, scope: !1488)
!1488 = distinct !DILexicalBlock(scope: !1291, file: !2, line: 762, column: 25)
!1489 = !DILocation(line: 762, column: 25, scope: !1488, atomGroup: 76, atomRank: 2)
!1490 = !DILocation(line: 765, column: 25, scope: !1491)
!1491 = distinct !DILexicalBlock(scope: !1291, file: !2, line: 765, column: 25)
!1492 = !DILocation(line: 762, column: 25, scope: !1488, atomGroup: 76, atomRank: 1)
!1493 = !DILocation(line: 763, column: 38, scope: !1494, atomGroup: 77, atomRank: 2)
!1494 = distinct !DILexicalBlock(scope: !1488, file: !2, line: 762, column: 60)
!1495 = !DILocation(line: 763, column: 38, scope: !1494, atomGroup: 77, atomRank: 1)
!1496 = !DILocation(line: 764, column: 21, scope: !1494)
!1497 = !DILocation(line: 765, column: 38, scope: !1491)
!1498 = !DILocation(line: 765, column: 38, scope: !1491, atomGroup: 78, atomRank: 2)
!1499 = !DILocation(line: 765, column: 38, scope: !1491, atomGroup: 78, atomRank: 1)
!1500 = !DILocation(line: 766, column: 34, scope: !1501)
!1501 = distinct !DILexicalBlock(scope: !1502, file: !2, line: 766, column: 29)
!1502 = distinct !DILexicalBlock(scope: !1491, file: !2, line: 765, column: 43)
!1503 = !DILocation(line: 766, column: 41, scope: !1501, atomGroup: 79, atomRank: 2)
!1504 = !DILocation(line: 766, column: 41, scope: !1501, atomGroup: 79, atomRank: 1)
!1505 = !DILocation(line: 767, column: 29, scope: !1506)
!1506 = distinct !DILexicalBlock(scope: !1501, file: !2, line: 766, column: 47)
!1507 = !DILocation(line: 768, column: 25, scope: !1506)
!1508 = !DILocation(line: 768, column: 48, scope: !1509, atomGroup: 80, atomRank: 2)
!1509 = distinct !DILexicalBlock(scope: !1501, file: !2, line: 768, column: 36)
!1510 = !DILocation(line: 768, column: 52, scope: !1509, atomGroup: 80, atomRank: 1)
!1511 = !DILocation(line: 768, column: 55, scope: !1509)
!1512 = !DILocation(line: 768, column: 55, scope: !1509, atomGroup: 81, atomRank: 2)
!1513 = !DILocation(line: 768, column: 91, scope: !1509, atomGroup: 81, atomRank: 1)
!1514 = !DILocation(line: 768, column: 94, scope: !1509)
!1515 = !DILocation(line: 768, column: 94, scope: !1509, atomGroup: 82, atomRank: 2)
!1516 = !DILocation(line: 768, column: 91, scope: !1509, atomGroup: 82, atomRank: 1)
!1517 = !DILocation(line: 770, column: 37, scope: !1518, atomGroup: 84, atomRank: 2)
!1518 = distinct !DILexicalBlock(scope: !1509, file: !2, line: 768, column: 123)
!1519 = !DILocation(line: 770, column: 29, scope: !1518, atomGroup: 84, atomRank: 1)
!1520 = !DILocation(line: 790, column: 29, scope: !1518)
!1521 = !DILocation(line: 791, column: 25, scope: !1518)
!1522 = !DILocation(line: 792, column: 42, scope: !1523)
!1523 = distinct !DILexicalBlock(scope: !1509, file: !2, line: 791, column: 32)
!1524 = !DILocation(line: 792, column: 42, scope: !1523, atomGroup: 97, atomRank: 2)
!1525 = !DILocation(line: 792, column: 42, scope: !1523, atomGroup: 97, atomRank: 1)
!1526 = !DILocation(line: 795, column: 25, scope: !1290)
!1527 = !DILocation(line: 795, column: 38, scope: !1290)
!1528 = !DILocation(line: 795, column: 38, scope: !1290, atomGroup: 98, atomRank: 2)
!1529 = !DILocation(line: 795, column: 38, scope: !1290, atomGroup: 98, atomRank: 1)
!1530 = !DILocation(line: 0, scope: !1288)
!1531 = !DILocation(line: 796, column: 83, scope: !1288)
!1532 = !DILocation(line: 796, column: 102, scope: !1288, atomGroup: 100, atomRank: 2)
!1533 = !DILocation(line: 796, column: 137, scope: !1288)
!1534 = !DILocation(line: 797, column: 21, scope: !1289)
!1535 = !DILocation(line: 806, column: 21, scope: !1305)
!1536 = !DILocation(line: 806, column: 21, scope: !1305, atomGroup: 103, atomRank: 2)
!1537 = !DILocation(line: 806, column: 21, scope: !1305, atomGroup: 103, atomRank: 1)
!1538 = !DILocation(line: 807, column: 21, scope: !1304)
!1539 = !DILocation(line: 808, column: 29, scope: !1304, atomGroup: 104, atomRank: 2)
!1540 = !DILocation(line: 0, scope: !1541)
!1541 = distinct !DILexicalBlock(scope: !1304, file: !2, line: 808, column: 56)
!1542 = !DILocation(line: 808, column: 21, scope: !1304, atomGroup: 104, atomRank: 1)
!1543 = !DILocation(line: 810, column: 33, scope: !1544, atomGroup: 105, atomRank: 1)
!1544 = distinct !DILexicalBlock(scope: !1541, file: !2, line: 810, column: 33)
!1545 = !DILocation(line: 811, column: 37, scope: !1546)
!1546 = distinct !DILexicalBlock(scope: !1547, file: !2, line: 811, column: 37)
!1547 = distinct !DILexicalBlock(scope: !1544, file: !2, line: 810, column: 57)
!1548 = !DILocation(line: 811, column: 37, scope: !1546, atomGroup: 106, atomRank: 2)
!1549 = !DILocation(line: 811, column: 37, scope: !1546, atomGroup: 106, atomRank: 1)
!1550 = !DILocation(line: 817, column: 33, scope: !1551, atomGroup: 109, atomRank: 1)
!1551 = distinct !DILexicalBlock(scope: !1541, file: !2, line: 817, column: 33)
!1552 = !DILocation(line: 818, column: 37, scope: !1553)
!1553 = distinct !DILexicalBlock(scope: !1554, file: !2, line: 818, column: 37)
!1554 = distinct !DILexicalBlock(scope: !1551, file: !2, line: 817, column: 57)
!1555 = !DILocation(line: 818, column: 37, scope: !1553, atomGroup: 110, atomRank: 2)
!1556 = !DILocation(line: 818, column: 37, scope: !1553, atomGroup: 110, atomRank: 1)
!1557 = !DILocation(line: 824, column: 33, scope: !1558, atomGroup: 113, atomRank: 1)
!1558 = distinct !DILexicalBlock(scope: !1541, file: !2, line: 824, column: 33)
!1559 = !DILocation(line: 825, column: 37, scope: !1560)
!1560 = distinct !DILexicalBlock(scope: !1561, file: !2, line: 825, column: 37)
!1561 = distinct !DILexicalBlock(scope: !1558, file: !2, line: 824, column: 57)
!1562 = !DILocation(line: 825, column: 37, scope: !1560, atomGroup: 114, atomRank: 2)
!1563 = !DILocation(line: 825, column: 37, scope: !1560, atomGroup: 114, atomRank: 1)
!1564 = !DILocation(line: 831, column: 25, scope: !1303)
!1565 = !DILocation(line: 831, column: 25, scope: !1303, atomGroup: 117, atomRank: 2)
!1566 = !DILocation(line: 831, column: 25, scope: !1303, atomGroup: 117, atomRank: 1)
!1567 = !DILocation(line: 832, column: 29, scope: !1301)
!1568 = !DILocation(line: 832, column: 41, scope: !1301)
!1569 = !DILocation(line: 832, column: 39, scope: !1301, atomGroup: 118, atomRank: 2)
!1570 = !DILocation(line: 832, column: 39, scope: !1301, atomGroup: 118, atomRank: 1)
!1571 = !DILocation(line: 833, column: 55, scope: !1299, atomGroup: 119, atomRank: 2)
!1572 = !DILocation(line: 0, scope: !1299)
!1573 = !DILocation(line: 833, column: 108, scope: !1299)
!1574 = !DILocation(line: 834, column: 25, scope: !1300)
!1575 = !DILocation(line: 837, column: 17, scope: !1293)
!1576 = !DILocation(line: 838, column: 17, scope: !1293, atomGroup: 121, atomRank: 1)
!1577 = !DILocation(line: 841, column: 1, scope: !1252, atomGroup: 122, atomRank: 1)
!1578 = !DISubprogram(name: "BtlChar_SetVibration", scope: !2, file: !2, line: 59, type: !393, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1579 = !DISubprogram(name: "BtlMove_IsBlockedByOpponent", scope: !2, file: !2, line: 72, type: !363, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1580 = !DISubprogram(name: "BtlAnim_Request", scope: !2, file: !2, line: 46, type: !366, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1581 = !DISubprogram(name: "BtlMove_SetDirection", scope: !2, file: !2, line: 73, type: !396, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1582 = !DISubprogram(name: "BtlMove_Advance", scope: !2, file: !2, line: 67, type: !393, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1583 = distinct !DISubprogram(name: "BtlAct_SmashFullHandler", scope: !2, file: !2, line: 844, type: !218, scopeLine: 844, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !1584, keyInstructions: true)
!1584 = !{!1585, !1586, !1587, !1588, !1589, !1590, !1591, !1592, !1597, !1598, !1599, !1601, !1602, !1603, !1614}
!1585 = !DILocalVariable(name: "chr", arg: 1, scope: !1583, file: !2, line: 844, type: !220)
!1586 = !DILocalVariable(name: "phase", arg: 2, scope: !1583, file: !2, line: 844, type: !27)
!1587 = !DILocalVariable(name: "cancelAt", scope: !1583, file: !2, line: 845, type: !185)
!1588 = !DILocalVariable(name: "pose", scope: !1583, file: !2, line: 846, type: !813)
!1589 = !DILocalVariable(name: "cut", scope: !1583, file: !2, line: 847, type: !27)
!1590 = !DILocalVariable(name: "anim", scope: !1583, file: !2, line: 848, type: !27)
!1591 = !DILocalVariable(name: "mode", scope: !1583, file: !2, line: 849, type: !27)
!1592 = !DILocalVariable(name: "__r2l35", scope: !1593, file: !2, line: 896, type: !17)
!1593 = distinct !DILexicalBlock(scope: !1594, file: !2, line: 896, column: 18)
!1594 = distinct !DILexicalBlock(scope: !1595, file: !2, line: 887, column: 37)
!1595 = distinct !DILexicalBlock(scope: !1596, file: !2, line: 885, column: 21)
!1596 = distinct !DILexicalBlock(scope: !1583, file: !2, line: 885, column: 9)
!1597 = !DILocalVariable(name: "__r2l36", scope: !1593, file: !2, line: 896, type: !28)
!1598 = !DILocalVariable(name: "__r2l37", scope: !1593, file: !2, line: 896, type: !220)
!1599 = !DILocalVariable(name: "__r2l38", scope: !1600, file: !2, line: 907, type: !17)
!1600 = distinct !DILexicalBlock(scope: !1594, file: !2, line: 907, column: 18)
!1601 = !DILocalVariable(name: "__r2l39", scope: !1600, file: !2, line: 907, type: !28)
!1602 = !DILocalVariable(name: "__r2l40", scope: !1600, file: !2, line: 907, type: !220)
!1603 = !DILocalVariable(name: "__r2l41", scope: !1604, file: !2, line: 972, type: !27)
!1604 = distinct !DILexicalBlock(scope: !1605, file: !2, line: 972, column: 30)
!1605 = distinct !DILexicalBlock(scope: !1606, file: !2, line: 971, column: 67)
!1606 = distinct !DILexicalBlock(scope: !1607, file: !2, line: 971, column: 29)
!1607 = distinct !DILexicalBlock(scope: !1608, file: !2, line: 970, column: 48)
!1608 = distinct !DILexicalBlock(scope: !1609, file: !2, line: 970, column: 25)
!1609 = distinct !DILexicalBlock(scope: !1610, file: !2, line: 961, column: 50)
!1610 = distinct !DILexicalBlock(scope: !1611, file: !2, line: 961, column: 21)
!1611 = distinct !DILexicalBlock(scope: !1612, file: !2, line: 941, column: 37)
!1612 = distinct !DILexicalBlock(scope: !1613, file: !2, line: 940, column: 21)
!1613 = distinct !DILexicalBlock(scope: !1583, file: !2, line: 940, column: 9)
!1614 = !DILocalVariable(name: "__r2l42", scope: !1604, file: !2, line: 972, type: !220)
!1615 = !DILocation(line: 0, scope: !1583)
!1616 = !DILocation(line: 845, column: 43, scope: !1583)
!1617 = !DILocation(line: 845, column: 37, scope: !1583, atomGroup: 1, atomRank: 2)
!1618 = !DILocation(line: 851, column: 15, scope: !1619, atomGroup: 2, atomRank: 1)
!1619 = distinct !DILexicalBlock(scope: !1583, file: !2, line: 851, column: 9)
!1620 = !DILocation(line: 854, column: 17, scope: !1621, atomGroup: 5, atomRank: 2)
!1621 = distinct !DILexicalBlock(scope: !1619, file: !2, line: 851, column: 21)
!1622 = !DILocation(line: 854, column: 9, scope: !1621, atomGroup: 5, atomRank: 1)
!1623 = !DILocation(line: 0, scope: !1621)
!1624 = !DILocation(line: 880, column: 9, scope: !1621)
!1625 = !DILocation(line: 881, column: 9, scope: !1621)
!1626 = !DILocation(line: 882, column: 9, scope: !1621)
!1627 = !DILocation(line: 883, column: 9, scope: !1621)
!1628 = !DILocation(line: 885, column: 15, scope: !1596, atomGroup: 24, atomRank: 1)
!1629 = !DILocation(line: 887, column: 17, scope: !1595, atomGroup: 26, atomRank: 2)
!1630 = !DILocation(line: 887, column: 9, scope: !1595, atomGroup: 26, atomRank: 1)
!1631 = !DILocation(line: 895, column: 17, scope: !1594)
!1632 = !DILocation(line: 0, scope: !1593)
!1633 = !DILocation(line: 896, column: 75, scope: !1593)
!1634 = !DILocation(line: 896, column: 94, scope: !1593, atomGroup: 28, atomRank: 2)
!1635 = !DILocation(line: 896, column: 129, scope: !1593)
!1636 = !DILocation(line: 897, column: 17, scope: !1594)
!1637 = !DILocation(line: 898, column: 17, scope: !1594)
!1638 = !DILocation(line: 899, column: 22, scope: !1594)
!1639 = !DILocation(line: 899, column: 29, scope: !1594, atomGroup: 30, atomRank: 1)
!1640 = !DILocation(line: 900, column: 17, scope: !1594, atomGroup: 31, atomRank: 1)
!1641 = !DILocation(line: 0, scope: !1600)
!1642 = !DILocation(line: 907, column: 75, scope: !1600)
!1643 = !DILocation(line: 907, column: 94, scope: !1600, atomGroup: 33, atomRank: 2)
!1644 = !DILocation(line: 907, column: 129, scope: !1600)
!1645 = !DILocation(line: 908, column: 17, scope: !1594)
!1646 = !DILocation(line: 909, column: 17, scope: !1594)
!1647 = !DILocation(line: 910, column: 22, scope: !1594)
!1648 = !DILocation(line: 910, column: 29, scope: !1594, atomGroup: 35, atomRank: 1)
!1649 = !DILocation(line: 911, column: 17, scope: !1594, atomGroup: 36, atomRank: 1)
!1650 = !DILocation(line: 918, column: 21, scope: !1651)
!1651 = distinct !DILexicalBlock(scope: !1594, file: !2, line: 918, column: 21)
!1652 = !DILocation(line: 918, column: 21, scope: !1651, atomGroup: 37, atomRank: 2)
!1653 = !DILocation(line: 918, column: 21, scope: !1651, atomGroup: 37, atomRank: 1)
!1654 = !DILocation(line: 919, column: 21, scope: !1655)
!1655 = distinct !DILexicalBlock(scope: !1651, file: !2, line: 918, column: 46)
!1656 = !DILocation(line: 920, column: 17, scope: !1655)
!1657 = !DILocation(line: 921, column: 21, scope: !1658)
!1658 = distinct !DILexicalBlock(scope: !1594, file: !2, line: 921, column: 21)
!1659 = !DILocation(line: 921, column: 21, scope: !1658, atomGroup: 38, atomRank: 2)
!1660 = !DILocation(line: 921, column: 21, scope: !1658, atomGroup: 38, atomRank: 1)
!1661 = !DILocation(line: 922, column: 21, scope: !1662)
!1662 = distinct !DILexicalBlock(scope: !1658, file: !2, line: 921, column: 41)
!1663 = !DILocation(line: 923, column: 21, scope: !1662)
!1664 = !DILocation(line: 924, column: 28, scope: !1662, atomGroup: 39, atomRank: 3)
!1665 = !DILocation(line: 924, column: 28, scope: !1662, atomGroup: 39, atomRank: 2)
!1666 = !DILocation(line: 925, column: 35, scope: !1662, atomGroup: 40, atomRank: 2)
!1667 = !DILocation(line: 925, column: 27, scope: !1662)
!1668 = !DILocation(line: 925, column: 33, scope: !1662, atomGroup: 40, atomRank: 1)
!1669 = !DILocation(line: 926, column: 21, scope: !1662)
!1670 = !DILocation(line: 927, column: 17, scope: !1662)
!1671 = !DILocation(line: 928, column: 21, scope: !1672)
!1672 = distinct !DILexicalBlock(scope: !1594, file: !2, line: 928, column: 21)
!1673 = !DILocation(line: 928, column: 21, scope: !1672, atomGroup: 41, atomRank: 2)
!1674 = !DILocation(line: 928, column: 21, scope: !1672, atomGroup: 41, atomRank: 1)
!1675 = !DILocation(line: 0, scope: !1595)
!1676 = !DILocation(line: 933, column: 9, scope: !1595)
!1677 = !DILocation(line: 934, column: 9, scope: !1595)
!1678 = !DILocation(line: 935, column: 9, scope: !1595)
!1679 = !DILocation(line: 936, column: 13, scope: !1680)
!1680 = distinct !DILexicalBlock(scope: !1595, file: !2, line: 936, column: 13)
!1681 = !DILocation(line: 936, column: 13, scope: !1680, atomGroup: 44, atomRank: 2)
!1682 = !DILocation(line: 936, column: 13, scope: !1680, atomGroup: 44, atomRank: 1)
!1683 = !DILocation(line: 937, column: 13, scope: !1684)
!1684 = distinct !DILexicalBlock(scope: !1680, file: !2, line: 936, column: 42)
!1685 = !DILocation(line: 938, column: 9, scope: !1684)
!1686 = !DILocation(line: 941, column: 17, scope: !1612, atomGroup: 46, atomRank: 2)
!1687 = !DILocation(line: 941, column: 9, scope: !1612, atomGroup: 46, atomRank: 1)
!1688 = !DILocation(line: 961, column: 21, scope: !1610)
!1689 = !DILocation(line: 961, column: 21, scope: !1610, atomGroup: 48, atomRank: 2)
!1690 = !DILocation(line: 961, column: 21, scope: !1610, atomGroup: 48, atomRank: 1)
!1691 = !DILocation(line: 962, column: 21, scope: !1609)
!1692 = !DILocation(line: 963, column: 25, scope: !1693)
!1693 = distinct !DILexicalBlock(scope: !1609, file: !2, line: 963, column: 25)
!1694 = !DILocation(line: 963, column: 51, scope: !1693, atomGroup: 49, atomRank: 2)
!1695 = !DILocation(line: 963, column: 51, scope: !1693, atomGroup: 49, atomRank: 1)
!1696 = !DILocation(line: 964, column: 30, scope: !1697)
!1697 = distinct !DILexicalBlock(scope: !1698, file: !2, line: 964, column: 29)
!1698 = distinct !DILexicalBlock(scope: !1693, file: !2, line: 963, column: 60)
!1699 = !DILocation(line: 964, column: 30, scope: !1697, atomGroup: 50, atomRank: 2)
!1700 = !DILocation(line: 964, column: 29, scope: !1697, atomGroup: 50, atomRank: 1)
!1701 = !DILocation(line: 965, column: 33, scope: !1702)
!1702 = distinct !DILexicalBlock(scope: !1703, file: !2, line: 965, column: 33)
!1703 = distinct !DILexicalBlock(scope: !1697, file: !2, line: 964, column: 53)
!1704 = !DILocation(line: 965, column: 33, scope: !1702, atomGroup: 51, atomRank: 2)
!1705 = !DILocation(line: 965, column: 33, scope: !1702, atomGroup: 51, atomRank: 1)
!1706 = !DILocation(line: 966, column: 43, scope: !1707, atomGroup: 52, atomRank: 1)
!1707 = distinct !DILexicalBlock(scope: !1702, file: !2, line: 965, column: 66)
!1708 = !DILocation(line: 967, column: 29, scope: !1707)
!1709 = !DILocation(line: 970, column: 25, scope: !1608)
!1710 = !DILocation(line: 970, column: 25, scope: !1608, atomGroup: 53, atomRank: 2)
!1711 = !DILocation(line: 970, column: 25, scope: !1608, atomGroup: 53, atomRank: 1)
!1712 = !DILocation(line: 971, column: 29, scope: !1606)
!1713 = !DILocation(line: 971, column: 41, scope: !1606)
!1714 = !DILocation(line: 971, column: 39, scope: !1606, atomGroup: 54, atomRank: 2)
!1715 = !DILocation(line: 971, column: 39, scope: !1606, atomGroup: 54, atomRank: 1)
!1716 = !DILocation(line: 972, column: 55, scope: !1604, atomGroup: 55, atomRank: 2)
!1717 = !DILocation(line: 0, scope: !1604)
!1718 = !DILocation(line: 972, column: 108, scope: !1604)
!1719 = !DILocation(line: 973, column: 25, scope: !1605)
!1720 = !DILocation(line: 979, column: 1, scope: !1583, atomGroup: 58, atomRank: 1)
!1721 = distinct !DISubprogram(name: "BtlAct_DashSmashHandler", scope: !2, file: !2, line: 982, type: !218, scopeLine: 982, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !1722, keyInstructions: true)
!1722 = !{!1723, !1724, !1725, !1726, !1727, !1728, !1729, !1730, !1731, !1732, !1733, !1734, !1735, !1736, !1741, !1742, !1743, !1745, !1746, !1747, !1751, !1752, !1759, !1760, !1761, !1768, !1769, !1773}
!1723 = !DILocalVariable(name: "chr", arg: 1, scope: !1721, file: !2, line: 982, type: !220)
!1724 = !DILocalVariable(name: "phase", arg: 2, scope: !1721, file: !2, line: 982, type: !27)
!1725 = !DILocalVariable(name: "anim", scope: !1721, file: !2, line: 983, type: !27)
!1726 = !DILocalVariable(name: "cost", scope: !1721, file: !2, line: 984, type: !27)
!1727 = !DILocalVariable(name: "steer", scope: !1721, file: !2, line: 985, type: !27)
!1728 = !DILocalVariable(name: "speed", scope: !1721, file: !2, line: 986, type: !15)
!1729 = !DILocalVariable(name: "accel", scope: !1721, file: !2, line: 987, type: !15)
!1730 = !DILocalVariable(name: "closeSpeed", scope: !1721, file: !2, line: 988, type: !15)
!1731 = !DILocalVariable(name: "yawAccel", scope: !1721, file: !2, line: 989, type: !15)
!1732 = !DILocalVariable(name: "pitchAccel", scope: !1721, file: !2, line: 990, type: !15)
!1733 = !DILocalVariable(name: "yawMax", scope: !1721, file: !2, line: 991, type: !15)
!1734 = !DILocalVariable(name: "pitchMax", scope: !1721, file: !2, line: 992, type: !15)
!1735 = !DILocalVariable(name: "scale", scope: !1721, file: !2, line: 993, type: !15)
!1736 = !DILocalVariable(name: "__r2l43", scope: !1737, file: !2, line: 1030, type: !17)
!1737 = distinct !DILexicalBlock(scope: !1738, file: !2, line: 1030, column: 18)
!1738 = distinct !DILexicalBlock(scope: !1739, file: !2, line: 1024, column: 37)
!1739 = distinct !DILexicalBlock(scope: !1740, file: !2, line: 1018, column: 21)
!1740 = distinct !DILexicalBlock(scope: !1721, file: !2, line: 1018, column: 9)
!1741 = !DILocalVariable(name: "__r2l44", scope: !1737, file: !2, line: 1030, type: !28)
!1742 = !DILocalVariable(name: "__r2l45", scope: !1737, file: !2, line: 1030, type: !220)
!1743 = !DILocalVariable(name: "__r2l46", scope: !1744, file: !2, line: 1043, type: !17)
!1744 = distinct !DILexicalBlock(scope: !1738, file: !2, line: 1043, column: 18)
!1745 = !DILocalVariable(name: "__r2l47", scope: !1744, file: !2, line: 1043, type: !28)
!1746 = !DILocalVariable(name: "__r2l48", scope: !1744, file: !2, line: 1043, type: !220)
!1747 = !DILocalVariable(name: "__r2l49", scope: !1748, file: !2, line: 1099, type: !17)
!1748 = distinct !DILexicalBlock(scope: !1749, file: !2, line: 1099, column: 22)
!1749 = distinct !DILexicalBlock(scope: !1750, file: !2, line: 1094, column: 48)
!1750 = distinct !DILexicalBlock(scope: !1739, file: !2, line: 1094, column: 13)
!1751 = !DILocalVariable(name: "__r2l50", scope: !1748, file: !2, line: 1099, type: !17)
!1752 = !DILocalVariable(name: "__r2l51", scope: !1753, file: !2, line: 1137, type: !17)
!1753 = distinct !DILexicalBlock(scope: !1754, file: !2, line: 1137, column: 22)
!1754 = distinct !DILexicalBlock(scope: !1755, file: !2, line: 1136, column: 39)
!1755 = distinct !DILexicalBlock(scope: !1756, file: !2, line: 1136, column: 21)
!1756 = distinct !DILexicalBlock(scope: !1757, file: !2, line: 1115, column: 37)
!1757 = distinct !DILexicalBlock(scope: !1758, file: !2, line: 1114, column: 21)
!1758 = distinct !DILexicalBlock(scope: !1721, file: !2, line: 1114, column: 9)
!1759 = !DILocalVariable(name: "__r2l52", scope: !1753, file: !2, line: 1137, type: !28)
!1760 = !DILocalVariable(name: "__r2l53", scope: !1753, file: !2, line: 1137, type: !220)
!1761 = !DILocalVariable(name: "__r2l54", scope: !1762, file: !2, line: 1153, type: !27)
!1762 = distinct !DILexicalBlock(scope: !1763, file: !2, line: 1153, column: 34)
!1763 = distinct !DILexicalBlock(scope: !1764, file: !2, line: 1152, column: 75)
!1764 = distinct !DILexicalBlock(scope: !1765, file: !2, line: 1152, column: 33)
!1765 = distinct !DILexicalBlock(scope: !1766, file: !2, line: 1147, column: 56)
!1766 = distinct !DILexicalBlock(scope: !1767, file: !2, line: 1145, column: 50)
!1767 = distinct !DILexicalBlock(scope: !1756, file: !2, line: 1145, column: 21)
!1768 = !DILocalVariable(name: "__r2l55", scope: !1762, file: !2, line: 1153, type: !220)
!1769 = !DILocalVariable(name: "__r2l56", scope: !1770, file: !2, line: 1162, type: !27)
!1770 = distinct !DILexicalBlock(scope: !1771, file: !2, line: 1162, column: 34)
!1771 = distinct !DILexicalBlock(scope: !1772, file: !2, line: 1161, column: 75)
!1772 = distinct !DILexicalBlock(scope: !1765, file: !2, line: 1161, column: 33)
!1773 = !DILocalVariable(name: "__r2l57", scope: !1770, file: !2, line: 1162, type: !220)
!1774 = !DILocation(line: 0, scope: !1721)
!1775 = !DILocation(line: 995, column: 15, scope: !1776, atomGroup: 1, atomRank: 1)
!1776 = distinct !DILexicalBlock(scope: !1721, file: !2, line: 995, column: 9)
!1777 = !DILocation(line: 997, column: 17, scope: !1778, atomGroup: 3, atomRank: 2)
!1778 = distinct !DILexicalBlock(scope: !1776, file: !2, line: 995, column: 21)
!1779 = !DILocation(line: 997, column: 9, scope: !1778, atomGroup: 3, atomRank: 1)
!1780 = !DILocation(line: 0, scope: !1778)
!1781 = !DILocation(line: 1014, column: 9, scope: !1778)
!1782 = !DILocation(line: 1015, column: 9, scope: !1778)
!1783 = !DILocation(line: 1016, column: 9, scope: !1778)
!1784 = !DILocation(line: 1018, column: 15, scope: !1740, atomGroup: 14, atomRank: 1)
!1785 = !DILocation(line: 1019, column: 17, scope: !1739, atomGroup: 15, atomRank: 2)
!1786 = !DILocation(line: 1021, column: 16, scope: !1739, atomGroup: 17, atomRank: 2)
!1787 = !DILocation(line: 1024, column: 17, scope: !1739, atomGroup: 20, atomRank: 2)
!1788 = !DILocation(line: 1024, column: 9, scope: !1739, atomGroup: 20, atomRank: 1)
!1789 = !DILocation(line: 0, scope: !1737)
!1790 = !DILocation(line: 1030, column: 75, scope: !1737)
!1791 = !DILocation(line: 1030, column: 94, scope: !1737, atomGroup: 22, atomRank: 2)
!1792 = !DILocation(line: 1030, column: 129, scope: !1737)
!1793 = !DILocation(line: 1036, column: 17, scope: !1738, atomGroup: 24, atomRank: 1)
!1794 = !DILocation(line: 1042, column: 17, scope: !1738)
!1795 = !DILocation(line: 0, scope: !1744)
!1796 = !DILocation(line: 1043, column: 75, scope: !1744)
!1797 = !DILocation(line: 1043, column: 94, scope: !1744, atomGroup: 26, atomRank: 2)
!1798 = !DILocation(line: 1043, column: 129, scope: !1744)
!1799 = !DILocation(line: 1044, column: 26, scope: !1800)
!1800 = distinct !DILexicalBlock(scope: !1738, file: !2, line: 1044, column: 21)
!1801 = !DILocation(line: 1044, column: 33, scope: !1800, atomGroup: 28, atomRank: 2)
!1802 = !DILocation(line: 0, scope: !1800)
!1803 = !DILocation(line: 1044, column: 33, scope: !1800, atomGroup: 28, atomRank: 1)
!1804 = !DILocation(line: 1046, column: 21, scope: !1805)
!1805 = distinct !DILexicalBlock(scope: !1800, file: !2, line: 1044, column: 38)
!1806 = !DILocation(line: 1047, column: 17, scope: !1805)
!1807 = !DILocation(line: 1047, column: 28, scope: !1808, atomGroup: 29, atomRank: 2)
!1808 = distinct !DILexicalBlock(scope: !1800, file: !2, line: 1047, column: 28)
!1809 = !DILocation(line: 1047, column: 28, scope: !1808, atomGroup: 29, atomRank: 1)
!1810 = !DILocation(line: 1048, column: 30, scope: !1811)
!1811 = distinct !DILexicalBlock(scope: !1812, file: !2, line: 1048, column: 25)
!1812 = distinct !DILexicalBlock(scope: !1808, file: !2, line: 1047, column: 52)
!1813 = !DILocation(line: 1048, column: 37, scope: !1811, atomGroup: 30, atomRank: 2)
!1814 = !DILocation(line: 1048, column: 37, scope: !1811, atomGroup: 30, atomRank: 1)
!1815 = !DILocation(line: 1049, column: 25, scope: !1816)
!1816 = distinct !DILexicalBlock(scope: !1811, file: !2, line: 1048, column: 43)
!1817 = !DILocation(line: 1050, column: 25, scope: !1816)
!1818 = !DILocation(line: 1052, column: 32, scope: !1812)
!1819 = !DILocation(line: 1051, column: 21, scope: !1816)
!1820 = !DILocation(line: 1052, column: 32, scope: !1812, atomGroup: 31, atomRank: 2)
!1821 = !DILocation(line: 1052, column: 32, scope: !1812, atomGroup: 31, atomRank: 1)
!1822 = !DILocation(line: 1053, column: 17, scope: !1812)
!1823 = !DILocation(line: 1065, column: 21, scope: !1824)
!1824 = distinct !DILexicalBlock(scope: !1738, file: !2, line: 1065, column: 21)
!1825 = !DILocation(line: 1065, column: 21, scope: !1824, atomGroup: 33, atomRank: 2)
!1826 = !DILocation(line: 1065, column: 21, scope: !1824, atomGroup: 33, atomRank: 1)
!1827 = !DILocation(line: 0, scope: !560, inlinedAt: !1828)
!1828 = distinct !DILocation(line: 1066, column: 21, scope: !1829)
!1829 = distinct !DILexicalBlock(scope: !1824, file: !2, line: 1065, column: 41)
!1830 = !DILocation(line: 222, column: 16, scope: !560, inlinedAt: !1828, atomGroup: 1, atomRank: 2)
!1831 = !DILocation(line: 224, column: 14, scope: !567, inlinedAt: !1828, atomGroup: 2, atomRank: 2)
!1832 = !DILocation(line: 224, column: 14, scope: !567, inlinedAt: !1828, atomGroup: 2, atomRank: 1)
!1833 = !DILocation(line: 225, column: 9, scope: !570, inlinedAt: !1828)
!1834 = !DILocation(line: 226, column: 5, scope: !570, inlinedAt: !1828)
!1835 = !DILocation(line: 1067, column: 21, scope: !1829)
!1836 = !DILocation(line: 1068, column: 17, scope: !1829)
!1837 = !DILocation(line: 1069, column: 21, scope: !1838)
!1838 = distinct !DILexicalBlock(scope: !1738, file: !2, line: 1069, column: 21)
!1839 = !DILocation(line: 1069, column: 21, scope: !1838, atomGroup: 34, atomRank: 2)
!1840 = !DILocation(line: 1069, column: 21, scope: !1838, atomGroup: 34, atomRank: 1)
!1841 = !DILocation(line: 1070, column: 21, scope: !1842)
!1842 = distinct !DILexicalBlock(scope: !1838, file: !2, line: 1069, column: 46)
!1843 = !DILocation(line: 1071, column: 17, scope: !1842)
!1844 = !DILocation(line: 1072, column: 17, scope: !1738)
!1845 = !DILocation(line: 1073, column: 21, scope: !1846)
!1846 = distinct !DILexicalBlock(scope: !1738, file: !2, line: 1073, column: 21)
!1847 = !DILocation(line: 1073, column: 21, scope: !1846, atomGroup: 35, atomRank: 2)
!1848 = !DILocation(line: 1073, column: 21, scope: !1846, atomGroup: 35, atomRank: 1)
!1849 = !DILocation(line: 1075, column: 21, scope: !1850)
!1850 = distinct !DILexicalBlock(scope: !1846, file: !2, line: 1073, column: 50)
!1851 = !DILocation(line: 1075, column: 42, scope: !1850)
!1852 = !DILocation(line: 1075, column: 48, scope: !1850, atomGroup: 37, atomRank: 1)
!1853 = !DILocation(line: 1076, column: 17, scope: !1850)
!1854 = !DILocation(line: 0, scope: !1739)
!1855 = !DILocation(line: 1077, column: 21, scope: !1856)
!1856 = distinct !DILexicalBlock(scope: !1738, file: !2, line: 1077, column: 21)
!1857 = !DILocation(line: 1077, column: 21, scope: !1856, atomGroup: 38, atomRank: 2)
!1858 = !DILocation(line: 0, scope: !1738)
!1859 = !DILocation(line: 1077, column: 21, scope: !1856, atomGroup: 38, atomRank: 1)
!1860 = !DILocation(line: 1078, column: 34, scope: !1861, atomGroup: 39, atomRank: 2)
!1861 = distinct !DILexicalBlock(scope: !1856, file: !2, line: 1077, column: 50)
!1862 = !DILocation(line: 1078, column: 34, scope: !1861, atomGroup: 39, atomRank: 1)
!1863 = !DILocation(line: 1080, column: 34, scope: !1864, atomGroup: 40, atomRank: 1)
!1864 = distinct !DILexicalBlock(scope: !1738, file: !2, line: 1080, column: 21)
!1865 = !DILocation(line: 1080, column: 34, scope: !1864)
!1866 = !DILocation(line: 1080, column: 34, scope: !1864, atomGroup: 40, atomRank: 2)
!1867 = !DILocation(line: 1082, column: 21, scope: !1868)
!1868 = distinct !DILexicalBlock(scope: !1864, file: !2, line: 1080, column: 39)
!1869 = !DILocation(line: 1082, column: 42, scope: !1868)
!1870 = !DILocation(line: 1082, column: 48, scope: !1868, atomGroup: 42, atomRank: 1)
!1871 = !DILocation(line: 1083, column: 17, scope: !1868)
!1872 = !DILocation(line: 1084, column: 21, scope: !1873)
!1873 = distinct !DILexicalBlock(scope: !1738, file: !2, line: 1084, column: 21)
!1874 = !DILocation(line: 1084, column: 21, scope: !1873, atomGroup: 43, atomRank: 2)
!1875 = !DILocation(line: 1084, column: 49, scope: !1873, atomGroup: 43, atomRank: 1)
!1876 = !DILocation(line: 1084, column: 52, scope: !1873)
!1877 = !DILocation(line: 1084, column: 52, scope: !1873, atomGroup: 44, atomRank: 2)
!1878 = !DILocation(line: 1084, column: 49, scope: !1873, atomGroup: 44, atomRank: 1)
!1879 = !DILocation(line: 1088, column: 25, scope: !1880)
!1880 = distinct !DILexicalBlock(scope: !1881, file: !2, line: 1088, column: 25)
!1881 = distinct !DILexicalBlock(scope: !1873, file: !2, line: 1084, column: 81)
!1882 = !DILocation(line: 1088, column: 25, scope: !1880, atomGroup: 48, atomRank: 2)
!1883 = !DILocation(line: 1088, column: 25, scope: !1880, atomGroup: 48, atomRank: 1)
!1884 = !DILocation(line: 1089, column: 25, scope: !1885)
!1885 = distinct !DILexicalBlock(scope: !1880, file: !2, line: 1088, column: 59)
!1886 = !DILocation(line: 1089, column: 46, scope: !1885)
!1887 = !DILocation(line: 1089, column: 52, scope: !1885, atomGroup: 49, atomRank: 1)
!1888 = !DILocation(line: 1090, column: 21, scope: !1885)
!1889 = !DILocation(line: 1094, column: 13, scope: !1750)
!1890 = !DILocation(line: 1094, column: 38, scope: !1750, atomGroup: 163, atomRank: 1)
!1891 = !DILocation(line: 1094, column: 13, scope: !1750, atomGroup: 51, atomRank: 2)
!1892 = !DILocation(line: 1094, column: 38, scope: !1750, atomGroup: 51, atomRank: 1)
!1893 = !DILocation(line: 1095, column: 24, scope: !1749, atomGroup: 53, atomRank: 2)
!1894 = !DILocation(line: 1096, column: 26, scope: !1749, atomGroup: 54, atomRank: 2)
!1895 = !DILocation(line: 1097, column: 22, scope: !1749, atomGroup: 55, atomRank: 2)
!1896 = !DILocation(line: 1098, column: 24, scope: !1749, atomGroup: 56, atomRank: 2)
!1897 = !DILocation(line: 0, scope: !1748)
!1898 = !DILocation(line: 1099, column: 86, scope: !1748)
!1899 = !DILocation(line: 1099, column: 107, scope: !1748, atomGroup: 59, atomRank: 2)
!1900 = !DILocation(line: 1099, column: 125, scope: !1748, atomGroup: 57, atomRank: 2)
!1901 = !DILocation(line: 1100, column: 83, scope: !1749)
!1902 = !DILocation(line: 1100, column: 101, scope: !1749)
!1903 = !DILocation(line: 1100, column: 13, scope: !1749)
!1904 = !DILocation(line: 1101, column: 13, scope: !1749)
!1905 = !DILocation(line: 1102, column: 13, scope: !1749)
!1906 = !DILocation(line: 1103, column: 13, scope: !1749)
!1907 = !DILocation(line: 1105, column: 9, scope: !1749)
!1908 = !DILocation(line: 1106, column: 13, scope: !1909)
!1909 = distinct !DILexicalBlock(scope: !1750, file: !2, line: 1105, column: 16)
!1910 = !DILocation(line: 0, scope: !1750)
!1911 = !DILocation(line: 1109, column: 9, scope: !1739)
!1912 = !DILocation(line: 1110, column: 9, scope: !1739)
!1913 = !DILocation(line: 1111, column: 9, scope: !1739)
!1914 = !DILocation(line: 1112, column: 9, scope: !1739)
!1915 = !DILocation(line: 1114, column: 15, scope: !1758, atomGroup: 60, atomRank: 1)
!1916 = !DILocation(line: 1115, column: 17, scope: !1757, atomGroup: 61, atomRank: 2)
!1917 = !DILocation(line: 1115, column: 9, scope: !1757, atomGroup: 61, atomRank: 1)
!1918 = !DILocation(line: 1121, column: 21, scope: !1919)
!1919 = distinct !DILexicalBlock(scope: !1756, file: !2, line: 1121, column: 21)
!1920 = !DILocation(line: 1121, column: 21, scope: !1919, atomGroup: 62, atomRank: 2)
!1921 = !DILocation(line: 1121, column: 21, scope: !1919, atomGroup: 62, atomRank: 1)
!1922 = !DILocation(line: 1122, column: 26, scope: !1923)
!1923 = distinct !DILexicalBlock(scope: !1919, file: !2, line: 1121, column: 56)
!1924 = !DILocation(line: 1122, column: 34, scope: !1923)
!1925 = !DILocation(line: 1122, column: 34, scope: !1923, atomGroup: 63, atomRank: 2)
!1926 = !DILocation(line: 1122, column: 34, scope: !1923, atomGroup: 63, atomRank: 1)
!1927 = !DILocation(line: 1123, column: 17, scope: !1923)
!1928 = !DILocation(line: 1130, column: 21, scope: !1929)
!1929 = distinct !DILexicalBlock(scope: !1756, file: !2, line: 1130, column: 21)
!1930 = !DILocation(line: 1130, column: 21, scope: !1929, atomGroup: 65, atomRank: 2)
!1931 = !DILocation(line: 1130, column: 21, scope: !1929, atomGroup: 65, atomRank: 1)
!1932 = !DILocation(line: 1131, column: 26, scope: !1933)
!1933 = distinct !DILexicalBlock(scope: !1929, file: !2, line: 1130, column: 56)
!1934 = !DILocation(line: 1131, column: 34, scope: !1933)
!1935 = !DILocation(line: 1131, column: 34, scope: !1933, atomGroup: 66, atomRank: 2)
!1936 = !DILocation(line: 1131, column: 34, scope: !1933, atomGroup: 66, atomRank: 1)
!1937 = !DILocation(line: 1132, column: 17, scope: !1933)
!1938 = !DILocation(line: 1133, column: 22, scope: !1939)
!1939 = distinct !DILexicalBlock(scope: !1756, file: !2, line: 1133, column: 21)
!1940 = !DILocation(line: 1133, column: 22, scope: !1939, atomGroup: 67, atomRank: 2)
!1941 = !DILocation(line: 0, scope: !1756)
!1942 = !DILocation(line: 1133, column: 21, scope: !1939, atomGroup: 67, atomRank: 1)
!1943 = !DILocation(line: 1134, column: 34, scope: !1944, atomGroup: 68, atomRank: 2)
!1944 = distinct !DILexicalBlock(scope: !1939, file: !2, line: 1133, column: 48)
!1945 = !DILocation(line: 1134, column: 34, scope: !1944, atomGroup: 68, atomRank: 1)
!1946 = !DILocation(line: 1136, column: 34, scope: !1755, atomGroup: 69, atomRank: 1)
!1947 = !DILocation(line: 1136, column: 34, scope: !1755)
!1948 = !DILocation(line: 1136, column: 34, scope: !1755, atomGroup: 69, atomRank: 2)
!1949 = !DILocation(line: 0, scope: !1753)
!1950 = !DILocation(line: 1137, column: 79, scope: !1753)
!1951 = !DILocation(line: 1137, column: 98, scope: !1753, atomGroup: 71, atomRank: 2)
!1952 = !DILocation(line: 1137, column: 133, scope: !1753)
!1953 = !DILocation(line: 1138, column: 17, scope: !1754)
!1954 = !DILocation(line: 1145, column: 21, scope: !1767)
!1955 = !DILocation(line: 1145, column: 21, scope: !1767, atomGroup: 74, atomRank: 2)
!1956 = !DILocation(line: 1145, column: 21, scope: !1767, atomGroup: 74, atomRank: 1)
!1957 = !DILocation(line: 1146, column: 21, scope: !1766)
!1958 = !DILocation(line: 1147, column: 29, scope: !1766, atomGroup: 75, atomRank: 2)
!1959 = !DILocation(line: 1147, column: 21, scope: !1766, atomGroup: 75, atomRank: 1)
!1960 = !DILocation(line: 1149, column: 34, scope: !1961)
!1961 = distinct !DILexicalBlock(scope: !1765, file: !2, line: 1149, column: 33)
!1962 = !DILocation(line: 1149, column: 34, scope: !1961, atomGroup: 76, atomRank: 2)
!1963 = !DILocation(line: 1149, column: 33, scope: !1961, atomGroup: 76, atomRank: 1)
!1964 = !DILocation(line: 1150, column: 33, scope: !1965)
!1965 = distinct !DILexicalBlock(scope: !1961, file: !2, line: 1149, column: 57)
!1966 = !DILocation(line: 1151, column: 29, scope: !1965)
!1967 = !DILocation(line: 1152, column: 49, scope: !1764)
!1968 = !DILocation(line: 1152, column: 47, scope: !1764, atomGroup: 77, atomRank: 2)
!1969 = !DILocation(line: 1152, column: 47, scope: !1764, atomGroup: 77, atomRank: 1)
!1970 = !DILocation(line: 1153, column: 59, scope: !1762, atomGroup: 78, atomRank: 2)
!1971 = !DILocation(line: 0, scope: !1762)
!1972 = !DILocation(line: 1153, column: 112, scope: !1762)
!1973 = !DILocation(line: 1154, column: 29, scope: !1763)
!1974 = !DILocation(line: 1157, column: 34, scope: !1975)
!1975 = distinct !DILexicalBlock(scope: !1765, file: !2, line: 1157, column: 33)
!1976 = !DILocation(line: 1157, column: 34, scope: !1975, atomGroup: 81, atomRank: 2)
!1977 = !DILocation(line: 1157, column: 33, scope: !1975, atomGroup: 81, atomRank: 1)
!1978 = !DILocation(line: 1158, column: 33, scope: !1979)
!1979 = distinct !DILexicalBlock(scope: !1975, file: !2, line: 1157, column: 57)
!1980 = !DILocation(line: 1159, column: 33, scope: !1979)
!1981 = !DILocation(line: 1160, column: 29, scope: !1979)
!1982 = !DILocation(line: 1161, column: 49, scope: !1772)
!1983 = !DILocation(line: 1161, column: 47, scope: !1772, atomGroup: 82, atomRank: 2)
!1984 = !DILocation(line: 1161, column: 47, scope: !1772, atomGroup: 82, atomRank: 1)
!1985 = !DILocation(line: 1162, column: 59, scope: !1770, atomGroup: 83, atomRank: 2)
!1986 = !DILocation(line: 0, scope: !1770)
!1987 = !DILocation(line: 1162, column: 112, scope: !1770)
!1988 = !DILocation(line: 1163, column: 29, scope: !1771)
!1989 = !DILocation(line: 1170, column: 1, scope: !1721, atomGroup: 87, atomRank: 1)
!1990 = !DISubprogram(name: "BtlMoveParam_GetSpeed", scope: !2, file: !2, line: 106, type: !1991, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1991 = !DISubroutineType(types: !1992)
!1992 = !{!15, !220, !27}
!1993 = !DISubprogram(name: "BtlMoveParam_GetKiCost", scope: !2, file: !2, line: 108, type: !218, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1994 = !DISubprogram(name: "BtlMember_SpendKi", scope: !2, file: !2, line: 66, type: !783, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1995 = !DISubprogram(name: "BtlMoveParam_GetTurnAccel", scope: !2, file: !2, line: 109, type: !1991, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1996 = !DISubprogram(name: "BtlMoveParam_GetTurnMax", scope: !2, file: !2, line: 110, type: !1991, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1997 = !DISubprogram(name: "BtlOpp_GetGapXZ", scope: !2, file: !2, line: 83, type: !360, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1998 = !DISubprogram(name: "BtlMove_SteerAtOpponent", scope: !2, file: !2, line: 77, type: !1999, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1999 = !DISubroutineType(types: !2000)
!2000 = !{null, !220, !15, !15, !15, !15, !15, !15}
!2001 = distinct !DISubprogram(name: "BtlAct_FlyingKickHandler", scope: !2, file: !2, line: 1173, type: !218, scopeLine: 1173, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !2002, keyInstructions: true)
!2002 = !{!2003, !2004, !2005, !2006, !2007, !2008, !2009, !2010, !2011, !2012, !2013, !2017, !2018, !2022, !2023, !2025, !2026, !2033, !2039}
!2003 = !DILocalVariable(name: "chr", arg: 1, scope: !2001, file: !2, line: 1173, type: !220)
!2004 = !DILocalVariable(name: "phase", arg: 2, scope: !2001, file: !2, line: 1173, type: !27)
!2005 = !DILocalVariable(name: "cancelAt", scope: !2001, file: !2, line: 1174, type: !185)
!2006 = !DILocalVariable(name: "steer", scope: !2001, file: !2, line: 1175, type: !27)
!2007 = !DILocalVariable(name: "i", scope: !2001, file: !2, line: 1176, type: !27)
!2008 = !DILocalVariable(name: "lean", scope: !2001, file: !2, line: 1177, type: !15)
!2009 = !DILocalVariable(name: "speed", scope: !2001, file: !2, line: 1178, type: !15)
!2010 = !DILocalVariable(name: "closeSpeed", scope: !2001, file: !2, line: 1179, type: !15)
!2011 = !DILocalVariable(name: "yawAccel", scope: !2001, file: !2, line: 1180, type: !15)
!2012 = !DILocalVariable(name: "scale", scope: !2001, file: !2, line: 1181, type: !15)
!2013 = !DILocalVariable(name: "__r2l58", scope: !2014, file: !2, line: 1195, type: !28)
!2014 = distinct !DILexicalBlock(scope: !2015, file: !2, line: 1195, column: 18)
!2015 = distinct !DILexicalBlock(scope: !2016, file: !2, line: 1193, column: 21)
!2016 = distinct !DILexicalBlock(scope: !2001, file: !2, line: 1193, column: 9)
!2017 = !DILocalVariable(name: "__r2l59", scope: !2014, file: !2, line: 1195, type: !220)
!2018 = !DILocalVariable(name: "__r2l60", scope: !2019, file: !2, line: 1243, type: !17)
!2019 = distinct !DILexicalBlock(scope: !2020, file: !2, line: 1243, column: 22)
!2020 = distinct !DILexicalBlock(scope: !2021, file: !2, line: 1238, column: 48)
!2021 = distinct !DILexicalBlock(scope: !2015, file: !2, line: 1238, column: 13)
!2022 = !DILocalVariable(name: "__r2l61", scope: !2019, file: !2, line: 1243, type: !17)
!2023 = !DILocalVariable(name: "__r2l62", scope: !2024, file: !2, line: 1253, type: !15)
!2024 = distinct !DILexicalBlock(scope: !2015, file: !2, line: 1253, column: 10)
!2025 = !DILocalVariable(name: "__r2l63", scope: !2024, file: !2, line: 1253, type: !220)
!2026 = !DILocalVariable(name: "follow", scope: !2027, file: !2, line: 1267, type: !2032)
!2027 = distinct !DILexicalBlock(scope: !2028, file: !2, line: 1266, column: 50)
!2028 = distinct !DILexicalBlock(scope: !2029, file: !2, line: 1266, column: 21)
!2029 = distinct !DILexicalBlock(scope: !2030, file: !2, line: 1257, column: 37)
!2030 = distinct !DILexicalBlock(scope: !2031, file: !2, line: 1256, column: 21)
!2031 = distinct !DILexicalBlock(scope: !2001, file: !2, line: 1256, column: 9)
!2032 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 64, elements: !58)
!2033 = !DILocalVariable(name: "__r2l64", scope: !2034, file: !2, line: 1280, type: !27)
!2034 = distinct !DILexicalBlock(scope: !2035, file: !2, line: 1280, column: 30)
!2035 = distinct !DILexicalBlock(scope: !2036, file: !2, line: 1279, column: 67)
!2036 = distinct !DILexicalBlock(scope: !2037, file: !2, line: 1279, column: 29)
!2037 = distinct !DILexicalBlock(scope: !2038, file: !2, line: 1278, column: 48)
!2038 = distinct !DILexicalBlock(scope: !2027, file: !2, line: 1278, column: 25)
!2039 = !DILocalVariable(name: "__r2l65", scope: !2034, file: !2, line: 1280, type: !220)
!2040 = !DILocation(line: 0, scope: !2001)
!2041 = !DILocation(line: 1174, column: 43, scope: !2001)
!2042 = !DILocation(line: 1174, column: 37, scope: !2001, atomGroup: 1, atomRank: 2)
!2043 = !DILocation(line: 1183, column: 15, scope: !2044, atomGroup: 2, atomRank: 1)
!2044 = distinct !DILexicalBlock(scope: !2001, file: !2, line: 1183, column: 9)
!2045 = !DILocation(line: 1184, column: 9, scope: !2046)
!2046 = distinct !DILexicalBlock(scope: !2044, file: !2, line: 1183, column: 21)
!2047 = !DILocation(line: 1185, column: 9, scope: !2046)
!2048 = !DILocation(line: 1186, column: 9, scope: !2046)
!2049 = !DILocation(line: 1187, column: 13, scope: !2050)
!2050 = distinct !DILexicalBlock(scope: !2046, file: !2, line: 1187, column: 13)
!2051 = !DILocation(line: 1187, column: 13, scope: !2050, atomGroup: 3, atomRank: 2)
!2052 = !DILocation(line: 1187, column: 13, scope: !2050, atomGroup: 3, atomRank: 1)
!2053 = !DILocation(line: 1188, column: 33, scope: !2054)
!2054 = distinct !DILexicalBlock(scope: !2055, file: !2, line: 1188, column: 17)
!2055 = distinct !DILexicalBlock(scope: !2050, file: !2, line: 1187, column: 39)
!2056 = !DILocation(line: 1188, column: 17, scope: !2054)
!2057 = !DILocation(line: 1188, column: 65, scope: !2054)
!2058 = !DILocation(line: 1188, column: 63, scope: !2054, atomGroup: 4, atomRank: 2)
!2059 = !DILocation(line: 1188, column: 63, scope: !2054, atomGroup: 4, atomRank: 1)
!2060 = !DILocation(line: 1189, column: 22, scope: !2061)
!2061 = distinct !DILexicalBlock(scope: !2054, file: !2, line: 1188, column: 95)
!2062 = !DILocation(line: 1189, column: 30, scope: !2061)
!2063 = !DILocation(line: 1189, column: 30, scope: !2061, atomGroup: 5, atomRank: 2)
!2064 = !DILocation(line: 1189, column: 30, scope: !2061, atomGroup: 5, atomRank: 1)
!2065 = !DILocation(line: 1190, column: 13, scope: !2061)
!2066 = !DILocation(line: 1195, column: 43, scope: !2014)
!2067 = !DILocation(line: 1195, column: 43, scope: !2014, atomGroup: 9, atomRank: 2)
!2068 = !DILocation(line: 0, scope: !2014)
!2069 = !DILocation(line: 1195, column: 110, scope: !2014, atomGroup: 8, atomRank: 2)
!2070 = !DILocation(line: 1198, column: 18, scope: !2071)
!2071 = distinct !DILexicalBlock(scope: !2015, file: !2, line: 1198, column: 13)
!2072 = !DILocation(line: 1198, column: 13, scope: !2071)
!2073 = !DILocation(line: 1198, column: 26, scope: !2071)
!2074 = !DILocation(line: 1201, column: 17, scope: !2015, atomGroup: 15, atomRank: 2)
!2075 = !DILocation(line: 1201, column: 9, scope: !2015, atomGroup: 15, atomRank: 1)
!2076 = !DILocation(line: 1203, column: 17, scope: !2077)
!2077 = distinct !DILexicalBlock(scope: !2015, file: !2, line: 1201, column: 37)
!2078 = !DILocation(line: 1204, column: 17, scope: !2077)
!2079 = !DILocation(line: 1206, column: 17, scope: !2077, atomGroup: 17, atomRank: 1)
!2080 = !DILocation(line: 1208, column: 21, scope: !2081)
!2081 = distinct !DILexicalBlock(scope: !2077, file: !2, line: 1208, column: 21)
!2082 = !DILocation(line: 1208, column: 21, scope: !2081, atomGroup: 18, atomRank: 2)
!2083 = !DILocation(line: 1208, column: 21, scope: !2081, atomGroup: 18, atomRank: 1)
!2084 = !DILocation(line: 1209, column: 21, scope: !2085)
!2085 = distinct !DILexicalBlock(scope: !2081, file: !2, line: 1208, column: 64)
!2086 = !DILocation(line: 1210, column: 21, scope: !2085)
!2087 = !DILocation(line: 1211, column: 17, scope: !2085)
!2088 = !DILocation(line: 0, scope: !462, inlinedAt: !2089)
!2089 = distinct !DILocation(line: 1212, column: 17, scope: !2077)
!2090 = !DILocation(line: 191, column: 19, scope: !462, inlinedAt: !2089, atomGroup: 1, atomRank: 2)
!2091 = !DILocation(line: 191, column: 10, scope: !462, inlinedAt: !2089)
!2092 = !DILocation(line: 191, column: 17, scope: !462, inlinedAt: !2089, atomGroup: 1, atomRank: 1)
!2093 = !DILocation(line: 1213, column: 17, scope: !2077)
!2094 = !DILocation(line: 1215, column: 17, scope: !2077, atomGroup: 20, atomRank: 1)
!2095 = !DILocation(line: 1217, column: 21, scope: !2096)
!2096 = distinct !DILexicalBlock(scope: !2077, file: !2, line: 1217, column: 21)
!2097 = !DILocation(line: 1217, column: 21, scope: !2096, atomGroup: 21, atomRank: 2)
!2098 = !DILocation(line: 1217, column: 21, scope: !2096, atomGroup: 21, atomRank: 1)
!2099 = !DILocation(line: 1218, column: 21, scope: !2100)
!2100 = distinct !DILexicalBlock(scope: !2096, file: !2, line: 1217, column: 46)
!2101 = !DILocation(line: 1219, column: 17, scope: !2100)
!2102 = !DILocation(line: 1220, column: 21, scope: !2103)
!2103 = distinct !DILexicalBlock(scope: !2077, file: !2, line: 1220, column: 21)
!2104 = !DILocation(line: 1220, column: 21, scope: !2103, atomGroup: 22, atomRank: 2)
!2105 = !DILocation(line: 1220, column: 21, scope: !2103, atomGroup: 22, atomRank: 1)
!2106 = !DILocation(line: 0, scope: !560, inlinedAt: !2107)
!2107 = distinct !DILocation(line: 1221, column: 21, scope: !2108)
!2108 = distinct !DILexicalBlock(scope: !2103, file: !2, line: 1220, column: 41)
!2109 = !DILocation(line: 222, column: 16, scope: !560, inlinedAt: !2107, atomGroup: 1, atomRank: 2)
!2110 = !DILocation(line: 224, column: 14, scope: !567, inlinedAt: !2107, atomGroup: 2, atomRank: 2)
!2111 = !DILocation(line: 224, column: 14, scope: !567, inlinedAt: !2107, atomGroup: 2, atomRank: 1)
!2112 = !DILocation(line: 225, column: 9, scope: !570, inlinedAt: !2107)
!2113 = !DILocation(line: 226, column: 5, scope: !570, inlinedAt: !2107)
!2114 = !DILocation(line: 1223, column: 21, scope: !2115)
!2115 = distinct !DILexicalBlock(scope: !2077, file: !2, line: 1223, column: 21)
!2116 = !DILocation(line: 1223, column: 21, scope: !2115, atomGroup: 23, atomRank: 2)
!2117 = !DILocation(line: 1223, column: 21, scope: !2115, atomGroup: 23, atomRank: 1)
!2118 = !DILocation(line: 1225, column: 21, scope: !2119)
!2119 = distinct !DILexicalBlock(scope: !2115, file: !2, line: 1223, column: 50)
!2120 = !DILocation(line: 1225, column: 42, scope: !2119)
!2121 = !DILocation(line: 1225, column: 48, scope: !2119, atomGroup: 25, atomRank: 1)
!2122 = !DILocation(line: 1226, column: 17, scope: !2119)
!2123 = !DILocation(line: 1226, column: 28, scope: !2124)
!2124 = distinct !DILexicalBlock(scope: !2115, file: !2, line: 1226, column: 28)
!2125 = !DILocation(line: 1226, column: 28, scope: !2124, atomGroup: 26, atomRank: 2)
!2126 = !DILocation(line: 1226, column: 56, scope: !2124, atomGroup: 26, atomRank: 1)
!2127 = !DILocation(line: 1226, column: 59, scope: !2124)
!2128 = !DILocation(line: 1226, column: 59, scope: !2124, atomGroup: 27, atomRank: 2)
!2129 = !DILocation(line: 1226, column: 56, scope: !2124, atomGroup: 27, atomRank: 1)
!2130 = !DILocation(line: 1229, column: 25, scope: !2131)
!2131 = distinct !DILexicalBlock(scope: !2132, file: !2, line: 1229, column: 25)
!2132 = distinct !DILexicalBlock(scope: !2124, file: !2, line: 1226, column: 88)
!2133 = !DILocation(line: 1229, column: 25, scope: !2131, atomGroup: 30, atomRank: 2)
!2134 = !DILocation(line: 1229, column: 25, scope: !2131, atomGroup: 30, atomRank: 1)
!2135 = !DILocation(line: 1230, column: 25, scope: !2136)
!2136 = distinct !DILexicalBlock(scope: !2131, file: !2, line: 1229, column: 59)
!2137 = !DILocation(line: 1230, column: 46, scope: !2136)
!2138 = !DILocation(line: 1230, column: 52, scope: !2136, atomGroup: 31, atomRank: 1)
!2139 = !DILocation(line: 1231, column: 21, scope: !2136)
!2140 = !DILocation(line: 1233, column: 21, scope: !2141)
!2141 = distinct !DILexicalBlock(scope: !2124, file: !2, line: 1232, column: 24)
!2142 = !DILocation(line: 0, scope: !2015)
!2143 = !DILocation(line: 1235, column: 40, scope: !2077)
!2144 = !DILocation(line: 1235, column: 38, scope: !2077, atomGroup: 32, atomRank: 2)
!2145 = !DILocation(line: 1236, column: 17, scope: !2077, atomGroup: 33, atomRank: 1)
!2146 = !DILocation(line: 0, scope: !2071)
!2147 = !DILocation(line: 1238, column: 13, scope: !2021, atomGroup: 34, atomRank: 2)
!2148 = !DILocation(line: 1238, column: 19, scope: !2021, atomGroup: 34, atomRank: 1)
!2149 = !DILocation(line: 1238, column: 22, scope: !2021)
!2150 = !DILocation(line: 1238, column: 22, scope: !2021, atomGroup: 35, atomRank: 2)
!2151 = !DILocation(line: 1238, column: 19, scope: !2021, atomGroup: 35, atomRank: 1)
!2152 = !DILocation(line: 1240, column: 22, scope: !2153)
!2153 = distinct !DILexicalBlock(scope: !2020, file: !2, line: 1240, column: 17)
!2154 = !DILocation(line: 1240, column: 34, scope: !2153, atomGroup: 37, atomRank: 2)
!2155 = !DILocation(line: 1240, column: 34, scope: !2153, atomGroup: 37, atomRank: 1)
!2156 = !DILocation(line: 0, scope: !2019)
!2157 = !DILocation(line: 1243, column: 86, scope: !2019)
!2158 = !DILocation(line: 1243, column: 107, scope: !2019, atomGroup: 41, atomRank: 2)
!2159 = !DILocation(line: 1243, column: 125, scope: !2019, atomGroup: 39, atomRank: 2)
!2160 = !DILocation(line: 1244, column: 78, scope: !2020)
!2161 = !DILocation(line: 1244, column: 13, scope: !2020)
!2162 = !DILocation(line: 1245, column: 13, scope: !2020)
!2163 = !DILocation(line: 1246, column: 13, scope: !2020)
!2164 = !DILocation(line: 1247, column: 13, scope: !2020)
!2165 = !DILocation(line: 1248, column: 9, scope: !2020)
!2166 = !DILocation(line: 1249, column: 13, scope: !2167)
!2167 = distinct !DILexicalBlock(scope: !2021, file: !2, line: 1248, column: 16)
!2168 = !DILocation(line: 1251, column: 9, scope: !2015)
!2169 = !DILocation(line: 1252, column: 9, scope: !2015)
!2170 = !DILocation(line: 1253, column: 35, scope: !2024)
!2171 = !DILocation(line: 1253, column: 56, scope: !2024)
!2172 = !DILocation(line: 1253, column: 62, scope: !2024, atomGroup: 42, atomRank: 2)
!2173 = !DILocation(line: 0, scope: !2024)
!2174 = !DILocation(line: 1253, column: 100, scope: !2024)
!2175 = !DILocation(line: 1254, column: 9, scope: !2015)
!2176 = !DILocation(line: 1256, column: 15, scope: !2031, atomGroup: 44, atomRank: 1)
!2177 = !DILocation(line: 1257, column: 17, scope: !2030, atomGroup: 45, atomRank: 2)
!2178 = !DILocation(line: 1257, column: 9, scope: !2030, atomGroup: 45, atomRank: 1)
!2179 = !DILocation(line: 1261, column: 21, scope: !2180)
!2180 = distinct !DILexicalBlock(scope: !2029, file: !2, line: 1261, column: 21)
!2181 = !DILocation(line: 1261, column: 21, scope: !2180, atomGroup: 46, atomRank: 2)
!2182 = !DILocation(line: 1261, column: 21, scope: !2180, atomGroup: 46, atomRank: 1)
!2183 = !DILocation(line: 1262, column: 21, scope: !2184)
!2184 = distinct !DILexicalBlock(scope: !2180, file: !2, line: 1261, column: 56)
!2185 = !DILocation(line: 1263, column: 17, scope: !2184)
!2186 = !DILocation(line: 1266, column: 21, scope: !2028)
!2187 = !DILocation(line: 1266, column: 21, scope: !2028, atomGroup: 48, atomRank: 2)
!2188 = !DILocation(line: 1266, column: 21, scope: !2028, atomGroup: 48, atomRank: 1)
!2189 = !DILocation(line: 1270, column: 29, scope: !2190)
!2190 = distinct !DILexicalBlock(scope: !2191, file: !2, line: 1270, column: 29)
!2191 = distinct !DILexicalBlock(scope: !2192, file: !2, line: 1269, column: 45)
!2192 = distinct !DILexicalBlock(scope: !2027, file: !2, line: 1269, column: 21)
!2193 = !DILocation(line: 1270, column: 29, scope: !2190, atomGroup: 53, atomRank: 2)
!2194 = !DILocation(line: 1270, column: 29, scope: !2190, atomGroup: 53, atomRank: 1)
!2195 = !DILocation(line: 1270, column: 29, scope: !2190, atomGroup: 166, atomRank: 2)
!2196 = !DILocation(line: 1270, column: 29, scope: !2190, atomGroup: 166, atomRank: 1)
!2197 = !DILocation(line: 1271, column: 39, scope: !2198, atomGroup: 54, atomRank: 1)
!2198 = distinct !DILexicalBlock(scope: !2190, file: !2, line: 1270, column: 68)
!2199 = !DILocation(line: 1272, column: 29, scope: !2198, atomGroup: 55, atomRank: 1)
!2200 = !DILocation(line: 1275, column: 25, scope: !2201)
!2201 = distinct !DILexicalBlock(scope: !2027, file: !2, line: 1275, column: 25)
!2202 = !DILocation(line: 1275, column: 25, scope: !2201, atomGroup: 58, atomRank: 2)
!2203 = !DILocation(line: 1275, column: 25, scope: !2201, atomGroup: 58, atomRank: 1)
!2204 = !DILocation(line: 1276, column: 35, scope: !2205, atomGroup: 59, atomRank: 1)
!2205 = distinct !DILexicalBlock(scope: !2201, file: !2, line: 1275, column: 51)
!2206 = !DILocation(line: 1277, column: 21, scope: !2205)
!2207 = !DILocation(line: 1278, column: 25, scope: !2038)
!2208 = !DILocation(line: 1278, column: 25, scope: !2038, atomGroup: 60, atomRank: 2)
!2209 = !DILocation(line: 1278, column: 25, scope: !2038, atomGroup: 60, atomRank: 1)
!2210 = !DILocation(line: 1279, column: 29, scope: !2036)
!2211 = !DILocation(line: 1279, column: 41, scope: !2036)
!2212 = !DILocation(line: 1279, column: 39, scope: !2036, atomGroup: 61, atomRank: 2)
!2213 = !DILocation(line: 1279, column: 39, scope: !2036, atomGroup: 61, atomRank: 1)
!2214 = !DILocation(line: 1280, column: 55, scope: !2034, atomGroup: 62, atomRank: 2)
!2215 = !DILocation(line: 0, scope: !2034)
!2216 = !DILocation(line: 1280, column: 108, scope: !2034)
!2217 = !DILocation(line: 1281, column: 25, scope: !2035)
!2218 = !DILocation(line: 1284, column: 17, scope: !2029)
!2219 = !DILocation(line: 1285, column: 17, scope: !2029, atomGroup: 64, atomRank: 1)
!2220 = !DILocation(line: 1288, column: 1, scope: !2001, atomGroup: 65, atomRank: 1)
!2221 = !DISubprogram(name: "BtlOpp_GetYawFromFacing", scope: !2, file: !2, line: 85, type: !360, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2222 = !DISubprogram(name: "BtlMoveParam_GetAngle58", scope: !2, file: !2, line: 107, type: !360, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2223 = !DISubprogram(name: "BtlMove_SetLeanX", scope: !2, file: !2, line: 75, type: !500, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2224 = distinct !DISubprogram(name: "BtlAct_LiftStrikeHandler", scope: !2, file: !2, line: 1291, type: !218, scopeLine: 1291, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !2225, keyInstructions: true)
!2225 = !{!2226, !2227, !2228, !2229, !2230, !2231, !2232, !2233, !2234, !2245}
!2226 = !DILocalVariable(name: "chr", arg: 1, scope: !2224, file: !2, line: 1291, type: !220)
!2227 = !DILocalVariable(name: "phase", arg: 2, scope: !2224, file: !2, line: 1291, type: !27)
!2228 = !DILocalVariable(name: "cancelAt", scope: !2224, file: !2, line: 1292, type: !185)
!2229 = !DILocalVariable(name: "pose", scope: !2224, file: !2, line: 1293, type: !813)
!2230 = !DILocalVariable(name: "falling", scope: !2224, file: !2, line: 1294, type: !27)
!2231 = !DILocalVariable(name: "steer", scope: !2224, file: !2, line: 1295, type: !27)
!2232 = !DILocalVariable(name: "speed", scope: !2224, file: !2, line: 1296, type: !15)
!2233 = !DILocalVariable(name: "turn", scope: !2224, file: !2, line: 1297, type: !15)
!2234 = !DILocalVariable(name: "__r2l66", scope: !2235, file: !2, line: 1384, type: !27)
!2235 = distinct !DILexicalBlock(scope: !2236, file: !2, line: 1384, column: 30)
!2236 = distinct !DILexicalBlock(scope: !2237, file: !2, line: 1383, column: 67)
!2237 = distinct !DILexicalBlock(scope: !2238, file: !2, line: 1383, column: 29)
!2238 = distinct !DILexicalBlock(scope: !2239, file: !2, line: 1382, column: 48)
!2239 = distinct !DILexicalBlock(scope: !2240, file: !2, line: 1382, column: 25)
!2240 = distinct !DILexicalBlock(scope: !2241, file: !2, line: 1371, column: 50)
!2241 = distinct !DILexicalBlock(scope: !2242, file: !2, line: 1371, column: 21)
!2242 = distinct !DILexicalBlock(scope: !2243, file: !2, line: 1362, column: 37)
!2243 = distinct !DILexicalBlock(scope: !2244, file: !2, line: 1361, column: 21)
!2244 = distinct !DILexicalBlock(scope: !2224, file: !2, line: 1361, column: 9)
!2245 = !DILocalVariable(name: "__r2l67", scope: !2235, file: !2, line: 1384, type: !220)
!2246 = !DILocation(line: 0, scope: !2224)
!2247 = !DILocation(line: 1292, column: 43, scope: !2224)
!2248 = !DILocation(line: 1292, column: 37, scope: !2224, atomGroup: 1, atomRank: 2)
!2249 = !DILocation(line: 1299, column: 15, scope: !2250, atomGroup: 2, atomRank: 1)
!2250 = distinct !DILexicalBlock(scope: !2224, file: !2, line: 1299, column: 9)
!2251 = !DILocation(line: 1300, column: 16, scope: !2252, atomGroup: 3, atomRank: 3)
!2252 = distinct !DILexicalBlock(scope: !2250, file: !2, line: 1299, column: 21)
!2253 = !DILocation(line: 1300, column: 16, scope: !2252, atomGroup: 3, atomRank: 2)
!2254 = !DILocation(line: 1301, column: 9, scope: !2252)
!2255 = !DILocation(line: 1302, column: 9, scope: !2252)
!2256 = !DILocation(line: 1303, column: 9, scope: !2252)
!2257 = !DILocation(line: 1304, column: 15, scope: !2252)
!2258 = !DILocation(line: 1304, column: 22, scope: !2252, atomGroup: 4, atomRank: 1)
!2259 = !DILocation(line: 1305, column: 13, scope: !2260)
!2260 = distinct !DILexicalBlock(scope: !2252, file: !2, line: 1305, column: 13)
!2261 = !DILocation(line: 1305, column: 13, scope: !2260, atomGroup: 5, atomRank: 2)
!2262 = !DILocation(line: 1305, column: 38, scope: !2260, atomGroup: 5, atomRank: 1)
!2263 = !DILocation(line: 1305, column: 57, scope: !2260)
!2264 = !DILocation(line: 1305, column: 41, scope: !2260)
!2265 = !DILocation(line: 1305, column: 89, scope: !2260)
!2266 = !DILocation(line: 1305, column: 87, scope: !2260, atomGroup: 6, atomRank: 2)
!2267 = !DILocation(line: 1305, column: 38, scope: !2260, atomGroup: 6, atomRank: 1)
!2268 = !DILocation(line: 1307, column: 13, scope: !2269)
!2269 = distinct !DILexicalBlock(scope: !2260, file: !2, line: 1305, column: 119)
!2270 = !DILocation(line: 1308, column: 13, scope: !2269)
!2271 = !DILocation(line: 1309, column: 48, scope: !2269)
!2272 = !DILocation(line: 1309, column: 27, scope: !2269, atomGroup: 8, atomRank: 2)
!2273 = !DILocation(line: 1309, column: 25, scope: !2269, atomGroup: 8, atomRank: 1)
!2274 = !DILocation(line: 1310, column: 18, scope: !2269)
!2275 = !DILocation(line: 1310, column: 26, scope: !2269)
!2276 = !DILocation(line: 1310, column: 26, scope: !2269, atomGroup: 9, atomRank: 2)
!2277 = !DILocation(line: 1310, column: 26, scope: !2269, atomGroup: 9, atomRank: 1)
!2278 = !DILocation(line: 1311, column: 9, scope: !2269)
!2279 = !DILocation(line: 1312, column: 43, scope: !2280)
!2280 = distinct !DILexicalBlock(scope: !2260, file: !2, line: 1311, column: 16)
!2281 = !DILocation(line: 1312, column: 13, scope: !2280)
!2282 = !DILocation(line: 1316, column: 17, scope: !2283, atomGroup: 11, atomRank: 2)
!2283 = distinct !DILexicalBlock(scope: !2284, file: !2, line: 1315, column: 21)
!2284 = distinct !DILexicalBlock(scope: !2224, file: !2, line: 1315, column: 9)
!2285 = !DILocation(line: 1319, column: 17, scope: !2283, atomGroup: 14, atomRank: 2)
!2286 = !DILocation(line: 1319, column: 9, scope: !2283, atomGroup: 14, atomRank: 1)
!2287 = !DILocation(line: 1321, column: 17, scope: !2288)
!2288 = distinct !DILexicalBlock(scope: !2283, file: !2, line: 1319, column: 37)
!2289 = !DILocation(line: 1322, column: 17, scope: !2288, atomGroup: 15, atomRank: 1)
!2290 = !DILocation(line: 1324, column: 21, scope: !2291)
!2291 = distinct !DILexicalBlock(scope: !2288, file: !2, line: 1324, column: 21)
!2292 = !DILocation(line: 1324, column: 21, scope: !2291, atomGroup: 16, atomRank: 2)
!2293 = !DILocation(line: 1324, column: 21, scope: !2291, atomGroup: 16, atomRank: 1)
!2294 = !DILocation(line: 1325, column: 21, scope: !2295)
!2295 = distinct !DILexicalBlock(scope: !2291, file: !2, line: 1324, column: 64)
!2296 = !DILocation(line: 1326, column: 21, scope: !2295)
!2297 = !DILocation(line: 1327, column: 17, scope: !2295)
!2298 = !DILocation(line: 0, scope: !462, inlinedAt: !2299)
!2299 = distinct !DILocation(line: 1328, column: 17, scope: !2288)
!2300 = !DILocation(line: 191, column: 19, scope: !462, inlinedAt: !2299, atomGroup: 1, atomRank: 2)
!2301 = !DILocation(line: 191, column: 10, scope: !462, inlinedAt: !2299)
!2302 = !DILocation(line: 191, column: 17, scope: !462, inlinedAt: !2299, atomGroup: 1, atomRank: 1)
!2303 = !DILocation(line: 1329, column: 17, scope: !2288, atomGroup: 17, atomRank: 1)
!2304 = !DILocation(line: 1331, column: 21, scope: !2305)
!2305 = distinct !DILexicalBlock(scope: !2288, file: !2, line: 1331, column: 21)
!2306 = !DILocation(line: 1331, column: 21, scope: !2305, atomGroup: 18, atomRank: 2)
!2307 = !DILocation(line: 1331, column: 21, scope: !2305, atomGroup: 18, atomRank: 1)
!2308 = !DILocation(line: 1332, column: 21, scope: !2309)
!2309 = distinct !DILexicalBlock(scope: !2305, file: !2, line: 1331, column: 46)
!2310 = !DILocation(line: 1333, column: 17, scope: !2309)
!2311 = !DILocation(line: 1334, column: 21, scope: !2312)
!2312 = distinct !DILexicalBlock(scope: !2288, file: !2, line: 1334, column: 21)
!2313 = !DILocation(line: 1334, column: 21, scope: !2312, atomGroup: 19, atomRank: 2)
!2314 = !DILocation(line: 1334, column: 21, scope: !2312, atomGroup: 19, atomRank: 1)
!2315 = !DILocation(line: 0, scope: !560, inlinedAt: !2316)
!2316 = distinct !DILocation(line: 1335, column: 21, scope: !2317)
!2317 = distinct !DILexicalBlock(scope: !2312, file: !2, line: 1334, column: 41)
!2318 = !DILocation(line: 222, column: 16, scope: !560, inlinedAt: !2316, atomGroup: 1, atomRank: 2)
!2319 = !DILocation(line: 224, column: 14, scope: !567, inlinedAt: !2316, atomGroup: 2, atomRank: 2)
!2320 = !DILocation(line: 224, column: 14, scope: !567, inlinedAt: !2316, atomGroup: 2, atomRank: 1)
!2321 = !DILocation(line: 225, column: 9, scope: !570, inlinedAt: !2316)
!2322 = !DILocation(line: 226, column: 5, scope: !570, inlinedAt: !2316)
!2323 = !DILocation(line: 1339, column: 21, scope: !2324)
!2324 = distinct !DILexicalBlock(scope: !2288, file: !2, line: 1339, column: 21)
!2325 = !DILocation(line: 1339, column: 21, scope: !2324, atomGroup: 22, atomRank: 2)
!2326 = !DILocation(line: 1339, column: 21, scope: !2324, atomGroup: 22, atomRank: 1)
!2327 = !DILocation(line: 1341, column: 28, scope: !2328)
!2328 = distinct !DILexicalBlock(scope: !2324, file: !2, line: 1341, column: 28)
!2329 = !DILocation(line: 1341, column: 28, scope: !2328, atomGroup: 24, atomRank: 2)
!2330 = !DILocation(line: 1341, column: 56, scope: !2328, atomGroup: 24, atomRank: 1)
!2331 = !DILocation(line: 1341, column: 59, scope: !2328)
!2332 = !DILocation(line: 1341, column: 59, scope: !2328, atomGroup: 25, atomRank: 2)
!2333 = !DILocation(line: 1341, column: 56, scope: !2328, atomGroup: 25, atomRank: 1)
!2334 = !DILocation(line: 1343, column: 25, scope: !2335)
!2335 = distinct !DILexicalBlock(scope: !2336, file: !2, line: 1343, column: 25)
!2336 = distinct !DILexicalBlock(scope: !2328, file: !2, line: 1341, column: 88)
!2337 = !DILocation(line: 1343, column: 25, scope: !2335, atomGroup: 27, atomRank: 2)
!2338 = !DILocation(line: 1343, column: 25, scope: !2335, atomGroup: 27, atomRank: 1)
!2339 = !DILocation(line: 0, scope: !2324)
!2340 = !DILocation(line: 1349, column: 34, scope: !2283)
!2341 = !DILocation(line: 0, scope: !2283)
!2342 = !DILocation(line: 1349, column: 29, scope: !2283)
!2343 = !DILocation(line: 1349, column: 42, scope: !2283)
!2344 = !DILocation(line: 1349, column: 42, scope: !2283, atomGroup: 30, atomRank: 2)
!2345 = !DILocation(line: 1349, column: 47, scope: !2283, atomGroup: 30, atomRank: 1)
!2346 = !DILocation(line: 1349, column: 27, scope: !2283)
!2347 = !DILocation(line: 1349, column: 9, scope: !2283)
!2348 = !DILocation(line: 1350, column: 25, scope: !2349)
!2349 = distinct !DILexicalBlock(scope: !2283, file: !2, line: 1350, column: 13)
!2350 = !DILocation(line: 1350, column: 25, scope: !2349, atomGroup: 32, atomRank: 2)
!2351 = !DILocation(line: 1350, column: 21, scope: !2349, atomGroup: 32, atomRank: 1)
!2352 = !DILocation(line: 1351, column: 13, scope: !2353)
!2353 = distinct !DILexicalBlock(scope: !2349, file: !2, line: 1350, column: 53)
!2354 = !DILocation(line: 1352, column: 9, scope: !2353)
!2355 = !DILocation(line: 1349, column: 42, scope: !2283, atomGroup: 149, atomRank: 2)
!2356 = !DILocation(line: 1350, column: 21, scope: !2349, atomGroup: 31, atomRank: 1)
!2357 = !DILocation(line: 1353, column: 13, scope: !2358)
!2358 = distinct !DILexicalBlock(scope: !2349, file: !2, line: 1352, column: 16)
!2359 = !DILocation(line: 1355, column: 9, scope: !2283)
!2360 = !DILocation(line: 1356, column: 13, scope: !2361)
!2361 = distinct !DILexicalBlock(scope: !2283, file: !2, line: 1356, column: 13)
!2362 = !DILocation(line: 1356, column: 13, scope: !2361, atomGroup: 33, atomRank: 2)
!2363 = !DILocation(line: 1356, column: 13, scope: !2361, atomGroup: 33, atomRank: 1)
!2364 = !DILocation(line: 1357, column: 13, scope: !2365)
!2365 = distinct !DILexicalBlock(scope: !2361, file: !2, line: 1356, column: 42)
!2366 = !DILocation(line: 1358, column: 9, scope: !2365)
!2367 = !DILocation(line: 1359, column: 9, scope: !2283)
!2368 = !DILocation(line: 1361, column: 15, scope: !2244, atomGroup: 34, atomRank: 1)
!2369 = !DILocation(line: 1362, column: 17, scope: !2243, atomGroup: 35, atomRank: 2)
!2370 = !DILocation(line: 1362, column: 9, scope: !2243, atomGroup: 35, atomRank: 1)
!2371 = !DILocation(line: 1366, column: 21, scope: !2372)
!2372 = distinct !DILexicalBlock(scope: !2242, file: !2, line: 1366, column: 21)
!2373 = !DILocation(line: 1366, column: 21, scope: !2372, atomGroup: 36, atomRank: 2)
!2374 = !DILocation(line: 1366, column: 21, scope: !2372, atomGroup: 36, atomRank: 1)
!2375 = !DILocation(line: 1367, column: 21, scope: !2376)
!2376 = distinct !DILexicalBlock(scope: !2372, file: !2, line: 1366, column: 56)
!2377 = !DILocation(line: 1368, column: 17, scope: !2376)
!2378 = !DILocation(line: 1371, column: 21, scope: !2241)
!2379 = !DILocation(line: 1371, column: 21, scope: !2241, atomGroup: 38, atomRank: 2)
!2380 = !DILocation(line: 1371, column: 21, scope: !2241, atomGroup: 38, atomRank: 1)
!2381 = !DILocation(line: 1372, column: 25, scope: !2382)
!2382 = distinct !DILexicalBlock(scope: !2240, file: !2, line: 1372, column: 25)
!2383 = !DILocation(line: 1372, column: 49, scope: !2382)
!2384 = !DILocation(line: 1372, column: 49, scope: !2382, atomGroup: 39, atomRank: 2)
!2385 = !DILocation(line: 1372, column: 49, scope: !2382, atomGroup: 39, atomRank: 1)
!2386 = !DILocation(line: 1373, column: 25, scope: !2387)
!2387 = distinct !DILexicalBlock(scope: !2382, file: !2, line: 1372, column: 61)
!2388 = !DILocation(line: 1374, column: 29, scope: !2389)
!2389 = distinct !DILexicalBlock(scope: !2387, file: !2, line: 1374, column: 29)
!2390 = !DILocation(line: 1374, column: 29, scope: !2389, atomGroup: 40, atomRank: 2)
!2391 = !DILocation(line: 1374, column: 29, scope: !2389, atomGroup: 40, atomRank: 1)
!2392 = !DILocation(line: 1375, column: 29, scope: !2393)
!2393 = distinct !DILexicalBlock(scope: !2389, file: !2, line: 1374, column: 64)
!2394 = !DILocation(line: 1376, column: 39, scope: !2393, atomGroup: 41, atomRank: 1)
!2395 = !DILocation(line: 1377, column: 25, scope: !2393)
!2396 = !DILocation(line: 1379, column: 25, scope: !2397)
!2397 = distinct !DILexicalBlock(scope: !2240, file: !2, line: 1379, column: 25)
!2398 = !DILocation(line: 1379, column: 25, scope: !2397, atomGroup: 42, atomRank: 2)
!2399 = !DILocation(line: 1379, column: 25, scope: !2397, atomGroup: 42, atomRank: 1)
!2400 = !DILocation(line: 1380, column: 35, scope: !2401, atomGroup: 43, atomRank: 1)
!2401 = distinct !DILexicalBlock(scope: !2397, file: !2, line: 1379, column: 51)
!2402 = !DILocation(line: 1381, column: 21, scope: !2401)
!2403 = !DILocation(line: 1382, column: 25, scope: !2239)
!2404 = !DILocation(line: 1382, column: 25, scope: !2239, atomGroup: 44, atomRank: 2)
!2405 = !DILocation(line: 1382, column: 25, scope: !2239, atomGroup: 44, atomRank: 1)
!2406 = !DILocation(line: 1383, column: 29, scope: !2237)
!2407 = !DILocation(line: 1383, column: 41, scope: !2237)
!2408 = !DILocation(line: 1383, column: 39, scope: !2237, atomGroup: 45, atomRank: 2)
!2409 = !DILocation(line: 1383, column: 39, scope: !2237, atomGroup: 45, atomRank: 1)
!2410 = !DILocation(line: 1384, column: 55, scope: !2235, atomGroup: 46, atomRank: 2)
!2411 = !DILocation(line: 0, scope: !2235)
!2412 = !DILocation(line: 1384, column: 108, scope: !2235)
!2413 = !DILocation(line: 1385, column: 25, scope: !2236)
!2414 = !DILocation(line: 1388, column: 17, scope: !2242)
!2415 = !DILocation(line: 1389, column: 17, scope: !2242, atomGroup: 48, atomRank: 1)
!2416 = !DILocation(line: 1392, column: 1, scope: !2224, atomGroup: 49, atomRank: 1)
!2417 = !DISubprogram(name: "BtlUtil_ClampF", scope: !2, file: !2, line: 87, type: !2418, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2418 = !DISubroutineType(types: !2419)
!2419 = !{!15, !15, !15, !15}
!2420 = !DISubprogram(name: "BtlMove_SetHeading", scope: !2, file: !2, line: 74, type: !393, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2421 = !DISubprogram(name: "BtlMove_Fall", scope: !2, file: !2, line: 71, type: !402, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2422 = !DISubprogram(name: "BtlColl_AddActionBit", scope: !2, file: !2, line: 64, type: !396, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2423 = distinct !DISubprogram(name: "BtlAct_SmashVanishHandler", scope: !2, file: !2, line: 1395, type: !218, scopeLine: 1395, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !2424, keyInstructions: true)
!2424 = !{!2425, !2426, !2427, !2428, !2429, !2430, !2431, !2432, !2433, !2434, !2435, !2441, !2442, !2443, !2455}
!2425 = !DILocalVariable(name: "chr", arg: 1, scope: !2423, file: !2, line: 1395, type: !220)
!2426 = !DILocalVariable(name: "phase", arg: 2, scope: !2423, file: !2, line: 1395, type: !27)
!2427 = !DILocalVariable(name: "anim", scope: !2423, file: !2, line: 1396, type: !1257)
!2428 = !DILocalVariable(name: "step", scope: !2423, file: !2, line: 1397, type: !1257)
!2429 = !DILocalVariable(name: "lead", scope: !2423, file: !2, line: 1398, type: !185)
!2430 = !DILocalVariable(name: "count", scope: !2423, file: !2, line: 1399, type: !1257)
!2431 = !DILocalVariable(name: "obj", scope: !2423, file: !2, line: 1400, type: !580)
!2432 = !DILocalVariable(name: "move", scope: !2423, file: !2, line: 1401, type: !27)
!2433 = !DILocalVariable(name: "a", scope: !2423, file: !2, line: 1402, type: !27)
!2434 = !DILocalVariable(name: "turn", scope: !2423, file: !2, line: 1403, type: !15)
!2435 = !DILocalVariable(name: "__r2l68", scope: !2436, file: !2, line: 1495, type: !17)
!2436 = distinct !DILexicalBlock(scope: !2437, file: !2, line: 1495, column: 26)
!2437 = distinct !DILexicalBlock(scope: !2438, file: !2, line: 1490, column: 45)
!2438 = distinct !DILexicalBlock(scope: !2439, file: !2, line: 1444, column: 24)
!2439 = distinct !DILexicalBlock(scope: !2440, file: !2, line: 1442, column: 21)
!2440 = distinct !DILexicalBlock(scope: !2423, file: !2, line: 1442, column: 9)
!2441 = !DILocalVariable(name: "__r2l69", scope: !2436, file: !2, line: 1495, type: !28)
!2442 = !DILocalVariable(name: "__r2l70", scope: !2436, file: !2, line: 1495, type: !220)
!2443 = !DILocalVariable(name: "__r2l71", scope: !2444, file: !2, line: 1552, type: !27)
!2444 = distinct !DILexicalBlock(scope: !2445, file: !2, line: 1552, column: 26)
!2445 = distinct !DILexicalBlock(scope: !2446, file: !2, line: 1551, column: 67)
!2446 = distinct !DILexicalBlock(scope: !2447, file: !2, line: 1551, column: 25)
!2447 = distinct !DILexicalBlock(scope: !2448, file: !2, line: 1547, column: 56)
!2448 = distinct !DILexicalBlock(scope: !2449, file: !2, line: 1547, column: 21)
!2449 = distinct !DILexicalBlock(scope: !2450, file: !2, line: 1545, column: 46)
!2450 = distinct !DILexicalBlock(scope: !2451, file: !2, line: 1545, column: 17)
!2451 = distinct !DILexicalBlock(scope: !2452, file: !2, line: 1544, column: 31)
!2452 = distinct !DILexicalBlock(scope: !2453, file: !2, line: 1544, column: 13)
!2453 = distinct !DILexicalBlock(scope: !2454, file: !2, line: 1543, column: 21)
!2454 = distinct !DILexicalBlock(scope: !2423, file: !2, line: 1543, column: 9)
!2455 = !DILocalVariable(name: "__r2l72", scope: !2444, file: !2, line: 1552, type: !220)
!2456 = !DILocation(line: 0, scope: !2423)
!2457 = !DILocation(line: 1396, column: 39, scope: !2423)
!2458 = !DILocation(line: 1396, column: 34, scope: !2423, atomGroup: 1, atomRank: 3)
!2459 = !DILocation(line: 1396, column: 33, scope: !2423, atomGroup: 1, atomRank: 2)
!2460 = !DILocation(line: 1397, column: 34, scope: !2423, atomGroup: 2, atomRank: 3)
!2461 = !DILocation(line: 1397, column: 33, scope: !2423, atomGroup: 2, atomRank: 2)
!2462 = !DILocation(line: 1398, column: 39, scope: !2423)
!2463 = !DILocation(line: 1398, column: 33, scope: !2423, atomGroup: 3, atomRank: 2)
!2464 = !DILocation(line: 1399, column: 35, scope: !2423, atomGroup: 4, atomRank: 3)
!2465 = !DILocation(line: 1399, column: 34, scope: !2423, atomGroup: 4, atomRank: 2)
!2466 = !DILocation(line: 1405, column: 15, scope: !2467, atomGroup: 5, atomRank: 1)
!2467 = distinct !DILexicalBlock(scope: !2423, file: !2, line: 1405, column: 9)
!2468 = !DILocation(line: 1406, column: 17, scope: !2469, atomGroup: 6, atomRank: 2)
!2469 = distinct !DILexicalBlock(scope: !2467, file: !2, line: 1405, column: 21)
!2470 = !DILocation(line: 1406, column: 9, scope: !2469, atomGroup: 6, atomRank: 1)
!2471 = !DILocation(line: 0, scope: !2472)
!2472 = distinct !DILexicalBlock(scope: !2469, file: !2, line: 1406, column: 41)
!2473 = !DILocation(line: 1420, column: 17, scope: !2469, atomGroup: 15, atomRank: 2)
!2474 = !DILocation(line: 1420, column: 9, scope: !2469, atomGroup: 15, atomRank: 1)
!2475 = !DILocation(line: 0, scope: !2476)
!2476 = distinct !DILexicalBlock(scope: !2469, file: !2, line: 1420, column: 38)
!2477 = !DILocation(line: 1433, column: 9, scope: !2469)
!2478 = !DILocation(line: 1434, column: 9, scope: !2469)
!2479 = !DILocation(line: 1435, column: 9, scope: !2469)
!2480 = !DILocation(line: 1436, column: 9, scope: !2469)
!2481 = !DILocation(line: 1436, column: 30, scope: !2469)
!2482 = !DILocation(line: 1436, column: 36, scope: !2469, atomGroup: 18, atomRank: 1)
!2483 = !DILocation(line: 1437, column: 9, scope: !2469)
!2484 = !DILocation(line: 1437, column: 30, scope: !2469)
!2485 = !DILocation(line: 1437, column: 37, scope: !2469, atomGroup: 19, atomRank: 1)
!2486 = !DILocation(line: 1438, column: 9, scope: !2469)
!2487 = !DILocation(line: 1439, column: 14, scope: !2469)
!2488 = !DILocation(line: 1439, column: 20, scope: !2469)
!2489 = !DILocation(line: 1439, column: 20, scope: !2469, atomGroup: 20, atomRank: 2)
!2490 = !DILocation(line: 1439, column: 20, scope: !2469, atomGroup: 20, atomRank: 1)
!2491 = !DILocation(line: 1440, column: 25, scope: !2469, atomGroup: 21, atomRank: 2)
!2492 = !DILocation(line: 1440, column: 14, scope: !2469)
!2493 = !DILocation(line: 1440, column: 23, scope: !2469, atomGroup: 21, atomRank: 1)
!2494 = !DILocation(line: 1442, column: 15, scope: !2440, atomGroup: 22, atomRank: 1)
!2495 = !DILocation(line: 1443, column: 15, scope: !2439, atomGroup: 23, atomRank: 3)
!2496 = !DILocation(line: 1443, column: 15, scope: !2439, atomGroup: 23, atomRank: 2)
!2497 = !DILocation(line: 1444, column: 17, scope: !2439, atomGroup: 24, atomRank: 2)
!2498 = !DILocation(line: 1444, column: 9, scope: !2439, atomGroup: 24, atomRank: 1)
!2499 = !DILocation(line: 1446, column: 17, scope: !2438)
!2500 = !DILocation(line: 1447, column: 25, scope: !2438)
!2501 = !DILocation(line: 1447, column: 25, scope: !2438, atomGroup: 25, atomRank: 2)
!2502 = !DILocation(line: 1447, column: 25, scope: !2438, atomGroup: 25, atomRank: 1)
!2503 = !DILocation(line: 1448, column: 28, scope: !2504, atomGroup: 26, atomRank: 2)
!2504 = distinct !DILexicalBlock(scope: !2438, file: !2, line: 1448, column: 21)
!2505 = !DILocation(line: 1448, column: 28, scope: !2504, atomGroup: 26, atomRank: 1)
!2506 = !DILocation(line: 1449, column: 42, scope: !2507)
!2507 = distinct !DILexicalBlock(scope: !2504, file: !2, line: 1448, column: 34)
!2508 = !DILocation(line: 1449, column: 21, scope: !2507)
!2509 = !DILocation(line: 1450, column: 35, scope: !2507)
!2510 = !DILocation(line: 1450, column: 42, scope: !2507)
!2511 = !DILocation(line: 1450, column: 58, scope: !2507)
!2512 = !DILocation(line: 1450, column: 27, scope: !2507)
!2513 = !DILocation(line: 1450, column: 27, scope: !2507, atomGroup: 27, atomRank: 2)
!2514 = !DILocation(line: 1450, column: 27, scope: !2507, atomGroup: 27, atomRank: 1)
!2515 = !DILocation(line: 1452, column: 21, scope: !2516)
!2516 = distinct !DILexicalBlock(scope: !2438, file: !2, line: 1452, column: 21)
!2517 = !DILocation(line: 1451, column: 17, scope: !2507)
!2518 = !DILocation(line: 1452, column: 28, scope: !2516, atomGroup: 28, atomRank: 2)
!2519 = !DILocation(line: 1452, column: 28, scope: !2516, atomGroup: 28, atomRank: 1)
!2520 = !DILocation(line: 1453, column: 42, scope: !2521)
!2521 = distinct !DILexicalBlock(scope: !2516, file: !2, line: 1452, column: 34)
!2522 = !DILocation(line: 1453, column: 48, scope: !2521)
!2523 = !DILocation(line: 1453, column: 21, scope: !2521)
!2524 = !DILocation(line: 1454, column: 25, scope: !2521, atomGroup: 29, atomRank: 2)
!2525 = !DILocation(line: 1455, column: 26, scope: !2521)
!2526 = !DILocation(line: 1455, column: 23, scope: !2521, atomGroup: 30, atomRank: 2)
!2527 = !DILocation(line: 1456, column: 30, scope: !2521)
!2528 = !DILocation(line: 1456, column: 37, scope: !2521)
!2529 = !DILocation(line: 1456, column: 53, scope: !2521)
!2530 = !DILocation(line: 1456, column: 69, scope: !2521)
!2531 = !DILocation(line: 1456, column: 27, scope: !2521)
!2532 = !DILocation(line: 1456, column: 27, scope: !2521, atomGroup: 31, atomRank: 2)
!2533 = !DILocation(line: 1456, column: 27, scope: !2521, atomGroup: 31, atomRank: 1)
!2534 = !DILocation(line: 1457, column: 47, scope: !2521)
!2535 = !DILocation(line: 1457, column: 29, scope: !2521, atomGroup: 32, atomRank: 2)
!2536 = !DILocation(line: 1457, column: 27, scope: !2521, atomGroup: 32, atomRank: 1)
!2537 = !DILocation(line: 1459, column: 21, scope: !2538)
!2538 = distinct !DILexicalBlock(scope: !2438, file: !2, line: 1459, column: 21)
!2539 = !DILocation(line: 1458, column: 17, scope: !2521)
!2540 = !DILocation(line: 1459, column: 28, scope: !2538, atomGroup: 33, atomRank: 2)
!2541 = !DILocation(line: 1459, column: 28, scope: !2538, atomGroup: 33, atomRank: 1)
!2542 = !DILocation(line: 1460, column: 21, scope: !2543)
!2543 = distinct !DILexicalBlock(scope: !2538, file: !2, line: 1459, column: 34)
!2544 = !DILocation(line: 1462, column: 21, scope: !2545)
!2545 = distinct !DILexicalBlock(scope: !2438, file: !2, line: 1462, column: 21)
!2546 = !DILocation(line: 1462, column: 28, scope: !2545, atomGroup: 34, atomRank: 2)
!2547 = !DILocation(line: 1462, column: 28, scope: !2545, atomGroup: 34, atomRank: 1)
!2548 = !DILocation(line: 1463, column: 28, scope: !2549, atomGroup: 35, atomRank: 1)
!2549 = distinct !DILexicalBlock(scope: !2545, file: !2, line: 1462, column: 34)
!2550 = !DILocation(line: 1464, column: 28, scope: !2549)
!2551 = !DILocation(line: 1464, column: 28, scope: !2549, atomGroup: 36, atomRank: 2)
!2552 = !DILocation(line: 1464, column: 28, scope: !2549, atomGroup: 36, atomRank: 1)
!2553 = !DILocation(line: 1465, column: 17, scope: !2549)
!2554 = !DILocation(line: 1468, column: 17, scope: !2438)
!2555 = !DILocation(line: 1469, column: 17, scope: !2438)
!2556 = !DILocation(line: 1470, column: 17, scope: !2438)
!2557 = !DILocation(line: 1471, column: 24, scope: !2438)
!2558 = !DILocation(line: 1471, column: 24, scope: !2438, atomGroup: 38, atomRank: 2)
!2559 = !DILocation(line: 1471, column: 24, scope: !2438, atomGroup: 38, atomRank: 1)
!2560 = !DILocation(line: 1472, column: 17, scope: !2438, atomGroup: 39, atomRank: 1)
!2561 = !DILocation(line: 1475, column: 50, scope: !2438)
!2562 = !DILocation(line: 1475, column: 17, scope: !2438)
!2563 = !DILocation(line: 1476, column: 17, scope: !2438)
!2564 = !DILocation(line: 1477, column: 17, scope: !2438)
!2565 = !DILocation(line: 1478, column: 17, scope: !2438)
!2566 = !DILocation(line: 1479, column: 17, scope: !2438)
!2567 = !DILocation(line: 1480, column: 17, scope: !2438)
!2568 = !DILocation(line: 1481, column: 17, scope: !2438)
!2569 = !DILocation(line: 1482, column: 38, scope: !2438)
!2570 = !DILocation(line: 1482, column: 17, scope: !2438)
!2571 = !DILocation(line: 1483, column: 17, scope: !2438)
!2572 = !DILocation(line: 1484, column: 17, scope: !2438)
!2573 = !DILocation(line: 1485, column: 17, scope: !2438)
!2574 = !DILocation(line: 1486, column: 24, scope: !2438)
!2575 = !DILocation(line: 1486, column: 24, scope: !2438, atomGroup: 41, atomRank: 2)
!2576 = !DILocation(line: 1486, column: 24, scope: !2438, atomGroup: 41, atomRank: 1)
!2577 = !DILocation(line: 1487, column: 17, scope: !2438, atomGroup: 42, atomRank: 1)
!2578 = !DILocation(line: 1490, column: 25, scope: !2438, atomGroup: 44, atomRank: 2)
!2579 = !DILocation(line: 1490, column: 17, scope: !2438, atomGroup: 44, atomRank: 1)
!2580 = !DILocation(line: 0, scope: !2436)
!2581 = !DILocation(line: 1495, column: 83, scope: !2436)
!2582 = !DILocation(line: 1495, column: 102, scope: !2436, atomGroup: 46, atomRank: 2)
!2583 = !DILocation(line: 1495, column: 137, scope: !2436)
!2584 = !DILocation(line: 1496, column: 30, scope: !2437)
!2585 = !DILocation(line: 1496, column: 37, scope: !2437, atomGroup: 48, atomRank: 1)
!2586 = !DILocation(line: 1497, column: 29, scope: !2587)
!2587 = distinct !DILexicalBlock(scope: !2437, file: !2, line: 1497, column: 29)
!2588 = !DILocation(line: 1497, column: 54, scope: !2587, atomGroup: 49, atomRank: 2)
!2589 = !DILocation(line: 1497, column: 54, scope: !2587, atomGroup: 49, atomRank: 1)
!2590 = !DILocation(line: 1498, column: 29, scope: !2591)
!2591 = distinct !DILexicalBlock(scope: !2587, file: !2, line: 1497, column: 71)
!2592 = !DILocation(line: 1499, column: 25, scope: !2591)
!2593 = !DILocation(line: 1500, column: 29, scope: !2594)
!2594 = distinct !DILexicalBlock(scope: !2437, file: !2, line: 1500, column: 29)
!2595 = !DILocation(line: 1500, column: 29, scope: !2594, atomGroup: 50, atomRank: 2)
!2596 = !DILocation(line: 1500, column: 29, scope: !2594, atomGroup: 50, atomRank: 1)
!2597 = !DILocation(line: 1501, column: 29, scope: !2598)
!2598 = distinct !DILexicalBlock(scope: !2594, file: !2, line: 1500, column: 49)
!2599 = !DILocation(line: 1502, column: 25, scope: !2598)
!2600 = !DILocation(line: 1508, column: 29, scope: !2601)
!2601 = distinct !DILexicalBlock(scope: !2437, file: !2, line: 1508, column: 29)
!2602 = !DILocation(line: 1508, column: 29, scope: !2601, atomGroup: 52, atomRank: 2)
!2603 = !DILocation(line: 1508, column: 29, scope: !2601, atomGroup: 52, atomRank: 1)
!2604 = !DILocation(line: 1509, column: 37, scope: !2605, atomGroup: 53, atomRank: 2)
!2605 = distinct !DILexicalBlock(scope: !2601, file: !2, line: 1508, column: 54)
!2606 = !DILocation(line: 1509, column: 29, scope: !2605, atomGroup: 53, atomRank: 1)
!2607 = !DILocation(line: 0, scope: !2608)
!2608 = distinct !DILexicalBlock(scope: !2605, file: !2, line: 1509, column: 64)
!2609 = !DILocation(line: 1521, column: 25, scope: !2437)
!2610 = !DILocation(line: 1522, column: 29, scope: !2611)
!2611 = distinct !DILexicalBlock(scope: !2437, file: !2, line: 1522, column: 29)
!2612 = !DILocation(line: 1522, column: 29, scope: !2611, atomGroup: 56, atomRank: 2)
!2613 = !DILocation(line: 1522, column: 29, scope: !2611, atomGroup: 56, atomRank: 1)
!2614 = !DILocation(line: 1523, column: 42, scope: !2615)
!2615 = distinct !DILexicalBlock(scope: !2611, file: !2, line: 1522, column: 58)
!2616 = !DILocation(line: 1523, column: 42, scope: !2615, atomGroup: 57, atomRank: 2)
!2617 = !DILocation(line: 1523, column: 42, scope: !2615, atomGroup: 57, atomRank: 1)
!2618 = !DILocation(line: 1524, column: 25, scope: !2615)
!2619 = !DILocation(line: 1525, column: 33, scope: !2437)
!2620 = !DILocation(line: 1525, column: 32, scope: !2437)
!2621 = !DILocation(line: 1533, column: 21, scope: !2622, atomGroup: 61, atomRank: 1)
!2622 = distinct !DILexicalBlock(scope: !2438, file: !2, line: 1533, column: 21)
!2623 = !DILocation(line: 1534, column: 21, scope: !2624)
!2624 = distinct !DILexicalBlock(scope: !2622, file: !2, line: 1533, column: 27)
!2625 = !DILocation(line: 1535, column: 17, scope: !2624)
!2626 = !DILocation(line: 1536, column: 21, scope: !2627)
!2627 = distinct !DILexicalBlock(scope: !2622, file: !2, line: 1535, column: 24)
!2628 = !DILocation(line: 1540, column: 9, scope: !2439)
!2629 = !DILocation(line: 1541, column: 9, scope: !2439)
!2630 = !DILocation(line: 1543, column: 15, scope: !2454, atomGroup: 63, atomRank: 1)
!2631 = !DILocation(line: 1544, column: 13, scope: !2452)
!2632 = !DILocation(line: 1544, column: 26, scope: !2452)
!2633 = !DILocation(line: 1544, column: 26, scope: !2452, atomGroup: 64, atomRank: 2)
!2634 = !DILocation(line: 1544, column: 26, scope: !2452, atomGroup: 64, atomRank: 1)
!2635 = !DILocation(line: 1545, column: 17, scope: !2450)
!2636 = !DILocation(line: 1545, column: 17, scope: !2450, atomGroup: 65, atomRank: 2)
!2637 = !DILocation(line: 1545, column: 17, scope: !2450, atomGroup: 65, atomRank: 1)
!2638 = !DILocation(line: 1546, column: 17, scope: !2449)
!2639 = !DILocation(line: 1547, column: 21, scope: !2448)
!2640 = !DILocation(line: 1547, column: 47, scope: !2448, atomGroup: 66, atomRank: 2)
!2641 = !DILocation(line: 1547, column: 47, scope: !2448, atomGroup: 66, atomRank: 1)
!2642 = !DILocation(line: 1548, column: 26, scope: !2643)
!2643 = distinct !DILexicalBlock(scope: !2447, file: !2, line: 1548, column: 25)
!2644 = !DILocation(line: 1548, column: 26, scope: !2643, atomGroup: 67, atomRank: 2)
!2645 = !DILocation(line: 1548, column: 25, scope: !2643, atomGroup: 67, atomRank: 1)
!2646 = !DILocation(line: 1549, column: 25, scope: !2647)
!2647 = distinct !DILexicalBlock(scope: !2643, file: !2, line: 1548, column: 49)
!2648 = !DILocation(line: 1550, column: 21, scope: !2647)
!2649 = !DILocation(line: 1551, column: 41, scope: !2446)
!2650 = !DILocation(line: 1551, column: 39, scope: !2446, atomGroup: 68, atomRank: 2)
!2651 = !DILocation(line: 1551, column: 39, scope: !2446, atomGroup: 68, atomRank: 1)
!2652 = !DILocation(line: 1552, column: 51, scope: !2444, atomGroup: 69, atomRank: 2)
!2653 = !DILocation(line: 0, scope: !2444)
!2654 = !DILocation(line: 1552, column: 104, scope: !2444)
!2655 = !DILocation(line: 1553, column: 21, scope: !2445)
!2656 = !DILocation(line: 1558, column: 1, scope: !2423, atomGroup: 71, atomRank: 1)
!2657 = !DISubprogram(name: "BtlChar_SetSmallVibration", scope: !2, file: !2, line: 58, type: !500, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2658 = !DISubprogram(name: "Port_floorf", scope: !2, file: !2, line: 23, type: !2659, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2659 = !DISubroutineType(types: !2660)
!2660 = !{!17, !15}
!2661 = !DISubprogram(name: "BtlMove_SnapToOpponent", scope: !2, file: !2, line: 76, type: !402, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2662 = !DISubprogram(name: "BtlMove_WarpAheadOfOpponent", scope: !2, file: !2, line: 82, type: !500, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2663 = distinct !DISubprogram(name: "BtlAct_RushFinishHandler", scope: !2, file: !2, line: 1561, type: !218, scopeLine: 1561, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !2664, keyInstructions: true)
!2664 = !{!2665, !2666, !2667, !2668, !2669, !2670, !2672, !2673, !2674, !2675, !2676, !2677, !2678, !2683, !2684, !2685, !2687, !2688, !2689, !2693, !2694, !2695, !2702, !2703, !2704, !2712, !2713, !2721, !2722, !2727, !2728, !2734}
!2665 = !DILocalVariable(name: "chr", arg: 1, scope: !2663, file: !2, line: 1561, type: !220)
!2666 = !DILocalVariable(name: "phase", arg: 2, scope: !2663, file: !2, line: 1561, type: !27)
!2667 = !DILocalVariable(name: "cancelAt", scope: !2663, file: !2, line: 1562, type: !185)
!2668 = !DILocalVariable(name: "obj", scope: !2663, file: !2, line: 1563, type: !580)
!2669 = !DILocalVariable(name: "pose", scope: !2663, file: !2, line: 1564, type: !813)
!2670 = !DILocalVariable(name: "follow", scope: !2663, file: !2, line: 1565, type: !2671)
!2671 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 256, elements: !161)
!2672 = !DILocalVariable(name: "anim", scope: !2663, file: !2, line: 1566, type: !27)
!2673 = !DILocalVariable(name: "mode", scope: !2663, file: !2, line: 1567, type: !27)
!2674 = !DILocalVariable(name: "count", scope: !2663, file: !2, line: 1568, type: !27)
!2675 = !DILocalVariable(name: "i", scope: !2663, file: !2, line: 1569, type: !27)
!2676 = !DILocalVariable(name: "speed", scope: !2663, file: !2, line: 1570, type: !15)
!2677 = !DILocalVariable(name: "turn", scope: !2663, file: !2, line: 1571, type: !15)
!2678 = !DILocalVariable(name: "__r2l73", scope: !2679, file: !2, line: 1626, type: !17)
!2679 = distinct !DILexicalBlock(scope: !2680, file: !2, line: 1626, column: 18)
!2680 = distinct !DILexicalBlock(scope: !2681, file: !2, line: 1617, column: 37)
!2681 = distinct !DILexicalBlock(scope: !2682, file: !2, line: 1608, column: 21)
!2682 = distinct !DILexicalBlock(scope: !2663, file: !2, line: 1608, column: 9)
!2683 = !DILocalVariable(name: "__r2l74", scope: !2679, file: !2, line: 1626, type: !28)
!2684 = !DILocalVariable(name: "__r2l75", scope: !2679, file: !2, line: 1626, type: !220)
!2685 = !DILocalVariable(name: "__r2l76", scope: !2686, file: !2, line: 1636, type: !17)
!2686 = distinct !DILexicalBlock(scope: !2680, file: !2, line: 1636, column: 18)
!2687 = !DILocalVariable(name: "__r2l77", scope: !2686, file: !2, line: 1636, type: !28)
!2688 = !DILocalVariable(name: "__r2l78", scope: !2686, file: !2, line: 1636, type: !220)
!2689 = !DILocalVariable(name: "__r2l79", scope: !2690, file: !2, line: 1660, type: !17)
!2690 = distinct !DILexicalBlock(scope: !2691, file: !2, line: 1660, column: 22)
!2691 = distinct !DILexicalBlock(scope: !2692, file: !2, line: 1654, column: 53)
!2692 = distinct !DILexicalBlock(scope: !2680, file: !2, line: 1654, column: 21)
!2693 = !DILocalVariable(name: "__r2l80", scope: !2690, file: !2, line: 1660, type: !28)
!2694 = !DILocalVariable(name: "__r2l81", scope: !2690, file: !2, line: 1660, type: !220)
!2695 = !DILocalVariable(name: "__r2l82", scope: !2696, file: !2, line: 1727, type: !17)
!2696 = distinct !DILexicalBlock(scope: !2697, file: !2, line: 1727, column: 22)
!2697 = distinct !DILexicalBlock(scope: !2698, file: !2, line: 1726, column: 56)
!2698 = distinct !DILexicalBlock(scope: !2699, file: !2, line: 1726, column: 21)
!2699 = distinct !DILexicalBlock(scope: !2700, file: !2, line: 1710, column: 37)
!2700 = distinct !DILexicalBlock(scope: !2701, file: !2, line: 1709, column: 21)
!2701 = distinct !DILexicalBlock(scope: !2663, file: !2, line: 1709, column: 9)
!2702 = !DILocalVariable(name: "__r2l83", scope: !2696, file: !2, line: 1727, type: !28)
!2703 = !DILocalVariable(name: "__r2l84", scope: !2696, file: !2, line: 1727, type: !220)
!2704 = !DILocalVariable(name: "__r2l85", scope: !2705, file: !2, line: 1746, type: !27)
!2705 = distinct !DILexicalBlock(scope: !2706, file: !2, line: 1746, column: 30)
!2706 = distinct !DILexicalBlock(scope: !2707, file: !2, line: 1745, column: 67)
!2707 = distinct !DILexicalBlock(scope: !2708, file: !2, line: 1745, column: 29)
!2708 = distinct !DILexicalBlock(scope: !2709, file: !2, line: 1744, column: 48)
!2709 = distinct !DILexicalBlock(scope: !2710, file: !2, line: 1744, column: 25)
!2710 = distinct !DILexicalBlock(scope: !2711, file: !2, line: 1731, column: 50)
!2711 = distinct !DILexicalBlock(scope: !2699, file: !2, line: 1731, column: 21)
!2712 = !DILocalVariable(name: "__r2l86", scope: !2705, file: !2, line: 1746, type: !220)
!2713 = !DILocalVariable(name: "__r2l87", scope: !2714, file: !2, line: 1805, type: !27)
!2714 = distinct !DILexicalBlock(scope: !2715, file: !2, line: 1805, column: 30)
!2715 = distinct !DILexicalBlock(scope: !2716, file: !2, line: 1804, column: 67)
!2716 = distinct !DILexicalBlock(scope: !2717, file: !2, line: 1804, column: 29)
!2717 = distinct !DILexicalBlock(scope: !2718, file: !2, line: 1803, column: 48)
!2718 = distinct !DILexicalBlock(scope: !2719, file: !2, line: 1803, column: 25)
!2719 = distinct !DILexicalBlock(scope: !2720, file: !2, line: 1757, column: 50)
!2720 = distinct !DILexicalBlock(scope: !2699, file: !2, line: 1757, column: 21)
!2721 = !DILocalVariable(name: "__r2l88", scope: !2714, file: !2, line: 1805, type: !220)
!2722 = !DILocalVariable(name: "__r2l89", scope: !2723, file: !2, line: 1815, type: !28)
!2723 = distinct !DILexicalBlock(scope: !2724, file: !2, line: 1815, column: 26)
!2724 = distinct !DILexicalBlock(scope: !2725, file: !2, line: 1815, column: 25)
!2725 = distinct !DILexicalBlock(scope: !2726, file: !2, line: 1814, column: 50)
!2726 = distinct !DILexicalBlock(scope: !2699, file: !2, line: 1814, column: 21)
!2727 = !DILocalVariable(name: "__r2l90", scope: !2723, file: !2, line: 1815, type: !220)
!2728 = !DILocalVariable(name: "__r2l91", scope: !2729, file: !2, line: 1825, type: !27)
!2729 = distinct !DILexicalBlock(scope: !2730, file: !2, line: 1825, column: 30)
!2730 = distinct !DILexicalBlock(scope: !2731, file: !2, line: 1824, column: 67)
!2731 = distinct !DILexicalBlock(scope: !2732, file: !2, line: 1824, column: 29)
!2732 = distinct !DILexicalBlock(scope: !2733, file: !2, line: 1823, column: 48)
!2733 = distinct !DILexicalBlock(scope: !2725, file: !2, line: 1823, column: 25)
!2734 = !DILocalVariable(name: "__r2l92", scope: !2729, file: !2, line: 1825, type: !220)
!2735 = distinct !DIAssignID()
!2736 = !DILocation(line: 0, scope: !2663)
!2737 = !DILocation(line: 1562, column: 43, scope: !2663)
!2738 = !DILocation(line: 1562, column: 37, scope: !2663, atomGroup: 1, atomRank: 2)
!2739 = !DILocation(line: 1563, column: 39, scope: !2663, atomGroup: 2, atomRank: 3)
!2740 = !DILocation(line: 1565, column: 5, scope: !2663)
!2741 = !DILocation(line: 1573, column: 15, scope: !2742, atomGroup: 3, atomRank: 1)
!2742 = distinct !DILexicalBlock(scope: !2663, file: !2, line: 1573, column: 9)
!2743 = !DILocation(line: 1575, column: 17, scope: !2744, atomGroup: 5, atomRank: 2)
!2744 = distinct !DILexicalBlock(scope: !2742, file: !2, line: 1573, column: 21)
!2745 = !DILocation(line: 1575, column: 9, scope: !2744, atomGroup: 5, atomRank: 1)
!2746 = !DILocation(line: 1578, column: 17, scope: !2747, atomGroup: 7, atomRank: 1)
!2747 = distinct !DILexicalBlock(scope: !2744, file: !2, line: 1575, column: 41)
!2748 = !DILocation(line: 1581, column: 17, scope: !2747, atomGroup: 9, atomRank: 1)
!2749 = !DILocation(line: 1584, column: 17, scope: !2747, atomGroup: 11, atomRank: 1)
!2750 = !DILocation(line: 1588, column: 17, scope: !2747, atomGroup: 13, atomRank: 1)
!2751 = !DILocation(line: 1591, column: 17, scope: !2747, atomGroup: 15, atomRank: 1)
!2752 = !DILocation(line: 1594, column: 17, scope: !2747)
!2753 = !DILocation(line: 1595, column: 17, scope: !2747, atomGroup: 17, atomRank: 1)
!2754 = !DILocation(line: 1598, column: 17, scope: !2747)
!2755 = !DILocation(line: 1599, column: 17, scope: !2747, atomGroup: 19, atomRank: 1)
!2756 = !DILocation(line: 0, scope: !2744)
!2757 = !DILocation(line: 1601, column: 9, scope: !2744)
!2758 = !DILocation(line: 1602, column: 9, scope: !2744)
!2759 = !DILocation(line: 1603, column: 9, scope: !2744)
!2760 = !DILocation(line: 1604, column: 13, scope: !2761)
!2761 = distinct !DILexicalBlock(scope: !2744, file: !2, line: 1604, column: 13)
!2762 = !DILocation(line: 1604, column: 36, scope: !2761, atomGroup: 20, atomRank: 2)
!2763 = !DILocation(line: 1604, column: 36, scope: !2761, atomGroup: 20, atomRank: 1)
!2764 = !DILocation(line: 0, scope: !575, inlinedAt: !2765)
!2765 = distinct !DILocation(line: 1605, column: 28, scope: !2766)
!2766 = distinct !DILexicalBlock(scope: !2761, file: !2, line: 1604, column: 45)
!2767 = !DILocation(line: 237, column: 11, scope: !575, inlinedAt: !2765, atomGroup: 2, atomRank: 3)
!2768 = !DILocation(line: 238, column: 5, scope: !575, inlinedAt: !2765)
!2769 = !DILocation(line: 239, column: 12, scope: !575, inlinedAt: !2765, atomGroup: 3, atomRank: 2)
!2770 = !DILocation(line: 240, column: 5, scope: !575, inlinedAt: !2765, atomGroup: 152, atomRank: 1)
!2771 = !DILocation(line: 241, column: 23, scope: !603, inlinedAt: !2765)
!2772 = !DILocation(line: 241, column: 18, scope: !603, inlinedAt: !2765)
!2773 = !DILocation(line: 241, column: 18, scope: !603, inlinedAt: !2765, atomGroup: 6, atomRank: 2)
!2774 = !DILocation(line: 241, column: 18, scope: !603, inlinedAt: !2765, atomGroup: 6, atomRank: 1)
!2775 = !DILocation(line: 242, column: 39, scope: !610, inlinedAt: !2765)
!2776 = !DILocation(line: 242, column: 20, scope: !610, inlinedAt: !2765, atomGroup: 7, atomRank: 2)
!2777 = !DILocation(line: 243, column: 22, scope: !613, inlinedAt: !2765, atomGroup: 8, atomRank: 1)
!2778 = !DILocation(line: 240, column: 21, scope: !605, inlinedAt: !2765, atomGroup: 12, atomRank: 2)
!2779 = !DILocation(line: 240, column: 14, scope: !605, inlinedAt: !2765, atomGroup: 4, atomRank: 1)
!2780 = !DILocation(line: 240, column: 5, scope: !575, inlinedAt: !2765, atomGroup: 5, atomRank: 1)
!2781 = distinct !{!2781, !2782, !2783}
!2782 = !DILocation(line: 240, column: 5, scope: !575, inlinedAt: !2765)
!2783 = !DILocation(line: 250, column: 5, scope: !575, inlinedAt: !2765)
!2784 = !DILocation(line: 1605, column: 18, scope: !2766)
!2785 = !DILocation(line: 1605, column: 26, scope: !2766, atomGroup: 21, atomRank: 1)
!2786 = !DILocation(line: 1608, column: 15, scope: !2682, atomGroup: 22, atomRank: 1)
!2787 = !DILocation(line: 1612, column: 13, scope: !2788)
!2788 = distinct !DILexicalBlock(scope: !2681, file: !2, line: 1612, column: 13)
!2789 = !DILocation(line: 1612, column: 13, scope: !2788, atomGroup: 26, atomRank: 2)
!2790 = !DILocation(line: 1612, column: 13, scope: !2788, atomGroup: 26, atomRank: 1)
!2791 = !DILocation(line: 1617, column: 17, scope: !2681, atomGroup: 30, atomRank: 2)
!2792 = !DILocation(line: 1617, column: 9, scope: !2681, atomGroup: 30, atomRank: 1)
!2793 = !DILocation(line: 0, scope: !502, inlinedAt: !2794)
!2794 = distinct !DILocation(line: 1625, column: 17, scope: !2680)
!2795 = !DILocation(line: 201, column: 23, scope: !502, inlinedAt: !2794)
!2796 = !DILocation(line: 201, column: 13, scope: !502, inlinedAt: !2794)
!2797 = !DILocation(line: 201, column: 30, scope: !502, inlinedAt: !2794, atomGroup: 1, atomRank: 2)
!2798 = !DILocation(line: 202, column: 13, scope: !502, inlinedAt: !2794, atomGroup: 2, atomRank: 2)
!2799 = !DILocation(line: 203, column: 13, scope: !502, inlinedAt: !2794, atomGroup: 3, atomRank: 2)
!2800 = !DILocation(line: 205, column: 42, scope: !502, inlinedAt: !2794)
!2801 = !DILocation(line: 205, column: 47, scope: !502, inlinedAt: !2794)
!2802 = !DILocation(line: 205, column: 55, scope: !502, inlinedAt: !2794)
!2803 = !DILocation(line: 205, column: 51, scope: !502, inlinedAt: !2794)
!2804 = !DILocation(line: 205, column: 60, scope: !502, inlinedAt: !2794)
!2805 = !DILocation(line: 205, column: 5, scope: !502, inlinedAt: !2794)
!2806 = !DILocation(line: 0, scope: !2679)
!2807 = !DILocation(line: 1626, column: 75, scope: !2679)
!2808 = !DILocation(line: 1626, column: 94, scope: !2679, atomGroup: 32, atomRank: 2)
!2809 = !DILocation(line: 1626, column: 129, scope: !2679)
!2810 = !DILocation(line: 1627, column: 17, scope: !2680, atomGroup: 34, atomRank: 1)
!2811 = !DILocation(line: 0, scope: !502, inlinedAt: !2812)
!2812 = distinct !DILocation(line: 1635, column: 17, scope: !2680)
!2813 = !DILocation(line: 201, column: 23, scope: !502, inlinedAt: !2812)
!2814 = !DILocation(line: 201, column: 13, scope: !502, inlinedAt: !2812)
!2815 = !DILocation(line: 201, column: 30, scope: !502, inlinedAt: !2812, atomGroup: 1, atomRank: 2)
!2816 = !DILocation(line: 202, column: 13, scope: !502, inlinedAt: !2812, atomGroup: 2, atomRank: 2)
!2817 = !DILocation(line: 203, column: 13, scope: !502, inlinedAt: !2812, atomGroup: 3, atomRank: 2)
!2818 = !DILocation(line: 205, column: 42, scope: !502, inlinedAt: !2812)
!2819 = !DILocation(line: 205, column: 47, scope: !502, inlinedAt: !2812)
!2820 = !DILocation(line: 205, column: 55, scope: !502, inlinedAt: !2812)
!2821 = !DILocation(line: 205, column: 51, scope: !502, inlinedAt: !2812)
!2822 = !DILocation(line: 205, column: 60, scope: !502, inlinedAt: !2812)
!2823 = !DILocation(line: 205, column: 5, scope: !502, inlinedAt: !2812)
!2824 = !DILocation(line: 0, scope: !2686)
!2825 = !DILocation(line: 1636, column: 75, scope: !2686)
!2826 = !DILocation(line: 1636, column: 94, scope: !2686, atomGroup: 36, atomRank: 2)
!2827 = !DILocation(line: 1636, column: 129, scope: !2686)
!2828 = !DILocation(line: 0, scope: !462, inlinedAt: !2829)
!2829 = distinct !DILocation(line: 1637, column: 17, scope: !2680)
!2830 = !DILocation(line: 191, column: 19, scope: !462, inlinedAt: !2829, atomGroup: 1, atomRank: 2)
!2831 = !DILocation(line: 191, column: 10, scope: !462, inlinedAt: !2829)
!2832 = !DILocation(line: 191, column: 17, scope: !462, inlinedAt: !2829, atomGroup: 1, atomRank: 1)
!2833 = !DILocation(line: 1638, column: 21, scope: !2834)
!2834 = distinct !DILexicalBlock(scope: !2680, file: !2, line: 1638, column: 21)
!2835 = !DILocation(line: 1638, column: 44, scope: !2834, atomGroup: 38, atomRank: 2)
!2836 = !DILocation(line: 1638, column: 44, scope: !2834, atomGroup: 38, atomRank: 1)
!2837 = !DILocation(line: 1639, column: 25, scope: !2838)
!2838 = distinct !DILexicalBlock(scope: !2839, file: !2, line: 1639, column: 25)
!2839 = distinct !DILexicalBlock(scope: !2834, file: !2, line: 1638, column: 53)
!2840 = !DILocation(line: 1639, column: 25, scope: !2838, atomGroup: 39, atomRank: 2)
!2841 = !DILocation(line: 1639, column: 25, scope: !2838, atomGroup: 39, atomRank: 1)
!2842 = !DILocation(line: 1640, column: 25, scope: !2843)
!2843 = distinct !DILexicalBlock(scope: !2838, file: !2, line: 1639, column: 45)
!2844 = !DILocation(line: 1641, column: 21, scope: !2843)
!2845 = !DILocation(line: 1654, column: 21, scope: !2692)
!2846 = !DILocation(line: 1654, column: 44, scope: !2692, atomGroup: 44, atomRank: 2)
!2847 = !DILocation(line: 0, scope: !2692)
!2848 = !DILocation(line: 1654, column: 44, scope: !2692, atomGroup: 44, atomRank: 1)
!2849 = !DILocation(line: 1655, column: 25, scope: !2850, atomGroup: 45, atomRank: 1)
!2850 = distinct !DILexicalBlock(scope: !2691, file: !2, line: 1655, column: 25)
!2851 = !DILocation(line: 0, scope: !560, inlinedAt: !2852)
!2852 = distinct !DILocation(line: 1656, column: 25, scope: !2853)
!2853 = distinct !DILexicalBlock(scope: !2850, file: !2, line: 1655, column: 45)
!2854 = !DILocation(line: 222, column: 16, scope: !560, inlinedAt: !2852, atomGroup: 1, atomRank: 2)
!2855 = !DILocation(line: 224, column: 14, scope: !567, inlinedAt: !2852, atomGroup: 2, atomRank: 2)
!2856 = !DILocation(line: 224, column: 14, scope: !567, inlinedAt: !2852, atomGroup: 2, atomRank: 1)
!2857 = !DILocation(line: 225, column: 9, scope: !570, inlinedAt: !2852)
!2858 = !DILocation(line: 226, column: 5, scope: !570, inlinedAt: !2852)
!2859 = !DILocation(line: 1657, column: 25, scope: !2853)
!2860 = !DILocation(line: 1658, column: 21, scope: !2853)
!2861 = !DILocation(line: 1659, column: 21, scope: !2691)
!2862 = !DILocation(line: 0, scope: !2690)
!2863 = !DILocation(line: 1660, column: 79, scope: !2690)
!2864 = !DILocation(line: 1660, column: 98, scope: !2690, atomGroup: 47, atomRank: 2)
!2865 = !DILocation(line: 1660, column: 133, scope: !2690)
!2866 = !DILocation(line: 1661, column: 29, scope: !2691, atomGroup: 49, atomRank: 2)
!2867 = !DILocation(line: 1662, column: 25, scope: !2868)
!2868 = distinct !DILexicalBlock(scope: !2691, file: !2, line: 1662, column: 25)
!2869 = !DILocation(line: 1662, column: 25, scope: !2868, atomGroup: 50, atomRank: 2)
!2870 = !DILocation(line: 1662, column: 25, scope: !2868, atomGroup: 50, atomRank: 1)
!2871 = !DILocation(line: 1663, column: 25, scope: !2872)
!2872 = distinct !DILexicalBlock(scope: !2868, file: !2, line: 1662, column: 54)
!2873 = !DILocation(line: 1664, column: 21, scope: !2872)
!2874 = !DILocation(line: 1666, column: 25, scope: !2875, atomGroup: 51, atomRank: 1)
!2875 = distinct !DILexicalBlock(scope: !2876, file: !2, line: 1666, column: 25)
!2876 = distinct !DILexicalBlock(scope: !2692, file: !2, line: 1665, column: 24)
!2877 = !DILocation(line: 0, scope: !560, inlinedAt: !2878)
!2878 = distinct !DILocation(line: 1667, column: 25, scope: !2879)
!2879 = distinct !DILexicalBlock(scope: !2875, file: !2, line: 1666, column: 45)
!2880 = !DILocation(line: 222, column: 16, scope: !560, inlinedAt: !2878, atomGroup: 1, atomRank: 2)
!2881 = !DILocation(line: 224, column: 14, scope: !567, inlinedAt: !2878, atomGroup: 2, atomRank: 2)
!2882 = !DILocation(line: 224, column: 14, scope: !567, inlinedAt: !2878, atomGroup: 2, atomRank: 1)
!2883 = !DILocation(line: 225, column: 9, scope: !570, inlinedAt: !2878)
!2884 = !DILocation(line: 226, column: 5, scope: !570, inlinedAt: !2878)
!2885 = !DILocation(line: 1668, column: 32, scope: !2879, atomGroup: 52, atomRank: 3)
!2886 = !DILocation(line: 1668, column: 32, scope: !2879, atomGroup: 52, atomRank: 2)
!2887 = !DILocation(line: 1669, column: 39, scope: !2879, atomGroup: 53, atomRank: 2)
!2888 = !DILocation(line: 1669, column: 31, scope: !2879)
!2889 = !DILocation(line: 1669, column: 37, scope: !2879, atomGroup: 53, atomRank: 1)
!2890 = !DILocation(line: 1670, column: 50, scope: !2891)
!2891 = distinct !DILexicalBlock(scope: !2879, file: !2, line: 1670, column: 29)
!2892 = !DILocation(line: 1670, column: 43, scope: !2891, atomGroup: 54, atomRank: 2)
!2893 = !DILocation(line: 1670, column: 43, scope: !2891, atomGroup: 54, atomRank: 1)
!2894 = !DILocation(line: 1671, column: 29, scope: !2895)
!2895 = distinct !DILexicalBlock(scope: !2891, file: !2, line: 1670, column: 58)
!2896 = !DILocation(line: 1672, column: 25, scope: !2895)
!2897 = !DILocation(line: 1674, column: 25, scope: !2898)
!2898 = distinct !DILexicalBlock(scope: !2876, file: !2, line: 1674, column: 25)
!2899 = !DILocation(line: 1674, column: 25, scope: !2898, atomGroup: 55, atomRank: 2)
!2900 = !DILocation(line: 1674, column: 25, scope: !2898, atomGroup: 55, atomRank: 1)
!2901 = !DILocation(line: 1675, column: 25, scope: !2902)
!2902 = distinct !DILexicalBlock(scope: !2898, file: !2, line: 1674, column: 50)
!2903 = !DILocation(line: 1676, column: 21, scope: !2902)
!2904 = !DILocation(line: 0, scope: !2680)
!2905 = !DILocation(line: 1678, column: 21, scope: !2906)
!2906 = distinct !DILexicalBlock(scope: !2680, file: !2, line: 1678, column: 21)
!2907 = !DILocation(line: 1678, column: 21, scope: !2906, atomGroup: 56, atomRank: 2)
!2908 = !DILocation(line: 1678, column: 21, scope: !2906, atomGroup: 56, atomRank: 1)
!2909 = !DILocation(line: 1679, column: 25, scope: !2910)
!2910 = distinct !DILexicalBlock(scope: !2911, file: !2, line: 1679, column: 25)
!2911 = distinct !DILexicalBlock(scope: !2906, file: !2, line: 1678, column: 55)
!2912 = !DILocation(line: 1679, column: 25, scope: !2910, atomGroup: 57, atomRank: 2)
!2913 = !DILocation(line: 1679, column: 53, scope: !2910, atomGroup: 57, atomRank: 1)
!2914 = !DILocation(line: 1679, column: 56, scope: !2910)
!2915 = !DILocation(line: 1679, column: 56, scope: !2910, atomGroup: 58, atomRank: 2)
!2916 = !DILocation(line: 1679, column: 53, scope: !2910, atomGroup: 58, atomRank: 1)
!2917 = !DILocation(line: 1682, column: 21, scope: !2918)
!2918 = distinct !DILexicalBlock(scope: !2910, file: !2, line: 1679, column: 85)
!2919 = !DILocation(line: 1686, column: 21, scope: !2920)
!2920 = distinct !DILexicalBlock(scope: !2680, file: !2, line: 1686, column: 21)
!2921 = !DILocation(line: 1686, column: 21, scope: !2920, atomGroup: 62, atomRank: 2)
!2922 = !DILocation(line: 1686, column: 21, scope: !2920, atomGroup: 62, atomRank: 1)
!2923 = !DILocation(line: 1687, column: 21, scope: !2924)
!2924 = distinct !DILexicalBlock(scope: !2920, file: !2, line: 1686, column: 41)
!2925 = !DILocation(line: 1688, column: 17, scope: !2924)
!2926 = !DILocation(line: 1689, column: 17, scope: !2680)
!2927 = !DILocation(line: 1690, column: 21, scope: !2928)
!2928 = distinct !DILexicalBlock(scope: !2680, file: !2, line: 1690, column: 21)
!2929 = !DILocation(line: 1690, column: 21, scope: !2928, atomGroup: 63, atomRank: 2)
!2930 = !DILocation(line: 1690, column: 21, scope: !2928, atomGroup: 63, atomRank: 1)
!2931 = !DILocation(line: 1691, column: 21, scope: !2932)
!2932 = distinct !DILexicalBlock(scope: !2928, file: !2, line: 1690, column: 46)
!2933 = !DILocation(line: 1692, column: 17, scope: !2932)
!2934 = !DILocation(line: 0, scope: !2681)
!2935 = !DILocation(line: 1698, column: 9, scope: !2681)
!2936 = !DILocation(line: 1699, column: 9, scope: !2681)
!2937 = !DILocation(line: 1700, column: 9, scope: !2681)
!2938 = !DILocation(line: 1701, column: 9, scope: !2681)
!2939 = !DILocation(line: 1702, column: 9, scope: !2681)
!2940 = !DILocation(line: 1703, column: 9, scope: !2681)
!2941 = !DILocation(line: 1704, column: 9, scope: !2681)
!2942 = !DILocation(line: 1705, column: 13, scope: !2943)
!2943 = distinct !DILexicalBlock(scope: !2681, file: !2, line: 1705, column: 13)
!2944 = !DILocation(line: 1705, column: 13, scope: !2943, atomGroup: 68, atomRank: 2)
!2945 = !DILocation(line: 1705, column: 13, scope: !2943, atomGroup: 68, atomRank: 1)
!2946 = !DILocation(line: 1706, column: 13, scope: !2947)
!2947 = distinct !DILexicalBlock(scope: !2943, file: !2, line: 1705, column: 42)
!2948 = !DILocation(line: 1707, column: 9, scope: !2947)
!2949 = !DILocation(line: 1710, column: 17, scope: !2700, atomGroup: 70, atomRank: 2)
!2950 = !DILocation(line: 1710, column: 9, scope: !2700, atomGroup: 70, atomRank: 1)
!2951 = !DILocation(line: 1726, column: 21, scope: !2698)
!2952 = !DILocation(line: 1726, column: 21, scope: !2698, atomGroup: 72, atomRank: 2)
!2953 = !DILocation(line: 1726, column: 21, scope: !2698, atomGroup: 72, atomRank: 1)
!2954 = !DILocation(line: 0, scope: !2696)
!2955 = !DILocation(line: 1727, column: 79, scope: !2696)
!2956 = !DILocation(line: 1727, column: 98, scope: !2696, atomGroup: 74, atomRank: 2)
!2957 = !DILocation(line: 1727, column: 133, scope: !2696)
!2958 = !DILocation(line: 1728, column: 17, scope: !2697)
!2959 = !DILocation(line: 1731, column: 21, scope: !2711)
!2960 = !DILocation(line: 1731, column: 21, scope: !2711, atomGroup: 77, atomRank: 2)
!2961 = !DILocation(line: 1731, column: 21, scope: !2711, atomGroup: 77, atomRank: 1)
!2962 = !DILocation(line: 1732, column: 25, scope: !2963)
!2963 = distinct !DILexicalBlock(scope: !2710, file: !2, line: 1732, column: 25)
!2964 = !DILocation(line: 1732, column: 51, scope: !2963, atomGroup: 78, atomRank: 2)
!2965 = !DILocation(line: 1732, column: 51, scope: !2963, atomGroup: 78, atomRank: 1)
!2966 = !DILocation(line: 1733, column: 25, scope: !2967)
!2967 = distinct !DILexicalBlock(scope: !2963, file: !2, line: 1732, column: 60)
!2968 = !DILocation(line: 1734, column: 29, scope: !2969)
!2969 = distinct !DILexicalBlock(scope: !2967, file: !2, line: 1734, column: 29)
!2970 = !DILocation(line: 1734, column: 29, scope: !2969, atomGroup: 79, atomRank: 2)
!2971 = !DILocation(line: 1734, column: 29, scope: !2969, atomGroup: 79, atomRank: 1)
!2972 = !DILocation(line: 1735, column: 42, scope: !2973, atomGroup: 80, atomRank: 3)
!2973 = distinct !DILexicalBlock(scope: !2969, file: !2, line: 1734, column: 64)
!2974 = !DILocation(line: 1735, column: 37, scope: !2973, atomGroup: 80, atomRank: 2)
!2975 = !DILocation(line: 1736, column: 36, scope: !2973, atomGroup: 81, atomRank: 2)
!2976 = !DILocation(line: 1737, column: 35, scope: !2973, atomGroup: 82, atomRank: 2)
!2977 = !DILocation(line: 1738, column: 35, scope: !2973, atomGroup: 83, atomRank: 2)
!2978 = !DILocation(line: 1739, column: 39, scope: !2973, atomGroup: 84, atomRank: 1)
!2979 = !DILocation(line: 1740, column: 41, scope: !2973, atomGroup: 85, atomRank: 2)
!2980 = !DILocation(line: 1740, column: 39, scope: !2973, atomGroup: 85, atomRank: 1)
!2981 = !DILocation(line: 1741, column: 29, scope: !2973)
!2982 = !DILocation(line: 1742, column: 25, scope: !2973)
!2983 = !DILocation(line: 1744, column: 25, scope: !2709)
!2984 = !DILocation(line: 1744, column: 25, scope: !2709, atomGroup: 86, atomRank: 2)
!2985 = !DILocation(line: 1744, column: 25, scope: !2709, atomGroup: 86, atomRank: 1)
!2986 = !DILocation(line: 1745, column: 29, scope: !2707)
!2987 = !DILocation(line: 1745, column: 41, scope: !2707)
!2988 = !DILocation(line: 1745, column: 39, scope: !2707, atomGroup: 87, atomRank: 2)
!2989 = !DILocation(line: 1745, column: 39, scope: !2707, atomGroup: 87, atomRank: 1)
!2990 = !DILocation(line: 1746, column: 55, scope: !2705, atomGroup: 88, atomRank: 2)
!2991 = !DILocation(line: 0, scope: !2705)
!2992 = !DILocation(line: 1746, column: 108, scope: !2705)
!2993 = !DILocation(line: 1747, column: 25, scope: !2706)
!2994 = !DILocation(line: 1750, column: 17, scope: !2699)
!2995 = !DILocation(line: 1751, column: 17, scope: !2699, atomGroup: 90, atomRank: 1)
!2996 = !DILocation(line: 1757, column: 21, scope: !2720)
!2997 = !DILocation(line: 1757, column: 21, scope: !2720, atomGroup: 91, atomRank: 2)
!2998 = !DILocation(line: 1757, column: 21, scope: !2720, atomGroup: 91, atomRank: 1)
!2999 = !DILocation(line: 1809, column: 17, scope: !2699)
!3000 = !DILocation(line: 1833, column: 15, scope: !3001, atomGroup: 172, atomRank: 1)
!3001 = distinct !DILexicalBlock(scope: !2663, file: !2, line: 1833, column: 9)
!3002 = !DILocation(line: 1759, column: 29, scope: !2719, atomGroup: 93, atomRank: 2)
!3003 = !DILocation(line: 1759, column: 21, scope: !2719, atomGroup: 93, atomRank: 1)
!3004 = !DILocation(line: 1763, column: 39, scope: !3005, atomGroup: 94, atomRank: 1)
!3005 = distinct !DILexicalBlock(scope: !2719, file: !2, line: 1759, column: 53)
!3006 = distinct !DIAssignID()
!3007 = !DILocation(line: 1764, column: 29, scope: !3005)
!3008 = !DILocation(line: 1764, column: 39, scope: !3005, atomGroup: 95, atomRank: 1)
!3009 = distinct !DIAssignID()
!3010 = !DILocation(line: 1766, column: 29, scope: !3005, atomGroup: 97, atomRank: 1)
!3011 = !DILocation(line: 1768, column: 39, scope: !3005, atomGroup: 98, atomRank: 1)
!3012 = distinct !DIAssignID()
!3013 = !DILocation(line: 1769, column: 29, scope: !3005)
!3014 = !DILocation(line: 1769, column: 39, scope: !3005, atomGroup: 99, atomRank: 1)
!3015 = distinct !DIAssignID()
!3016 = !DILocation(line: 1771, column: 29, scope: !3005, atomGroup: 101, atomRank: 1)
!3017 = !DILocation(line: 1773, column: 54, scope: !3018)
!3018 = distinct !DILexicalBlock(scope: !3005, file: !2, line: 1773, column: 33)
!3019 = !DILocation(line: 1773, column: 47, scope: !3018, atomGroup: 102, atomRank: 2)
!3020 = !DILocation(line: 1773, column: 47, scope: !3018, atomGroup: 102, atomRank: 1)
!3021 = !DILocation(line: 1774, column: 43, scope: !3022, atomGroup: 103, atomRank: 1)
!3022 = distinct !DILexicalBlock(scope: !3018, file: !2, line: 1773, column: 62)
!3023 = distinct !DIAssignID()
!3024 = !DILocation(line: 1775, column: 33, scope: !3022)
!3025 = !DILocation(line: 1775, column: 43, scope: !3022, atomGroup: 104, atomRank: 1)
!3026 = distinct !DIAssignID()
!3027 = !DILocation(line: 1777, column: 29, scope: !3022)
!3028 = !DILocation(line: 1780, column: 39, scope: !3005, atomGroup: 107, atomRank: 1)
!3029 = distinct !DIAssignID()
!3030 = !DILocation(line: 1782, column: 29, scope: !3005, atomGroup: 109, atomRank: 1)
!3031 = !DILocation(line: 1784, column: 39, scope: !3005, atomGroup: 110, atomRank: 1)
!3032 = distinct !DIAssignID()
!3033 = !DILocation(line: 1785, column: 29, scope: !3005)
!3034 = !DILocation(line: 1785, column: 39, scope: !3005, atomGroup: 111, atomRank: 1)
!3035 = distinct !DIAssignID()
!3036 = !DILocation(line: 1787, column: 29, scope: !3005, atomGroup: 113, atomRank: 1)
!3037 = !DILocation(line: 1789, column: 39, scope: !3005, atomGroup: 114, atomRank: 1)
!3038 = distinct !DIAssignID()
!3039 = !DILocation(line: 1790, column: 29, scope: !3005)
!3040 = !DILocation(line: 1790, column: 39, scope: !3005, atomGroup: 115, atomRank: 1)
!3041 = distinct !DIAssignID()
!3042 = !DILocation(line: 1792, column: 29, scope: !3005, atomGroup: 117, atomRank: 1)
!3043 = !DILocation(line: 1794, column: 21, scope: !2719)
!3044 = !DILocation(line: 1794, column: 45, scope: !3045, atomGroup: 124, atomRank: 2)
!3045 = distinct !DILexicalBlock(scope: !2719, file: !2, line: 1794, column: 21)
!3046 = !DILocation(line: 1794, column: 35, scope: !3045, atomGroup: 119, atomRank: 1)
!3047 = !DILocation(line: 1794, column: 21, scope: !2719, atomGroup: 120, atomRank: 1)
!3048 = distinct !{!3048, !3043, !3049}
!3049 = !DILocation(line: 1799, column: 21, scope: !2719)
!3050 = !DILocation(line: 1795, column: 56, scope: !3051)
!3051 = distinct !DILexicalBlock(scope: !3052, file: !2, line: 1795, column: 29)
!3052 = distinct !DILexicalBlock(scope: !3045, file: !2, line: 1794, column: 49)
!3053 = !DILocation(line: 1795, column: 29, scope: !3051)
!3054 = !DILocation(line: 1795, column: 29, scope: !3051, atomGroup: 121, atomRank: 2)
!3055 = !DILocation(line: 1795, column: 29, scope: !3051, atomGroup: 121, atomRank: 1)
!3056 = !DILocation(line: 1796, column: 39, scope: !3057, atomGroup: 122, atomRank: 1)
!3057 = distinct !DILexicalBlock(scope: !3051, file: !2, line: 1795, column: 68)
!3058 = !DILocation(line: 1797, column: 29, scope: !3057, atomGroup: 123, atomRank: 1)
!3059 = !DILocation(line: 1800, column: 25, scope: !3060)
!3060 = distinct !DILexicalBlock(scope: !2719, file: !2, line: 1800, column: 25)
!3061 = !DILocation(line: 1800, column: 25, scope: !3060, atomGroup: 126, atomRank: 2)
!3062 = !DILocation(line: 1800, column: 25, scope: !3060, atomGroup: 126, atomRank: 1)
!3063 = !DILocation(line: 1801, column: 35, scope: !3064, atomGroup: 127, atomRank: 1)
!3064 = distinct !DILexicalBlock(scope: !3060, file: !2, line: 1800, column: 51)
!3065 = !DILocation(line: 1802, column: 21, scope: !3064)
!3066 = !DILocation(line: 1803, column: 25, scope: !2718)
!3067 = !DILocation(line: 1803, column: 25, scope: !2718, atomGroup: 128, atomRank: 2)
!3068 = !DILocation(line: 1803, column: 25, scope: !2718, atomGroup: 128, atomRank: 1)
!3069 = !DILocation(line: 1804, column: 29, scope: !2716)
!3070 = !DILocation(line: 1804, column: 41, scope: !2716)
!3071 = !DILocation(line: 1804, column: 39, scope: !2716, atomGroup: 129, atomRank: 2)
!3072 = !DILocation(line: 1804, column: 39, scope: !2716, atomGroup: 129, atomRank: 1)
!3073 = !DILocation(line: 1805, column: 55, scope: !2714, atomGroup: 130, atomRank: 2)
!3074 = !DILocation(line: 0, scope: !2714)
!3075 = !DILocation(line: 1805, column: 108, scope: !2714)
!3076 = !DILocation(line: 1806, column: 25, scope: !2715)
!3077 = !DILocation(line: 1814, column: 21, scope: !2726)
!3078 = !DILocation(line: 1814, column: 21, scope: !2726, atomGroup: 133, atomRank: 2)
!3079 = !DILocation(line: 1814, column: 21, scope: !2726, atomGroup: 133, atomRank: 1)
!3080 = !DILocation(line: 1815, column: 53, scope: !2723)
!3081 = !DILocation(line: 1815, column: 89, scope: !2723)
!3082 = !DILocation(line: 1815, column: 51, scope: !2723, atomGroup: 134, atomRank: 2)
!3083 = !DILocation(line: 0, scope: !2723)
!3084 = !DILocation(line: 1815, column: 151, scope: !2723)
!3085 = !DILocation(line: 1815, column: 25, scope: !2724, atomGroup: 136, atomRank: 2)
!3086 = !DILocation(line: 1815, column: 25, scope: !2724, atomGroup: 136, atomRank: 1)
!3087 = !DILocation(line: 1816, column: 35, scope: !3088, atomGroup: 137, atomRank: 1)
!3088 = distinct !DILexicalBlock(scope: !2724, file: !2, line: 1815, column: 196)
!3089 = !DILocation(line: 1817, column: 21, scope: !3088)
!3090 = !DILocation(line: 1818, column: 25, scope: !3091)
!3091 = distinct !DILexicalBlock(scope: !2725, file: !2, line: 1818, column: 25)
!3092 = !DILocation(line: 1818, column: 51, scope: !3091, atomGroup: 138, atomRank: 2)
!3093 = !DILocation(line: 1818, column: 51, scope: !3091, atomGroup: 138, atomRank: 1)
!3094 = !DILocation(line: 1819, column: 29, scope: !3095)
!3095 = distinct !DILexicalBlock(scope: !3096, file: !2, line: 1819, column: 29)
!3096 = distinct !DILexicalBlock(scope: !3091, file: !2, line: 1818, column: 60)
!3097 = !DILocation(line: 1819, column: 29, scope: !3095, atomGroup: 139, atomRank: 2)
!3098 = !DILocation(line: 1819, column: 29, scope: !3095, atomGroup: 139, atomRank: 1)
!3099 = !DILocation(line: 1820, column: 39, scope: !3100, atomGroup: 140, atomRank: 1)
!3100 = distinct !DILexicalBlock(scope: !3095, file: !2, line: 1819, column: 55)
!3101 = !DILocation(line: 1821, column: 25, scope: !3100)
!3102 = !DILocation(line: 1823, column: 25, scope: !2733)
!3103 = !DILocation(line: 1823, column: 25, scope: !2733, atomGroup: 141, atomRank: 2)
!3104 = !DILocation(line: 1823, column: 25, scope: !2733, atomGroup: 141, atomRank: 1)
!3105 = !DILocation(line: 1824, column: 29, scope: !2731)
!3106 = !DILocation(line: 1824, column: 41, scope: !2731)
!3107 = !DILocation(line: 1824, column: 39, scope: !2731, atomGroup: 142, atomRank: 2)
!3108 = !DILocation(line: 1824, column: 39, scope: !2731, atomGroup: 142, atomRank: 1)
!3109 = !DILocation(line: 1825, column: 55, scope: !2729, atomGroup: 143, atomRank: 2)
!3110 = !DILocation(line: 0, scope: !2729)
!3111 = !DILocation(line: 1825, column: 108, scope: !2729)
!3112 = !DILocation(line: 1826, column: 25, scope: !2730)
!3113 = !DILocation(line: 1829, column: 17, scope: !2699)
!3114 = !DILocation(line: 1830, column: 17, scope: !2699, atomGroup: 145, atomRank: 1)
!3115 = !DILocation(line: 1833, column: 15, scope: !3001, atomGroup: 146, atomRank: 2)
!3116 = !DILocation(line: 1833, column: 15, scope: !3001, atomGroup: 146, atomRank: 1)
!3117 = !DILocation(line: 1834, column: 13, scope: !3118)
!3118 = distinct !DILexicalBlock(scope: !3119, file: !2, line: 1834, column: 13)
!3119 = distinct !DILexicalBlock(scope: !3001, file: !2, line: 1833, column: 21)
!3120 = !DILocation(line: 1834, column: 36, scope: !3118, atomGroup: 147, atomRank: 2)
!3121 = !DILocation(line: 1834, column: 36, scope: !3118, atomGroup: 147, atomRank: 1)
!3122 = !DILocation(line: 1835, column: 13, scope: !3123)
!3123 = distinct !DILexicalBlock(scope: !3118, file: !2, line: 1834, column: 45)
!3124 = !DILocation(line: 1836, column: 9, scope: !3123)
!3125 = !DILocation(line: 1838, column: 1, scope: !2663)
!3126 = !DILocation(line: 1838, column: 1, scope: !2663, atomGroup: 148, atomRank: 1)
!3127 = !DISubprogram(name: "BtlChar_ToggleHeldFlag", scope: !2, file: !2, line: 63, type: !369, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3128 = !DISubprogram(name: "BtlAnim_GetLength", scope: !2, file: !2, line: 41, type: !360, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3129 = !DISubprogram(name: "BtlAtk_GetLaunchAngleBOf", scope: !2, file: !2, line: 98, type: !1991, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3130 = distinct !DISubprogram(name: "BtlAct_Action63", scope: !2, file: !2, line: 1994, type: !108, scopeLine: 1994, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !3131, keyInstructions: true)
!3131 = !{!3132, !3133, !3134, !3140}
!3132 = !DILocalVariable(name: "chr", arg: 1, scope: !3130, file: !2, line: 1994, type: !21)
!3133 = !DILocalVariable(name: "phase", arg: 2, scope: !3130, file: !2, line: 1994, type: !27)
!3134 = !DILocalVariable(name: "__r2l93", scope: !3135, file: !2, line: 2014, type: !27)
!3135 = distinct !DILexicalBlock(scope: !3136, file: !2, line: 2014, column: 14)
!3136 = distinct !DILexicalBlock(scope: !3137, file: !2, line: 2013, column: 185)
!3137 = distinct !DILexicalBlock(scope: !3138, file: !2, line: 2013, column: 13)
!3138 = distinct !DILexicalBlock(scope: !3139, file: !2, line: 2011, column: 21)
!3139 = distinct !DILexicalBlock(scope: !3130, file: !2, line: 2011, column: 9)
!3140 = !DILocalVariable(name: "__r2l94", scope: !3135, file: !2, line: 2014, type: !21)
!3141 = !DILocation(line: 0, scope: !3130)
!3142 = !DILocation(line: 1995, column: 15, scope: !3143, atomGroup: 1, atomRank: 1)
!3143 = distinct !DILexicalBlock(scope: !3130, file: !2, line: 1995, column: 9)
!3144 = !DILocation(line: 1996, column: 9, scope: !3145)
!3145 = distinct !DILexicalBlock(scope: !3143, file: !2, line: 1995, column: 21)
!3146 = !DILocation(line: 1997, column: 9, scope: !3145)
!3147 = !DILocation(line: 0, scope: !560, inlinedAt: !3148)
!3148 = distinct !DILocation(line: 1998, column: 9, scope: !3145)
!3149 = !DILocation(line: 222, column: 16, scope: !560, inlinedAt: !3148, atomGroup: 1, atomRank: 2)
!3150 = !DILocation(line: 224, column: 14, scope: !567, inlinedAt: !3148, atomGroup: 2, atomRank: 2)
!3151 = !DILocation(line: 224, column: 14, scope: !567, inlinedAt: !3148, atomGroup: 2, atomRank: 1)
!3152 = !DILocation(line: 225, column: 9, scope: !570, inlinedAt: !3148)
!3153 = !DILocation(line: 226, column: 5, scope: !570, inlinedAt: !3148)
!3154 = !DILocation(line: 2001, column: 13, scope: !3155)
!3155 = distinct !DILexicalBlock(scope: !3156, file: !2, line: 2001, column: 13)
!3156 = distinct !DILexicalBlock(scope: !3157, file: !2, line: 2000, column: 21)
!3157 = distinct !DILexicalBlock(scope: !3130, file: !2, line: 2000, column: 9)
!3158 = !DILocation(line: 2001, column: 13, scope: !3155, atomGroup: 3, atomRank: 2)
!3159 = !DILocation(line: 2001, column: 13, scope: !3155, atomGroup: 3, atomRank: 1)
!3160 = !DILocation(line: 2002, column: 13, scope: !3161)
!3161 = distinct !DILexicalBlock(scope: !3155, file: !2, line: 2001, column: 186)
!3162 = !DILocation(line: 2003, column: 9, scope: !3161)
!3163 = !DILocation(line: 2004, column: 9, scope: !3156)
!3164 = !DILocation(line: 2005, column: 9, scope: !3156)
!3165 = !DILocation(line: 2006, column: 9, scope: !3156)
!3166 = !DILocation(line: 2007, column: 13, scope: !3167)
!3167 = distinct !DILexicalBlock(scope: !3156, file: !2, line: 2007, column: 13)
!3168 = !DILocation(line: 2007, column: 13, scope: !3167, atomGroup: 4, atomRank: 2)
!3169 = !DILocation(line: 2007, column: 13, scope: !3167, atomGroup: 4, atomRank: 1)
!3170 = !DILocation(line: 2008, column: 13, scope: !3171)
!3171 = distinct !DILexicalBlock(scope: !3167, file: !2, line: 2007, column: 187)
!3172 = !DILocation(line: 2009, column: 9, scope: !3171)
!3173 = !DILocation(line: 2012, column: 9, scope: !3138)
!3174 = !DILocation(line: 2013, column: 13, scope: !3137)
!3175 = !DILocation(line: 2013, column: 168, scope: !3137, atomGroup: 6, atomRank: 2)
!3176 = !DILocation(line: 2013, column: 168, scope: !3137, atomGroup: 6, atomRank: 1)
!3177 = !DILocation(line: 2014, column: 39, scope: !3135, atomGroup: 7, atomRank: 2)
!3178 = !DILocation(line: 0, scope: !3135)
!3179 = !DILocation(line: 2014, column: 219, scope: !3135)
!3180 = !DILocation(line: 2015, column: 9, scope: !3136)
!3181 = !DILocation(line: 2017, column: 1, scope: !3130, atomGroup: 9, atomRank: 1)
!3182 = distinct !DISubprogram(name: "BtlAct_AttackHandler", scope: !2, file: !2, line: 2040, type: !108, scopeLine: 2040, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !3183, keyInstructions: true)
!3183 = !{!3184, !3185, !3186, !3188, !3189, !3190, !3191, !3192, !3193}
!3184 = !DILocalVariable(name: "chr", arg: 1, scope: !3182, file: !2, line: 2040, type: !21)
!3185 = !DILocalVariable(name: "phase", arg: 2, scope: !3182, file: !2, line: 2040, type: !27)
!3186 = !DILocalVariable(name: "atk", scope: !3182, file: !2, line: 2041, type: !3187)
!3187 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !50, size: 32)
!3188 = !DILocalVariable(name: "part", scope: !3182, file: !2, line: 2042, type: !1257)
!3189 = !DILocalVariable(name: "pos", scope: !3182, file: !2, line: 2043, type: !130)
!3190 = !DILocalVariable(name: "cut", scope: !3182, file: !2, line: 2044, type: !27)
!3191 = !DILocalVariable(name: "homing", scope: !3182, file: !2, line: 2045, type: !27)
!3192 = !DILocalVariable(name: "speed", scope: !3182, file: !2, line: 2046, type: !15)
!3193 = !DILocalVariable(name: "accel", scope: !3182, file: !2, line: 2047, type: !15)
!3194 = !DILocation(line: 0, scope: !3182)
!3195 = !DILocation(line: 2041, column: 48, scope: !3182, atomGroup: 1, atomRank: 3)
!3196 = !DILocation(line: 2041, column: 42, scope: !3182, atomGroup: 1, atomRank: 2)
!3197 = !DILocation(line: 2042, column: 34, scope: !3182, atomGroup: 2, atomRank: 3)
!3198 = !DILocation(line: 2042, column: 33, scope: !3182, atomGroup: 2, atomRank: 2)
!3199 = !DILocation(line: 2049, column: 15, scope: !3200, atomGroup: 3, atomRank: 1)
!3200 = distinct !DILexicalBlock(scope: !3182, file: !2, line: 2049, column: 9)
!3201 = !DILocation(line: 2050, column: 9, scope: !3202)
!3202 = distinct !DILexicalBlock(scope: !3200, file: !2, line: 2049, column: 21)
!3203 = !DILocation(line: 2051, column: 199, scope: !3202)
!3204 = !DILocation(line: 2051, column: 194, scope: !3202)
!3205 = !DILocation(line: 2051, column: 9, scope: !3202)
!3206 = !DILocation(line: 2052, column: 9, scope: !3202)
!3207 = !DILocation(line: 2053, column: 15, scope: !3202, atomGroup: 4, atomRank: 2)
!3208 = !DILocation(line: 2054, column: 22, scope: !3202, atomGroup: 5, atomRank: 2)
!3209 = !DILocation(line: 2054, column: 14, scope: !3202)
!3210 = !DILocation(line: 2054, column: 20, scope: !3202, atomGroup: 5, atomRank: 1)
!3211 = !DILocation(line: 0, scope: !560, inlinedAt: !3212)
!3212 = distinct !DILocation(line: 2055, column: 9, scope: !3202)
!3213 = !DILocation(line: 222, column: 16, scope: !560, inlinedAt: !3212, atomGroup: 1, atomRank: 2)
!3214 = !DILocation(line: 224, column: 14, scope: !567, inlinedAt: !3212, atomGroup: 2, atomRank: 2)
!3215 = !DILocation(line: 224, column: 14, scope: !567, inlinedAt: !3212, atomGroup: 2, atomRank: 1)
!3216 = !DILocation(line: 225, column: 9, scope: !570, inlinedAt: !3212)
!3217 = !DILocation(line: 226, column: 5, scope: !570, inlinedAt: !3212)
!3218 = !DILocation(line: 2056, column: 18, scope: !3219)
!3219 = distinct !DILexicalBlock(scope: !3202, file: !2, line: 2056, column: 13)
!3220 = !DILocation(line: 2056, column: 24, scope: !3219)
!3221 = !DILocation(line: 2056, column: 24, scope: !3219, atomGroup: 6, atomRank: 2)
!3222 = !DILocation(line: 2056, column: 24, scope: !3219, atomGroup: 6, atomRank: 1)
!3223 = !DILocation(line: 2057, column: 13, scope: !3224)
!3224 = distinct !DILexicalBlock(scope: !3219, file: !2, line: 2056, column: 32)
!3225 = !DILocation(line: 2058, column: 9, scope: !3224)
!3226 = !DILocation(line: 2059, column: 18, scope: !3227)
!3227 = distinct !DILexicalBlock(scope: !3202, file: !2, line: 2059, column: 13)
!3228 = !DILocation(line: 2059, column: 22, scope: !3227, atomGroup: 7, atomRank: 2)
!3229 = !DILocation(line: 2059, column: 22, scope: !3227, atomGroup: 7, atomRank: 1)
!3230 = !DILocation(line: 2061, column: 36, scope: !3231)
!3231 = distinct !DILexicalBlock(scope: !3232, file: !2, line: 2061, column: 17)
!3232 = distinct !DILexicalBlock(scope: !3227, file: !2, line: 2059, column: 28)
!3233 = !DILocation(line: 2061, column: 18, scope: !3231)
!3234 = !DILocation(line: 2061, column: 18, scope: !3231, atomGroup: 9, atomRank: 2)
!3235 = !DILocation(line: 2061, column: 194, scope: !3231, atomGroup: 9, atomRank: 1)
!3236 = !DILocation(line: 2061, column: 202, scope: !3231)
!3237 = !DILocation(line: 2061, column: 216, scope: !3231)
!3238 = !DILocation(line: 2061, column: 214, scope: !3231, atomGroup: 10, atomRank: 2)
!3239 = !DILocation(line: 2061, column: 194, scope: !3231, atomGroup: 10, atomRank: 1)
!3240 = !DILocation(line: 2065, column: 222, scope: !3241)
!3241 = distinct !DILexicalBlock(scope: !3242, file: !2, line: 2064, column: 22)
!3242 = distinct !DILexicalBlock(scope: !3232, file: !2, line: 2064, column: 17)
!3243 = !DILocation(line: 2065, column: 217, scope: !3241)
!3244 = !DILocation(line: 2065, column: 17, scope: !3241)
!3245 = !DILocation(line: 2066, column: 17, scope: !3241)
!3246 = !DILocation(line: 2067, column: 13, scope: !3241)
!3247 = !DILocation(line: 2069, column: 22, scope: !3202)
!3248 = !DILocation(line: 2069, column: 22, scope: !3202, atomGroup: 13, atomRank: 3)
!3249 = !DILocation(line: 2069, column: 9, scope: !3202, atomGroup: 13, atomRank: 1)
!3250 = !DILocation(line: 2073, column: 17, scope: !3251)
!3251 = distinct !DILexicalBlock(scope: !3202, file: !2, line: 2069, column: 29)
!3252 = !DILocation(line: 2074, column: 17, scope: !3251, atomGroup: 14, atomRank: 1)
!3253 = !DILocation(line: 2078, column: 14, scope: !3254)
!3254 = distinct !DILexicalBlock(scope: !3255, file: !2, line: 2077, column: 21)
!3255 = distinct !DILexicalBlock(scope: !3182, file: !2, line: 2077, column: 9)
!3256 = !DILocation(line: 2078, column: 21, scope: !3254, atomGroup: 16, atomRank: 1)
!3257 = !DILocation(line: 2079, column: 13, scope: !3258)
!3258 = distinct !DILexicalBlock(scope: !3254, file: !2, line: 2079, column: 13)
!3259 = !DILocation(line: 2079, column: 26, scope: !3258)
!3260 = !DILocation(line: 2079, column: 21, scope: !3258)
!3261 = !DILocation(line: 2079, column: 32, scope: !3258)
!3262 = !DILocation(line: 2079, column: 19, scope: !3258, atomGroup: 17, atomRank: 2)
!3263 = !DILocation(line: 2079, column: 19, scope: !3258, atomGroup: 17, atomRank: 1)
!3264 = !DILocation(line: 2080, column: 187, scope: !3265)
!3265 = distinct !DILexicalBlock(scope: !3258, file: !2, line: 2079, column: 37)
!3266 = !DILocation(line: 2080, column: 192, scope: !3265)
!3267 = !DILocation(line: 2080, column: 13, scope: !3265)
!3268 = !DILocation(line: 2081, column: 248, scope: !3269)
!3269 = distinct !DILexicalBlock(scope: !3265, file: !2, line: 2081, column: 17)
!3270 = !DILocation(line: 2081, column: 236, scope: !3269)
!3271 = !DILocation(line: 2081, column: 17, scope: !3269)
!3272 = !DILocation(line: 2081, column: 17, scope: !3269, atomGroup: 18, atomRank: 2)
!3273 = !DILocation(line: 2081, column: 17, scope: !3269, atomGroup: 18, atomRank: 1)
!3274 = !DILocation(line: 2082, column: 24, scope: !3275)
!3275 = distinct !DILexicalBlock(scope: !3269, file: !2, line: 2081, column: 272)
!3276 = !DILocation(line: 2082, column: 24, scope: !3275, atomGroup: 19, atomRank: 2)
!3277 = !DILocation(line: 2082, column: 24, scope: !3275, atomGroup: 19, atomRank: 1)
!3278 = !DILocation(line: 2083, column: 13, scope: !3275)
!3279 = !DILocation(line: 2084, column: 20, scope: !3280)
!3280 = distinct !DILexicalBlock(scope: !3258, file: !2, line: 2084, column: 20)
!3281 = !DILocation(line: 2084, column: 20, scope: !3280, atomGroup: 20, atomRank: 2)
!3282 = !DILocation(line: 2084, column: 20, scope: !3280, atomGroup: 20, atomRank: 1)
!3283 = !DILocation(line: 0, scope: !789, inlinedAt: !3284)
!3284 = distinct !DILocation(line: 2085, column: 13, scope: !3285)
!3285 = distinct !DILexicalBlock(scope: !3280, file: !2, line: 2084, column: 193)
!3286 = !DILocation(line: 314, column: 9, scope: !796, inlinedAt: !3284)
!3287 = !DILocation(line: 314, column: 9, scope: !796, inlinedAt: !3284, atomGroup: 2, atomRank: 2)
!3288 = !DILocation(line: 314, column: 9, scope: !796, inlinedAt: !3284, atomGroup: 2, atomRank: 1)
!3289 = !DILocation(line: 315, column: 18, scope: !800, inlinedAt: !3284)
!3290 = !DILocation(line: 315, column: 24, scope: !800, inlinedAt: !3284)
!3291 = !DILocation(line: 315, column: 24, scope: !800, inlinedAt: !3284, atomGroup: 3, atomRank: 2)
!3292 = !DILocation(line: 315, column: 24, scope: !800, inlinedAt: !3284, atomGroup: 3, atomRank: 1)
!3293 = !DILocation(line: 319, column: 5, scope: !789, inlinedAt: !3284)
!3294 = !DILocation(line: 2086, column: 9, scope: !3285)
!3295 = !DILocation(line: 2087, column: 18, scope: !3296)
!3296 = distinct !DILexicalBlock(scope: !3254, file: !2, line: 2087, column: 13)
!3297 = !DILocation(line: 2087, column: 24, scope: !3296, atomGroup: 21, atomRank: 2)
!3298 = !DILocation(line: 2096, column: 13, scope: !3299)
!3299 = distinct !DILexicalBlock(scope: !3254, file: !2, line: 2096, column: 13)
!3300 = !DILocation(line: 2096, column: 13, scope: !3299, atomGroup: 28, atomRank: 2)
!3301 = !DILocation(line: 2096, column: 13, scope: !3299, atomGroup: 28, atomRank: 1)
!3302 = !DILocation(line: 2098, column: 13, scope: !3303)
!3303 = distinct !DILexicalBlock(scope: !3299, file: !2, line: 2096, column: 187)
!3304 = !DILocation(line: 2098, column: 209, scope: !3303)
!3305 = !DILocation(line: 2098, column: 215, scope: !3303, atomGroup: 30, atomRank: 1)
!3306 = !DILocation(line: 2099, column: 9, scope: !3303)
!3307 = !DILocation(line: 0, scope: !3254)
!3308 = !DILocation(line: 2100, column: 13, scope: !3309)
!3309 = distinct !DILexicalBlock(scope: !3254, file: !2, line: 2100, column: 13)
!3310 = !DILocation(line: 2100, column: 13, scope: !3309, atomGroup: 31, atomRank: 2)
!3311 = !DILocation(line: 2100, column: 186, scope: !3309, atomGroup: 31, atomRank: 1)
!3312 = !DILocation(line: 2100, column: 189, scope: !3309)
!3313 = !DILocation(line: 2100, column: 189, scope: !3309, atomGroup: 32, atomRank: 2)
!3314 = !DILocation(line: 2100, column: 186, scope: !3309, atomGroup: 32, atomRank: 1)
!3315 = !DILocation(line: 2104, column: 17, scope: !3316)
!3316 = distinct !DILexicalBlock(scope: !3317, file: !2, line: 2104, column: 17)
!3317 = distinct !DILexicalBlock(scope: !3309, file: !2, line: 2100, column: 363)
!3318 = !DILocation(line: 2104, column: 17, scope: !3316, atomGroup: 36, atomRank: 2)
!3319 = !DILocation(line: 2104, column: 17, scope: !3316, atomGroup: 36, atomRank: 1)
!3320 = !DILocation(line: 2105, column: 17, scope: !3321)
!3321 = distinct !DILexicalBlock(scope: !3316, file: !2, line: 2104, column: 189)
!3322 = !DILocation(line: 2105, column: 213, scope: !3321)
!3323 = !DILocation(line: 2105, column: 219, scope: !3321, atomGroup: 37, atomRank: 1)
!3324 = !DILocation(line: 2106, column: 13, scope: !3321)
!3325 = !DILocation(line: 2108, column: 13, scope: !3326, atomGroup: 38, atomRank: 1)
!3326 = distinct !DILexicalBlock(scope: !3254, file: !2, line: 2108, column: 13)
!3327 = !DILocation(line: 2109, column: 13, scope: !3328)
!3328 = distinct !DILexicalBlock(scope: !3326, file: !2, line: 2108, column: 21)
!3329 = !DILocation(line: 2110, column: 9, scope: !3328)
!3330 = !DILocation(line: 2111, column: 13, scope: !3331)
!3331 = distinct !DILexicalBlock(scope: !3326, file: !2, line: 2110, column: 16)
!3332 = !DILocation(line: 2113, column: 9, scope: !3254)
!3333 = !DILocation(line: 2114, column: 9, scope: !3254)
!3334 = !DILocation(line: 2115, column: 9, scope: !3254)
!3335 = !DILocation(line: 2116, column: 9, scope: !3254)
!3336 = !DILocation(line: 2117, column: 18, scope: !3337)
!3337 = distinct !DILexicalBlock(scope: !3254, file: !2, line: 2117, column: 13)
!3338 = !DILocation(line: 2117, column: 24, scope: !3337)
!3339 = !DILocation(line: 2117, column: 24, scope: !3337, atomGroup: 39, atomRank: 2)
!3340 = !DILocation(line: 2117, column: 24, scope: !3337, atomGroup: 39, atomRank: 1)
!3341 = !DILocation(line: 2118, column: 17, scope: !3342)
!3342 = distinct !DILexicalBlock(scope: !3343, file: !2, line: 2118, column: 17)
!3343 = distinct !DILexicalBlock(scope: !3337, file: !2, line: 2117, column: 32)
!3344 = !DILocation(line: 2118, column: 17, scope: !3342, atomGroup: 40, atomRank: 2)
!3345 = !DILocation(line: 2118, column: 17, scope: !3342, atomGroup: 40, atomRank: 1)
!3346 = !DILocation(line: 2119, column: 26, scope: !3347)
!3347 = distinct !DILexicalBlock(scope: !3348, file: !2, line: 2119, column: 21)
!3348 = distinct !DILexicalBlock(scope: !3342, file: !2, line: 2118, column: 50)
!3349 = !DILocation(line: 2119, column: 30, scope: !3347, atomGroup: 41, atomRank: 2)
!3350 = !DILocation(line: 2119, column: 30, scope: !3347, atomGroup: 41, atomRank: 1)
!3351 = !DILocation(line: 2120, column: 21, scope: !3352)
!3352 = distinct !DILexicalBlock(scope: !3347, file: !2, line: 2119, column: 36)
!3353 = !DILocation(line: 2121, column: 17, scope: !3352)
!3354 = !DILocation(line: 2126, column: 9, scope: !3355)
!3355 = distinct !DILexicalBlock(scope: !3356, file: !2, line: 2125, column: 21)
!3356 = distinct !DILexicalBlock(scope: !3182, file: !2, line: 2125, column: 9)
!3357 = !DILocation(line: 2127, column: 5, scope: !3355)
!3358 = !DILocation(line: 2128, column: 1, scope: !3182, atomGroup: 43, atomRank: 1)
!3359 = !DISubprogram(name: "BtlAct_LatchAttack", scope: !2, file: !2, line: 1959, type: !105, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3360 = !DISubprogram(name: "BtlAct_IsAttackId", scope: !2, file: !2, line: 1958, type: !632, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3361 = !DISubprogram(name: "BtlOpp_GetSeenUnk964", scope: !2, file: !2, line: 1944, type: !125, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3362 = !DISubprogram(name: "BtlChar_IsFlagRaised", scope: !2, file: !2, line: 1896, type: !108, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3363 = distinct !DISubprogram(name: "BtlAct_Action67to69", scope: !2, file: !2, line: 2134, type: !108, scopeLine: 2134, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !3364, keyInstructions: true)
!3364 = !{!3365, !3366, !3367, !3371, !3372, !3379, !3381, !3382, !3383, !3385, !3387, !3388}
!3365 = !DILocalVariable(name: "chr", arg: 1, scope: !3363, file: !2, line: 2134, type: !21)
!3366 = !DILocalVariable(name: "phase", arg: 2, scope: !3363, file: !2, line: 2134, type: !27)
!3367 = !DILocalVariable(name: "__r2l95", scope: !3368, file: !2, line: 2140, type: !27)
!3368 = distinct !DILexicalBlock(scope: !3369, file: !2, line: 2140, column: 10)
!3369 = distinct !DILexicalBlock(scope: !3370, file: !2, line: 2139, column: 21)
!3370 = distinct !DILexicalBlock(scope: !3363, file: !2, line: 2139, column: 9)
!3371 = !DILocalVariable(name: "__r2l96", scope: !3368, file: !2, line: 2140, type: !21)
!3372 = !DILocalVariable(name: "__r2l215", scope: !3373, file: !2, line: 2165, type: !27)
!3373 = distinct !DILexicalBlock(scope: !3374, file: !2, line: 2165, column: 22)
!3374 = distinct !DILexicalBlock(scope: !3375, file: !2, line: 2162, column: 173)
!3375 = distinct !DILexicalBlock(scope: !3376, file: !2, line: 2161, column: 187)
!3376 = distinct !DILexicalBlock(scope: !3377, file: !2, line: 2161, column: 13)
!3377 = distinct !DILexicalBlock(scope: !3378, file: !2, line: 2160, column: 21)
!3378 = distinct !DILexicalBlock(scope: !3363, file: !2, line: 2160, column: 9)
!3379 = !DILocalVariable(name: "__r2l97", scope: !3380, file: !2, line: 2165, type: !27)
!3380 = distinct !DILexicalBlock(scope: !3373, file: !2, line: 2165, column: 49)
!3381 = !DILocalVariable(name: "__r2l98", scope: !3380, file: !2, line: 2165, type: !21)
!3382 = !DILocalVariable(name: "__r2l216", scope: !3373, file: !2, line: 2165, type: !21)
!3383 = !DILocalVariable(name: "__r2l217", scope: !3384, file: !2, line: 2168, type: !27)
!3384 = distinct !DILexicalBlock(scope: !3374, file: !2, line: 2168, column: 22)
!3385 = !DILocalVariable(name: "__r2l99", scope: !3386, file: !2, line: 2168, type: !27)
!3386 = distinct !DILexicalBlock(scope: !3384, file: !2, line: 2168, column: 49)
!3387 = !DILocalVariable(name: "__r2l100", scope: !3386, file: !2, line: 2168, type: !21)
!3388 = !DILocalVariable(name: "__r2l218", scope: !3384, file: !2, line: 2168, type: !21)
!3389 = !DILocation(line: 0, scope: !3363)
!3390 = !DILocation(line: 2135, column: 15, scope: !3391, atomGroup: 1, atomRank: 1)
!3391 = distinct !DILexicalBlock(scope: !3363, file: !2, line: 2135, column: 9)
!3392 = !DILocation(line: 2136, column: 9, scope: !3393)
!3393 = distinct !DILexicalBlock(scope: !3391, file: !2, line: 2135, column: 21)
!3394 = !DILocation(line: 2137, column: 9, scope: !3393)
!3395 = !DILocation(line: 2139, column: 15, scope: !3370, atomGroup: 2, atomRank: 1)
!3396 = !DILocation(line: 2140, column: 35, scope: !3368, atomGroup: 3, atomRank: 2)
!3397 = !DILocation(line: 0, scope: !3368)
!3398 = !DILocation(line: 2140, column: 93, scope: !3368)
!3399 = !DILocation(line: 2141, column: 13, scope: !3400)
!3400 = distinct !DILexicalBlock(scope: !3369, file: !2, line: 2141, column: 13)
!3401 = !DILocation(line: 2141, column: 13, scope: !3400, atomGroup: 5, atomRank: 2)
!3402 = !DILocation(line: 2141, column: 13, scope: !3400, atomGroup: 5, atomRank: 1)
!3403 = !DILocation(line: 2142, column: 17, scope: !3404)
!3404 = distinct !DILexicalBlock(scope: !3405, file: !2, line: 2142, column: 17)
!3405 = distinct !DILexicalBlock(scope: !3400, file: !2, line: 2141, column: 186)
!3406 = !DILocation(line: 2142, column: 17, scope: !3404, atomGroup: 6, atomRank: 2)
!3407 = !DILocation(line: 2142, column: 17, scope: !3404, atomGroup: 6, atomRank: 1)
!3408 = !DILocation(line: 2143, column: 17, scope: !3409)
!3409 = distinct !DILexicalBlock(scope: !3404, file: !2, line: 2142, column: 43)
!3410 = !DILocation(line: 2144, column: 13, scope: !3409)
!3411 = !DILocation(line: 2145, column: 17, scope: !3412)
!3412 = distinct !DILexicalBlock(scope: !3405, file: !2, line: 2145, column: 17)
!3413 = !DILocation(line: 2145, column: 17, scope: !3412, atomGroup: 7, atomRank: 2)
!3414 = !DILocation(line: 2145, column: 17, scope: !3412, atomGroup: 7, atomRank: 1)
!3415 = !DILocation(line: 2146, column: 17, scope: !3416)
!3416 = distinct !DILexicalBlock(scope: !3412, file: !2, line: 2145, column: 218)
!3417 = !DILocation(line: 2147, column: 13, scope: !3416)
!3418 = !DILocation(line: 2149, column: 9, scope: !3369)
!3419 = !DILocation(line: 2150, column: 9, scope: !3369)
!3420 = !DILocation(line: 2151, column: 9, scope: !3369)
!3421 = !DILocation(line: 2152, column: 9, scope: !3369)
!3422 = !DILocation(line: 2153, column: 13, scope: !3423)
!3423 = distinct !DILexicalBlock(scope: !3369, file: !2, line: 2153, column: 13)
!3424 = !DILocation(line: 2153, column: 13, scope: !3423, atomGroup: 8, atomRank: 2)
!3425 = !DILocation(line: 2153, column: 13, scope: !3423, atomGroup: 8, atomRank: 1)
!3426 = !DILocation(line: 2154, column: 13, scope: !3427)
!3427 = distinct !DILexicalBlock(scope: !3423, file: !2, line: 2153, column: 187)
!3428 = !DILocation(line: 2155, column: 9, scope: !3427)
!3429 = !DILocation(line: 2156, column: 13, scope: !3430)
!3430 = distinct !DILexicalBlock(scope: !3369, file: !2, line: 2156, column: 13)
!3431 = !DILocation(line: 2156, column: 164, scope: !3430, atomGroup: 9, atomRank: 2)
!3432 = !DILocation(line: 2156, column: 172, scope: !3430, atomGroup: 9, atomRank: 1)
!3433 = !DILocation(line: 2156, column: 180, scope: !3430)
!3434 = !DILocation(line: 2156, column: 192, scope: !3430, atomGroup: 10, atomRank: 2)
!3435 = !DILocation(line: 2156, column: 172, scope: !3430, atomGroup: 10, atomRank: 1)
!3436 = !DILocation(line: 2157, column: 13, scope: !3437)
!3437 = distinct !DILexicalBlock(scope: !3430, file: !2, line: 2156, column: 198)
!3438 = !DILocation(line: 2158, column: 9, scope: !3437)
!3439 = !DILocation(line: 2161, column: 13, scope: !3376)
!3440 = !DILocation(line: 2161, column: 13, scope: !3376, atomGroup: 12, atomRank: 2)
!3441 = !DILocation(line: 2161, column: 13, scope: !3376, atomGroup: 12, atomRank: 1)
!3442 = !DILocation(line: 2162, column: 21, scope: !3375, atomGroup: 13, atomRank: 2)
!3443 = !DILocation(line: 2162, column: 13, scope: !3375, atomGroup: 13, atomRank: 1)
!3444 = !DILocation(line: 2165, column: 74, scope: !3380, atomGroup: 15, atomRank: 2)
!3445 = !DILocation(line: 0, scope: !3380)
!3446 = !DILocation(line: 2165, column: 131, scope: !3380, atomGroup: 14, atomRank: 2)
!3447 = !DILocation(line: 0, scope: !3373)
!3448 = !DILocation(line: 2165, column: 207, scope: !3373)
!3449 = !DILocation(line: 2166, column: 21, scope: !3374, atomGroup: 18, atomRank: 1)
!3450 = !DILocation(line: 2168, column: 74, scope: !3386, atomGroup: 20, atomRank: 2)
!3451 = !DILocation(line: 0, scope: !3386)
!3452 = !DILocation(line: 2168, column: 132, scope: !3386, atomGroup: 19, atomRank: 2)
!3453 = !DILocation(line: 0, scope: !3384)
!3454 = !DILocation(line: 2168, column: 209, scope: !3384)
!3455 = !DILocation(line: 2169, column: 21, scope: !3374, atomGroup: 23, atomRank: 1)
!3456 = !DILocation(line: 2173, column: 1, scope: !3363, atomGroup: 24, atomRank: 1)
!3457 = !DISubprogram(name: "BtlParam_GetKiDrain67", scope: !2, file: !2, line: 1974, type: !125, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3458 = !DISubprogram(name: "BtlMember_IsKiEmpty", scope: !2, file: !2, line: 1937, type: !125, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3459 = !DISubprogram(name: "BtlParam_GetUnk88", scope: !2, file: !2, line: 1973, type: !108, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3460 = !DISubprogram(name: "BtlAct_GetChainAction", scope: !2, file: !2, line: 1971, type: !108, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3461 = distinct !DISubprogram(name: "BtlAct_Action6A", scope: !2, file: !2, line: 2177, type: !108, scopeLine: 2177, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !3462, keyInstructions: true)
!3462 = !{!3463, !3464, !3465, !3473}
!3463 = !DILocalVariable(name: "chr", arg: 1, scope: !3461, file: !2, line: 2177, type: !21)
!3464 = !DILocalVariable(name: "phase", arg: 2, scope: !3461, file: !2, line: 2177, type: !27)
!3465 = !DILocalVariable(name: "__r2l101", scope: !3466, file: !2, line: 2198, type: !27)
!3466 = distinct !DILexicalBlock(scope: !3467, file: !2, line: 2198, column: 18)
!3467 = distinct !DILexicalBlock(scope: !3468, file: !2, line: 2197, column: 189)
!3468 = distinct !DILexicalBlock(scope: !3469, file: !2, line: 2197, column: 17)
!3469 = distinct !DILexicalBlock(scope: !3470, file: !2, line: 2195, column: 187)
!3470 = distinct !DILexicalBlock(scope: !3471, file: !2, line: 2195, column: 13)
!3471 = distinct !DILexicalBlock(scope: !3472, file: !2, line: 2194, column: 21)
!3472 = distinct !DILexicalBlock(scope: !3461, file: !2, line: 2194, column: 9)
!3473 = !DILocalVariable(name: "__r2l102", scope: !3466, file: !2, line: 2198, type: !21)
!3474 = !DILocation(line: 0, scope: !3461)
!3475 = !DILocation(line: 2178, column: 15, scope: !3476, atomGroup: 1, atomRank: 1)
!3476 = distinct !DILexicalBlock(scope: !3461, file: !2, line: 2178, column: 9)
!3477 = !DILocation(line: 2179, column: 9, scope: !3478)
!3478 = distinct !DILexicalBlock(scope: !3476, file: !2, line: 2178, column: 21)
!3479 = !DILocation(line: 2180, column: 9, scope: !3478)
!3480 = !DILocation(line: 2180, column: 205, scope: !3478)
!3481 = !DILocation(line: 2180, column: 211, scope: !3478, atomGroup: 2, atomRank: 1)
!3482 = !DILocation(line: 2182, column: 15, scope: !3483, atomGroup: 3, atomRank: 1)
!3483 = distinct !DILexicalBlock(scope: !3461, file: !2, line: 2182, column: 9)
!3484 = !DILocation(line: 2183, column: 13, scope: !3485)
!3485 = distinct !DILexicalBlock(scope: !3486, file: !2, line: 2183, column: 13)
!3486 = distinct !DILexicalBlock(scope: !3483, file: !2, line: 2182, column: 21)
!3487 = !DILocation(line: 2183, column: 13, scope: !3485, atomGroup: 4, atomRank: 2)
!3488 = !DILocation(line: 2183, column: 13, scope: !3485, atomGroup: 4, atomRank: 1)
!3489 = !DILocation(line: 2184, column: 13, scope: !3490)
!3490 = distinct !DILexicalBlock(scope: !3485, file: !2, line: 2183, column: 186)
!3491 = !DILocation(line: 2185, column: 9, scope: !3490)
!3492 = !DILocation(line: 2186, column: 14, scope: !3486)
!3493 = !DILocation(line: 2186, column: 21, scope: !3486, atomGroup: 5, atomRank: 1)
!3494 = !DILocation(line: 2187, column: 9, scope: !3486)
!3495 = !DILocation(line: 2188, column: 9, scope: !3486)
!3496 = !DILocation(line: 2189, column: 9, scope: !3486)
!3497 = !DILocation(line: 2190, column: 13, scope: !3498)
!3498 = distinct !DILexicalBlock(scope: !3486, file: !2, line: 2190, column: 13)
!3499 = !DILocation(line: 2190, column: 13, scope: !3498, atomGroup: 6, atomRank: 2)
!3500 = !DILocation(line: 2190, column: 13, scope: !3498, atomGroup: 6, atomRank: 1)
!3501 = !DILocation(line: 2191, column: 13, scope: !3502)
!3502 = distinct !DILexicalBlock(scope: !3498, file: !2, line: 2190, column: 187)
!3503 = !DILocation(line: 2192, column: 9, scope: !3502)
!3504 = !DILocation(line: 2195, column: 13, scope: !3470)
!3505 = !DILocation(line: 2195, column: 13, scope: !3470, atomGroup: 8, atomRank: 2)
!3506 = !DILocation(line: 2195, column: 13, scope: !3470, atomGroup: 8, atomRank: 1)
!3507 = !DILocation(line: 2196, column: 13, scope: !3469)
!3508 = !DILocation(line: 2197, column: 17, scope: !3468)
!3509 = !DILocation(line: 2197, column: 172, scope: !3468, atomGroup: 9, atomRank: 2)
!3510 = !DILocation(line: 2197, column: 172, scope: !3468, atomGroup: 9, atomRank: 1)
!3511 = !DILocation(line: 2198, column: 44, scope: !3466, atomGroup: 10, atomRank: 2)
!3512 = !DILocation(line: 0, scope: !3466)
!3513 = !DILocation(line: 2198, column: 225, scope: !3466)
!3514 = !DILocation(line: 2199, column: 13, scope: !3467)
!3515 = !DILocation(line: 2202, column: 1, scope: !3461, atomGroup: 12, atomRank: 1)
!3516 = distinct !DISubprogram(name: "BtlAct_AttackDashHandler", scope: !2, file: !2, line: 2217, type: !111, scopeLine: 2217, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !3517, keyInstructions: true)
!3517 = !{!3518, !3519, !3520, !3521, !3522, !3523, !3524, !3525, !3526, !3527, !3531, !3532, !3536, !3538, !3539, !3540}
!3518 = !DILocalVariable(name: "chr", arg: 1, scope: !3516, file: !2, line: 2217, type: !21)
!3519 = !DILocalVariable(name: "phase", arg: 2, scope: !3516, file: !2, line: 2217, type: !27)
!3520 = !DILocalVariable(name: "atk", scope: !3516, file: !2, line: 2218, type: !3187)
!3521 = !DILocalVariable(name: "frames", scope: !3516, file: !2, line: 2219, type: !1257)
!3522 = !DILocalVariable(name: "lean", scope: !3516, file: !2, line: 2220, type: !15)
!3523 = !DILocalVariable(name: "accel", scope: !3516, file: !2, line: 2221, type: !15)
!3524 = !DILocalVariable(name: "speed", scope: !3516, file: !2, line: 2222, type: !15)
!3525 = !DILocalVariable(name: "pitch", scope: !3516, file: !2, line: 2223, type: !15)
!3526 = !DILocalVariable(name: "end", scope: !3516, file: !2, line: 2224, type: !27)
!3527 = !DILocalVariable(name: "__r2l103", scope: !3528, file: !2, line: 2231, type: !27)
!3528 = distinct !DILexicalBlock(scope: !3529, file: !2, line: 2231, column: 10)
!3529 = distinct !DILexicalBlock(scope: !3530, file: !2, line: 2226, column: 21)
!3530 = distinct !DILexicalBlock(scope: !3516, file: !2, line: 2226, column: 9)
!3531 = !DILocalVariable(name: "__r2l104", scope: !3528, file: !2, line: 2231, type: !21)
!3532 = !DILocalVariable(name: "__r2l219", scope: !3533, file: !2, line: 2273, type: !15)
!3533 = distinct !DILexicalBlock(scope: !3534, file: !2, line: 2273, column: 10)
!3534 = distinct !DILexicalBlock(scope: !3535, file: !2, line: 2247, column: 21)
!3535 = distinct !DILexicalBlock(scope: !3516, file: !2, line: 2247, column: 9)
!3536 = !DILocalVariable(name: "__r2l105", scope: !3537, file: !2, line: 2273, type: !17)
!3537 = distinct !DILexicalBlock(scope: !3533, file: !2, line: 2273, column: 37)
!3538 = !DILocalVariable(name: "__r2l106", scope: !3537, file: !2, line: 2273, type: !17)
!3539 = !DILocalVariable(name: "__r2l107", scope: !3537, file: !2, line: 2273, type: !15)
!3540 = !DILocalVariable(name: "__r2l220", scope: !3533, file: !2, line: 2273, type: !21)
!3541 = !DILocation(line: 0, scope: !3516)
!3542 = !DILocation(line: 2218, column: 48, scope: !3516, atomGroup: 1, atomRank: 3)
!3543 = !DILocation(line: 2218, column: 42, scope: !3516, atomGroup: 1, atomRank: 2)
!3544 = !DILocation(line: 2219, column: 36, scope: !3516, atomGroup: 2, atomRank: 3)
!3545 = !DILocation(line: 2219, column: 35, scope: !3516, atomGroup: 2, atomRank: 2)
!3546 = !DILocation(line: 2226, column: 15, scope: !3530, atomGroup: 3, atomRank: 1)
!3547 = !DILocation(line: 2227, column: 9, scope: !3529)
!3548 = !DILocation(line: 2228, column: 9, scope: !3529)
!3549 = !DILocation(line: 0, scope: !560, inlinedAt: !3550)
!3550 = distinct !DILocation(line: 2229, column: 9, scope: !3529)
!3551 = !DILocation(line: 222, column: 16, scope: !560, inlinedAt: !3550, atomGroup: 1, atomRank: 2)
!3552 = !DILocation(line: 224, column: 14, scope: !567, inlinedAt: !3550, atomGroup: 2, atomRank: 2)
!3553 = !DILocation(line: 224, column: 14, scope: !567, inlinedAt: !3550, atomGroup: 2, atomRank: 1)
!3554 = !DILocation(line: 225, column: 9, scope: !570, inlinedAt: !3550)
!3555 = !DILocation(line: 226, column: 5, scope: !570, inlinedAt: !3550)
!3556 = !DILocation(line: 2230, column: 9, scope: !3529)
!3557 = !DILocation(line: 2231, column: 36, scope: !3528, atomGroup: 4, atomRank: 2)
!3558 = !DILocation(line: 0, scope: !3528)
!3559 = !DILocation(line: 2231, column: 227, scope: !3528)
!3560 = !DILocation(line: 2232, column: 9, scope: !3529)
!3561 = !DILocation(line: 2233, column: 18, scope: !3562)
!3562 = distinct !DILexicalBlock(scope: !3529, file: !2, line: 2233, column: 13)
!3563 = !DILocation(line: 2233, column: 24, scope: !3562)
!3564 = !DILocation(line: 2233, column: 24, scope: !3562, atomGroup: 6, atomRank: 2)
!3565 = !DILocation(line: 2233, column: 24, scope: !3562, atomGroup: 6, atomRank: 1)
!3566 = !DILocation(line: 2234, column: 13, scope: !3567)
!3567 = distinct !DILexicalBlock(scope: !3562, file: !2, line: 2233, column: 32)
!3568 = !DILocation(line: 2235, column: 9, scope: !3567)
!3569 = !DILocation(line: 2236, column: 18, scope: !3570)
!3570 = distinct !DILexicalBlock(scope: !3529, file: !2, line: 2236, column: 13)
!3571 = !DILocation(line: 2236, column: 22, scope: !3570, atomGroup: 7, atomRank: 2)
!3572 = !DILocation(line: 2236, column: 22, scope: !3570, atomGroup: 7, atomRank: 1)
!3573 = !DILocation(line: 2236, column: 13, scope: !3570)
!3574 = !DILocation(line: 2237, column: 13, scope: !3575)
!3575 = distinct !DILexicalBlock(scope: !3570, file: !2, line: 2236, column: 28)
!3576 = !DILocation(line: 2238, column: 9, scope: !3575)
!3577 = !DILocation(line: 2239, column: 22, scope: !3529)
!3578 = !DILocation(line: 2239, column: 22, scope: !3529, atomGroup: 8, atomRank: 3)
!3579 = !DILocation(line: 2239, column: 9, scope: !3529, atomGroup: 8, atomRank: 1)
!3580 = !DILocation(line: 2243, column: 17, scope: !3581)
!3581 = distinct !DILexicalBlock(scope: !3529, file: !2, line: 2239, column: 29)
!3582 = !DILocation(line: 2244, column: 17, scope: !3581, atomGroup: 9, atomRank: 1)
!3583 = !DILocation(line: 2251, column: 17, scope: !3534, atomGroup: 14, atomRank: 2)
!3584 = !DILocation(line: 2251, column: 9, scope: !3534, atomGroup: 14, atomRank: 1)
!3585 = !DILocation(line: 2253, column: 17, scope: !3586)
!3586 = distinct !DILexicalBlock(scope: !3534, file: !2, line: 2251, column: 161)
!3587 = !DILocation(line: 2254, column: 30, scope: !3586)
!3588 = !DILocation(line: 2254, column: 30, scope: !3586, atomGroup: 15, atomRank: 2)
!3589 = !DILocation(line: 2257, column: 17, scope: !3586)
!3590 = !DILocation(line: 2258, column: 17, scope: !3586, atomGroup: 18, atomRank: 1)
!3591 = !DILocation(line: 2260, column: 17, scope: !3586)
!3592 = !DILocation(line: 2261, column: 21, scope: !3593)
!3593 = distinct !DILexicalBlock(scope: !3586, file: !2, line: 2261, column: 21)
!3594 = !DILocation(line: 2261, column: 21, scope: !3593, atomGroup: 19, atomRank: 2)
!3595 = !DILocation(line: 2261, column: 21, scope: !3593, atomGroup: 19, atomRank: 1)
!3596 = !DILocation(line: 0, scope: !789, inlinedAt: !3597)
!3597 = distinct !DILocation(line: 2262, column: 21, scope: !3598)
!3598 = distinct !DILexicalBlock(scope: !3593, file: !2, line: 2261, column: 194)
!3599 = !DILocation(line: 314, column: 9, scope: !796, inlinedAt: !3597)
!3600 = !DILocation(line: 314, column: 9, scope: !796, inlinedAt: !3597, atomGroup: 2, atomRank: 2)
!3601 = !DILocation(line: 314, column: 9, scope: !796, inlinedAt: !3597, atomGroup: 2, atomRank: 1)
!3602 = !DILocation(line: 315, column: 18, scope: !800, inlinedAt: !3597)
!3603 = !DILocation(line: 315, column: 24, scope: !800, inlinedAt: !3597)
!3604 = !DILocation(line: 315, column: 24, scope: !800, inlinedAt: !3597, atomGroup: 3, atomRank: 2)
!3605 = !DILocation(line: 315, column: 24, scope: !800, inlinedAt: !3597, atomGroup: 3, atomRank: 1)
!3606 = !DILocation(line: 319, column: 5, scope: !789, inlinedAt: !3597)
!3607 = !DILocation(line: 2263, column: 17, scope: !3598)
!3608 = !DILocation(line: 2264, column: 17, scope: !3586)
!3609 = !DILocation(line: 2265, column: 40, scope: !3586)
!3610 = !DILocation(line: 2265, column: 38, scope: !3586, atomGroup: 20, atomRank: 2)
!3611 = !DILocation(line: 2266, column: 17, scope: !3586, atomGroup: 21, atomRank: 1)
!3612 = !DILocation(line: 0, scope: !3534)
!3613 = !DILocation(line: 2268, column: 9, scope: !3534)
!3614 = !DILocation(line: 2269, column: 9, scope: !3534)
!3615 = !DILocation(line: 2270, column: 9, scope: !3534)
!3616 = !DILocation(line: 2271, column: 9, scope: !3534)
!3617 = !DILocation(line: 2272, column: 17, scope: !3534)
!3618 = !DILocation(line: 2272, column: 213, scope: !3534)
!3619 = !DILocation(line: 2272, column: 213, scope: !3534, atomGroup: 22, atomRank: 2)
!3620 = !DILocation(line: 2273, column: 69, scope: !3537, atomGroup: 24, atomRank: 2)
!3621 = !DILocation(line: 0, scope: !3537)
!3622 = !DILocation(line: 2273, column: 117, scope: !3537, atomGroup: 25, atomRank: 2)
!3623 = !DILocation(line: 2273, column: 159, scope: !3537, atomGroup: 26, atomRank: 2)
!3624 = !DILocation(line: 2273, column: 190, scope: !3537, atomGroup: 23, atomRank: 2)
!3625 = !DILocation(line: 2273, column: 239, scope: !3533, atomGroup: 23, atomRank: 2)
!3626 = !DILocation(line: 0, scope: !3533)
!3627 = !DILocation(line: 2273, column: 278, scope: !3533)
!3628 = !DILocation(line: 2274, column: 9, scope: !3534)
!3629 = !DILocation(line: 2275, column: 9, scope: !3534)
!3630 = !DILocation(line: 2276, column: 18, scope: !3631)
!3631 = distinct !DILexicalBlock(scope: !3534, file: !2, line: 2276, column: 13)
!3632 = !DILocation(line: 2276, column: 24, scope: !3631)
!3633 = !DILocation(line: 2276, column: 24, scope: !3631, atomGroup: 28, atomRank: 2)
!3634 = !DILocation(line: 2276, column: 24, scope: !3631, atomGroup: 28, atomRank: 1)
!3635 = !DILocation(line: 2277, column: 17, scope: !3636)
!3636 = distinct !DILexicalBlock(scope: !3637, file: !2, line: 2277, column: 17)
!3637 = distinct !DILexicalBlock(scope: !3631, file: !2, line: 2276, column: 32)
!3638 = !DILocation(line: 2277, column: 17, scope: !3636, atomGroup: 29, atomRank: 2)
!3639 = !DILocation(line: 2277, column: 17, scope: !3636, atomGroup: 29, atomRank: 1)
!3640 = !DILocation(line: 2278, column: 26, scope: !3641)
!3641 = distinct !DILexicalBlock(scope: !3642, file: !2, line: 2278, column: 21)
!3642 = distinct !DILexicalBlock(scope: !3636, file: !2, line: 2277, column: 50)
!3643 = !DILocation(line: 2278, column: 30, scope: !3641, atomGroup: 30, atomRank: 2)
!3644 = !DILocation(line: 2278, column: 30, scope: !3641, atomGroup: 30, atomRank: 1)
!3645 = !DILocation(line: 2279, column: 21, scope: !3646)
!3646 = distinct !DILexicalBlock(scope: !3641, file: !2, line: 2278, column: 36)
!3647 = !DILocation(line: 2280, column: 17, scope: !3646)
!3648 = !DILocation(line: 2285, column: 17, scope: !3649, atomGroup: 32, atomRank: 2)
!3649 = distinct !DILexicalBlock(scope: !3650, file: !2, line: 2284, column: 21)
!3650 = distinct !DILexicalBlock(scope: !3516, file: !2, line: 2284, column: 9)
!3651 = !DILocation(line: 2285, column: 9, scope: !3649, atomGroup: 32, atomRank: 1)
!3652 = !DILocation(line: 2288, column: 21, scope: !3653)
!3653 = distinct !DILexicalBlock(scope: !3654, file: !2, line: 2288, column: 21)
!3654 = distinct !DILexicalBlock(scope: !3649, file: !2, line: 2285, column: 161)
!3655 = !DILocation(line: 2288, column: 21, scope: !3653, atomGroup: 34, atomRank: 2)
!3656 = !DILocation(line: 2288, column: 21, scope: !3653, atomGroup: 34, atomRank: 1)
!3657 = !DILocation(line: 2288, column: 31, scope: !3653, atomGroup: 35, atomRank: 2)
!3658 = !DILocation(line: 2288, column: 31, scope: !3653, atomGroup: 35, atomRank: 1)
!3659 = !DILocation(line: 2290, column: 21, scope: !3660)
!3660 = distinct !DILexicalBlock(scope: !3653, file: !2, line: 2288, column: 37)
!3661 = !DILocation(line: 2290, column: 217, scope: !3660)
!3662 = !DILocation(line: 2290, column: 223, scope: !3660)
!3663 = !DILocation(line: 2290, column: 223, scope: !3660, atomGroup: 37, atomRank: 2)
!3664 = !DILocation(line: 2290, column: 223, scope: !3660, atomGroup: 37, atomRank: 1)
!3665 = !DILocation(line: 2291, column: 17, scope: !3660)
!3666 = !DILocation(line: 2292, column: 21, scope: !3667)
!3667 = distinct !DILexicalBlock(scope: !3654, file: !2, line: 2292, column: 21)
!3668 = !DILocation(line: 2292, column: 21, scope: !3667, atomGroup: 38, atomRank: 2)
!3669 = !DILocation(line: 2292, column: 194, scope: !3667, atomGroup: 38, atomRank: 1)
!3670 = !DILocation(line: 2292, column: 197, scope: !3667)
!3671 = !DILocation(line: 2292, column: 197, scope: !3667, atomGroup: 39, atomRank: 2)
!3672 = !DILocation(line: 2292, column: 194, scope: !3667, atomGroup: 39, atomRank: 1)
!3673 = !DILocation(line: 2294, column: 21, scope: !3674)
!3674 = distinct !DILexicalBlock(scope: !3667, file: !2, line: 2292, column: 371)
!3675 = !DILocation(line: 2294, column: 217, scope: !3674)
!3676 = !DILocation(line: 2294, column: 223, scope: !3674, atomGroup: 41, atomRank: 1)
!3677 = !DILocation(line: 2296, column: 21, scope: !3678, atomGroup: 176, atomRank: 1)
!3678 = distinct !DILexicalBlock(scope: !3654, file: !2, line: 2296, column: 21)
!3679 = !DILocation(line: 2296, column: 21, scope: !3678, atomGroup: 42, atomRank: 1)
!3680 = !DILocation(line: 2297, column: 21, scope: !3681)
!3681 = distinct !DILexicalBlock(scope: !3678, file: !2, line: 2296, column: 26)
!3682 = !DILocation(line: 2298, column: 21, scope: !3681)
!3683 = !DILocation(line: 2299, column: 17, scope: !3681)
!3684 = !DILocation(line: 2302, column: 17, scope: !3654)
!3685 = !DILocation(line: 2303, column: 17, scope: !3654, atomGroup: 44, atomRank: 1)
!3686 = !DILocation(line: 2307, column: 9, scope: !3687)
!3687 = distinct !DILexicalBlock(scope: !3688, file: !2, line: 2306, column: 21)
!3688 = distinct !DILexicalBlock(scope: !3516, file: !2, line: 2306, column: 9)
!3689 = !DILocation(line: 2308, column: 5, scope: !3687)
!3690 = !DILocation(line: 2309, column: 1, scope: !3516, atomGroup: 46, atomRank: 1)
!3691 = !DISubprogram(name: "BtlOpp_GetPitchAdjusted", scope: !2, file: !2, line: 1945, type: !122, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3692 = distinct !DISubprogram(name: "BtlAct_AttackVolleyDashHandler", scope: !2, file: !2, line: 2316, type: !111, scopeLine: 2316, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !3693, keyInstructions: true)
!3693 = !{!3694, !3695, !3696, !3697, !3698, !3699, !3700, !3701, !3702, !3703, !3704, !3705, !3712, !3713, !3715}
!3694 = !DILocalVariable(name: "chr", arg: 1, scope: !3692, file: !2, line: 2316, type: !21)
!3695 = !DILocalVariable(name: "phase", arg: 2, scope: !3692, file: !2, line: 2316, type: !27)
!3696 = !DILocalVariable(name: "atk", scope: !3692, file: !2, line: 2317, type: !3187)
!3697 = !DILocalVariable(name: "pause", scope: !3692, file: !2, line: 2318, type: !1257)
!3698 = !DILocalVariable(name: "bursts", scope: !3692, file: !2, line: 2319, type: !1257)
!3699 = !DILocalVariable(name: "frames", scope: !3692, file: !2, line: 2320, type: !1257)
!3700 = !DILocalVariable(name: "speed", scope: !3692, file: !2, line: 2321, type: !15)
!3701 = !DILocalVariable(name: "accel", scope: !3692, file: !2, line: 2322, type: !15)
!3702 = !DILocalVariable(name: "lean", scope: !3692, file: !2, line: 2323, type: !15)
!3703 = !DILocalVariable(name: "end", scope: !3692, file: !2, line: 2324, type: !27)
!3704 = !DILocalVariable(name: "more", scope: !3692, file: !2, line: 2325, type: !27)
!3705 = !DILocalVariable(name: "__r2l108", scope: !3706, file: !2, line: 2362, type: !27)
!3706 = distinct !DILexicalBlock(scope: !3707, file: !2, line: 2362, column: 22)
!3707 = distinct !DILexicalBlock(scope: !3708, file: !2, line: 2361, column: 165)
!3708 = distinct !DILexicalBlock(scope: !3709, file: !2, line: 2361, column: 21)
!3709 = distinct !DILexicalBlock(scope: !3710, file: !2, line: 2351, column: 161)
!3710 = distinct !DILexicalBlock(scope: !3711, file: !2, line: 2347, column: 21)
!3711 = distinct !DILexicalBlock(scope: !3692, file: !2, line: 2347, column: 9)
!3712 = !DILocalVariable(name: "__r2l109", scope: !3706, file: !2, line: 2362, type: !21)
!3713 = !DILocalVariable(name: "__r2l110", scope: !3714, file: !2, line: 2385, type: !15)
!3714 = distinct !DILexicalBlock(scope: !3710, file: !2, line: 2385, column: 10)
!3715 = !DILocalVariable(name: "__r2l111", scope: !3714, file: !2, line: 2385, type: !21)
!3716 = !DILocation(line: 0, scope: !3692)
!3717 = !DILocation(line: 2317, column: 48, scope: !3692, atomGroup: 1, atomRank: 3)
!3718 = !DILocation(line: 2317, column: 42, scope: !3692, atomGroup: 1, atomRank: 2)
!3719 = !DILocation(line: 2318, column: 35, scope: !3692, atomGroup: 2, atomRank: 3)
!3720 = !DILocation(line: 2318, column: 34, scope: !3692, atomGroup: 2, atomRank: 2)
!3721 = !DILocation(line: 2319, column: 36, scope: !3692, atomGroup: 3, atomRank: 3)
!3722 = !DILocation(line: 2319, column: 35, scope: !3692, atomGroup: 3, atomRank: 2)
!3723 = !DILocation(line: 2320, column: 36, scope: !3692, atomGroup: 4, atomRank: 3)
!3724 = !DILocation(line: 2320, column: 35, scope: !3692, atomGroup: 4, atomRank: 2)
!3725 = !DILocation(line: 2327, column: 15, scope: !3726, atomGroup: 5, atomRank: 1)
!3726 = distinct !DILexicalBlock(scope: !3692, file: !2, line: 2327, column: 9)
!3727 = !DILocation(line: 2328, column: 9, scope: !3728)
!3728 = distinct !DILexicalBlock(scope: !3726, file: !2, line: 2327, column: 21)
!3729 = !DILocation(line: 2329, column: 9, scope: !3728)
!3730 = !DILocation(line: 0, scope: !560, inlinedAt: !3731)
!3731 = distinct !DILocation(line: 2330, column: 9, scope: !3728)
!3732 = !DILocation(line: 222, column: 16, scope: !560, inlinedAt: !3731, atomGroup: 1, atomRank: 2)
!3733 = !DILocation(line: 224, column: 14, scope: !567, inlinedAt: !3731, atomGroup: 2, atomRank: 2)
!3734 = !DILocation(line: 224, column: 14, scope: !567, inlinedAt: !3731, atomGroup: 2, atomRank: 1)
!3735 = !DILocation(line: 225, column: 9, scope: !570, inlinedAt: !3731)
!3736 = !DILocation(line: 226, column: 5, scope: !570, inlinedAt: !3731)
!3737 = !DILocation(line: 2331, column: 9, scope: !3728)
!3738 = !DILocation(line: 2332, column: 9, scope: !3728)
!3739 = !DILocation(line: 2333, column: 18, scope: !3740)
!3740 = distinct !DILexicalBlock(scope: !3728, file: !2, line: 2333, column: 13)
!3741 = !DILocation(line: 2333, column: 24, scope: !3740)
!3742 = !DILocation(line: 2333, column: 24, scope: !3740, atomGroup: 6, atomRank: 2)
!3743 = !DILocation(line: 2333, column: 24, scope: !3740, atomGroup: 6, atomRank: 1)
!3744 = !DILocation(line: 2334, column: 13, scope: !3745)
!3745 = distinct !DILexicalBlock(scope: !3740, file: !2, line: 2333, column: 32)
!3746 = !DILocation(line: 2335, column: 9, scope: !3745)
!3747 = !DILocation(line: 2336, column: 18, scope: !3748)
!3748 = distinct !DILexicalBlock(scope: !3728, file: !2, line: 2336, column: 13)
!3749 = !DILocation(line: 2336, column: 22, scope: !3748, atomGroup: 7, atomRank: 2)
!3750 = !DILocation(line: 2336, column: 22, scope: !3748, atomGroup: 7, atomRank: 1)
!3751 = !DILocation(line: 2336, column: 13, scope: !3748)
!3752 = !DILocation(line: 2337, column: 13, scope: !3753)
!3753 = distinct !DILexicalBlock(scope: !3748, file: !2, line: 2336, column: 28)
!3754 = !DILocation(line: 2338, column: 9, scope: !3753)
!3755 = !DILocation(line: 2339, column: 22, scope: !3728)
!3756 = !DILocation(line: 2339, column: 22, scope: !3728, atomGroup: 8, atomRank: 3)
!3757 = !DILocation(line: 2339, column: 9, scope: !3728, atomGroup: 8, atomRank: 1)
!3758 = !DILocation(line: 2343, column: 17, scope: !3759)
!3759 = distinct !DILexicalBlock(scope: !3728, file: !2, line: 2339, column: 29)
!3760 = !DILocation(line: 2344, column: 17, scope: !3759, atomGroup: 9, atomRank: 1)
!3761 = !DILocation(line: 2351, column: 17, scope: !3710, atomGroup: 14, atomRank: 2)
!3762 = !DILocation(line: 2351, column: 9, scope: !3710, atomGroup: 14, atomRank: 1)
!3763 = !DILocation(line: 2353, column: 17, scope: !3709)
!3764 = !DILocation(line: 2355, column: 17, scope: !3709, atomGroup: 16, atomRank: 1)
!3765 = !DILocation(line: 2357, column: 17, scope: !3709)
!3766 = !DILocation(line: 2358, column: 30, scope: !3709)
!3767 = !DILocation(line: 2358, column: 30, scope: !3709, atomGroup: 17, atomRank: 2)
!3768 = !DILocation(line: 2361, column: 21, scope: !3708)
!3769 = !DILocation(line: 2361, column: 21, scope: !3708, atomGroup: 20, atomRank: 2)
!3770 = !DILocation(line: 2361, column: 21, scope: !3708, atomGroup: 20, atomRank: 1)
!3771 = !DILocation(line: 2362, column: 48, scope: !3706, atomGroup: 21, atomRank: 2)
!3772 = !DILocation(line: 0, scope: !3706)
!3773 = !DILocation(line: 2362, column: 239, scope: !3706)
!3774 = !DILocation(line: 2363, column: 21, scope: !3707)
!3775 = !DILocation(line: 2364, column: 17, scope: !3707)
!3776 = !DILocation(line: 2365, column: 17, scope: !3709)
!3777 = !DILocation(line: 2366, column: 17, scope: !3709)
!3778 = !DILocation(line: 2367, column: 17, scope: !3709, atomGroup: 23, atomRank: 1)
!3779 = !DILocation(line: 2369, column: 17, scope: !3709)
!3780 = !DILocation(line: 2370, column: 21, scope: !3781)
!3781 = distinct !DILexicalBlock(scope: !3709, file: !2, line: 2370, column: 21)
!3782 = !DILocation(line: 2370, column: 21, scope: !3781, atomGroup: 24, atomRank: 2)
!3783 = !DILocation(line: 2370, column: 21, scope: !3781, atomGroup: 24, atomRank: 1)
!3784 = !DILocation(line: 0, scope: !789, inlinedAt: !3785)
!3785 = distinct !DILocation(line: 2371, column: 21, scope: !3786)
!3786 = distinct !DILexicalBlock(scope: !3781, file: !2, line: 2370, column: 194)
!3787 = !DILocation(line: 314, column: 9, scope: !796, inlinedAt: !3785)
!3788 = !DILocation(line: 314, column: 9, scope: !796, inlinedAt: !3785, atomGroup: 2, atomRank: 2)
!3789 = !DILocation(line: 314, column: 9, scope: !796, inlinedAt: !3785, atomGroup: 2, atomRank: 1)
!3790 = !DILocation(line: 315, column: 18, scope: !800, inlinedAt: !3785)
!3791 = !DILocation(line: 315, column: 24, scope: !800, inlinedAt: !3785)
!3792 = !DILocation(line: 315, column: 24, scope: !800, inlinedAt: !3785, atomGroup: 3, atomRank: 2)
!3793 = !DILocation(line: 315, column: 24, scope: !800, inlinedAt: !3785, atomGroup: 3, atomRank: 1)
!3794 = !DILocation(line: 319, column: 5, scope: !789, inlinedAt: !3785)
!3795 = !DILocation(line: 2372, column: 17, scope: !3786)
!3796 = !DILocation(line: 2374, column: 40, scope: !3709)
!3797 = !DILocation(line: 2374, column: 38, scope: !3709, atomGroup: 26, atomRank: 2)
!3798 = !DILocation(line: 2375, column: 17, scope: !3709)
!3799 = !DILocation(line: 2376, column: 21, scope: !3800)
!3800 = distinct !DILexicalBlock(scope: !3709, file: !2, line: 2376, column: 21)
!3801 = !DILocation(line: 2376, column: 21, scope: !3800, atomGroup: 27, atomRank: 2)
!3802 = !DILocation(line: 2376, column: 21, scope: !3800, atomGroup: 27, atomRank: 1)
!3803 = !DILocation(line: 2377, column: 21, scope: !3804)
!3804 = distinct !DILexicalBlock(scope: !3800, file: !2, line: 2376, column: 193)
!3805 = !DILocation(line: 2377, column: 217, scope: !3804)
!3806 = !DILocation(line: 2377, column: 223, scope: !3804, atomGroup: 28, atomRank: 1)
!3807 = !DILocation(line: 2378, column: 17, scope: !3804)
!3808 = !DILocation(line: 0, scope: !3710)
!3809 = !DILocation(line: 2381, column: 9, scope: !3710)
!3810 = !DILocation(line: 2382, column: 9, scope: !3710)
!3811 = !DILocation(line: 2383, column: 9, scope: !3710)
!3812 = !DILocation(line: 2384, column: 9, scope: !3710)
!3813 = !DILocation(line: 2385, column: 36, scope: !3714)
!3814 = !DILocation(line: 2385, column: 232, scope: !3714)
!3815 = !DILocation(line: 2385, column: 238, scope: !3714, atomGroup: 30, atomRank: 2)
!3816 = !DILocation(line: 0, scope: !3714)
!3817 = !DILocation(line: 2385, column: 277, scope: !3714)
!3818 = !DILocation(line: 2386, column: 18, scope: !3819)
!3819 = distinct !DILexicalBlock(scope: !3710, file: !2, line: 2386, column: 13)
!3820 = !DILocation(line: 2386, column: 24, scope: !3819)
!3821 = !DILocation(line: 2386, column: 24, scope: !3819, atomGroup: 32, atomRank: 2)
!3822 = !DILocation(line: 2386, column: 24, scope: !3819, atomGroup: 32, atomRank: 1)
!3823 = !DILocation(line: 2387, column: 17, scope: !3824)
!3824 = distinct !DILexicalBlock(scope: !3825, file: !2, line: 2387, column: 17)
!3825 = distinct !DILexicalBlock(scope: !3819, file: !2, line: 2386, column: 32)
!3826 = !DILocation(line: 2387, column: 17, scope: !3824, atomGroup: 33, atomRank: 2)
!3827 = !DILocation(line: 2387, column: 17, scope: !3824, atomGroup: 33, atomRank: 1)
!3828 = !DILocation(line: 2388, column: 26, scope: !3829)
!3829 = distinct !DILexicalBlock(scope: !3830, file: !2, line: 2388, column: 21)
!3830 = distinct !DILexicalBlock(scope: !3824, file: !2, line: 2387, column: 50)
!3831 = !DILocation(line: 2388, column: 30, scope: !3829, atomGroup: 34, atomRank: 2)
!3832 = !DILocation(line: 2388, column: 30, scope: !3829, atomGroup: 34, atomRank: 1)
!3833 = !DILocation(line: 2389, column: 21, scope: !3834)
!3834 = distinct !DILexicalBlock(scope: !3829, file: !2, line: 2388, column: 36)
!3835 = !DILocation(line: 2390, column: 17, scope: !3834)
!3836 = !DILocation(line: 2395, column: 17, scope: !3837, atomGroup: 36, atomRank: 2)
!3837 = distinct !DILexicalBlock(scope: !3838, file: !2, line: 2394, column: 21)
!3838 = distinct !DILexicalBlock(scope: !3692, file: !2, line: 2394, column: 9)
!3839 = !DILocation(line: 2395, column: 9, scope: !3837, atomGroup: 36, atomRank: 1)
!3840 = !DILocation(line: 2398, column: 22, scope: !3841)
!3841 = distinct !DILexicalBlock(scope: !3842, file: !2, line: 2398, column: 21)
!3842 = distinct !DILexicalBlock(scope: !3837, file: !2, line: 2395, column: 161)
!3843 = !DILocation(line: 2398, column: 22, scope: !3841, atomGroup: 38, atomRank: 2)
!3844 = !DILocation(line: 2398, column: 21, scope: !3841, atomGroup: 38, atomRank: 1)
!3845 = !DILocation(line: 2399, column: 25, scope: !3846)
!3846 = distinct !DILexicalBlock(scope: !3847, file: !2, line: 2399, column: 25)
!3847 = distinct !DILexicalBlock(scope: !3841, file: !2, line: 2398, column: 196)
!3848 = !DILocation(line: 2399, column: 32, scope: !3846, atomGroup: 39, atomRank: 2)
!3849 = !DILocation(line: 2399, column: 32, scope: !3846, atomGroup: 39, atomRank: 1)
!3850 = !DILocation(line: 2400, column: 29, scope: !3851, atomGroup: 40, atomRank: 2)
!3851 = distinct !DILexicalBlock(scope: !3852, file: !2, line: 2400, column: 29)
!3852 = distinct !DILexicalBlock(scope: !3846, file: !2, line: 2399, column: 37)
!3853 = !DILocation(line: 2400, column: 29, scope: !3851, atomGroup: 40, atomRank: 1)
!3854 = !DILocation(line: 2400, column: 38, scope: !3851, atomGroup: 41, atomRank: 2)
!3855 = !DILocation(line: 2400, column: 38, scope: !3851, atomGroup: 41, atomRank: 1)
!3856 = !DILocation(line: 2401, column: 29, scope: !3857)
!3857 = distinct !DILexicalBlock(scope: !3851, file: !2, line: 2400, column: 44)
!3858 = !DILocation(line: 2402, column: 25, scope: !3857)
!3859 = !DILocation(line: 2404, column: 32, scope: !3860, atomGroup: 42, atomRank: 1)
!3860 = distinct !DILexicalBlock(scope: !3846, file: !2, line: 2403, column: 28)
!3861 = !DILocation(line: 2405, column: 32, scope: !3860)
!3862 = !DILocation(line: 2405, column: 32, scope: !3860, atomGroup: 44, atomRank: 2)
!3863 = !DILocation(line: 2405, column: 32, scope: !3860, atomGroup: 44, atomRank: 1)
!3864 = !DILocation(line: 2405, column: 42, scope: !3860, atomGroup: 43, atomRank: 3)
!3865 = !DILocation(line: 0, scope: !3842)
!3866 = !DILocation(line: 2409, column: 21, scope: !3867)
!3867 = distinct !DILexicalBlock(scope: !3842, file: !2, line: 2409, column: 21)
!3868 = !DILocation(line: 2409, column: 21, scope: !3867, atomGroup: 46, atomRank: 2)
!3869 = !DILocation(line: 2409, column: 21, scope: !3867, atomGroup: 46, atomRank: 1)
!3870 = !DILocation(line: 2409, column: 31, scope: !3867, atomGroup: 47, atomRank: 2)
!3871 = !DILocation(line: 2412, column: 21, scope: !3872)
!3872 = distinct !DILexicalBlock(scope: !3842, file: !2, line: 2412, column: 21)
!3873 = !DILocation(line: 2412, column: 21, scope: !3872, atomGroup: 49, atomRank: 2)
!3874 = !DILocation(line: 2415, column: 21, scope: !3875, atomGroup: 51, atomRank: 2)
!3875 = distinct !DILexicalBlock(scope: !3842, file: !2, line: 2415, column: 21)
!3876 = !DILocation(line: 2415, column: 21, scope: !3875, atomGroup: 51, atomRank: 1)
!3877 = !DILocation(line: 2416, column: 21, scope: !3878)
!3878 = distinct !DILexicalBlock(scope: !3875, file: !2, line: 2415, column: 26)
!3879 = !DILocation(line: 2417, column: 17, scope: !3878)
!3880 = !DILocation(line: 2420, column: 17, scope: !3842)
!3881 = !DILocation(line: 2421, column: 17, scope: !3842, atomGroup: 53, atomRank: 1)
!3882 = !DILocation(line: 2427, column: 9, scope: !3883)
!3883 = distinct !DILexicalBlock(scope: !3884, file: !2, line: 2426, column: 21)
!3884 = distinct !DILexicalBlock(scope: !3692, file: !2, line: 2426, column: 9)
!3885 = !DILocation(line: 2428, column: 5, scope: !3883)
!3886 = !DILocation(line: 2429, column: 1, scope: !3692, atomGroup: 55, atomRank: 1)
!3887 = distinct !DISubprogram(name: "BtlAct_Action6Bto6F", scope: !2, file: !2, line: 2435, type: !108, scopeLine: 2435, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !3888, keyInstructions: true)
!3888 = !{!3889, !3890, !3891, !3892, !3893, !3894, !3895, !3904, !3905, !3909}
!3889 = !DILocalVariable(name: "chr", arg: 1, scope: !3887, file: !2, line: 2435, type: !21)
!3890 = !DILocalVariable(name: "phase", arg: 2, scope: !3887, file: !2, line: 2435, type: !27)
!3891 = !DILocalVariable(name: "anim", scope: !3887, file: !2, line: 2436, type: !27)
!3892 = !DILocalVariable(name: "homing", scope: !3887, file: !2, line: 2437, type: !27)
!3893 = !DILocalVariable(name: "speed", scope: !3887, file: !2, line: 2438, type: !15)
!3894 = !DILocalVariable(name: "accel", scope: !3887, file: !2, line: 2439, type: !15)
!3895 = !DILocalVariable(name: "__r2l112", scope: !3896, file: !2, line: 2506, type: !27)
!3896 = distinct !DILexicalBlock(scope: !3897, file: !2, line: 2506, column: 26)
!3897 = distinct !DILexicalBlock(scope: !3898, file: !2, line: 2505, column: 197)
!3898 = distinct !DILexicalBlock(scope: !3899, file: !2, line: 2505, column: 25)
!3899 = distinct !DILexicalBlock(scope: !3900, file: !2, line: 2500, column: 179)
!3900 = distinct !DILexicalBlock(scope: !3901, file: !2, line: 2498, column: 187)
!3901 = distinct !DILexicalBlock(scope: !3902, file: !2, line: 2498, column: 13)
!3902 = distinct !DILexicalBlock(scope: !3903, file: !2, line: 2497, column: 21)
!3903 = distinct !DILexicalBlock(scope: !3887, file: !2, line: 2497, column: 9)
!3904 = !DILocalVariable(name: "__r2l113", scope: !3896, file: !2, line: 2506, type: !21)
!3905 = !DILocalVariable(name: "__r2l114", scope: !3906, file: !2, line: 2515, type: !27)
!3906 = distinct !DILexicalBlock(scope: !3907, file: !2, line: 2515, column: 26)
!3907 = distinct !DILexicalBlock(scope: !3908, file: !2, line: 2514, column: 197)
!3908 = distinct !DILexicalBlock(scope: !3899, file: !2, line: 2514, column: 25)
!3909 = !DILocalVariable(name: "__r2l115", scope: !3906, file: !2, line: 2515, type: !21)
!3910 = !DILocation(line: 0, scope: !3887)
!3911 = !DILocation(line: 2441, column: 15, scope: !3912, atomGroup: 1, atomRank: 1)
!3912 = distinct !DILexicalBlock(scope: !3887, file: !2, line: 2441, column: 9)
!3913 = !DILocation(line: 2443, column: 17, scope: !3914, atomGroup: 3, atomRank: 2)
!3914 = distinct !DILexicalBlock(scope: !3912, file: !2, line: 2441, column: 21)
!3915 = !DILocation(line: 2443, column: 9, scope: !3914, atomGroup: 3, atomRank: 1)
!3916 = !DILocation(line: 0, scope: !3914)
!3917 = !DILocation(line: 2460, column: 9, scope: !3914)
!3918 = !DILocation(line: 2461, column: 18, scope: !3919)
!3919 = distinct !DILexicalBlock(scope: !3914, file: !2, line: 2461, column: 13)
!3920 = !DILocation(line: 2461, column: 25, scope: !3919, atomGroup: 14, atomRank: 2)
!3921 = !DILocation(line: 2461, column: 25, scope: !3919, atomGroup: 14, atomRank: 1)
!3922 = !DILocation(line: 2462, column: 13, scope: !3923)
!3923 = distinct !DILexicalBlock(scope: !3919, file: !2, line: 2461, column: 30)
!3924 = !DILocation(line: 2463, column: 9, scope: !3923)
!3925 = !DILocation(line: 2464, column: 9, scope: !3914)
!3926 = !DILocation(line: 2466, column: 15, scope: !3927, atomGroup: 15, atomRank: 1)
!3927 = distinct !DILexicalBlock(scope: !3887, file: !2, line: 2466, column: 9)
!3928 = !DILocation(line: 2467, column: 13, scope: !3929)
!3929 = distinct !DILexicalBlock(scope: !3930, file: !2, line: 2467, column: 13)
!3930 = distinct !DILexicalBlock(scope: !3927, file: !2, line: 2466, column: 21)
!3931 = !DILocation(line: 2467, column: 13, scope: !3929, atomGroup: 16, atomRank: 2)
!3932 = !DILocation(line: 2467, column: 13, scope: !3929, atomGroup: 16, atomRank: 1)
!3933 = !DILocation(line: 2468, column: 13, scope: !3934)
!3934 = distinct !DILexicalBlock(scope: !3929, file: !2, line: 2467, column: 186)
!3935 = !DILocation(line: 2469, column: 9, scope: !3934)
!3936 = !DILocation(line: 2473, column: 13, scope: !3937)
!3937 = distinct !DILexicalBlock(scope: !3930, file: !2, line: 2473, column: 13)
!3938 = !DILocation(line: 2473, column: 13, scope: !3937, atomGroup: 20, atomRank: 2)
!3939 = !DILocation(line: 2473, column: 13, scope: !3937, atomGroup: 20, atomRank: 1)
!3940 = !DILocation(line: 2475, column: 13, scope: !3941)
!3941 = distinct !DILexicalBlock(scope: !3937, file: !2, line: 2473, column: 187)
!3942 = !DILocation(line: 2475, column: 209, scope: !3941)
!3943 = !DILocation(line: 2475, column: 215, scope: !3941, atomGroup: 22, atomRank: 1)
!3944 = !DILocation(line: 2476, column: 9, scope: !3941)
!3945 = !DILocation(line: 0, scope: !3930)
!3946 = !DILocation(line: 2477, column: 13, scope: !3947)
!3947 = distinct !DILexicalBlock(scope: !3930, file: !2, line: 2477, column: 13)
!3948 = !DILocation(line: 2477, column: 13, scope: !3947, atomGroup: 23, atomRank: 2)
!3949 = !DILocation(line: 2477, column: 186, scope: !3947, atomGroup: 23, atomRank: 1)
!3950 = !DILocation(line: 2477, column: 189, scope: !3947)
!3951 = !DILocation(line: 2477, column: 189, scope: !3947, atomGroup: 24, atomRank: 2)
!3952 = !DILocation(line: 2477, column: 186, scope: !3947, atomGroup: 24, atomRank: 1)
!3953 = !DILocation(line: 2481, column: 17, scope: !3954)
!3954 = distinct !DILexicalBlock(scope: !3955, file: !2, line: 2481, column: 17)
!3955 = distinct !DILexicalBlock(scope: !3947, file: !2, line: 2477, column: 363)
!3956 = !DILocation(line: 2481, column: 17, scope: !3954, atomGroup: 28, atomRank: 2)
!3957 = !DILocation(line: 2481, column: 17, scope: !3954, atomGroup: 28, atomRank: 1)
!3958 = !DILocation(line: 2482, column: 17, scope: !3959)
!3959 = distinct !DILexicalBlock(scope: !3954, file: !2, line: 2481, column: 189)
!3960 = !DILocation(line: 2482, column: 213, scope: !3959)
!3961 = !DILocation(line: 2482, column: 219, scope: !3959, atomGroup: 29, atomRank: 1)
!3962 = !DILocation(line: 2483, column: 13, scope: !3959)
!3963 = !DILocation(line: 2486, column: 13, scope: !3964)
!3964 = distinct !DILexicalBlock(scope: !3965, file: !2, line: 2485, column: 21)
!3965 = distinct !DILexicalBlock(scope: !3930, file: !2, line: 2485, column: 13)
!3966 = !DILocation(line: 2487, column: 9, scope: !3964)
!3967 = !DILocation(line: 2488, column: 13, scope: !3968)
!3968 = distinct !DILexicalBlock(scope: !3965, file: !2, line: 2487, column: 16)
!3969 = !DILocation(line: 2490, column: 9, scope: !3930)
!3970 = !DILocation(line: 2491, column: 9, scope: !3930)
!3971 = !DILocation(line: 2492, column: 9, scope: !3930)
!3972 = !DILocation(line: 2493, column: 9, scope: !3930)
!3973 = !DILocation(line: 2494, column: 9, scope: !3930)
!3974 = !DILocation(line: 2495, column: 9, scope: !3930)
!3975 = !DILocation(line: 2497, column: 15, scope: !3903, atomGroup: 31, atomRank: 1)
!3976 = !DILocation(line: 2498, column: 13, scope: !3901)
!3977 = !DILocation(line: 2498, column: 13, scope: !3901, atomGroup: 32, atomRank: 2)
!3978 = !DILocation(line: 2498, column: 13, scope: !3901, atomGroup: 32, atomRank: 1)
!3979 = !DILocation(line: 2499, column: 13, scope: !3900)
!3980 = !DILocation(line: 2500, column: 21, scope: !3900, atomGroup: 33, atomRank: 2)
!3981 = !DILocation(line: 2500, column: 13, scope: !3900, atomGroup: 33, atomRank: 1)
!3982 = !DILocation(line: 2502, column: 26, scope: !3983)
!3983 = distinct !DILexicalBlock(scope: !3899, file: !2, line: 2502, column: 25)
!3984 = !DILocation(line: 2502, column: 26, scope: !3983, atomGroup: 34, atomRank: 2)
!3985 = !DILocation(line: 2502, column: 25, scope: !3983, atomGroup: 34, atomRank: 1)
!3986 = !DILocation(line: 2503, column: 25, scope: !3987)
!3987 = distinct !DILexicalBlock(scope: !3983, file: !2, line: 2502, column: 176)
!3988 = !DILocation(line: 2504, column: 21, scope: !3987)
!3989 = !DILocation(line: 2505, column: 25, scope: !3898)
!3990 = !DILocation(line: 2505, column: 180, scope: !3898, atomGroup: 35, atomRank: 2)
!3991 = !DILocation(line: 2505, column: 180, scope: !3898, atomGroup: 35, atomRank: 1)
!3992 = !DILocation(line: 2506, column: 52, scope: !3896, atomGroup: 36, atomRank: 2)
!3993 = !DILocation(line: 0, scope: !3896)
!3994 = !DILocation(line: 2506, column: 233, scope: !3896)
!3995 = !DILocation(line: 2507, column: 21, scope: !3897)
!3996 = !DILocation(line: 2510, column: 26, scope: !3997)
!3997 = distinct !DILexicalBlock(scope: !3899, file: !2, line: 2510, column: 25)
!3998 = !DILocation(line: 2510, column: 26, scope: !3997, atomGroup: 39, atomRank: 2)
!3999 = !DILocation(line: 2510, column: 25, scope: !3997, atomGroup: 39, atomRank: 1)
!4000 = !DILocation(line: 2511, column: 25, scope: !4001)
!4001 = distinct !DILexicalBlock(scope: !3997, file: !2, line: 2510, column: 176)
!4002 = !DILocation(line: 2512, column: 25, scope: !4001)
!4003 = !DILocation(line: 2513, column: 21, scope: !4001)
!4004 = !DILocation(line: 2514, column: 25, scope: !3908)
!4005 = !DILocation(line: 2514, column: 180, scope: !3908, atomGroup: 40, atomRank: 2)
!4006 = !DILocation(line: 2514, column: 180, scope: !3908, atomGroup: 40, atomRank: 1)
!4007 = !DILocation(line: 2515, column: 52, scope: !3906, atomGroup: 41, atomRank: 2)
!4008 = !DILocation(line: 0, scope: !3906)
!4009 = !DILocation(line: 2515, column: 233, scope: !3906)
!4010 = !DILocation(line: 2516, column: 21, scope: !3907)
!4011 = !DILocation(line: 2521, column: 1, scope: !3887, atomGroup: 44, atomRank: 1)
!4012 = distinct !DISubprogram(name: "BtlActB_NextVariant", scope: !2, file: !2, line: 2525, type: !108, scopeLine: 2525, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !4013, keyInstructions: true)
!4013 = !{!4014, !4015}
!4014 = !DILocalVariable(name: "chr", arg: 1, scope: !4012, file: !2, line: 2525, type: !21)
!4015 = !DILocalVariable(name: "n", arg: 2, scope: !4012, file: !2, line: 2525, type: !27)
!4016 = !DILocation(line: 0, scope: !4012)
!4017 = !DILocation(line: 2526, column: 11, scope: !4018, atomGroup: 1, atomRank: 2)
!4018 = distinct !DILexicalBlock(scope: !4012, file: !2, line: 2526, column: 9)
!4019 = !DILocation(line: 2526, column: 11, scope: !4018, atomGroup: 1, atomRank: 1)
!4020 = !DILocation(line: 2529, column: 10, scope: !4012)
!4021 = !DILocation(line: 2529, column: 19, scope: !4012)
!4022 = !DILocation(line: 2529, column: 19, scope: !4012, atomGroup: 3, atomRank: 2)
!4023 = !DILocation(line: 2530, column: 20, scope: !4012, atomGroup: 4, atomRank: 2)
!4024 = !DILocation(line: 2530, column: 20, scope: !4012, atomGroup: 4, atomRank: 1)
!4025 = !DILocation(line: 2531, column: 5, scope: !4012, atomGroup: 5, atomRank: 1)
!4026 = !DILocation(line: 2532, column: 1, scope: !4012, atomGroup: 6, atomRank: 1)
!4027 = distinct !DISubprogram(name: "BtlActB_SetReactionFlags", scope: !2, file: !2, line: 2535, type: !105, scopeLine: 2535, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !4028, keyInstructions: true)
!4028 = !{!4029}
!4029 = !DILocalVariable(name: "chr", arg: 1, scope: !4027, file: !2, line: 2535, type: !21)
!4030 = !DILocation(line: 0, scope: !4027)
!4031 = !DILocation(line: 2536, column: 5, scope: !4027)
!4032 = !DILocation(line: 2537, column: 5, scope: !4027)
!4033 = !DILocation(line: 2538, column: 5, scope: !4027)
!4034 = !DILocation(line: 2539, column: 9, scope: !4035)
!4035 = distinct !DILexicalBlock(scope: !4027, file: !2, line: 2539, column: 9)
!4036 = !DILocation(line: 2539, column: 9, scope: !4035, atomGroup: 1, atomRank: 2)
!4037 = !DILocation(line: 2539, column: 9, scope: !4035, atomGroup: 1, atomRank: 1)
!4038 = !DILocation(line: 2540, column: 9, scope: !4039)
!4039 = distinct !DILexicalBlock(scope: !4035, file: !2, line: 2539, column: 183)
!4040 = !DILocation(line: 2541, column: 5, scope: !4039)
!4041 = !DILocation(line: 2542, column: 1, scope: !4027, atomGroup: 2, atomRank: 1)
!4042 = distinct !DISubprogram(name: "BtlActB_PickDownAnim", scope: !2, file: !2, line: 2547, type: !108, scopeLine: 2547, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !4043, keyInstructions: true)
!4043 = !{!4044, !4045, !4046, !4047}
!4044 = !DILocalVariable(name: "chr", arg: 1, scope: !4042, file: !2, line: 2547, type: !21)
!4045 = !DILocalVariable(name: "cur", arg: 2, scope: !4042, file: !2, line: 2547, type: !27)
!4046 = !DILocalVariable(name: "air", scope: !4042, file: !2, line: 2548, type: !27)
!4047 = !DILocalVariable(name: "id", scope: !4042, file: !2, line: 2549, type: !27)
!4048 = !DILocation(line: 0, scope: !4042)
!4049 = !DILocation(line: 2548, column: 15, scope: !4042, atomGroup: 1, atomRank: 2)
!4050 = !DILocation(line: 2551, column: 9, scope: !4051)
!4051 = distinct !DILexicalBlock(scope: !4042, file: !2, line: 2551, column: 9)
!4052 = !DILocation(line: 2551, column: 9, scope: !4051, atomGroup: 2, atomRank: 2)
!4053 = !DILocation(line: 2551, column: 9, scope: !4051, atomGroup: 2, atomRank: 1)
!4054 = !DILocation(line: 2552, column: 14, scope: !4055)
!4055 = distinct !DILexicalBlock(scope: !4051, file: !2, line: 2551, column: 183)
!4056 = !DILocation(line: 2552, column: 14, scope: !4055, atomGroup: 3, atomRank: 2)
!4057 = !DILocation(line: 2553, column: 5, scope: !4055)
!4058 = !DILocation(line: 2553, column: 29, scope: !4059)
!4059 = distinct !DILexicalBlock(scope: !4051, file: !2, line: 2553, column: 16)
!4060 = !DILocation(line: 2553, column: 225, scope: !4059)
!4061 = !DILocation(line: 2553, column: 28, scope: !4059)
!4062 = !DILocation(line: 2553, column: 16, scope: !4059)
!4063 = !DILocation(line: 2553, column: 232, scope: !4059, atomGroup: 4, atomRank: 2)
!4064 = !DILocation(line: 0, scope: !4059)
!4065 = !DILocation(line: 2553, column: 232, scope: !4059, atomGroup: 4, atomRank: 1)
!4066 = !DILocation(line: 2554, column: 14, scope: !4067, atomGroup: 5, atomRank: 2)
!4067 = distinct !DILexicalBlock(scope: !4059, file: !2, line: 2553, column: 249)
!4068 = !DILocation(line: 2555, column: 5, scope: !4067)
!4069 = !DILocation(line: 2556, column: 14, scope: !4070, atomGroup: 6, atomRank: 2)
!4070 = distinct !DILexicalBlock(scope: !4059, file: !2, line: 2555, column: 12)
!4071 = !DILocation(line: 0, scope: !4051)
!4072 = !DILocation(line: 2558, column: 5, scope: !4042, atomGroup: 8, atomRank: 1)
!4073 = !DISubprogram(name: "BtlAct_IsAirMotion", scope: !2, file: !2, line: 1957, type: !108, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4074 = !DISubprogram(name: "Vec3_Length", scope: !2, file: !2, line: 1878, type: !4075, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4075 = !DISubroutineType(types: !4076)
!4076 = !{!15, !4077}
!4077 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !135, size: 64)
!4078 = distinct !DISubprogram(name: "BtlActB_UpdateMashRate", scope: !2, file: !2, line: 2564, type: !4079, scopeLine: 2564, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !4082, keyInstructions: true)
!4079 = !DISubroutineType(types: !4080)
!4080 = !{null, !21, !4081, !27}
!4081 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 64)
!4082 = !{!4083, !4084, !4085, !4086, !4087}
!4083 = !DILocalVariable(name: "chr", arg: 1, scope: !4078, file: !2, line: 2564, type: !21)
!4084 = !DILocalVariable(name: "rate", arg: 2, scope: !4078, file: !2, line: 2564, type: !4081)
!4085 = !DILocalVariable(name: "scaled", arg: 3, scope: !4078, file: !2, line: 2564, type: !27)
!4086 = !DILocalVariable(name: "add", scope: !4078, file: !2, line: 2565, type: !15)
!4087 = !DILocalVariable(name: "target", scope: !4078, file: !2, line: 2566, type: !15)
!4088 = !DILocation(line: 0, scope: !4078)
!4089 = !DILocation(line: 2568, column: 9, scope: !4090, atomGroup: 2, atomRank: 2)
!4090 = distinct !DILexicalBlock(scope: !4078, file: !2, line: 2568, column: 9)
!4091 = !DILocation(line: 2568, column: 9, scope: !4090, atomGroup: 2, atomRank: 1)
!4092 = !DILocation(line: 2569, column: 13, scope: !4093)
!4093 = distinct !DILexicalBlock(scope: !4094, file: !2, line: 2569, column: 13)
!4094 = distinct !DILexicalBlock(scope: !4090, file: !2, line: 2568, column: 17)
!4095 = !DILocation(line: 2569, column: 168, scope: !4093, atomGroup: 3, atomRank: 2)
!4096 = !DILocation(line: 2569, column: 168, scope: !4093, atomGroup: 3, atomRank: 1)
!4097 = !DILocation(line: 2570, column: 41, scope: !4098)
!4098 = distinct !DILexicalBlock(scope: !4093, file: !2, line: 2569, column: 185)
!4099 = !DILocation(line: 2570, column: 34, scope: !4098)
!4100 = !DILocation(line: 2570, column: 49, scope: !4098)
!4101 = !DILocation(line: 2570, column: 65, scope: !4098, atomGroup: 4, atomRank: 2)
!4102 = !DILocation(line: 2571, column: 9, scope: !4098)
!4103 = !DILocation(line: 2574, column: 9, scope: !4104)
!4104 = distinct !DILexicalBlock(scope: !4078, file: !2, line: 2574, column: 9)
!4105 = !DILocation(line: 2574, column: 9, scope: !4104, atomGroup: 6, atomRank: 2)
!4106 = !DILocation(line: 2574, column: 9, scope: !4104, atomGroup: 6, atomRank: 1)
!4107 = !DILocation(line: 2580, column: 28, scope: !4078)
!4108 = !DILocation(line: 2575, column: 9, scope: !4109)
!4109 = distinct !DILexicalBlock(scope: !4104, file: !2, line: 2574, column: 30)
!4110 = !DILocation(line: 2576, column: 13, scope: !4111)
!4111 = distinct !DILexicalBlock(scope: !4109, file: !2, line: 2576, column: 13)
!4112 = !DILocation(line: 2576, column: 13, scope: !4111, atomGroup: 7, atomRank: 2)
!4113 = !DILocation(line: 2576, column: 13, scope: !4111, atomGroup: 7, atomRank: 1)
!4114 = !DILocation(line: 2577, column: 19, scope: !4115, atomGroup: 8, atomRank: 2)
!4115 = distinct !DILexicalBlock(scope: !4111, file: !2, line: 2576, column: 48)
!4116 = !DILocation(line: 2577, column: 19, scope: !4115, atomGroup: 8, atomRank: 1)
!4117 = !DILocation(line: 2578, column: 9, scope: !4115)
!4118 = !DILocation(line: 2573, column: 18, scope: !4078, atomGroup: 5, atomRank: 2)
!4119 = !DILocation(line: 2580, column: 13, scope: !4078, atomGroup: 9, atomRank: 2)
!4120 = !DILocation(line: 2580, column: 11, scope: !4078, atomGroup: 9, atomRank: 1)
!4121 = !DILocation(line: 2581, column: 5, scope: !4078)
!4122 = !DILocation(line: 2582, column: 31, scope: !4078)
!4123 = !DILocation(line: 2582, column: 13, scope: !4078, atomGroup: 10, atomRank: 2)
!4124 = !DILocation(line: 2582, column: 11, scope: !4078, atomGroup: 10, atomRank: 1)
!4125 = !DILocation(line: 2583, column: 1, scope: !4078, atomGroup: 11, atomRank: 1)
!4126 = !DISubprogram(name: "BtlChar_IsFree", scope: !2, file: !2, line: 1889, type: !125, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4127 = !DISubprogram(name: "BtlInput_IsPressed", scope: !2, file: !2, line: 1902, type: !117, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4128 = !DISubprogram(name: "BtlUtil_ApproachF", scope: !2, file: !2, line: 1885, type: !2418, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4129 = distinct !DISubprogram(name: "BtlActB_TickMemberChange", scope: !2, file: !2, line: 2589, type: !4130, scopeLine: 2589, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !4133, keyInstructions: true)
!4130 = !DISubroutineType(types: !4131)
!4131 = !{!27, !21, !4132}
!4132 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !27, size: 64)
!4133 = !{!4134, !4135}
!4134 = !DILocalVariable(name: "chr", arg: 1, scope: !4129, file: !2, line: 2589, type: !21)
!4135 = !DILocalVariable(name: "frames", arg: 2, scope: !4129, file: !2, line: 2589, type: !4132)
!4136 = !DILocation(line: 0, scope: !4129)
!4137 = !DILocation(line: 2590, column: 9, scope: !4138)
!4138 = distinct !DILexicalBlock(scope: !4129, file: !2, line: 2590, column: 9)
!4139 = !DILocation(line: 2590, column: 26, scope: !4138, atomGroup: 1, atomRank: 2)
!4140 = !DILocation(line: 2590, column: 31, scope: !4138, atomGroup: 1, atomRank: 1)
!4141 = !DILocation(line: 2590, column: 35, scope: !4138)
!4142 = !DILocation(line: 2590, column: 35, scope: !4138, atomGroup: 2, atomRank: 2)
!4143 = !DILocation(line: 2590, column: 31, scope: !4138, atomGroup: 2, atomRank: 1)
!4144 = !DILocation(line: 2593, column: 10, scope: !4145)
!4145 = distinct !DILexicalBlock(scope: !4129, file: !2, line: 2593, column: 9)
!4146 = !DILocation(line: 2593, column: 10, scope: !4145, atomGroup: 4, atomRank: 2)
!4147 = !DILocation(line: 2593, column: 9, scope: !4145, atomGroup: 4, atomRank: 1)
!4148 = !DILocation(line: 2596, column: 10, scope: !4149)
!4149 = distinct !DILexicalBlock(scope: !4129, file: !2, line: 2596, column: 9)
!4150 = !DILocation(line: 2596, column: 10, scope: !4149, atomGroup: 6, atomRank: 2)
!4151 = !DILocation(line: 2596, column: 9, scope: !4149, atomGroup: 6, atomRank: 1)
!4152 = !DILocation(line: 2599, column: 9, scope: !4153)
!4153 = distinct !DILexicalBlock(scope: !4129, file: !2, line: 2599, column: 9)
!4154 = !DILocation(line: 2599, column: 9, scope: !4153, atomGroup: 8, atomRank: 2)
!4155 = !DILocation(line: 2599, column: 9, scope: !4153, atomGroup: 8, atomRank: 1)
!4156 = !DILocation(line: 2605, column: 11, scope: !4157)
!4157 = distinct !DILexicalBlock(scope: !4158, file: !2, line: 2605, column: 11)
!4158 = distinct !DILexicalBlock(scope: !4129, file: !2, line: 2604, column: 5)
!4159 = !DILocation(line: 2605, column: 35, scope: !4157, atomGroup: 10, atomRank: 2)
!4160 = !DILocation(line: 2605, column: 35, scope: !4157, atomGroup: 10, atomRank: 1)
!4161 = !DILocation(line: 2606, column: 22, scope: !4162, atomGroup: 11, atomRank: 2)
!4162 = distinct !DILexicalBlock(scope: !4163, file: !2, line: 2606, column: 15)
!4163 = distinct !DILexicalBlock(scope: !4157, file: !2, line: 2605, column: 40)
!4164 = !DILocation(line: 2606, column: 27, scope: !4162, atomGroup: 11, atomRank: 1)
!4165 = !DILocation(line: 2606, column: 30, scope: !4162)
!4166 = !DILocation(line: 2606, column: 30, scope: !4162, atomGroup: 12, atomRank: 2)
!4167 = !DILocation(line: 2606, column: 30, scope: !4162, atomGroup: 12, atomRank: 1)
!4168 = !DILocation(line: 2606, column: 40, scope: !4162, atomGroup: 13, atomRank: 2)
!4169 = !DILocation(line: 2606, column: 27, scope: !4162, atomGroup: 13, atomRank: 1)
!4170 = !DILocation(line: 2610, column: 7, scope: !4158, atomGroup: 15, atomRank: 1)
!4171 = !DILocation(line: 2619, column: 1, scope: !4129, atomGroup: 16, atomRank: 1)
!4172 = !DISubprogram(name: "Battle_GetMode", scope: !2, file: !2, line: 1881, type: !4173, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4173 = !DISubroutineType(types: !4174)
!4174 = !{!27}
!4175 = !DISubprogram(name: "BtlChar_IsDead", scope: !2, file: !2, line: 1890, type: !125, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4176 = !DISubprogram(name: "Port_TagBenchAlive", scope: !2, file: !2, line: 2604, type: !4177, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4177 = !DISubroutineType(types: !4178)
!4178 = !{!28, !4179}
!4179 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4180, size: 64)
!4180 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!4181 = distinct !DISubprogram(name: "BtlAct_HitStaggerHandler", scope: !2, file: !2, line: 2627, type: !108, scopeLine: 2627, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !4182, keyInstructions: true)
!4182 = !{!4183, !4184, !4185, !4186, !4187, !4193, !4194, !4200, !4201, !4207, !4208, !4212}
!4183 = !DILocalVariable(name: "chr", arg: 1, scope: !4181, file: !2, line: 2627, type: !21)
!4184 = !DILocalVariable(name: "phase", arg: 2, scope: !4181, file: !2, line: 2627, type: !27)
!4185 = !DILocalVariable(name: "anim", scope: !4181, file: !2, line: 2628, type: !27)
!4186 = !DILocalVariable(name: "air", scope: !4181, file: !2, line: 2629, type: !27)
!4187 = !DILocalVariable(name: "__r2l116", scope: !4188, file: !2, line: 2678, type: !27)
!4188 = distinct !DILexicalBlock(scope: !4189, file: !2, line: 2678, column: 14)
!4189 = distinct !DILexicalBlock(scope: !4190, file: !2, line: 2677, column: 186)
!4190 = distinct !DILexicalBlock(scope: !4191, file: !2, line: 2677, column: 13)
!4191 = distinct !DILexicalBlock(scope: !4192, file: !2, line: 2676, column: 21)
!4192 = distinct !DILexicalBlock(scope: !4181, file: !2, line: 2676, column: 9)
!4193 = !DILocalVariable(name: "__r2l117", scope: !4188, file: !2, line: 2678, type: !21)
!4194 = !DILocalVariable(name: "__r2l118", scope: !4195, file: !2, line: 2692, type: !27)
!4195 = distinct !DILexicalBlock(scope: !4196, file: !2, line: 2692, column: 14)
!4196 = distinct !DILexicalBlock(scope: !4197, file: !2, line: 2691, column: 187)
!4197 = distinct !DILexicalBlock(scope: !4198, file: !2, line: 2691, column: 13)
!4198 = distinct !DILexicalBlock(scope: !4199, file: !2, line: 2690, column: 21)
!4199 = distinct !DILexicalBlock(scope: !4181, file: !2, line: 2690, column: 9)
!4200 = !DILocalVariable(name: "__r2l119", scope: !4195, file: !2, line: 2692, type: !21)
!4201 = !DILocalVariable(name: "__r2l120", scope: !4202, file: !2, line: 2696, type: !27)
!4202 = distinct !DILexicalBlock(scope: !4203, file: !2, line: 2696, column: 18)
!4203 = distinct !DILexicalBlock(scope: !4204, file: !2, line: 2695, column: 195)
!4204 = distinct !DILexicalBlock(scope: !4205, file: !2, line: 2695, column: 17)
!4205 = distinct !DILexicalBlock(scope: !4206, file: !2, line: 2694, column: 187)
!4206 = distinct !DILexicalBlock(scope: !4198, file: !2, line: 2694, column: 13)
!4207 = !DILocalVariable(name: "__r2l121", scope: !4202, file: !2, line: 2696, type: !21)
!4208 = !DILocalVariable(name: "__r2l122", scope: !4209, file: !2, line: 2700, type: !27)
!4209 = distinct !DILexicalBlock(scope: !4210, file: !2, line: 2700, column: 14)
!4210 = distinct !DILexicalBlock(scope: !4211, file: !2, line: 2699, column: 189)
!4211 = distinct !DILexicalBlock(scope: !4198, file: !2, line: 2699, column: 13)
!4212 = !DILocalVariable(name: "__r2l123", scope: !4209, file: !2, line: 2700, type: !21)
!4213 = !DILocation(line: 0, scope: !4181)
!4214 = !DILocation(line: 2631, column: 15, scope: !4215, atomGroup: 1, atomRank: 1)
!4215 = distinct !DILexicalBlock(scope: !4181, file: !2, line: 2631, column: 9)
!4216 = !DILocation(line: 2633, column: 15, scope: !4217, atomGroup: 3, atomRank: 2)
!4217 = distinct !DILexicalBlock(scope: !4215, file: !2, line: 2631, column: 21)
!4218 = !DILocation(line: 2634, column: 17, scope: !4217, atomGroup: 4, atomRank: 2)
!4219 = !DILocation(line: 2634, column: 9, scope: !4217, atomGroup: 4, atomRank: 1)
!4220 = !DILocation(line: 0, scope: !4012, inlinedAt: !4221)
!4221 = distinct !DILocation(line: 2636, column: 24, scope: !4222)
!4222 = distinct !DILexicalBlock(scope: !4217, file: !2, line: 2634, column: 169)
!4223 = !DILocation(line: 2529, column: 10, scope: !4012, inlinedAt: !4221)
!4224 = !DILocation(line: 2529, column: 19, scope: !4012, inlinedAt: !4221)
!4225 = !DILocation(line: 2529, column: 19, scope: !4012, inlinedAt: !4221, atomGroup: 3, atomRank: 2)
!4226 = !DILocation(line: 2530, column: 20, scope: !4012, inlinedAt: !4221, atomGroup: 4, atomRank: 2)
!4227 = !DILocation(line: 2530, column: 20, scope: !4012, inlinedAt: !4221, atomGroup: 4, atomRank: 1)
!4228 = !DILocation(line: 2636, column: 55, scope: !4222)
!4229 = !DILocation(line: 2636, column: 52, scope: !4222, atomGroup: 5, atomRank: 2)
!4230 = !DILocation(line: 2637, column: 17, scope: !4222, atomGroup: 6, atomRank: 1)
!4231 = !DILocation(line: 0, scope: !4012, inlinedAt: !4232)
!4232 = distinct !DILocation(line: 2639, column: 24, scope: !4222)
!4233 = !DILocation(line: 2529, column: 10, scope: !4012, inlinedAt: !4232)
!4234 = !DILocation(line: 2529, column: 19, scope: !4012, inlinedAt: !4232)
!4235 = !DILocation(line: 2529, column: 19, scope: !4012, inlinedAt: !4232, atomGroup: 3, atomRank: 2)
!4236 = !DILocation(line: 2530, column: 20, scope: !4012, inlinedAt: !4232, atomGroup: 4, atomRank: 2)
!4237 = !DILocation(line: 2530, column: 20, scope: !4012, inlinedAt: !4232, atomGroup: 4, atomRank: 1)
!4238 = !DILocation(line: 2639, column: 55, scope: !4222)
!4239 = !DILocation(line: 2639, column: 52, scope: !4222, atomGroup: 7, atomRank: 2)
!4240 = !DILocation(line: 2640, column: 17, scope: !4222, atomGroup: 8, atomRank: 1)
!4241 = !DILocation(line: 2642, column: 24, scope: !4222)
!4242 = !DILocation(line: 2642, column: 24, scope: !4222, atomGroup: 9, atomRank: 2)
!4243 = !DILocation(line: 2643, column: 17, scope: !4222, atomGroup: 10, atomRank: 1)
!4244 = !DILocation(line: 2645, column: 24, scope: !4222)
!4245 = !DILocation(line: 2645, column: 24, scope: !4222, atomGroup: 11, atomRank: 2)
!4246 = !DILocation(line: 2646, column: 17, scope: !4222, atomGroup: 12, atomRank: 1)
!4247 = !DILocation(line: 2648, column: 24, scope: !4222)
!4248 = !DILocation(line: 2648, column: 24, scope: !4222, atomGroup: 13, atomRank: 2)
!4249 = !DILocation(line: 2649, column: 17, scope: !4222, atomGroup: 14, atomRank: 1)
!4250 = !DILocation(line: 2651, column: 24, scope: !4222)
!4251 = !DILocation(line: 2651, column: 24, scope: !4222, atomGroup: 15, atomRank: 2)
!4252 = !DILocation(line: 2652, column: 17, scope: !4222, atomGroup: 16, atomRank: 1)
!4253 = !DILocation(line: 2654, column: 24, scope: !4222, atomGroup: 18, atomRank: 2)
!4254 = !DILocation(line: 2654, column: 24, scope: !4222, atomGroup: 18, atomRank: 1)
!4255 = !DILocation(line: 0, scope: !4012, inlinedAt: !4256)
!4256 = distinct !DILocation(line: 2654, column: 37, scope: !4222)
!4257 = !DILocation(line: 2529, column: 10, scope: !4012, inlinedAt: !4256)
!4258 = !DILocation(line: 2529, column: 19, scope: !4012, inlinedAt: !4256)
!4259 = !DILocation(line: 2529, column: 19, scope: !4012, inlinedAt: !4256, atomGroup: 3, atomRank: 2)
!4260 = !DILocation(line: 2530, column: 20, scope: !4012, inlinedAt: !4256, atomGroup: 4, atomRank: 2)
!4261 = !DILocation(line: 2530, column: 20, scope: !4012, inlinedAt: !4256, atomGroup: 4, atomRank: 1)
!4262 = !DILocation(line: 2654, column: 65, scope: !4222)
!4263 = !DILocation(line: 2654, column: 24, scope: !4222)
!4264 = !DILocation(line: 2658, column: 17, scope: !4222, atomGroup: 21, atomRank: 1)
!4265 = !DILocation(line: 2661, column: 17, scope: !4222, atomGroup: 23, atomRank: 1)
!4266 = !DILocation(line: 2664, column: 17, scope: !4222, atomGroup: 25, atomRank: 1)
!4267 = !DILocation(line: 2667, column: 17, scope: !4222, atomGroup: 27, atomRank: 1)
!4268 = !DILocation(line: 2670, column: 17, scope: !4222, atomGroup: 29, atomRank: 1)
!4269 = !DILocation(line: 0, scope: !4217)
!4270 = !DILocation(line: 2672, column: 9, scope: !4217)
!4271 = !DILocation(line: 2673, column: 9, scope: !4217)
!4272 = !DILocation(line: 2673, column: 205, scope: !4217)
!4273 = !DILocation(line: 2673, column: 211, scope: !4217, atomGroup: 30, atomRank: 1)
!4274 = !DILocation(line: 2674, column: 9, scope: !4217)
!4275 = !DILocation(line: 2674, column: 205, scope: !4217)
!4276 = !DILocation(line: 2674, column: 215, scope: !4217, atomGroup: 31, atomRank: 1)
!4277 = !DILocation(line: 2676, column: 15, scope: !4192, atomGroup: 32, atomRank: 1)
!4278 = !DILocation(line: 2677, column: 13, scope: !4190)
!4279 = !DILocation(line: 2677, column: 13, scope: !4190, atomGroup: 33, atomRank: 2)
!4280 = !DILocation(line: 2677, column: 13, scope: !4190, atomGroup: 33, atomRank: 1)
!4281 = !DILocation(line: 2678, column: 40, scope: !4188, atomGroup: 34, atomRank: 2)
!4282 = !DILocation(line: 0, scope: !4188)
!4283 = !DILocation(line: 2678, column: 100, scope: !4188)
!4284 = !DILocation(line: 2679, column: 9, scope: !4189)
!4285 = !DILocation(line: 2680, column: 9, scope: !4191)
!4286 = !DILocation(line: 2681, column: 9, scope: !4191)
!4287 = !DILocation(line: 0, scope: !4027, inlinedAt: !4288)
!4288 = distinct !DILocation(line: 2682, column: 9, scope: !4191)
!4289 = !DILocation(line: 2536, column: 5, scope: !4027, inlinedAt: !4288)
!4290 = !DILocation(line: 2537, column: 5, scope: !4027, inlinedAt: !4288)
!4291 = !DILocation(line: 2538, column: 5, scope: !4027, inlinedAt: !4288)
!4292 = !DILocation(line: 2539, column: 9, scope: !4035, inlinedAt: !4288)
!4293 = !DILocation(line: 2539, column: 9, scope: !4035, inlinedAt: !4288, atomGroup: 1, atomRank: 2)
!4294 = !DILocation(line: 2539, column: 9, scope: !4035, inlinedAt: !4288, atomGroup: 1, atomRank: 1)
!4295 = !DILocation(line: 2540, column: 9, scope: !4039, inlinedAt: !4288)
!4296 = !DILocation(line: 2541, column: 5, scope: !4039, inlinedAt: !4288)
!4297 = !DILocation(line: 2683, column: 9, scope: !4191)
!4298 = !DILocation(line: 2684, column: 13, scope: !4299)
!4299 = distinct !DILexicalBlock(scope: !4191, file: !2, line: 2684, column: 13)
!4300 = !DILocation(line: 2684, column: 13, scope: !4299, atomGroup: 36, atomRank: 2)
!4301 = !DILocation(line: 2684, column: 13, scope: !4299, atomGroup: 36, atomRank: 1)
!4302 = !DILocation(line: 2685, column: 30, scope: !4303)
!4303 = distinct !DILexicalBlock(scope: !4304, file: !2, line: 2685, column: 17)
!4304 = distinct !DILexicalBlock(scope: !4299, file: !2, line: 2684, column: 186)
!4305 = !DILocation(line: 2685, column: 226, scope: !4303)
!4306 = !DILocation(line: 2685, column: 29, scope: !4303)
!4307 = !DILocation(line: 2685, column: 17, scope: !4303)
!4308 = !DILocation(line: 2685, column: 233, scope: !4303, atomGroup: 37, atomRank: 2)
!4309 = !DILocation(line: 2685, column: 233, scope: !4303, atomGroup: 37, atomRank: 1)
!4310 = !DILocation(line: 2686, column: 17, scope: !4311)
!4311 = distinct !DILexicalBlock(scope: !4303, file: !2, line: 2685, column: 250)
!4312 = !DILocation(line: 2687, column: 13, scope: !4311)
!4313 = !DILocation(line: 2691, column: 13, scope: !4197)
!4314 = !DILocation(line: 2691, column: 13, scope: !4197, atomGroup: 39, atomRank: 2)
!4315 = !DILocation(line: 2691, column: 13, scope: !4197, atomGroup: 39, atomRank: 1)
!4316 = !DILocation(line: 2692, column: 40, scope: !4195, atomGroup: 40, atomRank: 2)
!4317 = !DILocation(line: 0, scope: !4195)
!4318 = !DILocation(line: 2692, column: 221, scope: !4195)
!4319 = !DILocation(line: 2693, column: 9, scope: !4196)
!4320 = !DILocation(line: 2694, column: 13, scope: !4206)
!4321 = !DILocation(line: 2694, column: 13, scope: !4206, atomGroup: 42, atomRank: 2)
!4322 = !DILocation(line: 2694, column: 13, scope: !4206, atomGroup: 42, atomRank: 1)
!4323 = !DILocation(line: 2695, column: 17, scope: !4204)
!4324 = !DILocation(line: 2695, column: 17, scope: !4204, atomGroup: 43, atomRank: 2)
!4325 = !DILocation(line: 2695, column: 17, scope: !4204, atomGroup: 43, atomRank: 1)
!4326 = !DILocation(line: 2696, column: 44, scope: !4202, atomGroup: 44, atomRank: 2)
!4327 = !DILocation(line: 0, scope: !4202)
!4328 = !DILocation(line: 2696, column: 225, scope: !4202)
!4329 = !DILocation(line: 2697, column: 13, scope: !4203)
!4330 = !DILocation(line: 2699, column: 13, scope: !4211)
!4331 = !DILocation(line: 2699, column: 13, scope: !4211, atomGroup: 46, atomRank: 2)
!4332 = !DILocation(line: 2699, column: 13, scope: !4211, atomGroup: 46, atomRank: 1)
!4333 = !DILocation(line: 2700, column: 40, scope: !4209, atomGroup: 47, atomRank: 2)
!4334 = !DILocation(line: 0, scope: !4209)
!4335 = !DILocation(line: 2700, column: 221, scope: !4209)
!4336 = !DILocation(line: 2701, column: 9, scope: !4210)
!4337 = !DILocation(line: 2704, column: 9, scope: !4338)
!4338 = distinct !DILexicalBlock(scope: !4339, file: !2, line: 2703, column: 21)
!4339 = distinct !DILexicalBlock(scope: !4181, file: !2, line: 2703, column: 9)
!4340 = !DILocation(line: 2705, column: 14, scope: !4338)
!4341 = !DILocation(line: 2705, column: 21, scope: !4338, atomGroup: 50, atomRank: 1)
!4342 = !DILocation(line: 2706, column: 5, scope: !4338)
!4343 = !DILocation(line: 2707, column: 1, scope: !4181, atomGroup: 51, atomRank: 1)
!4344 = !DISubprogram(name: "BtlAct_GetIdleFollowUp", scope: !2, file: !2, line: 1977, type: !125, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4345 = distinct !DISubprogram(name: "BtlAct_ActionCBtoCC", scope: !2, file: !2, line: 2712, type: !108, scopeLine: 2712, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !4346, keyInstructions: true)
!4346 = !{!4347, !4348, !4349, !4350, !4351, !4352, !4353, !4354, !4355, !4359, !4360, !4361, !4365, !4366, !4372, !4373, !4377}
!4347 = !DILocalVariable(name: "chr", arg: 1, scope: !4345, file: !2, line: 2712, type: !21)
!4348 = !DILocalVariable(name: "phase", arg: 2, scope: !4345, file: !2, line: 2712, type: !27)
!4349 = !DILocalVariable(name: "rate", scope: !4345, file: !2, line: 2713, type: !185)
!4350 = !DILocalVariable(name: "anim", scope: !4345, file: !2, line: 2714, type: !27)
!4351 = !DILocalVariable(name: "airSaved", scope: !4345, file: !2, line: 2715, type: !27)
!4352 = !DILocalVariable(name: "air", scope: !4345, file: !2, line: 2716, type: !27)
!4353 = !DILocalVariable(name: "t", scope: !4345, file: !2, line: 2717, type: !15)
!4354 = !DILocalVariable(name: "lean", scope: !4345, file: !2, line: 2718, type: !15)
!4355 = !DILocalVariable(name: "__r2l124", scope: !4356, file: !2, line: 2736, type: !28)
!4356 = distinct !DILexicalBlock(scope: !4357, file: !2, line: 2736, column: 10)
!4357 = distinct !DILexicalBlock(scope: !4358, file: !2, line: 2734, column: 21)
!4358 = distinct !DILexicalBlock(scope: !4345, file: !2, line: 2734, column: 9)
!4359 = !DILocalVariable(name: "__r2l125", scope: !4356, file: !2, line: 2736, type: !185)
!4360 = !DILocalVariable(name: "__r2l126", scope: !4356, file: !2, line: 2736, type: !21)
!4361 = !DILocalVariable(name: "__r2l127", scope: !4362, file: !2, line: 2738, type: !27)
!4362 = distinct !DILexicalBlock(scope: !4363, file: !2, line: 2738, column: 14)
!4363 = distinct !DILexicalBlock(scope: !4364, file: !2, line: 2737, column: 186)
!4364 = distinct !DILexicalBlock(scope: !4357, file: !2, line: 2737, column: 13)
!4365 = !DILocalVariable(name: "__r2l128", scope: !4362, file: !2, line: 2738, type: !21)
!4366 = !DILocalVariable(name: "__r2l129", scope: !4367, file: !2, line: 2755, type: !27)
!4367 = distinct !DILexicalBlock(scope: !4368, file: !2, line: 2755, column: 14)
!4368 = distinct !DILexicalBlock(scope: !4369, file: !2, line: 2754, column: 191)
!4369 = distinct !DILexicalBlock(scope: !4370, file: !2, line: 2754, column: 13)
!4370 = distinct !DILexicalBlock(scope: !4371, file: !2, line: 2753, column: 21)
!4371 = distinct !DILexicalBlock(scope: !4345, file: !2, line: 2753, column: 9)
!4372 = !DILocalVariable(name: "__r2l130", scope: !4367, file: !2, line: 2755, type: !21)
!4373 = !DILocalVariable(name: "__r2l131", scope: !4374, file: !2, line: 2758, type: !27)
!4374 = distinct !DILexicalBlock(scope: !4375, file: !2, line: 2758, column: 14)
!4375 = distinct !DILexicalBlock(scope: !4376, file: !2, line: 2757, column: 189)
!4376 = distinct !DILexicalBlock(scope: !4370, file: !2, line: 2757, column: 13)
!4377 = !DILocalVariable(name: "__r2l132", scope: !4374, file: !2, line: 2758, type: !21)
!4378 = !DILocation(line: 0, scope: !4345)
!4379 = !DILocation(line: 2713, column: 57, scope: !4345, atomGroup: 1, atomRank: 3)
!4380 = !DILocation(line: 2720, column: 15, scope: !4381, atomGroup: 2, atomRank: 1)
!4381 = distinct !DILexicalBlock(scope: !4345, file: !2, line: 2720, column: 9)
!4382 = !DILocation(line: 2713, column: 33, scope: !4345, atomGroup: 1, atomRank: 2)
!4383 = !DILocation(line: 2722, column: 20, scope: !4384, atomGroup: 4, atomRank: 2)
!4384 = distinct !DILexicalBlock(scope: !4381, file: !2, line: 2720, column: 21)
!4385 = !DILocation(line: 2723, column: 17, scope: !4384, atomGroup: 5, atomRank: 2)
!4386 = !DILocation(line: 2723, column: 9, scope: !4384, atomGroup: 5, atomRank: 1)
!4387 = !DILocation(line: 2729, column: 9, scope: !4384)
!4388 = !DILocation(line: 2730, column: 9, scope: !4384)
!4389 = !DILocation(line: 2730, column: 205, scope: !4384)
!4390 = !DILocation(line: 2730, column: 211, scope: !4384, atomGroup: 8, atomRank: 1)
!4391 = !DILocation(line: 2731, column: 9, scope: !4384)
!4392 = !DILocation(line: 2731, column: 205, scope: !4384)
!4393 = !DILocation(line: 2731, column: 215, scope: !4384, atomGroup: 9, atomRank: 1)
!4394 = !DILocation(line: 2732, column: 15, scope: !4384, atomGroup: 10, atomRank: 1)
!4395 = !DILocation(line: 2734, column: 15, scope: !4358, atomGroup: 11, atomRank: 1)
!4396 = !DILocation(line: 2735, column: 15, scope: !4357, atomGroup: 12, atomRank: 2)
!4397 = !DILocation(line: 2736, column: 36, scope: !4356)
!4398 = !DILocation(line: 2736, column: 187, scope: !4356, atomGroup: 13, atomRank: 3)
!4399 = !DILocation(line: 2736, column: 187, scope: !4356, atomGroup: 13, atomRank: 2)
!4400 = !DILocation(line: 0, scope: !4356)
!4401 = !DILocation(line: 2736, column: 258, scope: !4356)
!4402 = !DILocation(line: 2737, column: 13, scope: !4364)
!4403 = !DILocation(line: 2737, column: 13, scope: !4364, atomGroup: 16, atomRank: 2)
!4404 = !DILocation(line: 2737, column: 13, scope: !4364, atomGroup: 16, atomRank: 1)
!4405 = !DILocation(line: 2738, column: 40, scope: !4362, atomGroup: 17, atomRank: 2)
!4406 = !DILocation(line: 0, scope: !4362)
!4407 = !DILocation(line: 2738, column: 100, scope: !4362)
!4408 = !DILocation(line: 2739, column: 9, scope: !4363)
!4409 = !DILocation(line: 2740, column: 9, scope: !4357)
!4410 = !DILocation(line: 2741, column: 9, scope: !4357)
!4411 = !DILocation(line: 0, scope: !4027, inlinedAt: !4412)
!4412 = distinct !DILocation(line: 2742, column: 9, scope: !4357)
!4413 = !DILocation(line: 2536, column: 5, scope: !4027, inlinedAt: !4412)
!4414 = !DILocation(line: 2537, column: 5, scope: !4027, inlinedAt: !4412)
!4415 = !DILocation(line: 2538, column: 5, scope: !4027, inlinedAt: !4412)
!4416 = !DILocation(line: 2539, column: 9, scope: !4035, inlinedAt: !4412)
!4417 = !DILocation(line: 2539, column: 9, scope: !4035, inlinedAt: !4412, atomGroup: 1, atomRank: 2)
!4418 = !DILocation(line: 2539, column: 9, scope: !4035, inlinedAt: !4412, atomGroup: 1, atomRank: 1)
!4419 = !DILocation(line: 2540, column: 9, scope: !4039, inlinedAt: !4412)
!4420 = !DILocation(line: 2541, column: 5, scope: !4039, inlinedAt: !4412)
!4421 = !DILocation(line: 2743, column: 9, scope: !4357)
!4422 = !DILocation(line: 2744, column: 13, scope: !4423)
!4423 = distinct !DILexicalBlock(scope: !4357, file: !2, line: 2744, column: 13)
!4424 = !DILocation(line: 2744, column: 164, scope: !4423, atomGroup: 19, atomRank: 2)
!4425 = !DILocation(line: 2744, column: 164, scope: !4423, atomGroup: 19, atomRank: 1)
!4426 = !DILocation(line: 2745, column: 33, scope: !4427)
!4427 = distinct !DILexicalBlock(scope: !4423, file: !2, line: 2744, column: 173)
!4428 = !DILocation(line: 2745, column: 31, scope: !4427, atomGroup: 20, atomRank: 2)
!4429 = !DILocation(line: 2747, column: 17, scope: !4430, atomGroup: 22, atomRank: 2)
!4430 = distinct !DILexicalBlock(scope: !4427, file: !2, line: 2747, column: 17)
!4431 = !DILocation(line: 2747, column: 17, scope: !4430, atomGroup: 22, atomRank: 1)
!4432 = !DILocation(line: 2750, column: 13, scope: !4427)
!4433 = !DILocation(line: 2751, column: 9, scope: !4427)
!4434 = !DILocation(line: 2754, column: 13, scope: !4369)
!4435 = !DILocation(line: 2754, column: 13, scope: !4369, atomGroup: 25, atomRank: 2)
!4436 = !DILocation(line: 2754, column: 13, scope: !4369, atomGroup: 25, atomRank: 1)
!4437 = !DILocation(line: 2755, column: 40, scope: !4367, atomGroup: 26, atomRank: 2)
!4438 = !DILocation(line: 0, scope: !4367)
!4439 = !DILocation(line: 2755, column: 221, scope: !4367)
!4440 = !DILocation(line: 2756, column: 9, scope: !4368)
!4441 = !DILocation(line: 2757, column: 13, scope: !4376)
!4442 = !DILocation(line: 2757, column: 13, scope: !4376, atomGroup: 28, atomRank: 2)
!4443 = !DILocation(line: 2757, column: 13, scope: !4376, atomGroup: 28, atomRank: 1)
!4444 = !DILocation(line: 2758, column: 40, scope: !4374, atomGroup: 29, atomRank: 2)
!4445 = !DILocation(line: 0, scope: !4374)
!4446 = !DILocation(line: 2758, column: 221, scope: !4374)
!4447 = !DILocation(line: 2759, column: 9, scope: !4375)
!4448 = !DILocation(line: 2762, column: 14, scope: !4449)
!4449 = distinct !DILexicalBlock(scope: !4450, file: !2, line: 2761, column: 21)
!4450 = distinct !DILexicalBlock(scope: !4345, file: !2, line: 2761, column: 9)
!4451 = !DILocation(line: 2762, column: 21, scope: !4449, atomGroup: 32, atomRank: 1)
!4452 = !DILocation(line: 2763, column: 5, scope: !4449)
!4453 = !DILocation(line: 2764, column: 1, scope: !4345, atomGroup: 33, atomRank: 1)
!4454 = distinct !DISubprogram(name: "BtlAct_GroundBounceHandler", scope: !2, file: !2, line: 2769, type: !108, scopeLine: 2769, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !4455, keyInstructions: true)
!4455 = !{!4456, !4457, !4458, !4459, !4460, !4461, !4467}
!4456 = !DILocalVariable(name: "chr", arg: 1, scope: !4454, file: !2, line: 2769, type: !21)
!4457 = !DILocalVariable(name: "phase", arg: 2, scope: !4454, file: !2, line: 2769, type: !27)
!4458 = !DILocalVariable(name: "rate", scope: !4454, file: !2, line: 2770, type: !185)
!4459 = !DILocalVariable(name: "next", scope: !4454, file: !2, line: 2771, type: !27)
!4460 = !DILocalVariable(name: "id", scope: !4454, file: !2, line: 2772, type: !27)
!4461 = !DILocalVariable(name: "__r2l133", scope: !4462, file: !2, line: 2805, type: !27)
!4462 = distinct !DILexicalBlock(scope: !4463, file: !2, line: 2805, column: 14)
!4463 = distinct !DILexicalBlock(scope: !4464, file: !2, line: 2804, column: 191)
!4464 = distinct !DILexicalBlock(scope: !4465, file: !2, line: 2804, column: 13)
!4465 = distinct !DILexicalBlock(scope: !4466, file: !2, line: 2803, column: 21)
!4466 = distinct !DILexicalBlock(scope: !4454, file: !2, line: 2803, column: 9)
!4467 = !DILocalVariable(name: "__r2l134", scope: !4462, file: !2, line: 2805, type: !21)
!4468 = !DILocation(line: 0, scope: !4454)
!4469 = !DILocation(line: 2770, column: 62, scope: !4454)
!4470 = !DILocation(line: 2770, column: 57, scope: !4454, atomGroup: 1, atomRank: 3)
!4471 = !DILocation(line: 2770, column: 33, scope: !4454, atomGroup: 1, atomRank: 2)
!4472 = !DILocation(line: 2774, column: 15, scope: !4473, atomGroup: 2, atomRank: 1)
!4473 = distinct !DILexicalBlock(scope: !4454, file: !2, line: 2774, column: 9)
!4474 = !DILocation(line: 2775, column: 13, scope: !4475)
!4475 = distinct !DILexicalBlock(scope: !4476, file: !2, line: 2775, column: 13)
!4476 = distinct !DILexicalBlock(scope: !4473, file: !2, line: 2774, column: 21)
!4477 = !DILocation(line: 2775, column: 13, scope: !4475, atomGroup: 3, atomRank: 2)
!4478 = !DILocation(line: 2775, column: 13, scope: !4475, atomGroup: 3, atomRank: 1)
!4479 = !DILocation(line: 2776, column: 26, scope: !4480)
!4480 = distinct !DILexicalBlock(scope: !4475, file: !2, line: 2775, column: 41)
!4481 = !DILocation(line: 2776, column: 26, scope: !4480, atomGroup: 4, atomRank: 2)
!4482 = !DILocation(line: 2776, column: 26, scope: !4480, atomGroup: 4, atomRank: 1)
!4483 = !DILocation(line: 2777, column: 9, scope: !4480)
!4484 = !DILocation(line: 2778, column: 9, scope: !4476)
!4485 = !DILocation(line: 2779, column: 15, scope: !4476, atomGroup: 5, atomRank: 1)
!4486 = !DILocation(line: 2781, column: 15, scope: !4487, atomGroup: 6, atomRank: 1)
!4487 = distinct !DILexicalBlock(scope: !4454, file: !2, line: 2781, column: 9)
!4488 = !DILocation(line: 2782, column: 9, scope: !4489)
!4489 = distinct !DILexicalBlock(scope: !4487, file: !2, line: 2781, column: 21)
!4490 = !DILocation(line: 2783, column: 17, scope: !4489, atomGroup: 7, atomRank: 2)
!4491 = !DILocation(line: 2783, column: 9, scope: !4489, atomGroup: 7, atomRank: 1)
!4492 = !DILocation(line: 2785, column: 17, scope: !4493)
!4493 = distinct !DILexicalBlock(scope: !4489, file: !2, line: 2783, column: 161)
!4494 = !DILocation(line: 2786, column: 17, scope: !4493, atomGroup: 8, atomRank: 1)
!4495 = !DILocation(line: 2788, column: 21, scope: !4496)
!4496 = distinct !DILexicalBlock(scope: !4493, file: !2, line: 2788, column: 21)
!4497 = !DILocation(line: 2788, column: 21, scope: !4496, atomGroup: 9, atomRank: 2)
!4498 = !DILocation(line: 2788, column: 21, scope: !4496, atomGroup: 9, atomRank: 1)
!4499 = !DILocation(line: 2789, column: 21, scope: !4500)
!4500 = distinct !DILexicalBlock(scope: !4496, file: !2, line: 2788, column: 194)
!4501 = !DILocation(line: 2789, column: 34, scope: !4500, atomGroup: 10, atomRank: 1)
!4502 = !DILocation(line: 2790, column: 17, scope: !4500)
!4503 = !DILocation(line: 2793, column: 285, scope: !4489)
!4504 = !DILocation(line: 2793, column: 298, scope: !4489)
!4505 = !DILocation(line: 2793, column: 284, scope: !4489)
!4506 = !DILocation(line: 2793, column: 9, scope: !4489)
!4507 = !DILocation(line: 2794, column: 9, scope: !4489)
!4508 = !DILocation(line: 0, scope: !4027, inlinedAt: !4509)
!4509 = distinct !DILocation(line: 2795, column: 9, scope: !4489)
!4510 = !DILocation(line: 2536, column: 5, scope: !4027, inlinedAt: !4509)
!4511 = !DILocation(line: 2537, column: 5, scope: !4027, inlinedAt: !4509)
!4512 = !DILocation(line: 2538, column: 5, scope: !4027, inlinedAt: !4509)
!4513 = !DILocation(line: 2539, column: 9, scope: !4035, inlinedAt: !4509)
!4514 = !DILocation(line: 2539, column: 9, scope: !4035, inlinedAt: !4509, atomGroup: 1, atomRank: 2)
!4515 = !DILocation(line: 2539, column: 9, scope: !4035, inlinedAt: !4509, atomGroup: 1, atomRank: 1)
!4516 = !DILocation(line: 2540, column: 9, scope: !4039, inlinedAt: !4509)
!4517 = !DILocation(line: 2541, column: 5, scope: !4039, inlinedAt: !4509)
!4518 = !DILocation(line: 2796, column: 9, scope: !4489)
!4519 = !DILocation(line: 2797, column: 13, scope: !4520)
!4520 = distinct !DILexicalBlock(scope: !4489, file: !2, line: 2797, column: 13)
!4521 = !DILocation(line: 2797, column: 13, scope: !4520, atomGroup: 12, atomRank: 2)
!4522 = !DILocation(line: 2797, column: 13, scope: !4520, atomGroup: 12, atomRank: 1)
!4523 = !DILocation(line: 2798, column: 17, scope: !4524)
!4524 = distinct !DILexicalBlock(scope: !4525, file: !2, line: 2798, column: 17)
!4525 = distinct !DILexicalBlock(scope: !4520, file: !2, line: 2797, column: 37)
!4526 = !DILocation(line: 2798, column: 17, scope: !4524, atomGroup: 13, atomRank: 2)
!4527 = !DILocation(line: 2798, column: 17, scope: !4524, atomGroup: 13, atomRank: 1)
!4528 = !DILocation(line: 2799, column: 17, scope: !4529)
!4529 = distinct !DILexicalBlock(scope: !4524, file: !2, line: 2798, column: 191)
!4530 = !DILocation(line: 2800, column: 13, scope: !4529)
!4531 = !DILocation(line: 2804, column: 13, scope: !4464)
!4532 = !DILocation(line: 2804, column: 13, scope: !4464, atomGroup: 15, atomRank: 2)
!4533 = !DILocation(line: 2804, column: 13, scope: !4464, atomGroup: 15, atomRank: 1)
!4534 = !DILocation(line: 2805, column: 40, scope: !4462, atomGroup: 16, atomRank: 2)
!4535 = !DILocation(line: 0, scope: !4462)
!4536 = !DILocation(line: 2805, column: 221, scope: !4462)
!4537 = !DILocation(line: 2806, column: 9, scope: !4463)
!4538 = !DILocation(line: 2807, column: 13, scope: !4539)
!4539 = distinct !DILexicalBlock(scope: !4465, file: !2, line: 2807, column: 13)
!4540 = !DILocation(line: 2807, column: 13, scope: !4539, atomGroup: 18, atomRank: 2)
!4541 = !DILocation(line: 2807, column: 13, scope: !4539, atomGroup: 18, atomRank: 1)
!4542 = !DILocation(line: 2809, column: 17, scope: !4543)
!4543 = distinct !DILexicalBlock(scope: !4544, file: !2, line: 2809, column: 17)
!4544 = distinct !DILexicalBlock(scope: !4539, file: !2, line: 2807, column: 27)
!4545 = !DILocation(line: 2809, column: 17, scope: !4543, atomGroup: 20, atomRank: 2)
!4546 = !DILocation(line: 0, scope: !4543)
!4547 = !DILocation(line: 2809, column: 17, scope: !4543, atomGroup: 20, atomRank: 1)
!4548 = !DILocation(line: 2810, column: 24, scope: !4549, atomGroup: 21, atomRank: 2)
!4549 = distinct !DILexicalBlock(scope: !4543, file: !2, line: 2809, column: 190)
!4550 = !DILocation(line: 2811, column: 13, scope: !4549)
!4551 = !DILocation(line: 2811, column: 24, scope: !4552, atomGroup: 22, atomRank: 1)
!4552 = distinct !DILexicalBlock(scope: !4543, file: !2, line: 2811, column: 24)
!4553 = !DILocation(line: 2812, column: 22, scope: !4554)
!4554 = distinct !DILexicalBlock(scope: !4555, file: !2, line: 2812, column: 21)
!4555 = distinct !DILexicalBlock(scope: !4552, file: !2, line: 2811, column: 45)
!4556 = !DILocation(line: 2812, column: 22, scope: !4554, atomGroup: 23, atomRank: 2)
!4557 = !DILocation(line: 2812, column: 21, scope: !4554, atomGroup: 23, atomRank: 1)
!4558 = !DILocation(line: 2814, column: 25, scope: !4559)
!4559 = distinct !DILexicalBlock(scope: !4560, file: !2, line: 2814, column: 25)
!4560 = distinct !DILexicalBlock(scope: !4554, file: !2, line: 2812, column: 196)
!4561 = !DILocation(line: 2814, column: 25, scope: !4559, atomGroup: 25, atomRank: 2)
!4562 = !DILocation(line: 2817, column: 25, scope: !4563)
!4563 = distinct !DILexicalBlock(scope: !4560, file: !2, line: 2817, column: 25)
!4564 = !DILocation(line: 2817, column: 25, scope: !4563, atomGroup: 27, atomRank: 2)
!4565 = !DILocation(line: 2817, column: 25, scope: !4563, atomGroup: 27, atomRank: 1)
!4566 = !DILocation(line: 2820, column: 25, scope: !4567)
!4567 = distinct !DILexicalBlock(scope: !4560, file: !2, line: 2820, column: 25)
!4568 = !DILocation(line: 2820, column: 25, scope: !4567, atomGroup: 29, atomRank: 2)
!4569 = !DILocation(line: 2820, column: 25, scope: !4567, atomGroup: 29, atomRank: 1)
!4570 = !DILocation(line: 2823, column: 25, scope: !4571)
!4571 = distinct !DILexicalBlock(scope: !4560, file: !2, line: 2823, column: 25)
!4572 = !DILocation(line: 2823, column: 25, scope: !4571, atomGroup: 31, atomRank: 2)
!4573 = !DILocation(line: 2823, column: 25, scope: !4571, atomGroup: 31, atomRank: 1)
!4574 = !DILocation(line: 2826, column: 28, scope: !4575, atomGroup: 33, atomRank: 2)
!4575 = distinct !DILexicalBlock(scope: !4560, file: !2, line: 2826, column: 25)
!4576 = !DILocation(line: 2826, column: 28, scope: !4575, atomGroup: 33, atomRank: 1)
!4577 = !DILocation(line: 2827, column: 29, scope: !4578)
!4578 = distinct !DILexicalBlock(scope: !4579, file: !2, line: 2827, column: 29)
!4579 = distinct !DILexicalBlock(scope: !4575, file: !2, line: 2826, column: 34)
!4580 = !DILocation(line: 2827, column: 42, scope: !4578)
!4581 = !DILocation(line: 2827, column: 42, scope: !4578, atomGroup: 34, atomRank: 2)
!4582 = !DILocation(line: 2827, column: 42, scope: !4578, atomGroup: 34, atomRank: 1)
!4583 = !DILocation(line: 2828, column: 249, scope: !4584)
!4584 = distinct !DILexicalBlock(scope: !4578, file: !2, line: 2827, column: 47)
!4585 = !DILocation(line: 2828, column: 445, scope: !4584)
!4586 = !DILocation(line: 2828, column: 449, scope: !4584)
!4587 = !DILocation(line: 2828, column: 231, scope: !4584, atomGroup: 35, atomRank: 2)
!4588 = !DILocation(line: 2828, column: 29, scope: !4584)
!4589 = !DILocation(line: 2828, column: 225, scope: !4584)
!4590 = !DILocation(line: 2828, column: 229, scope: !4584, atomGroup: 35, atomRank: 1)
!4591 = !DILocation(line: 2829, column: 25, scope: !4584)
!4592 = !DILocation(line: 0, scope: !4544)
!4593 = !DILocation(line: 2834, column: 13, scope: !4544)
!4594 = !DILocation(line: 2835, column: 9, scope: !4544)
!4595 = !DILocation(line: 2837, column: 1, scope: !4454, atomGroup: 37, atomRank: 1)
!4596 = !DISubprogram(name: "BtlChar_IsStage4Or27", scope: !2, file: !2, line: 1891, type: !4173, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4597 = !DISubprogram(name: "BtlInput_IsHeld", scope: !2, file: !2, line: 1901, type: !117, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4598 = !DISubprogram(name: "BtlUtil_WrapAngle", scope: !2, file: !2, line: 1883, type: !4599, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4599 = !DISubroutineType(types: !4600)
!4600 = !{!15, !15}
!4601 = distinct !DISubprogram(name: "BtlAct_LaunchedHandler", scope: !2, file: !2, line: 2844, type: !108, scopeLine: 2844, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !4602, keyInstructions: true)
!4602 = !{!4603, !4604, !4605, !4611, !4612, !4618}
!4603 = !DILocalVariable(name: "chr", arg: 1, scope: !4601, file: !2, line: 2844, type: !21)
!4604 = !DILocalVariable(name: "phase", arg: 2, scope: !4601, file: !2, line: 2844, type: !27)
!4605 = !DILocalVariable(name: "__r2l135", scope: !4606, file: !2, line: 2872, type: !27)
!4606 = distinct !DILexicalBlock(scope: !4607, file: !2, line: 2872, column: 14)
!4607 = distinct !DILexicalBlock(scope: !4608, file: !2, line: 2871, column: 191)
!4608 = distinct !DILexicalBlock(scope: !4609, file: !2, line: 2871, column: 13)
!4609 = distinct !DILexicalBlock(scope: !4610, file: !2, line: 2870, column: 21)
!4610 = distinct !DILexicalBlock(scope: !4601, file: !2, line: 2870, column: 9)
!4611 = !DILocalVariable(name: "__r2l136", scope: !4606, file: !2, line: 2872, type: !21)
!4612 = !DILocalVariable(name: "__r2l137", scope: !4613, file: !2, line: 2913, type: !27)
!4613 = distinct !DILexicalBlock(scope: !4614, file: !2, line: 2913, column: 18)
!4614 = distinct !DILexicalBlock(scope: !4615, file: !2, line: 2912, column: 191)
!4615 = distinct !DILexicalBlock(scope: !4616, file: !2, line: 2912, column: 17)
!4616 = distinct !DILexicalBlock(scope: !4617, file: !2, line: 2874, column: 165)
!4617 = distinct !DILexicalBlock(scope: !4609, file: !2, line: 2874, column: 13)
!4618 = !DILocalVariable(name: "__r2l138", scope: !4613, file: !2, line: 2913, type: !21)
!4619 = !DILocation(line: 0, scope: !4601)
!4620 = !DILocation(line: 2845, column: 15, scope: !4621, atomGroup: 1, atomRank: 1)
!4621 = distinct !DILexicalBlock(scope: !4601, file: !2, line: 2845, column: 9)
!4622 = !DILocation(line: 2846, column: 13, scope: !4623)
!4623 = distinct !DILexicalBlock(scope: !4624, file: !2, line: 2846, column: 13)
!4624 = distinct !DILexicalBlock(scope: !4621, file: !2, line: 2845, column: 21)
!4625 = !DILocation(line: 2846, column: 13, scope: !4623, atomGroup: 2, atomRank: 2)
!4626 = !DILocation(line: 2846, column: 13, scope: !4623, atomGroup: 2, atomRank: 1)
!4627 = !DILocation(line: 2847, column: 18, scope: !4628)
!4628 = distinct !DILexicalBlock(scope: !4623, file: !2, line: 2846, column: 41)
!4629 = !DILocation(line: 2847, column: 26, scope: !4628)
!4630 = !DILocation(line: 2847, column: 26, scope: !4628, atomGroup: 3, atomRank: 2)
!4631 = !DILocation(line: 2847, column: 26, scope: !4628, atomGroup: 3, atomRank: 1)
!4632 = !DILocation(line: 2848, column: 9, scope: !4628)
!4633 = !DILocation(line: 2849, column: 9, scope: !4624)
!4634 = !DILocation(line: 2850, column: 223, scope: !4624)
!4635 = !DILocation(line: 2850, column: 230, scope: !4624)
!4636 = !DILocation(line: 2850, column: 246, scope: !4624)
!4637 = !DILocation(line: 2850, column: 263, scope: !4624, atomGroup: 4, atomRank: 2)
!4638 = !DILocation(line: 2850, column: 9, scope: !4624)
!4639 = !DILocation(line: 2850, column: 205, scope: !4624)
!4640 = !DILocation(line: 2850, column: 215, scope: !4624, atomGroup: 4, atomRank: 1)
!4641 = !DILocation(line: 2851, column: 9, scope: !4624)
!4642 = !DILocation(line: 2853, column: 15, scope: !4643, atomGroup: 5, atomRank: 1)
!4643 = distinct !DILexicalBlock(scope: !4601, file: !2, line: 2853, column: 9)
!4644 = !DILocation(line: 2854, column: 9, scope: !4645)
!4645 = distinct !DILexicalBlock(scope: !4643, file: !2, line: 2853, column: 21)
!4646 = !DILocation(line: 2855, column: 17, scope: !4645, atomGroup: 6, atomRank: 2)
!4647 = !DILocation(line: 2855, column: 9, scope: !4645, atomGroup: 6, atomRank: 1)
!4648 = !DILocation(line: 2857, column: 17, scope: !4649)
!4649 = distinct !DILexicalBlock(scope: !4645, file: !2, line: 2855, column: 161)
!4650 = !DILocation(line: 2858, column: 21, scope: !4651)
!4651 = distinct !DILexicalBlock(scope: !4649, file: !2, line: 2858, column: 21)
!4652 = !DILocation(line: 2858, column: 217, scope: !4651)
!4653 = !DILocation(line: 2858, column: 227, scope: !4651, atomGroup: 7, atomRank: 2)
!4654 = !DILocation(line: 2858, column: 227, scope: !4651, atomGroup: 7, atomRank: 1)
!4655 = !DILocation(line: 2859, column: 21, scope: !4656)
!4656 = distinct !DILexicalBlock(scope: !4651, file: !2, line: 2858, column: 237)
!4657 = !DILocation(line: 2860, column: 17, scope: !4656)
!4658 = !DILocation(line: 2863, column: 17, scope: !4649)
!4659 = !DILocation(line: 2864, column: 17, scope: !4649, atomGroup: 9, atomRank: 1)
!4660 = !DILocation(line: 2866, column: 290, scope: !4645)
!4661 = !DILocation(line: 2866, column: 285, scope: !4645)
!4662 = !DILocation(line: 2866, column: 298, scope: !4645)
!4663 = !DILocation(line: 2866, column: 284, scope: !4645)
!4664 = !DILocation(line: 2866, column: 9, scope: !4645)
!4665 = !DILocation(line: 0, scope: !4027, inlinedAt: !4666)
!4666 = distinct !DILocation(line: 2867, column: 9, scope: !4645)
!4667 = !DILocation(line: 2536, column: 5, scope: !4027, inlinedAt: !4666)
!4668 = !DILocation(line: 2537, column: 5, scope: !4027, inlinedAt: !4666)
!4669 = !DILocation(line: 2538, column: 5, scope: !4027, inlinedAt: !4666)
!4670 = !DILocation(line: 2539, column: 9, scope: !4035, inlinedAt: !4666)
!4671 = !DILocation(line: 2539, column: 9, scope: !4035, inlinedAt: !4666, atomGroup: 1, atomRank: 2)
!4672 = !DILocation(line: 2539, column: 9, scope: !4035, inlinedAt: !4666, atomGroup: 1, atomRank: 1)
!4673 = !DILocation(line: 2540, column: 9, scope: !4039, inlinedAt: !4666)
!4674 = !DILocation(line: 2541, column: 5, scope: !4039, inlinedAt: !4666)
!4675 = !DILocation(line: 2868, column: 9, scope: !4645)
!4676 = !DILocation(line: 2870, column: 15, scope: !4610, atomGroup: 10, atomRank: 1)
!4677 = !DILocation(line: 2871, column: 13, scope: !4608)
!4678 = !DILocation(line: 2871, column: 13, scope: !4608, atomGroup: 11, atomRank: 2)
!4679 = !DILocation(line: 2871, column: 13, scope: !4608, atomGroup: 11, atomRank: 1)
!4680 = !DILocation(line: 2872, column: 40, scope: !4606, atomGroup: 12, atomRank: 2)
!4681 = !DILocation(line: 0, scope: !4606)
!4682 = !DILocation(line: 2872, column: 221, scope: !4606)
!4683 = !DILocation(line: 2873, column: 9, scope: !4607)
!4684 = !DILocation(line: 2874, column: 13, scope: !4617)
!4685 = !DILocation(line: 2874, column: 156, scope: !4617, atomGroup: 14, atomRank: 2)
!4686 = !DILocation(line: 2874, column: 156, scope: !4617, atomGroup: 14, atomRank: 1)
!4687 = !DILocation(line: 2875, column: 17, scope: !4688)
!4688 = distinct !DILexicalBlock(scope: !4616, file: !2, line: 2875, column: 17)
!4689 = !DILocation(line: 2875, column: 47, scope: !4688, atomGroup: 15, atomRank: 2)
!4690 = !DILocation(line: 2875, column: 63, scope: !4688, atomGroup: 15, atomRank: 1)
!4691 = !DILocation(line: 2875, column: 66, scope: !4688)
!4692 = !DILocation(line: 2875, column: 66, scope: !4688, atomGroup: 16, atomRank: 2)
!4693 = !DILocation(line: 2875, column: 63, scope: !4688, atomGroup: 16, atomRank: 1)
!4694 = !DILocation(line: 2876, column: 22, scope: !4695)
!4695 = distinct !DILexicalBlock(scope: !4696, file: !2, line: 2876, column: 21)
!4696 = distinct !DILexicalBlock(scope: !4688, file: !2, line: 2875, column: 117)
!4697 = !DILocation(line: 2876, column: 22, scope: !4695, atomGroup: 17, atomRank: 2)
!4698 = !DILocation(line: 2876, column: 45, scope: !4695, atomGroup: 17, atomRank: 1)
!4699 = !DILocation(line: 2876, column: 48, scope: !4695)
!4700 = !DILocation(line: 2876, column: 71, scope: !4695, atomGroup: 18, atomRank: 2)
!4701 = !DILocation(line: 2876, column: 45, scope: !4695, atomGroup: 18, atomRank: 1)
!4702 = !DILocation(line: 2877, column: 21, scope: !4703)
!4703 = distinct !DILexicalBlock(scope: !4695, file: !2, line: 2876, column: 91)
!4704 = !DILocation(line: 2878, column: 25, scope: !4705)
!4705 = distinct !DILexicalBlock(scope: !4703, file: !2, line: 2878, column: 25)
!4706 = !DILocation(line: 2878, column: 25, scope: !4705, atomGroup: 19, atomRank: 2)
!4707 = !DILocation(line: 2878, column: 45, scope: !4705, atomGroup: 19, atomRank: 1)
!4708 = !DILocation(line: 2878, column: 49, scope: !4705)
!4709 = !DILocation(line: 2878, column: 49, scope: !4705, atomGroup: 20, atomRank: 2)
!4710 = !DILocation(line: 2878, column: 222, scope: !4705, atomGroup: 20, atomRank: 1)
!4711 = !DILocation(line: 2878, column: 225, scope: !4705)
!4712 = !DILocation(line: 2878, column: 225, scope: !4705, atomGroup: 21, atomRank: 2)
!4713 = !DILocation(line: 2878, column: 222, scope: !4705, atomGroup: 21, atomRank: 1)
!4714 = !DILocation(line: 2879, column: 30, scope: !4715)
!4715 = distinct !DILexicalBlock(scope: !4716, file: !2, line: 2879, column: 29)
!4716 = distinct !DILexicalBlock(scope: !4705, file: !2, line: 2878, column: 253)
!4717 = !DILocation(line: 2879, column: 30, scope: !4715, atomGroup: 22, atomRank: 2)
!4718 = !DILocation(line: 2885, column: 28, scope: !4719)
!4719 = distinct !DILexicalBlock(scope: !4695, file: !2, line: 2885, column: 28)
!4720 = !DILocation(line: 2885, column: 28, scope: !4719, atomGroup: 23, atomRank: 2)
!4721 = !DILocation(line: 2885, column: 28, scope: !4719, atomGroup: 23, atomRank: 1)
!4722 = !DILocation(line: 0, scope: !4695)
!4723 = !DILocation(line: 2889, column: 17, scope: !4724)
!4724 = distinct !DILexicalBlock(scope: !4616, file: !2, line: 2889, column: 17)
!4725 = !DILocation(line: 2889, column: 17, scope: !4724, atomGroup: 24, atomRank: 2)
!4726 = !DILocation(line: 2889, column: 17, scope: !4724, atomGroup: 24, atomRank: 1)
!4727 = !DILocation(line: 2890, column: 52, scope: !4728)
!4728 = distinct !DILexicalBlock(scope: !4729, file: !2, line: 2890, column: 21)
!4729 = distinct !DILexicalBlock(scope: !4724, file: !2, line: 2889, column: 67)
!4730 = !DILocation(line: 2890, column: 235, scope: !4728)
!4731 = !DILocation(line: 2890, column: 244, scope: !4728)
!4732 = !DILocation(line: 2890, column: 253, scope: !4728)
!4733 = !DILocation(line: 2890, column: 253, scope: !4728, atomGroup: 25, atomRank: 2)
!4734 = !DILocation(line: 2890, column: 253, scope: !4728, atomGroup: 25, atomRank: 1)
!4735 = !DILocation(line: 2891, column: 25, scope: !4736)
!4736 = distinct !DILexicalBlock(scope: !4737, file: !2, line: 2891, column: 25)
!4737 = distinct !DILexicalBlock(scope: !4728, file: !2, line: 2890, column: 261)
!4738 = !DILocation(line: 2891, column: 25, scope: !4736, atomGroup: 26, atomRank: 2)
!4739 = !DILocation(line: 2896, column: 33, scope: !4740)
!4740 = distinct !DILexicalBlock(scope: !4728, file: !2, line: 2896, column: 28)
!4741 = !DILocation(line: 2896, column: 28, scope: !4740)
!4742 = !DILocation(line: 2896, column: 41, scope: !4740)
!4743 = !DILocation(line: 2896, column: 41, scope: !4740, atomGroup: 27, atomRank: 2)
!4744 = !DILocation(line: 2896, column: 41, scope: !4740, atomGroup: 27, atomRank: 1)
!4745 = !DILocation(line: 2897, column: 21, scope: !4746)
!4746 = distinct !DILexicalBlock(scope: !4740, file: !2, line: 2896, column: 46)
!4747 = !DILocation(line: 2898, column: 25, scope: !4748)
!4748 = distinct !DILexicalBlock(scope: !4746, file: !2, line: 2898, column: 25)
!4749 = !DILocation(line: 2898, column: 25, scope: !4748, atomGroup: 28, atomRank: 2)
!4750 = !DILocation(line: 2898, column: 45, scope: !4748, atomGroup: 28, atomRank: 1)
!4751 = !DILocation(line: 2898, column: 49, scope: !4748)
!4752 = !DILocation(line: 2898, column: 49, scope: !4748, atomGroup: 29, atomRank: 2)
!4753 = !DILocation(line: 2898, column: 222, scope: !4748, atomGroup: 29, atomRank: 1)
!4754 = !DILocation(line: 2898, column: 225, scope: !4748)
!4755 = !DILocation(line: 2898, column: 225, scope: !4748, atomGroup: 30, atomRank: 2)
!4756 = !DILocation(line: 2898, column: 222, scope: !4748, atomGroup: 30, atomRank: 1)
!4757 = !DILocation(line: 2899, column: 30, scope: !4758)
!4758 = distinct !DILexicalBlock(scope: !4759, file: !2, line: 2899, column: 29)
!4759 = distinct !DILexicalBlock(scope: !4748, file: !2, line: 2898, column: 253)
!4760 = !DILocation(line: 2899, column: 30, scope: !4758, atomGroup: 31, atomRank: 2)
!4761 = !DILocation(line: 2906, column: 21, scope: !4762)
!4762 = distinct !DILexicalBlock(scope: !4740, file: !2, line: 2905, column: 24)
!4763 = !DILocation(line: 2907, column: 25, scope: !4764)
!4764 = distinct !DILexicalBlock(scope: !4762, file: !2, line: 2907, column: 25)
!4765 = !DILocation(line: 2907, column: 25, scope: !4764, atomGroup: 32, atomRank: 2)
!4766 = !DILocation(line: 2907, column: 45, scope: !4764, atomGroup: 32, atomRank: 1)
!4767 = !DILocation(line: 2907, column: 49, scope: !4764)
!4768 = !DILocation(line: 2907, column: 49, scope: !4764, atomGroup: 33, atomRank: 2)
!4769 = !DILocation(line: 2907, column: 222, scope: !4764, atomGroup: 33, atomRank: 1)
!4770 = !DILocation(line: 2907, column: 225, scope: !4764)
!4771 = !DILocation(line: 2907, column: 225, scope: !4764, atomGroup: 34, atomRank: 2)
!4772 = !DILocation(line: 2907, column: 222, scope: !4764, atomGroup: 34, atomRank: 1)
!4773 = !DILocation(line: 0, scope: !4728)
!4774 = !DILocation(line: 2912, column: 17, scope: !4615)
!4775 = !DILocation(line: 2912, column: 17, scope: !4615, atomGroup: 35, atomRank: 2)
!4776 = !DILocation(line: 2912, column: 17, scope: !4615, atomGroup: 35, atomRank: 1)
!4777 = !DILocation(line: 2913, column: 44, scope: !4613, atomGroup: 36, atomRank: 2)
!4778 = !DILocation(line: 0, scope: !4613)
!4779 = !DILocation(line: 2913, column: 102, scope: !4613)
!4780 = !DILocation(line: 2914, column: 13, scope: !4614)
!4781 = !DILocation(line: 2915, column: 17, scope: !4782)
!4782 = distinct !DILexicalBlock(scope: !4616, file: !2, line: 2915, column: 17)
!4783 = !DILocation(line: 2915, column: 17, scope: !4782, atomGroup: 38, atomRank: 2)
!4784 = !DILocation(line: 2915, column: 17, scope: !4782, atomGroup: 38, atomRank: 1)
!4785 = !DILocation(line: 2916, column: 21, scope: !4786)
!4786 = distinct !DILexicalBlock(scope: !4787, file: !2, line: 2916, column: 21)
!4787 = distinct !DILexicalBlock(scope: !4782, file: !2, line: 2915, column: 191)
!4788 = !DILocation(line: 2916, column: 21, scope: !4786, atomGroup: 39, atomRank: 2)
!4789 = !DILocation(line: 2916, column: 21, scope: !4786, atomGroup: 39, atomRank: 1)
!4790 = !DILocation(line: 2917, column: 21, scope: !4791)
!4791 = distinct !DILexicalBlock(scope: !4786, file: !2, line: 2916, column: 42)
!4792 = !DILocation(line: 2918, column: 17, scope: !4791)
!4793 = !DILocation(line: 2920, column: 17, scope: !4794)
!4794 = distinct !DILexicalBlock(scope: !4616, file: !2, line: 2920, column: 17)
!4795 = !DILocation(line: 2920, column: 17, scope: !4794, atomGroup: 40, atomRank: 2)
!4796 = !DILocation(line: 2920, column: 17, scope: !4794, atomGroup: 40, atomRank: 1)
!4797 = !DILocation(line: 2921, column: 21, scope: !4798)
!4798 = distinct !DILexicalBlock(scope: !4799, file: !2, line: 2921, column: 21)
!4799 = distinct !DILexicalBlock(scope: !4794, file: !2, line: 2920, column: 41)
!4800 = !DILocation(line: 2921, column: 21, scope: !4798, atomGroup: 41, atomRank: 2)
!4801 = !DILocation(line: 2921, column: 21, scope: !4798, atomGroup: 41, atomRank: 1)
!4802 = !DILocation(line: 2922, column: 25, scope: !4803)
!4803 = distinct !DILexicalBlock(scope: !4804, file: !2, line: 2922, column: 25)
!4804 = distinct !DILexicalBlock(scope: !4798, file: !2, line: 2921, column: 195)
!4805 = !DILocation(line: 2922, column: 25, scope: !4803, atomGroup: 42, atomRank: 2)
!4806 = !DILocation(line: 2922, column: 25, scope: !4803, atomGroup: 42, atomRank: 1)
!4807 = !DILocation(line: 2923, column: 25, scope: !4808)
!4808 = distinct !DILexicalBlock(scope: !4803, file: !2, line: 2922, column: 46)
!4809 = !DILocation(line: 2924, column: 21, scope: !4808)
!4810 = !DILocation(line: 2928, column: 18, scope: !4811)
!4811 = distinct !DILexicalBlock(scope: !4609, file: !2, line: 2928, column: 13)
!4812 = !DILocation(line: 2928, column: 30, scope: !4811, atomGroup: 43, atomRank: 2)
!4813 = !DILocation(line: 2928, column: 30, scope: !4811, atomGroup: 43, atomRank: 1)
!4814 = !DILocation(line: 2929, column: 17, scope: !4815)
!4815 = distinct !DILexicalBlock(scope: !4816, file: !2, line: 2929, column: 17)
!4816 = distinct !DILexicalBlock(scope: !4811, file: !2, line: 2928, column: 35)
!4817 = !DILocation(line: 2929, column: 17, scope: !4815, atomGroup: 44, atomRank: 2)
!4818 = !DILocation(line: 2929, column: 17, scope: !4815, atomGroup: 44, atomRank: 1)
!4819 = !DILocation(line: 2930, column: 21, scope: !4820)
!4820 = distinct !DILexicalBlock(scope: !4821, file: !2, line: 2930, column: 21)
!4821 = distinct !DILexicalBlock(scope: !4815, file: !2, line: 2929, column: 38)
!4822 = !DILocation(line: 2930, column: 21, scope: !4820, atomGroup: 45, atomRank: 2)
!4823 = !DILocation(line: 2930, column: 21, scope: !4820, atomGroup: 45, atomRank: 1)
!4824 = !DILocation(line: 2931, column: 21, scope: !4825)
!4825 = distinct !DILexicalBlock(scope: !4820, file: !2, line: 2930, column: 222)
!4826 = !DILocation(line: 2932, column: 17, scope: !4825)
!4827 = !DILocation(line: 2933, column: 21, scope: !4828)
!4828 = distinct !DILexicalBlock(scope: !4821, file: !2, line: 2933, column: 21)
!4829 = !DILocation(line: 2933, column: 21, scope: !4828, atomGroup: 46, atomRank: 2)
!4830 = !DILocation(line: 2933, column: 21, scope: !4828, atomGroup: 46, atomRank: 1)
!4831 = !DILocation(line: 2934, column: 21, scope: !4832)
!4832 = distinct !DILexicalBlock(scope: !4828, file: !2, line: 2933, column: 222)
!4833 = !DILocation(line: 2935, column: 21, scope: !4832)
!4834 = !DILocation(line: 2936, column: 17, scope: !4832)
!4835 = !DILocation(line: 2940, column: 1, scope: !4601, atomGroup: 47, atomRank: 1)
!4836 = !DISubprogram(name: "BtlAct_GetFramesToGround", scope: !2, file: !2, line: 1956, type: !122, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4837 = !DISubprogram(name: "BtlMove_IsHeadingIntoFloor", scope: !2, file: !2, line: 1931, type: !4838, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4838 = !DISubroutineType(types: !4839)
!4839 = !{!27, !21, !15}
!4840 = !DISubprogram(name: "BtlAct_GetGroundY", scope: !2, file: !2, line: 1954, type: !122, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4841 = !DISubprogram(name: "BtlParam_CanFly", scope: !2, file: !2, line: 1979, type: !125, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4842 = !DISubprogram(name: "BtlMove_IsHeadingIntoWall", scope: !2, file: !2, line: 1932, type: !4838, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4843 = !DISubprogram(name: "BtlAct_GetDownAction", scope: !2, file: !2, line: 1978, type: !125, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4844 = distinct !DISubprogram(name: "BtlAct_ActionCFtoD1", scope: !2, file: !2, line: 2946, type: !108, scopeLine: 2946, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !4845, keyInstructions: true)
!4845 = !{!4846, !4847, !4848, !4849, !4850, !4851, !4852, !4853, !4857, !4858, !4859, !4860, !4868}
!4846 = !DILocalVariable(name: "chr", arg: 1, scope: !4844, file: !2, line: 2946, type: !21)
!4847 = !DILocalVariable(name: "phase", arg: 2, scope: !4844, file: !2, line: 2946, type: !27)
!4848 = !DILocalVariable(name: "anim", scope: !4844, file: !2, line: 2947, type: !27)
!4849 = !DILocalVariable(name: "air", scope: !4844, file: !2, line: 2948, type: !27)
!4850 = !DILocalVariable(name: "pos", scope: !4844, file: !2, line: 2949, type: !130)
!4851 = !DILocalVariable(name: "speed", scope: !4844, file: !2, line: 2950, type: !15)
!4852 = !DILocalVariable(name: "end", scope: !4844, file: !2, line: 2951, type: !27)
!4853 = !DILocalVariable(name: "__r2l139", scope: !4854, file: !2, line: 2990, type: !17)
!4854 = distinct !DILexicalBlock(scope: !4855, file: !2, line: 2990, column: 10)
!4855 = distinct !DILexicalBlock(scope: !4856, file: !2, line: 2976, column: 21)
!4856 = distinct !DILexicalBlock(scope: !4844, file: !2, line: 2976, column: 9)
!4857 = !DILocalVariable(name: "__r2l140", scope: !4854, file: !2, line: 2990, type: !15)
!4858 = !DILocalVariable(name: "__r2l141", scope: !4854, file: !2, line: 2990, type: !28)
!4859 = !DILocalVariable(name: "__r2l142", scope: !4854, file: !2, line: 2990, type: !21)
!4860 = !DILocalVariable(name: "__r2l143", scope: !4861, file: !2, line: 3006, type: !27)
!4861 = distinct !DILexicalBlock(scope: !4862, file: !2, line: 3006, column: 18)
!4862 = distinct !DILexicalBlock(scope: !4863, file: !2, line: 3005, column: 195)
!4863 = distinct !DILexicalBlock(scope: !4864, file: !2, line: 3005, column: 17)
!4864 = distinct !DILexicalBlock(scope: !4865, file: !2, line: 3000, column: 34)
!4865 = distinct !DILexicalBlock(scope: !4866, file: !2, line: 3000, column: 13)
!4866 = distinct !DILexicalBlock(scope: !4867, file: !2, line: 2999, column: 21)
!4867 = distinct !DILexicalBlock(scope: !4844, file: !2, line: 2999, column: 9)
!4868 = !DILocalVariable(name: "__r2l144", scope: !4861, file: !2, line: 3006, type: !21)
!4869 = !DILocation(line: 0, scope: !4844)
!4870 = !DILocation(line: 2953, column: 15, scope: !4871, atomGroup: 1, atomRank: 1)
!4871 = distinct !DILexicalBlock(scope: !4844, file: !2, line: 2953, column: 9)
!4872 = !DILocation(line: 2955, column: 15, scope: !4873, atomGroup: 3, atomRank: 2)
!4873 = distinct !DILexicalBlock(scope: !4871, file: !2, line: 2953, column: 21)
!4874 = !DILocation(line: 2956, column: 15, scope: !4873, atomGroup: 4, atomRank: 2)
!4875 = !DILocation(line: 2957, column: 17, scope: !4873, atomGroup: 5, atomRank: 2)
!4876 = !DILocation(line: 2957, column: 9, scope: !4873, atomGroup: 5, atomRank: 1)
!4877 = !DILocation(line: 2959, column: 24, scope: !4878)
!4878 = distinct !DILexicalBlock(scope: !4873, file: !2, line: 2957, column: 169)
!4879 = !DILocation(line: 2959, column: 24, scope: !4878, atomGroup: 6, atomRank: 2)
!4880 = !DILocation(line: 2960, column: 17, scope: !4878)
!4881 = !DILocation(line: 2961, column: 17, scope: !4878, atomGroup: 7, atomRank: 1)
!4882 = !DILocation(line: 2963, column: 21, scope: !4883, atomGroup: 8, atomRank: 2)
!4883 = distinct !DILexicalBlock(scope: !4878, file: !2, line: 2963, column: 21)
!4884 = !DILocation(line: 2963, column: 21, scope: !4883, atomGroup: 8, atomRank: 1)
!4885 = !DILocation(line: 2964, column: 61, scope: !4886)
!4886 = distinct !DILexicalBlock(scope: !4883, file: !2, line: 2963, column: 26)
!4887 = !DILocation(line: 2964, column: 63, scope: !4886)
!4888 = !DILocation(line: 2964, column: 34, scope: !4886, atomGroup: 9, atomRank: 2)
!4889 = !DILocation(line: 2964, column: 32, scope: !4886, atomGroup: 9, atomRank: 1)
!4890 = !DILocation(line: 2965, column: 55, scope: !4886)
!4891 = !DILocation(line: 2965, column: 59, scope: !4886)
!4892 = !DILocation(line: 2965, column: 32, scope: !4886, atomGroup: 10, atomRank: 2)
!4893 = !DILocation(line: 2965, column: 30, scope: !4886, atomGroup: 10, atomRank: 1)
!4894 = !DILocation(line: 2966, column: 40, scope: !4886)
!4895 = !DILocation(line: 2966, column: 34, scope: !4886, atomGroup: 11, atomRank: 2)
!4896 = !DILocation(line: 2966, column: 32, scope: !4886, atomGroup: 11, atomRank: 1)
!4897 = !DILocation(line: 2967, column: 17, scope: !4886)
!4898 = !DILocation(line: 2968, column: 17, scope: !4878)
!4899 = !DILocation(line: 2969, column: 17, scope: !4878, atomGroup: 12, atomRank: 1)
!4900 = !DILocation(line: 2971, column: 24, scope: !4878)
!4901 = !DILocation(line: 2971, column: 24, scope: !4878, atomGroup: 13, atomRank: 2)
!4902 = !DILocation(line: 2972, column: 17, scope: !4878, atomGroup: 14, atomRank: 1)
!4903 = !DILocation(line: 0, scope: !4873)
!4904 = !DILocation(line: 2974, column: 9, scope: !4873)
!4905 = !DILocation(line: 2976, column: 15, scope: !4856, atomGroup: 15, atomRank: 1)
!4906 = !DILocation(line: 2978, column: 9, scope: !4855)
!4907 = !DILocation(line: 2979, column: 17, scope: !4855, atomGroup: 17, atomRank: 2)
!4908 = !DILocation(line: 2979, column: 9, scope: !4855, atomGroup: 17, atomRank: 1)
!4909 = !DILocation(line: 0, scope: !4854)
!4910 = !DILocation(line: 2990, column: 108, scope: !4854)
!4911 = !DILocation(line: 2990, column: 108, scope: !4854, atomGroup: 26, atomRank: 2)
!4912 = !DILocation(line: 2990, column: 175, scope: !4854)
!4913 = !DILocation(line: 2991, column: 13, scope: !4914)
!4914 = distinct !DILexicalBlock(scope: !4855, file: !2, line: 2991, column: 13)
!4915 = !DILocation(line: 2991, column: 162, scope: !4914, atomGroup: 28, atomRank: 2)
!4916 = !DILocation(line: 2991, column: 162, scope: !4914, atomGroup: 28, atomRank: 1)
!4917 = !DILocation(line: 2992, column: 13, scope: !4918)
!4918 = distinct !DILexicalBlock(scope: !4914, file: !2, line: 2991, column: 179)
!4919 = !DILocation(line: 2993, column: 9, scope: !4918)
!4920 = !DILocation(line: 2994, column: 13, scope: !4921)
!4921 = distinct !DILexicalBlock(scope: !4914, file: !2, line: 2993, column: 16)
!4922 = !DILocation(line: 0, scope: !4027, inlinedAt: !4923)
!4923 = distinct !DILocation(line: 2996, column: 9, scope: !4855)
!4924 = !DILocation(line: 2536, column: 5, scope: !4027, inlinedAt: !4923)
!4925 = !DILocation(line: 2537, column: 5, scope: !4027, inlinedAt: !4923)
!4926 = !DILocation(line: 2538, column: 5, scope: !4027, inlinedAt: !4923)
!4927 = !DILocation(line: 2539, column: 9, scope: !4035, inlinedAt: !4923)
!4928 = !DILocation(line: 2539, column: 9, scope: !4035, inlinedAt: !4923, atomGroup: 1, atomRank: 2)
!4929 = !DILocation(line: 2539, column: 9, scope: !4035, inlinedAt: !4923, atomGroup: 1, atomRank: 1)
!4930 = !DILocation(line: 2540, column: 9, scope: !4039, inlinedAt: !4923)
!4931 = !DILocation(line: 2541, column: 5, scope: !4039, inlinedAt: !4923)
!4932 = !DILocation(line: 2997, column: 9, scope: !4855)
!4933 = !DILocation(line: 2999, column: 15, scope: !4867, atomGroup: 29, atomRank: 1)
!4934 = !DILocation(line: 3000, column: 13, scope: !4865)
!4935 = !DILocation(line: 3000, column: 13, scope: !4865, atomGroup: 30, atomRank: 2)
!4936 = !DILocation(line: 3000, column: 13, scope: !4865, atomGroup: 30, atomRank: 1)
!4937 = !DILocation(line: 3001, column: 18, scope: !4938)
!4938 = distinct !DILexicalBlock(scope: !4864, file: !2, line: 3001, column: 17)
!4939 = !DILocation(line: 3001, column: 18, scope: !4938, atomGroup: 31, atomRank: 2)
!4940 = !DILocation(line: 3001, column: 17, scope: !4938, atomGroup: 31, atomRank: 1)
!4941 = !DILocation(line: 3002, column: 17, scope: !4942)
!4942 = distinct !DILexicalBlock(scope: !4938, file: !2, line: 3001, column: 192)
!4943 = !DILocation(line: 3003, column: 17, scope: !4942)
!4944 = !DILocation(line: 3004, column: 13, scope: !4942)
!4945 = !DILocation(line: 3005, column: 17, scope: !4863)
!4946 = !DILocation(line: 3005, column: 17, scope: !4863, atomGroup: 32, atomRank: 2)
!4947 = !DILocation(line: 3005, column: 17, scope: !4863, atomGroup: 32, atomRank: 1)
!4948 = !DILocation(line: 3006, column: 44, scope: !4861, atomGroup: 33, atomRank: 2)
!4949 = !DILocation(line: 0, scope: !4861)
!4950 = !DILocation(line: 3006, column: 225, scope: !4861)
!4951 = !DILocation(line: 3007, column: 13, scope: !4862)
!4952 = !DILocation(line: 3009, column: 15, scope: !4866)
!4953 = !DILocation(line: 3009, column: 188, scope: !4866, atomGroup: 35, atomRank: 3)
!4954 = !DILocation(line: 3010, column: 13, scope: !4955)
!4955 = distinct !DILexicalBlock(scope: !4866, file: !2, line: 3010, column: 13)
!4956 = !DILocation(line: 3010, column: 168, scope: !4955, atomGroup: 36, atomRank: 2)
!4957 = !DILocation(line: 3010, column: 168, scope: !4955, atomGroup: 36, atomRank: 1)
!4958 = !DILocation(line: 3011, column: 18, scope: !4959)
!4959 = distinct !DILexicalBlock(scope: !4960, file: !2, line: 3011, column: 17)
!4960 = distinct !DILexicalBlock(scope: !4955, file: !2, line: 3010, column: 185)
!4961 = !DILocation(line: 3011, column: 18, scope: !4959, atomGroup: 37, atomRank: 2)
!4962 = !DILocation(line: 3011, column: 17, scope: !4959, atomGroup: 37, atomRank: 1)
!4963 = !DILocation(line: 3015, column: 13, scope: !4964, atomGroup: 177, atomRank: 1)
!4964 = distinct !DILexicalBlock(scope: !4866, file: !2, line: 3015, column: 13)
!4965 = !DILocation(line: 3015, column: 13, scope: !4964, atomGroup: 39, atomRank: 1)
!4966 = !DILocation(line: 3016, column: 17, scope: !4967)
!4967 = distinct !DILexicalBlock(scope: !4968, file: !2, line: 3016, column: 17)
!4968 = distinct !DILexicalBlock(scope: !4964, file: !2, line: 3015, column: 18)
!4969 = !DILocation(line: 3016, column: 17, scope: !4967, atomGroup: 40, atomRank: 2)
!4970 = !DILocation(line: 3016, column: 17, scope: !4967, atomGroup: 40, atomRank: 1)
!4971 = !DILocation(line: 3019, column: 17, scope: !4972)
!4972 = distinct !DILexicalBlock(scope: !4967, file: !2, line: 3018, column: 20)
!4973 = !DILocation(line: 3020, column: 21, scope: !4974)
!4974 = distinct !DILexicalBlock(scope: !4972, file: !2, line: 3020, column: 21)
!4975 = !DILocation(line: 3020, column: 21, scope: !4974, atomGroup: 41, atomRank: 2)
!4976 = !DILocation(line: 3020, column: 21, scope: !4974, atomGroup: 41, atomRank: 1)
!4977 = !DILocation(line: 3021, column: 25, scope: !4978)
!4978 = distinct !DILexicalBlock(scope: !4979, file: !2, line: 3021, column: 25)
!4979 = distinct !DILexicalBlock(scope: !4974, file: !2, line: 3020, column: 45)
!4980 = !DILocation(line: 3021, column: 25, scope: !4978, atomGroup: 42, atomRank: 2)
!4981 = !DILocation(line: 3021, column: 25, scope: !4978, atomGroup: 42, atomRank: 1)
!4982 = !DILocation(line: 0, scope: !4967)
!4983 = !DILocation(line: 3026, column: 17, scope: !4984)
!4984 = distinct !DILexicalBlock(scope: !4968, file: !2, line: 3026, column: 17)
!4985 = !DILocation(line: 3026, column: 17, scope: !4984, atomGroup: 43, atomRank: 2)
!4986 = !DILocation(line: 3026, column: 17, scope: !4984, atomGroup: 43, atomRank: 1)
!4987 = !DILocation(line: 3027, column: 22, scope: !4988)
!4988 = distinct !DILexicalBlock(scope: !4989, file: !2, line: 3027, column: 21)
!4989 = distinct !DILexicalBlock(scope: !4984, file: !2, line: 3026, column: 38)
!4990 = !DILocation(line: 3027, column: 22, scope: !4988, atomGroup: 44, atomRank: 2)
!4991 = !DILocation(line: 3027, column: 21, scope: !4988, atomGroup: 44, atomRank: 1)
!4992 = !DILocation(line: 3028, column: 25, scope: !4993)
!4993 = distinct !DILexicalBlock(scope: !4994, file: !2, line: 3028, column: 25)
!4994 = distinct !DILexicalBlock(scope: !4988, file: !2, line: 3027, column: 196)
!4995 = !DILocation(line: 3028, column: 25, scope: !4993, atomGroup: 45, atomRank: 2)
!4996 = !DILocation(line: 3028, column: 25, scope: !4993, atomGroup: 45, atomRank: 1)
!4997 = !DILocation(line: 3029, column: 25, scope: !4998)
!4998 = distinct !DILexicalBlock(scope: !4993, file: !2, line: 3028, column: 53)
!4999 = !DILocation(line: 3030, column: 25, scope: !4998)
!5000 = !DILocation(line: 3031, column: 21, scope: !4998)
!5001 = !DILocation(line: 3031, column: 32, scope: !5002)
!5002 = distinct !DILexicalBlock(scope: !4993, file: !2, line: 3031, column: 32)
!5003 = !DILocation(line: 3031, column: 32, scope: !5002, atomGroup: 46, atomRank: 2)
!5004 = !DILocation(line: 3031, column: 32, scope: !5002, atomGroup: 46, atomRank: 1)
!5005 = !DILocation(line: 3032, column: 29, scope: !5006)
!5006 = distinct !DILexicalBlock(scope: !5007, file: !2, line: 3032, column: 29)
!5007 = distinct !DILexicalBlock(scope: !5002, file: !2, line: 3031, column: 60)
!5008 = !DILocation(line: 3032, column: 29, scope: !5006, atomGroup: 47, atomRank: 2)
!5009 = !DILocation(line: 3032, column: 29, scope: !5006, atomGroup: 47, atomRank: 1)
!5010 = !DILocation(line: 3033, column: 29, scope: !5011)
!5011 = distinct !DILexicalBlock(scope: !5006, file: !2, line: 3032, column: 202)
!5012 = !DILocation(line: 3034, column: 25, scope: !5011)
!5013 = !DILocation(line: 3035, column: 29, scope: !5014)
!5014 = distinct !DILexicalBlock(scope: !5006, file: !2, line: 3034, column: 32)
!5015 = !DILocation(line: 3042, column: 1, scope: !4844, atomGroup: 48, atomRank: 1)
!5016 = distinct !DISubprogram(name: "BtlAct_ActionD2", scope: !2, file: !2, line: 3045, type: !108, scopeLine: 3045, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !5017, keyInstructions: true)
!5017 = !{!5018, !5019, !5020, !5026}
!5018 = !DILocalVariable(name: "chr", arg: 1, scope: !5016, file: !2, line: 3045, type: !21)
!5019 = !DILocalVariable(name: "phase", arg: 2, scope: !5016, file: !2, line: 3045, type: !27)
!5020 = !DILocalVariable(name: "__r2l145", scope: !5021, file: !2, line: 3054, type: !27)
!5021 = distinct !DILexicalBlock(scope: !5022, file: !2, line: 3054, column: 14)
!5022 = distinct !DILexicalBlock(scope: !5023, file: !2, line: 3052, column: 186)
!5023 = distinct !DILexicalBlock(scope: !5024, file: !2, line: 3052, column: 13)
!5024 = distinct !DILexicalBlock(scope: !5025, file: !2, line: 3051, column: 21)
!5025 = distinct !DILexicalBlock(scope: !5016, file: !2, line: 3051, column: 9)
!5026 = !DILocalVariable(name: "__r2l146", scope: !5021, file: !2, line: 3054, type: !21)
!5027 = !DILocation(line: 0, scope: !5016)
!5028 = !DILocation(line: 3046, column: 15, scope: !5029, atomGroup: 1, atomRank: 1)
!5029 = distinct !DILexicalBlock(scope: !5016, file: !2, line: 3046, column: 9)
!5030 = !DILocation(line: 3047, column: 9, scope: !5031)
!5031 = distinct !DILexicalBlock(scope: !5029, file: !2, line: 3046, column: 21)
!5032 = !DILocation(line: 3048, column: 9, scope: !5031)
!5033 = !DILocation(line: 3048, column: 205, scope: !5031)
!5034 = !DILocation(line: 3048, column: 211, scope: !5031, atomGroup: 2, atomRank: 1)
!5035 = !DILocation(line: 3049, column: 9, scope: !5031)
!5036 = !DILocation(line: 3049, column: 205, scope: !5031)
!5037 = !DILocation(line: 3049, column: 215, scope: !5031, atomGroup: 3, atomRank: 1)
!5038 = !DILocation(line: 3051, column: 15, scope: !5025, atomGroup: 4, atomRank: 1)
!5039 = !DILocation(line: 3052, column: 13, scope: !5023)
!5040 = !DILocation(line: 3052, column: 13, scope: !5023, atomGroup: 5, atomRank: 2)
!5041 = !DILocation(line: 3052, column: 13, scope: !5023, atomGroup: 5, atomRank: 1)
!5042 = !DILocation(line: 3053, column: 13, scope: !5022)
!5043 = !DILocation(line: 3054, column: 40, scope: !5021, atomGroup: 6, atomRank: 2)
!5044 = !DILocation(line: 0, scope: !5021)
!5045 = !DILocation(line: 3054, column: 98, scope: !5021)
!5046 = !DILocation(line: 3055, column: 9, scope: !5022)
!5047 = !DILocation(line: 3056, column: 14, scope: !5048)
!5048 = distinct !DILexicalBlock(scope: !5024, file: !2, line: 3056, column: 13)
!5049 = !DILocation(line: 3056, column: 14, scope: !5048, atomGroup: 8, atomRank: 2)
!5050 = !DILocation(line: 3056, column: 13, scope: !5048, atomGroup: 8, atomRank: 1)
!5051 = !DILocation(line: 3057, column: 17, scope: !5052)
!5052 = distinct !DILexicalBlock(scope: !5053, file: !2, line: 3057, column: 17)
!5053 = distinct !DILexicalBlock(scope: !5048, file: !2, line: 3056, column: 187)
!5054 = !DILocation(line: 3057, column: 172, scope: !5052, atomGroup: 9, atomRank: 2)
!5055 = !DILocation(line: 3057, column: 172, scope: !5052, atomGroup: 9, atomRank: 1)
!5056 = !DILocation(line: 3058, column: 17, scope: !5057)
!5057 = distinct !DILexicalBlock(scope: !5052, file: !2, line: 3057, column: 189)
!5058 = !DILocation(line: 3059, column: 13, scope: !5057)
!5059 = !DILocation(line: 3061, column: 9, scope: !5024)
!5060 = !DILocation(line: 3062, column: 9, scope: !5024)
!5061 = !DILocation(line: 0, scope: !4027, inlinedAt: !5062)
!5062 = distinct !DILocation(line: 3063, column: 9, scope: !5024)
!5063 = !DILocation(line: 2536, column: 5, scope: !4027, inlinedAt: !5062)
!5064 = !DILocation(line: 2537, column: 5, scope: !4027, inlinedAt: !5062)
!5065 = !DILocation(line: 2538, column: 5, scope: !4027, inlinedAt: !5062)
!5066 = !DILocation(line: 2539, column: 9, scope: !4035, inlinedAt: !5062)
!5067 = !DILocation(line: 2539, column: 9, scope: !4035, inlinedAt: !5062, atomGroup: 1, atomRank: 2)
!5068 = !DILocation(line: 2539, column: 9, scope: !4035, inlinedAt: !5062, atomGroup: 1, atomRank: 1)
!5069 = !DILocation(line: 2540, column: 9, scope: !4039, inlinedAt: !5062)
!5070 = !DILocation(line: 2541, column: 5, scope: !4039, inlinedAt: !5062)
!5071 = !DILocation(line: 3065, column: 1, scope: !5016, atomGroup: 10, atomRank: 1)
!5072 = distinct !DISubprogram(name: "BtlAct_KnockBackHandler", scope: !2, file: !2, line: 3073, type: !108, scopeLine: 3073, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !5073, keyInstructions: true)
!5073 = !{!5074, !5075, !5076, !5077, !5078, !5079, !5083, !5084, !5085, !5090, !5091, !5092, !5096, !5097, !5098, !5102, !5103, !5107, !5108, !5110, !5111, !5112, !5113, !5119}
!5074 = !DILocalVariable(name: "chr", arg: 1, scope: !5072, file: !2, line: 3073, type: !21)
!5075 = !DILocalVariable(name: "phase", arg: 2, scope: !5072, file: !2, line: 3073, type: !27)
!5076 = !DILocalVariable(name: "timer", scope: !5072, file: !2, line: 3074, type: !1257)
!5077 = !DILocalVariable(name: "speed", scope: !5072, file: !2, line: 3075, type: !15)
!5078 = !DILocalVariable(name: "height", scope: !5072, file: !2, line: 3076, type: !15)
!5079 = !DILocalVariable(name: "__r2l147", scope: !5080, file: !2, line: 3079, type: !17)
!5080 = distinct !DILexicalBlock(scope: !5081, file: !2, line: 3079, column: 10)
!5081 = distinct !DILexicalBlock(scope: !5082, file: !2, line: 3078, column: 21)
!5082 = distinct !DILexicalBlock(scope: !5072, file: !2, line: 3078, column: 9)
!5083 = !DILocalVariable(name: "__r2l148", scope: !5080, file: !2, line: 3079, type: !28)
!5084 = !DILocalVariable(name: "__r2l149", scope: !5080, file: !2, line: 3079, type: !21)
!5085 = !DILocalVariable(name: "__r2l150", scope: !5086, file: !2, line: 3101, type: !17)
!5086 = distinct !DILexicalBlock(scope: !5087, file: !2, line: 3101, column: 18)
!5087 = distinct !DILexicalBlock(scope: !5088, file: !2, line: 3098, column: 161)
!5088 = distinct !DILexicalBlock(scope: !5089, file: !2, line: 3093, column: 21)
!5089 = distinct !DILexicalBlock(scope: !5072, file: !2, line: 3093, column: 9)
!5090 = !DILocalVariable(name: "__r2l151", scope: !5086, file: !2, line: 3101, type: !28)
!5091 = !DILocalVariable(name: "__r2l152", scope: !5086, file: !2, line: 3101, type: !21)
!5092 = !DILocalVariable(name: "__r2l153", scope: !5093, file: !2, line: 3108, type: !17)
!5093 = distinct !DILexicalBlock(scope: !5094, file: !2, line: 3108, column: 29)
!5094 = distinct !DILexicalBlock(scope: !5095, file: !2, line: 3108, column: 28)
!5095 = distinct !DILexicalBlock(scope: !5087, file: !2, line: 3105, column: 21)
!5096 = !DILocalVariable(name: "__r2l154", scope: !5093, file: !2, line: 3108, type: !28)
!5097 = !DILocalVariable(name: "__r2l155", scope: !5093, file: !2, line: 3108, type: !21)
!5098 = !DILocalVariable(name: "__r2l156", scope: !5099, file: !2, line: 3118, type: !27)
!5099 = distinct !DILexicalBlock(scope: !5100, file: !2, line: 3118, column: 22)
!5100 = distinct !DILexicalBlock(scope: !5101, file: !2, line: 3117, column: 43)
!5101 = distinct !DILexicalBlock(scope: !5087, file: !2, line: 3117, column: 21)
!5102 = !DILocalVariable(name: "__r2l157", scope: !5099, file: !2, line: 3118, type: !21)
!5103 = !DILocalVariable(name: "__r2l158", scope: !5104, file: !2, line: 3124, type: !27)
!5104 = distinct !DILexicalBlock(scope: !5105, file: !2, line: 3124, column: 22)
!5105 = distinct !DILexicalBlock(scope: !5106, file: !2, line: 3123, column: 194)
!5106 = distinct !DILexicalBlock(scope: !5087, file: !2, line: 3123, column: 21)
!5107 = !DILocalVariable(name: "__r2l159", scope: !5104, file: !2, line: 3124, type: !21)
!5108 = !DILocalVariable(name: "__r2l160", scope: !5109, file: !2, line: 3135, type: !17)
!5109 = distinct !DILexicalBlock(scope: !5088, file: !2, line: 3135, column: 10)
!5110 = !DILocalVariable(name: "__r2l161", scope: !5109, file: !2, line: 3135, type: !15)
!5111 = !DILocalVariable(name: "__r2l162", scope: !5109, file: !2, line: 3135, type: !28)
!5112 = !DILocalVariable(name: "__r2l163", scope: !5109, file: !2, line: 3135, type: !21)
!5113 = !DILocalVariable(name: "__r2l164", scope: !5114, file: !2, line: 3146, type: !27)
!5114 = distinct !DILexicalBlock(scope: !5115, file: !2, line: 3146, column: 14)
!5115 = distinct !DILexicalBlock(scope: !5116, file: !2, line: 3145, column: 191)
!5116 = distinct !DILexicalBlock(scope: !5117, file: !2, line: 3145, column: 13)
!5117 = distinct !DILexicalBlock(scope: !5118, file: !2, line: 3144, column: 21)
!5118 = distinct !DILexicalBlock(scope: !5072, file: !2, line: 3144, column: 9)
!5119 = !DILocalVariable(name: "__r2l165", scope: !5114, file: !2, line: 3146, type: !21)
!5120 = !DILocation(line: 0, scope: !5072)
!5121 = !DILocation(line: 3074, column: 40, scope: !5072)
!5122 = !DILocation(line: 3074, column: 35, scope: !5072, atomGroup: 1, atomRank: 3)
!5123 = !DILocation(line: 3074, column: 34, scope: !5072, atomGroup: 1, atomRank: 2)
!5124 = !DILocation(line: 3078, column: 15, scope: !5082, atomGroup: 2, atomRank: 1)
!5125 = !DILocation(line: 0, scope: !5080)
!5126 = !DILocation(line: 3079, column: 69, scope: !5080)
!5127 = !DILocation(line: 3079, column: 69, scope: !5080, atomGroup: 4, atomRank: 2)
!5128 = !DILocation(line: 3079, column: 142, scope: !5080)
!5129 = !DILocation(line: 3080, column: 23, scope: !5081)
!5130 = !DILocation(line: 3080, column: 30, scope: !5081, atomGroup: 6, atomRank: 3)
!5131 = !DILocation(line: 3080, column: 18, scope: !5081, atomGroup: 6, atomRank: 2)
!5132 = !DILocation(line: 3080, column: 16, scope: !5081, atomGroup: 6, atomRank: 1)
!5133 = !DILocation(line: 3081, column: 13, scope: !5134)
!5134 = distinct !DILexicalBlock(scope: !5081, file: !2, line: 3081, column: 13)
!5135 = !DILocation(line: 3081, column: 13, scope: !5134, atomGroup: 7, atomRank: 2)
!5136 = !DILocation(line: 3081, column: 13, scope: !5134, atomGroup: 7, atomRank: 1)
!5137 = !DILocation(line: 3082, column: 22, scope: !5138)
!5138 = distinct !DILexicalBlock(scope: !5134, file: !2, line: 3081, column: 46)
!5139 = !DILocation(line: 3082, column: 48, scope: !5138)
!5140 = !DILocation(line: 3082, column: 46, scope: !5138)
!5141 = !DILocation(line: 3082, column: 29, scope: !5138, atomGroup: 8, atomRank: 3)
!5142 = !DILocation(line: 3082, column: 22, scope: !5138, atomGroup: 8, atomRank: 2)
!5143 = !DILocation(line: 3082, column: 20, scope: !5138, atomGroup: 8, atomRank: 1)
!5144 = !DILocation(line: 3083, column: 9, scope: !5138)
!5145 = !DILocation(line: 3084, column: 9, scope: !5081)
!5146 = !DILocation(line: 3084, column: 205, scope: !5081)
!5147 = !DILocation(line: 3084, column: 215, scope: !5081, atomGroup: 9, atomRank: 1)
!5148 = !DILocation(line: 3085, column: 9, scope: !5081)
!5149 = !DILocation(line: 3086, column: 17, scope: !5081, atomGroup: 10, atomRank: 2)
!5150 = !DILocation(line: 3086, column: 9, scope: !5081, atomGroup: 10, atomRank: 1)
!5151 = !DILocation(line: 3089, column: 30, scope: !5152)
!5152 = distinct !DILexicalBlock(scope: !5081, file: !2, line: 3086, column: 163)
!5153 = !DILocation(line: 3089, column: 30, scope: !5152, atomGroup: 11, atomRank: 2)
!5154 = !DILocation(line: 3089, column: 30, scope: !5152, atomGroup: 11, atomRank: 1)
!5155 = !DILocation(line: 3090, column: 17, scope: !5152, atomGroup: 12, atomRank: 1)
!5156 = !DILocation(line: 3095, column: 13, scope: !5157)
!5157 = distinct !DILexicalBlock(scope: !5088, file: !2, line: 3095, column: 13)
!5158 = !DILocation(line: 3095, column: 13, scope: !5157, atomGroup: 15, atomRank: 2)
!5159 = !DILocation(line: 3095, column: 13, scope: !5157, atomGroup: 15, atomRank: 1)
!5160 = !DILocation(line: 3096, column: 39, scope: !5161)
!5161 = distinct !DILexicalBlock(scope: !5157, file: !2, line: 3095, column: 46)
!5162 = !DILocation(line: 3096, column: 37, scope: !5161)
!5163 = !DILocation(line: 3096, column: 70, scope: !5161)
!5164 = !DILocation(line: 3096, column: 86, scope: !5161)
!5165 = !DILocation(line: 3096, column: 103, scope: !5161, atomGroup: 16, atomRank: 2)
!5166 = !DILocation(line: 3097, column: 9, scope: !5161)
!5167 = !DILocation(line: 0, scope: !5088)
!5168 = !DILocation(line: 3098, column: 17, scope: !5088, atomGroup: 17, atomRank: 2)
!5169 = !DILocation(line: 3098, column: 9, scope: !5088, atomGroup: 17, atomRank: 1)
!5170 = !DILocation(line: 0, scope: !5086)
!5171 = !DILocation(line: 3101, column: 77, scope: !5086)
!5172 = !DILocation(line: 3101, column: 220, scope: !5086, atomGroup: 19, atomRank: 2)
!5173 = !DILocation(line: 3101, column: 256, scope: !5086)
!5174 = !DILocation(line: 3102, column: 17, scope: !5087, atomGroup: 21, atomRank: 1)
!5175 = !DILocation(line: 3105, column: 21, scope: !5095)
!5176 = !DILocation(line: 3105, column: 28, scope: !5095, atomGroup: 22, atomRank: 2)
!5177 = !DILocation(line: 3105, column: 28, scope: !5095, atomGroup: 22, atomRank: 1)
!5178 = !DILocation(line: 3106, column: 21, scope: !5179)
!5179 = distinct !DILexicalBlock(scope: !5095, file: !2, line: 3105, column: 33)
!5180 = !DILocation(line: 3107, column: 29, scope: !5179)
!5181 = !DILocation(line: 3107, column: 29, scope: !5179, atomGroup: 23, atomRank: 2)
!5182 = !DILocation(line: 3107, column: 29, scope: !5179, atomGroup: 23, atomRank: 1)
!5183 = !DILocation(line: 3108, column: 17, scope: !5179)
!5184 = !DILocation(line: 0, scope: !5093)
!5185 = !DILocation(line: 3108, column: 88, scope: !5093)
!5186 = !DILocation(line: 3108, column: 231, scope: !5093, atomGroup: 25, atomRank: 2)
!5187 = !DILocation(line: 3108, column: 267, scope: !5093)
!5188 = !DILocation(line: 3108, column: 28, scope: !5094, atomGroup: 27, atomRank: 2)
!5189 = !DILocation(line: 3108, column: 28, scope: !5094, atomGroup: 27, atomRank: 1)
!5190 = !DILocation(line: 3109, column: 25, scope: !5191)
!5191 = distinct !DILexicalBlock(scope: !5192, file: !2, line: 3109, column: 25)
!5192 = distinct !DILexicalBlock(scope: !5094, file: !2, line: 3108, column: 519)
!5193 = !DILocation(line: 3109, column: 25, scope: !5191, atomGroup: 28, atomRank: 2)
!5194 = !DILocation(line: 3109, column: 25, scope: !5191, atomGroup: 28, atomRank: 1)
!5195 = !DILocation(line: 3110, column: 30, scope: !5196)
!5196 = distinct !DILexicalBlock(scope: !5197, file: !2, line: 3110, column: 29)
!5197 = distinct !DILexicalBlock(scope: !5191, file: !2, line: 3109, column: 46)
!5198 = !DILocation(line: 3110, column: 30, scope: !5196, atomGroup: 29, atomRank: 2)
!5199 = !DILocation(line: 3110, column: 29, scope: !5196, atomGroup: 29, atomRank: 1)
!5200 = !DILocation(line: 3111, column: 33, scope: !5201)
!5201 = distinct !DILexicalBlock(scope: !5202, file: !2, line: 3111, column: 33)
!5202 = distinct !DILexicalBlock(scope: !5196, file: !2, line: 3110, column: 204)
!5203 = !DILocation(line: 3111, column: 33, scope: !5201, atomGroup: 30, atomRank: 2)
!5204 = !DILocation(line: 3111, column: 60, scope: !5201, atomGroup: 30, atomRank: 1)
!5205 = !DILocation(line: 3111, column: 63, scope: !5201)
!5206 = !DILocation(line: 3111, column: 63, scope: !5201, atomGroup: 31, atomRank: 2)
!5207 = !DILocation(line: 3111, column: 60, scope: !5201, atomGroup: 31, atomRank: 1)
!5208 = !DILocation(line: 3112, column: 33, scope: !5209)
!5209 = distinct !DILexicalBlock(scope: !5201, file: !2, line: 3111, column: 96)
!5210 = !DILocation(line: 3113, column: 29, scope: !5209)
!5211 = !DILocation(line: 3117, column: 26, scope: !5101)
!5212 = !DILocation(line: 3117, column: 38, scope: !5101, atomGroup: 32, atomRank: 2)
!5213 = !DILocation(line: 3117, column: 38, scope: !5101, atomGroup: 32, atomRank: 1)
!5214 = !DILocation(line: 3118, column: 48, scope: !5099, atomGroup: 33, atomRank: 2)
!5215 = !DILocation(line: 0, scope: !5099)
!5216 = !DILocation(line: 3118, column: 107, scope: !5099)
!5217 = !DILocation(line: 3119, column: 17, scope: !5100)
!5218 = !DILocation(line: 3123, column: 21, scope: !5106)
!5219 = !DILocation(line: 3123, column: 21, scope: !5106, atomGroup: 36, atomRank: 2)
!5220 = !DILocation(line: 3123, column: 21, scope: !5106, atomGroup: 36, atomRank: 1)
!5221 = !DILocation(line: 3124, column: 48, scope: !5104, atomGroup: 37, atomRank: 2)
!5222 = !DILocation(line: 0, scope: !5104)
!5223 = !DILocation(line: 3124, column: 106, scope: !5104)
!5224 = !DILocation(line: 3125, column: 21, scope: !5105)
!5225 = !DILocation(line: 3126, column: 17, scope: !5105)
!5226 = !DILocation(line: 3127, column: 26, scope: !5087, atomGroup: 39, atomRank: 2)
!5227 = !DILocation(line: 3128, column: 47, scope: !5228)
!5228 = distinct !DILexicalBlock(scope: !5087, file: !2, line: 3128, column: 21)
!5229 = !DILocation(line: 3128, column: 21, scope: !5228)
!5230 = !DILocation(line: 3128, column: 54, scope: !5228, atomGroup: 40, atomRank: 2)
!5231 = !DILocation(line: 3128, column: 54, scope: !5228, atomGroup: 40, atomRank: 1)
!5232 = !DILocation(line: 3129, column: 25, scope: !5233)
!5233 = distinct !DILexicalBlock(scope: !5234, file: !2, line: 3129, column: 25)
!5234 = distinct !DILexicalBlock(scope: !5228, file: !2, line: 3128, column: 64)
!5235 = !DILocation(line: 3129, column: 180, scope: !5233, atomGroup: 41, atomRank: 2)
!5236 = !DILocation(line: 3129, column: 180, scope: !5233, atomGroup: 41, atomRank: 1)
!5237 = !DILocation(line: 3130, column: 25, scope: !5238)
!5238 = distinct !DILexicalBlock(scope: !5233, file: !2, line: 3129, column: 197)
!5239 = !DILocation(line: 3131, column: 21, scope: !5238)
!5240 = !DILocation(line: 0, scope: !5109)
!5241 = !DILocation(line: 3135, column: 108, scope: !5109)
!5242 = !DILocation(line: 3135, column: 108, scope: !5109, atomGroup: 45, atomRank: 2)
!5243 = !DILocation(line: 3135, column: 175, scope: !5109)
!5244 = !DILocation(line: 3136, column: 9, scope: !5088)
!5245 = !DILocation(line: 3137, column: 9, scope: !5088)
!5246 = !DILocation(line: 0, scope: !4027, inlinedAt: !5247)
!5247 = distinct !DILocation(line: 3138, column: 9, scope: !5088)
!5248 = !DILocation(line: 2536, column: 5, scope: !4027, inlinedAt: !5247)
!5249 = !DILocation(line: 2537, column: 5, scope: !4027, inlinedAt: !5247)
!5250 = !DILocation(line: 2538, column: 5, scope: !4027, inlinedAt: !5247)
!5251 = !DILocation(line: 2539, column: 9, scope: !4035, inlinedAt: !5247)
!5252 = !DILocation(line: 2539, column: 9, scope: !4035, inlinedAt: !5247, atomGroup: 1, atomRank: 2)
!5253 = !DILocation(line: 2539, column: 9, scope: !4035, inlinedAt: !5247, atomGroup: 1, atomRank: 1)
!5254 = !DILocation(line: 2540, column: 9, scope: !4039, inlinedAt: !5247)
!5255 = !DILocation(line: 2541, column: 5, scope: !4039, inlinedAt: !5247)
!5256 = !DILocation(line: 3139, column: 9, scope: !5088)
!5257 = !DILocation(line: 3140, column: 13, scope: !5258)
!5258 = distinct !DILexicalBlock(scope: !5088, file: !2, line: 3140, column: 13)
!5259 = !DILocation(line: 3140, column: 26, scope: !5258)
!5260 = !DILocation(line: 3140, column: 26, scope: !5258, atomGroup: 47, atomRank: 2)
!5261 = !DILocation(line: 3140, column: 26, scope: !5258, atomGroup: 47, atomRank: 1)
!5262 = !DILocation(line: 3141, column: 13, scope: !5263)
!5263 = distinct !DILexicalBlock(scope: !5258, file: !2, line: 3140, column: 31)
!5264 = !DILocation(line: 3142, column: 9, scope: !5263)
!5265 = !DILocation(line: 3145, column: 13, scope: !5116)
!5266 = !DILocation(line: 3145, column: 13, scope: !5116, atomGroup: 49, atomRank: 2)
!5267 = !DILocation(line: 3145, column: 13, scope: !5116, atomGroup: 49, atomRank: 1)
!5268 = !DILocation(line: 3146, column: 40, scope: !5114, atomGroup: 50, atomRank: 2)
!5269 = !DILocation(line: 0, scope: !5114)
!5270 = !DILocation(line: 3146, column: 221, scope: !5114)
!5271 = !DILocation(line: 3147, column: 9, scope: !5115)
!5272 = !DILocation(line: 3149, column: 1, scope: !5072, atomGroup: 52, atomRank: 1)
!5273 = !DISubprogram(name: "PortStages_TournamentRecovery", scope: !2, file: !2, line: 3072, type: !5274, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5274 = !DISubroutineType(types: !5275)
!5275 = !{!28}
!5276 = !DISubprogram(name: "BtlMember_GetHealthRatio", scope: !2, file: !2, line: 1938, type: !122, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5277 = !DISubprogram(name: "BtlMove_DeflectAtStageLimit", scope: !2, file: !2, line: 1930, type: !111, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5278 = !DISubprogram(name: "BtlCharSnd_PlayBank8", scope: !2, file: !2, line: 1941, type: !111, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5279 = !DISubprogram(name: "BtlCharApi_GetHeight", scope: !2, file: !2, line: 1980, type: !5280, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5280 = !DISubroutineType(types: !5281)
!5281 = !{!15, !27}
!5282 = distinct !DISubprogram(name: "BtlAct_BlowAwayHandler", scope: !2, file: !2, line: 3159, type: !108, scopeLine: 3159, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !5283, keyInstructions: true)
!5283 = !{!5284, !5285, !5286, !5287, !5288, !5289, !5290, !5291, !5292, !5293, !5294, !5295, !5296, !5302, !5303, !5307, !5308, !5316, !5317, !5322, !5323, !5329, !5330, !5333, !5334, !5335, !5336, !5338, !5340, !5341, !5342, !5343, !5344, !5351, !5352, !5355, !5356, !5357, !5358, !5359, !5361, !5362, !5363, !5364, !5365, !5369, !5370, !5372}
!5284 = !DILocalVariable(name: "chr", arg: 1, scope: !5282, file: !2, line: 3159, type: !21)
!5285 = !DILocalVariable(name: "phase", arg: 2, scope: !5282, file: !2, line: 3159, type: !27)
!5286 = !DILocalVariable(name: "timer", scope: !5282, file: !2, line: 3160, type: !1257)
!5287 = !DILocalVariable(name: "mash", scope: !5282, file: !2, line: 3161, type: !1257)
!5288 = !DILocalVariable(name: "spin", scope: !5282, file: !2, line: 3162, type: !185)
!5289 = !DILocalVariable(name: "sel", scope: !5282, file: !2, line: 3163, type: !27)
!5290 = !DILocalVariable(name: "air", scope: !5282, file: !2, line: 3164, type: !27)
!5291 = !DILocalVariable(name: "hit", scope: !5282, file: !2, line: 3165, type: !27)
!5292 = !DILocalVariable(name: "blend", scope: !5282, file: !2, line: 3166, type: !15)
!5293 = !DILocalVariable(name: "speed", scope: !5282, file: !2, line: 3167, type: !15)
!5294 = !DILocalVariable(name: "a", scope: !5282, file: !2, line: 3168, type: !135)
!5295 = !DILocalVariable(name: "b", scope: !5282, file: !2, line: 3169, type: !135)
!5296 = !DILocalVariable(name: "__r2l166", scope: !5297, file: !2, line: 3220, type: !27)
!5297 = distinct !DILexicalBlock(scope: !5298, file: !2, line: 3220, column: 14)
!5298 = distinct !DILexicalBlock(scope: !5299, file: !2, line: 3219, column: 35)
!5299 = distinct !DILexicalBlock(scope: !5300, file: !2, line: 3219, column: 13)
!5300 = distinct !DILexicalBlock(scope: !5301, file: !2, line: 3209, column: 21)
!5301 = distinct !DILexicalBlock(scope: !5282, file: !2, line: 3209, column: 9)
!5302 = !DILocalVariable(name: "__r2l167", scope: !5297, file: !2, line: 3220, type: !21)
!5303 = !DILocalVariable(name: "__r2l168", scope: !5304, file: !2, line: 3257, type: !15)
!5304 = distinct !DILexicalBlock(scope: !5305, file: !2, line: 3257, column: 14)
!5305 = distinct !DILexicalBlock(scope: !5306, file: !2, line: 3256, column: 31)
!5306 = distinct !DILexicalBlock(scope: !5300, file: !2, line: 3256, column: 13)
!5307 = !DILocalVariable(name: "__r2l169", scope: !5304, file: !2, line: 3257, type: !21)
!5308 = !DILocalVariable(name: "__r2l170", scope: !5309, file: !2, line: 3270, type: !27)
!5309 = distinct !DILexicalBlock(scope: !5310, file: !2, line: 3270, column: 18)
!5310 = distinct !DILexicalBlock(scope: !5311, file: !2, line: 3269, column: 195)
!5311 = distinct !DILexicalBlock(scope: !5312, file: !2, line: 3269, column: 17)
!5312 = distinct !DILexicalBlock(scope: !5313, file: !2, line: 3268, column: 34)
!5313 = distinct !DILexicalBlock(scope: !5314, file: !2, line: 3268, column: 13)
!5314 = distinct !DILexicalBlock(scope: !5315, file: !2, line: 3267, column: 21)
!5315 = distinct !DILexicalBlock(scope: !5282, file: !2, line: 3267, column: 9)
!5316 = !DILocalVariable(name: "__r2l171", scope: !5309, file: !2, line: 3270, type: !21)
!5317 = !DILocalVariable(name: "__r2l172", scope: !5318, file: !2, line: 3273, type: !27)
!5318 = distinct !DILexicalBlock(scope: !5319, file: !2, line: 3273, column: 22)
!5319 = distinct !DILexicalBlock(scope: !5320, file: !2, line: 3273, column: 21)
!5320 = distinct !DILexicalBlock(scope: !5321, file: !2, line: 3272, column: 216)
!5321 = distinct !DILexicalBlock(scope: !5312, file: !2, line: 3272, column: 17)
!5322 = !DILocalVariable(name: "__r2l173", scope: !5318, file: !2, line: 3273, type: !21)
!5323 = !DILocalVariable(name: "__r2l174", scope: !5324, file: !2, line: 3299, type: !27)
!5324 = distinct !DILexicalBlock(scope: !5325, file: !2, line: 3299, column: 18)
!5325 = distinct !DILexicalBlock(scope: !5326, file: !2, line: 3298, column: 48)
!5326 = distinct !DILexicalBlock(scope: !5327, file: !2, line: 3298, column: 17)
!5327 = distinct !DILexicalBlock(scope: !5328, file: !2, line: 3297, column: 61)
!5328 = distinct !DILexicalBlock(scope: !5314, file: !2, line: 3297, column: 13)
!5329 = !DILocalVariable(name: "__r2l175", scope: !5324, file: !2, line: 3299, type: !21)
!5330 = !DILocalVariable(name: "__r2l176", scope: !5331, file: !2, line: 3302, type: !17)
!5331 = distinct !DILexicalBlock(scope: !5332, file: !2, line: 3302, column: 18)
!5332 = distinct !DILexicalBlock(scope: !5326, file: !2, line: 3300, column: 20)
!5333 = !DILocalVariable(name: "__r2l177", scope: !5331, file: !2, line: 3302, type: !17)
!5334 = !DILocalVariable(name: "__r2l178", scope: !5331, file: !2, line: 3302, type: !17)
!5335 = !DILocalVariable(name: "__r2l179", scope: !5331, file: !2, line: 3302, type: !17)
!5336 = !DILocalVariable(name: "__r2l180", scope: !5331, file: !2, line: 3302, type: !5337)
!5337 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !135, size: 32)
!5338 = !DILocalVariable(name: "__r2l181", scope: !5339, file: !2, line: 3303, type: !17)
!5339 = distinct !DILexicalBlock(scope: !5332, file: !2, line: 3303, column: 18)
!5340 = !DILocalVariable(name: "__r2l182", scope: !5339, file: !2, line: 3303, type: !17)
!5341 = !DILocalVariable(name: "__r2l183", scope: !5339, file: !2, line: 3303, type: !17)
!5342 = !DILocalVariable(name: "__r2l184", scope: !5339, file: !2, line: 3303, type: !17)
!5343 = !DILocalVariable(name: "__r2l185", scope: !5339, file: !2, line: 3303, type: !5337)
!5344 = !DILocalVariable(name: "__r2l186", scope: !5345, file: !2, line: 3317, type: !27)
!5345 = distinct !DILexicalBlock(scope: !5346, file: !2, line: 3317, column: 18)
!5346 = distinct !DILexicalBlock(scope: !5347, file: !2, line: 3316, column: 56)
!5347 = distinct !DILexicalBlock(scope: !5348, file: !2, line: 3316, column: 24)
!5348 = distinct !DILexicalBlock(scope: !5349, file: !2, line: 3310, column: 17)
!5349 = distinct !DILexicalBlock(scope: !5350, file: !2, line: 3309, column: 67)
!5350 = distinct !DILexicalBlock(scope: !5328, file: !2, line: 3309, column: 20)
!5351 = !DILocalVariable(name: "__r2l187", scope: !5345, file: !2, line: 3317, type: !21)
!5352 = !DILocalVariable(name: "__r2l188", scope: !5353, file: !2, line: 3320, type: !17)
!5353 = distinct !DILexicalBlock(scope: !5354, file: !2, line: 3320, column: 18)
!5354 = distinct !DILexicalBlock(scope: !5347, file: !2, line: 3318, column: 20)
!5355 = !DILocalVariable(name: "__r2l189", scope: !5353, file: !2, line: 3320, type: !17)
!5356 = !DILocalVariable(name: "__r2l190", scope: !5353, file: !2, line: 3320, type: !17)
!5357 = !DILocalVariable(name: "__r2l191", scope: !5353, file: !2, line: 3320, type: !17)
!5358 = !DILocalVariable(name: "__r2l192", scope: !5353, file: !2, line: 3320, type: !5337)
!5359 = !DILocalVariable(name: "__r2l193", scope: !5360, file: !2, line: 3321, type: !17)
!5360 = distinct !DILexicalBlock(scope: !5354, file: !2, line: 3321, column: 18)
!5361 = !DILocalVariable(name: "__r2l194", scope: !5360, file: !2, line: 3321, type: !17)
!5362 = !DILocalVariable(name: "__r2l195", scope: !5360, file: !2, line: 3321, type: !17)
!5363 = !DILocalVariable(name: "__r2l196", scope: !5360, file: !2, line: 3321, type: !17)
!5364 = !DILocalVariable(name: "__r2l197", scope: !5360, file: !2, line: 3321, type: !5337)
!5365 = !DILocalVariable(name: "__r2l198", scope: !5366, file: !2, line: 3325, type: !5337)
!5366 = distinct !DILexicalBlock(scope: !5367, file: !2, line: 3325, column: 14)
!5367 = distinct !DILexicalBlock(scope: !5368, file: !2, line: 3324, column: 194)
!5368 = distinct !DILexicalBlock(scope: !5350, file: !2, line: 3324, column: 20)
!5369 = !DILocalVariable(name: "__r2l199", scope: !5366, file: !2, line: 3325, type: !4077)
!5370 = !DILocalVariable(name: "__r2l200", scope: !5371, file: !2, line: 3326, type: !5337)
!5371 = distinct !DILexicalBlock(scope: !5367, file: !2, line: 3326, column: 14)
!5372 = !DILocalVariable(name: "__r2l201", scope: !5371, file: !2, line: 3326, type: !4077)
!5373 = distinct !DIAssignID()
!5374 = !DILocation(line: 0, scope: !5282)
!5375 = distinct !DIAssignID()
!5376 = !DILocation(line: 3160, column: 40, scope: !5282)
!5377 = !DILocation(line: 3160, column: 35, scope: !5282, atomGroup: 1, atomRank: 3)
!5378 = !DILocation(line: 3160, column: 34, scope: !5282, atomGroup: 1, atomRank: 2)
!5379 = !DILocation(line: 3161, column: 34, scope: !5282, atomGroup: 2, atomRank: 3)
!5380 = !DILocation(line: 3161, column: 33, scope: !5282, atomGroup: 2, atomRank: 2)
!5381 = !DILocation(line: 3162, column: 57, scope: !5282, atomGroup: 3, atomRank: 3)
!5382 = !DILocation(line: 3162, column: 33, scope: !5282, atomGroup: 3, atomRank: 2)
!5383 = !DILocation(line: 3168, column: 5, scope: !5282)
!5384 = !DILocation(line: 3169, column: 5, scope: !5282)
!5385 = !DILocation(line: 3171, column: 15, scope: !5386, atomGroup: 4, atomRank: 1)
!5386 = distinct !DILexicalBlock(scope: !5282, file: !2, line: 3171, column: 9)
!5387 = !DILocation(line: 3173, column: 15, scope: !5388, atomGroup: 6, atomRank: 2)
!5388 = distinct !DILexicalBlock(scope: !5386, file: !2, line: 3171, column: 21)
!5389 = !DILocation(line: 3175, column: 13, scope: !5390)
!5390 = distinct !DILexicalBlock(scope: !5388, file: !2, line: 3175, column: 13)
!5391 = !DILocation(line: 3175, column: 158, scope: !5390, atomGroup: 8, atomRank: 2)
!5392 = !DILocation(line: 3175, column: 158, scope: !5390, atomGroup: 8, atomRank: 1)
!5393 = !DILocation(line: 3178, column: 17, scope: !5388, atomGroup: 10, atomRank: 2)
!5394 = !DILocation(line: 3178, column: 9, scope: !5388, atomGroup: 10, atomRank: 1)
!5395 = !DILocation(line: 3180, column: 24, scope: !5396, atomGroup: 11, atomRank: 1)
!5396 = distinct !DILexicalBlock(scope: !5388, file: !2, line: 3178, column: 169)
!5397 = !DILocation(line: 3181, column: 23, scope: !5396)
!5398 = !DILocation(line: 3181, column: 23, scope: !5396, atomGroup: 12, atomRank: 2)
!5399 = !DILocation(line: 3182, column: 17, scope: !5396)
!5400 = !DILocation(line: 3184, column: 17, scope: !5396, atomGroup: 14, atomRank: 1)
!5401 = !DILocation(line: 3186, column: 24, scope: !5396, atomGroup: 15, atomRank: 1)
!5402 = !DILocation(line: 3187, column: 23, scope: !5396)
!5403 = !DILocation(line: 3187, column: 23, scope: !5396, atomGroup: 16, atomRank: 2)
!5404 = !DILocation(line: 3189, column: 17, scope: !5396, atomGroup: 18, atomRank: 1)
!5405 = !DILocation(line: 3191, column: 24, scope: !5396, atomGroup: 19, atomRank: 1)
!5406 = !DILocation(line: 3192, column: 23, scope: !5396)
!5407 = !DILocation(line: 3192, column: 23, scope: !5396, atomGroup: 20, atomRank: 2)
!5408 = !DILocation(line: 3194, column: 17, scope: !5396, atomGroup: 22, atomRank: 1)
!5409 = !DILocation(line: 0, scope: !5396)
!5410 = !DILocation(line: 3196, column: 13, scope: !5411)
!5411 = distinct !DILexicalBlock(scope: !5388, file: !2, line: 3196, column: 13)
!5412 = !DILocation(line: 0, scope: !5388)
!5413 = !DILocation(line: 3196, column: 13, scope: !5411, atomGroup: 23, atomRank: 2)
!5414 = !DILocation(line: 3196, column: 13, scope: !5411, atomGroup: 23, atomRank: 1)
!5415 = !DILocation(line: 3197, column: 22, scope: !5416)
!5416 = distinct !DILexicalBlock(scope: !5411, file: !2, line: 3196, column: 46)
!5417 = !DILocation(line: 3197, column: 48, scope: !5416)
!5418 = !DILocation(line: 3197, column: 46, scope: !5416)
!5419 = !DILocation(line: 3197, column: 29, scope: !5416, atomGroup: 24, atomRank: 3)
!5420 = !DILocation(line: 3197, column: 22, scope: !5416, atomGroup: 24, atomRank: 2)
!5421 = !DILocation(line: 3197, column: 20, scope: !5416, atomGroup: 24, atomRank: 1)
!5422 = !DILocation(line: 3198, column: 9, scope: !5416)
!5423 = !DILocation(line: 3199, column: 9, scope: !5388)
!5424 = !DILocation(line: 3200, column: 9, scope: !5388)
!5425 = !DILocation(line: 3201, column: 9, scope: !5388)
!5426 = !DILocation(line: 3201, column: 205, scope: !5388)
!5427 = !DILocation(line: 3201, column: 215, scope: !5388, atomGroup: 25, atomRank: 1)
!5428 = !DILocation(line: 3202, column: 17, scope: !5388, atomGroup: 26, atomRank: 2)
!5429 = !DILocation(line: 3202, column: 9, scope: !5388, atomGroup: 26, atomRank: 1)
!5430 = !DILocation(line: 3205, column: 30, scope: !5431)
!5431 = distinct !DILexicalBlock(scope: !5388, file: !2, line: 3202, column: 163)
!5432 = !DILocation(line: 3205, column: 30, scope: !5431, atomGroup: 27, atomRank: 2)
!5433 = !DILocation(line: 3205, column: 30, scope: !5431, atomGroup: 27, atomRank: 1)
!5434 = !DILocation(line: 3206, column: 17, scope: !5431, atomGroup: 28, atomRank: 1)
!5435 = !DILocation(line: 3210, column: 15, scope: !5300, atomGroup: 30, atomRank: 2)
!5436 = !DILocation(line: 3211, column: 9, scope: !5300)
!5437 = !DILocation(line: 3212, column: 13, scope: !5438)
!5438 = distinct !DILexicalBlock(scope: !5300, file: !2, line: 3212, column: 13)
!5439 = !DILocation(line: 3212, column: 13, scope: !5438, atomGroup: 31, atomRank: 2)
!5440 = !DILocation(line: 3212, column: 13, scope: !5438, atomGroup: 31, atomRank: 1)
!5441 = !DILocation(line: 3212, column: 22, scope: !5438, atomGroup: 32, atomRank: 2)
!5442 = !DILocation(line: 3212, column: 22, scope: !5438, atomGroup: 32, atomRank: 1)
!5443 = !DILocation(line: 3213, column: 17, scope: !5444)
!5444 = distinct !DILexicalBlock(scope: !5445, file: !2, line: 3213, column: 17)
!5445 = distinct !DILexicalBlock(scope: !5438, file: !2, line: 3212, column: 27)
!5446 = !DILocation(line: 3213, column: 17, scope: !5444, atomGroup: 33, atomRank: 2)
!5447 = !DILocation(line: 3213, column: 49, scope: !5444, atomGroup: 33, atomRank: 1)
!5448 = !DILocation(line: 3213, column: 52, scope: !5444)
!5449 = !DILocation(line: 3213, column: 52, scope: !5444, atomGroup: 34, atomRank: 2)
!5450 = !DILocation(line: 3213, column: 49, scope: !5444, atomGroup: 34, atomRank: 1)
!5451 = !DILocation(line: 0, scope: !5444)
!5452 = !DILocation(line: 3219, column: 18, scope: !5299)
!5453 = !DILocation(line: 3219, column: 30, scope: !5299, atomGroup: 35, atomRank: 2)
!5454 = !DILocation(line: 3219, column: 30, scope: !5299, atomGroup: 35, atomRank: 1)
!5455 = !DILocation(line: 3220, column: 40, scope: !5297, atomGroup: 36, atomRank: 2)
!5456 = !DILocation(line: 0, scope: !5297)
!5457 = !DILocation(line: 3220, column: 99, scope: !5297)
!5458 = !DILocation(line: 3221, column: 9, scope: !5298)
!5459 = !DILocation(line: 3222, column: 15, scope: !5300)
!5460 = !DILocation(line: 3222, column: 15, scope: !5300, atomGroup: 38, atomRank: 2)
!5461 = !DILocation(line: 3224, column: 13, scope: !5462)
!5462 = distinct !DILexicalBlock(scope: !5300, file: !2, line: 3224, column: 13)
!5463 = !DILocation(line: 3224, column: 13, scope: !5462, atomGroup: 40, atomRank: 2)
!5464 = !DILocation(line: 0, scope: !5462)
!5465 = !DILocation(line: 3224, column: 13, scope: !5462, atomGroup: 40, atomRank: 1)
!5466 = !DILocation(line: 3225, column: 13, scope: !5467, atomGroup: 41, atomRank: 1)
!5467 = distinct !DILexicalBlock(scope: !5462, file: !2, line: 3224, column: 46)
!5468 = !DILocation(line: 3228, column: 21, scope: !5469, atomGroup: 43, atomRank: 1)
!5469 = distinct !DILexicalBlock(scope: !5467, file: !2, line: 3225, column: 173)
!5470 = !DILocation(line: 3237, column: 13, scope: !5471, atomGroup: 48, atomRank: 1)
!5471 = distinct !DILexicalBlock(scope: !5462, file: !2, line: 3236, column: 16)
!5472 = !DILocation(line: 3240, column: 21, scope: !5473, atomGroup: 50, atomRank: 1)
!5473 = distinct !DILexicalBlock(scope: !5471, file: !2, line: 3237, column: 173)
!5474 = !DILocation(line: 3243, column: 21, scope: !5473, atomGroup: 52, atomRank: 1)
!5475 = !DILocation(line: 0, scope: !5300)
!5476 = !DILocation(line: 3249, column: 9, scope: !5300)
!5477 = !DILocation(line: 3250, column: 9, scope: !5300)
!5478 = !DILocation(line: 3251, column: 9, scope: !5300)
!5479 = !DILocation(line: 3252, column: 9, scope: !5300)
!5480 = !DILocation(line: 3253, column: 9, scope: !5300)
!5481 = !DILocation(line: 0, scope: !4027, inlinedAt: !5482)
!5482 = distinct !DILocation(line: 3254, column: 9, scope: !5300)
!5483 = !DILocation(line: 2536, column: 5, scope: !4027, inlinedAt: !5482)
!5484 = !DILocation(line: 2537, column: 5, scope: !4027, inlinedAt: !5482)
!5485 = !DILocation(line: 2538, column: 5, scope: !4027, inlinedAt: !5482)
!5486 = !DILocation(line: 2539, column: 9, scope: !4035, inlinedAt: !5482)
!5487 = !DILocation(line: 2539, column: 9, scope: !4035, inlinedAt: !5482, atomGroup: 1, atomRank: 2)
!5488 = !DILocation(line: 2539, column: 9, scope: !4035, inlinedAt: !5482, atomGroup: 1, atomRank: 1)
!5489 = !DILocation(line: 2540, column: 9, scope: !4039, inlinedAt: !5482)
!5490 = !DILocation(line: 2541, column: 5, scope: !4039, inlinedAt: !5482)
!5491 = !DILocation(line: 3255, column: 9, scope: !5300)
!5492 = !DILocation(line: 3256, column: 13, scope: !5306)
!5493 = !DILocation(line: 3256, column: 26, scope: !5306)
!5494 = !DILocation(line: 3256, column: 26, scope: !5306, atomGroup: 55, atomRank: 2)
!5495 = !DILocation(line: 3256, column: 26, scope: !5306, atomGroup: 55, atomRank: 1)
!5496 = !DILocation(line: 3257, column: 40, scope: !5304)
!5497 = !DILocation(line: 3257, column: 236, scope: !5304)
!5498 = !DILocation(line: 3257, column: 236, scope: !5304, atomGroup: 56, atomRank: 2)
!5499 = !DILocation(line: 0, scope: !5304)
!5500 = !DILocation(line: 3257, column: 274, scope: !5304)
!5501 = !DILocation(line: 3259, column: 13, scope: !5502)
!5502 = distinct !DILexicalBlock(scope: !5300, file: !2, line: 3259, column: 13)
!5503 = !DILocation(line: 3258, column: 9, scope: !5305)
!5504 = !DILocation(line: 3259, column: 26, scope: !5502)
!5505 = !DILocation(line: 3259, column: 26, scope: !5502, atomGroup: 58, atomRank: 2)
!5506 = !DILocation(line: 3259, column: 26, scope: !5502, atomGroup: 58, atomRank: 1)
!5507 = !DILocation(line: 3260, column: 39, scope: !5508)
!5508 = distinct !DILexicalBlock(scope: !5502, file: !2, line: 3259, column: 31)
!5509 = !DILocation(line: 3260, column: 45, scope: !5508)
!5510 = !DILocation(line: 3260, column: 21, scope: !5508, atomGroup: 59, atomRank: 2)
!5511 = !DILocation(line: 3260, column: 19, scope: !5508, atomGroup: 59, atomRank: 1)
!5512 = !DILocation(line: 3261, column: 13, scope: !5508)
!5513 = !DILocation(line: 3263, column: 13, scope: !5514)
!5514 = distinct !DILexicalBlock(scope: !5300, file: !2, line: 3263, column: 13)
!5515 = !DILocation(line: 3262, column: 9, scope: !5508)
!5516 = !DILocation(line: 3263, column: 26, scope: !5514)
!5517 = !DILocation(line: 3263, column: 26, scope: !5514, atomGroup: 60, atomRank: 2)
!5518 = !DILocation(line: 3263, column: 26, scope: !5514, atomGroup: 60, atomRank: 1)
!5519 = !DILocation(line: 3264, column: 13, scope: !5520)
!5520 = distinct !DILexicalBlock(scope: !5514, file: !2, line: 3263, column: 31)
!5521 = !DILocation(line: 3265, column: 9, scope: !5520)
!5522 = !DILocation(line: 3268, column: 13, scope: !5313)
!5523 = !DILocation(line: 3268, column: 13, scope: !5313, atomGroup: 62, atomRank: 2)
!5524 = !DILocation(line: 3268, column: 13, scope: !5313, atomGroup: 62, atomRank: 1)
!5525 = !DILocation(line: 3269, column: 17, scope: !5311)
!5526 = !DILocation(line: 3269, column: 17, scope: !5311, atomGroup: 63, atomRank: 2)
!5527 = !DILocation(line: 3269, column: 17, scope: !5311, atomGroup: 63, atomRank: 1)
!5528 = !DILocation(line: 3270, column: 44, scope: !5309, atomGroup: 64, atomRank: 2)
!5529 = !DILocation(line: 0, scope: !5309)
!5530 = !DILocation(line: 3270, column: 225, scope: !5309)
!5531 = !DILocation(line: 3271, column: 13, scope: !5310)
!5532 = !DILocation(line: 3272, column: 18, scope: !5321)
!5533 = !DILocation(line: 3272, column: 18, scope: !5321, atomGroup: 66, atomRank: 2)
!5534 = !DILocation(line: 3272, column: 191, scope: !5321, atomGroup: 66, atomRank: 1)
!5535 = !DILocation(line: 3272, column: 199, scope: !5321)
!5536 = !DILocation(line: 3272, column: 211, scope: !5321, atomGroup: 67, atomRank: 2)
!5537 = !DILocation(line: 3272, column: 191, scope: !5321, atomGroup: 67, atomRank: 1)
!5538 = !DILocation(line: 3273, column: 48, scope: !5318, atomGroup: 68, atomRank: 2)
!5539 = !DILocation(line: 0, scope: !5318)
!5540 = !DILocation(line: 3273, column: 111, scope: !5318)
!5541 = !DILocation(line: 3273, column: 21, scope: !5319, atomGroup: 70, atomRank: 2)
!5542 = !DILocation(line: 3273, column: 21, scope: !5319, atomGroup: 70, atomRank: 1)
!5543 = !DILocation(line: 3274, column: 21, scope: !5544)
!5544 = distinct !DILexicalBlock(scope: !5319, file: !2, line: 3273, column: 152)
!5545 = !DILocation(line: 3275, column: 21, scope: !5544)
!5546 = !DILocation(line: 3276, column: 25, scope: !5547)
!5547 = distinct !DILexicalBlock(scope: !5544, file: !2, line: 3276, column: 25)
!5548 = !DILocation(line: 3276, column: 25, scope: !5547, atomGroup: 71, atomRank: 2)
!5549 = !DILocation(line: 3276, column: 25, scope: !5547, atomGroup: 71, atomRank: 1)
!5550 = !DILocation(line: 3277, column: 25, scope: !5551)
!5551 = distinct !DILexicalBlock(scope: !5547, file: !2, line: 3276, column: 226)
!5552 = !DILocation(line: 3278, column: 21, scope: !5551)
!5553 = !DILocation(line: 3279, column: 25, scope: !5554)
!5554 = distinct !DILexicalBlock(scope: !5544, file: !2, line: 3279, column: 25)
!5555 = !DILocation(line: 3279, column: 25, scope: !5554, atomGroup: 72, atomRank: 2)
!5556 = !DILocation(line: 3279, column: 25, scope: !5554, atomGroup: 72, atomRank: 1)
!5557 = !DILocation(line: 3280, column: 25, scope: !5558)
!5558 = distinct !DILexicalBlock(scope: !5554, file: !2, line: 3279, column: 226)
!5559 = !DILocation(line: 3281, column: 21, scope: !5558)
!5560 = !DILocation(line: 3284, column: 18, scope: !5561)
!5561 = distinct !DILexicalBlock(scope: !5312, file: !2, line: 3284, column: 17)
!5562 = !DILocation(line: 3284, column: 18, scope: !5561, atomGroup: 73, atomRank: 2)
!5563 = !DILocation(line: 3284, column: 17, scope: !5561, atomGroup: 73, atomRank: 1)
!5564 = !DILocation(line: 3285, column: 21, scope: !5565)
!5565 = distinct !DILexicalBlock(scope: !5566, file: !2, line: 3285, column: 21)
!5566 = distinct !DILexicalBlock(scope: !5561, file: !2, line: 3284, column: 192)
!5567 = !DILocation(line: 3285, column: 174, scope: !5565)
!5568 = !DILocation(line: 3285, column: 174, scope: !5565, atomGroup: 74, atomRank: 2)
!5569 = !DILocation(line: 3285, column: 174, scope: !5565, atomGroup: 74, atomRank: 1)
!5570 = !DILocation(line: 3286, column: 21, scope: !5571)
!5571 = distinct !DILexicalBlock(scope: !5565, file: !2, line: 3285, column: 182)
!5572 = !DILocation(line: 3287, column: 21, scope: !5571)
!5573 = !DILocation(line: 3288, column: 25, scope: !5574)
!5574 = distinct !DILexicalBlock(scope: !5571, file: !2, line: 3288, column: 25)
!5575 = !DILocation(line: 3288, column: 25, scope: !5574, atomGroup: 75, atomRank: 2)
!5576 = !DILocation(line: 3288, column: 25, scope: !5574, atomGroup: 75, atomRank: 1)
!5577 = !DILocation(line: 3289, column: 32, scope: !5578)
!5578 = distinct !DILexicalBlock(scope: !5574, file: !2, line: 3288, column: 60)
!5579 = !DILocation(line: 3289, column: 32, scope: !5578, atomGroup: 76, atomRank: 2)
!5580 = !DILocation(line: 3289, column: 32, scope: !5578, atomGroup: 76, atomRank: 1)
!5581 = !DILocation(line: 3290, column: 61, scope: !5582)
!5582 = distinct !DILexicalBlock(scope: !5578, file: !2, line: 3290, column: 29)
!5583 = !DILocation(line: 3290, column: 59, scope: !5582)
!5584 = !DILocation(line: 3290, column: 92, scope: !5582)
!5585 = !DILocation(line: 3290, column: 38, scope: !5582)
!5586 = !DILocation(line: 3290, column: 35, scope: !5582, atomGroup: 77, atomRank: 2)
!5587 = !DILocation(line: 3290, column: 35, scope: !5582, atomGroup: 77, atomRank: 1)
!5588 = !DILocation(line: 3291, column: 29, scope: !5589)
!5589 = distinct !DILexicalBlock(scope: !5582, file: !2, line: 3290, column: 114)
!5590 = !DILocation(line: 3292, column: 25, scope: !5589)
!5591 = !DILocation(line: 3297, column: 13, scope: !5328)
!5592 = !DILocation(line: 3297, column: 13, scope: !5328, atomGroup: 78, atomRank: 2)
!5593 = !DILocation(line: 3297, column: 13, scope: !5328, atomGroup: 78, atomRank: 1)
!5594 = !DILocation(line: 3298, column: 17, scope: !5326)
!5595 = !DILocation(line: 3298, column: 17, scope: !5326, atomGroup: 79, atomRank: 2)
!5596 = !DILocation(line: 3298, column: 17, scope: !5326, atomGroup: 79, atomRank: 1)
!5597 = !DILocation(line: 3299, column: 44, scope: !5324, atomGroup: 80, atomRank: 2)
!5598 = !DILocation(line: 0, scope: !5324)
!5599 = !DILocation(line: 3299, column: 225, scope: !5324)
!5600 = !DILocation(line: 3300, column: 13, scope: !5325)
!5601 = !DILocation(line: 3301, column: 17, scope: !5332)
!5602 = !DILocation(line: 0, scope: !5331)
!5603 = !DILocation(line: 3302, column: 205, scope: !5331)
!5604 = !DILocation(line: 3302, column: 432, scope: !5331)
!5605 = !DILocation(line: 3302, column: 407, scope: !5331)
!5606 = !DILocation(line: 0, scope: !5339)
!5607 = !DILocation(line: 3303, column: 205, scope: !5339)
!5608 = !DILocation(line: 3303, column: 429, scope: !5339)
!5609 = !DILocation(line: 3303, column: 407, scope: !5339)
!5610 = !DILocation(line: 3304, column: 21, scope: !5611)
!5611 = distinct !DILexicalBlock(scope: !5332, file: !2, line: 3304, column: 21)
!5612 = !DILocation(line: 3304, column: 34, scope: !5611)
!5613 = !DILocation(line: 3304, column: 34, scope: !5611, atomGroup: 92, atomRank: 2)
!5614 = !DILocation(line: 3304, column: 34, scope: !5611, atomGroup: 92, atomRank: 1)
!5615 = !DILocation(line: 3305, column: 21, scope: !5616)
!5616 = distinct !DILexicalBlock(scope: !5611, file: !2, line: 3304, column: 39)
!5617 = !DILocation(line: 3305, column: 217, scope: !5616)
!5618 = !DILocation(line: 3305, column: 223, scope: !5616, atomGroup: 93, atomRank: 1)
!5619 = !DILocation(line: 3306, column: 17, scope: !5616)
!5620 = !DILocation(line: 3307, column: 17, scope: !5332)
!5621 = !DILocation(line: 3309, column: 20, scope: !5350)
!5622 = !DILocation(line: 3309, column: 20, scope: !5350, atomGroup: 94, atomRank: 2)
!5623 = !DILocation(line: 3309, column: 20, scope: !5350, atomGroup: 94, atomRank: 1)
!5624 = !DILocation(line: 3310, column: 48, scope: !5348)
!5625 = !DILocation(line: 3310, column: 231, scope: !5348)
!5626 = !DILocation(line: 3310, column: 240, scope: !5348)
!5627 = !DILocation(line: 3310, column: 249, scope: !5348)
!5628 = !DILocation(line: 3310, column: 249, scope: !5348, atomGroup: 95, atomRank: 2)
!5629 = !DILocation(line: 3310, column: 249, scope: !5348, atomGroup: 95, atomRank: 1)
!5630 = !DILocation(line: 3311, column: 21, scope: !5631)
!5631 = distinct !DILexicalBlock(scope: !5632, file: !2, line: 3311, column: 21)
!5632 = distinct !DILexicalBlock(scope: !5348, file: !2, line: 3310, column: 257)
!5633 = !DILocation(line: 3311, column: 21, scope: !5631, atomGroup: 96, atomRank: 2)
!5634 = !DILocation(line: 3311, column: 21, scope: !5631, atomGroup: 96, atomRank: 1)
!5635 = !DILocation(line: 3312, column: 21, scope: !5636)
!5636 = distinct !DILexicalBlock(scope: !5631, file: !2, line: 3311, column: 42)
!5637 = !DILocation(line: 3313, column: 17, scope: !5636)
!5638 = !DILocation(line: 3314, column: 21, scope: !5639)
!5639 = distinct !DILexicalBlock(scope: !5631, file: !2, line: 3313, column: 24)
!5640 = !DILocation(line: 3316, column: 24, scope: !5347)
!5641 = !DILocation(line: 3316, column: 24, scope: !5347, atomGroup: 97, atomRank: 2)
!5642 = !DILocation(line: 3316, column: 24, scope: !5347, atomGroup: 97, atomRank: 1)
!5643 = !DILocation(line: 3317, column: 44, scope: !5345, atomGroup: 98, atomRank: 2)
!5644 = !DILocation(line: 0, scope: !5345)
!5645 = !DILocation(line: 3317, column: 225, scope: !5345)
!5646 = !DILocation(line: 3318, column: 13, scope: !5346)
!5647 = !DILocation(line: 3319, column: 17, scope: !5354)
!5648 = !DILocation(line: 0, scope: !5353)
!5649 = !DILocation(line: 3320, column: 205, scope: !5353)
!5650 = !DILocation(line: 3320, column: 432, scope: !5353)
!5651 = !DILocation(line: 3320, column: 407, scope: !5353)
!5652 = !DILocation(line: 0, scope: !5360)
!5653 = !DILocation(line: 3321, column: 205, scope: !5360)
!5654 = !DILocation(line: 3321, column: 429, scope: !5360)
!5655 = !DILocation(line: 3321, column: 407, scope: !5360)
!5656 = !DILocation(line: 3322, column: 17, scope: !5354)
!5657 = !DILocation(line: 3324, column: 20, scope: !5368)
!5658 = !DILocation(line: 3324, column: 20, scope: !5368, atomGroup: 110, atomRank: 2)
!5659 = !DILocation(line: 3324, column: 20, scope: !5368, atomGroup: 110, atomRank: 1)
!5660 = !DILocation(line: 3325, column: 41, scope: !5366)
!5661 = !DILocation(line: 0, scope: !5366)
!5662 = !DILocation(line: 3325, column: 297, scope: !5366)
!5663 = !DILocation(line: 3325, column: 272, scope: !5366)
!5664 = !DILocation(line: 3326, column: 41, scope: !5371)
!5665 = !DILocation(line: 3326, column: 237, scope: !5371, atomGroup: 113, atomRank: 2)
!5666 = !DILocation(line: 0, scope: !5371)
!5667 = !DILocation(line: 3326, column: 299, scope: !5371)
!5668 = !DILocation(line: 3326, column: 274, scope: !5371)
!5669 = !DILocation(line: 3327, column: 17, scope: !5670)
!5670 = distinct !DILexicalBlock(scope: !5367, file: !2, line: 3327, column: 17)
!5671 = !DILocation(line: 3327, column: 34, scope: !5670, atomGroup: 115, atomRank: 2)
!5672 = !DILocation(line: 3327, column: 34, scope: !5670, atomGroup: 115, atomRank: 1)
!5673 = !DILocation(line: 3328, column: 21, scope: !5674)
!5674 = distinct !DILexicalBlock(scope: !5675, file: !2, line: 3328, column: 21)
!5675 = distinct !DILexicalBlock(scope: !5670, file: !2, line: 3327, column: 51)
!5676 = !DILocation(line: 3328, column: 21, scope: !5674, atomGroup: 116, atomRank: 2)
!5677 = !DILocation(line: 3328, column: 21, scope: !5674, atomGroup: 116, atomRank: 1)
!5678 = !DILocation(line: 3329, column: 21, scope: !5679)
!5679 = distinct !DILexicalBlock(scope: !5674, file: !2, line: 3328, column: 42)
!5680 = !DILocation(line: 3330, column: 17, scope: !5679)
!5681 = !DILocation(line: 3331, column: 21, scope: !5682)
!5682 = distinct !DILexicalBlock(scope: !5674, file: !2, line: 3330, column: 24)
!5683 = !DILocation(line: 3334, column: 20, scope: !5684)
!5684 = distinct !DILexicalBlock(scope: !5368, file: !2, line: 3334, column: 20)
!5685 = !DILocation(line: 3334, column: 20, scope: !5684, atomGroup: 117, atomRank: 2)
!5686 = !DILocation(line: 3334, column: 20, scope: !5684, atomGroup: 117, atomRank: 1)
!5687 = !DILocation(line: 3335, column: 19, scope: !5688, atomGroup: 118, atomRank: 2)
!5688 = distinct !DILexicalBlock(scope: !5684, file: !2, line: 3334, column: 192)
!5689 = !DILocation(line: 3336, column: 33, scope: !5690)
!5690 = distinct !DILexicalBlock(scope: !5688, file: !2, line: 3336, column: 17)
!5691 = !DILocation(line: 3336, column: 17, scope: !5690)
!5692 = !DILocation(line: 3336, column: 197, scope: !5690, atomGroup: 119, atomRank: 2)
!5693 = !DILocation(line: 3336, column: 197, scope: !5690, atomGroup: 119, atomRank: 1)
!5694 = !DILocation(line: 3341, column: 17, scope: !5695, atomGroup: 122, atomRank: 1)
!5695 = distinct !DILexicalBlock(scope: !5688, file: !2, line: 3341, column: 17)
!5696 = !DILocation(line: 3342, column: 21, scope: !5697)
!5697 = distinct !DILexicalBlock(scope: !5698, file: !2, line: 3342, column: 21)
!5698 = distinct !DILexicalBlock(scope: !5695, file: !2, line: 3341, column: 22)
!5699 = !DILocation(line: 3342, column: 21, scope: !5697, atomGroup: 123, atomRank: 2)
!5700 = !DILocation(line: 3342, column: 21, scope: !5697, atomGroup: 123, atomRank: 1)
!5701 = !DILocation(line: 3343, column: 21, scope: !5702)
!5702 = distinct !DILexicalBlock(scope: !5697, file: !2, line: 3342, column: 42)
!5703 = !DILocation(line: 3344, column: 17, scope: !5702)
!5704 = !DILocation(line: 3345, column: 21, scope: !5705)
!5705 = distinct !DILexicalBlock(scope: !5697, file: !2, line: 3344, column: 24)
!5706 = !DILocation(line: 3351, column: 13, scope: !5707)
!5707 = distinct !DILexicalBlock(scope: !5708, file: !2, line: 3351, column: 13)
!5708 = distinct !DILexicalBlock(scope: !5709, file: !2, line: 3350, column: 21)
!5709 = distinct !DILexicalBlock(scope: !5282, file: !2, line: 3350, column: 9)
!5710 = !DILocation(line: 3351, column: 26, scope: !5707)
!5711 = !DILocation(line: 3351, column: 26, scope: !5707, atomGroup: 125, atomRank: 2)
!5712 = !DILocation(line: 3351, column: 26, scope: !5707, atomGroup: 125, atomRank: 1)
!5713 = !DILocation(line: 3352, column: 13, scope: !5714)
!5714 = distinct !DILexicalBlock(scope: !5707, file: !2, line: 3351, column: 31)
!5715 = !DILocation(line: 3353, column: 9, scope: !5714)
!5716 = !DILocation(line: 3355, column: 1, scope: !5282)
!5717 = !DILocation(line: 3355, column: 1, scope: !5282, atomGroup: 126, atomRank: 1)
!5718 = !DISubprogram(name: "BtlMove_SetLeanZ", scope: !2, file: !2, line: 1927, type: !170, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5719 = !DISubprogram(name: "BtlParam_GetRecoverKiCost", scope: !2, file: !2, line: 1984, type: !125, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5720 = !DISubprogram(name: "BtlMember_HasKi", scope: !2, file: !2, line: 1935, type: !108, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5721 = !DISubprogram(name: "BtlAct_QueueFlag21Action", scope: !2, file: !2, line: 1981, type: !125, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5722 = !DISubprogram(name: "BtlMember_Damage", scope: !2, file: !2, line: 1985, type: !180, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5723 = !DISubprogram(name: "BtlCharApi_ShakeCamsNear", scope: !2, file: !2, line: 1986, type: !5724, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5724 = !DISubroutineType(types: !5725)
!5725 = !{null, !4077, !15, !15, !15, !15}
!5726 = !DISubprogram(name: "BtlCharApi_RumbleNear", scope: !2, file: !2, line: 1987, type: !5724, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5727 = !DISubprogram(name: "BtlAct_QueueFlag21ActionB", scope: !2, file: !2, line: 1982, type: !125, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5728 = !DISubprogram(name: "Vec3_Normalize", scope: !2, file: !2, line: 1879, type: !5729, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5729 = !DISubroutineType(types: !5730)
!5730 = !{null, !4077, !4077}
!5731 = !DISubprogram(name: "Vec3_Dot", scope: !2, file: !2, line: 1880, type: !5732, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5732 = !DISubroutineType(types: !5733)
!5733 = !{!15, !4077, !4077}
!5734 = !DISubprogram(name: "BtlCharSnd_StopCommon", scope: !2, file: !2, line: 1942, type: !111, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5735 = distinct !DISubprogram(name: "BtlAct_BlowRecoverHandler", scope: !2, file: !2, line: 3359, type: !108, scopeLine: 3359, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !5736, keyInstructions: true)
!5736 = !{!5737, !5738, !5739, !5740, !5741, !5742, !5746, !5747, !5748, !5752}
!5737 = !DILocalVariable(name: "chr", arg: 1, scope: !5735, file: !2, line: 3359, type: !21)
!5738 = !DILocalVariable(name: "phase", arg: 2, scope: !5735, file: !2, line: 3359, type: !27)
!5739 = !DILocalVariable(name: "pos", scope: !5735, file: !2, line: 3360, type: !130)
!5740 = !DILocalVariable(name: "air", scope: !5735, file: !2, line: 3361, type: !27)
!5741 = !DILocalVariable(name: "t", scope: !5735, file: !2, line: 3362, type: !15)
!5742 = !DILocalVariable(name: "__r2l202", scope: !5743, file: !2, line: 3365, type: !17)
!5743 = distinct !DILexicalBlock(scope: !5744, file: !2, line: 3365, column: 10)
!5744 = distinct !DILexicalBlock(scope: !5745, file: !2, line: 3364, column: 21)
!5745 = distinct !DILexicalBlock(scope: !5735, file: !2, line: 3364, column: 9)
!5746 = !DILocalVariable(name: "__r2l203", scope: !5743, file: !2, line: 3365, type: !28)
!5747 = !DILocalVariable(name: "__r2l204", scope: !5743, file: !2, line: 3365, type: !21)
!5748 = !DILocalVariable(name: "__r2l205", scope: !5749, file: !2, line: 3383, type: !15)
!5749 = distinct !DILexicalBlock(scope: !5750, file: !2, line: 3383, column: 10)
!5750 = distinct !DILexicalBlock(scope: !5751, file: !2, line: 3371, column: 21)
!5751 = distinct !DILexicalBlock(scope: !5735, file: !2, line: 3371, column: 9)
!5752 = !DILocalVariable(name: "__r2l206", scope: !5749, file: !2, line: 3383, type: !21)
!5753 = !DILocation(line: 0, scope: !5735)
!5754 = !DILocation(line: 3364, column: 15, scope: !5745, atomGroup: 1, atomRank: 1)
!5755 = !DILocation(line: 0, scope: !5743)
!5756 = !DILocation(line: 3365, column: 76, scope: !5743)
!5757 = !DILocation(line: 3365, column: 76, scope: !5743, atomGroup: 3, atomRank: 2)
!5758 = !DILocation(line: 3365, column: 151, scope: !5743)
!5759 = !DILocation(line: 3366, column: 15, scope: !5744, atomGroup: 5, atomRank: 2)
!5760 = !DILocation(line: 3367, column: 14, scope: !5744)
!5761 = !DILocation(line: 3367, column: 20, scope: !5744)
!5762 = !DILocation(line: 3367, column: 20, scope: !5744, atomGroup: 6, atomRank: 2)
!5763 = !DILocation(line: 3367, column: 20, scope: !5744, atomGroup: 6, atomRank: 1)
!5764 = !DILocation(line: 3368, column: 9, scope: !5744)
!5765 = !DILocation(line: 3369, column: 9, scope: !5744)
!5766 = !DILocation(line: 3371, column: 15, scope: !5751, atomGroup: 7, atomRank: 1)
!5767 = !DILocation(line: 3372, column: 15, scope: !5750, atomGroup: 8, atomRank: 2)
!5768 = !DILocation(line: 3373, column: 13, scope: !5769)
!5769 = distinct !DILexicalBlock(scope: !5750, file: !2, line: 3373, column: 13)
!5770 = !DILocation(line: 3373, column: 13, scope: !5769, atomGroup: 9, atomRank: 2)
!5771 = !DILocation(line: 3373, column: 13, scope: !5769, atomGroup: 9, atomRank: 1)
!5772 = !DILocation(line: 3374, column: 17, scope: !5773)
!5773 = distinct !DILexicalBlock(scope: !5774, file: !2, line: 3374, column: 17)
!5774 = distinct !DILexicalBlock(scope: !5769, file: !2, line: 3373, column: 186)
!5775 = !DILocation(line: 3374, column: 17, scope: !5773, atomGroup: 10, atomRank: 2)
!5776 = !DILocation(line: 0, scope: !5773)
!5777 = !DILocation(line: 3380, column: 284, scope: !5750)
!5778 = !DILocation(line: 3380, column: 9, scope: !5750)
!5779 = !DILocation(line: 3381, column: 9, scope: !5750)
!5780 = !DILocation(line: 3382, column: 29, scope: !5750)
!5781 = !DILocation(line: 3382, column: 27, scope: !5750, atomGroup: 11, atomRank: 2)
!5782 = !DILocation(line: 3383, column: 36, scope: !5749)
!5783 = !DILocation(line: 3383, column: 232, scope: !5749)
!5784 = !DILocation(line: 3383, column: 238, scope: !5749, atomGroup: 12, atomRank: 2)
!5785 = !DILocation(line: 0, scope: !5749)
!5786 = !DILocation(line: 3383, column: 274, scope: !5749)
!5787 = !DILocation(line: 3384, column: 5, scope: !5750)
!5788 = !DILocation(line: 3385, column: 1, scope: !5735, atomGroup: 14, atomRank: 1)
!5789 = distinct !DISubprogram(name: "BtlAct_LieDownHandler", scope: !2, file: !2, line: 3392, type: !108, scopeLine: 3392, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !5790, keyInstructions: true)
!5790 = !{!5791, !5792, !5793, !5794, !5795, !5796, !5797, !5798, !5799, !5803, !5804, !5806, !5807, !5808, !5818}
!5791 = !DILocalVariable(name: "chr", arg: 1, scope: !5789, file: !2, line: 3392, type: !21)
!5792 = !DILocalVariable(name: "phase", arg: 2, scope: !5789, file: !2, line: 3392, type: !27)
!5793 = !DILocalVariable(name: "timer", scope: !5789, file: !2, line: 3393, type: !1257)
!5794 = !DILocalVariable(name: "cur", scope: !5789, file: !2, line: 3394, type: !27)
!5795 = !DILocalVariable(name: "next", scope: !5789, file: !2, line: 3395, type: !27)
!5796 = !DILocalVariable(name: "down", scope: !5789, file: !2, line: 3396, type: !27)
!5797 = !DILocalVariable(name: "accel", scope: !5789, file: !2, line: 3397, type: !15)
!5798 = !DILocalVariable(name: "height", scope: !5789, file: !2, line: 3398, type: !15)
!5799 = !DILocalVariable(name: "__r2l221", scope: !5800, file: !2, line: 3401, type: !17)
!5800 = distinct !DILexicalBlock(scope: !5801, file: !2, line: 3401, column: 10)
!5801 = distinct !DILexicalBlock(scope: !5802, file: !2, line: 3400, column: 21)
!5802 = distinct !DILexicalBlock(scope: !5789, file: !2, line: 3400, column: 9)
!5803 = !DILocalVariable(name: "__r2l222", scope: !5800, file: !2, line: 3401, type: !27)
!5804 = !DILocalVariable(name: "__r2l207", scope: !5805, file: !2, line: 3401, type: !27)
!5805 = distinct !DILexicalBlock(scope: !5800, file: !2, line: 3401, column: 77)
!5806 = !DILocalVariable(name: "__r2l208", scope: !5805, file: !2, line: 3401, type: !21)
!5807 = !DILocalVariable(name: "__r2l223", scope: !5800, file: !2, line: 3401, type: !21)
!5808 = !DILocalVariable(name: "__r2l209", scope: !5809, file: !2, line: 3480, type: !27)
!5809 = distinct !DILexicalBlock(scope: !5810, file: !2, line: 3480, column: 22)
!5810 = distinct !DILexicalBlock(scope: !5811, file: !2, line: 3479, column: 56)
!5811 = distinct !DILexicalBlock(scope: !5812, file: !2, line: 3479, column: 21)
!5812 = distinct !DILexicalBlock(scope: !5813, file: !2, line: 3478, column: 77)
!5813 = distinct !DILexicalBlock(scope: !5814, file: !2, line: 3478, column: 17)
!5814 = distinct !DILexicalBlock(scope: !5815, file: !2, line: 3470, column: 34)
!5815 = distinct !DILexicalBlock(scope: !5816, file: !2, line: 3470, column: 13)
!5816 = distinct !DILexicalBlock(scope: !5817, file: !2, line: 3462, column: 21)
!5817 = distinct !DILexicalBlock(scope: !5789, file: !2, line: 3462, column: 9)
!5818 = !DILocalVariable(name: "__r2l210", scope: !5809, file: !2, line: 3480, type: !21)
!5819 = !DILocation(line: 0, scope: !5789)
!5820 = !DILocation(line: 3393, column: 35, scope: !5789, atomGroup: 1, atomRank: 3)
!5821 = !DILocation(line: 3400, column: 15, scope: !5802, atomGroup: 2, atomRank: 1)
!5822 = !DILocation(line: 0, scope: !5800)
!5823 = !DILocation(line: 3401, column: 103, scope: !5805, atomGroup: 5, atomRank: 2)
!5824 = !DILocation(line: 0, scope: !5805)
!5825 = !DILocation(line: 0, scope: !4042, inlinedAt: !5826)
!5826 = distinct !DILocation(line: 3401, column: 278, scope: !5805)
!5827 = !DILocation(line: 2548, column: 15, scope: !4042, inlinedAt: !5826, atomGroup: 1, atomRank: 2)
!5828 = !DILocation(line: 2551, column: 9, scope: !4051, inlinedAt: !5826)
!5829 = !DILocation(line: 2551, column: 9, scope: !4051, inlinedAt: !5826, atomGroup: 2, atomRank: 2)
!5830 = !DILocation(line: 2551, column: 9, scope: !4051, inlinedAt: !5826, atomGroup: 2, atomRank: 1)
!5831 = !DILocation(line: 2552, column: 14, scope: !4055, inlinedAt: !5826)
!5832 = !DILocation(line: 2552, column: 14, scope: !4055, inlinedAt: !5826, atomGroup: 3, atomRank: 2)
!5833 = !DILocation(line: 2553, column: 5, scope: !4055, inlinedAt: !5826)
!5834 = !DILocation(line: 2553, column: 29, scope: !4059, inlinedAt: !5826)
!5835 = !DILocation(line: 2553, column: 225, scope: !4059, inlinedAt: !5826)
!5836 = !DILocation(line: 2553, column: 28, scope: !4059, inlinedAt: !5826)
!5837 = !DILocation(line: 2553, column: 16, scope: !4059, inlinedAt: !5826)
!5838 = !DILocation(line: 2553, column: 232, scope: !4059, inlinedAt: !5826, atomGroup: 4, atomRank: 2)
!5839 = !DILocation(line: 0, scope: !4059, inlinedAt: !5826)
!5840 = !DILocation(line: 2553, column: 232, scope: !4059, inlinedAt: !5826, atomGroup: 4, atomRank: 1)
!5841 = !DILocation(line: 2554, column: 14, scope: !4067, inlinedAt: !5826, atomGroup: 5, atomRank: 2)
!5842 = !DILocation(line: 2555, column: 5, scope: !4067, inlinedAt: !5826)
!5843 = !DILocation(line: 2556, column: 14, scope: !4070, inlinedAt: !5826, atomGroup: 6, atomRank: 2)
!5844 = !DILocation(line: 0, scope: !4051, inlinedAt: !5826)
!5845 = !DILocation(line: 3401, column: 355, scope: !5800)
!5846 = !DILocation(line: 3402, column: 13, scope: !5847)
!5847 = distinct !DILexicalBlock(scope: !5801, file: !2, line: 3402, column: 13)
!5848 = !DILocation(line: 3402, column: 13, scope: !5847, atomGroup: 8, atomRank: 2)
!5849 = !DILocation(line: 3402, column: 13, scope: !5847, atomGroup: 8, atomRank: 1)
!5850 = !DILocation(line: 3403, column: 13, scope: !5851)
!5851 = distinct !DILexicalBlock(scope: !5847, file: !2, line: 3402, column: 187)
!5852 = !DILocation(line: 3404, column: 9, scope: !5851)
!5853 = !DILocation(line: 3405, column: 13, scope: !5854)
!5854 = distinct !DILexicalBlock(scope: !5847, file: !2, line: 3404, column: 16)
!5855 = !DILocation(line: 3407, column: 29, scope: !5801)
!5856 = !DILocation(line: 3407, column: 9, scope: !5801)
!5857 = !DILocation(line: 3409, column: 15, scope: !5858, atomGroup: 9, atomRank: 1)
!5858 = distinct !DILexicalBlock(scope: !5789, file: !2, line: 3409, column: 9)
!5859 = !DILocation(line: 3412, column: 9, scope: !5860)
!5860 = distinct !DILexicalBlock(scope: !5858, file: !2, line: 3409, column: 21)
!5861 = !DILocation(line: 3413, column: 14, scope: !5862)
!5862 = distinct !DILexicalBlock(scope: !5860, file: !2, line: 3413, column: 13)
!5863 = !DILocation(line: 3413, column: 14, scope: !5862, atomGroup: 12, atomRank: 2)
!5864 = !DILocation(line: 3413, column: 13, scope: !5862, atomGroup: 12, atomRank: 1)
!5865 = !DILocation(line: 3414, column: 19, scope: !5866, atomGroup: 13, atomRank: 2)
!5866 = distinct !DILexicalBlock(scope: !5862, file: !2, line: 3413, column: 188)
!5867 = !DILocation(line: 0, scope: !4042, inlinedAt: !5868)
!5868 = distinct !DILocation(line: 3415, column: 20, scope: !5866)
!5869 = !DILocation(line: 2548, column: 15, scope: !4042, inlinedAt: !5868, atomGroup: 1, atomRank: 2)
!5870 = !DILocation(line: 2551, column: 9, scope: !4051, inlinedAt: !5868)
!5871 = !DILocation(line: 2551, column: 9, scope: !4051, inlinedAt: !5868, atomGroup: 2, atomRank: 2)
!5872 = !DILocation(line: 2551, column: 9, scope: !4051, inlinedAt: !5868, atomGroup: 2, atomRank: 1)
!5873 = !DILocation(line: 2552, column: 14, scope: !4055, inlinedAt: !5868)
!5874 = !DILocation(line: 2552, column: 14, scope: !4055, inlinedAt: !5868, atomGroup: 3, atomRank: 2)
!5875 = !DILocation(line: 2553, column: 5, scope: !4055, inlinedAt: !5868)
!5876 = !DILocation(line: 2553, column: 29, scope: !4059, inlinedAt: !5868)
!5877 = !DILocation(line: 2553, column: 225, scope: !4059, inlinedAt: !5868)
!5878 = !DILocation(line: 2553, column: 28, scope: !4059, inlinedAt: !5868)
!5879 = !DILocation(line: 2553, column: 16, scope: !4059, inlinedAt: !5868)
!5880 = !DILocation(line: 2553, column: 232, scope: !4059, inlinedAt: !5868, atomGroup: 4, atomRank: 2)
!5881 = !DILocation(line: 0, scope: !4059, inlinedAt: !5868)
!5882 = !DILocation(line: 2553, column: 232, scope: !4059, inlinedAt: !5868, atomGroup: 4, atomRank: 1)
!5883 = !DILocation(line: 2554, column: 14, scope: !4067, inlinedAt: !5868, atomGroup: 5, atomRank: 2)
!5884 = !DILocation(line: 2555, column: 5, scope: !4067, inlinedAt: !5868)
!5885 = !DILocation(line: 2556, column: 14, scope: !4070, inlinedAt: !5868, atomGroup: 6, atomRank: 2)
!5886 = !DILocation(line: 0, scope: !4051, inlinedAt: !5868)
!5887 = !DILocation(line: 3416, column: 21, scope: !5888, atomGroup: 15, atomRank: 2)
!5888 = distinct !DILexicalBlock(scope: !5866, file: !2, line: 3416, column: 17)
!5889 = !DILocation(line: 3416, column: 21, scope: !5888, atomGroup: 15, atomRank: 1)
!5890 = !DILocation(line: 3417, column: 17, scope: !5891)
!5891 = distinct !DILexicalBlock(scope: !5888, file: !2, line: 3416, column: 30)
!5892 = !DILocation(line: 3418, column: 13, scope: !5891)
!5893 = !DILocation(line: 3420, column: 17, scope: !5860, atomGroup: 16, atomRank: 2)
!5894 = !DILocation(line: 3420, column: 9, scope: !5860, atomGroup: 16, atomRank: 1)
!5895 = !DILocation(line: 3423, column: 17, scope: !5896)
!5896 = distinct !DILexicalBlock(scope: !5860, file: !2, line: 3420, column: 161)
!5897 = !DILocation(line: 3425, column: 17, scope: !5896, atomGroup: 18, atomRank: 1)
!5898 = !DILocation(line: 3429, column: 17, scope: !5896)
!5899 = !DILocation(line: 3430, column: 21, scope: !5900)
!5900 = distinct !DILexicalBlock(scope: !5896, file: !2, line: 3430, column: 21)
!5901 = !DILocation(line: 3430, column: 21, scope: !5900, atomGroup: 20, atomRank: 2)
!5902 = !DILocation(line: 3430, column: 21, scope: !5900, atomGroup: 20, atomRank: 1)
!5903 = !DILocation(line: 3431, column: 21, scope: !5904)
!5904 = distinct !DILexicalBlock(scope: !5900, file: !2, line: 3430, column: 194)
!5905 = !DILocation(line: 3432, column: 17, scope: !5904)
!5906 = !DILocation(line: 3436, column: 17, scope: !5896)
!5907 = !DILocation(line: 3438, column: 17, scope: !5896, atomGroup: 23, atomRank: 1)
!5908 = !DILocation(line: 0, scope: !5860)
!5909 = !DILocation(line: 3440, column: 9, scope: !5860)
!5910 = !DILocation(line: 3441, column: 13, scope: !5911)
!5911 = distinct !DILexicalBlock(scope: !5860, file: !2, line: 3441, column: 13)
!5912 = !DILocation(line: 3441, column: 13, scope: !5911, atomGroup: 24, atomRank: 2)
!5913 = !DILocation(line: 3441, column: 13, scope: !5911, atomGroup: 24, atomRank: 1)
!5914 = !DILocation(line: 3442, column: 13, scope: !5915)
!5915 = distinct !DILexicalBlock(scope: !5911, file: !2, line: 3441, column: 187)
!5916 = !DILocation(line: 3443, column: 9, scope: !5915)
!5917 = !DILocation(line: 3444, column: 13, scope: !5918)
!5918 = distinct !DILexicalBlock(scope: !5860, file: !2, line: 3444, column: 13)
!5919 = !DILocation(line: 3444, column: 44, scope: !5918)
!5920 = !DILocation(line: 3444, column: 13, scope: !5918, atomGroup: 25, atomRank: 2)
!5921 = !DILocation(line: 3444, column: 13, scope: !5918, atomGroup: 25, atomRank: 1)
!5922 = !DILocation(line: 3445, column: 13, scope: !5923)
!5923 = distinct !DILexicalBlock(scope: !5918, file: !2, line: 3444, column: 51)
!5924 = !DILocation(line: 3446, column: 17, scope: !5925)
!5925 = distinct !DILexicalBlock(scope: !5923, file: !2, line: 3446, column: 17)
!5926 = !DILocation(line: 3446, column: 17, scope: !5925, atomGroup: 26, atomRank: 2)
!5927 = !DILocation(line: 3446, column: 17, scope: !5925, atomGroup: 26, atomRank: 1)
!5928 = !DILocation(line: 3447, column: 17, scope: !5929)
!5929 = distinct !DILexicalBlock(scope: !5925, file: !2, line: 3446, column: 38)
!5930 = !DILocation(line: 3448, column: 21, scope: !5931)
!5931 = distinct !DILexicalBlock(scope: !5929, file: !2, line: 3448, column: 21)
!5932 = !DILocation(line: 3448, column: 21, scope: !5931, atomGroup: 27, atomRank: 2)
!5933 = !DILocation(line: 3448, column: 21, scope: !5931, atomGroup: 27, atomRank: 1)
!5934 = !DILocation(line: 3449, column: 26, scope: !5935)
!5935 = distinct !DILexicalBlock(scope: !5931, file: !2, line: 3448, column: 56)
!5936 = !DILocation(line: 3449, column: 33, scope: !5935)
!5937 = !DILocation(line: 3449, column: 33, scope: !5935, atomGroup: 28, atomRank: 2)
!5938 = !DILocation(line: 3449, column: 33, scope: !5935, atomGroup: 28, atomRank: 1)
!5939 = !DILocation(line: 3450, column: 17, scope: !5935)
!5940 = !DILocation(line: 3453, column: 13, scope: !5941)
!5941 = distinct !DILexicalBlock(scope: !5860, file: !2, line: 3453, column: 13)
!5942 = !DILocation(line: 3453, column: 13, scope: !5941, atomGroup: 29, atomRank: 2)
!5943 = !DILocation(line: 3453, column: 13, scope: !5941, atomGroup: 29, atomRank: 1)
!5944 = !DILocation(line: 3454, column: 13, scope: !5945)
!5945 = distinct !DILexicalBlock(scope: !5941, file: !2, line: 3453, column: 34)
!5946 = !DILocation(line: 3455, column: 9, scope: !5945)
!5947 = !DILocation(line: 3456, column: 13, scope: !5948, atomGroup: 30, atomRank: 1)
!5948 = distinct !DILexicalBlock(scope: !5860, file: !2, line: 3456, column: 13)
!5949 = !DILocation(line: 0, scope: !4129, inlinedAt: !5950)
!5950 = distinct !DILocation(line: 3457, column: 17, scope: !5951)
!5951 = distinct !DILexicalBlock(scope: !5952, file: !2, line: 3457, column: 17)
!5952 = distinct !DILexicalBlock(scope: !5948, file: !2, line: 3456, column: 19)
!5953 = !DILocation(line: 2590, column: 9, scope: !4138, inlinedAt: !5950)
!5954 = !DILocation(line: 2590, column: 26, scope: !4138, inlinedAt: !5950, atomGroup: 1, atomRank: 2)
!5955 = !DILocation(line: 2590, column: 31, scope: !4138, inlinedAt: !5950, atomGroup: 1, atomRank: 1)
!5956 = !DILocation(line: 2590, column: 35, scope: !4138, inlinedAt: !5950)
!5957 = !DILocation(line: 2590, column: 35, scope: !4138, inlinedAt: !5950, atomGroup: 2, atomRank: 2)
!5958 = !DILocation(line: 2590, column: 31, scope: !4138, inlinedAt: !5950, atomGroup: 2, atomRank: 1)
!5959 = !DILocation(line: 2593, column: 10, scope: !4145, inlinedAt: !5950)
!5960 = !DILocation(line: 2593, column: 10, scope: !4145, inlinedAt: !5950, atomGroup: 4, atomRank: 2)
!5961 = !DILocation(line: 2593, column: 9, scope: !4145, inlinedAt: !5950, atomGroup: 4, atomRank: 1)
!5962 = !DILocation(line: 2596, column: 10, scope: !4149, inlinedAt: !5950)
!5963 = !DILocation(line: 2596, column: 10, scope: !4149, inlinedAt: !5950, atomGroup: 6, atomRank: 2)
!5964 = !DILocation(line: 2596, column: 9, scope: !4149, inlinedAt: !5950, atomGroup: 6, atomRank: 1)
!5965 = !DILocation(line: 2599, column: 9, scope: !4153, inlinedAt: !5950)
!5966 = !DILocation(line: 2599, column: 9, scope: !4153, inlinedAt: !5950, atomGroup: 8, atomRank: 2)
!5967 = !DILocation(line: 2599, column: 9, scope: !4153, inlinedAt: !5950, atomGroup: 8, atomRank: 1)
!5968 = !DILocation(line: 2605, column: 11, scope: !4157, inlinedAt: !5950)
!5969 = !DILocation(line: 2605, column: 35, scope: !4157, inlinedAt: !5950, atomGroup: 10, atomRank: 2)
!5970 = !DILocation(line: 2605, column: 35, scope: !4157, inlinedAt: !5950, atomGroup: 10, atomRank: 1)
!5971 = !DILocation(line: 2606, column: 30, scope: !4162, inlinedAt: !5950)
!5972 = !DILocation(line: 2606, column: 30, scope: !4162, inlinedAt: !5950, atomGroup: 12, atomRank: 2)
!5973 = !DILocation(line: 2606, column: 30, scope: !4162, inlinedAt: !5950, atomGroup: 12, atomRank: 1)
!5974 = !DILocation(line: 2606, column: 40, scope: !4162, inlinedAt: !5950, atomGroup: 13, atomRank: 2)
!5975 = !DILocation(line: 2606, column: 27, scope: !4162, inlinedAt: !5950, atomGroup: 13, atomRank: 1)
!5976 = !DILocation(line: 3458, column: 17, scope: !5977)
!5977 = distinct !DILexicalBlock(scope: !5951, file: !2, line: 3457, column: 55)
!5978 = !DILocation(line: 3459, column: 13, scope: !5977)
!5979 = !DILocation(line: 3463, column: 14, scope: !5980)
!5980 = distinct !DILexicalBlock(scope: !5816, file: !2, line: 3463, column: 13)
!5981 = !DILocation(line: 3463, column: 14, scope: !5980, atomGroup: 33, atomRank: 2)
!5982 = !DILocation(line: 3463, column: 186, scope: !5980, atomGroup: 33, atomRank: 1)
!5983 = !DILocation(line: 3463, column: 190, scope: !5980)
!5984 = !DILocation(line: 3463, column: 190, scope: !5980, atomGroup: 34, atomRank: 2)
!5985 = !DILocation(line: 3463, column: 221, scope: !5980, atomGroup: 34, atomRank: 1)
!5986 = !DILocation(line: 3463, column: 225, scope: !5980)
!5987 = !DILocation(line: 3463, column: 225, scope: !5980, atomGroup: 35, atomRank: 2)
!5988 = !DILocation(line: 3463, column: 398, scope: !5980, atomGroup: 35, atomRank: 1)
!5989 = !DILocation(line: 3464, column: 14, scope: !5980)
!5990 = !DILocation(line: 3464, column: 14, scope: !5980, atomGroup: 36, atomRank: 2)
!5991 = !DILocation(line: 3463, column: 398, scope: !5980, atomGroup: 36, atomRank: 1)
!5992 = !DILocation(line: 3465, column: 22, scope: !5993, atomGroup: 37, atomRank: 2)
!5993 = distinct !DILexicalBlock(scope: !5980, file: !2, line: 3464, column: 188)
!5994 = !DILocation(line: 3466, column: 43, scope: !5995)
!5995 = distinct !DILexicalBlock(scope: !5993, file: !2, line: 3466, column: 17)
!5996 = !DILocation(line: 3466, column: 17, scope: !5995)
!5997 = !DILocation(line: 3466, column: 50, scope: !5995)
!5998 = !DILocation(line: 3466, column: 66, scope: !5995, atomGroup: 38, atomRank: 2)
!5999 = !DILocation(line: 3466, column: 66, scope: !5995, atomGroup: 38, atomRank: 1)
!6000 = !DILocation(line: 3467, column: 17, scope: !6001)
!6001 = distinct !DILexicalBlock(scope: !5995, file: !2, line: 3466, column: 76)
!6002 = !DILocation(line: 3468, column: 13, scope: !6001)
!6003 = !DILocation(line: 3470, column: 13, scope: !5815)
!6004 = !DILocation(line: 3470, column: 13, scope: !5815, atomGroup: 39, atomRank: 2)
!6005 = !DILocation(line: 3470, column: 13, scope: !5815, atomGroup: 39, atomRank: 1)
!6006 = !DILocation(line: 3471, column: 22, scope: !6007)
!6007 = distinct !DILexicalBlock(scope: !5814, file: !2, line: 3471, column: 17)
!6008 = !DILocation(line: 3471, column: 34, scope: !6007, atomGroup: 40, atomRank: 2)
!6009 = !DILocation(line: 3471, column: 34, scope: !6007, atomGroup: 40, atomRank: 1)
!6010 = !DILocation(line: 3472, column: 21, scope: !6011)
!6011 = distinct !DILexicalBlock(scope: !6012, file: !2, line: 3472, column: 21)
!6012 = distinct !DILexicalBlock(scope: !6007, file: !2, line: 3471, column: 40)
!6013 = !DILocation(line: 3472, column: 21, scope: !6011, atomGroup: 41, atomRank: 2)
!6014 = !DILocation(line: 0, scope: !6011)
!6015 = !DILocation(line: 3478, column: 18, scope: !5813)
!6016 = !DILocation(line: 3478, column: 49, scope: !5813)
!6017 = !DILocation(line: 3478, column: 18, scope: !5813, atomGroup: 42, atomRank: 2)
!6018 = !DILocation(line: 3478, column: 55, scope: !5813, atomGroup: 42, atomRank: 1)
!6019 = !DILocation(line: 3478, column: 63, scope: !5813)
!6020 = !DILocation(line: 3478, column: 71, scope: !5813, atomGroup: 43, atomRank: 2)
!6021 = !DILocation(line: 3478, column: 55, scope: !5813, atomGroup: 43, atomRank: 1)
!6022 = !DILocation(line: 3479, column: 21, scope: !5811)
!6023 = !DILocation(line: 3479, column: 21, scope: !5811, atomGroup: 44, atomRank: 2)
!6024 = !DILocation(line: 3479, column: 21, scope: !5811, atomGroup: 44, atomRank: 1)
!6025 = !DILocation(line: 3480, column: 48, scope: !5809, atomGroup: 45, atomRank: 2)
!6026 = !DILocation(line: 0, scope: !5809)
!6027 = !DILocation(line: 3480, column: 229, scope: !5809)
!6028 = !DILocation(line: 3481, column: 17, scope: !5810)
!6029 = !DILocation(line: 3483, column: 17, scope: !6030)
!6030 = distinct !DILexicalBlock(scope: !5814, file: !2, line: 3483, column: 17)
!6031 = !DILocation(line: 3483, column: 17, scope: !6030, atomGroup: 47, atomRank: 2)
!6032 = !DILocation(line: 3483, column: 17, scope: !6030, atomGroup: 47, atomRank: 1)
!6033 = !DILocation(line: 3484, column: 21, scope: !6034)
!6034 = distinct !DILexicalBlock(scope: !6035, file: !2, line: 3484, column: 21)
!6035 = distinct !DILexicalBlock(scope: !6030, file: !2, line: 3483, column: 41)
!6036 = !DILocation(line: 3484, column: 21, scope: !6034, atomGroup: 48, atomRank: 2)
!6037 = !DILocation(line: 3484, column: 21, scope: !6034, atomGroup: 48, atomRank: 1)
!6038 = !DILocation(line: 3485, column: 21, scope: !6039)
!6039 = distinct !DILexicalBlock(scope: !6034, file: !2, line: 3484, column: 195)
!6040 = !DILocation(line: 3486, column: 17, scope: !6039)
!6041 = !DILocation(line: 3489, column: 18, scope: !6042)
!6042 = distinct !DILexicalBlock(scope: !5816, file: !2, line: 3489, column: 13)
!6043 = !DILocation(line: 3489, column: 25, scope: !6042, atomGroup: 49, atomRank: 2)
!6044 = !DILocation(line: 3489, column: 25, scope: !6042, atomGroup: 49, atomRank: 1)
!6045 = !DILocation(line: 3490, column: 13, scope: !6046)
!6046 = distinct !DILexicalBlock(scope: !6042, file: !2, line: 3489, column: 30)
!6047 = !DILocation(line: 3491, column: 9, scope: !6046)
!6048 = !DILocation(line: 3493, column: 1, scope: !5789, atomGroup: 50, atomRank: 1)
!6049 = !DISubprogram(name: "BtlEvent_Raise", scope: !2, file: !2, line: 1882, type: !6050, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6050 = !DISubroutineType(types: !6051)
!6051 = !{null, !27, !27}
!6052 = !DISubprogram(name: "BtlMove_MoveVertical", scope: !2, file: !2, line: 1924, type: !183, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6053 = !DISubprogram(name: "BtlMember_GetActiveGauge", scope: !2, file: !2, line: 1988, type: !6054, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6054 = !DISubroutineType(types: !6055)
!6055 = !{!6056, !21}
!6056 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6057, size: 64)
!6057 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlActBGauge", file: !23, line: 39, baseType: !6058)
!6058 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlActBGauge", file: !23, line: 36, size: 352, elements: !6059)
!6059 = !{!6060, !6064}
!6060 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !6058, file: !23, line: 37, baseType: !6061, size: 320)
!6061 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 320, elements: !6062)
!6062 = !{!6063}
!6063 = !DISubrange(count: 40)
!6064 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !6058, file: !23, line: 38, baseType: !27, size: 32, offset: 320)
!6065 = !DISubprogram(name: "BtlChar_TestPrevFlag", scope: !2, file: !2, line: 1895, type: !108, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6066 = !DISubprogram(name: "BtlAct_CheckRecoveryInput", scope: !2, file: !2, line: 1989, type: !108, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6067 = distinct !DISubprogram(name: "BtlAct_FallHandler", scope: !2, file: !2, line: 3499, type: !108, scopeLine: 3499, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !12, retainedNodes: !6068, keyInstructions: true)
!6068 = !{!6069, !6070, !6071, !6072, !6073, !6074, !6075, !6079, !6083}
!6069 = !DILocalVariable(name: "chr", arg: 1, scope: !6067, file: !2, line: 3499, type: !21)
!6070 = !DILocalVariable(name: "phase", arg: 2, scope: !6067, file: !2, line: 3499, type: !27)
!6071 = !DILocalVariable(name: "pos", scope: !6067, file: !2, line: 3500, type: !130)
!6072 = !DILocalVariable(name: "air", scope: !6067, file: !2, line: 3501, type: !27)
!6073 = !DILocalVariable(name: "land", scope: !6067, file: !2, line: 3502, type: !27)
!6074 = !DILocalVariable(name: "blend", scope: !6067, file: !2, line: 3503, type: !15)
!6075 = !DILocalVariable(name: "gap", scope: !6076, file: !2, line: 3550, type: !17)
!6076 = distinct !DILexicalBlock(scope: !6077, file: !2, line: 3550, column: 9)
!6077 = distinct !DILexicalBlock(scope: !6078, file: !2, line: 3531, column: 21)
!6078 = distinct !DILexicalBlock(scope: !6067, file: !2, line: 3531, column: 9)
!6079 = !DILocalVariable(name: "__r2l211", scope: !6080, file: !2, line: 3580, type: !27)
!6080 = distinct !DILexicalBlock(scope: !6081, file: !2, line: 3580, column: 14)
!6081 = distinct !DILexicalBlock(scope: !6082, file: !2, line: 3579, column: 187)
!6082 = distinct !DILexicalBlock(scope: !6077, file: !2, line: 3579, column: 13)
!6083 = !DILocalVariable(name: "__r2l212", scope: !6080, file: !2, line: 3580, type: !21)
!6084 = !DILocation(line: 0, scope: !6067)
!6085 = !DILocation(line: 3505, column: 15, scope: !6086, atomGroup: 1, atomRank: 1)
!6086 = distinct !DILexicalBlock(scope: !6067, file: !2, line: 3505, column: 9)
!6087 = !DILocation(line: 3507, column: 15, scope: !6088, atomGroup: 3, atomRank: 2)
!6088 = distinct !DILexicalBlock(scope: !6086, file: !2, line: 3505, column: 21)
!6089 = !DILocation(line: 3508, column: 13, scope: !6090)
!6090 = distinct !DILexicalBlock(scope: !6088, file: !2, line: 3508, column: 13)
!6091 = !DILocation(line: 3508, column: 158, scope: !6090, atomGroup: 4, atomRank: 2)
!6092 = !DILocation(line: 3508, column: 158, scope: !6090, atomGroup: 4, atomRank: 1)
!6093 = !DILocation(line: 3511, column: 194, scope: !6088)
!6094 = !DILocation(line: 3511, column: 9, scope: !6088)
!6095 = !DILocation(line: 3512, column: 9, scope: !6088)
!6096 = !DILocation(line: 3514, column: 15, scope: !6097, atomGroup: 6, atomRank: 1)
!6097 = distinct !DILexicalBlock(scope: !6067, file: !2, line: 3514, column: 9)
!6098 = !DILocation(line: 3515, column: 9, scope: !6099)
!6099 = distinct !DILexicalBlock(scope: !6097, file: !2, line: 3514, column: 21)
!6100 = !DILocation(line: 3516, column: 9, scope: !6099)
!6101 = !DILocation(line: 3517, column: 9, scope: !6099)
!6102 = !DILocation(line: 0, scope: !4027, inlinedAt: !6103)
!6103 = distinct !DILocation(line: 3518, column: 9, scope: !6099)
!6104 = !DILocation(line: 2536, column: 5, scope: !4027, inlinedAt: !6103)
!6105 = !DILocation(line: 2537, column: 5, scope: !4027, inlinedAt: !6103)
!6106 = !DILocation(line: 2538, column: 5, scope: !4027, inlinedAt: !6103)
!6107 = !DILocation(line: 2539, column: 9, scope: !4035, inlinedAt: !6103)
!6108 = !DILocation(line: 2539, column: 9, scope: !4035, inlinedAt: !6103, atomGroup: 1, atomRank: 2)
!6109 = !DILocation(line: 2539, column: 9, scope: !4035, inlinedAt: !6103, atomGroup: 1, atomRank: 1)
!6110 = !DILocation(line: 2540, column: 9, scope: !4039, inlinedAt: !6103)
!6111 = !DILocation(line: 2541, column: 5, scope: !4039, inlinedAt: !6103)
!6112 = !DILocation(line: 3519, column: 13, scope: !6113)
!6113 = distinct !DILexicalBlock(scope: !6099, file: !2, line: 3519, column: 13)
!6114 = !DILocation(line: 3519, column: 44, scope: !6113)
!6115 = !DILocation(line: 3519, column: 13, scope: !6113, atomGroup: 7, atomRank: 2)
!6116 = !DILocation(line: 3519, column: 13, scope: !6113, atomGroup: 7, atomRank: 1)
!6117 = !DILocation(line: 3520, column: 13, scope: !6118)
!6118 = distinct !DILexicalBlock(scope: !6113, file: !2, line: 3519, column: 51)
!6119 = !DILocation(line: 3521, column: 17, scope: !6120)
!6120 = distinct !DILexicalBlock(scope: !6118, file: !2, line: 3521, column: 17)
!6121 = !DILocation(line: 3521, column: 17, scope: !6120, atomGroup: 8, atomRank: 2)
!6122 = !DILocation(line: 3521, column: 17, scope: !6120, atomGroup: 8, atomRank: 1)
!6123 = !DILocation(line: 3522, column: 22, scope: !6124)
!6124 = distinct !DILexicalBlock(scope: !6125, file: !2, line: 3522, column: 21)
!6125 = distinct !DILexicalBlock(scope: !6120, file: !2, line: 3521, column: 38)
!6126 = !DILocation(line: 3522, column: 22, scope: !6124, atomGroup: 9, atomRank: 2)
!6127 = !DILocation(line: 3522, column: 21, scope: !6124, atomGroup: 9, atomRank: 1)
!6128 = !DILocation(line: 3523, column: 21, scope: !6129)
!6129 = distinct !DILexicalBlock(scope: !6124, file: !2, line: 3522, column: 196)
!6130 = !DILocation(line: 3524, column: 25, scope: !6131)
!6131 = distinct !DILexicalBlock(scope: !6129, file: !2, line: 3524, column: 25)
!6132 = !DILocation(line: 3524, column: 25, scope: !6131, atomGroup: 10, atomRank: 2)
!6133 = !DILocation(line: 3524, column: 25, scope: !6131, atomGroup: 10, atomRank: 1)
!6134 = !DILocation(line: 3525, column: 30, scope: !6135)
!6135 = distinct !DILexicalBlock(scope: !6131, file: !2, line: 3524, column: 60)
!6136 = !DILocation(line: 3525, column: 37, scope: !6135)
!6137 = !DILocation(line: 3525, column: 37, scope: !6135, atomGroup: 11, atomRank: 2)
!6138 = !DILocation(line: 3525, column: 37, scope: !6135, atomGroup: 11, atomRank: 1)
!6139 = !DILocation(line: 3526, column: 21, scope: !6135)
!6140 = !DILocation(line: 3533, column: 13, scope: !6141)
!6141 = distinct !DILexicalBlock(scope: !6077, file: !2, line: 3533, column: 13)
!6142 = !DILocation(line: 3533, column: 13, scope: !6141, atomGroup: 14, atomRank: 2)
!6143 = !DILocation(line: 3533, column: 13, scope: !6141, atomGroup: 14, atomRank: 1)
!6144 = !DILocation(line: 3534, column: 17, scope: !6145)
!6145 = distinct !DILexicalBlock(scope: !6146, file: !2, line: 3534, column: 17)
!6146 = distinct !DILexicalBlock(scope: !6141, file: !2, line: 3533, column: 37)
!6147 = !DILocation(line: 3534, column: 17, scope: !6145, atomGroup: 15, atomRank: 2)
!6148 = !DILocation(line: 3534, column: 17, scope: !6145, atomGroup: 15, atomRank: 1)
!6149 = !DILocation(line: 3536, column: 24, scope: !6150)
!6150 = distinct !DILexicalBlock(scope: !6145, file: !2, line: 3536, column: 24)
!6151 = !DILocation(line: 3536, column: 24, scope: !6150, atomGroup: 17, atomRank: 2)
!6152 = !DILocation(line: 3536, column: 24, scope: !6150, atomGroup: 17, atomRank: 1)
!6153 = !DILocation(line: 3537, column: 21, scope: !6154)
!6154 = distinct !DILexicalBlock(scope: !6155, file: !2, line: 3537, column: 21)
!6155 = distinct !DILexicalBlock(scope: !6150, file: !2, line: 3536, column: 198)
!6156 = !DILocation(line: 3537, column: 21, scope: !6154, atomGroup: 18, atomRank: 2)
!6157 = !DILocation(line: 3537, column: 21, scope: !6154, atomGroup: 18, atomRank: 1)
!6158 = !DILocation(line: 3538, column: 21, scope: !6159)
!6159 = distinct !DILexicalBlock(scope: !6154, file: !2, line: 3537, column: 42)
!6160 = !DILocation(line: 3539, column: 17, scope: !6159)
!6161 = !DILocation(line: 3542, column: 17, scope: !6162)
!6162 = distinct !DILexicalBlock(scope: !6163, file: !2, line: 3542, column: 17)
!6163 = distinct !DILexicalBlock(scope: !6141, file: !2, line: 3541, column: 16)
!6164 = !DILocation(line: 3542, column: 47, scope: !6162, atomGroup: 19, atomRank: 2)
!6165 = !DILocation(line: 3542, column: 63, scope: !6162, atomGroup: 19, atomRank: 1)
!6166 = !DILocation(line: 3542, column: 66, scope: !6162)
!6167 = !DILocation(line: 3542, column: 66, scope: !6162, atomGroup: 20, atomRank: 2)
!6168 = !DILocation(line: 3542, column: 238, scope: !6162, atomGroup: 20, atomRank: 1)
!6169 = !DILocation(line: 3542, column: 241, scope: !6162)
!6170 = !DILocation(line: 3542, column: 241, scope: !6162, atomGroup: 21, atomRank: 2)
!6171 = !DILocation(line: 3542, column: 238, scope: !6162, atomGroup: 21, atomRank: 1)
!6172 = !DILocation(line: 3550, column: 54, scope: !6076, atomGroup: 23, atomRank: 2)
!6173 = !DILocation(line: 0, scope: !6076)
!6174 = !DILocation(line: 3551, column: 20, scope: !6175)
!6175 = distinct !DILexicalBlock(scope: !6076, file: !2, line: 3551, column: 13)
!6176 = !DILocation(line: 3551, column: 20, scope: !6175, atomGroup: 25, atomRank: 2)
!6177 = !DILocation(line: 3551, column: 38, scope: !6175, atomGroup: 25, atomRank: 1)
!6178 = !DILocation(line: 3551, column: 40, scope: !6175)
!6179 = !DILocation(line: 3551, column: 40, scope: !6175, atomGroup: 26, atomRank: 2)
!6180 = !DILocation(line: 3551, column: 59, scope: !6175, atomGroup: 26, atomRank: 1)
!6181 = !DILocation(line: 3551, column: 66, scope: !6175)
!6182 = !DILocation(line: 3551, column: 77, scope: !6175, atomGroup: 27, atomRank: 2)
!6183 = !DILocation(line: 3551, column: 79, scope: !6175, atomGroup: 27, atomRank: 1)
!6184 = !DILocation(line: 3552, column: 14, scope: !6175)
!6185 = !DILocation(line: 3552, column: 14, scope: !6175, atomGroup: 28, atomRank: 2)
!6186 = !DILocation(line: 3552, column: 185, scope: !6175, atomGroup: 28, atomRank: 1)
!6187 = !DILocation(line: 3555, column: 15, scope: !6188)
!6188 = distinct !DILexicalBlock(scope: !6189, file: !2, line: 3555, column: 15)
!6189 = distinct !DILexicalBlock(scope: !6190, file: !2, line: 3554, column: 11)
!6190 = distinct !DILexicalBlock(scope: !6175, file: !2, line: 3552, column: 229)
!6191 = !DILocation(line: 3555, column: 15, scope: !6188, atomGroup: 32, atomRank: 2)
!6192 = !DILocation(line: 3555, column: 15, scope: !6188, atomGroup: 32, atomRank: 1)
!6193 = !DILocation(line: 3555, column: 86, scope: !6188)
!6194 = !DILocation(line: 3555, column: 102, scope: !6188)
!6195 = !DILocation(line: 3555, column: 93, scope: !6188)
!6196 = !DILocation(line: 3555, column: 45, scope: !6188)
!6197 = !DILocation(line: 3550, column: 54, scope: !6076, atomGroup: 150, atomRank: 2)
!6198 = !DILocation(line: 3551, column: 18, scope: !6175, atomGroup: 24, atomRank: 1)
!6199 = !DILocation(line: 3559, column: 13, scope: !6200)
!6200 = distinct !DILexicalBlock(scope: !6201, file: !2, line: 3558, column: 19)
!6201 = distinct !DILexicalBlock(scope: !6077, file: !2, line: 3558, column: 13)
!6202 = !DILocation(line: 3560, column: 17, scope: !6203)
!6203 = distinct !DILexicalBlock(scope: !6200, file: !2, line: 3560, column: 17)
!6204 = !DILocation(line: 3560, column: 17, scope: !6203, atomGroup: 34, atomRank: 2)
!6205 = !DILocation(line: 3560, column: 37, scope: !6203, atomGroup: 34, atomRank: 1)
!6206 = !DILocation(line: 3560, column: 41, scope: !6203)
!6207 = !DILocation(line: 3560, column: 41, scope: !6203, atomGroup: 35, atomRank: 2)
!6208 = !DILocation(line: 3560, column: 37, scope: !6203, atomGroup: 35, atomRank: 1)
!6209 = !DILocation(line: 3561, column: 17, scope: !6210)
!6210 = distinct !DILexicalBlock(scope: !6203, file: !2, line: 3560, column: 215)
!6211 = !DILocation(line: 3562, column: 21, scope: !6212)
!6212 = distinct !DILexicalBlock(scope: !6210, file: !2, line: 3562, column: 21)
!6213 = !DILocation(line: 3562, column: 21, scope: !6212, atomGroup: 36, atomRank: 2)
!6214 = !DILocation(line: 3562, column: 21, scope: !6212, atomGroup: 36, atomRank: 1)
!6215 = !DILocation(line: 3563, column: 26, scope: !6216)
!6216 = distinct !DILexicalBlock(scope: !6217, file: !2, line: 3563, column: 25)
!6217 = distinct !DILexicalBlock(scope: !6212, file: !2, line: 3562, column: 49)
!6218 = !DILocation(line: 3563, column: 26, scope: !6216, atomGroup: 37, atomRank: 2)
!6219 = !DILocation(line: 0, scope: !6216)
!6220 = !DILocation(line: 3570, column: 17, scope: !6221)
!6221 = distinct !DILexicalBlock(scope: !6200, file: !2, line: 3570, column: 17)
!6222 = !DILocation(line: 3570, column: 213, scope: !6221)
!6223 = !DILocation(line: 3570, column: 225, scope: !6221)
!6224 = !DILocation(line: 3570, column: 225, scope: !6221, atomGroup: 38, atomRank: 2)
!6225 = !DILocation(line: 3570, column: 225, scope: !6221, atomGroup: 38, atomRank: 1)
!6226 = !DILocation(line: 3571, column: 23, scope: !6227, atomGroup: 39, atomRank: 2)
!6227 = distinct !DILexicalBlock(scope: !6221, file: !2, line: 3570, column: 233)
!6228 = !DILocation(line: 3572, column: 21, scope: !6229)
!6229 = distinct !DILexicalBlock(scope: !6227, file: !2, line: 3572, column: 21)
!6230 = !DILocation(line: 3572, column: 53, scope: !6229)
!6231 = !DILocation(line: 3572, column: 42, scope: !6229, atomGroup: 40, atomRank: 2)
!6232 = !DILocation(line: 3572, column: 42, scope: !6229, atomGroup: 40, atomRank: 1)
!6233 = !DILocation(line: 0, scope: !4129, inlinedAt: !6234)
!6234 = distinct !DILocation(line: 3573, column: 25, scope: !6235)
!6235 = distinct !DILexicalBlock(scope: !6236, file: !2, line: 3573, column: 25)
!6236 = distinct !DILexicalBlock(scope: !6229, file: !2, line: 3572, column: 56)
!6237 = !DILocation(line: 2590, column: 9, scope: !4138, inlinedAt: !6234)
!6238 = !DILocation(line: 2590, column: 26, scope: !4138, inlinedAt: !6234, atomGroup: 1, atomRank: 2)
!6239 = !DILocation(line: 2590, column: 31, scope: !4138, inlinedAt: !6234, atomGroup: 1, atomRank: 1)
!6240 = !DILocation(line: 2590, column: 35, scope: !4138, inlinedAt: !6234)
!6241 = !DILocation(line: 2590, column: 35, scope: !4138, inlinedAt: !6234, atomGroup: 2, atomRank: 2)
!6242 = !DILocation(line: 2590, column: 31, scope: !4138, inlinedAt: !6234, atomGroup: 2, atomRank: 1)
!6243 = !DILocation(line: 2593, column: 10, scope: !4145, inlinedAt: !6234)
!6244 = !DILocation(line: 2593, column: 10, scope: !4145, inlinedAt: !6234, atomGroup: 4, atomRank: 2)
!6245 = !DILocation(line: 2593, column: 9, scope: !4145, inlinedAt: !6234, atomGroup: 4, atomRank: 1)
!6246 = !DILocation(line: 2596, column: 10, scope: !4149, inlinedAt: !6234)
!6247 = !DILocation(line: 2596, column: 10, scope: !4149, inlinedAt: !6234, atomGroup: 6, atomRank: 2)
!6248 = !DILocation(line: 2596, column: 9, scope: !4149, inlinedAt: !6234, atomGroup: 6, atomRank: 1)
!6249 = !DILocation(line: 2599, column: 9, scope: !4153, inlinedAt: !6234)
!6250 = !DILocation(line: 2599, column: 9, scope: !4153, inlinedAt: !6234, atomGroup: 8, atomRank: 2)
!6251 = !DILocation(line: 2599, column: 9, scope: !4153, inlinedAt: !6234, atomGroup: 8, atomRank: 1)
!6252 = !DILocation(line: 2605, column: 11, scope: !4157, inlinedAt: !6234)
!6253 = !DILocation(line: 2605, column: 35, scope: !4157, inlinedAt: !6234, atomGroup: 10, atomRank: 2)
!6254 = !DILocation(line: 2605, column: 35, scope: !4157, inlinedAt: !6234, atomGroup: 10, atomRank: 1)
!6255 = !DILocation(line: 3574, column: 25, scope: !6256)
!6256 = distinct !DILexicalBlock(scope: !6235, file: !2, line: 3573, column: 59)
!6257 = !DILocation(line: 3575, column: 21, scope: !6256)
!6258 = !DILocation(line: 3579, column: 13, scope: !6082)
!6259 = !DILocation(line: 3579, column: 13, scope: !6082, atomGroup: 42, atomRank: 2)
!6260 = !DILocation(line: 3579, column: 13, scope: !6082, atomGroup: 42, atomRank: 1)
!6261 = !DILocation(line: 3580, column: 40, scope: !6080, atomGroup: 43, atomRank: 2)
!6262 = !DILocation(line: 0, scope: !6080)
!6263 = !DILocation(line: 3580, column: 98, scope: !6080)
!6264 = !DILocation(line: 3581, column: 9, scope: !6081)
!6265 = !DILocation(line: 3582, column: 13, scope: !6266)
!6266 = distinct !DILexicalBlock(scope: !6077, file: !2, line: 3582, column: 13)
!6267 = !DILocation(line: 3582, column: 13, scope: !6266, atomGroup: 45, atomRank: 2)
!6268 = !DILocation(line: 3582, column: 13, scope: !6266, atomGroup: 45, atomRank: 1)
!6269 = !DILocation(line: 3583, column: 17, scope: !6270)
!6270 = distinct !DILexicalBlock(scope: !6271, file: !2, line: 3583, column: 17)
!6271 = distinct !DILexicalBlock(scope: !6266, file: !2, line: 3582, column: 187)
!6272 = !DILocation(line: 3583, column: 17, scope: !6270, atomGroup: 46, atomRank: 2)
!6273 = !DILocation(line: 3583, column: 17, scope: !6270, atomGroup: 46, atomRank: 1)
!6274 = !DILocation(line: 3584, column: 17, scope: !6275)
!6275 = distinct !DILexicalBlock(scope: !6270, file: !2, line: 3583, column: 38)
!6276 = !DILocation(line: 3585, column: 13, scope: !6275)
!6277 = !DILocation(line: 3587, column: 13, scope: !6278)
!6278 = distinct !DILexicalBlock(scope: !6077, file: !2, line: 3587, column: 13)
!6279 = !DILocation(line: 3587, column: 13, scope: !6278, atomGroup: 47, atomRank: 2)
!6280 = !DILocation(line: 3587, column: 13, scope: !6278, atomGroup: 47, atomRank: 1)
!6281 = !DILocation(line: 3588, column: 17, scope: !6282)
!6282 = distinct !DILexicalBlock(scope: !6283, file: !2, line: 3588, column: 17)
!6283 = distinct !DILexicalBlock(scope: !6278, file: !2, line: 3587, column: 48)
!6284 = !DILocation(line: 3588, column: 17, scope: !6282, atomGroup: 48, atomRank: 2)
!6285 = !DILocation(line: 3588, column: 17, scope: !6282, atomGroup: 48, atomRank: 1)
!6286 = !DILocation(line: 3589, column: 22, scope: !6287)
!6287 = distinct !DILexicalBlock(scope: !6288, file: !2, line: 3589, column: 21)
!6288 = distinct !DILexicalBlock(scope: !6282, file: !2, line: 3588, column: 38)
!6289 = !DILocation(line: 3589, column: 22, scope: !6287, atomGroup: 49, atomRank: 2)
!6290 = !DILocation(line: 3589, column: 21, scope: !6287, atomGroup: 49, atomRank: 1)
!6291 = !DILocation(line: 3590, column: 26, scope: !6292)
!6292 = distinct !DILexicalBlock(scope: !6293, file: !2, line: 3590, column: 25)
!6293 = distinct !DILexicalBlock(scope: !6287, file: !2, line: 3589, column: 196)
!6294 = !DILocation(line: 3590, column: 57, scope: !6292)
!6295 = !DILocation(line: 3590, column: 26, scope: !6292, atomGroup: 50, atomRank: 2)
!6296 = !DILocation(line: 3590, column: 63, scope: !6292, atomGroup: 50, atomRank: 1)
!6297 = !DILocation(line: 3590, column: 71, scope: !6292)
!6298 = !DILocation(line: 3590, column: 79, scope: !6292, atomGroup: 51, atomRank: 2)
!6299 = !DILocation(line: 3590, column: 63, scope: !6292, atomGroup: 51, atomRank: 1)
!6300 = !DILocation(line: 3591, column: 25, scope: !6301)
!6301 = distinct !DILexicalBlock(scope: !6292, file: !2, line: 3590, column: 85)
!6302 = !DILocation(line: 3592, column: 21, scope: !6301)
!6303 = !DILocation(line: 3597, column: 1, scope: !6067, atomGroup: 52, atomRank: 1)
!6304 = !DISubprogram(name: "Port_StoryActive", scope: !2, file: !2, line: 3550, type: !5274, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6305 = !DISubprogram(name: "getenv", scope: !2, file: !2, line: 3554, type: !6306, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6306 = !DISubroutineType(types: !6307)
!6307 = !{!6308, !6309}
!6308 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!6309 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6310, size: 64)
!6310 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4)
!6311 = !DISubprogram(name: "Port_Dbg3", scope: !2, file: !2, line: 3554, type: !6312, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6312 = !DISubroutineType(types: !6313)
!6313 = !{null, !6309, !28, !28, !28, !28}
!6314 = !DISubprogram(name: "BtlStage_GetBottom", scope: !2, file: !2, line: 1990, type: !6315, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6315 = !DISubroutineType(types: !6316)
!6316 = !{!15}

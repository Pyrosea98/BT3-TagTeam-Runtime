; ModuleID = '/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_act_h_b.c'
source_filename = "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_act_h_b.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Vec4 = type { float, float, float, float }
%struct.Quat = type { float, float, float, float }
%struct.BtlActIAttackRec = type { i8, i8, i8, i8, i8, i8, [18 x i8] }

@D_002EC2A0 = external global %struct.Vec4, align 4
@BtlAct_Fusion.tick = internal unnamed_addr global [12 x i32] zeroinitializer, align 16, !dbg !0
@BtlAct_Fusion.anim = internal unnamed_addr global [12 x i32] zeroinitializer, align 16, !dbg !275
@BtlAct_Fusion.loaded = internal unnamed_addr global [12 x i32] zeroinitializer, align 16, !dbg !280
@.str = private unnamed_addr constant [6 x i8] c"enter\00", align 1, !dbg !282
@.str.1 = private unnamed_addr constant [9 x i8] c"progress\00", align 1, !dbg !286
@gBtlChars = external local_unnamed_addr global i32, align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_Throw(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !339 {
    #dbg_value(ptr %0, !341, !DIExpression(), !353)
    #dbg_value(i32 %1, !342, !DIExpression(), !353)
  switch i32 %1, label %85 [
    i32 0, label %3
    i32 1, label %44
    i32 3, label %84
  ], !dbg !354

3:                                                ; preds = %2
  %4 = tail call i32 @BtlAct_GetCurrent(ptr noundef %0) #5, !dbg !355
  %5 = icmp eq i32 %4, 185, !dbg !356
    #dbg_value(i1 %5, !343, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !353)
  %6 = select i1 %5, i32 392, i32 150, !dbg !357
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 4032, !dbg !358
  %8 = load i32, ptr %7, align 4, !dbg !358
  %9 = icmp eq i32 %8, 0, !dbg !359
  %10 = select i1 %9, float 0x3FD3333320000000, float 0.000000e+00, !dbg !360
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %6, float noundef %10) #5, !dbg !361
  tail call void @BtlChar_PlayVoice(ptr noundef %0, i32 noundef 7) #5, !dbg !362
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !363
  tail call void @BtlActThrow_SetupDamage(ptr noundef %0, i32 noundef 0) #5, !dbg !364
  br i1 %5, label %19, label %11, !dbg !365

11:                                               ; preds = %3
  %12 = tail call i32 @BtlAtk_GetFlags(ptr noundef nonnull %0) #5, !dbg !366
  %13 = and i32 %12, 32768, !dbg !367
  %14 = icmp eq i32 %13, 0, !dbg !368
  br i1 %14, label %15, label %19, !dbg !369

15:                                               ; preds = %11
  %16 = tail call i32 @BtlChar_FrameMod(i32 noundef 2) #5, !dbg !370
  %17 = icmp eq i32 %16, 0, !dbg !370
  %18 = select i1 %17, i32 8, i32 7, !dbg !371
    #dbg_value(i32 %18, !346, !DIExpression(), !372)
    #dbg_value(ptr %0, !352, !DIExpression(), !372)
  tail call void @ChrCam_RequestCut(ptr noundef nonnull %0, i32 noundef 0, i32 noundef %18) #5, !dbg !373
  br label %19, !dbg !374

19:                                               ; preds = %15, %11, %3
  %20 = tail call float @BtlAtk_GetLaunchAngleA(ptr noundef nonnull %0) #5, !dbg !375
  %21 = tail call float @llvm.fabs.f32(float %20), !dbg !377
  %22 = fcmp olt float %21, 0x3FF921FB40000000, !dbg !378
  br i1 %22, label %23, label %31, !dbg !379

23:                                               ; preds = %19
  %24 = tail call float @BtlStage_GetInnerRadius() #5, !dbg !380
    #dbg_value(float %24, !344, !DIExpression(), !353)
  %25 = tail call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #5, !dbg !382
  %26 = tail call float @BtlUtil_LengthXZ(ptr noundef %25) #5, !dbg !383
    #dbg_value(float %26, !345, !DIExpression(), !353)
  %27 = fadd float %24, -2.000000e+02, !dbg !384
  %28 = fcmp olt float %27, %26, !dbg !386
  br i1 %28, label %29, label %31, !dbg !387

29:                                               ; preds = %23
  %30 = select i1 %5, i32 8, i32 7, !dbg !388
  tail call void @BtlMove_TurnYaw(ptr noundef nonnull %0, i32 noundef %30, float noundef 0x400921FB40000000) #5, !dbg !390
  br label %31, !dbg !391

31:                                               ; preds = %23, %29, %19
  %32 = tail call ptr @BtlMember_GetActive(ptr noundef nonnull %0) #5, !dbg !392
  %33 = load i32, ptr %32, align 4, !dbg !394
  %34 = icmp eq i32 %33, 110, !dbg !395
  br i1 %34, label %35, label %85, !dbg !396

35:                                               ; preds = %31
  %36 = tail call i32 @BtlOpp_GetParamWord0(ptr noundef nonnull %0) #5, !dbg !397
  %37 = and i32 %36, 128, !dbg !398
  %38 = icmp eq i32 %37, 0, !dbg !399
  br i1 %38, label %39, label %85, !dbg !400

39:                                               ; preds = %35
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 3680, !dbg !401
  %41 = load i32, ptr %40, align 4, !dbg !401
  %42 = add nsw i32 %41, 1, !dbg !403
  %43 = tail call i32 @BtlUtil_Clamp(i32 noundef %42, i32 noundef 0, i32 noundef 10) #5, !dbg !404
  store i32 %43, ptr %40, align 4, !dbg !405
  br label %85, !dbg !406

44:                                               ; preds = %2
  %45 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !407
  switch i32 %45, label %54 [
    i32 150, label %46
    i32 392, label %48
    i32 152, label %50
    i32 394, label %50
  ], !dbg !410

46:                                               ; preds = %44
  %47 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef 152, float noundef 0.000000e+00, i32 noundef 1) #5, !dbg !411
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 139) #5, !dbg !413
  br label %54, !dbg !414

48:                                               ; preds = %44
  %49 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef 394, float noundef 0.000000e+00, i32 noundef 1) #5, !dbg !415
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 139) #5, !dbg !416
  br label %54, !dbg !417

50:                                               ; preds = %44, %44
  %51 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #5, !dbg !418
  %52 = icmp eq i32 %51, 0, !dbg !420
  br i1 %52, label %54, label %53, !dbg !421

53:                                               ; preds = %50
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #5, !dbg !422
  br label %54, !dbg !424

54:                                               ; preds = %50, %53, %44, %48, %46
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 5, i32 noundef 2, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #5, !dbg !425
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #5, !dbg !426
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 187) #5, !dbg !427
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 26) #5, !dbg !428
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 63) #5, !dbg !429
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 68) #5, !dbg !430
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 69) #5, !dbg !431
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 70) #5, !dbg !432
  %55 = tail call i32 @BtlAtk_GetFlags(ptr noundef %0) #5, !dbg !433
  %56 = and i32 %55, 1024, !dbg !435
  %57 = icmp eq i32 %56, 0, !dbg !436
  br i1 %57, label %59, label %58, !dbg !437

58:                                               ; preds = %54
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 315) #5, !dbg !438
  br label %59, !dbg !440

59:                                               ; preds = %58, %54
  %60 = getelementptr inbounds nuw i8, ptr %0, i64 3520, !dbg !441
  %61 = load i32, ptr %60, align 4, !dbg !441
  %62 = icmp sgt i32 %61, -1, !dbg !443
  br i1 %62, label %63, label %85, !dbg !444

63:                                               ; preds = %59
  %64 = getelementptr inbounds nuw i8, ptr %0, i64 3524, !dbg !445
  %65 = load i32, ptr %64, align 4, !dbg !445
  %66 = icmp sgt i32 %65, -1, !dbg !446
  br i1 %66, label %67, label %85, !dbg !447

67:                                               ; preds = %63
  %68 = uitofp nneg i32 %61 to float, !dbg !448
  %69 = uitofp nneg i32 %65 to float, !dbg !451
  %70 = tail call i32 @BtlAnim_InFrameRange(ptr noundef nonnull %0, float noundef %68, float noundef %69) #5, !dbg !452
  %71 = icmp eq i32 %70, 0, !dbg !453
  br i1 %71, label %73, label %72, !dbg !454

72:                                               ; preds = %67
  tail call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef 81) #5, !dbg !455
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 56) #5, !dbg !457
  br label %73, !dbg !458

73:                                               ; preds = %72, %67
  %74 = load i32, ptr %64, align 4, !dbg !459
  %75 = sitofp i32 %74 to float, !dbg !461
  %76 = tail call i32 @BtlAnim_PassedFrame(ptr noundef nonnull %0, float noundef %75) #5, !dbg !462
  %77 = icmp eq i32 %76, 0, !dbg !463
  br i1 %77, label %79, label %78, !dbg !464

78:                                               ; preds = %73
  tail call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef 82) #5, !dbg !465
  br label %79, !dbg !467

79:                                               ; preds = %78, %73
  %80 = tail call i32 @BtlAtk_GetFlags(ptr noundef nonnull %0) #5, !dbg !468
  %81 = and i32 %80, 536870912, !dbg !470
  %82 = icmp eq i32 %81, 0, !dbg !471
  br i1 %82, label %85, label %83, !dbg !472

83:                                               ; preds = %79
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 316) #5, !dbg !473
  br label %85, !dbg !475

84:                                               ; preds = %2
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 140) #5, !dbg !476
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 51) #5, !dbg !479
  br label %85, !dbg !480

85:                                               ; preds = %79, %83, %63, %59, %39, %35, %31, %2, %84
  ret i32 undef, !dbg !481
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !482 dso_local i32 @BtlAct_GetCurrent(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !485 dso_local void @BtlAnim_Play(ptr noundef, i32 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !488 dso_local void @BtlChar_PlayVoice(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !491 dso_local void @BtlChar_SetHeldFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !492 dso_local void @BtlActThrow_SetupDamage(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !493 dso_local i32 @BtlAtk_GetFlags(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !496 dso_local i32 @BtlChar_FrameMod(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !499 dso_local void @ChrCam_RequestCut(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !502 dso_local float @BtlAtk_GetLaunchAngleA(ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fabs.f32(float) #3

; Function Attrs: noimplicitfloat
declare !dbg !505 dso_local float @BtlStage_GetInnerRadius() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !508 dso_local float @BtlUtil_LengthXZ(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !512 dso_local ptr @BtlChar_GetPos(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !534 dso_local void @BtlMove_TurnYaw(ptr noundef, i32 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !535 dso_local ptr @BtlMember_GetActive(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !544 dso_local i32 @BtlOpp_GetParamWord0(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !545 dso_local i32 @BtlUtil_Clamp(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !548 dso_local i32 @BtlAnim_GetId(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !549 dso_local i32 @BtlAnim_AdvanceThen(ptr noundef, i32 noundef, float noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !552 dso_local void @BtlChar_SetFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !553 dso_local i32 @BtlAnim_Advance(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !554 dso_local void @BtlAct_Request(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !555 dso_local void @BtlMove_Step(ptr noundef, i32 noundef, i32 noundef, i32 noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !558 dso_local void @BtlMove_ApplyGravity(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !561 dso_local i32 @BtlAnim_InFrameRange(ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !564 dso_local void @BtlCharSnd_PlayCommon(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !565 dso_local void @BtlChar_SetFxBit(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !566 dso_local i32 @BtlAnim_PassedFrame(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_Thrown(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !569 {
    #dbg_value(ptr %0, !571, !DIExpression(), !591)
    #dbg_value(i32 %1, !572, !DIExpression(), !591)
  switch i32 %1, label %63 [
    i32 0, label %3
    i32 1, label %11
    i32 3, label %53
  ], !dbg !592

3:                                                ; preds = %2
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 4032, !dbg !593
  %5 = load i32, ptr %4, align 4, !dbg !593
  %6 = icmp eq i32 %5, 0, !dbg !594
  %7 = select i1 %6, float 0x3FD3333320000000, float 0.000000e+00, !dbg !595
    #dbg_value(float %7, !573, !DIExpression(), !596)
  %8 = tail call i32 @BtlAct_GetCurrent(ptr noundef %0) #5, !dbg !597
  %9 = icmp eq i32 %8, 186, !dbg !598
  %10 = select i1 %9, i32 393, i32 151, !dbg !599
    #dbg_value(i32 %10, !577, !DIExpression(), !596)
    #dbg_value(ptr %0, !578, !DIExpression(), !596)
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %10, float noundef %7) #5, !dbg !600
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !601
  tail call void @BtlActThrow_TurnByRootYaw(ptr noundef %0) #5, !dbg !602
  br label %63, !dbg !603

11:                                               ; preds = %2
  %12 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 1) #5, !dbg !604
  %13 = icmp eq i32 %12, 0, !dbg !605
  br i1 %13, label %28, label %14, !dbg !606

14:                                               ; preds = %11
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 4036, !dbg !607
  %16 = load i32, ptr %15, align 4, !dbg !607
  %17 = icmp eq i32 %16, 0, !dbg !609
  br i1 %17, label %18, label %19, !dbg !610

18:                                               ; preds = %14
  tail call void @BtlChar_PlayVoice(ptr noundef nonnull %0, i32 noundef 2) #5, !dbg !611
  br label %19, !dbg !613

19:                                               ; preds = %18, %14
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 4028, !dbg !614
  %21 = load i32, ptr %20, align 4, !dbg !614
  %22 = icmp eq i32 %21, 0, !dbg !616
  br i1 %22, label %24, label %23, !dbg !617

23:                                               ; preds = %19
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 53) #5, !dbg !618
  br label %24, !dbg !620

24:                                               ; preds = %23, %19
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 4020, !dbg !621
  %26 = load i32, ptr %25, align 4, !dbg !621
  tail call void @BtlAct_QueueReaction(ptr noundef nonnull %0, i32 noundef %26) #5, !dbg !622
  %27 = tail call i32 @BtlAct_GetQueued(ptr noundef nonnull %0) #5, !dbg !623
    #dbg_value(i32 %27, !579, !DIExpression(), !624)
    #dbg_value(ptr %0, !585, !DIExpression(), !624)
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef %27) #5, !dbg !625
  br label %28, !dbg !626

28:                                               ; preds = %24, %11
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 9, i32 noundef 6, i32 noundef 3, float noundef 0x402284BD80000000, float noundef 0x3FEDA12F20000000) #5, !dbg !627
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #5, !dbg !628
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 151) #5, !dbg !629
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 149) #5, !dbg !630
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 187) #5, !dbg !631
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 10) #5, !dbg !632
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 26) #5, !dbg !633
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 63) #5, !dbg !634
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 68) #5, !dbg !635
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 69) #5, !dbg !636
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 70) #5, !dbg !637
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 4036, !dbg !638
  %30 = load i32, ptr %29, align 4, !dbg !638
  %31 = icmp eq i32 %30, 0, !dbg !640
  br i1 %31, label %32, label %33, !dbg !641

32:                                               ; preds = %28
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 150) #5, !dbg !642
  br label %33, !dbg !644

33:                                               ; preds = %32, %28
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 27) #5, !dbg !645
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 59) #5, !dbg !646
  %34 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 35) #5, !dbg !647
  %35 = icmp eq i32 %34, 0, !dbg !649
  br i1 %35, label %36, label %43, !dbg !650

36:                                               ; preds = %33
  %37 = tail call i32 @BtlChar_TestPrevFlag(ptr noundef nonnull %0, i32 noundef 35) #5, !dbg !651
  %38 = icmp eq i32 %37, 0, !dbg !652
  br i1 %38, label %43, label %39, !dbg !653

39:                                               ; preds = %36
  tail call void @BtlActThrow_SetReleaseHeading(ptr noundef nonnull %0) #5, !dbg !654
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 976, !dbg !656
  %41 = load i32, ptr %40, align 4, !dbg !657
  %42 = or i32 %41, 1, !dbg !658
  store i32 %42, ptr %40, align 4, !dbg !659
  br label %43, !dbg !660

43:                                               ; preds = %39, %36, %33
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 976, !dbg !661
  %45 = load i32, ptr %44, align 4, !dbg !662
  %46 = and i32 %45, 1, !dbg !663
  %47 = icmp eq i32 %46, 0, !dbg !664
  br i1 %47, label %63, label %48, !dbg !665

48:                                               ; preds = %43
  %49 = tail call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #5, !dbg !666
  %50 = getelementptr inbounds nuw i8, ptr %49, i64 144, !dbg !667
  %51 = load float, ptr %50, align 4, !dbg !667
  %52 = fneg float %51, !dbg !668
    #dbg_value(float %52, !586, !DIExpression(), !669)
    #dbg_value(ptr %0, !590, !DIExpression(), !669)
  tail call void @BtlMove_SetLeanX(ptr noundef nonnull %0, float noundef %52) #5, !dbg !670
  br label %63, !dbg !671

53:                                               ; preds = %2
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 51) #5, !dbg !672
  %54 = load i32, ptr %0, align 4, !dbg !675
  %55 = tail call i32 @Port_GrabInterrupted(i32 noundef %54) #5, !dbg !677
  %56 = icmp eq i32 %55, 0, !dbg !678
  br i1 %56, label %57, label %63, !dbg !679

57:                                               ; preds = %53
  %58 = getelementptr inbounds nuw i8, ptr %0, i64 976, !dbg !680
  %59 = load i32, ptr %58, align 4, !dbg !682
  %60 = and i32 %59, 1, !dbg !683
  %61 = icmp eq i32 %60, 0, !dbg !684
  br i1 %61, label %62, label %63, !dbg !685

62:                                               ; preds = %57
  tail call void @BtlActThrow_SetReleaseHeading(ptr noundef nonnull %0) #5, !dbg !686
  br label %63, !dbg !688

63:                                               ; preds = %48, %43, %3, %2, %57, %53, %62
  ret i32 undef, !dbg !689
}

; Function Attrs: noimplicitfloat
declare !dbg !690 dso_local void @BtlActThrow_TurnByRootYaw(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !691 dso_local void @BtlAct_QueueReaction(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !692 dso_local i32 @BtlAct_GetQueued(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !693 dso_local i32 @BtlChar_TestFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !694 dso_local i32 @BtlChar_TestPrevFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !695 dso_local void @BtlActThrow_SetReleaseHeading(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !696 dso_local void @BtlMove_SetLeanX(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !699 dso_local i32 @Port_GrabInterrupted(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAct_SlamThrow(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !703 {
  %3 = alloca float, align 4, !DIAssignID !721
    #dbg_assign(i1 poison, !711, !DIExpression(), !721, ptr %3, !DIExpression(), !722)
    #dbg_value(ptr %0, !705, !DIExpression(), !722)
    #dbg_value(i32 %1, !706, !DIExpression(), !722)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 984, !dbg !723
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !724
    #dbg_value(ptr addrspace(271) %5, !707, !DIExpression(), !722)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #6, !dbg !725
  switch i32 %1, label %82 [
    i32 0, label %6
    i32 1, label %11
    i32 2, label %32
  ], !dbg !726

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 4032, !dbg !728
  %8 = load i32, ptr %7, align 4, !dbg !728
  %9 = icmp eq i32 %8, 0, !dbg !730
  %10 = select i1 %9, float 0x3FD3333320000000, float 0.000000e+00, !dbg !731
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 150, float noundef %10) #5, !dbg !732
  tail call void @BtlActThrow_SetupDamage(ptr noundef %0, i32 noundef 1) #5, !dbg !733
  tail call void @BtlChar_PlayVoice(ptr noundef %0, i32 noundef 7) #5, !dbg !734
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !735
  tail call void @ChrCam_RequestCut(ptr noundef %0, i32 noundef 0, i32 noundef 7) #5, !dbg !736
  br label %82, !dbg !737

11:                                               ; preds = %2
    #dbg_value(i32 0, !709, !DIExpression(), !722)
  %12 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !738
  switch i32 %12, label %29 [
    i32 150, label %13
    i32 153, label %17
    i32 152, label %24
  ], !dbg !739

13:                                               ; preds = %11
  %14 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef 153, float noundef 0.000000e+00, i32 noundef 1) #5, !dbg !740
  %15 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #5, !dbg !741
  %16 = fcmp ule float %15, 0x3FECCCCCC0000000, !dbg !743
    #dbg_value(i32 poison, !709, !DIExpression(), !722)
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 139) #5, !dbg !744
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 5, i32 noundef 2, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #5, !dbg !745
  br i1 %16, label %30, label %28, !dbg !746

17:                                               ; preds = %11
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #5, !dbg !748
  %18 = tail call i32 @BtlAnim_IsNew(ptr noundef %0) #5, !dbg !749
  %19 = icmp eq i32 %18, 0, !dbg !750
  br i1 %19, label %22, label %20, !dbg !751

20:                                               ; preds = %17
  %21 = tail call i32 @BtlParam_GetDashSound(ptr noundef %0) #5, !dbg !752
    #dbg_value(i32 %21, !713, !DIExpression(), !753)
    #dbg_value(ptr %0, !720, !DIExpression(), !753)
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef %21) #5, !dbg !754
  tail call void @BtlChar_PlayVoice(ptr noundef %0, i32 noundef 7) #5, !dbg !755
  tail call void @ChrCam_RequestCut(ptr noundef %0, i32 noundef 0, i32 noundef 8) #5, !dbg !756
  tail call void @BtlChar_Vibrate(ptr noundef %0, float noundef 0x3FE9999980000000, float noundef 0x3FD3333320000000) #5, !dbg !757
  br label %23, !dbg !758

22:                                               ; preds = %17
  tail call void @BtlChar_SetVibration(ptr noundef %0, float noundef 0x3FE6666660000000, float noundef 0x3FB9999980000000) #5, !dbg !759
  br label %23

23:                                               ; preds = %22, %20
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 139) #5, !dbg !761
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 4) #5, !dbg !762
    #dbg_value(i32 poison, !709, !DIExpression(), !722)
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 5, i32 noundef 2, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #5, !dbg !745
  br label %28, !dbg !746

24:                                               ; preds = %11
  %25 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #5, !dbg !763
  %26 = icmp eq i32 %25, 0, !dbg !765
  br i1 %26, label %29, label %27, !dbg !766

27:                                               ; preds = %24
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #5, !dbg !767
  br label %29, !dbg !769

28:                                               ; preds = %23, %13
  tail call void @BtlMove_MoveVertical(ptr noundef %0, float noundef 0x402BC71C40000000, float noundef 0x3FEDA12F20000000) #5, !dbg !770
  br label %31, !dbg !772

29:                                               ; preds = %24, %27, %11
    #dbg_value(i32 poison, !709, !DIExpression(), !722)
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 5, i32 noundef 2, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #5, !dbg !745
  br label %30, !dbg !746

30:                                               ; preds = %29, %13
  tail call void @BtlMove_BrakeVertical(ptr noundef %0) #5, !dbg !773
  br label %31

31:                                               ; preds = %30, %28
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 187) #5, !dbg !775
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 26) #5, !dbg !776
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 63) #5, !dbg !777
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 68) #5, !dbg !778
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 69) #5, !dbg !779
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 70) #5, !dbg !780
  br label %82, !dbg !781

32:                                               ; preds = %2
  %33 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !783
  %34 = icmp eq i32 %33, 153, !dbg !785
  br i1 %34, label %35, label %82, !dbg !785

35:                                               ; preds = %32
  %36 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 15) #5, !dbg !786
  %37 = icmp ne i32 %36, 0, !dbg !788
    #dbg_value(i1 %37, !710, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !722)
  %38 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 22) #5, !dbg !789
  %39 = icmp ne i32 %38, 0, !dbg !791
    #dbg_value(i1 poison, !710, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !722)
  %40 = tail call i32 @BtlOpp_GetSeenAction(ptr noundef %0) #5, !dbg !792
  %41 = icmp ne i32 %40, 188, !dbg !794
  %42 = select i1 %41, i1 true, i1 %39, !dbg !795
  %43 = select i1 %42, i1 true, i1 %37, !dbg !795
  %44 = zext i1 %43 to i32, !dbg !795
    #dbg_value(i32 %44, !710, !DIExpression(), !722)
  %45 = tail call i32 @BtlChar_IsStage4Or27() #5, !dbg !796
  %46 = icmp eq i32 %45, 0, !dbg !798
  br i1 %46, label %51, label %47, !dbg !799

47:                                               ; preds = %35
  %48 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 23) #5, !dbg !800
  %49 = icmp eq i32 %48, 0, !dbg !801
  %50 = select i1 %49, i32 %44, i32 1, !dbg !802
  br label %51, !dbg !802

51:                                               ; preds = %47, %35
  %52 = phi i32 [ %44, %35 ], [ %50, %47 ], !dbg !803
    #dbg_value(i32 %52, !710, !DIExpression(), !722)
  %53 = load i32, ptr addrspace(271) %5, align 4, !dbg !804
  %54 = add nsw i32 %53, 1, !dbg !806
  store i32 %54, ptr addrspace(271) %5, align 4, !dbg !807
  %55 = icmp sgt i32 %53, 9, !dbg !808
  br i1 %55, label %56, label %76, !dbg !809

56:                                               ; preds = %51
  %57 = icmp samesign ugt i32 %53, 89, !dbg !810
  %58 = select i1 %57, i32 1, i32 %52, !dbg !813
    #dbg_value(i32 %58, !710, !DIExpression(), !722)
  %59 = tail call i32 @BtlParam_GetFlags(ptr noundef %0) #5, !dbg !814
  %60 = and i32 %59, 1024, !dbg !816
  %61 = icmp eq i32 %60, 0, !dbg !817
  br i1 %61, label %76, label %62, !dbg !818

62:                                               ; preds = %56
  %63 = call i32 @BtlStage_GetWaterLevel(ptr noundef nonnull %3) #5, !dbg !819
  %64 = icmp eq i32 %63, 0, !dbg !822
  br i1 %64, label %76, label %65, !dbg !823

65:                                               ; preds = %62
  %66 = load float, ptr %3, align 4, !dbg !824
  %67 = call ptr @BtlChar_GetPos(ptr noundef %0) #5, !dbg !826
  %68 = getelementptr inbounds nuw i8, ptr %67, i64 4, !dbg !827
  %69 = load float, ptr %68, align 4, !dbg !827
  %70 = fsub float %66, %69, !dbg !828
    #dbg_value(float %70, !712, !DIExpression(), !722)
  %71 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !829
  %72 = load i32, ptr %71, align 4, !dbg !829
  %73 = call float @BtlCharApi_GetHeight(i32 noundef %72) #5, !dbg !831
  %74 = fmul float %73, 3.000000e+00, !dbg !832
  %75 = fcmp olt float %70, %74, !dbg !833
  br i1 %75, label %79, label %76, !dbg !834

76:                                               ; preds = %56, %65, %62, %51
  %77 = phi i32 [ %52, %51 ], [ %58, %65 ], [ %58, %62 ], [ %58, %56 ], !dbg !803
    #dbg_value(i32 %77, !710, !DIExpression(), !722)
  %78 = icmp eq i32 %77, 0, !dbg !835
  br i1 %78, label %82, label %79, !dbg !837

79:                                               ; preds = %65, %76
  call void @BtlAnim_Request(ptr noundef %0, i32 noundef 152, float noundef 0.000000e+00) #5, !dbg !838
  %80 = call ptr @BtlChar_GetPos(ptr noundef %0) #5, !dbg !840
  %81 = getelementptr inbounds nuw i8, ptr %80, i64 156, !dbg !841
  store float 0.000000e+00, ptr %81, align 4, !dbg !842
  br label %82, !dbg !843

82:                                               ; preds = %31, %6, %2, %32, %79, %76
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6, !dbg !844
  ret void, !dbg !845
}

; Function Attrs: noimplicitfloat
declare !dbg !846 dso_local float @BtlAnim_GetProgress(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !847 dso_local void @BtlAnim_AdvanceLoop(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !848 dso_local i32 @BtlAnim_IsNew(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !849 dso_local i32 @BtlParam_GetDashSound(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !850 dso_local void @BtlChar_Vibrate(ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !853 dso_local void @BtlChar_SetVibration(ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !854 dso_local void @BtlMove_MoveVertical(ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !855 dso_local void @BtlMove_BrakeVertical(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !856 dso_local i32 @BtlOpp_GetSeenAction(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !857 dso_local i32 @BtlChar_IsStage4Or27() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !860 dso_local i32 @BtlParam_GetFlags(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !861 dso_local i32 @BtlStage_GetWaterLevel(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !865 dso_local float @BtlCharApi_GetHeight(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !868 dso_local void @BtlAnim_Request(ptr noundef, i32 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_SlamThrown(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !869 {
  %3 = alloca %struct.Quat, align 4, !DIAssignID !932
    #dbg_assign(i1 poison, !882, !DIExpression(), !932, ptr %3, !DIExpression(), !933)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !934
    #dbg_assign(i1 poison, !890, !DIExpression(), !934, ptr %4, !DIExpression(), !933)
    #dbg_value(ptr %0, !871, !DIExpression(), !933)
    #dbg_value(i32 %1, !872, !DIExpression(), !933)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #6, !dbg !935
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #6, !dbg !936
  switch i32 %1, label %92 [
    i32 0, label %5
    i32 1, label %40
    i32 2, label %52
    i32 3, label %91
  ], !dbg !937

5:                                                ; preds = %2
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 4032, !dbg !938
  %7 = load i32, ptr %6, align 4, !dbg !938
  %8 = icmp eq i32 %7, 0, !dbg !939
  %9 = select i1 %8, float 0x3FD3333320000000, float 0.000000e+00, !dbg !940
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 151, float noundef %9) #5, !dbg !941
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !942
  %10 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #5, !dbg !943
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 2880, !dbg !944
  %12 = load ptr addrspace(271), ptr %11, align 4, !dbg !945
    #dbg_value(ptr addrspace(271) %12, !873, !DIExpression(), !933)
  %13 = icmp eq ptr addrspace(271) %12, null, !dbg !946
  br i1 %13, label %92, label %14, !dbg !947

14:                                               ; preds = %5
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 6, !dbg !948
  %16 = load i16, ptr addrspace(271) %15, align 2, !dbg !948
  %17 = icmp eq i16 %16, 0, !dbg !949
  br i1 %17, label %92, label %18, !dbg !950

18:                                               ; preds = %14
  %19 = zext i16 %16 to i32, !dbg !951
    #dbg_value(float 0.000000e+00, !892, !DIExpression(), !933)
  %20 = getelementptr inbounds nuw i32, ptr addrspace(271) %12, i32 %19, !dbg !952
    #dbg_value(ptr addrspace(271) %20, !881, !DIExpression(), !933)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 2, !dbg !953
  %22 = load i16, ptr addrspace(271) %21, align 2, !dbg !954
    #dbg_value(i16 %22, !893, !DIExpression(DW_OP_LLVM_convert, 16, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !933)
  %23 = icmp eq i16 %22, 0, !dbg !955
  br i1 %23, label %33, label %24, !dbg !956

24:                                               ; preds = %18
  %25 = load i16, ptr addrspace(271) %20, align 4, !dbg !957
  %26 = and i16 %25, 1, !dbg !958
  %27 = icmp eq i16 %26, 0, !dbg !959
    #dbg_value(i64 poison, !894, !DIExpression(), !933)
    #dbg_value(i64 poison, !894, !DIExpression(), !933)
  %28 = select i1 %27, i32 20, i32 4
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 %28, !dbg !960
  %30 = load i64, ptr addrspace(271) %29, align 4, !dbg !960
    #dbg_value(i64 %30, !894, !DIExpression(), !933)
  call void @Quat_Unpack(ptr noundef nonnull %3, i64 noundef %30) #5, !dbg !961
  call void @Quat_ToEuler(ptr noundef nonnull %4, ptr noundef nonnull %3) #5, !dbg !962
  %31 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !963
  %32 = load float, ptr %31, align 4, !dbg !964
    #dbg_value(float %32, !892, !DIExpression(), !933)
  br label %33, !dbg !965

33:                                               ; preds = %24, %18
  %34 = phi float [ %32, %24 ], [ 0.000000e+00, %18 ], !dbg !966
    #dbg_value(float %34, !892, !DIExpression(), !933)
    #dbg_value(float 0.000000e+00, !906, !DIExpression(), !967)
  %35 = call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #5, !dbg !968
  %36 = getelementptr inbounds nuw i8, ptr %35, i64 148, !dbg !969
  %37 = load float, ptr %36, align 4, !dbg !969
  %38 = fsub float %37, %34, !dbg !970
  %39 = call float @BtlUtil_WrapAngle(float noundef %38) #5, !dbg !971
    #dbg_value(float %39, !908, !DIExpression(), !967)
    #dbg_value(ptr %0, !909, !DIExpression(), !967)
  call void @BtlMove_SetHeading(ptr noundef nonnull %0, float noundef %39, float noundef 0.000000e+00) #5, !dbg !972
  br label %92, !dbg !973

40:                                               ; preds = %2
    #dbg_value(i32 0, !891, !DIExpression(), !933)
  %41 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !974
  switch i32 %41, label %50 [
    i32 151, label %42
    i32 154, label %44
    i32 155, label %45
  ], !dbg !977

42:                                               ; preds = %40
  %43 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef 154, float noundef 0.000000e+00, i32 noundef 1) #5, !dbg !978
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 151) #5, !dbg !980
  br label %50, !dbg !981

44:                                               ; preds = %40
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #5, !dbg !982
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 151) #5, !dbg !983
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 10) #5, !dbg !984
    #dbg_value(i32 poison, !891, !DIExpression(), !933)
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 9, i32 noundef 6, i32 noundef 3, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #5, !dbg !985
  tail call void @BtlMove_MoveVertical(ptr noundef %0, float noundef 0x402BC71C40000000, float noundef 1.000000e+04) #5, !dbg !986
  br label %51, !dbg !989

45:                                               ; preds = %40
  %46 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #5, !dbg !990
  %47 = icmp eq i32 %46, 0, !dbg !992
  br i1 %47, label %50, label %48, !dbg !993

48:                                               ; preds = %45
  %49 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !994
  store i32 1, ptr %49, align 4, !dbg !996
  br label %50, !dbg !997

50:                                               ; preds = %45, %48, %42, %40
    #dbg_value(i32 poison, !891, !DIExpression(), !933)
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 9, i32 noundef 6, i32 noundef 3, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #5, !dbg !985
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #5, !dbg !998
  br label %51

51:                                               ; preds = %50, %44
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 149) #5, !dbg !1000
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 187) #5, !dbg !1001
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 26) #5, !dbg !1002
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 63) #5, !dbg !1003
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 68) #5, !dbg !1004
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 69) #5, !dbg !1005
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 70) #5, !dbg !1006
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 150) #5, !dbg !1007
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 27) #5, !dbg !1008
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 59) #5, !dbg !1009
  br label %92, !dbg !1010

52:                                               ; preds = %2
  %53 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !1011
  %54 = icmp eq i32 %53, 154, !dbg !1012
  br i1 %54, label %55, label %79, !dbg !1013

55:                                               ; preds = %52
  %56 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 22) #5, !dbg !1014
  %57 = icmp eq i32 %56, 0, !dbg !1016
  br i1 %57, label %59, label %58, !dbg !1017

58:                                               ; preds = %55
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 230) #5, !dbg !1018
  br label %59, !dbg !1020

59:                                               ; preds = %58, %55
  %60 = tail call i32 @BtlChar_IsStage4Or27() #5, !dbg !1021
  %61 = icmp eq i32 %60, 0, !dbg !1023
  br i1 %61, label %66, label %62, !dbg !1024

62:                                               ; preds = %59
  %63 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 23) #5, !dbg !1025
  %64 = icmp eq i32 %63, 0, !dbg !1026
  br i1 %64, label %66, label %65, !dbg !1027

65:                                               ; preds = %62
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 230) #5, !dbg !1028
  br label %66, !dbg !1030

66:                                               ; preds = %65, %62, %59
  %67 = tail call i32 @BtlOpp_GetSeenAction(ptr noundef %0) #5, !dbg !1031
  %68 = icmp eq i32 %67, 187, !dbg !1033
  br i1 %68, label %70, label %69, !dbg !1034

69:                                               ; preds = %66
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 230) #5, !dbg !1035
  br label %70, !dbg !1037

70:                                               ; preds = %69, %66
  %71 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 35) #5, !dbg !1038
  %72 = icmp eq i32 %71, 0, !dbg !1039
  br i1 %72, label %73, label %79, !dbg !1040

73:                                               ; preds = %70
  %74 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 15) #5, !dbg !1041
  %75 = icmp eq i32 %74, 0, !dbg !1042
  br i1 %75, label %79, label %76, !dbg !1043

76:                                               ; preds = %73
  tail call void @BtlAnim_Request(ptr noundef %0, i32 noundef 155, float noundef 0.000000e+00) #5, !dbg !1044
  %77 = tail call i32 @BtlOpp_GetPlayer(ptr noundef %0) #5, !dbg !1045
  %78 = tail call ptr @BtlChar_Get(i32 noundef %77) #5, !dbg !1046
    #dbg_value(ptr %78, !910, !DIExpression(), !1047)
  tail call void @BtlChar_SetFlag(ptr noundef %78, i32 noundef 140) #5, !dbg !1048
  br label %79, !dbg !1049

79:                                               ; preds = %70, %73, %76, %52
  %80 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !1050
  %81 = load i32, ptr %80, align 4, !dbg !1050
  %82 = icmp eq i32 %81, 0, !dbg !1051
  br i1 %82, label %92, label %83, !dbg !1052

83:                                               ; preds = %79
  %84 = getelementptr inbounds nuw i8, ptr %0, i64 4028, !dbg !1053
  %85 = load i32, ptr %84, align 4, !dbg !1053
  %86 = icmp eq i32 %85, 0, !dbg !1055
  br i1 %86, label %88, label %87, !dbg !1056

87:                                               ; preds = %83
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 53) #5, !dbg !1057
  br label %88, !dbg !1059

88:                                               ; preds = %87, %83
    #dbg_value(float 0x3FD9999980000000, !918, !DIExpression(), !1060)
    #dbg_value(float 3.000000e+00, !922, !DIExpression(), !1060)
    #dbg_value(float 1.000000e+03, !923, !DIExpression(), !1060)
    #dbg_value(float 1.000000e+02, !924, !DIExpression(), !1060)
  %89 = tail call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #5, !dbg !1061
    #dbg_value(ptr %89, !925, !DIExpression(), !1060)
  tail call void @BtlCharApi_ShakeCamsNear(ptr noundef %89, float noundef 1.000000e+02, float noundef 1.000000e+03, float noundef 3.000000e+00, float noundef 0x3FD9999980000000) #5, !dbg !1062
    #dbg_value(float 0x3FC9999980000000, !926, !DIExpression(), !1063)
    #dbg_value(float 0x3FE9999980000000, !928, !DIExpression(), !1063)
    #dbg_value(float 1.000000e+03, !929, !DIExpression(), !1063)
    #dbg_value(float 1.000000e+02, !930, !DIExpression(), !1063)
  %90 = tail call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #5, !dbg !1064
    #dbg_value(ptr %90, !931, !DIExpression(), !1063)
  tail call void @BtlCharApi_RumbleNear(ptr noundef %90, float noundef 1.000000e+02, float noundef 1.000000e+03, float noundef 0x3FE9999980000000, float noundef 0x3FC9999980000000) #5, !dbg !1065
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef 222) #5, !dbg !1066
  br label %92, !dbg !1067

91:                                               ; preds = %2
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 51) #5, !dbg !1068
  br label %92, !dbg !1071

92:                                               ; preds = %88, %79, %51, %33, %14, %5, %2, %91
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #6, !dbg !1072
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6, !dbg !1072
  ret i32 undef, !dbg !1073
}

; Function Attrs: noimplicitfloat
declare !dbg !1074 dso_local ptr @BtlChar_GetObj(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1086 dso_local void @Quat_Unpack(ptr noundef, i64 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1090 dso_local void @Quat_ToEuler(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1093 dso_local float @BtlUtil_WrapAngle(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1096 dso_local void @BtlMove_SetHeading(ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1097 dso_local ptr @BtlChar_Get(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1100 dso_local i32 @BtlOpp_GetPlayer(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1101 dso_local void @BtlCharApi_ShakeCamsNear(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1104 dso_local void @BtlCharApi_RumbleNear(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_DragDown(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1105 {
    #dbg_value(ptr %0, !1107, !DIExpression(), !1116)
    #dbg_value(i32 %1, !1108, !DIExpression(), !1116)
  switch i32 %1, label %44 [
    i32 0, label %3
    i32 1, label %8
    i32 2, label %33
  ], !dbg !1117

3:                                                ; preds = %2
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 407, float noundef 0.000000e+00) #5, !dbg !1119
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 1192, !dbg !1121
  %5 = load float, ptr %4, align 4, !dbg !1121
  %6 = fcmp olt float %5, 0.000000e+00, !dbg !1122
  %7 = select i1 %6, i32 24, i32 25, !dbg !1123
  tail call void @ChrCam_RequestCut(ptr noundef %0, i32 noundef 1, i32 noundef %7) #5, !dbg !1124
  br label %44, !dbg !1125

8:                                                ; preds = %2
    #dbg_value(float 0.000000e+00, !1109, !DIExpression(), !1116)
    #dbg_value(float 0.000000e+00, !1110, !DIExpression(), !1116)
  %9 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !1127
  switch i32 %9, label %27 [
    i32 407, label %10
    i32 408, label %11
    i32 40, label %16
  ], !dbg !1129

10:                                               ; preds = %8
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #5, !dbg !1130
    #dbg_value(float 0.000000e+00, !1110, !DIExpression(), !1116)
    #dbg_value(float 1.000000e+00, !1109, !DIExpression(), !1116)
  tail call void @BtlMove_MoveVertical(ptr noundef %0, float noundef 0x403284BD80000000, float noundef 1.000000e+04) #5, !dbg !1132
  br label %27, !dbg !1133

11:                                               ; preds = %8
  %12 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef 40, float noundef 0x3FC3333320000000, i32 noundef 0) #5, !dbg !1134
    #dbg_value(float 0.000000e+00, !1110, !DIExpression(), !1116)
  %13 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #5, !dbg !1135
  %14 = fsub float 1.000000e+00, %13, !dbg !1136
    #dbg_value(float %14, !1109, !DIExpression(), !1116)
  tail call void @BtlMove_MoveVertical(ptr noundef %0, float noundef 0.000000e+00, float noundef 1.000000e+04) #5, !dbg !1137
  %15 = fmul float %14, 0xBFF921FB40000000, !dbg !1138
  br label %27, !dbg !1139

16:                                               ; preds = %8
  %17 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #5, !dbg !1140
  %18 = icmp eq i32 %17, 0, !dbg !1142
  br i1 %18, label %20, label %19, !dbg !1143

19:                                               ; preds = %16
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #5, !dbg !1144
  br label %20, !dbg !1146

20:                                               ; preds = %19, %16
    #dbg_value(float 0.000000e+00, !1110, !DIExpression(), !1116)
  %21 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #5, !dbg !1147
  %22 = fcmp olt float %21, 0x3FE3333320000000, !dbg !1149
  br i1 %22, label %23, label %25, !dbg !1150

23:                                               ; preds = %20
  %24 = tail call float @BtlMoveParam_GetSpeed(ptr noundef %0, i32 noundef 11) #5, !dbg !1151
    #dbg_value(float %24, !1110, !DIExpression(), !1116)
  br label %25, !dbg !1153

25:                                               ; preds = %23, %20
  %26 = phi float [ %24, %23 ], [ 0.000000e+00, %20 ], !dbg !1154
    #dbg_value(float %26, !1110, !DIExpression(), !1116)
  tail call void @BtlMove_MoveVertical(ptr noundef %0, float noundef 0.000000e+00, float noundef 1.000000e+04) #5, !dbg !1155
  br label %27, !dbg !1156

27:                                               ; preds = %8, %25, %11, %10
  %28 = phi float [ 0.000000e+00, %8 ], [ 0.000000e+00, %10 ], [ 0.000000e+00, %11 ], [ %26, %25 ], !dbg !1157
  %29 = phi float [ -0.000000e+00, %8 ], [ 0xBFF921FB40000000, %10 ], [ %15, %11 ], [ -0.000000e+00, %25 ], !dbg !1157
    #dbg_value(float %29, !1109, !DIExpression(), !1116)
    #dbg_value(float %28, !1110, !DIExpression(), !1116)
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 5, i32 noundef 4, float noundef %28, float noundef 0x3FEDA12F20000000) #5, !dbg !1158
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 187) #5, !dbg !1159
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 26) #5, !dbg !1160
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 63) #5, !dbg !1161
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 68) #5, !dbg !1162
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 69) #5, !dbg !1163
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 70) #5, !dbg !1164
  tail call void @BtlMove_SetLeanX(ptr noundef %0, float noundef %29) #5, !dbg !1165
  %30 = tail call i32 @ChrCam_IsCutActive(ptr noundef %0) #5, !dbg !1166
  %31 = icmp eq i32 %30, 0, !dbg !1168
  br i1 %31, label %44, label %32, !dbg !1169

32:                                               ; preds = %27
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 211) #5, !dbg !1170
  br label %44, !dbg !1172

33:                                               ; preds = %2
  %34 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !1173
  %35 = icmp eq i32 %34, 407, !dbg !1174
  br i1 %35, label %36, label %44, !dbg !1175

36:                                               ; preds = %33
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 2404, !dbg !1176
  %38 = load i32, ptr %37, align 4, !dbg !1176
  %39 = icmp sgt i32 %38, 0, !dbg !1177
  br i1 %39, label %40, label %44, !dbg !1178

40:                                               ; preds = %36
  %41 = tail call i32 @BtlOpp_GetSeenAction(ptr noundef nonnull %0) #5, !dbg !1179
  %42 = icmp eq i32 %41, 191, !dbg !1180
    #dbg_value(i1 %42, !1111, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1181)
  br i1 %42, label %44, label %43, !dbg !1182

43:                                               ; preds = %40
  tail call void @BtlAnim_Request(ptr noundef nonnull %0, i32 noundef 408, float noundef 0.000000e+00) #5, !dbg !1184
  tail call void @ChrCam_EndCut(ptr noundef nonnull %0) #5, !dbg !1186
  br label %44, !dbg !1187

44:                                               ; preds = %32, %27, %3, %40, %43, %2, %33, %36
  ret i32 undef, !dbg !1188
}

; Function Attrs: noimplicitfloat
declare !dbg !1189 dso_local float @BtlMoveParam_GetSpeed(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1192 dso_local i32 @ChrCam_IsCutActive(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1193 dso_local void @ChrCam_EndCut(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_DraggedDown(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1194 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !1224
    #dbg_assign(i1 poison, !1200, !DIExpression(), !1224, ptr %3, !DIExpression(), !1225)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !1226
    #dbg_assign(i1 poison, !1201, !DIExpression(), !1226, ptr %4, !DIExpression(), !1225)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !1227
    #dbg_assign(i1 poison, !1202, !DIExpression(), !1227, ptr %5, !DIExpression(), !1225)
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !1228
    #dbg_assign(i1 poison, !1203, !DIExpression(), !1228, ptr %6, !DIExpression(), !1225)
  %7 = alloca %struct.Vec4, align 4, !DIAssignID !1229
    #dbg_assign(i1 poison, !1204, !DIExpression(), !1229, ptr %7, !DIExpression(), !1225)
  %8 = alloca %struct.Vec4, align 4, !DIAssignID !1230
    #dbg_assign(i1 poison, !1205, !DIExpression(), !1230, ptr %8, !DIExpression(), !1225)
    #dbg_value(ptr %0, !1196, !DIExpression(), !1225)
    #dbg_value(i32 %1, !1197, !DIExpression(), !1225)
  %9 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #5, !dbg !1231
  %10 = addrspacecast ptr %9 to ptr addrspace(271), !dbg !1232
    #dbg_value(ptr addrspace(271) %10, !1198, !DIExpression(), !1225)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #6, !dbg !1233
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #6, !dbg !1234
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #6, !dbg !1235
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #6, !dbg !1236
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #6, !dbg !1237
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #6, !dbg !1238
  switch i32 %1, label %84 [
    i32 0, label %11
    i32 1, label %28
    i32 2, label %48
  ], !dbg !1239

11:                                               ; preds = %2
  %12 = tail call i32 @BtlAct_IsAirMotion(ptr noundef %0, i32 noundef 0) #5, !dbg !1241
    #dbg_value(i32 %12, !1207, !DIExpression(), !1225)
  %13 = tail call i32 @BtlAct_GetPrev(ptr noundef %0) #5, !dbg !1243
  %14 = icmp eq i32 %13, 213, !dbg !1245
  br i1 %14, label %15, label %20, !dbg !1246

15:                                               ; preds = %11
    #dbg_value(i32 1, !1207, !DIExpression(), !1225)
  %16 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #5, !dbg !1247
  %17 = getelementptr inbounds nuw i8, ptr %16, i64 144, !dbg !1250
  %18 = load float, ptr %17, align 4, !dbg !1250
  %19 = fcmp olt float %18, 0x3FC6571820000000, !dbg !1251
  br i1 %19, label %24, label %23, !dbg !1252

20:                                               ; preds = %11
    #dbg_value(i32 %12, !1207, !DIExpression(), !1225)
  %21 = freeze i32 %12, !dbg !1253
  %22 = icmp eq i32 %21, 0, !dbg !1253
  br i1 %22, label %23, label %24, !dbg !1253

23:                                               ; preds = %15, %20
  br label %24, !dbg !1253

24:                                               ; preds = %15, %20, %23
  %25 = phi i32 [ 195, %23 ], [ 196, %20 ], [ 196, %15 ], !dbg !1253
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %25, float noundef 0.000000e+00) #5, !dbg !1254
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 152, !dbg !1255
  store float 0.000000e+00, ptr addrspace(271) %26, align 4, !dbg !1256
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 156, !dbg !1257
  store float 0.000000e+00, ptr addrspace(271) %27, align 4, !dbg !1258
  br label %84, !dbg !1259

28:                                               ; preds = %2
  %29 = tail call i32 @BtlAct_IsAirMotion(ptr noundef %0, i32 noundef 0) #5, !dbg !1261
    #dbg_value(i32 %29, !1206, !DIExpression(), !1225)
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #5, !dbg !1263
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 6, i32 noundef 7, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #5, !dbg !1264
  tail call void @BtlMove_MoveVertical(ptr noundef %0, float noundef 0x403284BD80000000, float noundef 1.000000e+04) #5, !dbg !1265
  %30 = tail call i32 @BtlOpp_GetSeenAction(ptr noundef %0) #5, !dbg !1266
  %31 = icmp eq i32 %30, 190, !dbg !1268
  br i1 %31, label %36, label %32, !dbg !1269

32:                                               ; preds = %28
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 2404, !dbg !1270
  %34 = load i32, ptr %33, align 4, !dbg !1270
  %35 = icmp eq i32 %34, 0, !dbg !1271
  br i1 %35, label %36, label %45, !dbg !1272

36:                                               ; preds = %32, %28
  call void @BtlOpp_GetTargetPos(ptr noundef %0, ptr noundef nonnull %7) #5, !dbg !1273
  call void @BtlOpp_GetPoseVec30(ptr noundef %0, ptr noundef nonnull %8) #5, !dbg !1275
  call void @Vec4_Add(ptr noundef nonnull %3, ptr noundef nonnull %7, ptr noundef nonnull %8) #5, !dbg !1276
  %37 = call float @BtlOpp_GetHeight(ptr noundef %0) #5, !dbg !1277
  %38 = fmul float %37, 0x3FD3333320000000, !dbg !1278
  %39 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !1279
  %40 = load float, ptr %39, align 4, !dbg !1280
  %41 = fadd float %40, %38, !dbg !1281
  store float %41, ptr %39, align 4, !dbg !1282, !DIAssignID !1283
    #dbg_assign(float %41, !1200, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1283, ptr %39, !DIExpression(), !1225)
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1284
  %43 = load i32, ptr %42, align 4, !dbg !1284
  call void @BtlCharApi_GetNodePos(i32 noundef %43, i32 noundef 0, ptr noundef nonnull %4) #5, !dbg !1285
  %44 = load i32, ptr %42, align 4, !dbg !1286
  call void @BtlCharApi_GetNodePos(i32 noundef %44, i32 noundef 16, ptr noundef nonnull %5) #5, !dbg !1287
  call void @Vec4_Sub(ptr noundef nonnull %6, ptr noundef nonnull %4, ptr noundef nonnull %5) #5, !dbg !1288
  call void @Vec4_Add(ptr noundef nonnull %3, ptr noundef nonnull %3, ptr noundef nonnull %6) #5, !dbg !1289
  call void @Vec4_Copy(ptr noundef %9, ptr noundef nonnull %3) #5, !dbg !1290
  br label %45, !dbg !1291

45:                                               ; preds = %36, %32
  call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 187) #5, !dbg !1292
  call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 10) #5, !dbg !1293
  call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 26) #5, !dbg !1294
  call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 63) #5, !dbg !1295
  call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 68) #5, !dbg !1296
  call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 69) #5, !dbg !1297
  call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 70) #5, !dbg !1298
  call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 149) #5, !dbg !1299
  call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 150) #5, !dbg !1300
  call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 27) #5, !dbg !1301
  call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 59) #5, !dbg !1302
  %46 = icmp eq i32 %29, 0, !dbg !1303
  %47 = select i1 %46, float 0x3FF921FB40000000, float 0xBFF921FB40000000, !dbg !1303
  call void @BtlMove_SetLeanX(ptr noundef nonnull %0, float noundef %47) #5, !dbg !1304
  br label %84, !dbg !1305

48:                                               ; preds = %2
  %49 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 31) #5, !dbg !1306
  %50 = icmp eq i32 %49, 0, !dbg !1307
  br i1 %50, label %51, label %54, !dbg !1308

51:                                               ; preds = %48
  %52 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 15) #5, !dbg !1309
  %53 = icmp eq i32 %52, 0, !dbg !1310
  br i1 %53, label %58, label %54, !dbg !1311

54:                                               ; preds = %51, %48
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 222) #5, !dbg !1312
  %55 = tail call i32 @BtlMember_Damage(ptr noundef %0, i32 noundef 500, i32 noundef 0) #5, !dbg !1313
    #dbg_value(float 5.000000e-01, !1208, !DIExpression(), !1314)
    #dbg_value(float 5.000000e+00, !1214, !DIExpression(), !1314)
    #dbg_value(float 1.000000e+03, !1215, !DIExpression(), !1314)
    #dbg_value(float 1.000000e+02, !1216, !DIExpression(), !1314)
  %56 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #5, !dbg !1315
    #dbg_value(ptr %56, !1217, !DIExpression(), !1314)
  tail call void @BtlCharApi_ShakeCamsNear(ptr noundef %56, float noundef 1.000000e+02, float noundef 1.000000e+03, float noundef 5.000000e+00, float noundef 5.000000e-01) #5, !dbg !1316
    #dbg_value(float 0x3FC9999980000000, !1218, !DIExpression(), !1317)
    #dbg_value(float 0x3FE9999980000000, !1220, !DIExpression(), !1317)
    #dbg_value(float 1.000000e+03, !1221, !DIExpression(), !1317)
    #dbg_value(float 1.000000e+02, !1222, !DIExpression(), !1317)
  %57 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #5, !dbg !1318
    #dbg_value(ptr %57, !1223, !DIExpression(), !1317)
  tail call void @BtlCharApi_RumbleNear(ptr noundef %57, float noundef 1.000000e+02, float noundef 1.000000e+03, float noundef 0x3FE9999980000000, float noundef 0x3FC9999980000000) #5, !dbg !1319
  br label %58, !dbg !1320

58:                                               ; preds = %54, %51
  %59 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 22) #5, !dbg !1321
  %60 = icmp eq i32 %59, 0, !dbg !1323
  br i1 %60, label %62, label %61, !dbg !1324

61:                                               ; preds = %58
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 230) #5, !dbg !1325
  br label %62, !dbg !1327

62:                                               ; preds = %61, %58
  %63 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 182) #5, !dbg !1328
  %64 = icmp eq i32 %63, 0, !dbg !1330
  br i1 %64, label %69, label %65, !dbg !1331

65:                                               ; preds = %62
  %66 = tail call i32 @BtlChar_IsDead(ptr noundef %0) #5, !dbg !1332
  %67 = icmp eq i32 %66, 0, !dbg !1335
  %68 = select i1 %67, i32 230, i32 217
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %68) #5, !dbg !1336
  br label %69, !dbg !1337

69:                                               ; preds = %65, %62
  %70 = tail call i32 @BtlChar_IsStage4Or27() #5, !dbg !1337
  %71 = icmp eq i32 %70, 0, !dbg !1339
  br i1 %71, label %84, label %72, !dbg !1340

72:                                               ; preds = %69
  %73 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 23) #5, !dbg !1341
  %74 = icmp eq i32 %73, 0, !dbg !1344
  br i1 %74, label %76, label %75, !dbg !1345

75:                                               ; preds = %72
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 230) #5, !dbg !1346
  br label %76, !dbg !1348

76:                                               ; preds = %75, %72
  %77 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 183) #5, !dbg !1349
  %78 = icmp eq i32 %77, 0, !dbg !1351
  br i1 %78, label %84, label %79, !dbg !1352

79:                                               ; preds = %76
  %80 = tail call i32 @BtlChar_IsDead(ptr noundef %0) #5, !dbg !1353
  %81 = icmp eq i32 %80, 0, !dbg !1356
  br i1 %81, label %83, label %82, !dbg !1357

82:                                               ; preds = %79
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 217) #5, !dbg !1358
  br label %84, !dbg !1360

83:                                               ; preds = %79
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 230) #5, !dbg !1361
  br label %84

84:                                               ; preds = %45, %24, %2, %69, %82, %83, %76
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #6, !dbg !1363
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #6, !dbg !1363
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #6, !dbg !1363
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #6, !dbg !1363
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #6, !dbg !1363
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6, !dbg !1363
  ret i32 undef, !dbg !1364
}

; Function Attrs: noimplicitfloat
declare !dbg !1365 dso_local i32 @BtlAct_IsAirMotion(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1366 dso_local i32 @BtlAct_GetPrev(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1367 dso_local void @BtlOpp_GetTargetPos(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1370 dso_local void @BtlOpp_GetPoseVec30(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1371 dso_local void @Vec4_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1374 dso_local float @BtlOpp_GetHeight(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1375 dso_local void @BtlCharApi_GetNodePos(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1378 dso_local void @Vec4_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1379 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1382 dso_local i32 @BtlMember_Damage(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1385 dso_local i32 @BtlChar_IsDead(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlActChange_SetFlags(ptr noundef %0) local_unnamed_addr #0 !dbg !1386 {
    #dbg_value(ptr %0, !1388, !DIExpression(), !1389)
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 293) #5, !dbg !1390
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 298) #5, !dbg !1391
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 66) #5, !dbg !1392
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 67) #5, !dbg !1393
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 68) #5, !dbg !1394
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 69) #5, !dbg !1395
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 70) #5, !dbg !1396
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 187) #5, !dbg !1397
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 63) #5, !dbg !1398
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 296) #5, !dbg !1399
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 27) #5, !dbg !1400
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 26) #5, !dbg !1401
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 310) #5, !dbg !1402
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 2416, !dbg !1403
  store i32 1, ptr %2, align 4, !dbg !1404
  ret void, !dbg !1405
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlActChange_PushBack(ptr noundef %0) local_unnamed_addr #0 !dbg !1406 {
    #dbg_value(ptr %0, !1408, !DIExpression(), !1414)
    #dbg_value(float 3.000000e+00, !1409, !DIExpression(), !1415)
    #dbg_value(float 0x3FD9999980000000, !1411, !DIExpression(), !1415)
  %2 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #5, !dbg !1416
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 20, !dbg !1417
  %4 = load float, ptr %3, align 4, !dbg !1417
  %5 = fadd float %4, 0x400921FB40000000, !dbg !1418
  %6 = tail call float @BtlUtil_WrapAngle(float noundef %5) #5, !dbg !1419
    #dbg_value(float %6, !1412, !DIExpression(), !1415)
    #dbg_value(ptr %0, !1413, !DIExpression(), !1415)
  tail call void @BtlAct_PushAngle(ptr noundef %0, float noundef %6, float noundef 0x3FD9999980000000, float noundef 3.000000e+00) #5, !dbg !1420
  ret void, !dbg !1421
}

; Function Attrs: noimplicitfloat
declare !dbg !1422 dso_local void @BtlAct_PushAngle(ptr noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlActSwitch_SaveEntryPlacement(ptr noundef %0) local_unnamed_addr #0 !dbg !1425 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !1440
    #dbg_assign(i1 poison, !1428, !DIExpression(), !1440, ptr %2, !DIExpression(), !1441)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !1442
    #dbg_assign(i1 poison, !1429, !DIExpression(), !1442, ptr %3, !DIExpression(), !1441)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !1443
    #dbg_assign(i1 poison, !1430, !DIExpression(), !1443, ptr %4, !DIExpression(), !1441)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !1444
    #dbg_assign(i1 poison, !1431, !DIExpression(), !1444, ptr %5, !DIExpression(), !1441)
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !1445
    #dbg_assign(i1 poison, !1432, !DIExpression(), !1445, ptr %6, !DIExpression(), !1441)
    #dbg_value(ptr %0, !1427, !DIExpression(), !1441)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #6, !dbg !1446
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #6, !dbg !1447
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #6, !dbg !1448
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #6, !dbg !1449
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #6, !dbg !1450
  %7 = load i32, ptr %0, align 4, !dbg !1451
  call void @BtlStage_GetStartPlace(i32 noundef %7, ptr noundef nonnull %2, ptr noundef nonnull %6, i32 noundef 0) #5, !dbg !1452
    #dbg_value(ptr %6, !1436, !DIExpression(), !1453)
    #dbg_value(ptr %3, !1438, !DIExpression(), !1453)
  %8 = call i32 @BtlOpp_GetPlayer(ptr noundef nonnull %0) #5, !dbg !1454
    #dbg_value(i32 %8, !1439, !DIExpression(), !1453)
  call void @BtlStage_GetStartPlace(i32 noundef %8, ptr noundef nonnull %3, ptr noundef nonnull %6, i32 noundef 0) #5, !dbg !1455
  %9 = call float @BtlStage_GetTop() #5, !dbg !1456
    #dbg_value(float %9, !1433, !DIExpression(), !1441)
  %10 = load float, ptr %2, align 4, !dbg !1457
  %11 = load float, ptr %3, align 4, !dbg !1458
  %12 = fsub float %10, %11, !dbg !1459
  store float %12, ptr %6, align 4, !dbg !1460, !DIAssignID !1461
    #dbg_assign(float %12, !1432, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1461, ptr %6, !DIExpression(), !1441)
  %13 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !1462
  %14 = load float, ptr %13, align 4, !dbg !1462
  %15 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !1463
  %16 = load float, ptr %15, align 4, !dbg !1463
  %17 = fsub float %14, %16, !dbg !1464
  %18 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !1465
  store float %17, ptr %18, align 4, !dbg !1466, !DIAssignID !1467
    #dbg_assign(float %17, !1432, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1467, ptr %18, !DIExpression(), !1441)
  %19 = call float @Mathf_Tan(float noundef 0x3FE6571820000000) #5, !dbg !1468
  %20 = fneg float %19, !dbg !1469
    #dbg_value(float %20, !1434, !DIExpression(), !1441)
  %21 = load float, ptr %6, align 4, !dbg !1470
  %22 = fmul float %21, %21, !dbg !1471
  %23 = load float, ptr %18, align 4, !dbg !1472
  %24 = fmul float %23, %23, !dbg !1473
  %25 = fadd float %22, %24, !dbg !1474
  %26 = call float @Port_sqrtf(float noundef %25) #5, !dbg !1475
  %27 = fmul float %26, %20, !dbg !1476
  %28 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !1477
  store float %27, ptr %28, align 4, !dbg !1478, !DIAssignID !1479
    #dbg_assign(float %27, !1432, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1479, ptr %28, !DIExpression(), !1441)
  %29 = call float @Vec3_Length(ptr noundef nonnull %6) #5, !dbg !1480
  %30 = fcmp olt float %29, 0x3F50624DC0000000, !dbg !1482
  br i1 %30, label %31, label %35, !dbg !1483

31:                                               ; preds = %1
  store float 0.000000e+00, ptr %6, align 4, !dbg !1484, !DIAssignID !1486
    #dbg_assign(float 0.000000e+00, !1432, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1486, ptr %6, !DIExpression(), !1441)
  %32 = call float @Mathf_Sin(float noundef 0x3FD6571820000000) #5, !dbg !1487
  %33 = fneg float %32, !dbg !1488
  store float %33, ptr %28, align 4, !dbg !1489, !DIAssignID !1490
    #dbg_assign(float %33, !1432, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1490, ptr %28, !DIExpression(), !1441)
  %34 = call float @Mathf_Cos(float noundef 0x3FD6571820000000) #5, !dbg !1491
  store float %34, ptr %18, align 4, !dbg !1492, !DIAssignID !1493
    #dbg_assign(float %34, !1432, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1493, ptr %18, !DIExpression(), !1441)
  br label %37, !dbg !1494

35:                                               ; preds = %1
  call void @Vec3_Normalize(ptr noundef nonnull %6, ptr noundef nonnull %6) #5, !dbg !1495
  %36 = load float, ptr %18, align 4, !dbg !1497
  br label %37

37:                                               ; preds = %35, %31
  %38 = phi float [ %36, %35 ], [ %34, %31 ], !dbg !1497
  %39 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !1498
  %40 = load float, ptr %39, align 4, !dbg !1498
  %41 = fsub float %9, %40, !dbg !1499
  %42 = load float, ptr %28, align 4, !dbg !1500
  %43 = fdiv float %41, %42, !dbg !1501
    #dbg_value(float %43, !1434, !DIExpression(), !1441)
  %44 = fcmp ogt float %43, 3.000000e+02, !dbg !1502
  %45 = select i1 %44, float 3.000000e+02, float %43, !dbg !1504
    #dbg_value(float %45, !1434, !DIExpression(), !1441)
  %46 = load float, ptr %2, align 4, !dbg !1505
  %47 = load float, ptr %6, align 4, !dbg !1506
  %48 = fmul float %47, %45, !dbg !1507
  %49 = fadd float %46, %48, !dbg !1508
  store float %49, ptr %4, align 4, !dbg !1509, !DIAssignID !1510
    #dbg_assign(float %49, !1430, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1510, ptr %4, !DIExpression(), !1441)
  %50 = fmul float %42, %45, !dbg !1511
  %51 = fadd float %40, %50, !dbg !1512
  %52 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !1513
  store float %51, ptr %52, align 4, !dbg !1514, !DIAssignID !1515
    #dbg_assign(float %51, !1430, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1515, ptr %52, !DIExpression(), !1441)
  %53 = load float, ptr %13, align 4, !dbg !1516
  %54 = fmul float %45, %38, !dbg !1517
  %55 = fadd float %53, %54, !dbg !1518
  %56 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !1519
  store float %55, ptr %56, align 4, !dbg !1520, !DIAssignID !1521
    #dbg_assign(float %55, !1430, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1521, ptr %56, !DIExpression(), !1441)
  store float 0.000000e+00, ptr %5, align 4, !dbg !1522, !DIAssignID !1523
    #dbg_assign(float 0.000000e+00, !1431, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1523, ptr %5, !DIExpression(), !1441)
  %57 = call float @Port_atan2f(float noundef %47, float noundef %38) #5, !dbg !1524
  %58 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !1525
  store float %57, ptr %58, align 4, !dbg !1526, !DIAssignID !1527
    #dbg_assign(float %57, !1431, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1527, ptr %58, !DIExpression(), !1441)
  %59 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !1528
  store float 0.000000e+00, ptr %59, align 4, !dbg !1529, !DIAssignID !1530
    #dbg_assign(float 0.000000e+00, !1431, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1530, ptr %59, !DIExpression(), !1441)
  %60 = call float @BtlStage_GetInnerRadius() #5, !dbg !1531
  %61 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1532
  %62 = load i32, ptr %61, align 4, !dbg !1532
  %63 = call float @BtlCharApi_GetRadius(i32 noundef %62) #5, !dbg !1533
  %64 = fsub float %60, %63, !dbg !1534
    #dbg_value(float %64, !1434, !DIExpression(), !1441)
  %65 = fmul float %49, %49, !dbg !1535
  %66 = fmul float %55, %55, !dbg !1536
  %67 = fadd float %65, %66, !dbg !1537
  %68 = call float @Port_sqrtf(float noundef %67) #5, !dbg !1538
    #dbg_value(float %68, !1435, !DIExpression(), !1441)
  %69 = fcmp olt float %64, %68, !dbg !1539
  br i1 %69, label %70, label %74, !dbg !1541

70:                                               ; preds = %37
  %71 = fdiv float %64, %68, !dbg !1542
    #dbg_value(float %71, !1434, !DIExpression(), !1441)
  %72 = fmul float %71, %49, !dbg !1544
  store float %72, ptr %4, align 4, !dbg !1545, !DIAssignID !1546
    #dbg_assign(float %72, !1430, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1546, ptr %4, !DIExpression(), !1441)
  %73 = fmul float %71, %55, !dbg !1547
  store float %73, ptr %56, align 4, !dbg !1548, !DIAssignID !1549
    #dbg_assign(float %73, !1430, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1549, ptr %56, !DIExpression(), !1441)
  br label %74, !dbg !1550

74:                                               ; preds = %70, %37
  call void @BtlChar_SetSavedPlacement(ptr noundef nonnull %0, ptr noundef nonnull %4, ptr noundef nonnull %5, ptr noundef nonnull %4, i32 noundef 0, i32 noundef 0) #5, !dbg !1551
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #6, !dbg !1552
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #6, !dbg !1552
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #6, !dbg !1552
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6, !dbg !1552
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #6, !dbg !1552
  ret void, !dbg !1553
}

; Function Attrs: noimplicitfloat
declare !dbg !1554 dso_local void @BtlStage_GetStartPlace(i32 noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1557 dso_local float @BtlStage_GetTop() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1558 dso_local float @Mathf_Tan(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1559 dso_local float @Port_sqrtf(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1562 dso_local float @Vec3_Length(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1563 dso_local float @Mathf_Sin(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1564 dso_local float @Mathf_Cos(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1565 dso_local void @Vec3_Normalize(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1566 dso_local float @Port_atan2f(float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1569 dso_local float @BtlCharApi_GetRadius(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1570 dso_local void @BtlChar_SetSavedPlacement(ptr noundef, ptr noundef, ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlActSwitch_SetLeaveCut(ptr noundef %0) local_unnamed_addr #0 !dbg !1573 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !1597
    #dbg_assign(i1 poison, !1576, !DIExpression(), !1597, ptr %2, !DIExpression(), !1598)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !1599
    #dbg_assign(i1 poison, !1577, !DIExpression(), !1599, ptr %3, !DIExpression(), !1598)
    #dbg_value(ptr %0, !1575, !DIExpression(), !1598)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #6, !dbg !1600
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #6, !dbg !1601
    #dbg_value(i32 0, !1578, !DIExpression(), !1598)
  %4 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #5, !dbg !1602
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !1603
    #dbg_value(ptr addrspace(271) %5, !1579, !DIExpression(), !1598)
    #dbg_value(i32 1, !1580, !DIExpression(), !1598)
  %6 = tail call float @BtlStage_GetBottom() #5, !dbg !1604
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !1606
  %8 = load float, ptr addrspace(271) %7, align 4, !dbg !1606
  %9 = fcmp olt float %6, %8, !dbg !1607
    #dbg_value(i1 %9, !1578, !DIExpression(DW_OP_not, DW_OP_constu, 18446744073709551615, DW_OP_xor, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1598)
    #dbg_value(i1 %9, !1580, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1598)
  %10 = tail call i32 @BtlAct_GetPrev(ptr noundef %0) #5, !dbg !1608
  %11 = icmp eq i32 %10, 235, !dbg !1610
  %12 = select i1 %11, i1 true, i1 %9, !dbg !1611
    #dbg_value(i32 poison, !1578, !DIExpression(), !1598)
    #dbg_value(i1 %12, !1580, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1598)
  br i1 %12, label %21, label %13, !dbg !1611

13:                                               ; preds = %1
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1612
  %15 = load i32, ptr %14, align 4, !dbg !1612
  %16 = tail call float @BtlCharApi_GetHeight(i32 noundef %15) #5, !dbg !1613
  %17 = fmul float %16, 5.000000e-01, !dbg !1614
    #dbg_value(float %17, !1581, !DIExpression(), !1615)
  %18 = load i32, ptr %14, align 4, !dbg !1616
  %19 = tail call float @BtlCharApi_GetHeight(i32 noundef %18) #5, !dbg !1617
  %20 = fmul float %19, 1.500000e+00, !dbg !1618
    #dbg_value(float %20, !1585, !DIExpression(), !1615)
    #dbg_value(float 0xBFD9999980000000, !1586, !DIExpression(), !1615)
    #dbg_value(float 0xBFECCCCCC0000000, !1587, !DIExpression(), !1615)
    #dbg_value(float 0x3FF921FB40000000, !1588, !DIExpression(), !1615)
    #dbg_value(float 0.000000e+00, !1589, !DIExpression(), !1615)
    #dbg_value(ptr @D_002EC2A0, !1590, !DIExpression(), !1615)
    #dbg_value(ptr @D_002EC2A0, !1591, !DIExpression(), !1615)
    #dbg_value(ptr @D_002EC2A0, !1592, !DIExpression(), !1615)
    #dbg_value(ptr @D_002EC2A0, !1593, !DIExpression(), !1615)
    #dbg_value(ptr @D_002EC2A0, !1594, !DIExpression(), !1615)
    #dbg_value(ptr @D_002EC2A0, !1595, !DIExpression(), !1615)
    #dbg_value(ptr %0, !1596, !DIExpression(), !1615)
  tail call void @ChrCam_SetCut(ptr noundef %0, ptr noundef nonnull @D_002EC2A0, ptr noundef nonnull @D_002EC2A0, ptr noundef nonnull @D_002EC2A0, ptr noundef nonnull @D_002EC2A0, ptr noundef nonnull @D_002EC2A0, ptr noundef nonnull @D_002EC2A0, i32 noundef 3, float noundef 0.000000e+00, float noundef 0x3FF921FB40000000, float noundef 0xBFECCCCCC0000000, float noundef 0xBFD9999980000000, float noundef %20, float noundef %17, i32 noundef 3, i32 noundef 3, i32 noundef 3, i32 noundef 60, i32 noundef 197) #5, !dbg !1619
  br label %25, !dbg !1620

21:                                               ; preds = %1
  call void @BtlStage_GetPlace(ptr noundef nonnull %2, ptr noundef nonnull %3) #5, !dbg !1621
  %22 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !1623
  %23 = load float, ptr %22, align 4, !dbg !1624
  %24 = fadd float %23, -5.000000e+00, !dbg !1625
  store float %24, ptr %22, align 4, !dbg !1626, !DIAssignID !1627
    #dbg_assign(float %24, !1576, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1627, ptr %22, !DIExpression(), !1598)
  call void @ChrCam_SetCut(ptr noundef %0, ptr noundef nonnull %2, ptr noundef nonnull @D_002EC2A0, ptr noundef nonnull %2, ptr noundef nonnull @D_002EC2A0, ptr noundef nonnull %2, ptr noundef nonnull @D_002EC2A0, i32 noundef -1, float noundef 0.000000e+00, float noundef 0xBFE921FB40000000, float noundef 0xBFC9999980000000, float noundef 0.000000e+00, float noundef 1.000000e+02, float noundef 0.000000e+00, i32 noundef -1, i32 noundef -1, i32 noundef -1, i32 noundef 60, i32 noundef 197) #5, !dbg !1628
  br label %25

25:                                               ; preds = %21, %13
  %26 = zext i1 %12 to i32, !dbg !1629
    #dbg_value(i32 %26, !1578, !DIExpression(), !1598)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6, !dbg !1630
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #6, !dbg !1630
  ret i32 %26, !dbg !1631
}

; Function Attrs: noimplicitfloat
declare !dbg !1632 dso_local float @BtlStage_GetBottom() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1633 dso_local void @ChrCam_SetCut(ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef, i32 noundef, float noundef, float noundef, float noundef, float noundef, float noundef, float noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1636 dso_local void @BtlStage_GetPlace(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlActSwitch_SetEnterCut(ptr noundef %0) local_unnamed_addr #0 !dbg !1637 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !1658
    #dbg_assign(i1 poison, !1640, !DIExpression(), !1658, ptr %2, !DIExpression(), !1659)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !1660
    #dbg_assign(i1 poison, !1641, !DIExpression(), !1660, ptr %3, !DIExpression(), !1659)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !1661
    #dbg_assign(i1 poison, !1642, !DIExpression(), !1661, ptr %4, !DIExpression(), !1659)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !1662
    #dbg_assign(i1 poison, !1643, !DIExpression(), !1662, ptr %5, !DIExpression(), !1659)
    #dbg_value(ptr %0, !1639, !DIExpression(), !1659)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #6, !dbg !1663
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #6, !dbg !1664
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #6, !dbg !1665
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #6, !dbg !1666
  %6 = load i32, ptr %0, align 4, !dbg !1667
  call void @BtlStage_GetStartPlace(i32 noundef %6, ptr noundef nonnull %2, ptr noundef nonnull %3, i32 noundef 0) #5, !dbg !1668
  %7 = load float, ptr %2, align 4, !dbg !1669
  store float %7, ptr %4, align 4, !dbg !1670, !DIAssignID !1671
    #dbg_assign(float %7, !1642, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1671, ptr %4, !DIExpression(), !1659)
  %8 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !1672
  %9 = load float, ptr %8, align 4, !dbg !1672
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1673
  %11 = load i32, ptr %10, align 4, !dbg !1673
  %12 = call float @BtlCharApi_GetHeight(i32 noundef %11) #5, !dbg !1674
  %13 = fmul float %12, 0x3FD3333320000000, !dbg !1675
  %14 = fsub float %9, %13, !dbg !1676
  %15 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !1677
  store float %14, ptr %15, align 4, !dbg !1678, !DIAssignID !1679
    #dbg_assign(float %14, !1642, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1679, ptr %15, !DIExpression(), !1659)
  %16 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !1680
  %17 = load float, ptr %16, align 4, !dbg !1681
  %18 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !1682
  store float %17, ptr %18, align 4, !dbg !1683, !DIAssignID !1684
    #dbg_assign(float %17, !1642, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1684, ptr %18, !DIExpression(), !1659)
  store float %7, ptr %5, align 4, !dbg !1685, !DIAssignID !1686
    #dbg_assign(float %7, !1643, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1686, ptr %5, !DIExpression(), !1659)
  %19 = load i32, ptr %10, align 4, !dbg !1687
  %20 = call float @BtlCharApi_GetHeight(i32 noundef %19) #5, !dbg !1688
  %21 = fmul float %20, 5.000000e-01, !dbg !1689
  %22 = fsub float %14, %21, !dbg !1690
  %23 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !1691
  store float %22, ptr %23, align 4, !dbg !1692, !DIAssignID !1693
    #dbg_assign(float %22, !1643, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1693, ptr %23, !DIExpression(), !1659)
  %24 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !1694
  store float %17, ptr %24, align 4, !dbg !1695, !DIAssignID !1696
    #dbg_assign(float %17, !1643, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1696, ptr %24, !DIExpression(), !1659)
    #dbg_value(float 0.000000e+00, !1644, !DIExpression(), !1697)
  %25 = load i32, ptr %10, align 4, !dbg !1698
  %26 = call float @BtlCharApi_GetHeight(i32 noundef %25) #5, !dbg !1699
  %27 = fadd float %26, 5.000000e+00, !dbg !1700
    #dbg_value(float %27, !1646, !DIExpression(), !1697)
    #dbg_value(float 0.000000e+00, !1647, !DIExpression(), !1697)
    #dbg_value(float 0.000000e+00, !1648, !DIExpression(), !1697)
    #dbg_value(float 0.000000e+00, !1649, !DIExpression(), !1697)
  %28 = call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #5, !dbg !1701
  %29 = getelementptr inbounds nuw i8, ptr %28, i64 148, !dbg !1702
  %30 = load float, ptr %29, align 4, !dbg !1702
  %31 = fadd float %30, 0x400921FB40000000, !dbg !1703
  %32 = call float @BtlUtil_WrapAngle(float noundef %31) #5, !dbg !1704
    #dbg_value(float %32, !1650, !DIExpression(), !1697)
    #dbg_value(ptr @D_002EC2A0, !1651, !DIExpression(), !1697)
    #dbg_value(ptr %5, !1652, !DIExpression(), !1697)
    #dbg_value(ptr @D_002EC2A0, !1653, !DIExpression(), !1697)
    #dbg_value(ptr %4, !1654, !DIExpression(), !1697)
    #dbg_value(ptr @D_002EC2A0, !1655, !DIExpression(), !1697)
    #dbg_value(ptr %4, !1656, !DIExpression(), !1697)
    #dbg_value(ptr %0, !1657, !DIExpression(), !1697)
  call void @ChrCam_SetCut(ptr noundef nonnull %0, ptr noundef nonnull %4, ptr noundef nonnull @D_002EC2A0, ptr noundef nonnull %4, ptr noundef nonnull @D_002EC2A0, ptr noundef nonnull %5, ptr noundef nonnull @D_002EC2A0, i32 noundef -1, float noundef %32, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef %27, float noundef 0.000000e+00, i32 noundef -1, i32 noundef -1, i32 noundef 17, i32 noundef 15, i32 noundef 197) #5, !dbg !1705
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #6, !dbg !1706
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #6, !dbg !1706
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6, !dbg !1706
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #6, !dbg !1706
  ret void, !dbg !1707
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlActChange_Finish(ptr noundef %0) local_unnamed_addr #0 !dbg !1708 {
    #dbg_value(ptr %0, !1710, !DIExpression(), !1716)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #5, !dbg !1717
  %2 = tail call i32 @BtlAct_CheckStoryForced(ptr noundef %0) #5, !dbg !1718
  %3 = icmp eq i32 %2, 0, !dbg !1719
  br i1 %3, label %6, label %4, !dbg !1720

4:                                                ; preds = %1
  %5 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #5, !dbg !1721
    #dbg_value(i32 %5, !1711, !DIExpression(), !1722)
    #dbg_value(ptr %0, !1715, !DIExpression(), !1722)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %5) #5, !dbg !1723
  br label %6, !dbg !1724

6:                                                ; preds = %4, %1
  ret void, !dbg !1725
}

; Function Attrs: noimplicitfloat
declare !dbg !1726 dso_local i32 @BtlAct_CheckStoryForced(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_TransformA(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1727 {
    #dbg_value(ptr %0, !1729, !DIExpression(), !1742)
    #dbg_value(i32 %1, !1730, !DIExpression(), !1742)
  %3 = tail call i32 @Port_DefuseStyle(ptr noundef %0, i32 noundef %1) #5, !dbg !1743
  %4 = icmp eq i32 %3, 0, !dbg !1746
  br i1 %4, label %72, label %5, !dbg !1747

5:                                                ; preds = %2
    #dbg_value(ptr %0, !1748, !DIExpression(), !1770)
    #dbg_value(i32 %1, !1751, !DIExpression(), !1770)
  switch i32 %1, label %150 [
    i32 0, label %6
    i32 1, label %15
    i32 2, label %139
    i32 3, label %148
  ], !dbg !1773

6:                                                ; preds = %5
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 31, float noundef 0.000000e+00) #5, !dbg !1774
  %7 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #5, !dbg !1775
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 152, !dbg !1776
  store float 0.000000e+00, ptr %8, align 4, !dbg !1777
  %9 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #5, !dbg !1778
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 156, !dbg !1779
  store float 0.000000e+00, ptr %10, align 4, !dbg !1780
    #dbg_value(float 0.000000e+00, !1752, !DIExpression(), !1781)
  %11 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #5, !dbg !1782
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 20, !dbg !1783
  %13 = load float, ptr %12, align 4, !dbg !1784
    #dbg_value(float %13, !1756, !DIExpression(), !1781)
    #dbg_value(ptr %0, !1757, !DIExpression(), !1781)
  tail call void @BtlMove_SetHeading(ptr noundef %0, float noundef %13, float noundef 0.000000e+00) #5, !dbg !1785
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !1786
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 41) #5, !dbg !1787
  tail call void @ChrCam_RequestCut(ptr noundef %0, i32 noundef 1, i32 noundef 1) #5, !dbg !1788
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 217) #5, !dbg !1789
  tail call void @BtlChar_SavePlacement(ptr noundef %0) #5, !dbg !1790
  tail call void @BtlChar_ResetLook(ptr noundef %0) #5, !dbg !1791
  %14 = load i32, ptr %0, align 4, !dbg !1792
  tail call void @BtlEvent_Raise(i32 noundef %14, i32 noundef 32) #5, !dbg !1793
  br label %150, !dbg !1794

15:                                               ; preds = %5
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 2404, !dbg !1795
  %17 = load i32, ptr %16, align 4, !dbg !1795
  %18 = icmp eq i32 %17, 1, !dbg !1797
  br i1 %18, label %19, label %33, !dbg !1798

19:                                               ; preds = %15
  tail call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef 49) #5, !dbg !1799
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 0) #5, !dbg !1801
  %20 = load i32, ptr %0, align 4, !dbg !1802
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 4816, !dbg !1803
  %22 = load i32, ptr %21, align 4, !dbg !1803
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 4820, !dbg !1804
  %24 = load i32, ptr %23, align 4, !dbg !1804
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 4832, !dbg !1805
  %26 = load i32, ptr %25, align 4, !dbg !1805
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 4836, !dbg !1806
  %28 = load i32, ptr %27, align 4, !dbg !1806
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 4840, !dbg !1807
  %30 = load i32, ptr %29, align 4, !dbg !1807
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 4844, !dbg !1808
  %32 = load i32, ptr %31, align 4, !dbg !1808
  tail call void @BtlChange_RequestChara(i32 noundef %20, i32 noundef %22, i32 noundef %24, i32 noundef %26, i32 noundef %28, i32 noundef %30, i32 noundef %32) #5, !dbg !1809
  br label %33, !dbg !1810

33:                                               ; preds = %19, %15
  %34 = tail call i32 @BtlAnim_GetId(ptr noundef nonnull %0) #5, !dbg !1811
  switch i32 %34, label %71 [
    i32 31, label %35
    i32 32, label %37
    i32 177, label %55
    i32 180, label %55
  ], !dbg !1812

35:                                               ; preds = %33
  %36 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef nonnull %0, i32 noundef 32, float noundef 0.000000e+00, i32 noundef 0) #5, !dbg !1813
  br label %71, !dbg !1814

37:                                               ; preds = %33
  %38 = tail call i32 @BtlAnim_Advance(ptr noundef nonnull %0, i32 noundef 0) #5, !dbg !1815
  %39 = icmp eq i32 %38, 0, !dbg !1816
  br i1 %39, label %71, label %40, !dbg !1817

40:                                               ; preds = %37
  %41 = load i32, ptr %0, align 4, !dbg !1818
  %42 = tail call i32 @BtlChange_IsLoadedFor(i32 noundef %41) #5, !dbg !1819
  %43 = icmp eq i32 %42, 0, !dbg !1820
  br i1 %43, label %71, label %44, !dbg !1821

44:                                               ; preds = %40
  %45 = tail call i32 @Port_DefuseReady(ptr noundef nonnull %0) #5, !dbg !1822
  %46 = icmp eq i32 %45, 0, !dbg !1823
  br i1 %46, label %71, label %47, !dbg !1824

47:                                               ; preds = %44
  tail call void @Port_DefuseHoldCamera(ptr noundef nonnull %0) #5, !dbg !1825
    #dbg_value(float 0.000000e+00, !1758, !DIExpression(), !1826)
  %48 = tail call i32 @BtlAct_IsAirMotion(ptr noundef nonnull %0, i32 noundef 1) #5, !dbg !1827
  %49 = icmp eq i32 %48, 0, !dbg !1827
  %50 = select i1 %49, i32 180, i32 177, !dbg !1828
    #dbg_value(i32 %50, !1765, !DIExpression(), !1826)
    #dbg_value(ptr %0, !1766, !DIExpression(), !1826)
  tail call void @BtlAnim_Request(ptr noundef nonnull %0, i32 noundef %50, float noundef 0.000000e+00) #5, !dbg !1829
  %51 = getelementptr inbounds nuw i8, ptr %0, i64 4824, !dbg !1830
  %52 = load i32, ptr %51, align 4, !dbg !1830
  %53 = tail call i32 @Port_EggTransformPay(ptr noundef nonnull %0, i32 noundef %52) #5, !dbg !1831
    #dbg_value(i32 %53, !1767, !DIExpression(), !1832)
    #dbg_value(ptr %0, !1769, !DIExpression(), !1832)
  tail call void @BtlMember_SubBlast(ptr noundef nonnull %0, i32 noundef %53) #5, !dbg !1833
  %54 = load i32, ptr %0, align 4, !dbg !1834
  tail call void @BtlChange_SetReady(i32 noundef %54) #5, !dbg !1835
  br label %71, !dbg !1836

55:                                               ; preds = %33, %33
  %56 = tail call i32 @BtlAnim_IsNew(ptr noundef nonnull %0) #5, !dbg !1837
  %57 = icmp eq i32 %56, 0, !dbg !1839
  br i1 %57, label %61, label %58, !dbg !1840

58:                                               ; preds = %55
  %59 = load i32, ptr %0, align 4, !dbg !1841
  tail call void @BtlChange_SetDone(i32 noundef %59) #5, !dbg !1843
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 245) #5, !dbg !1844
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 85) #5, !dbg !1845
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 1) #5, !dbg !1846
  tail call void @BtlChar_PlayVoice(ptr noundef nonnull %0, i32 noundef 1) #5, !dbg !1847
  %60 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !1848
  store i32 1, ptr %60, align 4, !dbg !1849
  br label %61, !dbg !1850

61:                                               ; preds = %58, %55
  %62 = tail call i32 @BtlAnim_WasNew(ptr noundef nonnull %0) #5, !dbg !1851
  %63 = icmp eq i32 %62, 0, !dbg !1853
  br i1 %63, label %65, label %64, !dbg !1854

64:                                               ; preds = %61
  tail call void @ChrCam_AddShake(ptr noundef nonnull %0, float noundef 5.000000e+00, float noundef 0x3FD9999980000000) #5, !dbg !1855
  tail call void @BtlChar_Vibrate(ptr noundef nonnull %0, float noundef 1.000000e+00, float noundef 5.000000e-01) #5, !dbg !1857
  br label %65, !dbg !1858

65:                                               ; preds = %64, %61
  %66 = tail call i32 @BtlAnim_Advance(ptr noundef nonnull %0, i32 noundef 0) #5, !dbg !1859
  %67 = icmp eq i32 %66, 0, !dbg !1861
  br i1 %67, label %71, label %68, !dbg !1862

68:                                               ; preds = %65
  %69 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !1863
  store i32 1, ptr %69, align 4, !dbg !1865
  %70 = load i32, ptr %0, align 4, !dbg !1866
  tail call void @BtlEvent_Raise(i32 noundef %70, i32 noundef 90) #5, !dbg !1867
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 2) #5, !dbg !1868
  br label %71, !dbg !1869

71:                                               ; preds = %68, %65, %47, %44, %40, %37, %35, %33
  tail call void @BtlMove_Step(ptr noundef nonnull %0, i32 noundef 6, i32 noundef 6, i32 noundef 7, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #5, !dbg !1870
  tail call void @BtlMove_BrakeVertical(ptr noundef nonnull %0) #5, !dbg !1871
  tail call void @BtlActChange_SetFlags(ptr noundef nonnull %0) #7, !dbg !1872
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 16) #5, !dbg !1873
  br label %150, !dbg !1874

72:                                               ; preds = %2
  switch i32 %1, label %150 [
    i32 0, label %73
    i32 1, label %81
    i32 2, label %139
    i32 3, label %148
  ], !dbg !1875

73:                                               ; preds = %72
  %74 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #5, !dbg !1877
  %75 = addrspacecast ptr %74 to ptr addrspace(271), !dbg !1879
    #dbg_value(ptr addrspace(271) %75, !1731, !DIExpression(), !1742)
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 375, float noundef 0.000000e+00) #5, !dbg !1880
  tail call void @BtlAnim_PlaySub(ptr noundef %0, i32 noundef 376) #5, !dbg !1881
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 152, !dbg !1882
  store float 0.000000e+00, ptr addrspace(271) %76, align 4, !dbg !1883
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 156, !dbg !1884
  store float 0.000000e+00, ptr addrspace(271) %77, align 4, !dbg !1885
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 20, !dbg !1886
  %79 = load float, ptr addrspace(271) %78, align 4, !dbg !1886
  tail call void @BtlMove_SetHeading(ptr noundef %0, float noundef %79, float noundef 0.000000e+00) #5, !dbg !1887
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !1888
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 41) #5, !dbg !1889
  tail call void @ChrCam_RequestCut(ptr noundef %0, i32 noundef 0, i32 noundef 4) #5, !dbg !1890
  tail call void @BtlChar_SavePlacement(ptr noundef %0) #5, !dbg !1891
  tail call void @BtlChar_ResetLook(ptr noundef %0) #5, !dbg !1892
  %80 = load i32, ptr %0, align 4, !dbg !1893
  tail call void @BtlEvent_Raise(i32 noundef %80, i32 noundef 32) #5, !dbg !1894
  br label %150, !dbg !1895

81:                                               ; preds = %72
    #dbg_value(i32 0, !1732, !DIExpression(), !1742)
  %82 = getelementptr inbounds nuw i8, ptr %0, i64 2404, !dbg !1896
  %83 = load i32, ptr %82, align 4, !dbg !1896
  %84 = icmp eq i32 %83, 1, !dbg !1898
  br i1 %84, label %85, label %99, !dbg !1899

85:                                               ; preds = %81
  tail call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef 84) #5, !dbg !1900
  tail call void @BtlChar_PlayVoice(ptr noundef nonnull %0, i32 noundef 14) #5, !dbg !1902
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 0) #5, !dbg !1903
  %86 = load i32, ptr %0, align 4, !dbg !1904
  %87 = getelementptr inbounds nuw i8, ptr %0, i64 4816, !dbg !1905
  %88 = load i32, ptr %87, align 4, !dbg !1905
  %89 = getelementptr inbounds nuw i8, ptr %0, i64 4820, !dbg !1906
  %90 = load i32, ptr %89, align 4, !dbg !1906
  %91 = getelementptr inbounds nuw i8, ptr %0, i64 4832, !dbg !1907
  %92 = load i32, ptr %91, align 4, !dbg !1907
  %93 = getelementptr inbounds nuw i8, ptr %0, i64 4836, !dbg !1908
  %94 = load i32, ptr %93, align 4, !dbg !1908
  %95 = getelementptr inbounds nuw i8, ptr %0, i64 4840, !dbg !1909
  %96 = load i32, ptr %95, align 4, !dbg !1909
  %97 = getelementptr inbounds nuw i8, ptr %0, i64 4844, !dbg !1910
  %98 = load i32, ptr %97, align 4, !dbg !1910
  tail call void @BtlChange_RequestChara(i32 noundef %86, i32 noundef %88, i32 noundef %90, i32 noundef %92, i32 noundef %94, i32 noundef %96, i32 noundef %98) #5, !dbg !1911
  br label %99, !dbg !1912

99:                                               ; preds = %85, %81
  %100 = tail call i32 @BtlAnim_GetId(ptr noundef nonnull %0) #5, !dbg !1913
  switch i32 %100, label %138 [
    i32 375, label %101
    i32 376, label %106
    i32 377, label %115
  ], !dbg !1914

101:                                              ; preds = %99
  %102 = tail call i32 @BtlAnim_Advance(ptr noundef nonnull %0, i32 noundef 0) #5, !dbg !1915
  %103 = icmp eq i32 %102, 0, !dbg !1917
  br i1 %103, label %105, label %104, !dbg !1918

104:                                              ; preds = %101
  tail call void @BtlAnim_RequestSubToMain(ptr noundef nonnull %0) #5, !dbg !1919
  br label %105, !dbg !1921

105:                                              ; preds = %104, %101
  tail call void @BtlActChange_PushBack(ptr noundef nonnull %0) #7, !dbg !1922
    #dbg_value(i32 1, !1732, !DIExpression(), !1742)
  br label %134, !dbg !1923

106:                                              ; preds = %99
  tail call void @BtlAnim_AdvanceLoop(ptr noundef nonnull %0, i32 noundef 0) #5, !dbg !1924
    #dbg_value(i32 1, !1732, !DIExpression(), !1742)
  tail call void @BtlActChange_PushBack(ptr noundef nonnull %0) #7, !dbg !1925
  %107 = load i32, ptr %0, align 4, !dbg !1926
  %108 = tail call i32 @BtlChange_IsLoadedFor(i32 noundef %107) #5, !dbg !1927
  %109 = icmp eq i32 %108, 0, !dbg !1928
  br i1 %109, label %134, label %110, !dbg !1929

110:                                              ; preds = %106
  tail call void @BtlAnim_Request(ptr noundef nonnull %0, i32 noundef 377, float noundef 0.000000e+00) #5, !dbg !1930
  %111 = getelementptr inbounds nuw i8, ptr %0, i64 4824, !dbg !1931
  %112 = load i32, ptr %111, align 4, !dbg !1931
  %113 = tail call i32 @Port_EggTransformPay(ptr noundef nonnull %0, i32 noundef %112) #5, !dbg !1932
    #dbg_value(i32 %113, !1733, !DIExpression(), !1933)
    #dbg_value(ptr %0, !1740, !DIExpression(), !1933)
  tail call void @BtlMember_SubBlast(ptr noundef nonnull %0, i32 noundef %113) #5, !dbg !1934
  %114 = load i32, ptr %0, align 4, !dbg !1935
  tail call void @BtlChange_SetReady(i32 noundef %114) #5, !dbg !1936
  br label %134, !dbg !1937

115:                                              ; preds = %99
  %116 = tail call i32 @BtlAnim_IsNew(ptr noundef nonnull %0) #5, !dbg !1938
  %117 = icmp eq i32 %116, 0, !dbg !1940
  br i1 %117, label %124, label %118, !dbg !1941

118:                                              ; preds = %115
  %119 = load i32, ptr %0, align 4, !dbg !1942
  tail call void @BtlChange_SetDone(i32 noundef %119) #5, !dbg !1944
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 245) #5, !dbg !1945
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 85) #5, !dbg !1946
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 1) #5, !dbg !1947
  tail call void @BtlChar_PlayVoice(ptr noundef nonnull %0, i32 noundef 34) #5, !dbg !1948
  tail call void @ChrCam_RequestCut(ptr noundef nonnull %0, i32 noundef 0, i32 noundef 6) #5, !dbg !1949
  %120 = tail call i32 @BtlParam_GetFlags(ptr noundef nonnull %0) #5, !dbg !1950
  %121 = and i32 %120, 262144, !dbg !1952
  %122 = icmp eq i32 %121, 0, !dbg !1953
  %123 = select i1 %122, i32 83, i32 76
  tail call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef %123) #5, !dbg !1954
  br label %124, !dbg !1955

124:                                              ; preds = %118, %115
  %125 = tail call i32 @BtlAnim_WasNew(ptr noundef nonnull %0) #5, !dbg !1955
  %126 = icmp eq i32 %125, 0, !dbg !1957
  br i1 %126, label %128, label %127, !dbg !1958

127:                                              ; preds = %124
  tail call void @ChrCam_AddShake(ptr noundef nonnull %0, float noundef 5.000000e+00, float noundef 0x3FD9999980000000) #5, !dbg !1959
  tail call void @BtlChar_Vibrate(ptr noundef nonnull %0, float noundef 1.000000e+00, float noundef 5.000000e-01) #5, !dbg !1961
  br label %128, !dbg !1962

128:                                              ; preds = %127, %124
  %129 = tail call i32 @BtlAnim_Advance(ptr noundef nonnull %0, i32 noundef 0) #5, !dbg !1963
  %130 = icmp eq i32 %129, 0, !dbg !1965
  br i1 %130, label %138, label %131, !dbg !1966

131:                                              ; preds = %128
  %132 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !1967
  store i32 1, ptr %132, align 4, !dbg !1969
  %133 = load i32, ptr %0, align 4, !dbg !1970
  tail call void @BtlEvent_Raise(i32 noundef %133, i32 noundef 90) #5, !dbg !1971
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 2) #5, !dbg !1972
  br label %138, !dbg !1973

134:                                              ; preds = %106, %110, %105
    #dbg_value(i32 poison, !1732, !DIExpression(), !1742)
  tail call void @BtlMove_Step(ptr noundef nonnull %0, i32 noundef 6, i32 noundef 6, i32 noundef 7, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #5, !dbg !1974
  tail call void @BtlMove_BrakeVertical(ptr noundef nonnull %0) #5, !dbg !1975
  tail call void @BtlActChange_SetFlags(ptr noundef nonnull %0) #7, !dbg !1976
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 16) #5, !dbg !1977
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 20) #5, !dbg !1978
  %135 = tail call i32 @ChrCam_IsCutActive(ptr noundef nonnull %0) #5, !dbg !1979
  %136 = icmp eq i32 %135, 0, !dbg !1981
  br i1 %136, label %137, label %150, !dbg !1982

137:                                              ; preds = %134
  tail call void @ChrCam_RequestCut(ptr noundef nonnull %0, i32 noundef 0, i32 noundef 5) #5, !dbg !1983
  br label %150, !dbg !1985

138:                                              ; preds = %128, %131, %99
    #dbg_value(i32 poison, !1732, !DIExpression(), !1742)
  tail call void @BtlMove_Step(ptr noundef nonnull %0, i32 noundef 6, i32 noundef 6, i32 noundef 7, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #5, !dbg !1974
  tail call void @BtlMove_BrakeVertical(ptr noundef nonnull %0) #5, !dbg !1975
  tail call void @BtlActChange_SetFlags(ptr noundef nonnull %0) #7, !dbg !1976
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 16) #5, !dbg !1977
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 20) #5, !dbg !1978
  br label %150, !dbg !1986

139:                                              ; preds = %5, %72
  %140 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !1987
  %141 = load i32, ptr %140, align 4, !dbg !1987
  %142 = icmp eq i32 %141, 0, !dbg !1989
  br i1 %142, label %150, label %143, !dbg !1990

143:                                              ; preds = %139
    #dbg_value(ptr %0, !1710, !DIExpression(), !1991)
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef 11) #5, !dbg !1994
  %144 = tail call i32 @BtlAct_CheckStoryForced(ptr noundef nonnull %0) #5, !dbg !1995
  %145 = icmp eq i32 %144, 0, !dbg !1996
  br i1 %145, label %150, label %146, !dbg !1997

146:                                              ; preds = %143
  %147 = tail call i32 @BtlAct_GetQueued(ptr noundef nonnull %0) #5, !dbg !1998
    #dbg_value(i32 %147, !1711, !DIExpression(), !1999)
    #dbg_value(ptr %0, !1715, !DIExpression(), !1999)
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef %147) #5, !dbg !2000
  br label %150, !dbg !2001

148:                                              ; preds = %5, %72
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 55) #5, !dbg !2002
  %149 = load i32, ptr %0, align 4, !dbg !2005
  tail call void @BtlEvent_Raise(i32 noundef %149, i32 noundef 77) #5, !dbg !2006
  tail call void @BtlChar_AddStageTimer(float noundef 2.000000e+00) #5, !dbg !2007
  br label %150, !dbg !2008

150:                                              ; preds = %5, %134, %137, %138, %6, %71, %139, %143, %146, %73, %72, %148
  ret i32 undef, !dbg !2009
}

; Function Attrs: noimplicitfloat
declare !dbg !2010 dso_local i32 @Port_DefuseStyle(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2011 dso_local void @BtlAnim_PlaySub(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2012 dso_local void @BtlChar_SavePlacement(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2013 dso_local void @BtlChar_ResetLook(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2014 dso_local void @BtlEvent_Raise(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2017 dso_local void @BtlChange_RequestChara(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2020 dso_local void @BtlAnim_RequestSubToMain(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2021 dso_local i32 @BtlChange_IsLoadedFor(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2022 dso_local i32 @Port_EggTransformPay(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2026 dso_local void @BtlMember_SubBlast(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2027 dso_local void @BtlChange_SetReady(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2030 dso_local void @BtlChange_SetDone(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2031 dso_local i32 @BtlAnim_WasNew(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2032 dso_local void @ChrCam_AddShake(ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2033 dso_local void @BtlChar_AddStageTimer(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_TransformB(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2036 {
    #dbg_value(ptr %0, !2038, !DIExpression(), !2049)
    #dbg_value(i32 %1, !2039, !DIExpression(), !2049)
  switch i32 %1, label %66 [
    i32 0, label %3
    i32 1, label %24
    i32 2, label %55
    i32 3, label %64
  ], !dbg !2050

3:                                                ; preds = %2
  %4 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #5, !dbg !2052
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !2054
    #dbg_value(ptr addrspace(271) %5, !2040, !DIExpression(), !2049)
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 399, float noundef 0.000000e+00) #5, !dbg !2055
  tail call void @BtlAnim_PlaySub(ptr noundef %0, i32 noundef 400) #5, !dbg !2056
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 152, !dbg !2057
  store float 0.000000e+00, ptr addrspace(271) %6, align 4, !dbg !2058
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 156, !dbg !2059
  store float 0.000000e+00, ptr addrspace(271) %7, align 4, !dbg !2060
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 20, !dbg !2061
  %9 = load float, ptr addrspace(271) %8, align 4, !dbg !2061
  tail call void @BtlMove_SetHeading(ptr noundef %0, float noundef %9, float noundef 0.000000e+00) #5, !dbg !2062
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !2063
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 41) #5, !dbg !2064
  tail call void @ChrCam_RequestCut(ptr noundef %0, i32 noundef 1, i32 noundef 0) #5, !dbg !2065
  tail call void @BtlChar_SavePlacement(ptr noundef %0) #5, !dbg !2066
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 84) #5, !dbg !2067
  %10 = load i32, ptr %0, align 4, !dbg !2068
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 4816, !dbg !2069
  %12 = load i32, ptr %11, align 4, !dbg !2069
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 4820, !dbg !2070
  %14 = load i32, ptr %13, align 4, !dbg !2070
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 4832, !dbg !2071
  %16 = load i32, ptr %15, align 4, !dbg !2071
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 4836, !dbg !2072
  %18 = load i32, ptr %17, align 4, !dbg !2072
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 4840, !dbg !2073
  %20 = load i32, ptr %19, align 4, !dbg !2073
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 4844, !dbg !2074
  %22 = load i32, ptr %21, align 4, !dbg !2074
  tail call void @BtlChange_RequestChara(i32 noundef %10, i32 noundef %12, i32 noundef %14, i32 noundef %16, i32 noundef %18, i32 noundef %20, i32 noundef %22) #5, !dbg !2075
  tail call void @BtlChar_ResetLook(ptr noundef nonnull %0) #5, !dbg !2076
  %23 = load i32, ptr %0, align 4, !dbg !2077
  tail call void @BtlEvent_Raise(i32 noundef %23, i32 noundef 32) #5, !dbg !2078
  br label %66, !dbg !2079

24:                                               ; preds = %2
  %25 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !2080
  switch i32 %25, label %54 [
    i32 399, label %26
    i32 400, label %30
    i32 401, label %39
  ], !dbg !2081

26:                                               ; preds = %24
  %27 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #5, !dbg !2082
  %28 = icmp eq i32 %27, 0, !dbg !2084
  br i1 %28, label %54, label %29, !dbg !2085

29:                                               ; preds = %26
  tail call void @BtlAnim_RequestSubToMain(ptr noundef %0) #5, !dbg !2086
  br label %54, !dbg !2088

30:                                               ; preds = %24
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #5, !dbg !2089
  %31 = load i32, ptr %0, align 4, !dbg !2090
  %32 = tail call i32 @BtlChange_IsLoadedFor(i32 noundef %31) #5, !dbg !2091
  %33 = icmp eq i32 %32, 0, !dbg !2092
  br i1 %33, label %54, label %34, !dbg !2093

34:                                               ; preds = %30
  tail call void @BtlAnim_Request(ptr noundef nonnull %0, i32 noundef 401, float noundef 0.000000e+00) #5, !dbg !2094
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 4824, !dbg !2095
  %36 = load i32, ptr %35, align 4, !dbg !2095
  %37 = tail call i32 @Port_EggTransformPay(ptr noundef nonnull %0, i32 noundef %36) #5, !dbg !2096
    #dbg_value(i32 %37, !2041, !DIExpression(), !2097)
    #dbg_value(ptr %0, !2048, !DIExpression(), !2097)
  tail call void @BtlMember_SubBlast(ptr noundef nonnull %0, i32 noundef %37) #5, !dbg !2098
  %38 = load i32, ptr %0, align 4, !dbg !2099
  tail call void @BtlChange_SetReady(i32 noundef %38) #5, !dbg !2100
  br label %54, !dbg !2101

39:                                               ; preds = %24
  %40 = tail call i32 @BtlAnim_IsNew(ptr noundef %0) #5, !dbg !2102
  %41 = icmp eq i32 %40, 0, !dbg !2104
  br i1 %41, label %44, label %42, !dbg !2105

42:                                               ; preds = %39
  %43 = load i32, ptr %0, align 4, !dbg !2106
  tail call void @BtlChange_SetDone(i32 noundef %43) #5, !dbg !2108
  tail call void @BtlCharSnd_PlayStream(ptr noundef nonnull %0, i32 noundef 36148) #5, !dbg !2109
  tail call void @BtlChar_PlayVoice(ptr noundef nonnull %0, i32 noundef 34) #5, !dbg !2110
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 245) #5, !dbg !2111
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 85) #5, !dbg !2112
  br label %44, !dbg !2113

44:                                               ; preds = %42, %39
  %45 = tail call float @BtlAnim_GetFrame(ptr noundef %0) #5, !dbg !2114
  %46 = fcmp olt float %45, 3.000000e+00, !dbg !2116
  br i1 %46, label %47, label %48, !dbg !2117

47:                                               ; preds = %44
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 3) #5, !dbg !2118
  br label %48, !dbg !2120

48:                                               ; preds = %47, %44
  %49 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #5, !dbg !2121
  %50 = icmp eq i32 %49, 0, !dbg !2123
  br i1 %50, label %54, label %51, !dbg !2124

51:                                               ; preds = %48
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !2125
  store i32 1, ptr %52, align 4, !dbg !2127
  %53 = load i32, ptr %0, align 4, !dbg !2128
  tail call void @BtlEvent_Raise(i32 noundef %53, i32 noundef 90) #5, !dbg !2129
  br label %54, !dbg !2130

54:                                               ; preds = %48, %51, %30, %34, %26, %29, %24
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 6, i32 noundef 7, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #5, !dbg !2131
  tail call void @BtlMove_BrakeVertical(ptr noundef %0) #5, !dbg !2132
  tail call void @BtlActChange_SetFlags(ptr noundef %0) #7, !dbg !2133
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 20) #5, !dbg !2134
  br label %66, !dbg !2135

55:                                               ; preds = %2
  %56 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !2137
  %57 = load i32, ptr %56, align 4, !dbg !2137
  %58 = icmp eq i32 %57, 0, !dbg !2138
  br i1 %58, label %66, label %59, !dbg !2139

59:                                               ; preds = %55
    #dbg_value(ptr %0, !1710, !DIExpression(), !2140)
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef 11) #5, !dbg !2143
  %60 = tail call i32 @BtlAct_CheckStoryForced(ptr noundef nonnull %0) #5, !dbg !2144
  %61 = icmp eq i32 %60, 0, !dbg !2145
  br i1 %61, label %66, label %62, !dbg !2146

62:                                               ; preds = %59
  %63 = tail call i32 @BtlAct_GetQueued(ptr noundef nonnull %0) #5, !dbg !2147
    #dbg_value(i32 %63, !1711, !DIExpression(), !2148)
    #dbg_value(ptr %0, !1715, !DIExpression(), !2148)
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef %63) #5, !dbg !2149
  br label %66, !dbg !2150

64:                                               ; preds = %2
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 55) #5, !dbg !2151
  %65 = load i32, ptr %0, align 4, !dbg !2154
  tail call void @BtlEvent_Raise(i32 noundef %65, i32 noundef 77) #5, !dbg !2155
  br label %66, !dbg !2156

66:                                               ; preds = %55, %59, %62, %54, %3, %2, %64
  ret i32 undef, !dbg !2157
}

; Function Attrs: noimplicitfloat
declare !dbg !2158 dso_local void @BtlCharSnd_PlayStream(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2159 dso_local float @BtlAnim_GetFrame(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_TransformC(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2160 {
    #dbg_value(ptr %0, !2162, !DIExpression(), !2180)
    #dbg_value(i32 %1, !2163, !DIExpression(), !2180)
  switch i32 %1, label %84 [
    i32 0, label %3
    i32 1, label %12
    i32 2, label %66
    i32 3, label %75
  ], !dbg !2181

3:                                                ; preds = %2
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 375, float noundef 0.000000e+00) #5, !dbg !2182
  %4 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #5, !dbg !2183
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 152, !dbg !2184
  store float 0.000000e+00, ptr %5, align 4, !dbg !2185
  %6 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #5, !dbg !2186
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 156, !dbg !2187
  store float 0.000000e+00, ptr %7, align 4, !dbg !2188
    #dbg_value(float 0.000000e+00, !2164, !DIExpression(), !2189)
  %8 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #5, !dbg !2190
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 20, !dbg !2191
  %10 = load float, ptr %9, align 4, !dbg !2192
    #dbg_value(float %10, !2168, !DIExpression(), !2189)
    #dbg_value(ptr %0, !2169, !DIExpression(), !2189)
  tail call void @BtlMove_SetHeading(ptr noundef %0, float noundef %10, float noundef 0.000000e+00) #5, !dbg !2193
  tail call void @BtlChar_SavePlacement(ptr noundef %0) #5, !dbg !2194
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 244) #5, !dbg !2195
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 215) #5, !dbg !2196
  tail call void @BtlChar_ResetLook(ptr noundef %0) #5, !dbg !2197
  %11 = load i32, ptr %0, align 4, !dbg !2198
  tail call void @BtlEvent_Raise(i32 noundef %11, i32 noundef 32) #5, !dbg !2199
  br label %84, !dbg !2200

12:                                               ; preds = %2
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 2404, !dbg !2201
  %14 = load i32, ptr %13, align 4, !dbg !2201
  %15 = icmp eq i32 %14, 1, !dbg !2203
  br i1 %15, label %16, label %30, !dbg !2204

16:                                               ; preds = %12
  tail call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef 84) #5, !dbg !2205
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 0) #5, !dbg !2207
  %17 = load i32, ptr %0, align 4, !dbg !2208
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 4816, !dbg !2209
  %19 = load i32, ptr %18, align 4, !dbg !2209
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 4820, !dbg !2210
  %21 = load i32, ptr %20, align 4, !dbg !2210
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 4832, !dbg !2211
  %23 = load i32, ptr %22, align 4, !dbg !2211
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 4836, !dbg !2212
  %25 = load i32, ptr %24, align 4, !dbg !2212
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 4840, !dbg !2213
  %27 = load i32, ptr %26, align 4, !dbg !2213
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 4844, !dbg !2214
  %29 = load i32, ptr %28, align 4, !dbg !2214
  tail call void @BtlChange_RequestChara(i32 noundef %17, i32 noundef %19, i32 noundef %21, i32 noundef %23, i32 noundef %25, i32 noundef %27, i32 noundef %29) #5, !dbg !2215
  br label %30, !dbg !2216

30:                                               ; preds = %16, %12
  %31 = tail call i32 @BtlAnim_GetId(ptr noundef nonnull %0) #5, !dbg !2217
  switch i32 %31, label %56 [
    i32 375, label %32
    i32 377, label %45
  ], !dbg !2218

32:                                               ; preds = %30
  %33 = tail call i32 @BtlAnim_Advance(ptr noundef nonnull %0, i32 noundef 0) #5, !dbg !2219
  %34 = icmp eq i32 %33, 0, !dbg !2220
  br i1 %34, label %44, label %35, !dbg !2221

35:                                               ; preds = %32
  %36 = load i32, ptr %0, align 4, !dbg !2222
  %37 = tail call i32 @BtlChange_IsLoadedFor(i32 noundef %36) #5, !dbg !2223
  %38 = icmp eq i32 %37, 0, !dbg !2224
  br i1 %38, label %44, label %39, !dbg !2225

39:                                               ; preds = %35
  tail call void @BtlAnim_Request(ptr noundef nonnull %0, i32 noundef 377, float noundef 0.000000e+00) #5, !dbg !2226
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 4824, !dbg !2227
  %41 = load i32, ptr %40, align 4, !dbg !2227
  %42 = tail call i32 @Port_EggTransformPay(ptr noundef nonnull %0, i32 noundef %41) #5, !dbg !2228
    #dbg_value(i32 %42, !2170, !DIExpression(), !2229)
    #dbg_value(ptr %0, !2179, !DIExpression(), !2229)
  tail call void @BtlMember_SubBlast(ptr noundef nonnull %0, i32 noundef %42) #5, !dbg !2230
  %43 = load i32, ptr %0, align 4, !dbg !2231
  tail call void @BtlChange_SetReady(i32 noundef %43) #5, !dbg !2232
  br label %44, !dbg !2233

44:                                               ; preds = %35, %39, %32
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 17) #5, !dbg !2234
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 303) #5, !dbg !2235
  br label %56, !dbg !2236

45:                                               ; preds = %30
  %46 = tail call i32 @BtlAnim_IsNew(ptr noundef nonnull %0) #5, !dbg !2237
  %47 = icmp eq i32 %46, 0, !dbg !2239
  br i1 %47, label %50, label %48, !dbg !2240

48:                                               ; preds = %45
  %49 = load i32, ptr %0, align 4, !dbg !2241
  tail call void @BtlChange_SetDone(i32 noundef %49) #5, !dbg !2243
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 1) #5, !dbg !2244
  tail call void @BtlChar_PlayVoice(ptr noundef nonnull %0, i32 noundef 34) #5, !dbg !2245
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 217) #5, !dbg !2246
  tail call void @BtlChar_Vibrate(ptr noundef nonnull %0, float noundef 1.000000e+00, float noundef 5.000000e-01) #5, !dbg !2247
  tail call void @BtlCharSnd_PlayStream(ptr noundef nonnull %0, i32 noundef 36150) #5, !dbg !2248
  br label %50, !dbg !2249

50:                                               ; preds = %48, %45
  %51 = tail call i32 @BtlAnim_Advance(ptr noundef nonnull %0, i32 noundef 0) #5, !dbg !2250
  %52 = icmp eq i32 %51, 0, !dbg !2252
  br i1 %52, label %56, label %53, !dbg !2253

53:                                               ; preds = %50
  %54 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !2254
  store i32 1, ptr %54, align 4, !dbg !2256
  %55 = load i32, ptr %0, align 4, !dbg !2257
  tail call void @BtlEvent_Raise(i32 noundef %55, i32 noundef 90) #5, !dbg !2258
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 2) #5, !dbg !2259
  br label %56, !dbg !2260

56:                                               ; preds = %50, %53, %30, %44
  tail call void @BtlMove_Step(ptr noundef nonnull %0, i32 noundef 6, i32 noundef 5, i32 noundef 7, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #5, !dbg !2261
  tail call void @BtlMove_ApplyGravity(ptr noundef nonnull %0) #5, !dbg !2262
  tail call void @BtlActChange_SetFlags(ptr noundef nonnull %0) #7, !dbg !2263
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 301) #5, !dbg !2264
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 20) #5, !dbg !2265
  %57 = getelementptr inbounds nuw i8, ptr %0, i64 4828, !dbg !2266
  %58 = load i32, ptr %57, align 4, !dbg !2266
  %59 = icmp eq i32 %58, 4, !dbg !2268
  br i1 %59, label %60, label %62, !dbg !2269

60:                                               ; preds = %56
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 306) #5, !dbg !2270
  %61 = load i32, ptr %57, align 4, !dbg !2272
  br label %62, !dbg !2274

62:                                               ; preds = %60, %56
  %63 = phi i32 [ %61, %60 ], [ %58, %56 ], !dbg !2272
  %64 = icmp eq i32 %63, 3, !dbg !2275
  br i1 %64, label %65, label %84, !dbg !2276

65:                                               ; preds = %62
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 307) #5, !dbg !2277
  br label %84, !dbg !2279

66:                                               ; preds = %2
  %67 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !2280
  %68 = load i32, ptr %67, align 4, !dbg !2280
  %69 = icmp eq i32 %68, 0, !dbg !2282
  br i1 %69, label %84, label %70, !dbg !2283

70:                                               ; preds = %66
    #dbg_value(ptr %0, !1710, !DIExpression(), !2284)
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef 11) #5, !dbg !2287
  %71 = tail call i32 @BtlAct_CheckStoryForced(ptr noundef nonnull %0) #5, !dbg !2288
  %72 = icmp eq i32 %71, 0, !dbg !2289
  br i1 %72, label %84, label %73, !dbg !2290

73:                                               ; preds = %70
  %74 = tail call i32 @BtlAct_GetQueued(ptr noundef nonnull %0) #5, !dbg !2291
    #dbg_value(i32 %74, !1711, !DIExpression(), !2292)
    #dbg_value(ptr %0, !1715, !DIExpression(), !2292)
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef %74) #5, !dbg !2293
  br label %84, !dbg !2294

75:                                               ; preds = %2
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 55) #5, !dbg !2295
  %76 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 252) #5, !dbg !2298
  %77 = icmp eq i32 %76, 0, !dbg !2300
  br i1 %77, label %78, label %82, !dbg !2301

78:                                               ; preds = %75
  %79 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 253) #5, !dbg !2302
  %80 = icmp eq i32 %79, 0, !dbg !2303
  br i1 %80, label %81, label %82, !dbg !2304

81:                                               ; preds = %78
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 245) #5, !dbg !2305
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 85) #5, !dbg !2307
  br label %82, !dbg !2308

82:                                               ; preds = %81, %78, %75
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 218) #5, !dbg !2309
  %83 = load i32, ptr %0, align 4, !dbg !2310
  tail call void @BtlEvent_Raise(i32 noundef %83, i32 noundef 77) #5, !dbg !2311
  tail call void @BtlChar_AddStageTimer(float noundef 2.000000e+00) #5, !dbg !2312
  br label %84, !dbg !2313

84:                                               ; preds = %66, %70, %73, %65, %62, %3, %2, %82
  ret i32 undef, !dbg !2314
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_TransformD(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2315 {
    #dbg_value(ptr %0, !2317, !DIExpression(), !2329)
    #dbg_value(i32 %1, !2318, !DIExpression(), !2329)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 984, !dbg !2330
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !2331
    #dbg_value(ptr addrspace(271) %4, !2319, !DIExpression(), !2329)
  switch i32 %1, label %112 [
    i32 0, label %5
    i32 1, label %13
    i32 2, label %94
    i32 3, label %103
  ], !dbg !2332

5:                                                ; preds = %2
  %6 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #5, !dbg !2334
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !2336
    #dbg_value(ptr addrspace(271) %7, !2320, !DIExpression(), !2329)
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 43, float noundef 0.000000e+00) #5, !dbg !2337
  tail call void @BtlAnim_PlaySub(ptr noundef %0, i32 noundef 382) #5, !dbg !2338
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 152, !dbg !2339
  store float 0.000000e+00, ptr addrspace(271) %8, align 4, !dbg !2340
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 156, !dbg !2341
  store float 0.000000e+00, ptr addrspace(271) %9, align 4, !dbg !2342
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 20, !dbg !2343
  %11 = load float, ptr addrspace(271) %10, align 4, !dbg !2343
  tail call void @BtlMove_SetHeading(ptr noundef %0, float noundef %11, float noundef 0.000000e+00) #5, !dbg !2344
  tail call void @ChrCam_RequestCut(ptr noundef %0, i32 noundef 0, i32 noundef 4) #5, !dbg !2345
  tail call void @BtlChar_SavePlacement(ptr noundef %0) #5, !dbg !2346
  tail call void @BtlChar_ResetLook(ptr noundef %0) #5, !dbg !2347
  %12 = load i32, ptr %0, align 4, !dbg !2348
  tail call void @BtlEvent_Raise(i32 noundef %12, i32 noundef 32) #5, !dbg !2349
  br label %112, !dbg !2350

13:                                               ; preds = %2
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 2404, !dbg !2351
  %15 = load i32, ptr %14, align 4, !dbg !2351
  %16 = icmp eq i32 %15, 1, !dbg !2353
  br i1 %16, label %17, label %36, !dbg !2354

17:                                               ; preds = %13
  tail call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef 24) #5, !dbg !2355
  %18 = load i32, ptr %0, align 4, !dbg !2357
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 4848, !dbg !2358
  %20 = load i32, ptr %19, align 4, !dbg !2358
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 4852, !dbg !2359
  %22 = load i32, ptr %21, align 4, !dbg !2359
  tail call void @BtlChange_RequestObject(i32 noundef %18, i32 noundef %20, i32 noundef %22, i32 noundef 0, i32 noundef 2) #5, !dbg !2360
  %23 = load i32, ptr %0, align 4, !dbg !2361
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 4816, !dbg !2362
  %25 = load i32, ptr %24, align 4, !dbg !2362
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 4820, !dbg !2363
  %27 = load i32, ptr %26, align 4, !dbg !2363
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 4832, !dbg !2364
  %29 = load i32, ptr %28, align 4, !dbg !2364
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 4836, !dbg !2365
  %31 = load i32, ptr %30, align 4, !dbg !2365
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 4840, !dbg !2366
  %33 = load i32, ptr %32, align 4, !dbg !2366
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 4844, !dbg !2367
  %35 = load i32, ptr %34, align 4, !dbg !2367
  tail call void @BtlChange_RequestChara(i32 noundef %23, i32 noundef %25, i32 noundef %27, i32 noundef %29, i32 noundef %31, i32 noundef %33, i32 noundef %35) #5, !dbg !2368
  br label %36, !dbg !2369

36:                                               ; preds = %17, %13
  %37 = tail call i32 @BtlAnim_GetId(ptr noundef nonnull %0) #5, !dbg !2370
  switch i32 %37, label %93 [
    i32 43, label %38
    i32 382, label %43
    i32 375, label %58
    i32 377, label %77
  ], !dbg !2371

38:                                               ; preds = %36
  %39 = tail call i32 @BtlAnim_Advance(ptr noundef nonnull %0, i32 noundef 0) #5, !dbg !2372
  %40 = icmp eq i32 %39, 0, !dbg !2374
  br i1 %40, label %42, label %41, !dbg !2375

41:                                               ; preds = %38
  tail call void @BtlAnim_RequestSubToMain(ptr noundef nonnull %0) #5, !dbg !2376
  br label %42, !dbg !2378

42:                                               ; preds = %41, %38
  tail call void @BtlMove_MoveVertical(ptr noundef nonnull %0, float noundef 0xC01DA12F20000000, float noundef 0x3FEDA12F20000000) #5, !dbg !2379
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 24) #5, !dbg !2380
  br label %93, !dbg !2381

43:                                               ; preds = %36
  %44 = tail call i32 @BtlAnim_IsNew(ptr noundef nonnull %0) #5, !dbg !2382
  %45 = icmp eq i32 %44, 0, !dbg !2384
  br i1 %45, label %47, label %46, !dbg !2385

46:                                               ; preds = %43
  tail call void @ChrCam_RequestCut(ptr noundef nonnull %0, i32 noundef 0, i32 noundef 5) #5, !dbg !2386
  tail call void @BtlChar_PlayVoice(ptr noundef nonnull %0, i32 noundef 38) #5, !dbg !2388
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 247) #5, !dbg !2389
  br label %47, !dbg !2390

47:                                               ; preds = %46, %43
  tail call void @BtlAnim_AdvanceLoop(ptr noundef nonnull %0, i32 noundef 0) #5, !dbg !2391
  tail call void @BtlMove_MoveVertical(ptr noundef nonnull %0, float noundef 0.000000e+00, float noundef 1.000000e+04) #5, !dbg !2392
  %48 = load i32, ptr addrspace(271) %4, align 4, !dbg !2393
  %49 = add nsw i32 %48, 1, !dbg !2395
  store i32 %49, ptr addrspace(271) %4, align 4, !dbg !2396
  %50 = icmp sgt i32 %48, 59, !dbg !2397
  br i1 %50, label %51, label %57, !dbg !2398

51:                                               ; preds = %47
  %52 = load i32, ptr %0, align 4, !dbg !2399
  %53 = tail call i32 @BtlChange_IsLoadedFor(i32 noundef %52) #5, !dbg !2400
  %54 = icmp eq i32 %53, 0, !dbg !2401
  br i1 %54, label %57, label %55, !dbg !2402

55:                                               ; preds = %51
  tail call void @BtlAnim_Request(ptr noundef nonnull %0, i32 noundef 375, float noundef 0.000000e+00) #5, !dbg !2403
  %56 = load i32, ptr %0, align 4, !dbg !2405
  tail call void @BtlChange_SetReady(i32 noundef %56) #5, !dbg !2406
  br label %57, !dbg !2407

57:                                               ; preds = %55, %51, %47
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 20) #5, !dbg !2408
  br label %93, !dbg !2409

58:                                               ; preds = %36
  %59 = tail call i32 @BtlAnim_IsNew(ptr noundef nonnull %0) #5, !dbg !2410
  %60 = icmp eq i32 %59, 0, !dbg !2412
  br i1 %60, label %63, label %61, !dbg !2413

61:                                               ; preds = %58
  %62 = load i32, ptr %0, align 4, !dbg !2414
  tail call void @BtlChange_SetDone(i32 noundef %62) #5, !dbg !2416
  tail call void @BtlPartner_PlayAnim(ptr noundef nonnull %0, i32 noundef 418) #5, !dbg !2417
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 244) #5, !dbg !2418
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 215) #5, !dbg !2419
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 0) #5, !dbg !2420
  br label %63, !dbg !2421

63:                                               ; preds = %61, %58
  %64 = tail call i32 @BtlAnim_Advance(ptr noundef nonnull %0, i32 noundef 0) #5, !dbg !2422
  %65 = icmp eq i32 %64, 0, !dbg !2423
  br i1 %65, label %75, label %66, !dbg !2424

66:                                               ; preds = %63
  %67 = load i32, ptr %0, align 4, !dbg !2425
  %68 = tail call i32 @BtlChange_IsLoadedFor(i32 noundef %67) #5, !dbg !2426
  %69 = icmp eq i32 %68, 0, !dbg !2427
  br i1 %69, label %75, label %70, !dbg !2428

70:                                               ; preds = %66
  tail call void @BtlAnim_Request(ptr noundef nonnull %0, i32 noundef 377, float noundef 0.000000e+00) #5, !dbg !2429
  %71 = getelementptr inbounds nuw i8, ptr %0, i64 4824, !dbg !2430
  %72 = load i32, ptr %71, align 4, !dbg !2430
  %73 = tail call i32 @Port_EggTransformPay(ptr noundef nonnull %0, i32 noundef %72) #5, !dbg !2431
    #dbg_value(i32 %73, !2321, !DIExpression(), !2432)
    #dbg_value(ptr %0, !2328, !DIExpression(), !2432)
  tail call void @BtlMember_SubBlast(ptr noundef nonnull %0, i32 noundef %73) #5, !dbg !2433
  %74 = load i32, ptr %0, align 4, !dbg !2434
  tail call void @BtlChange_SetReady(i32 noundef %74) #5, !dbg !2435
  br label %75, !dbg !2436

75:                                               ; preds = %70, %66, %63
  %76 = tail call i32 @BtlPartner_StepAnim(ptr noundef nonnull %0) #5, !dbg !2437
  tail call void @BtlMove_BrakeVertical(ptr noundef nonnull %0) #5, !dbg !2438
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 20) #5, !dbg !2439
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 303) #5, !dbg !2440
  br label %93, !dbg !2441

77:                                               ; preds = %36
  %78 = tail call i32 @BtlAnim_IsNew(ptr noundef nonnull %0) #5, !dbg !2442
  %79 = icmp eq i32 %78, 0, !dbg !2444
  br i1 %79, label %81, label %80, !dbg !2445

80:                                               ; preds = %77
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 244) #5, !dbg !2446
  tail call void @BtlPartner_Release(ptr noundef nonnull %0) #5, !dbg !2448
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 217) #5, !dbg !2449
  tail call void @BtlCharSnd_PlayStream(ptr noundef nonnull %0, i32 noundef 36150) #5, !dbg !2450
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 1) #5, !dbg !2451
  br label %81, !dbg !2452

81:                                               ; preds = %80, %77
  %82 = tail call i32 @BtlAnim_PassedRatio(ptr noundef nonnull %0, float noundef 0x3FD3333320000000) #5, !dbg !2453
  %83 = icmp eq i32 %82, 0, !dbg !2455
  br i1 %83, label %85, label %84, !dbg !2456

84:                                               ; preds = %81
  tail call void @BtlChar_PlayVoice(ptr noundef nonnull %0, i32 noundef 34) #5, !dbg !2457
  br label %85, !dbg !2459

85:                                               ; preds = %84, %81
  %86 = tail call i32 @BtlAnim_Advance(ptr noundef nonnull %0, i32 noundef 0) #5, !dbg !2460
  %87 = icmp eq i32 %86, 0, !dbg !2462
  br i1 %87, label %92, label %88, !dbg !2463

88:                                               ; preds = %85
  %89 = load i32, ptr %0, align 4, !dbg !2464
  tail call void @BtlChange_SetDone(i32 noundef %89) #5, !dbg !2466
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 2) #5, !dbg !2467
  %90 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !2468
  store i32 1, ptr %90, align 4, !dbg !2469
  %91 = load i32, ptr %0, align 4, !dbg !2470
  tail call void @BtlEvent_Raise(i32 noundef %91, i32 noundef 90) #5, !dbg !2471
  br label %92, !dbg !2472

92:                                               ; preds = %88, %85
  tail call void @BtlMove_BrakeVertical(ptr noundef nonnull %0) #5, !dbg !2473
  br label %93, !dbg !2474

93:                                               ; preds = %36, %92, %75, %57, %42
  tail call void @BtlMove_Step(ptr noundef nonnull %0, i32 noundef 6, i32 noundef 5, i32 noundef 7, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #5, !dbg !2475
  tail call void @BtlActChange_SetFlags(ptr noundef nonnull %0) #7, !dbg !2476
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 301) #5, !dbg !2477
  br label %112, !dbg !2478

94:                                               ; preds = %2
  %95 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !2480
  %96 = load i32, ptr %95, align 4, !dbg !2480
  %97 = icmp eq i32 %96, 0, !dbg !2481
  br i1 %97, label %112, label %98, !dbg !2482

98:                                               ; preds = %94
    #dbg_value(ptr %0, !1710, !DIExpression(), !2483)
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef 11) #5, !dbg !2486
  %99 = tail call i32 @BtlAct_CheckStoryForced(ptr noundef nonnull %0) #5, !dbg !2487
  %100 = icmp eq i32 %99, 0, !dbg !2488
  br i1 %100, label %112, label %101, !dbg !2489

101:                                              ; preds = %98
  %102 = tail call i32 @BtlAct_GetQueued(ptr noundef nonnull %0) #5, !dbg !2490
    #dbg_value(i32 %102, !1711, !DIExpression(), !2491)
    #dbg_value(ptr %0, !1715, !DIExpression(), !2491)
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef %102) #5, !dbg !2492
  br label %112, !dbg !2493

103:                                              ; preds = %2
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 55) #5, !dbg !2494
  %104 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 252) #5, !dbg !2497
  %105 = icmp eq i32 %104, 0, !dbg !2499
  br i1 %105, label %106, label %110, !dbg !2500

106:                                              ; preds = %103
  %107 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 253) #5, !dbg !2501
  %108 = icmp eq i32 %107, 0, !dbg !2502
  br i1 %108, label %109, label %110, !dbg !2503

109:                                              ; preds = %106
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 245) #5, !dbg !2504
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 85) #5, !dbg !2506
  br label %110, !dbg !2507

110:                                              ; preds = %109, %106, %103
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 218) #5, !dbg !2508
  tail call void @ChrCam_EndCut(ptr noundef %0) #5, !dbg !2509
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 205) #5, !dbg !2510
  %111 = load i32, ptr %0, align 4, !dbg !2511
  tail call void @BtlEvent_Raise(i32 noundef %111, i32 noundef 77) #5, !dbg !2512
  tail call void @BtlChar_AddStageTimer(float noundef 2.000000e+00) #5, !dbg !2513
  br label %112, !dbg !2514

112:                                              ; preds = %94, %98, %101, %93, %5, %2, %110
  ret i32 undef, !dbg !2515
}

; Function Attrs: noimplicitfloat
declare !dbg !2516 dso_local void @BtlChange_RequestObject(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2519 dso_local void @BtlPartner_PlayAnim(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2520 dso_local i32 @BtlPartner_StepAnim(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2521 dso_local void @BtlPartner_Release(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2522 dso_local i32 @BtlAnim_PassedRatio(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_TransformE(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2523 {
    #dbg_value(ptr %0, !2525, !DIExpression(), !2537)
    #dbg_value(i32 %1, !2526, !DIExpression(), !2537)
  switch i32 %1, label %102 [
    i32 0, label %3
    i32 1, label %11
    i32 2, label %91
    i32 3, label %100
  ], !dbg !2538

3:                                                ; preds = %2
  %4 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #5, !dbg !2540
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !2542
    #dbg_value(ptr addrspace(271) %5, !2527, !DIExpression(), !2537)
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 375, float noundef 0.000000e+00) #5, !dbg !2543
  tail call void @BtlAnim_PlaySub(ptr noundef %0, i32 noundef 376) #5, !dbg !2544
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 152, !dbg !2545
  store float 0.000000e+00, ptr addrspace(271) %6, align 4, !dbg !2546
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 156, !dbg !2547
  store float 0.000000e+00, ptr addrspace(271) %7, align 4, !dbg !2548
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 20, !dbg !2549
  %9 = load float, ptr addrspace(271) %8, align 4, !dbg !2549
  tail call void @BtlMove_SetHeading(ptr noundef %0, float noundef %9, float noundef 0.000000e+00) #5, !dbg !2550
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !2551
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 41) #5, !dbg !2552
  tail call void @ChrCam_RequestCut(ptr noundef %0, i32 noundef 0, i32 noundef 4) #5, !dbg !2553
  tail call void @BtlChar_SavePlacement(ptr noundef %0) #5, !dbg !2554
  tail call void @BtlChar_ResetLook(ptr noundef %0) #5, !dbg !2555
  %10 = load i32, ptr %0, align 4, !dbg !2556
  tail call void @BtlEvent_Raise(i32 noundef %10, i32 noundef 32) #5, !dbg !2557
  br label %102, !dbg !2558

11:                                               ; preds = %2
    #dbg_value(i32 0, !2528, !DIExpression(), !2537)
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 2404, !dbg !2559
  %13 = load i32, ptr %12, align 4, !dbg !2559
  %14 = icmp eq i32 %13, 1, !dbg !2561
  br i1 %14, label %15, label %29, !dbg !2562

15:                                               ; preds = %11
  tail call void @BtlChar_PlayVoice(ptr noundef nonnull %0, i32 noundef 14) #5, !dbg !2563
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 0) #5, !dbg !2565
  %16 = load i32, ptr %0, align 4, !dbg !2566
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 4816, !dbg !2567
  %18 = load i32, ptr %17, align 4, !dbg !2567
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 4820, !dbg !2568
  %20 = load i32, ptr %19, align 4, !dbg !2568
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 4832, !dbg !2569
  %22 = load i32, ptr %21, align 4, !dbg !2569
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 4836, !dbg !2570
  %24 = load i32, ptr %23, align 4, !dbg !2570
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 4840, !dbg !2571
  %26 = load i32, ptr %25, align 4, !dbg !2571
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 4844, !dbg !2572
  %28 = load i32, ptr %27, align 4, !dbg !2572
  tail call void @BtlChange_RequestChara(i32 noundef %16, i32 noundef %18, i32 noundef %20, i32 noundef %22, i32 noundef %24, i32 noundef %26, i32 noundef %28) #5, !dbg !2573
  br label %29, !dbg !2574

29:                                               ; preds = %15, %11
  %30 = tail call i32 @BtlAnim_GetId(ptr noundef nonnull %0) #5, !dbg !2575
  switch i32 %30, label %90 [
    i32 375, label %31
    i32 376, label %47
    i32 377, label %56
  ], !dbg !2576

31:                                               ; preds = %29
  %32 = tail call i32 @BtlAnim_Advance(ptr noundef nonnull %0, i32 noundef 0) #5, !dbg !2577
  %33 = icmp eq i32 %32, 0, !dbg !2579
  br i1 %33, label %35, label %34, !dbg !2580

34:                                               ; preds = %31
  tail call void @BtlAnim_RequestSubToMain(ptr noundef nonnull %0) #5, !dbg !2581
  br label %35, !dbg !2583

35:                                               ; preds = %34, %31
    #dbg_value(i32 1, !2528, !DIExpression(), !2537)
  %36 = tail call i32 @BtlAnim_PassedRatio(ptr noundef nonnull %0, float noundef 0x3FD9999980000000) #5, !dbg !2584
  %37 = icmp eq i32 %36, 0, !dbg !2586
  br i1 %37, label %39, label %38, !dbg !2587

38:                                               ; preds = %35
  tail call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef 68) #5, !dbg !2588
  br label %39, !dbg !2590

39:                                               ; preds = %38, %35
  %40 = tail call i32 @BtlAnim_PassedRatio(ptr noundef nonnull %0, float noundef 5.000000e-01) #5, !dbg !2591
  %41 = icmp eq i32 %40, 0, !dbg !2593
  br i1 %41, label %43, label %42, !dbg !2594

42:                                               ; preds = %39
  tail call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef 34) #5, !dbg !2595
  br label %43, !dbg !2597

43:                                               ; preds = %42, %39
  %44 = tail call i32 @BtlAnim_PassedRatio(ptr noundef nonnull %0, float noundef 0x3FE9999980000000) #5, !dbg !2598
  %45 = icmp eq i32 %44, 0, !dbg !2600
  br i1 %45, label %86, label %46, !dbg !2601

46:                                               ; preds = %43
  tail call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef 24) #5, !dbg !2602
  br label %86, !dbg !2604

47:                                               ; preds = %29
  tail call void @BtlAnim_AdvanceLoop(ptr noundef nonnull %0, i32 noundef 0) #5, !dbg !2605
    #dbg_value(i32 1, !2528, !DIExpression(), !2537)
  %48 = load i32, ptr %0, align 4, !dbg !2606
  %49 = tail call i32 @BtlChange_IsLoadedFor(i32 noundef %48) #5, !dbg !2607
  %50 = icmp eq i32 %49, 0, !dbg !2608
  br i1 %50, label %86, label %51, !dbg !2609

51:                                               ; preds = %47
  tail call void @BtlAnim_Request(ptr noundef nonnull %0, i32 noundef 377, float noundef 0.000000e+00) #5, !dbg !2610
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 4824, !dbg !2611
  %53 = load i32, ptr %52, align 4, !dbg !2611
  %54 = tail call i32 @Port_EggTransformPay(ptr noundef nonnull %0, i32 noundef %53) #5, !dbg !2612
    #dbg_value(i32 %54, !2529, !DIExpression(), !2613)
    #dbg_value(ptr %0, !2536, !DIExpression(), !2613)
  tail call void @BtlMember_SubBlast(ptr noundef nonnull %0, i32 noundef %54) #5, !dbg !2614
  %55 = load i32, ptr %0, align 4, !dbg !2615
  tail call void @BtlChange_SetReady(i32 noundef %55) #5, !dbg !2616
  br label %86, !dbg !2617

56:                                               ; preds = %29
  %57 = tail call i32 @BtlAnim_IsNew(ptr noundef nonnull %0) #5, !dbg !2618
  %58 = icmp eq i32 %57, 0, !dbg !2620
  br i1 %58, label %61, label %59, !dbg !2621

59:                                               ; preds = %56
  %60 = load i32, ptr %0, align 4, !dbg !2622
  tail call void @BtlChange_SetDone(i32 noundef %60) #5, !dbg !2624
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 245) #5, !dbg !2625
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 85) #5, !dbg !2626
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 1) #5, !dbg !2627
  tail call void @BtlChar_PlayVoice(ptr noundef nonnull %0, i32 noundef 34) #5, !dbg !2628
  tail call void @ChrCam_RequestCut(ptr noundef nonnull %0, i32 noundef 0, i32 noundef 6) #5, !dbg !2629
  br label %61, !dbg !2630

61:                                               ; preds = %59, %56
  %62 = tail call i32 @BtlAnim_Advance(ptr noundef nonnull %0, i32 noundef 0) #5, !dbg !2631
  %63 = icmp eq i32 %62, 0, !dbg !2633
  br i1 %63, label %67, label %64, !dbg !2634

64:                                               ; preds = %61
  %65 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !2635
  store i32 1, ptr %65, align 4, !dbg !2637
  %66 = load i32, ptr %0, align 4, !dbg !2638
  tail call void @BtlEvent_Raise(i32 noundef %66, i32 noundef 90) #5, !dbg !2639
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 2) #5, !dbg !2640
  br label %67, !dbg !2641

67:                                               ; preds = %64, %61
  %68 = tail call i32 @BtlAnim_PassedRatio(ptr noundef nonnull %0, float noundef 0x3FBEB851E0000000) #5, !dbg !2642
  %69 = icmp eq i32 %68, 0, !dbg !2644
  br i1 %69, label %74, label %70, !dbg !2645

70:                                               ; preds = %67
  %71 = tail call float @BtlAct_GetHeight(ptr noundef nonnull %0) #5, !dbg !2646
  %72 = fcmp olt float %71, 5.000000e+00, !dbg !2649
  br i1 %72, label %73, label %74, !dbg !2650

73:                                               ; preds = %70
  tail call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef 37) #5, !dbg !2651
  tail call void @ChrCam_AddShake(ptr noundef nonnull %0, float noundef 5.000000e+00, float noundef 0x3FC9999980000000) #5, !dbg !2653
  tail call void @BtlChar_Vibrate(ptr noundef nonnull %0, float noundef 1.000000e+00, float noundef 0x3FC3333320000000) #5, !dbg !2654
  br label %74, !dbg !2655

74:                                               ; preds = %70, %73, %67
  %75 = tail call i32 @BtlAnim_PassedRatio(ptr noundef nonnull %0, float noundef 0x3FD6666660000000) #5, !dbg !2656
  %76 = icmp eq i32 %75, 0, !dbg !2658
  br i1 %76, label %78, label %77, !dbg !2659

77:                                               ; preds = %74
  tail call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef 20) #5, !dbg !2660
  tail call void @ChrCam_AddShake(ptr noundef nonnull %0, float noundef 5.000000e+00, float noundef 0x3FC9999980000000) #5, !dbg !2662
  tail call void @BtlChar_Vibrate(ptr noundef nonnull %0, float noundef 1.000000e+00, float noundef 0x3FC3333320000000) #5, !dbg !2663
  br label %78, !dbg !2664

78:                                               ; preds = %77, %74
  %79 = tail call i32 @BtlAnim_PassedRatio(ptr noundef nonnull %0, float noundef 0x3FE428F5C0000000) #5, !dbg !2665
  %80 = icmp eq i32 %79, 0, !dbg !2667
  br i1 %80, label %82, label %81, !dbg !2668

81:                                               ; preds = %78
  tail call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef 69) #5, !dbg !2669
  tail call void @ChrCam_AddShake(ptr noundef nonnull %0, float noundef 5.000000e+00, float noundef 0x3FB9999980000000) #5, !dbg !2671
  tail call void @BtlChar_Vibrate(ptr noundef nonnull %0, float noundef 1.000000e+00, float noundef 0x3FB9999980000000) #5, !dbg !2672
  br label %82, !dbg !2673

82:                                               ; preds = %81, %78
  %83 = tail call i32 @BtlAnim_PassedRatio(ptr noundef nonnull %0, float noundef 7.500000e-01) #5, !dbg !2674
  %84 = icmp eq i32 %83, 0, !dbg !2676
  br i1 %84, label %90, label %85, !dbg !2677

85:                                               ; preds = %82
  tail call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef 44) #5, !dbg !2678
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 24) #5, !dbg !2680
  br label %90, !dbg !2681

86:                                               ; preds = %47, %51, %43, %46
    #dbg_value(i32 poison, !2528, !DIExpression(), !2537)
  tail call void @BtlMove_Step(ptr noundef nonnull %0, i32 noundef 6, i32 noundef 6, i32 noundef 7, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #5, !dbg !2682
  tail call void @BtlMove_BrakeVertical(ptr noundef nonnull %0) #5, !dbg !2683
  tail call void @BtlActChange_SetFlags(ptr noundef nonnull %0) #7, !dbg !2684
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 20) #5, !dbg !2685
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 58) #5, !dbg !2686
  %87 = tail call i32 @ChrCam_IsCutActive(ptr noundef nonnull %0) #5, !dbg !2687
  %88 = icmp eq i32 %87, 0, !dbg !2689
  br i1 %88, label %89, label %102, !dbg !2690

89:                                               ; preds = %86
  tail call void @ChrCam_RequestCut(ptr noundef nonnull %0, i32 noundef 0, i32 noundef 5) #5, !dbg !2691
  br label %102, !dbg !2693

90:                                               ; preds = %82, %85, %29
    #dbg_value(i32 poison, !2528, !DIExpression(), !2537)
  tail call void @BtlMove_Step(ptr noundef nonnull %0, i32 noundef 6, i32 noundef 6, i32 noundef 7, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #5, !dbg !2682
  tail call void @BtlMove_BrakeVertical(ptr noundef nonnull %0) #5, !dbg !2683
  tail call void @BtlActChange_SetFlags(ptr noundef nonnull %0) #7, !dbg !2684
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 20) #5, !dbg !2685
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 58) #5, !dbg !2686
  br label %102, !dbg !2694

91:                                               ; preds = %2
  %92 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !2695
  %93 = load i32, ptr %92, align 4, !dbg !2695
  %94 = icmp eq i32 %93, 0, !dbg !2697
  br i1 %94, label %102, label %95, !dbg !2698

95:                                               ; preds = %91
    #dbg_value(ptr %0, !1710, !DIExpression(), !2699)
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef 11) #5, !dbg !2702
  %96 = tail call i32 @BtlAct_CheckStoryForced(ptr noundef nonnull %0) #5, !dbg !2703
  %97 = icmp eq i32 %96, 0, !dbg !2704
  br i1 %97, label %102, label %98, !dbg !2705

98:                                               ; preds = %95
  %99 = tail call i32 @BtlAct_GetQueued(ptr noundef nonnull %0) #5, !dbg !2706
    #dbg_value(i32 %99, !1711, !DIExpression(), !2707)
    #dbg_value(ptr %0, !1715, !DIExpression(), !2707)
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef %99) #5, !dbg !2708
  br label %102, !dbg !2709

100:                                              ; preds = %2
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 55) #5, !dbg !2710
  %101 = load i32, ptr %0, align 4, !dbg !2713
  tail call void @BtlEvent_Raise(i32 noundef %101, i32 noundef 77) #5, !dbg !2714
  tail call void @BtlChar_AddStageTimer(float noundef 2.000000e+00) #5, !dbg !2715
  br label %102, !dbg !2716

102:                                              ; preds = %91, %95, %98, %89, %86, %90, %3, %2, %100
  ret i32 undef, !dbg !2717
}

; Function Attrs: noimplicitfloat
declare !dbg !2718 dso_local float @BtlAct_GetHeight(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_Fusion(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2 {
    #dbg_value(ptr %0, !292, !DIExpression(), !2719)
    #dbg_value(i32 %1, !293, !DIExpression(), !2719)
  %3 = load i32, ptr %0, align 4, !dbg !2720
    #dbg_value(i32 %3, !294, !DIExpression(), !2721)
  %4 = tail call i32 @BtlChar_FrameMod(i32 noundef 2147483647) #5, !dbg !2722
    #dbg_value(i32 %4, !296, !DIExpression(), !2721)
  %5 = tail call i32 @BtlAnim_GetId(ptr noundef nonnull %0) #5, !dbg !2723
    #dbg_value(i32 %5, !297, !DIExpression(), !2721)
  %6 = tail call i32 @BtlChange_IsLoadedFor(i32 noundef %3) #5, !dbg !2724
    #dbg_value(i32 %6, !298, !DIExpression(), !2721)
  %7 = icmp ult i32 %3, 12, !dbg !2725
  br i1 %7, label %8, label %40, !dbg !2725

8:                                                ; preds = %2
  %9 = icmp eq i32 %1, 0, !dbg !2726
  %10 = zext nneg i32 %3 to i64, !dbg !2727
  br i1 %9, label %26, label %11, !dbg !2728

11:                                               ; preds = %8
  %12 = getelementptr inbounds nuw i32, ptr @BtlAct_Fusion.anim, i64 %10, !dbg !2729
  %13 = load i32, ptr %12, align 4, !dbg !2729
  %14 = icmp eq i32 %5, %13, !dbg !2730
  br i1 %14, label %15, label %26, !dbg !2731

15:                                               ; preds = %11
  %16 = getelementptr inbounds nuw i32, ptr @BtlAct_Fusion.loaded, i64 %10, !dbg !2732
  %17 = load i32, ptr %16, align 4, !dbg !2732
  %18 = icmp eq i32 %6, %17, !dbg !2733
  br i1 %18, label %19, label %26, !dbg !2734

19:                                               ; preds = %15
  %20 = getelementptr inbounds nuw i32, ptr @BtlAct_Fusion.tick, i64 %10, !dbg !2735
  %21 = load i32, ptr %20, align 4, !dbg !2735
  %22 = sub nsw i32 %4, %21, !dbg !2736
  %23 = icmp sgt i32 %22, 59, !dbg !2737
  %24 = icmp slt i32 %4, %21
  %25 = or i1 %24, %23, !dbg !2738
  br i1 %25, label %26, label %40, !dbg !2738

26:                                               ; preds = %8, %19, %15, %11
  %27 = phi ptr [ @.str.1, %11 ], [ @.str.1, %19 ], [ @.str.1, %15 ], [ @.str, %8 ], !dbg !2739
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 4856, !dbg !2739
  %29 = load i32, ptr %28, align 4, !dbg !2740
    #dbg_value(i32 %29, !299, !DIExpression(), !2741)
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 4816, !dbg !2742
  %31 = load i32, ptr %30, align 4, !dbg !2743
    #dbg_value(i32 %31, !303, !DIExpression(), !2741)
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 4848, !dbg !2744
  %33 = load i32, ptr %32, align 4, !dbg !2745
    #dbg_value(i32 %33, !304, !DIExpression(), !2741)
    #dbg_value(i32 %6, !305, !DIExpression(), !2741)
    #dbg_value(i32 %5, !306, !DIExpression(), !2741)
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 2404, !dbg !2746
  %35 = load i32, ptr %34, align 4, !dbg !2747
    #dbg_value(i32 %35, !307, !DIExpression(), !2741)
  %36 = tail call i32 @BtlAct_GetCurrent(ptr noundef nonnull %0) #5, !dbg !2748
    #dbg_value(i32 %36, !308, !DIExpression(), !2741)
    #dbg_value(i32 %3, !309, !DIExpression(), !2741)
    #dbg_value(ptr %27, !310, !DIExpression(), !2741)
  tail call void @Port_FusionStageLog(ptr noundef nonnull %27, i32 noundef %3, i32 noundef %36, i32 noundef %35, i32 noundef %5, i32 noundef %6, i32 noundef %33, i32 noundef %31, i32 noundef %29) #5, !dbg !2749
  %37 = getelementptr inbounds nuw i32, ptr @BtlAct_Fusion.tick, i64 %10, !dbg !2750
  store i32 %4, ptr %37, align 4, !dbg !2751
  %38 = getelementptr inbounds nuw i32, ptr @BtlAct_Fusion.anim, i64 %10, !dbg !2752
  store i32 %5, ptr %38, align 4, !dbg !2753
  %39 = getelementptr inbounds nuw i32, ptr @BtlAct_Fusion.loaded, i64 %10, !dbg !2754
  store i32 %6, ptr %39, align 4, !dbg !2755
  br label %40, !dbg !2756

40:                                               ; preds = %19, %26, %2
  switch i32 %1, label %173 [
    i32 0, label %41
    i32 1, label %50
    i32 2, label %155
    i32 3, label %164
  ], !dbg !2757

41:                                               ; preds = %40
  tail call void @BtlAnim_Play(ptr noundef nonnull %0, i32 noundef 31, float noundef 0.000000e+00) #5, !dbg !2758
  %42 = tail call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #5, !dbg !2759
  %43 = getelementptr inbounds nuw i8, ptr %42, i64 152, !dbg !2760
  store float 0.000000e+00, ptr %43, align 4, !dbg !2761
  %44 = tail call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #5, !dbg !2762
  %45 = getelementptr inbounds nuw i8, ptr %44, i64 156, !dbg !2763
  store float 0.000000e+00, ptr %45, align 4, !dbg !2764
    #dbg_value(float 0.000000e+00, !312, !DIExpression(), !2765)
  %46 = tail call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #5, !dbg !2766
  %47 = getelementptr inbounds nuw i8, ptr %46, i64 20, !dbg !2767
  %48 = load float, ptr %47, align 4, !dbg !2768
    #dbg_value(float %48, !316, !DIExpression(), !2765)
    #dbg_value(ptr %0, !317, !DIExpression(), !2765)
  tail call void @BtlMove_SetHeading(ptr noundef nonnull %0, float noundef %48, float noundef 0.000000e+00) #5, !dbg !2769
  tail call void @BtlChar_SavePlacement(ptr noundef nonnull %0) #5, !dbg !2770
  tail call void @ChrCam_RequestCut(ptr noundef nonnull %0, i32 noundef 1, i32 noundef 1) #5, !dbg !2771
  tail call void @BtlChar_ResetLook(ptr noundef nonnull %0) #5, !dbg !2772
  %49 = load i32, ptr %0, align 4, !dbg !2773
  tail call void @BtlEvent_Raise(i32 noundef %49, i32 noundef 32) #5, !dbg !2774
  br label %173, !dbg !2775

50:                                               ; preds = %40
  %51 = getelementptr inbounds nuw i8, ptr %0, i64 2404, !dbg !2776
  %52 = load i32, ptr %51, align 4, !dbg !2776
  %53 = icmp eq i32 %52, 1, !dbg !2778
  br i1 %53, label %54, label %75, !dbg !2779

54:                                               ; preds = %50
  tail call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef 49) #5, !dbg !2780
  %55 = load i32, ptr %0, align 4, !dbg !2782
  %56 = getelementptr inbounds nuw i8, ptr %0, i64 4848, !dbg !2783
  %57 = load i32, ptr %56, align 4, !dbg !2783
  %58 = getelementptr inbounds nuw i8, ptr %0, i64 4852, !dbg !2784
  %59 = load i32, ptr %58, align 4, !dbg !2784
  %60 = getelementptr inbounds nuw i8, ptr %0, i64 4860, !dbg !2785
  %61 = load i32, ptr %60, align 4, !dbg !2785
  tail call void @BtlChange_RequestObject(i32 noundef %55, i32 noundef %57, i32 noundef %59, i32 noundef %61, i32 noundef 2) #5, !dbg !2786
  %62 = load i32, ptr %0, align 4, !dbg !2787
  %63 = getelementptr inbounds nuw i8, ptr %0, i64 4816, !dbg !2788
  %64 = load i32, ptr %63, align 4, !dbg !2788
  %65 = getelementptr inbounds nuw i8, ptr %0, i64 4820, !dbg !2789
  %66 = load i32, ptr %65, align 4, !dbg !2789
  %67 = getelementptr inbounds nuw i8, ptr %0, i64 4832, !dbg !2790
  %68 = load i32, ptr %67, align 4, !dbg !2790
  %69 = getelementptr inbounds nuw i8, ptr %0, i64 4836, !dbg !2791
  %70 = load i32, ptr %69, align 4, !dbg !2791
  %71 = getelementptr inbounds nuw i8, ptr %0, i64 4840, !dbg !2792
  %72 = load i32, ptr %71, align 4, !dbg !2792
  %73 = getelementptr inbounds nuw i8, ptr %0, i64 4844, !dbg !2793
  %74 = load i32, ptr %73, align 4, !dbg !2793
  tail call void @BtlChange_RequestChara(i32 noundef %62, i32 noundef %64, i32 noundef %66, i32 noundef %68, i32 noundef %70, i32 noundef %72, i32 noundef %74) #5, !dbg !2794
  br label %75, !dbg !2795

75:                                               ; preds = %54, %50
  %76 = tail call i32 @BtlAnim_GetId(ptr noundef nonnull %0) #5, !dbg !2796
  switch i32 %76, label %154 [
    i32 31, label %77
    i32 32, label %83
    i32 418, label %97
    i32 419, label %97
    i32 420, label %129
  ], !dbg !2797

77:                                               ; preds = %75
  %78 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef nonnull %0, i32 noundef 32, float noundef 0.000000e+00, i32 noundef 0) #5, !dbg !2798
  %79 = tail call float @BtlAnim_GetProgress(ptr noundef nonnull %0) #5, !dbg !2799
  %80 = fcmp olt float %79, 5.000000e-01, !dbg !2801
  br i1 %80, label %81, label %82, !dbg !2802

81:                                               ; preds = %77
  tail call void @BtlMove_MoveVertical(ptr noundef nonnull %0, float noundef 0.000000e+00, float noundef 1.000000e+04) #5, !dbg !2803
  br label %154, !dbg !2805

82:                                               ; preds = %77
  tail call void @BtlMove_MoveVertical(ptr noundef nonnull %0, float noundef 0xC02284BD80000000, float noundef 1.000000e+04) #5, !dbg !2806
  br label %154

83:                                               ; preds = %75
  %84 = tail call i32 @BtlAnim_Advance(ptr noundef nonnull %0, i32 noundef 0) #5, !dbg !2808
  %85 = icmp eq i32 %84, 0, !dbg !2810
  br i1 %85, label %95, label %86, !dbg !2811

86:                                               ; preds = %83
  tail call void @BtlMove_MoveVertical(ptr noundef nonnull %0, float noundef 0.000000e+00, float noundef 1.000000e+04) #5, !dbg !2812
  %87 = load i32, ptr %0, align 4, !dbg !2814
  %88 = tail call i32 @BtlChange_IsLoadedFor(i32 noundef %87) #5, !dbg !2816
  %89 = icmp eq i32 %88, 0, !dbg !2817
  br i1 %89, label %96, label %90, !dbg !2818

90:                                               ; preds = %86
  %91 = tail call i32 @BtlAct_GetCurrent(ptr noundef nonnull %0) #5, !dbg !2819
  %92 = icmp eq i32 %91, 241, !dbg !2822
  %93 = select i1 %92, i32 418, i32 419
  tail call void @BtlAnim_Request(ptr noundef nonnull %0, i32 noundef %93, float noundef 0.000000e+00) #5, !dbg !2823
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 11) #5, !dbg !2824
  %94 = load i32, ptr %0, align 4, !dbg !2825
  tail call void @BtlChange_SetReady(i32 noundef %94) #5, !dbg !2826
  br label %96, !dbg !2827

95:                                               ; preds = %83
  tail call void @BtlMove_MoveVertical(ptr noundef nonnull %0, float noundef 0xC02284BD80000000, float noundef 1.000000e+04) #5, !dbg !2828
  br label %96

96:                                               ; preds = %86, %90, %95
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 24) #5, !dbg !2830
  br label %154, !dbg !2831

97:                                               ; preds = %75, %75
  %98 = tail call i32 @BtlAnim_IsNew(ptr noundef nonnull %0) #5, !dbg !2832
  %99 = icmp eq i32 %98, 0, !dbg !2833
  br i1 %99, label %112, label %100, !dbg !2834

100:                                              ; preds = %97
  %101 = load i32, ptr %0, align 4, !dbg !2835
  tail call void @BtlChange_SetDone(i32 noundef %101) #5, !dbg !2836
  %102 = tail call i32 @BtlAnim_GetId(ptr noundef nonnull %0) #5, !dbg !2837
    #dbg_value(i32 %102, !318, !DIExpression(), !2838)
    #dbg_value(ptr %0, !325, !DIExpression(), !2838)
  tail call void @BtlPartner_PlayAnim(ptr noundef nonnull %0, i32 noundef %102) #5, !dbg !2839
  %103 = getelementptr inbounds nuw i8, ptr %0, i64 4856, !dbg !2840
  %104 = load i32, ptr %103, align 4, !dbg !2840
  %105 = tail call i32 @BtlMember_HasAbilityOf(ptr noundef nonnull %0, i32 noundef %104, i32 noundef 121) #5, !dbg !2842
  %106 = icmp eq i32 %105, 0, !dbg !2843
  br i1 %106, label %108, label %107, !dbg !2844

107:                                              ; preds = %100
  tail call void @BtlPartner_SetFlag80(ptr noundef nonnull %0, i32 noundef 1) #5, !dbg !2845
  br label %108, !dbg !2847

108:                                              ; preds = %107, %100
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 0) #5, !dbg !2848
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 244) #5, !dbg !2849
  %109 = tail call i32 @BtlAct_GetCurrent(ptr noundef nonnull %0) #5, !dbg !2850
  %110 = icmp eq i32 %109, 241, !dbg !2852
  %111 = select i1 %110, i32 215, i32 216
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef %111) #5, !dbg !2853
  br label %112, !dbg !2854

112:                                              ; preds = %108, %97
  %113 = tail call i32 @BtlAct_GetCurrent(ptr noundef nonnull %0) #5, !dbg !2854
  %114 = icmp eq i32 %113, 241, !dbg !2856
  %115 = select i1 %114, i32 304, i32 305
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef %115) #5, !dbg !2857
  %116 = tail call i32 @BtlAnim_Advance(ptr noundef nonnull %0, i32 noundef 0) #5, !dbg !2858
  %117 = icmp eq i32 %116, 0, !dbg !2859
  br i1 %117, label %127, label %118, !dbg !2860

118:                                              ; preds = %112
  %119 = load i32, ptr %0, align 4, !dbg !2861
  %120 = tail call i32 @BtlChange_IsLoadedFor(i32 noundef %119) #5, !dbg !2862
  %121 = icmp eq i32 %120, 0, !dbg !2863
  br i1 %121, label %127, label %122, !dbg !2864

122:                                              ; preds = %118
  tail call void @BtlAnim_Request(ptr noundef nonnull %0, i32 noundef 420, float noundef 0.000000e+00) #5, !dbg !2865
  %123 = getelementptr inbounds nuw i8, ptr %0, i64 4824, !dbg !2866
  %124 = load i32, ptr %123, align 4, !dbg !2866
  %125 = tail call i32 @Port_EggTransformPay(ptr noundef nonnull %0, i32 noundef %124) #5, !dbg !2867
    #dbg_value(i32 %125, !326, !DIExpression(), !2868)
    #dbg_value(ptr %0, !330, !DIExpression(), !2868)
  tail call void @BtlMember_SubBlast(ptr noundef nonnull %0, i32 noundef %125) #5, !dbg !2869
  %126 = load i32, ptr %0, align 4, !dbg !2870
  tail call void @BtlChange_SetReady(i32 noundef %126) #5, !dbg !2871
  br label %127, !dbg !2872

127:                                              ; preds = %122, %118, %112
  %128 = tail call i32 @BtlPartner_StepAnim(ptr noundef nonnull %0) #5, !dbg !2873
  tail call void @BtlMove_BrakeVertical(ptr noundef nonnull %0) #5, !dbg !2874
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 20) #5, !dbg !2875
  br label %154, !dbg !2876

129:                                              ; preds = %75
  %130 = tail call ptr @BtlMember_GetActive(ptr noundef nonnull %0) #5, !dbg !2877
  %131 = load i32, ptr %130, align 4, !dbg !2879
  %132 = getelementptr inbounds nuw i8, ptr %0, i64 4816, !dbg !2880
  %133 = load i32, ptr %132, align 4, !dbg !2880
  %134 = icmp eq i32 %131, %133, !dbg !2881
  br i1 %134, label %135, label %154, !dbg !2882

135:                                              ; preds = %129
  %136 = tail call i32 @BtlAnim_IsNew(ptr noundef nonnull %0) #5, !dbg !2883
  %137 = icmp eq i32 %136, 0, !dbg !2885
  br i1 %137, label %142, label %138, !dbg !2886

138:                                              ; preds = %135
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 244) #5, !dbg !2887
  tail call void @BtlPartner_Release(ptr noundef nonnull %0) #5, !dbg !2889
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 217) #5, !dbg !2890
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 1) #5, !dbg !2891
  tail call void @BtlChar_Vibrate(ptr noundef nonnull %0, float noundef 1.000000e+00, float noundef 5.000000e-01) #5, !dbg !2892
  %139 = tail call i32 @BtlAct_GetCurrent(ptr noundef nonnull %0) #5, !dbg !2893
  %140 = icmp eq i32 %139, 241, !dbg !2895
  %141 = select i1 %140, i32 36150, i32 36152
  tail call void @BtlCharSnd_PlayStream(ptr noundef nonnull %0, i32 noundef %141) #5, !dbg !2896
  br label %142, !dbg !2897

142:                                              ; preds = %138, %135
  %143 = tail call i32 @BtlAnim_PassedRatio(ptr noundef nonnull %0, float noundef 0x3FD3333320000000) #5, !dbg !2897
  %144 = icmp eq i32 %143, 0, !dbg !2899
  br i1 %144, label %146, label %145, !dbg !2900

145:                                              ; preds = %142
  tail call void @BtlChar_PlayVoice(ptr noundef nonnull %0, i32 noundef 34) #5, !dbg !2901
  br label %146, !dbg !2903

146:                                              ; preds = %145, %142
  %147 = tail call i32 @BtlAnim_Advance(ptr noundef nonnull %0, i32 noundef 0) #5, !dbg !2904
  %148 = icmp eq i32 %147, 0, !dbg !2906
  br i1 %148, label %153, label %149, !dbg !2907

149:                                              ; preds = %146
  %150 = load i32, ptr %0, align 4, !dbg !2908
  tail call void @BtlChange_SetDone(i32 noundef %150) #5, !dbg !2910
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 2) #5, !dbg !2911
  %151 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !2912
  store i32 1, ptr %151, align 4, !dbg !2913
  %152 = load i32, ptr %0, align 4, !dbg !2914
  tail call void @BtlEvent_Raise(i32 noundef %152, i32 noundef 90) #5, !dbg !2915
  br label %153, !dbg !2916

153:                                              ; preds = %149, %146
  tail call void @BtlMove_BrakeVertical(ptr noundef nonnull %0) #5, !dbg !2917
  br label %154, !dbg !2918

154:                                              ; preds = %129, %81, %82, %75, %153, %127, %96
  tail call void @BtlMove_Step(ptr noundef nonnull %0, i32 noundef 6, i32 noundef 5, i32 noundef 7, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #5, !dbg !2919
  tail call void @BtlActChange_SetFlags(ptr noundef nonnull %0) #7, !dbg !2920
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 301) #5, !dbg !2921
  br label %173, !dbg !2922

155:                                              ; preds = %40
  %156 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !2924
  %157 = load i32, ptr %156, align 4, !dbg !2924
  %158 = icmp eq i32 %157, 0, !dbg !2925
  br i1 %158, label %173, label %159, !dbg !2926

159:                                              ; preds = %155
    #dbg_value(ptr %0, !1710, !DIExpression(), !2927)
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef 11) #5, !dbg !2930
  %160 = tail call i32 @BtlAct_CheckStoryForced(ptr noundef nonnull %0) #5, !dbg !2931
  %161 = icmp eq i32 %160, 0, !dbg !2932
  br i1 %161, label %173, label %162, !dbg !2933

162:                                              ; preds = %159
  %163 = tail call i32 @BtlAct_GetQueued(ptr noundef nonnull %0) #5, !dbg !2934
    #dbg_value(i32 %163, !1711, !DIExpression(), !2935)
    #dbg_value(ptr %0, !1715, !DIExpression(), !2935)
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef %163) #5, !dbg !2936
  br label %173, !dbg !2937

164:                                              ; preds = %40
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 55) #5, !dbg !2938
  %165 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 252) #5, !dbg !2941
  %166 = icmp eq i32 %165, 0, !dbg !2943
  br i1 %166, label %167, label %171, !dbg !2944

167:                                              ; preds = %164
  %168 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 253) #5, !dbg !2945
  %169 = icmp eq i32 %168, 0, !dbg !2946
  br i1 %169, label %170, label %171, !dbg !2947

170:                                              ; preds = %167
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 245) #5, !dbg !2948
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 85) #5, !dbg !2950
  br label %171, !dbg !2951

171:                                              ; preds = %170, %167, %164
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 218) #5, !dbg !2952
  tail call void @ChrCam_EndCut(ptr noundef nonnull %0) #5, !dbg !2953
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 205) #5, !dbg !2954
  %172 = load i32, ptr %0, align 4, !dbg !2955
  tail call void @BtlEvent_Raise(i32 noundef %172, i32 noundef 77) #5, !dbg !2956
  tail call void @BtlChar_AddStageTimer(float noundef 4.000000e+00) #5, !dbg !2957
  br label %173, !dbg !2958

173:                                              ; preds = %155, %159, %162, %154, %41, %40, %171
  ret i32 undef, !dbg !2959
}

; Function Attrs: noimplicitfloat
declare !dbg !2960 dso_local void @Port_FusionStageLog(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2965 dso_local i32 @BtlMember_HasAbilityOf(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2966 dso_local void @BtlPartner_SetFlag80(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_SwitchLeave(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2967 {
    #dbg_value(ptr %0, !2969, !DIExpression(), !2986)
    #dbg_value(i32 %1, !2970, !DIExpression(), !2986)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 984, !dbg !2987
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !2988
    #dbg_value(ptr addrspace(271) %4, !2971, !DIExpression(), !2986)
  switch i32 %1, label %63 [
    i32 0, label %5
    i32 1, label %13
  ], !dbg !2989

5:                                                ; preds = %2
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 238, float noundef 0.000000e+00) #5, !dbg !2990
  tail call void @BtlAnim_PlaySub(ptr noundef %0, i32 noundef 47) #5, !dbg !2991
  %6 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #5, !dbg !2992
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 152, !dbg !2993
  store float 0.000000e+00, ptr %7, align 4, !dbg !2994
  %8 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #5, !dbg !2995
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 156, !dbg !2996
  store float 0.000000e+00, ptr %9, align 4, !dbg !2997
    #dbg_value(float 0.000000e+00, !2972, !DIExpression(), !2998)
  %10 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #5, !dbg !2999
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 20, !dbg !3000
  %12 = load float, ptr %11, align 4, !dbg !3001
    #dbg_value(float %12, !2976, !DIExpression(), !2998)
    #dbg_value(ptr %0, !2977, !DIExpression(), !2998)
  tail call void @BtlMove_SetHeading(ptr noundef %0, float noundef %12, float noundef 0.000000e+00) #5, !dbg !3002
  tail call void @BtlChar_SavePlacement(ptr noundef %0) #5, !dbg !3003
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 244) #5, !dbg !3004
  tail call void @BtlChar_ResetLook(ptr noundef %0) #5, !dbg !3005
  tail call void @ChrCam_RequestCut(ptr noundef %0, i32 noundef 1, i32 noundef 2) #5, !dbg !3006
  br label %63, !dbg !3007

13:                                               ; preds = %2
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 2404, !dbg !3008
  %15 = load i32, ptr %14, align 4, !dbg !3008
  %16 = icmp eq i32 %15, 1, !dbg !3010
  br i1 %16, label %17, label %31, !dbg !3011

17:                                               ; preds = %13
  tail call void @BtlChar_PlayVoice(ptr noundef nonnull %0, i32 noundef 16) #5, !dbg !3012
  %18 = load i32, ptr %0, align 4, !dbg !3014
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 3292, !dbg !3015
  %20 = load i32, ptr %19, align 4, !dbg !3015
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 3296, !dbg !3016
  %22 = load i32, ptr %21, align 4, !dbg !3016
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 3300, !dbg !3017
  %24 = load i32, ptr %23, align 4, !dbg !3017
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 3304, !dbg !3018
  %26 = load i32, ptr %25, align 4, !dbg !3018
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 3308, !dbg !3019
  %28 = load i32, ptr %27, align 4, !dbg !3019
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 3312, !dbg !3020
  %30 = load i32, ptr %29, align 4, !dbg !3020
  tail call void @BtlChange_RequestChara(i32 noundef %18, i32 noundef %20, i32 noundef %22, i32 noundef %24, i32 noundef %26, i32 noundef %28, i32 noundef %30) #5, !dbg !3021
  br label %31, !dbg !3022

31:                                               ; preds = %17, %13
  %32 = tail call i32 @BtlAnim_GetId(ptr noundef nonnull %0) #5, !dbg !3023
  switch i32 %32, label %62 [
    i32 238, label %33
    i32 47, label %39
  ], !dbg !3024

33:                                               ; preds = %31
  %34 = tail call i32 @BtlAnim_Advance(ptr noundef nonnull %0, i32 noundef 0) #5, !dbg !3025
  %35 = icmp eq i32 %34, 0, !dbg !3026
  br i1 %35, label %38, label %36, !dbg !3027

36:                                               ; preds = %33
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 51) #5, !dbg !3028
  tail call void @BtlAnim_RequestSubToMain(ptr noundef nonnull %0) #5, !dbg !3029
  tail call void @BtlAnim_SetBlend(ptr noundef nonnull %0, float noundef 0x3FC3333320000000) #5, !dbg !3030
  %37 = tail call i32 @BtlParam_GetDashSound(ptr noundef nonnull %0) #5, !dbg !3031
    #dbg_value(i32 %37, !2978, !DIExpression(), !3032)
    #dbg_value(ptr %0, !2985, !DIExpression(), !3032)
  tail call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef %37) #5, !dbg !3033
  br label %38, !dbg !3034

38:                                               ; preds = %36, %33
  tail call void @BtlMove_Fall(ptr noundef nonnull %0) #5, !dbg !3035
  br label %62, !dbg !3036

39:                                               ; preds = %31
  tail call void @BtlAnim_AdvanceLoop(ptr noundef nonnull %0, i32 noundef 0) #5, !dbg !3037
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 24) #5, !dbg !3038
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 4) #5, !dbg !3039
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 58) #5, !dbg !3040
  %40 = load i32, ptr addrspace(271) %4, align 4, !dbg !3041
  %41 = add nsw i32 %40, 1, !dbg !3043
  store i32 %41, ptr addrspace(271) %4, align 4, !dbg !3044
  %42 = icmp slt i32 %40, 14, !dbg !3045
  br i1 %42, label %43, label %44, !dbg !3046

43:                                               ; preds = %39
  tail call void @BtlMove_MoveVertical(ptr noundef nonnull %0, float noundef 0xC02284BD80000000, float noundef 1.000000e+04) #5, !dbg !3047
  br label %45, !dbg !3049

44:                                               ; preds = %39
  tail call void @BtlMove_BrakeVertical(ptr noundef nonnull %0) #5, !dbg !3050
  br label %45

45:                                               ; preds = %44, %43
  %46 = load i32, ptr addrspace(271) %4, align 4, !dbg !3052
  %47 = icmp eq i32 %46, 15, !dbg !3054
  br i1 %47, label %48, label %50, !dbg !3055

48:                                               ; preds = %45
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 12) #5, !dbg !3056
  tail call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef 32) #5, !dbg !3058
  %49 = load i32, ptr addrspace(271) %4, align 4, !dbg !3059
  br label %50, !dbg !3061

50:                                               ; preds = %48, %45
  %51 = phi i32 [ %49, %48 ], [ %46, %45 ], !dbg !3059
  %52 = icmp sgt i32 %51, 15, !dbg !3062
  br i1 %52, label %53, label %62, !dbg !3063

53:                                               ; preds = %50
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 11) #5, !dbg !3064
  %54 = load i32, ptr addrspace(271) %4, align 4, !dbg !3066
  %55 = icmp sgt i32 %54, 45, !dbg !3068
  br i1 %55, label %56, label %62, !dbg !3069

56:                                               ; preds = %53
  %57 = load i32, ptr %0, align 4, !dbg !3070
  %58 = tail call i32 @BtlChange_IsLoadedFor(i32 noundef %57) #5, !dbg !3071
  %59 = icmp eq i32 %58, 0, !dbg !3072
  br i1 %59, label %62, label %60, !dbg !3073

60:                                               ; preds = %56
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef 244) #5, !dbg !3074
  %61 = load i32, ptr %0, align 4, !dbg !3076
  tail call void @BtlChange_SetReady(i32 noundef %61) #5, !dbg !3077
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 5) #5, !dbg !3078
  store i32 0, ptr addrspace(271) %4, align 4, !dbg !3079
  br label %62, !dbg !3080

62:                                               ; preds = %50, %53, %56, %60, %31, %38
  tail call void @BtlMove_Step(ptr noundef nonnull %0, i32 noundef 6, i32 noundef 5, i32 noundef 7, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #5, !dbg !3081
  tail call void @BtlActChange_SetFlags(ptr noundef nonnull %0) #7, !dbg !3082
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 301) #5, !dbg !3083
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 308) #5, !dbg !3084
  br label %63, !dbg !3085

63:                                               ; preds = %5, %2, %62
  ret i32 undef, !dbg !3086
}

; Function Attrs: noimplicitfloat
declare !dbg !3087 dso_local void @BtlAnim_SetBlend(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3088 dso_local void @BtlMove_Fall(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_SwitchArriveWait(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !3089 {
    #dbg_value(ptr %0, !3091, !DIExpression(), !3093)
    #dbg_value(i32 %1, !3092, !DIExpression(), !3093)
  switch i32 %1, label %7 [
    i32 0, label %3
    i32 1, label %5
    i32 2, label %6
  ], !dbg !3094

3:                                                ; preds = %2
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 0, float noundef 0.000000e+00) #5, !dbg !3096
  %4 = load i32, ptr %0, align 4, !dbg !3098
  tail call void @BtlChange_SetDone(i32 noundef %4) #5, !dbg !3099
  br label %7, !dbg !3100

5:                                                ; preds = %2
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 5, i32 noundef 7, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #5, !dbg !3102
  tail call void @BtlActChange_SetFlags(ptr noundef %0) #5, !dbg !3104
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 301) #5, !dbg !3105
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 308) #5, !dbg !3106
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 11) #5, !dbg !3107
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 204) #5, !dbg !3108
  br label %7, !dbg !3109

6:                                                ; preds = %2
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 245) #5, !dbg !3111
  br label %7, !dbg !3113

7:                                                ; preds = %5, %3, %2, %6
  ret i32 undef, !dbg !3114
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_SwitchArriveLand(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !3115 {
    #dbg_value(ptr %0, !3117, !DIExpression(), !3120)
    #dbg_value(i32 %1, !3118, !DIExpression(), !3120)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 984, !dbg !3121
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !3122
    #dbg_value(ptr addrspace(271) %4, !3119, !DIExpression(), !3120)
  switch i32 %1, label %47 [
    i32 0, label %5
    i32 1, label %6
    i32 2, label %29
    i32 3, label %38
  ], !dbg !3123

5:                                                ; preds = %2
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 45, float noundef 0.000000e+00) #5, !dbg !3125
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 244) #5, !dbg !3127
  tail call void @ChrCam_RequestCut(ptr noundef %0, i32 noundef 1, i32 noundef 3) #5, !dbg !3128
  br label %47, !dbg !3129

6:                                                ; preds = %2
  %7 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !3131
  switch i32 %7, label %28 [
    i32 45, label %8
    i32 38, label %19
    i32 0, label %19
  ], !dbg !3133

8:                                                ; preds = %6
  %9 = load i32, ptr addrspace(271) %4, align 4, !dbg !3134
  %10 = add nsw i32 %9, 1, !dbg !3137
  store i32 %10, ptr addrspace(271) %4, align 4, !dbg !3138
  %11 = icmp sgt i32 %9, 6, !dbg !3139
  br i1 %11, label %12, label %16, !dbg !3140

12:                                               ; preds = %8
  %13 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef 0, float noundef 0x3FC3333320000000, i32 noundef 0) #5, !dbg !3141
  %14 = icmp eq i32 %13, 0, !dbg !3144
  br i1 %14, label %16, label %15, !dbg !3145

15:                                               ; preds = %12
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 13) #5, !dbg !3146
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 32) #5, !dbg !3148
  tail call void @BtlChar_PlayVoice(ptr noundef %0, i32 noundef 15) #5, !dbg !3149
  br label %16, !dbg !3150

16:                                               ; preds = %12, %15, %8
  %17 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #5, !dbg !3151
  %18 = fcmp olt float %17, 5.000000e-01, !dbg !3153
  br i1 %18, label %26, label %28, !dbg !3154

19:                                               ; preds = %6, %6
  %20 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #5, !dbg !3155
  %21 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #5, !dbg !3156
  %22 = fcmp ogt float %21, 0x3FC9999980000000, !dbg !3158
  br i1 %22, label %23, label %28, !dbg !3159

23:                                               ; preds = %19
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !3160
  store i32 1, ptr %24, align 4, !dbg !3162
  %25 = load i32, ptr %0, align 4, !dbg !3163
  tail call void @BtlEvent_Raise(i32 noundef %25, i32 noundef 91) #5, !dbg !3164
  br label %26, !dbg !3165

26:                                               ; preds = %16, %23
  %27 = phi i32 [ 205, %23 ], [ 11, %16 ]
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef %27) #5, !dbg !3166
  br label %28, !dbg !3167

28:                                               ; preds = %26, %19, %16, %6
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 5, i32 noundef 7, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #5, !dbg !3167
  tail call void @BtlMove_BrakeVertical(ptr noundef %0) #5, !dbg !3168
  tail call void @BtlActChange_SetFlags(ptr noundef %0) #5, !dbg !3169
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 301) #5, !dbg !3170
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 308) #5, !dbg !3171
  br label %47, !dbg !3172

29:                                               ; preds = %2
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !3174
  %31 = load i32, ptr %30, align 4, !dbg !3174
  %32 = icmp eq i32 %31, 0, !dbg !3175
  br i1 %32, label %47, label %33, !dbg !3176

33:                                               ; preds = %29
    #dbg_value(ptr %0, !1710, !DIExpression(), !3177)
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef 11) #5, !dbg !3180
  %34 = tail call i32 @BtlAct_CheckStoryForced(ptr noundef nonnull %0) #5, !dbg !3181
  %35 = icmp eq i32 %34, 0, !dbg !3182
  br i1 %35, label %47, label %36, !dbg !3183

36:                                               ; preds = %33
  %37 = tail call i32 @BtlAct_GetQueued(ptr noundef nonnull %0) #5, !dbg !3184
    #dbg_value(i32 %37, !1711, !DIExpression(), !3185)
    #dbg_value(ptr %0, !1715, !DIExpression(), !3185)
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef %37) #5, !dbg !3186
  br label %47, !dbg !3187

38:                                               ; preds = %2
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 55) #5, !dbg !3188
  %39 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 252) #5, !dbg !3191
  %40 = icmp eq i32 %39, 0, !dbg !3193
  br i1 %40, label %41, label %45, !dbg !3194

41:                                               ; preds = %38
  %42 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 253) #5, !dbg !3195
  %43 = icmp eq i32 %42, 0, !dbg !3196
  br i1 %43, label %44, label %45, !dbg !3197

44:                                               ; preds = %41
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 245) #5, !dbg !3198
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 85) #5, !dbg !3200
  br label %45, !dbg !3201

45:                                               ; preds = %44, %41, %38
  %46 = load i32, ptr %0, align 4, !dbg !3202
  tail call void @BtlEvent_Raise(i32 noundef %46, i32 noundef 78) #5, !dbg !3203
  tail call void @BtlChar_AddStageTimer(float noundef 2.000000e+00) #5, !dbg !3204
  br label %47, !dbg !3205

47:                                               ; preds = %29, %33, %36, %28, %5, %2, %45
  ret i32 undef, !dbg !3206
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_KoSwitchLoad(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !3207 {
    #dbg_value(ptr %0, !3209, !DIExpression(), !3217)
    #dbg_value(i32 %1, !3210, !DIExpression(), !3217)
  switch i32 %1, label %51 [
    i32 0, label %3
    i32 1, label %18
    i32 3, label %50
  ], !dbg !3218

3:                                                ; preds = %2
    #dbg_value(float 0.000000e+00, !3211, !DIExpression(), !3219)
  %4 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #5, !dbg !3220
  %5 = icmp eq i32 %4, 0, !dbg !3220
  %6 = select i1 %5, i32 214, i32 216, !dbg !3221
    #dbg_value(i32 %6, !3215, !DIExpression(), !3219)
    #dbg_value(ptr %0, !3216, !DIExpression(), !3219)
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %6, float noundef 0.000000e+00) #5, !dbg !3222
  %7 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef %0) #5, !dbg !3223
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 152, !dbg !3224
  store float 0.000000e+00, ptr addrspace(271) %8, align 4, !dbg !3225
  %9 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef %0) #5, !dbg !3226
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 156, !dbg !3227
  store float 0.000000e+00, ptr addrspace(271) %10, align 4, !dbg !3228
  tail call void @BtlAct_PrepareSwitch(ptr noundef %0) #5, !dbg !3229
  %11 = tail call i32 @BtlActSwitch_SetLeaveCut(ptr noundef %0) #5, !dbg !3230
  %12 = icmp eq i32 %11, 0, !dbg !3232
  br i1 %12, label %17, label %13, !dbg !3233

13:                                               ; preds = %3
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 976, !dbg !3234
  %15 = load i32, ptr %14, align 4, !dbg !3236
  %16 = or i32 %15, 1, !dbg !3237
  store i32 %16, ptr %14, align 4, !dbg !3238
  br label %17, !dbg !3239

17:                                               ; preds = %13, %3
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 270) #5, !dbg !3240
  br label %51, !dbg !3241

18:                                               ; preds = %2
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 2404, !dbg !3243
  %20 = load i32, ptr %19, align 4, !dbg !3243
  %21 = icmp eq i32 %20, 1, !dbg !3246
  br i1 %21, label %22, label %36, !dbg !3247

22:                                               ; preds = %18
  %23 = load i32, ptr %0, align 4, !dbg !3248
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 3292, !dbg !3250
  %25 = load i32, ptr %24, align 4, !dbg !3250
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 3296, !dbg !3251
  %27 = load i32, ptr %26, align 4, !dbg !3251
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 3300, !dbg !3252
  %29 = load i32, ptr %28, align 4, !dbg !3252
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 3304, !dbg !3253
  %31 = load i32, ptr %30, align 4, !dbg !3253
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 3308, !dbg !3254
  %33 = load i32, ptr %32, align 4, !dbg !3254
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 3312, !dbg !3255
  %35 = load i32, ptr %34, align 4, !dbg !3255
  tail call void @BtlChange_RequestChara(i32 noundef %23, i32 noundef %25, i32 noundef %27, i32 noundef %29, i32 noundef %31, i32 noundef %33, i32 noundef %35) #5, !dbg !3256
  br label %44, !dbg !3257

36:                                               ; preds = %18
  %37 = icmp sgt i32 %20, 1, !dbg !3258
  br i1 %37, label %38, label %44, !dbg !3260

38:                                               ; preds = %36
  %39 = load i32, ptr %0, align 4, !dbg !3261
  %40 = tail call i32 @BtlChange_IsLoadedFor(i32 noundef %39) #5, !dbg !3262
  %41 = icmp eq i32 %40, 0, !dbg !3263
  br i1 %41, label %44, label %42, !dbg !3264

42:                                               ; preds = %38
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef 247) #5, !dbg !3265
  %43 = load i32, ptr %0, align 4, !dbg !3267
  tail call void @BtlChange_SetReady(i32 noundef %43) #5, !dbg !3268
  br label %44, !dbg !3269

44:                                               ; preds = %36, %38, %42, %22
  tail call void @BtlAnim_AdvanceLoop(ptr noundef nonnull %0, i32 noundef 0) #5, !dbg !3270
  tail call void @BtlMove_Step(ptr noundef nonnull %0, i32 noundef 6, i32 noundef 5, i32 noundef 7, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #5, !dbg !3271
  tail call void @BtlMove_BrakeVertical(ptr noundef nonnull %0) #5, !dbg !3272
  tail call void @BtlActChange_SetFlags(ptr noundef nonnull %0) #5, !dbg !3273
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 301) #5, !dbg !3274
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 308) #5, !dbg !3275
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 976, !dbg !3276
  %46 = load i32, ptr %45, align 4, !dbg !3278
  %47 = and i32 %46, 1, !dbg !3279
  %48 = icmp eq i32 %47, 0, !dbg !3280
  br i1 %48, label %51, label %49, !dbg !3281

49:                                               ; preds = %44
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 11) #5, !dbg !3282
  br label %51, !dbg !3284

50:                                               ; preds = %2
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 55) #5, !dbg !3285
  br label %51, !dbg !3288

51:                                               ; preds = %49, %44, %17, %2, %50
  ret i32 undef, !dbg !3289
}

; Function Attrs: noimplicitfloat
declare !dbg !3290 dso_local void @BtlAct_PrepareSwitch(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3291 dso_local void @BtlChar_ClearFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_KoSwitchEnterWait(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !3292 {
    #dbg_value(ptr %0, !3294, !DIExpression(), !3296)
    #dbg_value(i32 %1, !3295, !DIExpression(), !3296)
  switch i32 %1, label %7 [
    i32 0, label %3
    i32 1, label %5
    i32 2, label %6
  ], !dbg !3297

3:                                                ; preds = %2
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 0, float noundef 0.000000e+00) #5, !dbg !3299
  %4 = load i32, ptr %0, align 4, !dbg !3301
  tail call void @BtlChange_SetDone(i32 noundef %4) #5, !dbg !3302
  tail call void @BtlActSwitch_SaveEntryPlacement(ptr noundef nonnull %0) #5, !dbg !3303
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 245) #5, !dbg !3304
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 85) #5, !dbg !3305
  br label %7, !dbg !3306

5:                                                ; preds = %2
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 5, i32 noundef 7, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #5, !dbg !3308
  tail call void @BtlActChange_SetFlags(ptr noundef %0) #5, !dbg !3310
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 301) #5, !dbg !3311
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 308) #5, !dbg !3312
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 11) #5, !dbg !3313
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 204) #5, !dbg !3314
  br label %7, !dbg !3315

6:                                                ; preds = %2
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 248) #5, !dbg !3317
  br label %7, !dbg !3319

7:                                                ; preds = %5, %3, %2, %6
  ret i32 undef, !dbg !3320
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_KoSwitchFlyIn(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !3321 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !3338
    #dbg_assign(i1 poison, !3325, !DIExpression(), !3338, ptr %3, !DIExpression(), !3339)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !3340
    #dbg_assign(i1 poison, !3326, !DIExpression(), !3340, ptr %4, !DIExpression(), !3339)
    #dbg_value(ptr %0, !3323, !DIExpression(), !3339)
    #dbg_value(i32 %1, !3324, !DIExpression(), !3339)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #6, !dbg !3341
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #6, !dbg !3342
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 984, !dbg !3343
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !3344
    #dbg_value(ptr addrspace(271) %6, !3327, !DIExpression(), !3339)
  switch i32 %1, label %44 [
    i32 0, label %7
    i32 1, label %10
    i32 2, label %17
  ], !dbg !3345

7:                                                ; preds = %2
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 25, float noundef 0.000000e+00) #5, !dbg !3346
  %8 = load i32, ptr %0, align 4, !dbg !3347
  call void @BtlStage_GetStartPlace(i32 noundef %8, ptr noundef nonnull %3, ptr noundef nonnull %4, i32 noundef 0) #5, !dbg !3348
  call void @BtlMove_TurnToPoint(ptr noundef nonnull %0, ptr noundef nonnull %3, float noundef 0x400921FB40000000, float noundef 0x400921FB40000000) #5, !dbg !3349
  call void @BtlMove_TurnModelYaw(ptr noundef nonnull %0, float noundef 0x400921FB40000000, float noundef 1.000000e+00) #5, !dbg !3350
  %9 = call i32 @BtlParam_GetDashSound(ptr noundef nonnull %0) #5, !dbg !3351
    #dbg_value(i32 %9, !3328, !DIExpression(), !3352)
    #dbg_value(ptr %0, !3332, !DIExpression(), !3352)
  call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef %9) #5, !dbg !3353
  call void @BtlActSwitch_SetEnterCut(ptr noundef nonnull %0) #5, !dbg !3354
  br label %44, !dbg !3355

10:                                               ; preds = %2
  %11 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !3357
  switch i32 %11, label %16 [
    i32 25, label %12
    i32 45, label %13
    i32 0, label %15
  ], !dbg !3359

12:                                               ; preds = %10
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #5, !dbg !3360
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 6, i32 noundef 3, float noundef 0x403725ED00000000, float noundef 0x3FEDA12F20000000) #5, !dbg !3362
  tail call void @BtlMove_BrakeVertical(ptr noundef %0) #5, !dbg !3363
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 9) #5, !dbg !3364
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 4) #5, !dbg !3365
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 10) #5, !dbg !3366
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 58) #5, !dbg !3367
  br label %16, !dbg !3368

13:                                               ; preds = %10
  %14 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef 0, float noundef 0x3FC3333320000000, i32 noundef 1) #5, !dbg !3369
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 5, i32 noundef 3, float noundef 0.000000e+00, float noundef 1.000000e+04) #5, !dbg !3370
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #5, !dbg !3371
  br label %16, !dbg !3372

15:                                               ; preds = %10
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #5, !dbg !3373
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 5, i32 noundef 3, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #5, !dbg !3374
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #5, !dbg !3375
  br label %16, !dbg !3376

16:                                               ; preds = %10, %15, %13, %12
  tail call void @BtlActChange_SetFlags(ptr noundef %0) #5, !dbg !3377
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 301) #5, !dbg !3378
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 308) #5, !dbg !3379
  br label %44, !dbg !3380

17:                                               ; preds = %2
  %18 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !3381
  switch i32 %18, label %44 [
    i32 25, label %19
    i32 0, label %32
  ], !dbg !3382

19:                                               ; preds = %17
  %20 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 15) #5, !dbg !3383
  %21 = icmp ne i32 %20, 0, !dbg !3384
    #dbg_value(i1 %21, !3333, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !3385)
  %22 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 31) #5, !dbg !3386
  %23 = icmp eq i32 %22, 0, !dbg !3388
  br i1 %23, label %28, label %24, !dbg !3389

24:                                               ; preds = %19
  %25 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 32) #5, !dbg !3390
  %26 = icmp eq i32 %25, 0, !dbg !3391
  %27 = select i1 %26, i1 true, i1 %21, !dbg !3392
    #dbg_value(i1 %27, !3333, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !3385)
  br i1 %27, label %29, label %44, !dbg !3393

28:                                               ; preds = %19
    #dbg_value(i1 %21, !3333, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !3385)
  br i1 %21, label %29, label %44, !dbg !3395

29:                                               ; preds = %24, %28
  tail call void @BtlAnim_Request(ptr noundef %0, i32 noundef 45, float noundef 0x3FC3333320000000) #5, !dbg !3396
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 53) #5, !dbg !3398
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 37) #5, !dbg !3399
  tail call void @BtlChar_PlayVoice(ptr noundef %0, i32 noundef 15) #5, !dbg !3400
  %30 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef %0) #5, !dbg !3401
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 152, !dbg !3402
  store float 0.000000e+00, ptr addrspace(271) %31, align 4, !dbg !3403
  tail call void @ChrCam_AddShake(ptr noundef %0, float noundef 3.000000e+00, float noundef 0x3FE6666660000000) #5, !dbg !3404
  tail call void @BtlChar_Vibrate(ptr noundef %0, float noundef 1.000000e+00, float noundef 5.000000e-01) #5, !dbg !3405
  br label %44, !dbg !3406

32:                                               ; preds = %17
  %33 = load i32, ptr addrspace(271) %6, align 4, !dbg !3407
  %34 = add nsw i32 %33, 1, !dbg !3409
  store i32 %34, ptr addrspace(271) %6, align 4, !dbg !3410
  %35 = icmp eq i32 %34, 30, !dbg !3411
  br i1 %35, label %36, label %39, !dbg !3412

36:                                               ; preds = %32
  %37 = load i32, ptr %0, align 4, !dbg !3413
  tail call void @BtlEvent_Raise(i32 noundef %37, i32 noundef 91) #5, !dbg !3415
  %38 = load i32, ptr addrspace(271) %6, align 4, !dbg !3416
  br label %39, !dbg !3418

39:                                               ; preds = %36, %32
  %40 = phi i32 [ %38, %36 ], [ %34, %32 ], !dbg !3416
  %41 = icmp sgt i32 %40, 30, !dbg !3419
  br i1 %41, label %42, label %44, !dbg !3420

42:                                               ; preds = %39
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 249) #5, !dbg !3421
  %43 = load i32, ptr %0, align 4, !dbg !3423
  tail call void @BtlEvent_Raise(i32 noundef %43, i32 noundef 78) #5, !dbg !3424
  br label %44, !dbg !3425

44:                                               ; preds = %24, %16, %7, %28, %29, %2, %17, %42, %39
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #6, !dbg !3426
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6, !dbg !3426
  ret i32 undef, !dbg !3427
}

; Function Attrs: noimplicitfloat
declare !dbg !3428 dso_local void @BtlMove_TurnToPoint(ptr noundef, ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3431 dso_local void @BtlMove_TurnModelYaw(ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_RoundReset(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !3432 {
    #dbg_value(ptr %0, !3434, !DIExpression(), !3436)
    #dbg_value(i32 %1, !3435, !DIExpression(), !3436)
  switch i32 %1, label %9 [
    i32 2, label %3
    i32 3, label %8
  ], !dbg !3437

3:                                                ; preds = %2
    #dbg_value(ptr %0, !1710, !DIExpression(), !3439)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #5, !dbg !3442
  %4 = tail call i32 @BtlAct_CheckStoryForced(ptr noundef %0) #5, !dbg !3443
  %5 = icmp eq i32 %4, 0, !dbg !3444
  br i1 %5, label %9, label %6, !dbg !3445

6:                                                ; preds = %3
  %7 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #5, !dbg !3446
    #dbg_value(i32 %7, !1711, !DIExpression(), !3447)
    #dbg_value(ptr %0, !1715, !DIExpression(), !3447)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %7) #5, !dbg !3448
  br label %9, !dbg !3449

8:                                                ; preds = %2
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 5) #5, !dbg !3450
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 213) #5, !dbg !3453
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 205) #5, !dbg !3454
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 55) #5, !dbg !3455
  tail call void @BtlChar_AddStageTimer(float noundef 2.000000e+00) #5, !dbg !3456
  br label %9, !dbg !3457

9:                                                ; preds = %6, %3, %2, %8
  ret i32 undef, !dbg !3458
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlSkill_PlayAnim(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !3459 {
    #dbg_value(ptr %0, !3461, !DIExpression(), !3464)
    #dbg_value(i32 %1, !3462, !DIExpression(), !3464)
    #dbg_value(i32 0, !3463, !DIExpression(), !3464)
  %3 = icmp eq i32 %1, 1, !dbg !3465
  %4 = select i1 %3, i32 260, i32 0, !dbg !3465
  %5 = icmp eq i32 %1, 0, !dbg !3465
  %6 = select i1 %5, i32 259, i32 %4, !dbg !3465
    #dbg_value(i32 %6, !3463, !DIExpression(), !3464)
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %6, float noundef 0x3FC3333320000000) #5, !dbg !3466
  ret void, !dbg !3467
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlSkill_SetFxBit(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !3468 {
    #dbg_value(ptr %0, !3470, !DIExpression(), !3473)
    #dbg_value(i32 %1, !3471, !DIExpression(), !3473)
    #dbg_value(i32 0, !3472, !DIExpression(), !3473)
  %3 = icmp eq i32 %1, 1, !dbg !3474
  %4 = select i1 %3, i32 61, i32 0, !dbg !3474
  %5 = icmp eq i32 %1, 0, !dbg !3474
  %6 = select i1 %5, i32 60, i32 %4, !dbg !3474
    #dbg_value(i32 %6, !3472, !DIExpression(), !3473)
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef %6) #5, !dbg !3475
  ret void, !dbg !3476
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlSkill_SetFlag(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !3477 {
    #dbg_value(ptr %0, !3479, !DIExpression(), !3482)
    #dbg_value(i32 %1, !3480, !DIExpression(), !3482)
    #dbg_value(i32 0, !3481, !DIExpression(), !3482)
  %3 = icmp eq i32 %1, 1, !dbg !3483
  %4 = select i1 %3, i32 223, i32 0, !dbg !3483
  %5 = icmp eq i32 %1, 0, !dbg !3483
  %6 = select i1 %5, i32 222, i32 %4, !dbg !3483
    #dbg_value(i32 %6, !3481, !DIExpression(), !3482)
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef %6) #5, !dbg !3484
  ret void, !dbg !3485
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlSkill_Apply(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !3486 {
    #dbg_value(ptr %0, !3488, !DIExpression(), !3507)
    #dbg_value(i32 %1, !3489, !DIExpression(), !3507)
  %3 = icmp ne i32 %1, 0, !dbg !3508
  %4 = zext i1 %3 to i32, !dbg !3509
    #dbg_value(i32 %4, !3490, !DIExpression(), !3507)
  %5 = tail call i32 @BtlSkill_GetId(ptr noundef %0, i32 noundef %1) #5, !dbg !3510
    #dbg_value(i32 %5, !3491, !DIExpression(), !3507)
  %6 = tail call i32 @BtlSkill_GetFlags(ptr noundef %0, i32 noundef %1) #5, !dbg !3511
    #dbg_value(i32 %6, !3492, !DIExpression(), !3507)
  %7 = tail call i32 @BtlSkill_GetBlastCost(ptr noundef %0, i32 noundef %1) #5, !dbg !3512
  %8 = tail call i32 @BtlSkill_GetHealthChange(ptr noundef %0, i32 noundef %1) #5, !dbg !3513
    #dbg_value(i32 %8, !3493, !DIExpression(), !3507)
  %9 = tail call i32 @BtlSkill_GetKiChange(ptr noundef %0, i32 noundef %1) #5, !dbg !3514
    #dbg_value(i32 %9, !3494, !DIExpression(), !3507)
  %10 = tail call i32 @BtlSkill_GetFrames(ptr noundef %0, i32 noundef %1) #5, !dbg !3515
    #dbg_value(i32 %10, !3495, !DIExpression(), !3507)
  %11 = tail call i32 @BtlSkill_GetStatKind(ptr noundef %0, i32 noundef %1) #5, !dbg !3516
    #dbg_value(i32 %11, !3496, !DIExpression(), !3507)
  %12 = tail call i32 @BtlSkill_GetStatLevel0(ptr noundef %0, i32 noundef %1) #5, !dbg !3517
    #dbg_value(i32 %12, !3497, !DIExpression(), !3507)
  %13 = tail call i32 @BtlSkill_GetStatLevel1(ptr noundef %0, i32 noundef %1) #5, !dbg !3518
    #dbg_value(i32 %13, !3498, !DIExpression(), !3507)
  %14 = tail call i32 @BtlSkill_GetStatLevel2(ptr noundef %0, i32 noundef %1) #5, !dbg !3519
    #dbg_value(i32 %14, !3499, !DIExpression(), !3507)
  %15 = tail call i32 @BtlSkill_GetStatLevel3(ptr noundef %0, i32 noundef %1) #5, !dbg !3520
    #dbg_value(i32 %15, !3500, !DIExpression(), !3507)
  %16 = tail call i32 @BtlSkill_GetValE(ptr noundef %0, i32 noundef %1) #5, !dbg !3521
    #dbg_value(i32 %16, !3501, !DIExpression(), !3507)
  %17 = tail call i32 @BtlSkill_GetValF(ptr noundef %0, i32 noundef %1) #5, !dbg !3522
    #dbg_value(i32 %17, !3502, !DIExpression(), !3507)
  %18 = lshr i32 %6, 8, !dbg !3523
  %19 = and i32 %18, 1, !dbg !3524
    #dbg_value(i32 %19, !3503, !DIExpression(), !3507)
  switch i32 %5, label %57 [
    i32 12, label %20
    i32 50, label %20
    i32 51, label %30
    i32 55, label %33
    i32 23, label %43
    i32 24, label %44
    i32 65, label %52
  ], !dbg !3525

20:                                               ; preds = %2, %2
  %21 = icmp eq i32 %19, 0, !dbg !3526
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 3584, !dbg !3529
  br i1 %21, label %27, label %23, !dbg !3530

23:                                               ; preds = %20
  %24 = load i32, ptr %22, align 4, !dbg !3531
  %25 = add nsw i32 %24, 1, !dbg !3533
  %26 = tail call i32 @BtlUtil_Min(i32 noundef %25, i32 noundef 3) #5, !dbg !3534
  br label %27, !dbg !3535

27:                                               ; preds = %20, %23
  %28 = phi i32 [ %26, %23 ], [ 1, %20 ]
  store i32 %28, ptr %22, align 4, !dbg !3529
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 3596, !dbg !3536
  store i32 %1, ptr %29, align 4, !dbg !3537
  br label %57, !dbg !3538

30:                                               ; preds = %2
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 3592, !dbg !3539
  store i32 %10, ptr %31, align 4, !dbg !3540
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 3596, !dbg !3541
  store i32 %1, ptr %32, align 4, !dbg !3542
  br label %57, !dbg !3543

33:                                               ; preds = %2
  %34 = icmp eq i32 %19, 0, !dbg !3544
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 3588, !dbg !3546
  br i1 %34, label %40, label %36, !dbg !3547

36:                                               ; preds = %33
  %37 = load i32, ptr %35, align 4, !dbg !3548
  %38 = add nsw i32 %37, 1, !dbg !3550
  %39 = tail call i32 @BtlUtil_Min(i32 noundef %38, i32 noundef 3) #5, !dbg !3551
  br label %40, !dbg !3552

40:                                               ; preds = %33, %36
  %41 = phi i32 [ %39, %36 ], [ 1, %33 ]
  store i32 %41, ptr %35, align 4, !dbg !3546
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 3596, !dbg !3553
  store i32 %1, ptr %42, align 4, !dbg !3554
  br label %57, !dbg !3555

43:                                               ; preds = %2
    #dbg_value(i32 -3000, !3493, !DIExpression(), !3507)
  br label %57, !dbg !3556

44:                                               ; preds = %2
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 152) #5, !dbg !3557
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 153) #5, !dbg !3558
  %45 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef %0) #5, !dbg !3559
  %46 = getelementptr inbounds nuw i8, ptr %45, i64 16, !dbg !3560
  %47 = load i32, ptr %46, align 4, !dbg !3561
    #dbg_value(i32 %47, !3494, !DIExpression(), !3507)
  %48 = icmp sgt i32 %10, 0, !dbg !3562
  br i1 %48, label %49, label %57, !dbg !3564

49:                                               ; preds = %44
  %50 = sdiv i32 %47, %10, !dbg !3565
  %51 = getelementptr inbounds nuw i8, ptr %0, i64 3600, !dbg !3567
  store i32 %50, ptr %51, align 4, !dbg !3568
  br label %57, !dbg !3569

52:                                               ; preds = %2
  %53 = getelementptr inbounds nuw i8, ptr %0, i64 3676, !dbg !3570
  %54 = load i32, ptr %53, align 4, !dbg !3570
  %55 = add nsw i32 %54, 1, !dbg !3571
  %56 = tail call i32 @BtlUtil_Clamp(i32 noundef %55, i32 noundef 0, i32 noundef 3) #5, !dbg !3572
  store i32 %56, ptr %53, align 4, !dbg !3573
  br label %57, !dbg !3574

57:                                               ; preds = %44, %49, %2, %52, %43, %40, %30, %27
  %58 = phi i32 [ %9, %2 ], [ %9, %27 ], [ %9, %30 ], [ %9, %40 ], [ %9, %43 ], [ %47, %49 ], [ %47, %44 ], [ %9, %52 ], !dbg !3507
  %59 = phi i32 [ %8, %2 ], [ %8, %27 ], [ %8, %30 ], [ %8, %40 ], [ -3000, %43 ], [ %8, %49 ], [ %8, %44 ], [ %8, %52 ], !dbg !3507
    #dbg_value(i32 %59, !3493, !DIExpression(), !3507)
    #dbg_value(i32 %58, !3494, !DIExpression(), !3507)
  %60 = and i32 %6, 512, !dbg !3575
  %61 = icmp eq i32 %60, 0, !dbg !3577
  br i1 %61, label %66, label %62, !dbg !3578

62:                                               ; preds = %57
  %63 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef %0) #5, !dbg !3579
  %64 = getelementptr inbounds nuw i8, ptr %63, i64 16, !dbg !3581
  %65 = load i32, ptr %64, align 4, !dbg !3582
    #dbg_value(i32 %65, !3494, !DIExpression(), !3507)
  tail call void @BtlMember_AddMaxPower(ptr noundef %0, i32 noundef 30000) #5, !dbg !3583
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 6) #5, !dbg !3584
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 187) #5, !dbg !3585
  br label %66, !dbg !3586

66:                                               ; preds = %62, %57
  %67 = phi i32 [ %65, %62 ], [ %58, %57 ], !dbg !3507
    #dbg_value(i32 %67, !3494, !DIExpression(), !3507)
  %68 = and i32 %6, 8388608, !dbg !3587
  %69 = icmp eq i32 %68, 0, !dbg !3589
  br i1 %69, label %71, label %70, !dbg !3590

70:                                               ; preds = %66
  tail call void @BtlStat_SetPenalty(ptr noundef %0, i32 noundef 2, i32 noundef %4, i32 noundef -10) #5, !dbg !3591
  br label %71, !dbg !3593

71:                                               ; preds = %70, %66
  %72 = and i32 %6, 2048, !dbg !3594
  %73 = icmp eq i32 %72, 0, !dbg !3596
  br i1 %73, label %81, label %74, !dbg !3597

74:                                               ; preds = %71
  switch i32 %11, label %81 [
    i32 3, label %76
    i32 1, label %77
    i32 2, label %75
  ], !dbg !3598

75:                                               ; preds = %74
  br label %77, !dbg !3600

76:                                               ; preds = %74
  br label %77, !dbg !3602

77:                                               ; preds = %74, %76, %75
  %78 = phi i64 [ 3636, %76 ], [ 3632, %75 ], [ 3604, %74 ]
  %79 = phi i32 [ 1, %76 ], [ 1, %75 ], [ %10, %74 ]
  %80 = getelementptr inbounds nuw i8, ptr %0, i64 %78, !dbg !3603
  store i32 %79, ptr %80, align 4, !dbg !3603
  br label %81, !dbg !3604

81:                                               ; preds = %77, %74, %71
  %82 = and i32 %6, 1024, !dbg !3604
  %83 = icmp eq i32 %82, 0, !dbg !3606
  br i1 %83, label %86, label %84, !dbg !3607

84:                                               ; preds = %81
  %85 = getelementptr inbounds nuw i8, ptr %0, i64 3608, !dbg !3608
  store i32 %10, ptr %85, align 4, !dbg !3610
  br label %86, !dbg !3611

86:                                               ; preds = %84, %81
  %87 = icmp sgt i32 %59, 0, !dbg !3612
  br i1 %87, label %88, label %89, !dbg !3614

88:                                               ; preds = %86
  tail call void @BtlMember_AddHealth(ptr noundef %0, i32 noundef %59) #5, !dbg !3615
  br label %93, !dbg !3617

89:                                               ; preds = %86
  %90 = icmp slt i32 %59, 0, !dbg !3619
  br i1 %90, label %91, label %93, !dbg !3620

91:                                               ; preds = %89
  %92 = sub nsw i32 0, %59, !dbg !3621
  tail call void @BtlMember_Damage(ptr noundef %0, i32 noundef %92, i32 noundef 1051) #5, !dbg !3623
  br label %93, !dbg !3624

93:                                               ; preds = %88, %91, %89
  %94 = icmp sgt i32 %67, 0, !dbg !3625
  br i1 %94, label %95, label %97, !dbg !3627

95:                                               ; preds = %93
  %96 = tail call i32 @BtlMember_AddKi(ptr noundef %0, i32 noundef %67) #5, !dbg !3628
  br label %102, !dbg !3630

97:                                               ; preds = %93
  %98 = icmp slt i32 %67, 0, !dbg !3632
  br i1 %98, label %99, label %102, !dbg !3633

99:                                               ; preds = %97
  %100 = sub nsw i32 0, %67, !dbg !3634
  %101 = tail call i32 @BtlMember_SpendKi(ptr noundef %0, i32 noundef %100, i32 noundef 1) #5, !dbg !3636
  br label %102, !dbg !3637

102:                                              ; preds = %95, %99, %97
  switch i32 %11, label %108 [
    i32 0, label %103
    i32 1, label %104
    i32 2, label %105
    i32 3, label %106
    i32 4, label %107
  ], !dbg !3638

103:                                              ; preds = %102
  tail call void @BtlStat_SetBase(ptr noundef %0, i32 noundef 0, i32 noundef %4, i32 noundef %12, i32 noundef %19) #5, !dbg !3639
  tail call void @BtlStat_SetBase(ptr noundef %0, i32 noundef 1, i32 noundef %4, i32 noundef %13, i32 noundef %19) #5, !dbg !3641
  tail call void @BtlStat_SetBase(ptr noundef %0, i32 noundef 2, i32 noundef %4, i32 noundef %14, i32 noundef %19) #5, !dbg !3642
  tail call void @BtlStat_SetBase(ptr noundef %0, i32 noundef 3, i32 noundef %4, i32 noundef %15, i32 noundef %19) #5, !dbg !3643
  br label %108, !dbg !3644

104:                                              ; preds = %102
  tail call void @BtlStat_SetTimed(ptr noundef %0, i32 noundef 0, i32 noundef %4, i32 noundef %12, i32 noundef %19, i32 noundef %10) #5, !dbg !3645
  tail call void @BtlStat_SetTimed(ptr noundef %0, i32 noundef 1, i32 noundef %4, i32 noundef %13, i32 noundef %19, i32 noundef %10) #5, !dbg !3646
  tail call void @BtlStat_SetTimed(ptr noundef %0, i32 noundef 2, i32 noundef %4, i32 noundef %14, i32 noundef %19, i32 noundef %10) #5, !dbg !3647
  tail call void @BtlStat_SetTimed(ptr noundef %0, i32 noundef 3, i32 noundef %4, i32 noundef %15, i32 noundef %19, i32 noundef %10) #5, !dbg !3648
  br label %108, !dbg !3649

105:                                              ; preds = %102
  tail call void @BtlStat_SetKind2(ptr noundef %0, i32 noundef 0, i32 noundef %4, i32 noundef %12, i32 noundef %19) #5, !dbg !3650
  tail call void @BtlStat_SetKind2(ptr noundef %0, i32 noundef 1, i32 noundef %4, i32 noundef %13, i32 noundef %19) #5, !dbg !3651
  tail call void @BtlStat_SetKind2(ptr noundef %0, i32 noundef 2, i32 noundef %4, i32 noundef %14, i32 noundef %19) #5, !dbg !3652
  tail call void @BtlStat_SetKind2(ptr noundef %0, i32 noundef 3, i32 noundef %4, i32 noundef %15, i32 noundef %19) #5, !dbg !3653
  br label %108, !dbg !3654

106:                                              ; preds = %102
  tail call void @BtlStat_SetKind3(ptr noundef %0, i32 noundef 0, i32 noundef %4, i32 noundef %12, i32 noundef %19) #5, !dbg !3655
  tail call void @BtlStat_SetKind3(ptr noundef %0, i32 noundef 1, i32 noundef %4, i32 noundef %13, i32 noundef %19) #5, !dbg !3656
  tail call void @BtlStat_SetKind3(ptr noundef %0, i32 noundef 2, i32 noundef %4, i32 noundef %14, i32 noundef %19) #5, !dbg !3657
  tail call void @BtlStat_SetKind3(ptr noundef %0, i32 noundef 3, i32 noundef %4, i32 noundef %15, i32 noundef %19) #5, !dbg !3658
  br label %108, !dbg !3659

107:                                              ; preds = %102
  tail call void @BtlStat_SetKind4(ptr noundef %0, i32 noundef 0, i32 noundef %4, i32 noundef %12, i32 noundef %19) #5, !dbg !3660
  tail call void @BtlStat_SetKind4(ptr noundef %0, i32 noundef 1, i32 noundef %4, i32 noundef %13, i32 noundef %19) #5, !dbg !3661
  tail call void @BtlStat_SetKind4(ptr noundef %0, i32 noundef 2, i32 noundef %4, i32 noundef %14, i32 noundef %19) #5, !dbg !3662
  tail call void @BtlStat_SetKind4(ptr noundef %0, i32 noundef 3, i32 noundef %4, i32 noundef %15, i32 noundef %19) #5, !dbg !3663
  br label %108, !dbg !3664

108:                                              ; preds = %102, %107, %106, %105, %104, %103
  %109 = icmp sgt i32 %16, 0, !dbg !3665
  br i1 %109, label %110, label %113, !dbg !3667

110:                                              ; preds = %108
  %111 = getelementptr inbounds nuw i8, ptr %0, i64 3616, !dbg !3668
  store i32 %16, ptr %111, align 4, !dbg !3670
  %112 = getelementptr inbounds nuw i8, ptr %0, i64 3612, !dbg !3671
  store i32 %10, ptr %112, align 4, !dbg !3672
  br label %113, !dbg !3673

113:                                              ; preds = %110, %108
  %114 = icmp sgt i32 %17, 0, !dbg !3674
  br i1 %114, label %115, label %118, !dbg !3676

115:                                              ; preds = %113
  %116 = getelementptr inbounds nuw i8, ptr %0, i64 3624, !dbg !3677
  store i32 %17, ptr %116, align 4, !dbg !3679
  %117 = getelementptr inbounds nuw i8, ptr %0, i64 3620, !dbg !3680
  store i32 %10, ptr %117, align 4, !dbg !3681
  br label %118, !dbg !3682

118:                                              ; preds = %115, %113
  %119 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef %0) #5, !dbg !3683
  %120 = getelementptr inbounds nuw i8, ptr %119, i64 56, !dbg !3684
  %121 = sext i32 %1 to i64, !dbg !3683
  %122 = getelementptr inbounds i32, ptr %120, i64 %121, !dbg !3683
  %123 = load i32, ptr %122, align 4, !dbg !3685
  %124 = add nsw i32 %123, 1, !dbg !3686
  store i32 %124, ptr %122, align 4, !dbg !3687
  %125 = icmp eq i32 %11, 0, !dbg !3688
  br i1 %125, label %130, label %126, !dbg !3690

126:                                              ; preds = %118
  %127 = getelementptr inbounds nuw i8, ptr %0, i64 3640, !dbg !3691
  %128 = zext i1 %3 to i64, !dbg !3693
  %129 = getelementptr inbounds nuw i32, ptr %127, i64 %128, !dbg !3693
  store i32 1, ptr %129, align 4, !dbg !3694
  br label %130, !dbg !3695

130:                                              ; preds = %126, %118
  %131 = tail call i32 @BtlSkill_GetBlastCost(ptr noundef %0, i32 noundef %1) #5, !dbg !3696
    #dbg_value(i32 %131, !3504, !DIExpression(), !3697)
    #dbg_value(ptr %0, !3506, !DIExpression(), !3697)
  tail call void @BtlMember_SubBlast(ptr noundef %0, i32 noundef %131) #5, !dbg !3698
  ret void, !dbg !3699
}

; Function Attrs: noimplicitfloat
declare !dbg !3700 dso_local i32 @BtlSkill_GetId(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3701 dso_local i32 @BtlSkill_GetFlags(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3702 dso_local i32 @BtlSkill_GetBlastCost(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3703 dso_local i32 @BtlSkill_GetHealthChange(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3704 dso_local i32 @BtlSkill_GetKiChange(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3705 dso_local i32 @BtlSkill_GetFrames(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3706 dso_local i32 @BtlSkill_GetStatKind(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3707 dso_local i32 @BtlSkill_GetStatLevel0(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3708 dso_local i32 @BtlSkill_GetStatLevel1(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3709 dso_local i32 @BtlSkill_GetStatLevel2(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3710 dso_local i32 @BtlSkill_GetStatLevel3(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3711 dso_local i32 @BtlSkill_GetValE(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3712 dso_local i32 @BtlSkill_GetValF(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3713 dso_local i32 @BtlUtil_Min(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3716 dso_local ptr @BtlMember_GetActiveGauge(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3733 dso_local void @BtlMember_AddMaxPower(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3734 dso_local void @BtlStat_SetPenalty(ptr noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3737 dso_local void @BtlMember_AddHealth(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3738 dso_local i32 @BtlMember_AddKi(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3739 dso_local i32 @BtlMember_SpendKi(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3742 dso_local void @BtlStat_SetBase(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3745 dso_local void @BtlStat_SetTimed(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3748 dso_local void @BtlStat_SetKind2(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3749 dso_local void @BtlStat_SetKind3(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3750 dso_local void @BtlStat_SetKind4(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlSkill_UpdateTimers(ptr noundef %0) local_unnamed_addr #0 !dbg !3751 {
    #dbg_value(ptr %0, !3753, !DIExpression(), !3754)
  %2 = tail call i32 @BtlChars_IsTimeStopped() #5, !dbg !3755
  %3 = icmp eq i32 %2, 0, !dbg !3757
  br i1 %3, label %4, label %40, !dbg !3758

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 3612, !dbg !3759
  %6 = load i32, ptr %5, align 4, !dbg !3761
  %7 = add nsw i32 %6, -1, !dbg !3762
  store i32 %7, ptr %5, align 4, !dbg !3763
  %8 = icmp slt i32 %6, 1, !dbg !3764
  br i1 %8, label %9, label %11, !dbg !3765

9:                                                ; preds = %4
  store i32 0, ptr %5, align 4, !dbg !3766
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 3616, !dbg !3768
  store i32 0, ptr %10, align 4, !dbg !3769
  br label %11, !dbg !3770

11:                                               ; preds = %9, %4
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 3620, !dbg !3771
  %13 = load i32, ptr %12, align 4, !dbg !3773
  %14 = add nsw i32 %13, -1, !dbg !3774
  store i32 %14, ptr %12, align 4, !dbg !3775
  %15 = icmp slt i32 %13, 1, !dbg !3776
  br i1 %15, label %16, label %18, !dbg !3777

16:                                               ; preds = %11
  store i32 0, ptr %12, align 4, !dbg !3778
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 3624, !dbg !3780
  store i32 0, ptr %17, align 4, !dbg !3781
  br label %18, !dbg !3782

18:                                               ; preds = %16, %11
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 3604, !dbg !3783
  %20 = load i32, ptr %19, align 4, !dbg !3784
  %21 = tail call i32 @llvm.smax.i32(i32 %20, i32 1), !dbg !3785
  %22 = add nsw i32 %21, -1, !dbg !3785
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 3632, !dbg !3787
  %24 = load i32, ptr %23, align 4, !dbg !3787
  %25 = icmp eq i32 %24, 0, !dbg !3789
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 3636, !dbg !3790
  %27 = load i32, ptr %26, align 4, !dbg !3790
  %28 = icmp eq i32 %27, 0, !dbg !3792
  %29 = select i1 %28, i1 %25, i1 false, !dbg !3793
  %30 = select i1 %29, i32 %22, i32 1, !dbg !3793
  store i32 %30, ptr %19, align 4, !dbg !3794
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 3608, !dbg !3795
  %32 = load i32, ptr %31, align 4, !dbg !3796
  %33 = tail call i32 @llvm.smax.i32(i32 %32, i32 1), !dbg !3797
  %34 = add nsw i32 %33, -1, !dbg !3797
  store i32 %34, ptr %31, align 4, !dbg !3754
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 3592, !dbg !3799
  %36 = load i32, ptr %35, align 4, !dbg !3799
  %37 = icmp sgt i32 %36, 0, !dbg !3801
  br i1 %37, label %38, label %40, !dbg !3802

38:                                               ; preds = %18
  %39 = add nsw i32 %36, -1, !dbg !3803
  store i32 %39, ptr %35, align 4, !dbg !3805
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 86) #5, !dbg !3806
  br label %40, !dbg !3807

40:                                               ; preds = %1, %38, %18
  ret void, !dbg !3808
}

; Function Attrs: noimplicitfloat
declare !dbg !3809 dso_local i32 @BtlChars_IsTimeStopped() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_SkillBasic(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !3810 {
    #dbg_value(ptr %0, !3812, !DIExpression(), !3822)
    #dbg_value(i32 %1, !3813, !DIExpression(), !3822)
  %3 = tail call i32 @BtlAct_GetCurrentClass(ptr noundef %0) #5, !dbg !3823
    #dbg_value(i32 %3, !3814, !DIExpression(), !3822)
  %4 = tail call i32 @BtlSkill_GetFlags(ptr noundef %0, i32 noundef %3) #5, !dbg !3824
    #dbg_value(i32 %4, !3815, !DIExpression(), !3822)
  switch i32 %1, label %88 [
    i32 0, label %5
    i32 1, label %29
    i32 3, label %73
  ], !dbg !3825

5:                                                ; preds = %2
    #dbg_value(ptr %0, !3461, !DIExpression(), !3827)
    #dbg_value(i32 %3, !3462, !DIExpression(), !3827)
    #dbg_value(i32 0, !3463, !DIExpression(), !3827)
  %6 = icmp eq i32 %3, 1, !dbg !3830
  %7 = select i1 %6, i32 260, i32 0, !dbg !3830
  %8 = icmp eq i32 %3, 0, !dbg !3830
  %9 = select i1 %8, i32 259, i32 %7, !dbg !3830
    #dbg_value(i32 %9, !3463, !DIExpression(), !3827)
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %9, float noundef 0x3FC3333320000000) #5, !dbg !3831
    #dbg_value(ptr %0, !3470, !DIExpression(), !3832)
    #dbg_value(i32 %3, !3471, !DIExpression(), !3832)
    #dbg_value(i32 0, !3472, !DIExpression(), !3832)
  %10 = select i1 %6, i32 61, i32 0, !dbg !3834
  %11 = select i1 %8, i32 60, i32 %10, !dbg !3834
    #dbg_value(i32 %11, !3472, !DIExpression(), !3832)
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef %11) #5, !dbg !3835
    #dbg_value(ptr %0, !3479, !DIExpression(), !3836)
    #dbg_value(i32 %3, !3480, !DIExpression(), !3836)
    #dbg_value(i32 0, !3481, !DIExpression(), !3836)
  %12 = select i1 %6, i32 223, i32 0, !dbg !3838
  %13 = select i1 %8, i32 222, i32 %12, !dbg !3838
    #dbg_value(i32 %13, !3481, !DIExpression(), !3836)
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef %13) #5, !dbg !3839
  %14 = and i32 %4, 128, !dbg !3840
  %15 = icmp eq i32 %14, 0, !dbg !3842
  br i1 %15, label %16, label %17, !dbg !3843

16:                                               ; preds = %5
  tail call void @BtlSkill_Apply(ptr noundef %0, i32 noundef %3) #7, !dbg !3844
  br label %17, !dbg !3846

17:                                               ; preds = %16, %5
  %18 = and i32 %4, 2, !dbg !3847
  %19 = icmp eq i32 %18, 0, !dbg !3849
  br i1 %19, label %21, label %20, !dbg !3850

20:                                               ; preds = %17
  tail call void @BtlMove_TurnYaw(ptr noundef %0, i32 noundef 2, float noundef 0x400921FB40000000) #5, !dbg !3851
  tail call void @BtlMove_TurnPitch(ptr noundef %0, i32 noundef 5, float noundef 0x400921FB40000000) #5, !dbg !3853
  br label %21, !dbg !3854

21:                                               ; preds = %20, %17
  %22 = and i32 %4, 4, !dbg !3855
  %23 = icmp eq i32 %22, 0, !dbg !3857
  br i1 %23, label %25, label %24, !dbg !3858

24:                                               ; preds = %21
  tail call void @BtlMove_TurnYaw(ptr noundef %0, i32 noundef 2, float noundef 0x400921FB40000000) #5, !dbg !3859
  tail call void @BtlMove_TurnPitch(ptr noundef %0, i32 noundef 5, float noundef 0x400921FB40000000) #5, !dbg !3861
  tail call void @BtlMove_TurnModelYaw(ptr noundef %0, float noundef 0x400921FB40000000, float noundef 1.000000e+00) #5, !dbg !3862
  br label %25, !dbg !3863

25:                                               ; preds = %24, %21
  %26 = and i32 %4, 262144, !dbg !3864
  %27 = icmp eq i32 %26, 0, !dbg !3866
  br i1 %27, label %88, label %28, !dbg !3867

28:                                               ; preds = %25
  tail call void @ChrCam_RequestCut(ptr noundef %0, i32 noundef 1, i32 noundef 5) #5, !dbg !3868
  br label %88, !dbg !3870

29:                                               ; preds = %2
  %30 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !3871
  %31 = icmp eq i32 %30, 0, !dbg !3875
  br i1 %31, label %32, label %36, !dbg !3876

32:                                               ; preds = %29
  %33 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 15) #5, !dbg !3877
  %34 = icmp eq i32 %33, 0, !dbg !3878
  br i1 %34, label %35, label %36, !dbg !3879

35:                                               ; preds = %32
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !3880
  br label %36, !dbg !3882

36:                                               ; preds = %35, %32, %29
  %37 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #5, !dbg !3883
  %38 = icmp eq i32 %37, 0, !dbg !3885
  br i1 %38, label %44, label %39, !dbg !3886

39:                                               ; preds = %36
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #5, !dbg !3887
  %40 = and i32 %4, 128, !dbg !3889
  %41 = icmp eq i32 %40, 0, !dbg !3891
  br i1 %41, label %43, label %42, !dbg !3892

42:                                               ; preds = %39
  tail call void @BtlSkill_Apply(ptr noundef %0, i32 noundef %3) #7, !dbg !3893
  br label %43, !dbg !3895

43:                                               ; preds = %42, %39
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 154) #5, !dbg !3896
  br label %44, !dbg !3897

44:                                               ; preds = %43, %36
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 6, i32 noundef 7, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #5, !dbg !3898
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #5, !dbg !3899
  %45 = tail call i32 @BtlSkill_GetFlags(ptr noundef %0, i32 noundef %3) #5, !dbg !3900
  %46 = and i32 %45, 16777216, !dbg !3902
  %47 = icmp eq i32 %46, 0, !dbg !3903
  br i1 %47, label %49, label %48, !dbg !3904

48:                                               ; preds = %44
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 66) #5, !dbg !3905
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 67) #5, !dbg !3907
  br label %49, !dbg !3908

49:                                               ; preds = %48, %44
  %50 = tail call i32 @BtlSkill_GetFlags(ptr noundef %0, i32 noundef %3) #5, !dbg !3909
  %51 = and i32 %50, 33554432, !dbg !3911
  %52 = icmp eq i32 %51, 0, !dbg !3912
  br i1 %52, label %54, label %53, !dbg !3913

53:                                               ; preds = %49
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 68) #5, !dbg !3914
  br label %54, !dbg !3916

54:                                               ; preds = %53, %49
  %55 = tail call i32 @BtlSkill_GetFlags(ptr noundef %0, i32 noundef %3) #5, !dbg !3917
  %56 = and i32 %55, 67108864, !dbg !3919
  %57 = icmp eq i32 %56, 0, !dbg !3920
  br i1 %57, label %59, label %58, !dbg !3921

58:                                               ; preds = %54
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 70) #5, !dbg !3922
  br label %59, !dbg !3924

59:                                               ; preds = %58, %54
  %60 = tail call i32 @BtlSkill_GetFlags(ptr noundef %0, i32 noundef %3) #5, !dbg !3925
  %61 = and i32 %60, 134217728, !dbg !3927
  %62 = icmp eq i32 %61, 0, !dbg !3928
  br i1 %62, label %64, label %63, !dbg !3929

63:                                               ; preds = %59
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 69) #5, !dbg !3930
  br label %64, !dbg !3932

64:                                               ; preds = %63, %59
  %65 = tail call i32 @BtlSkill_GetFlags(ptr noundef %0, i32 noundef %3) #5, !dbg !3933
  %66 = and i32 %4, 262144, !dbg !3934
  %67 = icmp eq i32 %66, 0, !dbg !3936
  br i1 %67, label %69, label %68, !dbg !3937

68:                                               ; preds = %64
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 293) #5, !dbg !3938
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 298) #5, !dbg !3940
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 66) #5, !dbg !3941
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 67) #5, !dbg !3942
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 68) #5, !dbg !3943
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 69) #5, !dbg !3944
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 70) #5, !dbg !3945
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 296) #5, !dbg !3946
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 187) #5, !dbg !3947
  br label %69, !dbg !3948

69:                                               ; preds = %68, %64
  %70 = tail call i32 @BtlSkill_GetId(ptr noundef %0, i32 noundef %3) #5, !dbg !3949
  %71 = icmp eq i32 %70, 1, !dbg !3951
  br i1 %71, label %72, label %88, !dbg !3952

72:                                               ; preds = %69
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 311) #5, !dbg !3953
  br label %88, !dbg !3955

73:                                               ; preds = %2
  %74 = tail call i32 @BtlSkill_GetId(ptr noundef %0, i32 noundef %3) #5, !dbg !3956
  switch i32 %74, label %88 [
    i32 24, label %75
    i32 1, label %86
  ], !dbg !3957

75:                                               ; preds = %73
  %76 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 152) #5, !dbg !3958
  %77 = icmp eq i32 %76, 0, !dbg !3959
  br i1 %77, label %78, label %88, !dbg !3960

78:                                               ; preds = %75
  %79 = tail call ptr addrspace(271) @BtlChar_GetObj(ptr noundef %0) #5, !dbg !3961
    #dbg_value(ptr addrspace(271) %79, !3816, !DIExpression(), !3962)
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 2624, !dbg !3963
  %81 = load i32, ptr addrspace(271) %80, align 4, !dbg !3963
  %82 = and i32 %81, 262144, !dbg !3965
  %83 = icmp eq i32 %82, 0, !dbg !3966
  br i1 %83, label %88, label %84, !dbg !3967

84:                                               ; preds = %78
  %85 = addrspacecast ptr addrspace(271) %79 to ptr, !dbg !3968
  tail call void @BtlObj_SetColorMode(ptr noundef %85, i32 noundef 2, i32 noundef 0) #5, !dbg !3970
  br label %88

86:                                               ; preds = %73
  %87 = add nsw i32 %3, 76, !dbg !3971
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef %87) #5, !dbg !3972
  br label %88, !dbg !3973

88:                                               ; preds = %72, %69, %28, %25, %84, %75, %73, %2, %78, %86
  ret i32 undef, !dbg !3974
}

; Function Attrs: noimplicitfloat
declare !dbg !3975 dso_local i32 @BtlAct_GetCurrentClass(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3976 dso_local void @BtlMove_TurnPitch(ptr noundef, i32 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3977 dso_local void @BtlObj_SetColorMode(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_SkillTeleport(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !3981 {
    #dbg_value(ptr %0, !3983, !DIExpression(), !3987)
    #dbg_value(i32 %1, !3984, !DIExpression(), !3987)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 984, !dbg !3988
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !3989
    #dbg_value(ptr addrspace(271) %4, !3985, !DIExpression(), !3987)
  %5 = tail call i32 @BtlAct_GetCurrentClass(ptr noundef %0) #5, !dbg !3990
    #dbg_value(i32 %5, !3986, !DIExpression(), !3987)
  switch i32 %1, label %51 [
    i32 0, label %6
    i32 1, label %13
  ], !dbg !3991

6:                                                ; preds = %2
    #dbg_value(ptr %0, !3461, !DIExpression(), !3993)
    #dbg_value(i32 %5, !3462, !DIExpression(), !3993)
    #dbg_value(i32 0, !3463, !DIExpression(), !3993)
  %7 = icmp eq i32 %5, 1, !dbg !3996
  %8 = select i1 %7, i32 260, i32 0, !dbg !3996
  %9 = icmp eq i32 %5, 0, !dbg !3996
  %10 = select i1 %9, i32 259, i32 %8, !dbg !3996
    #dbg_value(i32 %10, !3463, !DIExpression(), !3993)
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %10, float noundef 0x3FC3333320000000) #5, !dbg !3997
    #dbg_value(ptr %0, !3479, !DIExpression(), !3998)
    #dbg_value(i32 %5, !3480, !DIExpression(), !3998)
    #dbg_value(i32 0, !3481, !DIExpression(), !3998)
  %11 = select i1 %7, i32 223, i32 0, !dbg !4000
  %12 = select i1 %9, i32 222, i32 %11, !dbg !4000
    #dbg_value(i32 %12, !3481, !DIExpression(), !3998)
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef %12) #5, !dbg !4001
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !4002
  tail call void @BtlSkill_Apply(ptr noundef %0, i32 noundef %5) #7, !dbg !4003
  br label %51, !dbg !4004

13:                                               ; preds = %2
  %14 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 49) #5, !dbg !4006
  %15 = icmp eq i32 %14, 0, !dbg !4009
  br i1 %15, label %16, label %22, !dbg !4010

16:                                               ; preds = %13
  %17 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #5, !dbg !4011
  %18 = tail call i32 @BtlAnim_PassedRatio(ptr noundef %0, float noundef 0x3FE9999980000000) #5, !dbg !4013
  %19 = icmp eq i32 %18, 0, !dbg !4015
  br i1 %19, label %21, label %20, !dbg !4016

20:                                               ; preds = %16
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 12) #5, !dbg !4017
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 32) #5, !dbg !4019
  tail call void @BtlChar_SetSmallVibration(ptr noundef %0, float noundef 0x3FC9999980000000) #5, !dbg !4020
  br label %21, !dbg !4021

21:                                               ; preds = %20, %16
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 6, i32 noundef 7, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #5, !dbg !4022
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #5, !dbg !4023
  br label %51, !dbg !4024

22:                                               ; preds = %13
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 66) #5, !dbg !4025
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 67) #5, !dbg !4027
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 68) #5, !dbg !4028
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 69) #5, !dbg !4029
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 70) #5, !dbg !4030
  %23 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef %0) #5, !dbg !4031
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 152, !dbg !4032
  store float 0.000000e+00, ptr addrspace(271) %24, align 4, !dbg !4033
  %25 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef %0) #5, !dbg !4034
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 156, !dbg !4035
  store float 0.000000e+00, ptr addrspace(271) %26, align 4, !dbg !4036
  %27 = load i32, ptr addrspace(271) %4, align 4, !dbg !4037
  %28 = add nsw i32 %27, 1, !dbg !4038
  store i32 %28, ptr addrspace(271) %4, align 4, !dbg !4039
  switch i32 %27, label %44 [
    i32 5, label %29
    i32 6, label %33
    i32 7, label %37
    i32 9, label %41
  ], !dbg !4040

29:                                               ; preds = %22
  %30 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 5) #5, !dbg !4041
  %31 = icmp eq i32 %30, 0, !dbg !4044
  br i1 %31, label %42, label %32, !dbg !4045

32:                                               ; preds = %29
  tail call void @BtlMove_SnapToOpponent(ptr noundef %0) #5, !dbg !4046
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 204) #5, !dbg !4048
  br label %42, !dbg !4049

33:                                               ; preds = %22
  %34 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 5) #5, !dbg !4050
  %35 = icmp eq i32 %34, 0, !dbg !4052
  br i1 %35, label %42, label %36, !dbg !4053

36:                                               ; preds = %33
  tail call void @BtlMove_WarpBehindOpponent(ptr noundef %0, float noundef 0.000000e+00) #5, !dbg !4054
  tail call void @BtlMove_TurnYaw(ptr noundef %0, i32 noundef 2, float noundef 0x400921FB40000000) #5, !dbg !4056
  tail call void @BtlMove_TurnPitch(ptr noundef %0, i32 noundef 1, float noundef 0x400921FB40000000) #5, !dbg !4057
  tail call void @BtlMove_TurnModelYaw(ptr noundef %0, float noundef 0x400921FB40000000, float noundef 1.000000e+00) #5, !dbg !4058
  tail call void @BtlMove_SetDirection(ptr noundef %0, i32 noundef 3) #5, !dbg !4059
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 63) #5, !dbg !4060
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 204) #5, !dbg !4061
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 36) #5, !dbg !4062
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 13) #5, !dbg !4063
  br label %42, !dbg !4064

37:                                               ; preds = %22
  %38 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 5) #5, !dbg !4065
  %39 = icmp eq i32 %38, 0, !dbg !4067
  br i1 %39, label %42, label %40, !dbg !4068

40:                                               ; preds = %37
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 205) #5, !dbg !4069
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 213) #5, !dbg !4071
  br label %42, !dbg !4072

41:                                               ; preds = %22
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #5, !dbg !4073
  br label %42, !dbg !4074

42:                                               ; preds = %41, %32, %29, %36, %33, %40, %37
  %43 = load i32, ptr addrspace(271) %4, align 4, !dbg !4075
  br label %44, !dbg !4075

44:                                               ; preds = %42, %22
  %45 = phi i32 [ %43, %42 ], [ %28, %22 ], !dbg !4075
  %46 = icmp sgt i32 %45, 3, !dbg !4077
  br i1 %46, label %47, label %50, !dbg !4078

47:                                               ; preds = %44
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 38) #5, !dbg !4079
  %48 = load i32, ptr addrspace(271) %4, align 4, !dbg !4081
  %49 = icmp slt i32 %48, 9, !dbg !4083
  br i1 %49, label %50, label %51, !dbg !4084

50:                                               ; preds = %44, %47
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 11) #5, !dbg !4085
  br label %51, !dbg !4087

51:                                               ; preds = %6, %2, %21, %50, %47
  ret i32 undef, !dbg !4088
}

; Function Attrs: noimplicitfloat
declare !dbg !4089 dso_local void @BtlChar_SetSmallVibration(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4092 dso_local void @BtlMove_SnapToOpponent(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4093 dso_local void @BtlMove_WarpBehindOpponent(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4094 dso_local void @BtlMove_SetDirection(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_SkillInstant(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !4095 {
    #dbg_value(ptr %0, !4097, !DIExpression(), !4107)
    #dbg_value(i32 %1, !4098, !DIExpression(), !4107)
  %3 = tail call i32 @BtlAct_GetCurrentClass(ptr noundef %0) #5, !dbg !4108
    #dbg_value(i32 %3, !4099, !DIExpression(), !4107)
  switch i32 %1, label %12 [
    i32 0, label %4
    i32 1, label %5
    i32 2, label %7
  ], !dbg !4109

4:                                                ; preds = %2
  tail call void @BtlSkill_Apply(ptr noundef %0, i32 noundef %3) #7, !dbg !4111
  br label %12, !dbg !4113

5:                                                ; preds = %2
  %6 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #5, !dbg !4115
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 6, i32 noundef 7, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #5, !dbg !4117
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #5, !dbg !4118
  br label %12, !dbg !4119

7:                                                ; preds = %2
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #5, !dbg !4120
  %8 = tail call i32 @BtlDecide_Main(ptr noundef %0, i32 noundef 524288) #7, !dbg !4121
  %9 = icmp eq i32 %8, 0, !dbg !4122
  br i1 %9, label %12, label %10, !dbg !4123

10:                                               ; preds = %7
  %11 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #5, !dbg !4124
    #dbg_value(i32 %11, !4100, !DIExpression(), !4125)
    #dbg_value(ptr %0, !4106, !DIExpression(), !4125)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %11) #5, !dbg !4126
  br label %12, !dbg !4127

12:                                               ; preds = %5, %4, %2, %7, %10
  ret i32 undef, !dbg !4128
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 3) i32 @BtlDecide_Main(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !4129 {
    #dbg_value(ptr %0, !4131, !DIExpression(), !4149)
    #dbg_value(i32 %1, !4132, !DIExpression(), !4149)
  %3 = tail call i32 @BtlChar_IsFree(ptr noundef %0) #5, !dbg !4150
  %4 = icmp eq i32 %3, 0, !dbg !4152
  br i1 %4, label %396, label %5, !dbg !4153

5:                                                ; preds = %2
  %6 = and i32 %1, 268435456, !dbg !4154
  %7 = icmp eq i32 %6, 0, !dbg !4156
  br i1 %7, label %15, label %8, !dbg !4157

8:                                                ; preds = %5
  %9 = tail call i32 @BtlMember_HasHealth(ptr noundef %0, i32 noundef 5000) #5, !dbg !4158
  %10 = icmp eq i32 %9, 0, !dbg !4159
  br i1 %10, label %15, label %11, !dbg !4160

11:                                               ; preds = %8
  tail call void @BtlColl_AddActionBit(ptr noundef %0, i32 noundef 66) #5, !dbg !4161
  %12 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 46, i32 noundef 1) #5, !dbg !4163
  %13 = icmp eq i32 %12, 0, !dbg !4165
  br i1 %13, label %15, label %14, !dbg !4166

14:                                               ; preds = %11
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 66) #5, !dbg !4167
  br label %396, !dbg !4169

15:                                               ; preds = %11, %8, %5
  %16 = and i32 %1, 1024, !dbg !4170
  %17 = icmp eq i32 %16, 0, !dbg !4172
  br i1 %17, label %32, label %18, !dbg !4173

18:                                               ; preds = %15
  %19 = tail call i32 @BtlMember_HasKi(ptr noundef %0, i32 noundef 1000) #5, !dbg !4174
  %20 = icmp eq i32 %19, 0, !dbg !4175
  br i1 %20, label %32, label %21, !dbg !4176

21:                                               ; preds = %18
  %22 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 21, i32 noundef 1) #5, !dbg !4177
  %23 = icmp eq i32 %22, 0, !dbg !4180
  br i1 %23, label %25, label %24, !dbg !4181

24:                                               ; preds = %21
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 26) #5, !dbg !4182
  br label %396, !dbg !4184

25:                                               ; preds = %21
  %26 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 5) #5, !dbg !4185
  %27 = icmp eq i32 %26, 0, !dbg !4187
  br i1 %27, label %32, label %28, !dbg !4188

28:                                               ; preds = %25
  %29 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 20, i32 noundef 1) #5, !dbg !4189
  %30 = icmp eq i32 %29, 0, !dbg !4190
  br i1 %30, label %32, label %31, !dbg !4191

31:                                               ; preds = %28
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 25) #5, !dbg !4192
  br label %396, !dbg !4194

32:                                               ; preds = %25, %28, %18, %15
  %33 = and i32 %1, 134217728, !dbg !4195
  %34 = icmp eq i32 %33, 0, !dbg !4196
  br i1 %34, label %51, label %35, !dbg !4197

35:                                               ; preds = %32
  %36 = tail call i32 @BtlMember_HasKi(ptr noundef %0, i32 noundef 10000) #5, !dbg !4198
  %37 = icmp eq i32 %36, 0, !dbg !4199
  br i1 %37, label %51, label %38, !dbg !4200

38:                                               ; preds = %35
  %39 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 5) #5, !dbg !4201
  %40 = icmp eq i32 %39, 0, !dbg !4202
  br i1 %40, label %51, label %41, !dbg !4203

41:                                               ; preds = %38
    #dbg_value(i32 0, !4133, !DIExpression(), !4204)
  %42 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 19) #5, !dbg !4205
  %43 = icmp ne i32 %42, 0, !dbg !4207
    #dbg_value(i1 %43, !4133, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !4204)
  %44 = tail call i32 @BtlOpp_GetSeenAction(ptr noundef %0) #5, !dbg !4208
  %45 = icmp ne i32 %44, 213, !dbg !4210
  %46 = select i1 %45, i1 %43, i1 false, !dbg !4211
    #dbg_value(i1 %46, !4133, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !4204)
  br i1 %46, label %51, label %47, !dbg !4213

47:                                               ; preds = %41
  %48 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 20, i32 noundef 1) #5, !dbg !4214
  %49 = icmp eq i32 %48, 0, !dbg !4215
  br i1 %49, label %51, label %50, !dbg !4216

50:                                               ; preds = %47
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 51) #5, !dbg !4217
  br label %396

51:                                               ; preds = %41, %47, %38, %35, %32
  %52 = and i32 %1, 512, !dbg !4219
  %53 = icmp eq i32 %52, 0, !dbg !4222
  br i1 %53, label %57, label %54, !dbg !4223

54:                                               ; preds = %51
  %55 = tail call i32 @Port_CpuCheckFusionInput(ptr noundef %0) #5, !dbg !4224
  %56 = icmp eq i32 %55, 0, !dbg !4225
  br i1 %56, label %57, label %396, !dbg !4226

57:                                               ; preds = %54, %51
  %58 = and i32 %1, 256, !dbg !4227
  %59 = icmp eq i32 %58, 0, !dbg !4229
  br i1 %59, label %63, label %60, !dbg !4230

60:                                               ; preds = %57
  %61 = tail call i32 @Port_CpuCheckTransformInput(ptr noundef %0) #5, !dbg !4231
  %62 = icmp eq i32 %61, 0, !dbg !4232
  br i1 %62, label %63, label %396, !dbg !4233

63:                                               ; preds = %60, %57
  %64 = and i32 %1, 2048, !dbg !4234
  %65 = icmp eq i32 %64, 0, !dbg !4236
  br i1 %65, label %70, label %66, !dbg !4237

66:                                               ; preds = %63
  %67 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 15, i32 noundef 1) #5, !dbg !4238
  %68 = icmp eq i32 %67, 0, !dbg !4239
  br i1 %68, label %70, label %69, !dbg !4240

69:                                               ; preds = %66
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 23) #5, !dbg !4241
  br label %396, !dbg !4243

70:                                               ; preds = %66, %63
  %71 = and i32 %1, 4096, !dbg !4244
  %72 = icmp eq i32 %71, 0, !dbg !4246
  br i1 %72, label %80, label %73, !dbg !4247

73:                                               ; preds = %70
  %74 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 15) #5, !dbg !4248
  %75 = icmp eq i32 %74, 0, !dbg !4249
  br i1 %75, label %76, label %80, !dbg !4250

76:                                               ; preds = %73
  %77 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 17, i32 noundef 1) #5, !dbg !4251
  %78 = icmp eq i32 %77, 0, !dbg !4252
  br i1 %78, label %80, label %79, !dbg !4253

79:                                               ; preds = %76
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 24) #5, !dbg !4254
  br label %396, !dbg !4256

80:                                               ; preds = %76, %73, %70
  %81 = and i32 %1, 6, !dbg !4257
  %82 = icmp eq i32 %81, 0, !dbg !4259
  br i1 %82, label %100, label %83, !dbg !4260

83:                                               ; preds = %80
  %84 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 15) #5, !dbg !4261
  %85 = icmp eq i32 %84, 0, !dbg !4262
  br i1 %85, label %100, label %86, !dbg !4263

86:                                               ; preds = %83
  %87 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #5, !dbg !4264
  %88 = icmp eq i32 %87, 0, !dbg !4265
  br i1 %88, label %89, label %100, !dbg !4266

89:                                               ; preds = %86
  %90 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !4267
  %91 = icmp eq i32 %90, 0, !dbg !4268
  br i1 %91, label %92, label %100, !dbg !4269

92:                                               ; preds = %89
  %93 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 8, i32 noundef 1) #5, !dbg !4270
  %94 = icmp eq i32 %93, 0, !dbg !4271
  br i1 %94, label %100, label %95, !dbg !4272

95:                                               ; preds = %92
  %96 = and i32 %1, 2, !dbg !4273
  %97 = icmp eq i32 %96, 0, !dbg !4276
  br i1 %97, label %99, label %98, !dbg !4277

98:                                               ; preds = %95
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 16) #5, !dbg !4278
  br label %396, !dbg !4280

99:                                               ; preds = %95
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 18) #5, !dbg !4281
  br label %396

100:                                              ; preds = %92, %89, %86, %83, %80
  %101 = and i32 %1, 24, !dbg !4283
  %102 = icmp eq i32 %101, 0, !dbg !4285
  br i1 %102, label %113, label %103, !dbg !4286

103:                                              ; preds = %100
  %104 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 19) #5, !dbg !4287
  %105 = icmp ne i32 %104, 0, !dbg !4288
  %106 = and i32 %1, 16
  %107 = icmp eq i32 %106, 0
  %108 = and i1 %107, %105, !dbg !4289
  br i1 %108, label %113, label %109, !dbg !4289

109:                                              ; preds = %103
  %110 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 3, i32 noundef 1) #5, !dbg !4290
  %111 = icmp eq i32 %110, 0, !dbg !4291
  br i1 %111, label %113, label %112, !dbg !4292

112:                                              ; preds = %109
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 15) #5, !dbg !4293
  br label %396, !dbg !4295

113:                                              ; preds = %103, %109, %100
  %114 = and i32 %1, 24576, !dbg !4296
  %115 = icmp eq i32 %114, 0, !dbg !4298
  br i1 %115, label %136, label %116, !dbg !4299

116:                                              ; preds = %113
  %117 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 5) #5, !dbg !4300
  %118 = icmp eq i32 %117, 0, !dbg !4301
  br i1 %118, label %136, label %119, !dbg !4302

119:                                              ; preds = %116
  %120 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 19) #5, !dbg !4303
  %121 = and i32 %1, 16384
  %122 = or i32 %120, %121, !dbg !4304
  %123 = icmp eq i32 %122, 0, !dbg !4304
  br i1 %123, label %136, label %124, !dbg !4304

124:                                              ; preds = %119
  %125 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 25, i32 noundef 1) #5, !dbg !4305
  %126 = icmp eq i32 %125, 0, !dbg !4308
  br i1 %126, label %128, label %127, !dbg !4309

127:                                              ; preds = %124
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 27) #5, !dbg !4310
  br label %396, !dbg !4312

128:                                              ; preds = %124
  %129 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 26, i32 noundef 1) #5, !dbg !4313
  %130 = icmp eq i32 %129, 0, !dbg !4315
  br i1 %130, label %132, label %131, !dbg !4316

131:                                              ; preds = %128
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 28) #5, !dbg !4317
  br label %396, !dbg !4319

132:                                              ; preds = %128
  %133 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 27, i32 noundef 1) #5, !dbg !4320
  %134 = icmp eq i32 %133, 0, !dbg !4322
  br i1 %134, label %136, label %135, !dbg !4323

135:                                              ; preds = %132
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 29) #5, !dbg !4324
  br label %396, !dbg !4326

136:                                              ; preds = %119, %132, %116, %113
  %137 = and i32 %1, 98304, !dbg !4327
  %138 = icmp eq i32 %137, 0, !dbg !4329
  br i1 %138, label %155, label %139, !dbg !4330

139:                                              ; preds = %136
  %140 = tail call i32 @BtlParam_GetFlags2(ptr noundef %0) #5, !dbg !4331
  %141 = and i32 %140, 1, !dbg !4332
  %142 = icmp eq i32 %141, 0, !dbg !4333
  br i1 %142, label %155, label %143, !dbg !4334

143:                                              ; preds = %139
  %144 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 5) #5, !dbg !4335
  %145 = icmp eq i32 %144, 0, !dbg !4336
  br i1 %145, label %155, label %146, !dbg !4337

146:                                              ; preds = %143
  %147 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 19) #5, !dbg !4338
  %148 = and i32 %1, 65536
  %149 = or i32 %147, %148, !dbg !4339
  %150 = icmp eq i32 %149, 0, !dbg !4339
  br i1 %150, label %155, label %151, !dbg !4339

151:                                              ; preds = %146
  %152 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 28, i32 noundef 1) #5, !dbg !4340
  %153 = icmp eq i32 %152, 0, !dbg !4341
  br i1 %153, label %155, label %154, !dbg !4342

154:                                              ; preds = %151
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 30) #5, !dbg !4343
  br label %396, !dbg !4345

155:                                              ; preds = %146, %151, %143, %139, %136
  %156 = and i32 %1, 131072, !dbg !4346
  %157 = icmp eq i32 %156, 0, !dbg !4347
  br i1 %157, label %185, label %158, !dbg !4348

158:                                              ; preds = %155
  %159 = tail call i32 @BtlParam_GetFlags2(ptr noundef %0) #5, !dbg !4349
  %160 = and i32 %159, 8, !dbg !4350
  %161 = icmp eq i32 %160, 0, !dbg !4351
  br i1 %161, label %185, label %162, !dbg !4352

162:                                              ; preds = %158
  %163 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 5) #5, !dbg !4353
  %164 = icmp eq i32 %163, 0, !dbg !4354
  br i1 %164, label %185, label %165, !dbg !4355

165:                                              ; preds = %162
  %166 = tail call i32 @BtlParam_GetAmountA(ptr noundef %0) #5, !dbg !4356
    #dbg_value(i32 %166, !4136, !DIExpression(), !4357)
    #dbg_value(ptr %0, !4139, !DIExpression(), !4357)
  %167 = tail call i32 @BtlMember_HasKi(ptr noundef %0, i32 noundef %166) #5, !dbg !4358
  %168 = icmp eq i32 %167, 0, !dbg !4359
  br i1 %168, label %185, label %169, !dbg !4360

169:                                              ; preds = %165
  %170 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 32, i32 noundef 1) #5, !dbg !4361
  %171 = icmp eq i32 %170, 0, !dbg !4364
  br i1 %171, label %173, label %172, !dbg !4365

172:                                              ; preds = %169
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 35) #5, !dbg !4366
  br label %396, !dbg !4368

173:                                              ; preds = %169
  %174 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 29, i32 noundef 1) #5, !dbg !4369
  %175 = icmp eq i32 %174, 0, !dbg !4371
  br i1 %175, label %177, label %176, !dbg !4372

176:                                              ; preds = %173
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 32) #5, !dbg !4373
  br label %396, !dbg !4375

177:                                              ; preds = %173
  %178 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 30, i32 noundef 1) #5, !dbg !4376
  %179 = icmp eq i32 %178, 0, !dbg !4378
  br i1 %179, label %181, label %180, !dbg !4379

180:                                              ; preds = %177
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 33) #5, !dbg !4380
  br label %396, !dbg !4382

181:                                              ; preds = %177
  %182 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 31, i32 noundef 1) #5, !dbg !4383
  %183 = icmp eq i32 %182, 0, !dbg !4385
  br i1 %183, label %185, label %184, !dbg !4386

184:                                              ; preds = %181
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 34) #5, !dbg !4387
  br label %396, !dbg !4389

185:                                              ; preds = %181, %165, %162, %158, %155
  %186 = and i32 %1, 262144, !dbg !4390
  %187 = icmp eq i32 %186, 0, !dbg !4391
  br i1 %187, label %209, label %188, !dbg !4392

188:                                              ; preds = %185
  %189 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 5) #5, !dbg !4393
  %190 = icmp eq i32 %189, 0, !dbg !4394
  br i1 %190, label %209, label %191, !dbg !4395

191:                                              ; preds = %188
  %192 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 19) #5, !dbg !4396
  %193 = icmp eq i32 %192, 0, !dbg !4397
  br i1 %193, label %209, label %194, !dbg !4398

194:                                              ; preds = %191
  %195 = tail call i32 @BtlParam_GetAmountB(ptr noundef %0) #5, !dbg !4399
    #dbg_value(i32 %195, !4140, !DIExpression(), !4400)
    #dbg_value(ptr %0, !4143, !DIExpression(), !4400)
  %196 = tail call i32 @BtlMember_HasKi(ptr noundef %0, i32 noundef %195) #5, !dbg !4401
  %197 = icmp eq i32 %196, 0, !dbg !4402
  br i1 %197, label %209, label %198, !dbg !4403

198:                                              ; preds = %194
  %199 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 179) #5, !dbg !4404
  %200 = icmp eq i32 %199, 0, !dbg !4405
  br i1 %200, label %209, label %201, !dbg !4406

201:                                              ; preds = %198
  %202 = getelementptr inbounds nuw i8, ptr %0, i64 4224, !dbg !4407
  %203 = load i32, ptr %202, align 4, !dbg !4407
  %204 = icmp sgt i32 %203, 0, !dbg !4408
  br i1 %204, label %205, label %209, !dbg !4409

205:                                              ; preds = %201
  tail call void @BtlColl_AddActionBit(ptr noundef nonnull %0, i32 noundef 36) #5, !dbg !4410
  %206 = tail call i32 @BtlInput_TestAction(ptr noundef nonnull %0, i32 noundef 33, i32 noundef 1) #5, !dbg !4412
  %207 = icmp eq i32 %206, 0, !dbg !4414
  br i1 %207, label %209, label %208, !dbg !4415

208:                                              ; preds = %205
  tail call void @BtlAct_SetQueue(ptr noundef nonnull %0, i32 noundef 0, i32 noundef 36) #5, !dbg !4416
  br label %396, !dbg !4418

209:                                              ; preds = %205, %201, %198, %194, %191, %188, %185
  %210 = and i32 %1, 536870912, !dbg !4419
  %211 = icmp eq i32 %210, 0, !dbg !4421
  br i1 %211, label %219, label %212, !dbg !4422

212:                                              ; preds = %209
  %213 = tail call i32 @BtlAct_TestPoweredSkill(ptr noundef %0, i32 noundef 8) #5, !dbg !4423
  %214 = icmp eq i32 %213, 0, !dbg !4424
  br i1 %214, label %219, label %215, !dbg !4425

215:                                              ; preds = %212
  %216 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 49, i32 noundef 1) #5, !dbg !4426
  %217 = icmp eq i32 %216, 0, !dbg !4427
  br i1 %217, label %219, label %218, !dbg !4428

218:                                              ; preds = %215
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 53) #5, !dbg !4429
  br label %396, !dbg !4431

219:                                              ; preds = %215, %212, %209
  %220 = and i32 %1, 1048576, !dbg !4432
  %221 = icmp eq i32 %220, 0, !dbg !4434
  br i1 %221, label %225, label %222, !dbg !4435

222:                                              ; preds = %219
  %223 = tail call i32 @BtlAct_CheckTechniqueInput(ptr noundef %0) #5, !dbg !4436
  %224 = icmp eq i32 %223, 0, !dbg !4437
  br i1 %224, label %225, label %396, !dbg !4438

225:                                              ; preds = %222, %219
  %226 = and i32 %1, 8388608, !dbg !4439
  %227 = icmp eq i32 %226, 0, !dbg !4441
  br i1 %227, label %231, label %228, !dbg !4442

228:                                              ; preds = %225
  %229 = tail call i32 @BtlAct_CheckSkillInput(ptr noundef %0) #5, !dbg !4443
  %230 = icmp eq i32 %229, 0, !dbg !4444
  br i1 %230, label %231, label %396, !dbg !4445

231:                                              ; preds = %228, %225
  %232 = and i32 %1, 128, !dbg !4446
  %233 = icmp eq i32 %232, 0, !dbg !4448
  br i1 %233, label %258, label %234, !dbg !4449

234:                                              ; preds = %231
  %235 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 6) #5, !dbg !4450
  %236 = icmp eq i32 %235, 0, !dbg !4451
  br i1 %236, label %237, label %258, !dbg !4452

237:                                              ; preds = %234
  %238 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 152) #5, !dbg !4453
  %239 = icmp eq i32 %238, 0, !dbg !4454
  br i1 %239, label %240, label %258, !dbg !4455

240:                                              ; preds = %237
  %241 = tail call i32 @BtlParam_GetUnk0(ptr noundef %0) #5, !dbg !4456
  %242 = and i32 %241, 128, !dbg !4459
  %243 = icmp eq i32 %242, 0, !dbg !4460
  br i1 %243, label %254, label %244, !dbg !4461

244:                                              ; preds = %240
  %245 = tail call i32 @BtlMember_IsKiFull(ptr noundef %0) #5, !dbg !4462
  %246 = icmp eq i32 %245, 0, !dbg !4465
  br i1 %246, label %258, label %247, !dbg !4466

247:                                              ; preds = %244
  %248 = tail call i32 @BtlMember_HasBlast(ptr noundef %0, i32 noundef 100000) #5, !dbg !4467
  %249 = icmp eq i32 %248, 0, !dbg !4468
  br i1 %249, label %258, label %250, !dbg !4469

250:                                              ; preds = %247
  %251 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 19, i32 noundef 1) #5, !dbg !4470
  %252 = icmp eq i32 %251, 0, !dbg !4471
  br i1 %252, label %258, label %253, !dbg !4472

253:                                              ; preds = %250
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 55) #5, !dbg !4473
  br label %396, !dbg !4475

254:                                              ; preds = %240
  %255 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 19, i32 noundef 1) #5, !dbg !4476
  %256 = icmp eq i32 %255, 0, !dbg !4478
  br i1 %256, label %258, label %257, !dbg !4479

257:                                              ; preds = %254
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 55) #5, !dbg !4480
  br label %396, !dbg !4482

258:                                              ; preds = %250, %247, %244, %254, %237, %234, %231
  %259 = and i32 %1, 16777216, !dbg !4483
  %260 = icmp eq i32 %259, 0, !dbg !4485
  br i1 %260, label %283, label %261, !dbg !4486

261:                                              ; preds = %258
  %262 = tail call i32 @BtlParam_GetFlags2(ptr noundef %0) #5, !dbg !4487
  %263 = and i32 %262, 32, !dbg !4488
  %264 = icmp eq i32 %263, 0, !dbg !4489
  br i1 %264, label %283, label %265, !dbg !4490

265:                                              ; preds = %261
  %266 = tail call i32 @BtlParam_GetFlags(ptr noundef %0) #5, !dbg !4491
  %267 = and i32 %266, 2, !dbg !4494
  %268 = icmp eq i32 %267, 0, !dbg !4495
  br i1 %268, label %276, label %269, !dbg !4496

269:                                              ; preds = %265
  %270 = tail call i32 @BtlMove_IsBlastIncoming(ptr noundef %0, i32 noundef 1, i32 noundef 1, i32 noundef 1, float noundef 9.000000e+01) #5, !dbg !4497
  %271 = icmp eq i32 %270, 0, !dbg !4500
  br i1 %271, label %283, label %272, !dbg !4501

272:                                              ; preds = %269
  %273 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 43, i32 noundef 1) #5, !dbg !4502
  %274 = icmp eq i32 %273, 0, !dbg !4503
  br i1 %274, label %283, label %275, !dbg !4504

275:                                              ; preds = %272
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 61) #5, !dbg !4505
  br label %396, !dbg !4507

276:                                              ; preds = %265
  %277 = tail call i32 @BtlMove_IsBlastIncoming(ptr noundef %0, i32 noundef 1, i32 noundef 1, i32 noundef 0, float noundef 9.000000e+01) #5, !dbg !4508
  %278 = icmp eq i32 %277, 0, !dbg !4510
  br i1 %278, label %283, label %279, !dbg !4511

279:                                              ; preds = %276
  %280 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 43, i32 noundef 1) #5, !dbg !4512
  %281 = icmp eq i32 %280, 0, !dbg !4513
  br i1 %281, label %283, label %282, !dbg !4514

282:                                              ; preds = %279
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 59) #5, !dbg !4515
  br label %396, !dbg !4517

283:                                              ; preds = %272, %269, %279, %276, %261, %258
  %284 = and i32 %1, 33554432, !dbg !4518
  %285 = icmp eq i32 %284, 0, !dbg !4520
  br i1 %285, label %297, label %286, !dbg !4521

286:                                              ; preds = %283
  %287 = tail call i32 @BtlParam_GetFlags2(ptr noundef %0) #5, !dbg !4522
  %288 = and i32 %287, 32, !dbg !4523
  %289 = icmp eq i32 %288, 0, !dbg !4524
  br i1 %289, label %297, label %290, !dbg !4525

290:                                              ; preds = %286
  %291 = tail call i32 @BtlMove_IsBlastIncoming(ptr noundef %0, i32 noundef 0, i32 noundef 1, i32 noundef 0, float noundef 5.000000e+00) #5, !dbg !4526
  %292 = icmp eq i32 %291, 0, !dbg !4527
  br i1 %292, label %297, label %293, !dbg !4528

293:                                              ; preds = %290
  %294 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 39, i32 noundef 1) #5, !dbg !4529
  %295 = icmp eq i32 %294, 0, !dbg !4530
  br i1 %295, label %297, label %296, !dbg !4531

296:                                              ; preds = %293
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 60) #5, !dbg !4532
  br label %396, !dbg !4534

297:                                              ; preds = %293, %290, %286, %283
  %298 = and i32 %1, 524288, !dbg !4535
  %299 = icmp eq i32 %298, 0, !dbg !4537
  br i1 %299, label %313, label %300, !dbg !4538

300:                                              ; preds = %297
  %301 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 34, i32 noundef 1) #5, !dbg !4539
  %302 = icmp eq i32 %301, 0, !dbg !4540
  br i1 %302, label %313, label %303, !dbg !4541

303:                                              ; preds = %300
  %304 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 5) #5, !dbg !4542
  %305 = icmp eq i32 %304, 0, !dbg !4545
  br i1 %305, label %312, label %306, !dbg !4546

306:                                              ; preds = %303
  %307 = tail call float @BtlOpp_GetYawFromFacing(ptr noundef %0) #5, !dbg !4547
  %308 = tail call float @llvm.fabs.f32(float %307), !dbg !4550
  %309 = fcmp ogt float %308, 0x3FFB333320000000, !dbg !4551
  br i1 %309, label %310, label %311, !dbg !4552

310:                                              ; preds = %306
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 58) #5, !dbg !4553
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 1, i32 noundef 56) #5, !dbg !4555
  br label %396, !dbg !4556

311:                                              ; preds = %306
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 56) #5, !dbg !4557
  br label %396, !dbg !4558

312:                                              ; preds = %303
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 56) #5, !dbg !4559
  br label %396, !dbg !4560

313:                                              ; preds = %300, %297
  %314 = and i32 %1, 32, !dbg !4561
  %315 = icmp eq i32 %314, 0, !dbg !4562
  br i1 %315, label %327, label %316, !dbg !4563

316:                                              ; preds = %313
  %317 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !4564
  %318 = icmp eq i32 %317, 0, !dbg !4565
  br i1 %318, label %319, label %322, !dbg !4566

319:                                              ; preds = %316
  %320 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #5, !dbg !4567
  %321 = icmp eq i32 %320, 0, !dbg !4568
  br i1 %321, label %327, label %322, !dbg !4569

322:                                              ; preds = %319, %316
  %323 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 10, i32 noundef 1) #5, !dbg !4570
  %324 = icmp eq i32 %323, 0, !dbg !4571
  br i1 %324, label %327, label %325, !dbg !4572

325:                                              ; preds = %322
  %326 = tail call i32 @BtlAct_GetAction14or16(ptr noundef %0) #5, !dbg !4573
    #dbg_value(i32 %326, !4144, !DIExpression(), !4574)
    #dbg_value(ptr %0, !4148, !DIExpression(), !4574)
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef %326) #5, !dbg !4575
  br label %396, !dbg !4576

327:                                              ; preds = %322, %319, %313
  %328 = and i32 %1, 64, !dbg !4577
  %329 = icmp eq i32 %328, 0, !dbg !4579
  br i1 %329, label %353, label %330, !dbg !4580

330:                                              ; preds = %327
  %331 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !4581
  %332 = icmp eq i32 %331, 0, !dbg !4582
  br i1 %332, label %333, label %336, !dbg !4583

333:                                              ; preds = %330
  %334 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #5, !dbg !4584
  %335 = icmp eq i32 %334, 0, !dbg !4585
  br i1 %335, label %353, label %336, !dbg !4586

336:                                              ; preds = %333, %330
  %337 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 15) #5, !dbg !4587
  %338 = icmp eq i32 %337, 0, !dbg !4588
  br i1 %338, label %339, label %353, !dbg !4589

339:                                              ; preds = %336
  %340 = tail call i32 @BtlParam_CanFly(ptr noundef %0) #5, !dbg !4590
  %341 = icmp eq i32 %340, 0, !dbg !4593
  br i1 %341, label %342, label %349, !dbg !4594

342:                                              ; preds = %339
  %343 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #5, !dbg !4595
  %344 = icmp eq i32 %343, 0, !dbg !4596
  br i1 %344, label %345, label %349, !dbg !4597

345:                                              ; preds = %342
  %346 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 14, i32 noundef 1) #5, !dbg !4598
  %347 = icmp eq i32 %346, 0, !dbg !4601
  br i1 %347, label %353, label %348, !dbg !4602

348:                                              ; preds = %345
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 17) #5, !dbg !4603
  br label %396, !dbg !4605

349:                                              ; preds = %342, %339
  %350 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 12, i32 noundef 1) #5, !dbg !4606
  %351 = icmp eq i32 %350, 0, !dbg !4608
  br i1 %351, label %353, label %352, !dbg !4609

352:                                              ; preds = %349
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 21) #5, !dbg !4610
  br label %396, !dbg !4612

353:                                              ; preds = %345, %349, %336, %333, %327
  %354 = and i32 %1, 4194304, !dbg !4613
  %355 = icmp eq i32 %354, 0, !dbg !4615
  br i1 %355, label %359, label %356, !dbg !4616

356:                                              ; preds = %353
  %357 = tail call i32 @BtlAct_CheckSwitchInput(ptr noundef %0) #5, !dbg !4617
  %358 = icmp eq i32 %357, 0, !dbg !4618
  br i1 %358, label %359, label %396, !dbg !4619

359:                                              ; preds = %356, %353
  br i1 %59, label %363, label %360, !dbg !4620

360:                                              ; preds = %359
  %361 = tail call i32 @BtlAct_CheckTransformInput(ptr noundef %0) #5, !dbg !4622
  %362 = icmp eq i32 %361, 0, !dbg !4623
  br i1 %362, label %363, label %396, !dbg !4624

363:                                              ; preds = %360, %359
  br i1 %53, label %367, label %364, !dbg !4625

364:                                              ; preds = %363
  %365 = tail call i32 @BtlAct_CheckFusionInput(ptr noundef %0) #5, !dbg !4627
  %366 = icmp eq i32 %365, 0, !dbg !4628
  br i1 %366, label %367, label %396, !dbg !4629

367:                                              ; preds = %364, %363
  %368 = and i32 %1, 1, !dbg !4630
  %369 = icmp eq i32 %368, 0, !dbg !4632
  br i1 %369, label %383, label %370, !dbg !4633

370:                                              ; preds = %367
  %371 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 1, i32 noundef 1) #5, !dbg !4634
  %372 = icmp eq i32 %371, 0, !dbg !4635
  br i1 %372, label %383, label %373, !dbg !4636

373:                                              ; preds = %370
  %374 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 19) #5, !dbg !4637
  %375 = icmp eq i32 %374, 0, !dbg !4640
  %376 = tail call i32 @BtlAct_GetCurrent(ptr noundef %0) #5, !dbg !4641
  br i1 %375, label %380, label %377, !dbg !4642

377:                                              ; preds = %373
  %378 = icmp eq i32 %376, 14, !dbg !4643
  br i1 %378, label %383, label %379, !dbg !4646

379:                                              ; preds = %377
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 14) #5, !dbg !4647
  br label %396, !dbg !4649

380:                                              ; preds = %373
  %381 = icmp eq i32 %376, 13, !dbg !4650
  br i1 %381, label %383, label %382, !dbg !4652

382:                                              ; preds = %380
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 13) #5, !dbg !4653
  br label %396, !dbg !4655

383:                                              ; preds = %377, %380, %370, %367
  %384 = and i32 %1, 2097152, !dbg !4656
  %385 = icmp eq i32 %384, 0, !dbg !4658
  br i1 %385, label %396, label %386, !dbg !4659

386:                                              ; preds = %383
  %387 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 5) #5, !dbg !4660
  %388 = icmp eq i32 %387, 0, !dbg !4663
  br i1 %388, label %389, label %396, !dbg !4664

389:                                              ; preds = %386
  %390 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 147) #5, !dbg !4665
  %391 = icmp eq i32 %390, 0, !dbg !4667
  br i1 %391, label %392, label %396, !dbg !4668

392:                                              ; preds = %389
  %393 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 3) #5, !dbg !4669
  %394 = icmp eq i32 %393, 0, !dbg !4671
  br i1 %394, label %396, label %395, !dbg !4672

395:                                              ; preds = %392
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 54) #5, !dbg !4673
  br label %396, !dbg !4675

396:                                              ; preds = %50, %383, %392, %389, %386, %364, %360, %356, %228, %222, %98, %99, %60, %54, %2, %395, %382, %379, %352, %348, %325, %312, %311, %310, %296, %282, %275, %257, %253, %218, %208, %184, %180, %176, %172, %154, %135, %131, %127, %112, %79, %69, %31, %24, %14
  %397 = phi i32 [ 1, %14 ], [ 1, %24 ], [ 1, %31 ], [ 0, %2 ], [ 1, %54 ], [ 1, %69 ], [ 1, %112 ], [ 1, %127 ], [ 1, %131 ], [ 1, %135 ], [ 1, %154 ], [ 1, %172 ], [ 1, %176 ], [ 1, %180 ], [ 1, %184 ], [ 1, %208 ], [ 1, %218 ], [ 1, %98 ], [ 1, %222 ], [ 1, %275 ], [ 1, %296 ], [ 2, %310 ], [ 1, %311 ], [ 1, %312 ], [ 1, %325 ], [ 1, %228 ], [ 1, %356 ], [ 1, %360 ], [ 1, %379 ], [ 1, %364 ], [ 0, %386 ], [ 1, %395 ], [ 0, %389 ], [ 1, %382 ], [ 1, %352 ], [ 1, %348 ], [ 1, %282 ], [ 1, %253 ], [ 1, %257 ], [ 1, %60 ], [ 1, %79 ], [ 1, %50 ], [ 1, %99 ], [ 0, %392 ], [ 0, %383 ], !dbg !4149
  ret i32 %397, !dbg !4676
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlDecide_Common(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !4677 {
    #dbg_value(ptr %0, !4679, !DIExpression(), !4681)
    #dbg_value(i32 %1, !4680, !DIExpression(), !4681)
  %3 = and i32 %1, 8, !dbg !4682
  %4 = icmp eq i32 %3, 0, !dbg !4684
  br i1 %4, label %9, label %5, !dbg !4685

5:                                                ; preds = %2
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 4064, !dbg !4686
  %7 = load i32, ptr %6, align 4, !dbg !4686
  %8 = icmp sgt i32 %7, 0, !dbg !4687
  br i1 %8, label %33, label %9, !dbg !4688

9:                                                ; preds = %5, %2
  %10 = and i32 %1, 4, !dbg !4689
  %11 = icmp eq i32 %10, 0, !dbg !4691
  br i1 %11, label %15, label %12, !dbg !4692

12:                                               ; preds = %9
  %13 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 190) #5, !dbg !4693
  %14 = icmp eq i32 %13, 0, !dbg !4694
  br i1 %14, label %15, label %33, !dbg !4695

15:                                               ; preds = %12, %9
  %16 = and i32 %1, 1, !dbg !4696
  %17 = icmp eq i32 %16, 0, !dbg !4698
  br i1 %17, label %27, label %18, !dbg !4699

18:                                               ; preds = %15
  %19 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !4700
  %20 = icmp eq i32 %19, 0, !dbg !4701
  br i1 %20, label %21, label %27, !dbg !4702

21:                                               ; preds = %18
  %22 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 15) #5, !dbg !4703
  %23 = icmp eq i32 %22, 0, !dbg !4704
  br i1 %23, label %24, label %27, !dbg !4705

24:                                               ; preds = %21
  %25 = tail call i32 @BtlChar_TestPrevFlag(ptr noundef %0, i32 noundef 15) #5, !dbg !4706
  %26 = icmp eq i32 %25, 0, !dbg !4707
  br i1 %26, label %33, label %27, !dbg !4708

27:                                               ; preds = %24, %21, %18, %15
  %28 = and i32 %1, 2, !dbg !4709
  %29 = icmp eq i32 %28, 0, !dbg !4711
  br i1 %29, label %35, label %30, !dbg !4712

30:                                               ; preds = %27
  %31 = tail call i32 @BtlChar_IsDead(ptr noundef %0) #5, !dbg !4713
  %32 = icmp eq i32 %31, 0, !dbg !4714
  br i1 %32, label %35, label %33, !dbg !4715

33:                                               ; preds = %30, %24, %12, %5
  %34 = phi i32 [ 17, %24 ], [ 234, %12 ], [ 211, %5 ], [ 210, %30 ]
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef %34) #5, !dbg !4681
  br label %35, !dbg !4716

35:                                               ; preds = %33, %27, %30
  %36 = phi i32 [ 0, %30 ], [ 0, %27 ], [ 1, %33 ], !dbg !4681
  ret i32 %36, !dbg !4716
}

; Function Attrs: noimplicitfloat
declare !dbg !4717 dso_local void @BtlAct_SetQueue(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4720 dso_local i32 @BtlChar_IsFree(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4721 dso_local i32 @BtlMember_HasHealth(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4722 dso_local void @BtlColl_AddActionBit(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4723 dso_local i32 @BtlInput_TestAction(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4724 dso_local i32 @BtlMember_HasKi(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4725 dso_local i32 @Port_CpuCheckFusionInput(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4726 dso_local i32 @Port_CpuCheckTransformInput(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4727 dso_local i32 @BtlParam_GetFlags2(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4728 dso_local i32 @BtlParam_GetAmountA(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4729 dso_local i32 @BtlParam_GetAmountB(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4730 dso_local i32 @BtlAct_TestPoweredSkill(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4733 dso_local i32 @BtlAct_CheckTechniqueInput(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4734 dso_local i32 @BtlAct_CheckSkillInput(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4735 dso_local i32 @BtlParam_GetUnk0(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4736 dso_local i32 @BtlMember_IsKiFull(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4737 dso_local i32 @BtlMember_HasBlast(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4738 dso_local i32 @BtlMove_IsBlastIncoming(ptr noundef, i32 noundef, i32 noundef, i32 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4741 dso_local float @BtlOpp_GetYawFromFacing(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4742 dso_local i32 @BtlAct_GetAction14or16(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4743 dso_local i32 @BtlParam_CanFly(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4744 dso_local i32 @BtlAct_CheckSwitchInput(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4745 dso_local i32 @BtlAct_CheckTransformInput(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4746 dso_local i32 @BtlAct_CheckFusionInput(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, -2147483648) i32 @BtlDecide_Attack(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !4747 {
  %3 = alloca [2 x i32], align 4, !DIAssignID !4802
    #dbg_assign(i1 poison, !4775, !DIExpression(), !4802, ptr %3, !DIExpression(), !4803)
  %4 = alloca [2 x i32], align 4, !DIAssignID !4804
    #dbg_assign(i1 poison, !4782, !DIExpression(), !4804, ptr %4, !DIExpression(), !4805)
  %5 = alloca [2 x i32], align 4, !DIAssignID !4806
    #dbg_assign(i1 poison, !4792, !DIExpression(), !4806, ptr %5, !DIExpression(), !4807)
    #dbg_value(ptr %0, !4749, !DIExpression(), !4808)
    #dbg_value(i32 %1, !4750, !DIExpression(), !4808)
  %6 = tail call i32 @BtlChar_IsFree(ptr noundef %0) #5, !dbg !4809
  %7 = icmp eq i32 %6, 0, !dbg !4811
  br i1 %7, label %513, label %8, !dbg !4812

8:                                                ; preds = %2
  %9 = and i32 %1, 1, !dbg !4813
  %10 = icmp eq i32 %9, 0, !dbg !4815
  br i1 %10, label %24, label %11, !dbg !4816

11:                                               ; preds = %8
  tail call void @BtlColl_AddActionBit(ptr noundef %0, i32 noundef 68) #5, !dbg !4817
  %12 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 52, i32 noundef 1) #5, !dbg !4819
  %13 = icmp eq i32 %12, 0, !dbg !4821
  br i1 %13, label %24, label %14, !dbg !4822

14:                                               ; preds = %11
  %15 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 5) #5, !dbg !4823
  %16 = icmp eq i32 %15, 0, !dbg !4826
  br i1 %16, label %23, label %17, !dbg !4827

17:                                               ; preds = %14
  %18 = tail call float @BtlOpp_GetYawFromFacing(ptr noundef %0) #5, !dbg !4828
  %19 = tail call float @llvm.fabs.f32(float %18), !dbg !4831
  %20 = fcmp ogt float %19, 0x3FFB333320000000, !dbg !4832
  br i1 %20, label %21, label %22, !dbg !4833

21:                                               ; preds = %17
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 58) #5, !dbg !4834
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 1, i32 noundef 68) #5, !dbg !4836
  br label %513, !dbg !4837

22:                                               ; preds = %17
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 68) #5, !dbg !4838
  br label %513, !dbg !4839

23:                                               ; preds = %14
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 68) #5, !dbg !4840
  br label %513, !dbg !4841

24:                                               ; preds = %11, %8
  %25 = and i32 %1, 2, !dbg !4842
  %26 = icmp eq i32 %25, 0, !dbg !4844
  br i1 %26, label %52, label %27, !dbg !4845

27:                                               ; preds = %24
  tail call void @BtlColl_AddActionBit(ptr noundef %0, i32 noundef 71) #5, !dbg !4846
  %28 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 53, i32 noundef 1) #5, !dbg !4848
  %29 = icmp eq i32 %28, 0, !dbg !4850
  br i1 %29, label %31, label %30, !dbg !4851

30:                                               ; preds = %27
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 71) #5, !dbg !4852
  br label %513, !dbg !4854

31:                                               ; preds = %27
  %32 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 54, i32 noundef 1) #5, !dbg !4855
  %33 = icmp eq i32 %32, 0, !dbg !4857
  br i1 %33, label %35, label %34, !dbg !4858

34:                                               ; preds = %31
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 72) #5, !dbg !4859
  br label %513, !dbg !4861

35:                                               ; preds = %31
  %36 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 55, i32 noundef 1) #5, !dbg !4862
  %37 = icmp eq i32 %36, 0, !dbg !4864
  br i1 %37, label %39, label %38, !dbg !4865

38:                                               ; preds = %35
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 73) #5, !dbg !4866
  br label %513, !dbg !4868

39:                                               ; preds = %35
  %40 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 56, i32 noundef 1) #5, !dbg !4869
  %41 = icmp eq i32 %40, 0, !dbg !4871
  br i1 %41, label %43, label %42, !dbg !4872

42:                                               ; preds = %39
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 74) #5, !dbg !4873
  br label %513, !dbg !4875

43:                                               ; preds = %39
  %44 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 57, i32 noundef 1) #5, !dbg !4876
  %45 = icmp eq i32 %44, 0, !dbg !4878
  br i1 %45, label %52, label %46, !dbg !4879

46:                                               ; preds = %43
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 3424, !dbg !4880
  %48 = load i32, ptr %47, align 4, !dbg !4880
  %49 = icmp slt i32 %48, 5, !dbg !4883
  br i1 %49, label %50, label %51, !dbg !4884

50:                                               ; preds = %46
  tail call void @BtlAct_SetQueue(ptr noundef nonnull %0, i32 noundef 0, i32 noundef 75) #5, !dbg !4885
  br label %513, !dbg !4887

51:                                               ; preds = %46
  tail call void @BtlAct_SetQueue(ptr noundef nonnull %0, i32 noundef 0, i32 noundef 76) #5, !dbg !4888
  br label %513

52:                                               ; preds = %43, %24
  %53 = and i32 %1, 8192, !dbg !4890
  %54 = icmp eq i32 %53, 0, !dbg !4892
  br i1 %54, label %75, label %55, !dbg !4893

55:                                               ; preds = %52
  tail call void @BtlColl_AddActionBit(ptr noundef %0, i32 noundef 85) #5, !dbg !4894
  %56 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 58, i32 noundef 1) #5, !dbg !4896
  %57 = icmp eq i32 %56, 0, !dbg !4898
  br i1 %57, label %59, label %58, !dbg !4899

58:                                               ; preds = %55
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 85) #5, !dbg !4900
  br label %513, !dbg !4902

59:                                               ; preds = %55
  %60 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 59, i32 noundef 1) #5, !dbg !4903
  %61 = icmp eq i32 %60, 0, !dbg !4905
  br i1 %61, label %63, label %62, !dbg !4906

62:                                               ; preds = %59
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 86) #5, !dbg !4907
  br label %513, !dbg !4909

63:                                               ; preds = %59
  %64 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 60, i32 noundef 1) #5, !dbg !4910
  %65 = icmp eq i32 %64, 0, !dbg !4912
  br i1 %65, label %67, label %66, !dbg !4913

66:                                               ; preds = %63
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 83) #5, !dbg !4914
  br label %513, !dbg !4916

67:                                               ; preds = %63
  %68 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 61, i32 noundef 1) #5, !dbg !4917
  %69 = icmp eq i32 %68, 0, !dbg !4919
  br i1 %69, label %71, label %70, !dbg !4920

70:                                               ; preds = %67
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 84) #5, !dbg !4921
  br label %513, !dbg !4923

71:                                               ; preds = %67
  %72 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 62, i32 noundef 1) #5, !dbg !4924
  %73 = icmp eq i32 %72, 0, !dbg !4926
  br i1 %73, label %75, label %74, !dbg !4927

74:                                               ; preds = %71
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 87) #5, !dbg !4928
  br label %513, !dbg !4930

75:                                               ; preds = %71, %52
  %76 = and i32 %1, 67108864, !dbg !4931
  %77 = icmp eq i32 %76, 0, !dbg !4933
  br i1 %77, label %102, label %78, !dbg !4934

78:                                               ; preds = %75
  %79 = tail call i32 @BtlParam_GetFlags2(ptr noundef %0) #5, !dbg !4935
  %80 = and i32 %79, 65536, !dbg !4936
  %81 = icmp eq i32 %80, 0, !dbg !4937
  br i1 %81, label %102, label %82, !dbg !4938

82:                                               ; preds = %78
  tail call void @BtlColl_AddActionBit(ptr noundef %0, i32 noundef 109) #5, !dbg !4939
  %83 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 74, i32 noundef 1) #5, !dbg !4941
  %84 = icmp eq i32 %83, 0, !dbg !4943
  br i1 %84, label %86, label %85, !dbg !4944

85:                                               ; preds = %82
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 109) #5, !dbg !4945
  br label %513, !dbg !4947

86:                                               ; preds = %82
  %87 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 75, i32 noundef 1) #5, !dbg !4948
  %88 = icmp eq i32 %87, 0, !dbg !4950
  br i1 %88, label %90, label %89, !dbg !4951

89:                                               ; preds = %86
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 110) #5, !dbg !4952
  br label %513, !dbg !4954

90:                                               ; preds = %86
  %91 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 72, i32 noundef 1) #5, !dbg !4955
  %92 = icmp eq i32 %91, 0, !dbg !4957
  br i1 %92, label %94, label %93, !dbg !4958

93:                                               ; preds = %90
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 107) #5, !dbg !4959
  br label %513, !dbg !4961

94:                                               ; preds = %90
  %95 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 73, i32 noundef 1) #5, !dbg !4962
  %96 = icmp eq i32 %95, 0, !dbg !4964
  br i1 %96, label %98, label %97, !dbg !4965

97:                                               ; preds = %94
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 108) #5, !dbg !4966
  br label %513, !dbg !4968

98:                                               ; preds = %94
  %99 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 76, i32 noundef 1) #5, !dbg !4969
  %100 = icmp eq i32 %99, 0, !dbg !4971
  br i1 %100, label %102, label %101, !dbg !4972

101:                                              ; preds = %98
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 110) #5, !dbg !4973
  br label %513, !dbg !4975

102:                                              ; preds = %98, %78, %75
  %103 = and i32 %1, 4, !dbg !4976
  %104 = icmp eq i32 %103, 0, !dbg !4977
  br i1 %104, label %130, label %105, !dbg !4978

105:                                              ; preds = %102
  %106 = tail call i32 @BtlKiBlast_GetKiCostOf(ptr noundef %0, i32 noundef 0) #5, !dbg !4979
    #dbg_value(i32 %106, !4751, !DIExpression(), !4980)
    #dbg_value(ptr %0, !4754, !DIExpression(), !4980)
  %107 = tail call i32 @BtlMember_HasKi(ptr noundef %0, i32 noundef %106) #5, !dbg !4981
  %108 = icmp eq i32 %107, 0, !dbg !4982
  br i1 %108, label %130, label %109, !dbg !4983

109:                                              ; preds = %105
  %110 = getelementptr inbounds nuw i8, ptr %0, i64 3552, !dbg !4984
  %111 = load i32, ptr %110, align 4, !dbg !4984
  %112 = tail call i32 @BtlParam_GetCount80(ptr noundef %0) #5, !dbg !4985
  %113 = icmp slt i32 %111, %112, !dbg !4986
  br i1 %113, label %114, label %130, !dbg !4987

114:                                              ; preds = %109
  %115 = tail call i32 @BtlMove_CanFireBlast(ptr noundef nonnull %0, i32 noundef 0, ptr noundef null) #5, !dbg !4988
  %116 = icmp eq i32 %115, 0, !dbg !4989
  br i1 %116, label %130, label %117, !dbg !4990

117:                                              ; preds = %114
  tail call void @BtlColl_AddActionBit(ptr noundef nonnull %0, i32 noundef 174) #5, !dbg !4991
  %118 = tail call i32 @BtlInput_TestAction(ptr noundef nonnull %0, i32 noundef 89, i32 noundef 1) #5, !dbg !4993
  %119 = icmp eq i32 %118, 0, !dbg !4995
  br i1 %119, label %130, label %120, !dbg !4996

120:                                              ; preds = %117
  %121 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 5) #5, !dbg !4997
  %122 = icmp eq i32 %121, 0, !dbg !5000
  br i1 %122, label %129, label %123, !dbg !5001

123:                                              ; preds = %120
  %124 = tail call float @BtlOpp_GetYawFromFacing(ptr noundef nonnull %0) #5, !dbg !5002
  %125 = tail call float @llvm.fabs.f32(float %124), !dbg !5005
  %126 = fcmp ogt float %125, 0x3FFB333320000000, !dbg !5006
  br i1 %126, label %127, label %128, !dbg !5007

127:                                              ; preds = %123
  tail call void @BtlAct_SetQueue(ptr noundef nonnull %0, i32 noundef 0, i32 noundef 58) #5, !dbg !5008
  tail call void @BtlAct_SetQueue(ptr noundef nonnull %0, i32 noundef 1, i32 noundef 174) #5, !dbg !5010
  br label %513, !dbg !5011

128:                                              ; preds = %123
  tail call void @BtlAct_SetQueue(ptr noundef nonnull %0, i32 noundef 0, i32 noundef 174) #5, !dbg !5012
  br label %513, !dbg !5013

129:                                              ; preds = %120
  tail call void @BtlAct_SetQueue(ptr noundef nonnull %0, i32 noundef 0, i32 noundef 174) #5, !dbg !5014
  br label %513, !dbg !5015

130:                                              ; preds = %117, %114, %109, %105, %102
  %131 = and i32 %1, 8, !dbg !5016
  %132 = icmp eq i32 %131, 0, !dbg !5017
  br i1 %132, label %149, label %133, !dbg !5018

133:                                              ; preds = %130
  %134 = tail call i32 @BtlKiBlast_GetKiCostOf(ptr noundef %0, i32 noundef 3) #5, !dbg !5019
    #dbg_value(i32 %134, !4755, !DIExpression(), !5020)
    #dbg_value(ptr %0, !4758, !DIExpression(), !5020)
  %135 = tail call i32 @BtlMember_HasKi(ptr noundef %0, i32 noundef %134) #5, !dbg !5021
  %136 = icmp eq i32 %135, 0, !dbg !5022
  br i1 %136, label %149, label %137, !dbg !5023

137:                                              ; preds = %133
  %138 = getelementptr inbounds nuw i8, ptr %0, i64 3552, !dbg !5024
  %139 = load i32, ptr %138, align 4, !dbg !5024
  %140 = tail call i32 @BtlParam_GetCount80(ptr noundef %0) #5, !dbg !5025
  %141 = icmp slt i32 %139, %140, !dbg !5026
  br i1 %141, label %142, label %149, !dbg !5027

142:                                              ; preds = %137
  %143 = tail call i32 @BtlMove_CanFireBlast(ptr noundef nonnull %0, i32 noundef 1, ptr noundef null) #5, !dbg !5028
  %144 = icmp eq i32 %143, 0, !dbg !5029
  br i1 %144, label %149, label %145, !dbg !5030

145:                                              ; preds = %142
  tail call void @BtlColl_AddActionBit(ptr noundef nonnull %0, i32 noundef 175) #5, !dbg !5031
  %146 = tail call i32 @BtlInput_TestAction(ptr noundef nonnull %0, i32 noundef 90, i32 noundef 1) #5, !dbg !5033
  %147 = icmp eq i32 %146, 0, !dbg !5035
  br i1 %147, label %149, label %148, !dbg !5036

148:                                              ; preds = %145
  tail call void @BtlAct_SetQueue(ptr noundef nonnull %0, i32 noundef 0, i32 noundef 175) #5, !dbg !5037
  br label %513, !dbg !5039

149:                                              ; preds = %145, %142, %137, %133, %130
  %150 = and i32 %1, 16384, !dbg !5040
  %151 = icmp eq i32 %150, 0, !dbg !5041
  br i1 %151, label %172, label %152, !dbg !5042

152:                                              ; preds = %149
  %153 = tail call i32 @BtlParam_GetFlags2(ptr noundef %0) #5, !dbg !5043
  %154 = and i32 %153, 16, !dbg !5044
  %155 = icmp eq i32 %154, 0, !dbg !5045
  br i1 %155, label %172, label %156, !dbg !5046

156:                                              ; preds = %152
  %157 = tail call i32 @BtlKiBlast_GetKiCostOf(ptr noundef %0, i32 noundef 4) #5, !dbg !5047
    #dbg_value(i32 %157, !4759, !DIExpression(), !5048)
    #dbg_value(ptr %0, !4762, !DIExpression(), !5048)
  %158 = tail call i32 @BtlMember_HasKi(ptr noundef %0, i32 noundef %157) #5, !dbg !5049
  %159 = icmp eq i32 %158, 0, !dbg !5050
  br i1 %159, label %172, label %160, !dbg !5051

160:                                              ; preds = %156
  %161 = getelementptr inbounds nuw i8, ptr %0, i64 3552, !dbg !5052
  %162 = load i32, ptr %161, align 4, !dbg !5052
  %163 = tail call i32 @BtlParam_GetCount80(ptr noundef %0) #5, !dbg !5053
  %164 = icmp slt i32 %162, %163, !dbg !5054
  br i1 %164, label %165, label %172, !dbg !5055

165:                                              ; preds = %160
  %166 = tail call i32 @BtlMove_CanFireBlast(ptr noundef nonnull %0, i32 noundef 0, ptr noundef null) #5, !dbg !5056
  %167 = icmp eq i32 %166, 0, !dbg !5057
  br i1 %167, label %172, label %168, !dbg !5058

168:                                              ; preds = %165
  tail call void @BtlColl_AddActionBit(ptr noundef nonnull %0, i32 noundef 176) #5, !dbg !5059
  %169 = tail call i32 @BtlInput_TestAction(ptr noundef nonnull %0, i32 noundef 89, i32 noundef 1) #5, !dbg !5061
  %170 = icmp eq i32 %169, 0, !dbg !5063
  br i1 %170, label %172, label %171, !dbg !5064

171:                                              ; preds = %168
  tail call void @BtlAct_SetQueue(ptr noundef nonnull %0, i32 noundef 0, i32 noundef 176) #5, !dbg !5065
  br label %513, !dbg !5067

172:                                              ; preds = %168, %165, %160, %156, %152, %149
  %173 = and i32 %1, 32768, !dbg !5068
  %174 = icmp eq i32 %173, 0, !dbg !5069
  br i1 %174, label %195, label %175, !dbg !5070

175:                                              ; preds = %172
  %176 = tail call i32 @BtlParam_GetFlags2(ptr noundef %0) #5, !dbg !5071
  %177 = and i32 %176, 16, !dbg !5072
  %178 = icmp eq i32 %177, 0, !dbg !5073
  br i1 %178, label %195, label %179, !dbg !5074

179:                                              ; preds = %175
  %180 = tail call i32 @BtlKiBlast_GetKiCostOf(ptr noundef %0, i32 noundef 7) #5, !dbg !5075
    #dbg_value(i32 %180, !4763, !DIExpression(), !5076)
    #dbg_value(ptr %0, !4766, !DIExpression(), !5076)
  %181 = tail call i32 @BtlMember_HasKi(ptr noundef %0, i32 noundef %180) #5, !dbg !5077
  %182 = icmp eq i32 %181, 0, !dbg !5078
  br i1 %182, label %195, label %183, !dbg !5079

183:                                              ; preds = %179
  %184 = getelementptr inbounds nuw i8, ptr %0, i64 3552, !dbg !5080
  %185 = load i32, ptr %184, align 4, !dbg !5080
  %186 = tail call i32 @BtlParam_GetCount80(ptr noundef %0) #5, !dbg !5081
  %187 = icmp slt i32 %185, %186, !dbg !5082
  br i1 %187, label %188, label %195, !dbg !5083

188:                                              ; preds = %183
  %189 = tail call i32 @BtlMove_CanFireBlast(ptr noundef nonnull %0, i32 noundef 1, ptr noundef null) #5, !dbg !5084
  %190 = icmp eq i32 %189, 0, !dbg !5085
  br i1 %190, label %195, label %191, !dbg !5086

191:                                              ; preds = %188
  tail call void @BtlColl_AddActionBit(ptr noundef nonnull %0, i32 noundef 177) #5, !dbg !5087
  %192 = tail call i32 @BtlInput_TestAction(ptr noundef nonnull %0, i32 noundef 90, i32 noundef 1) #5, !dbg !5089
  %193 = icmp eq i32 %192, 0, !dbg !5091
  br i1 %193, label %195, label %194, !dbg !5092

194:                                              ; preds = %191
  tail call void @BtlAct_SetQueue(ptr noundef nonnull %0, i32 noundef 0, i32 noundef 177) #5, !dbg !5093
  br label %513, !dbg !5095

195:                                              ; preds = %191, %188, %183, %179, %175, %172
  %196 = and i32 %1, 65536, !dbg !5096
  %197 = icmp eq i32 %196, 0, !dbg !5098
  br i1 %197, label %202, label %198, !dbg !5099

198:                                              ; preds = %195
  %199 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 64, i32 noundef 1) #5, !dbg !5100
  %200 = icmp eq i32 %199, 0, !dbg !5101
  br i1 %200, label %202, label %201, !dbg !5102

201:                                              ; preds = %198
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 89) #5, !dbg !5103
  br label %513, !dbg !5105

202:                                              ; preds = %198, %195
  %203 = and i32 %1, 131072, !dbg !5106
  %204 = icmp eq i32 %203, 0, !dbg !5107
  br i1 %204, label %225, label %205, !dbg !5108

205:                                              ; preds = %202
  %206 = tail call i32 @BtlParam_GetFlags2(ptr noundef %0) #5, !dbg !5109
  %207 = and i32 %206, 16, !dbg !5110
  %208 = icmp eq i32 %207, 0, !dbg !5111
  br i1 %208, label %225, label %209, !dbg !5112

209:                                              ; preds = %205
  %210 = tail call i32 @BtlKiBlast_GetKiCostOf(ptr noundef %0, i32 noundef 8) #5, !dbg !5113
    #dbg_value(i32 %210, !4767, !DIExpression(), !5114)
    #dbg_value(ptr %0, !4770, !DIExpression(), !5114)
  %211 = tail call i32 @BtlMember_HasKi(ptr noundef %0, i32 noundef %210) #5, !dbg !5115
  %212 = icmp eq i32 %211, 0, !dbg !5116
  br i1 %212, label %225, label %213, !dbg !5117

213:                                              ; preds = %209
  %214 = getelementptr inbounds nuw i8, ptr %0, i64 3552, !dbg !5118
  %215 = load i32, ptr %214, align 4, !dbg !5118
  %216 = tail call i32 @BtlParam_GetCount80(ptr noundef %0) #5, !dbg !5119
  %217 = icmp slt i32 %215, %216, !dbg !5120
  br i1 %217, label %218, label %225, !dbg !5121

218:                                              ; preds = %213
  %219 = tail call i32 @BtlMove_CanFireBlast(ptr noundef nonnull %0, i32 noundef 0, ptr noundef null) #5, !dbg !5122
  %220 = icmp eq i32 %219, 0, !dbg !5123
  br i1 %220, label %225, label %221, !dbg !5124

221:                                              ; preds = %218
  tail call void @BtlColl_AddActionBit(ptr noundef nonnull %0, i32 noundef 178) #5, !dbg !5125
  %222 = tail call i32 @BtlInput_TestAction(ptr noundef nonnull %0, i32 noundef 89, i32 noundef 1) #5, !dbg !5127
  %223 = icmp eq i32 %222, 0, !dbg !5129
  br i1 %223, label %225, label %224, !dbg !5130

224:                                              ; preds = %221
  tail call void @BtlAct_SetQueue(ptr noundef nonnull %0, i32 noundef 0, i32 noundef 178) #5, !dbg !5131
  br label %513, !dbg !5133

225:                                              ; preds = %221, %218, %213, %209, %205, %202
  %226 = and i32 %1, 262144, !dbg !5134
  %227 = icmp eq i32 %226, 0, !dbg !5135
  br i1 %227, label %248, label %228, !dbg !5136

228:                                              ; preds = %225
  %229 = tail call i32 @BtlParam_GetFlags2(ptr noundef %0) #5, !dbg !5137
  %230 = and i32 %229, 16, !dbg !5138
  %231 = icmp eq i32 %230, 0, !dbg !5139
  br i1 %231, label %248, label %232, !dbg !5140

232:                                              ; preds = %228
  %233 = tail call i32 @BtlKiBlast_GetKiCostOf(ptr noundef %0, i32 noundef 11) #5, !dbg !5141
    #dbg_value(i32 %233, !4771, !DIExpression(), !5142)
    #dbg_value(ptr %0, !4774, !DIExpression(), !5142)
  %234 = tail call i32 @BtlMember_HasKi(ptr noundef %0, i32 noundef %233) #5, !dbg !5143
  %235 = icmp eq i32 %234, 0, !dbg !5144
  br i1 %235, label %248, label %236, !dbg !5145

236:                                              ; preds = %232
  %237 = getelementptr inbounds nuw i8, ptr %0, i64 3552, !dbg !5146
  %238 = load i32, ptr %237, align 4, !dbg !5146
  %239 = tail call i32 @BtlParam_GetCount80(ptr noundef %0) #5, !dbg !5147
  %240 = icmp slt i32 %238, %239, !dbg !5148
  br i1 %240, label %241, label %248, !dbg !5149

241:                                              ; preds = %236
  %242 = tail call i32 @BtlMove_CanFireBlast(ptr noundef nonnull %0, i32 noundef 1, ptr noundef null) #5, !dbg !5150
  %243 = icmp eq i32 %242, 0, !dbg !5151
  br i1 %243, label %248, label %244, !dbg !5152

244:                                              ; preds = %241
  tail call void @BtlColl_AddActionBit(ptr noundef nonnull %0, i32 noundef 179) #5, !dbg !5153
  %245 = tail call i32 @BtlInput_TestAction(ptr noundef nonnull %0, i32 noundef 90, i32 noundef 1) #5, !dbg !5155
  %246 = icmp eq i32 %245, 0, !dbg !5157
  br i1 %246, label %248, label %247, !dbg !5158

247:                                              ; preds = %244
  tail call void @BtlAct_SetQueue(ptr noundef nonnull %0, i32 noundef 0, i32 noundef 179) #5, !dbg !5159
  br label %513, !dbg !5161

248:                                              ; preds = %244, %241, %236, %232, %228, %225
  %249 = and i32 %1, 16, !dbg !5162
  %250 = icmp eq i32 %249, 0, !dbg !5164
  br i1 %250, label %259, label %251, !dbg !5165

251:                                              ; preds = %248
  %252 = tail call i32 @BtlParam_GetFlags2(ptr noundef %0) #5, !dbg !5166
  %253 = and i32 %252, 2048, !dbg !5167
  %254 = icmp eq i32 %253, 0, !dbg !5168
  br i1 %254, label %259, label %255, !dbg !5169

255:                                              ; preds = %251
  tail call void @BtlColl_AddActionBit(ptr noundef %0, i32 noundef 94) #5, !dbg !5170
  %256 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 77, i32 noundef 1) #5, !dbg !5172
  %257 = icmp eq i32 %256, 0, !dbg !5174
  br i1 %257, label %259, label %258, !dbg !5175

258:                                              ; preds = %255
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 94) #5, !dbg !5176
  br label %513, !dbg !5178

259:                                              ; preds = %255, %251, %248
  %260 = and i32 %1, 8388608, !dbg !5179
  %261 = icmp eq i32 %260, 0, !dbg !5180
  br i1 %261, label %287, label %262, !dbg !5181

262:                                              ; preds = %259
  %263 = tail call i32 @BtlParam_GetFlags2(ptr noundef %0) #5, !dbg !5182
  %264 = and i32 %263, 2048, !dbg !5183
  %265 = icmp eq i32 %264, 0, !dbg !5184
  br i1 %265, label %287, label %266, !dbg !5185

266:                                              ; preds = %262
  tail call void @BtlColl_AddActionBit(ptr noundef %0, i32 noundef 94) #5, !dbg !5186
  %267 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 77, i32 noundef 1) #5, !dbg !5187
  %268 = icmp eq i32 %267, 0, !dbg !5188
  br i1 %268, label %287, label %269, !dbg !5189

269:                                              ; preds = %266
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #6, !dbg !5190
  %270 = call ptr @memset(ptr noundef nonnull %3, i32 noundef 0, i32 noundef 8) #5, !dbg !5191
    #dbg_value(i32 0, !4780, !DIExpression(), !4803)
  %271 = call i32 @BtlParam_GetUnk8A(ptr noundef %0, i32 noundef 1) #5, !dbg !5192
  switch i32 %271, label %272 [
    i32 0, label %273
    i32 1, label %274
  ], !dbg !5193

272:                                              ; preds = %269
    #dbg_value(i32 0, !4780, !DIExpression(), !4803)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6, !dbg !5194
  br label %287

273:                                              ; preds = %269
  store i32 94, ptr %3, align 4, !dbg !5195, !DIAssignID !5197
    #dbg_assign(i32 94, !4775, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !5197, ptr %3, !DIExpression(), !4803)
    #dbg_value(i32 1, !4780, !DIExpression(), !4803)
  br label %276, !dbg !5198

274:                                              ; preds = %269
  store i32 64, ptr %3, align 4, !dbg !5199, !DIAssignID !5200
    #dbg_assign(i32 64, !4775, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !5200, ptr %3, !DIExpression(), !4803)
  %275 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !5201
  store i32 94, ptr %275, align 4, !dbg !5202, !DIAssignID !5203
    #dbg_assign(i32 94, !4775, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !5203, ptr %275, !DIExpression(), !4803)
    #dbg_value(i32 2, !4780, !DIExpression(), !4803)
  br label %276, !dbg !5204

276:                                              ; preds = %274, %273
  %277 = phi i32 [ 2, %274 ], [ 1, %273 ], !dbg !4803
    #dbg_value(i32 %277, !4780, !DIExpression(), !4803)
    #dbg_value(i32 0, !4781, !DIExpression(), !4803)
  %278 = zext nneg i32 %277 to i64, !dbg !5205
  br label %279, !dbg !5209

279:                                              ; preds = %276, %279
  %280 = phi i64 [ 0, %276 ], [ %284, %279 ]
    #dbg_value(i64 %280, !4781, !DIExpression(), !4803)
  %281 = getelementptr inbounds nuw i32, ptr %3, i64 %280, !dbg !5210
  %282 = load i32, ptr %281, align 4, !dbg !5210
  %283 = trunc nuw nsw i64 %280 to i32, !dbg !5212
  call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef %283, i32 noundef %282) #5, !dbg !5212
  %284 = add nuw nsw i64 %280, 1, !dbg !5213
    #dbg_value(i64 %284, !4781, !DIExpression(), !4803)
  %285 = icmp eq i64 %284, %278, !dbg !5205
  br i1 %285, label %286, label %279, !dbg !5214, !llvm.loop !5215

286:                                              ; preds = %279
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6, !dbg !5194
  br label %513

287:                                              ; preds = %272, %266, %262, %259
  %288 = and i32 %1, 32, !dbg !5218
  %289 = icmp eq i32 %288, 0, !dbg !5220
  br i1 %289, label %298, label %290, !dbg !5221

290:                                              ; preds = %287
  %291 = call i32 @BtlParam_GetFlags2(ptr noundef %0) #5, !dbg !5222
  %292 = and i32 %291, 4096, !dbg !5223
  %293 = icmp eq i32 %292, 0, !dbg !5224
  br i1 %293, label %298, label %294, !dbg !5225

294:                                              ; preds = %290
  call void @BtlColl_AddActionBit(ptr noundef %0, i32 noundef 95) #5, !dbg !5226
  %295 = call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 78, i32 noundef 1) #5, !dbg !5228
  %296 = icmp eq i32 %295, 0, !dbg !5230
  br i1 %296, label %298, label %297, !dbg !5231

297:                                              ; preds = %294
  call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 95) #5, !dbg !5232
  br label %513, !dbg !5234

298:                                              ; preds = %294, %290, %287
  %299 = and i32 %1, 16777216, !dbg !5235
  %300 = icmp eq i32 %299, 0, !dbg !5236
  br i1 %300, label %326, label %301, !dbg !5237

301:                                              ; preds = %298
  %302 = call i32 @BtlParam_GetFlags2(ptr noundef %0) #5, !dbg !5238
  %303 = and i32 %302, 4096, !dbg !5239
  %304 = icmp eq i32 %303, 0, !dbg !5240
  br i1 %304, label %326, label %305, !dbg !5241

305:                                              ; preds = %301
  call void @BtlColl_AddActionBit(ptr noundef %0, i32 noundef 95) #5, !dbg !5242
  %306 = call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 78, i32 noundef 1) #5, !dbg !5243
  %307 = icmp eq i32 %306, 0, !dbg !5244
  br i1 %307, label %326, label %308, !dbg !5245

308:                                              ; preds = %305
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #6, !dbg !5246
  %309 = call ptr @memset(ptr noundef nonnull %4, i32 noundef 0, i32 noundef 8) #5, !dbg !5247
    #dbg_value(i32 0, !4787, !DIExpression(), !4805)
  %310 = call i32 @BtlParam_GetUnk8A(ptr noundef %0, i32 noundef 2) #5, !dbg !5248
  switch i32 %310, label %311 [
    i32 0, label %312
    i32 1, label %313
  ], !dbg !5249

311:                                              ; preds = %308
    #dbg_value(i32 poison, !4787, !DIExpression(), !4805)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #6, !dbg !5250
  br label %326

312:                                              ; preds = %308
  store i32 95, ptr %4, align 4, !dbg !5251, !DIAssignID !5253
    #dbg_assign(i32 95, !4782, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !5253, ptr %4, !DIExpression(), !4805)
    #dbg_value(i32 1, !4787, !DIExpression(), !4805)
  br label %315, !dbg !5254

313:                                              ; preds = %308
  store i32 64, ptr %4, align 4, !dbg !5255, !DIAssignID !5256
    #dbg_assign(i32 64, !4782, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !5256, ptr %4, !DIExpression(), !4805)
  %314 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !5257
  store i32 95, ptr %314, align 4, !dbg !5258, !DIAssignID !5259
    #dbg_assign(i32 95, !4782, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !5259, ptr %314, !DIExpression(), !4805)
    #dbg_value(i32 2, !4787, !DIExpression(), !4805)
  br label %315, !dbg !5260

315:                                              ; preds = %313, %312
  %316 = phi i32 [ 2, %313 ], [ 1, %312 ], !dbg !4805
    #dbg_value(i32 %316, !4787, !DIExpression(), !4805)
    #dbg_value(i32 0, !4788, !DIExpression(), !4805)
  %317 = zext nneg i32 %316 to i64, !dbg !5261
  br label %318, !dbg !5265

318:                                              ; preds = %315, %318
  %319 = phi i64 [ 0, %315 ], [ %323, %318 ]
    #dbg_value(i64 %319, !4788, !DIExpression(), !4805)
  %320 = getelementptr inbounds nuw i32, ptr %4, i64 %319, !dbg !5266
  %321 = load i32, ptr %320, align 4, !dbg !5266
  %322 = trunc nuw nsw i64 %319 to i32, !dbg !5268
  call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef %322, i32 noundef %321) #5, !dbg !5268
  %323 = add nuw nsw i64 %319, 1, !dbg !5269
    #dbg_value(i64 %323, !4788, !DIExpression(), !4805)
  %324 = icmp eq i64 %323, %317, !dbg !5261
  br i1 %324, label %325, label %318, !dbg !5270, !llvm.loop !5271

325:                                              ; preds = %318
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #6, !dbg !5250
  br label %513

326:                                              ; preds = %311, %305, %301, %298
  %327 = and i32 %1, 2097152, !dbg !5274
  %328 = icmp eq i32 %327, 0, !dbg !5275
  br i1 %328, label %349, label %329, !dbg !5276

329:                                              ; preds = %326
    #dbg_value(i32 0, !4789, !DIExpression(), !5277)
  %330 = getelementptr inbounds nuw i8, ptr %0, i64 3424, !dbg !5278
  %331 = load i32, ptr %330, align 4, !dbg !5278
  %332 = add nsw i32 %331, 4, !dbg !5279
  %333 = srem i32 %332, 5, !dbg !5280
  %334 = call i32 @BtlParam_GetUnk84(ptr noundef %0, i32 noundef %333) #5, !dbg !5281
  switch i32 %334, label %344 [
    i32 0, label %335
    i32 1, label %336
    i32 2, label %337
    i32 3, label %338
    i32 4, label %339
    i32 5, label %340
  ], !dbg !5282

335:                                              ; preds = %329
    #dbg_value(i32 96, !4789, !DIExpression(), !5277)
  br label %344, !dbg !5283

336:                                              ; preds = %329
    #dbg_value(i32 97, !4789, !DIExpression(), !5277)
  br label %344, !dbg !5285

337:                                              ; preds = %329
    #dbg_value(i32 98, !4789, !DIExpression(), !5277)
  br label %344, !dbg !5286

338:                                              ; preds = %329
    #dbg_value(i32 99, !4789, !DIExpression(), !5277)
  br label %344, !dbg !5287

339:                                              ; preds = %329
    #dbg_value(i32 102, !4789, !DIExpression(), !5277)
  br label %344, !dbg !5288

340:                                              ; preds = %329
  %341 = call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 143) #5, !dbg !5289
  %342 = icmp eq i32 %341, 0, !dbg !5289
  %343 = select i1 %342, i32 101, i32 100, !dbg !5290
    #dbg_value(i32 %343, !4789, !DIExpression(), !5277)
  br label %344, !dbg !5291

344:                                              ; preds = %329, %340, %339, %338, %337, %336, %335
  %345 = phi i32 [ 0, %329 ], [ 96, %335 ], [ 97, %336 ], [ 98, %337 ], [ 99, %338 ], [ 102, %339 ], [ %343, %340 ], !dbg !5277
    #dbg_value(i32 %345, !4789, !DIExpression(), !5277)
  call void @BtlColl_AddActionBit(ptr noundef nonnull %0, i32 noundef %345) #5, !dbg !5292
  %346 = call i32 @BtlInput_TestAction(ptr noundef nonnull %0, i32 noundef 66, i32 noundef 1) #5, !dbg !5293
  %347 = icmp eq i32 %346, 0, !dbg !5295
  br i1 %347, label %349, label %348, !dbg !5296

348:                                              ; preds = %344
  call void @BtlAct_SetQueue(ptr noundef nonnull %0, i32 noundef 0, i32 noundef %345) #5, !dbg !5297
  br label %513

349:                                              ; preds = %344, %326
  %350 = and i32 %1, 171966464, !dbg !5299
  %351 = icmp eq i32 %350, 0, !dbg !5300
  br i1 %351, label %402, label %352, !dbg !5301

352:                                              ; preds = %349
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #6, !dbg !5302
  %353 = call ptr @memset(ptr noundef nonnull %5, i32 noundef 0, i32 noundef 8) #5, !dbg !5303
    #dbg_value(i32 0, !4795, !DIExpression(), !4807)
    #dbg_value(i32 -1, !4796, !DIExpression(), !4807)
    #dbg_value(i32 -1, !4797, !DIExpression(), !4807)
  %354 = and i32 %1, 4194304, !dbg !5304
  %355 = icmp eq i32 %354, 0, !dbg !5306
  br i1 %355, label %356, label %362, !dbg !5307

356:                                              ; preds = %352
  %357 = and i32 %1, 33554432, !dbg !5308
  %358 = icmp eq i32 %357, 0, !dbg !5310
  br i1 %358, label %359, label %362, !dbg !5311

359:                                              ; preds = %356
  %360 = call i32 @BtlParam_GetCount80(ptr noundef %0) #5, !dbg !5312
  %361 = icmp slt i32 %360, 1, !dbg !5314
  br i1 %361, label %362, label %400, !dbg !5315

362:                                              ; preds = %359, %352, %356
  %363 = phi i32 [ 3, %356 ], [ 0, %352 ], [ 4, %359 ], !dbg !4807
  %364 = phi i32 [ 66, %356 ], [ 66, %352 ], [ 88, %359 ], !dbg !4807
    #dbg_value(i32 %364, !4797, !DIExpression(), !4807)
    #dbg_value(i32 %363, !4796, !DIExpression(), !4807)
  %365 = call i32 @BtlParam_GetUnk8A(ptr noundef %0, i32 noundef %363) #5, !dbg !5316
  switch i32 %365, label %400 [
    i32 1, label %366
    i32 0, label %381
    i32 3, label %367
    i32 2, label %368
    i32 5, label %369
    i32 4, label %370
    i32 7, label %371
    i32 6, label %372
    i32 9, label %373
    i32 8, label %374
    i32 11, label %375
    i32 10, label %376
  ], !dbg !5319

366:                                              ; preds = %362
  store i32 64, ptr %5, align 4, !dbg !5320, !DIAssignID !5322
    #dbg_assign(i32 64, !4792, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !5322, ptr %5, !DIExpression(), !4807)
    #dbg_value(i32 1, !4795, !DIExpression(), !4807)
  br label %381, !dbg !5323

367:                                              ; preds = %362
  store i32 64, ptr %5, align 4, !dbg !5324, !DIAssignID !5325
    #dbg_assign(i32 64, !4792, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !5325, ptr %5, !DIExpression(), !4807)
    #dbg_value(i32 1, !4795, !DIExpression(), !4807)
  br label %381, !dbg !5326

368:                                              ; preds = %362
    #dbg_value(i32 poison, !4795, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4807)
  br label %381, !dbg !5327

369:                                              ; preds = %362
  store i32 64, ptr %5, align 4, !dbg !5328, !DIAssignID !5329
    #dbg_assign(i32 64, !4792, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !5329, ptr %5, !DIExpression(), !4807)
    #dbg_value(i32 1, !4795, !DIExpression(), !4807)
  br label %381, !dbg !5330

370:                                              ; preds = %362
    #dbg_value(i32 poison, !4795, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4807)
  br label %381, !dbg !5331

371:                                              ; preds = %362
  store i32 64, ptr %5, align 4, !dbg !5332, !DIAssignID !5333
    #dbg_assign(i32 64, !4792, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !5333, ptr %5, !DIExpression(), !4807)
    #dbg_value(i32 1, !4795, !DIExpression(), !4807)
  br label %381, !dbg !5334

372:                                              ; preds = %362
    #dbg_value(i32 poison, !4795, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4807)
  br label %381, !dbg !5335

373:                                              ; preds = %362
  store i32 64, ptr %5, align 4, !dbg !5336, !DIAssignID !5337
    #dbg_assign(i32 64, !4792, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !5337, ptr %5, !DIExpression(), !4807)
    #dbg_value(i32 1, !4795, !DIExpression(), !4807)
  br label %381, !dbg !5338

374:                                              ; preds = %362
    #dbg_value(i32 poison, !4795, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4807)
  br label %381, !dbg !5339

375:                                              ; preds = %362
  store i32 64, ptr %5, align 4, !dbg !5340, !DIAssignID !5341
    #dbg_assign(i32 64, !4792, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !5341, ptr %5, !DIExpression(), !4807)
    #dbg_value(i32 1, !4795, !DIExpression(), !4807)
  br label %376, !dbg !5342

376:                                              ; preds = %362, %375
  %377 = phi i32 [ 1, %375 ], [ 0, %362 ], !dbg !4807
    #dbg_value(i32 %377, !4795, !DIExpression(), !4807)
  %378 = call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 143) #5, !dbg !5343
  %379 = icmp eq i32 %378, 0, !dbg !5343
  %380 = select i1 %379, i32 101, i32 100, !dbg !5344
    #dbg_value(i32 %377, !4795, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4807)
  br label %381, !dbg !5345

381:                                              ; preds = %373, %371, %369, %367, %366, %362, %368, %370, %372, %374, %376
  %382 = phi i32 [ %377, %376 ], [ %365, %366 ], [ 0, %368 ], [ 0, %370 ], [ 0, %372 ], [ %365, %362 ], [ 1, %367 ], [ 1, %369 ], [ 1, %371 ], [ 1, %373 ], [ 0, %374 ]
  %383 = phi i32 [ %380, %376 ], [ 96, %366 ], [ 97, %368 ], [ 98, %370 ], [ 99, %372 ], [ 96, %362 ], [ 97, %367 ], [ 98, %369 ], [ 99, %371 ], [ 102, %373 ], [ 102, %374 ]
  %384 = zext nneg i32 %382 to i64, !dbg !5346
  %385 = getelementptr inbounds nuw i32, ptr %5, i64 %384, !dbg !5346
  store i32 %383, ptr %385, align 4, !dbg !5346
  %386 = add nuw nsw i32 %382, 1, !dbg !5346
    #dbg_value(i32 %386, !4795, !DIExpression(), !4807)
  %387 = zext nneg i32 %386 to i64, !dbg !5347
  %388 = getelementptr i32, ptr %5, i64 %387, !dbg !5347
  %389 = getelementptr i8, ptr %388, i64 -4, !dbg !5347
  %390 = load i32, ptr %389, align 4, !dbg !5347
  call void @BtlColl_AddActionBit(ptr noundef %0, i32 noundef %390) #5, !dbg !5350
  %391 = call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef %364, i32 noundef 1) #5, !dbg !5351
  %392 = icmp eq i32 %391, 0, !dbg !5353
  br i1 %392, label %400, label %393, !dbg !5354

393:                                              ; preds = %381, %393
  %394 = phi i64 [ %398, %393 ], [ 0, %381 ]
    #dbg_value(i64 %394, !4798, !DIExpression(), !4807)
  %395 = getelementptr inbounds nuw i32, ptr %5, i64 %394, !dbg !5355
  %396 = load i32, ptr %395, align 4, !dbg !5355
  %397 = trunc nuw nsw i64 %394 to i32, !dbg !5359
  call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef %397, i32 noundef %396) #5, !dbg !5359
  %398 = add nuw nsw i64 %394, 1, !dbg !5360
    #dbg_value(i64 %398, !4798, !DIExpression(), !4807)
  %399 = icmp eq i64 %398, %387, !dbg !5361
  br i1 %399, label %401, label %393, !dbg !5362, !llvm.loop !5363

400:                                              ; preds = %359, %381, %362
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #6, !dbg !5366
  br label %402

401:                                              ; preds = %393
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #6, !dbg !5366
  br label %513

402:                                              ; preds = %400, %349
  %403 = and i32 %1, 192, !dbg !5367
  %404 = icmp eq i32 %403, 0, !dbg !5369
  br i1 %404, label %414, label %405, !dbg !5370

405:                                              ; preds = %402
  %406 = call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 19) #5, !dbg !5371
  %407 = and i32 %1, 128
  %408 = or i32 %406, %407, !dbg !5372
  %409 = icmp eq i32 %408, 0, !dbg !5372
  br i1 %409, label %414, label %410, !dbg !5372

410:                                              ; preds = %405
  call void @BtlColl_AddActionBit(ptr noundef %0, i32 noundef 180) #5, !dbg !5373
  %411 = call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 92, i32 noundef 1) #5, !dbg !5375
  %412 = icmp eq i32 %411, 0, !dbg !5377
  br i1 %412, label %414, label %413, !dbg !5378

413:                                              ; preds = %410
  call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 180) #5, !dbg !5379
  br label %513, !dbg !5381

414:                                              ; preds = %405, %410, %402
  %415 = and i32 %1, 768, !dbg !5382
  %416 = icmp eq i32 %415, 0, !dbg !5384
  br i1 %416, label %430, label %417, !dbg !5385

417:                                              ; preds = %414
  %418 = call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 19) #5, !dbg !5386
  %419 = and i32 %1, 512
  %420 = or i32 %418, %419, !dbg !5387
  %421 = icmp eq i32 %420, 0, !dbg !5387
  br i1 %421, label %430, label %422, !dbg !5387

422:                                              ; preds = %417
  %423 = call i32 @BtlParam_GetFlags2(ptr noundef %0) #5, !dbg !5388
  %424 = and i32 %423, 524288, !dbg !5389
  %425 = icmp eq i32 %424, 0, !dbg !5390
  br i1 %425, label %430, label %426, !dbg !5391

426:                                              ; preds = %422
  call void @BtlColl_AddActionBit(ptr noundef %0, i32 noundef 182) #5, !dbg !5392
  %427 = call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 94, i32 noundef 1) #5, !dbg !5394
  %428 = icmp eq i32 %427, 0, !dbg !5396
  br i1 %428, label %430, label %429, !dbg !5397

429:                                              ; preds = %426
  call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 182) #5, !dbg !5398
  br label %513, !dbg !5400

430:                                              ; preds = %417, %426, %422, %414
  %431 = and i32 %1, 524288, !dbg !5401
  %432 = icmp eq i32 %431, 0, !dbg !5403
  br i1 %432, label %446, label %433, !dbg !5404

433:                                              ; preds = %430
  %434 = getelementptr inbounds nuw i8, ptr %0, i64 3432, !dbg !5405
  %435 = load i32, ptr %434, align 4, !dbg !5405
  %436 = getelementptr inbounds nuw i8, ptr %0, i64 3436, !dbg !5406
  %437 = load i32, ptr %436, align 4, !dbg !5406
  %438 = icmp slt i32 %435, %437, !dbg !5407
  br i1 %438, label %439, label %446, !dbg !5408

439:                                              ; preds = %433
  %440 = call i32 @BtlMember_HasKi(ptr noundef nonnull %0, i32 noundef 5000) #5, !dbg !5409
  %441 = icmp eq i32 %440, 0, !dbg !5410
  br i1 %441, label %446, label %442, !dbg !5411

442:                                              ; preds = %439
  call void @BtlColl_AddActionBit(ptr noundef nonnull %0, i32 noundef 25) #5, !dbg !5412
  %443 = call i32 @BtlInput_TestAction(ptr noundef nonnull %0, i32 noundef 42, i32 noundef 1) #5, !dbg !5414
  %444 = icmp eq i32 %443, 0, !dbg !5416
  br i1 %444, label %446, label %445, !dbg !5417

445:                                              ; preds = %442
  call void @BtlAct_SetQueue(ptr noundef nonnull %0, i32 noundef 0, i32 noundef 25) #5, !dbg !5418
  br label %513, !dbg !5420

446:                                              ; preds = %442, %439, %433, %430
  %447 = and i32 %1, 1048576, !dbg !5421
  %448 = icmp eq i32 %447, 0, !dbg !5422
  br i1 %448, label %488, label %449, !dbg !5423

449:                                              ; preds = %446
  %450 = call i32 @BtlDecide_QueueAttack(ptr noundef %0, i32 noundef 155) #7, !dbg !5424
    #dbg_value(i32 %450, !4799, !DIExpression(), !5425)
  %451 = icmp eq i32 %450, 0, !dbg !5426
  br i1 %451, label %452, label %513, !dbg !5428

452:                                              ; preds = %449
  %453 = getelementptr inbounds nuw i8, ptr %0, i64 3440, !dbg !5429
  %454 = load i32, ptr %453, align 4, !dbg !5429
  %455 = getelementptr inbounds nuw i8, ptr %0, i64 3444, !dbg !5431
  %456 = load i32, ptr %455, align 4, !dbg !5431
  %457 = icmp slt i32 %454, %456, !dbg !5432
  br i1 %457, label %458, label %478, !dbg !5433

458:                                              ; preds = %452
  %459 = call i32 @BtlParam_GetFlags2(ptr noundef nonnull %0) #5, !dbg !5434
  %460 = and i32 %459, 8192, !dbg !5437
  %461 = icmp eq i32 %460, 0, !dbg !5438
  br i1 %461, label %488, label %462, !dbg !5439

462:                                              ; preds = %458
  call void @BtlColl_AddActionBit(ptr noundef nonnull %0, i32 noundef 92) #5, !dbg !5440
  %463 = call i32 @BtlInput_TestAction(ptr noundef nonnull %0, i32 noundef 68, i32 noundef 1) #5, !dbg !5442
  %464 = icmp eq i32 %463, 0, !dbg !5444
  br i1 %464, label %466, label %465, !dbg !5445

465:                                              ; preds = %462
  call void @BtlAct_SetQueue(ptr noundef nonnull %0, i32 noundef 0, i32 noundef 92) #5, !dbg !5446
  br label %513, !dbg !5448

466:                                              ; preds = %462
  %467 = call i32 @BtlInput_TestAction(ptr noundef nonnull %0, i32 noundef 69, i32 noundef 1) #5, !dbg !5449
  %468 = icmp eq i32 %467, 0, !dbg !5451
  br i1 %468, label %470, label %469, !dbg !5452

469:                                              ; preds = %466
  call void @BtlAct_SetQueue(ptr noundef nonnull %0, i32 noundef 0, i32 noundef 93) #5, !dbg !5453
  br label %513, !dbg !5455

470:                                              ; preds = %466
  %471 = call i32 @BtlInput_TestAction(ptr noundef nonnull %0, i32 noundef 70, i32 noundef 1) #5, !dbg !5456
  %472 = icmp eq i32 %471, 0, !dbg !5458
  br i1 %472, label %474, label %473, !dbg !5459

473:                                              ; preds = %470
  call void @BtlAct_SetQueue(ptr noundef nonnull %0, i32 noundef 0, i32 noundef 90) #5, !dbg !5460
  br label %513, !dbg !5462

474:                                              ; preds = %470
  %475 = call i32 @BtlInput_TestAction(ptr noundef nonnull %0, i32 noundef 71, i32 noundef 1) #5, !dbg !5463
  %476 = icmp eq i32 %475, 0, !dbg !5465
  br i1 %476, label %488, label %477, !dbg !5466

477:                                              ; preds = %474
  call void @BtlAct_SetQueue(ptr noundef nonnull %0, i32 noundef 0, i32 noundef 91) #5, !dbg !5467
  br label %513, !dbg !5469

478:                                              ; preds = %452
  %479 = call i32 @BtlParam_GetFlags3(ptr noundef nonnull %0) #5, !dbg !5470
  %480 = and i32 %479, 4096, !dbg !5472
  %481 = icmp eq i32 %480, 0, !dbg !5473
  br i1 %481, label %488, label %482, !dbg !5474

482:                                              ; preds = %478
  %483 = call i32 @BtlChar_TestMemberUnk70(ptr noundef nonnull %0) #5, !dbg !5475
  %484 = icmp eq i32 %483, 0, !dbg !5476
  br i1 %484, label %485, label %488, !dbg !5477

485:                                              ; preds = %482
  %486 = call i32 @BtlAct_QueueComboFinish(ptr noundef nonnull %0) #5, !dbg !5478
    #dbg_value(i32 %486, !4799, !DIExpression(), !5425)
  %487 = icmp sgt i32 %486, 0, !dbg !5480
  br i1 %487, label %513, label %488, !dbg !5482

488:                                              ; preds = %478, %482, %485, %458, %474, %446
  %489 = and i32 %1, 1024, !dbg !5483
  %490 = icmp eq i32 %489, 0, !dbg !5485
  br i1 %490, label %495, label %491, !dbg !5486

491:                                              ; preds = %488
  %492 = call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 95, i32 noundef 1) #5, !dbg !5487
  %493 = icmp eq i32 %492, 0, !dbg !5488
  br i1 %493, label %495, label %494, !dbg !5489

494:                                              ; preds = %491
  call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 103) #5, !dbg !5490
  br label %513, !dbg !5492

495:                                              ; preds = %491, %488
  %496 = and i32 %1, 4096, !dbg !5493
  %497 = icmp eq i32 %496, 0, !dbg !5495
  br i1 %497, label %502, label %498, !dbg !5496

498:                                              ; preds = %495
  %499 = call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 96, i32 noundef 1) #5, !dbg !5497
  %500 = icmp eq i32 %499, 0, !dbg !5498
  br i1 %500, label %502, label %501, !dbg !5499

501:                                              ; preds = %498
  call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 104) #5, !dbg !5500
  br label %513, !dbg !5502

502:                                              ; preds = %498, %495
  %503 = and i32 %1, 2048, !dbg !5503
  %504 = icmp eq i32 %503, 0, !dbg !5505
  br i1 %504, label %513, label %505, !dbg !5506

505:                                              ; preds = %502
  %506 = call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 96, i32 noundef 1) #5, !dbg !5507
  %507 = icmp eq i32 %506, 0, !dbg !5508
  br i1 %507, label %513, label %508, !dbg !5509

508:                                              ; preds = %505
  %509 = call i32 @BtlParam_GetUnk88(ptr noundef %0, i32 noundef 1) #5, !dbg !5510
  %510 = icmp eq i32 %509, 5, !dbg !5513
  br i1 %510, label %511, label %512, !dbg !5514

511:                                              ; preds = %508
  call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 64) #5, !dbg !5515
  br label %513, !dbg !5517

512:                                              ; preds = %508
  call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 105) #5, !dbg !5518
  br label %513, !dbg !5519

513:                                              ; preds = %485, %477, %473, %469, %465, %449, %401, %348, %325, %286, %502, %505, %50, %51, %2, %512, %511, %501, %494, %445, %429, %413, %297, %258, %247, %224, %201, %194, %171, %148, %129, %128, %127, %101, %97, %93, %89, %85, %74, %70, %66, %62, %58, %42, %38, %34, %30, %23, %22, %21
  %514 = phi i32 [ 2, %21 ], [ 1, %22 ], [ 1, %23 ], [ 1, %30 ], [ 1, %34 ], [ 1, %38 ], [ 1, %42 ], [ 0, %2 ], [ 1, %58 ], [ 1, %62 ], [ 1, %66 ], [ 1, %70 ], [ 1, %74 ], [ 1, %85 ], [ 1, %89 ], [ 1, %93 ], [ 1, %97 ], [ 1, %101 ], [ 2, %127 ], [ 1, %128 ], [ 1, %129 ], [ 1, %148 ], [ 1, %171 ], [ 1, %194 ], [ 1, %201 ], [ 1, %224 ], [ 1, %247 ], [ 1, %258 ], [ 1, %297 ], [ 1, %413 ], [ 1, %429 ], [ 1, %445 ], [ 1, %494 ], [ 1, %501 ], [ 1, %511 ], [ 1, %512 ], [ 1, %50 ], [ 0, %502 ], [ %386, %401 ], [ 1, %348 ], [ %316, %325 ], [ %277, %286 ], [ 1, %51 ], [ 0, %505 ], [ %486, %485 ], [ 1, %477 ], [ 1, %473 ], [ 1, %469 ], [ 1, %465 ], [ %450, %449 ], !dbg !4808
  ret i32 %514, !dbg !5520
}

; Function Attrs: noimplicitfloat
declare !dbg !5521 dso_local i32 @BtlKiBlast_GetKiCostOf(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5522 dso_local i32 @BtlParam_GetCount80(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5523 dso_local i32 @BtlMove_CanFireBlast(ptr noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5527 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5530 dso_local i32 @BtlParam_GetUnk8A(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5531 dso_local i32 @BtlParam_GetUnk84(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 4) i32 @BtlDecide_QueueAttack(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !5532 {
  %3 = alloca [8 x i32], align 16, !DIAssignID !5609
    #dbg_assign(i1 poison, !5536, !DIExpression(), !5609, ptr %3, !DIExpression(), !5610)
    #dbg_value(ptr %0, !5534, !DIExpression(), !5610)
    #dbg_value(i32 %1, !5535, !DIExpression(), !5610)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #6, !dbg !5611
    #dbg_value(i32 0, !5538, !DIExpression(), !5610)
  %4 = tail call i32 @BtlAct_IsAttackId(i32 noundef %1) #5, !dbg !5612
  %5 = icmp eq i32 %4, 0, !dbg !5614
  br i1 %5, label %67, label %6, !dbg !5615

6:                                                ; preds = %2
  %7 = add nsw i32 %1, -112, !dbg !5616
    #dbg_value(i32 %7, !5556, !DIExpression(), !5610)
  %8 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !5617
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 44, !dbg !5618
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !5618
  %11 = getelementptr inbounds %struct.BtlActIAttackRec, ptr addrspace(271) %10, i32 %7, !dbg !5619
    #dbg_value(ptr addrspace(271) %11, !5539, !DIExpression(), !5610)
  %12 = tail call i32 @BtlAct_TestAttackSkill(ptr noundef %0, i32 noundef %7) #5, !dbg !5620
  %13 = icmp eq i32 %12, 0, !dbg !5622
  br i1 %13, label %67, label %14, !dbg !5623

14:                                               ; preds = %6
    #dbg_value(i32 0, !5557, !DIExpression(), !5610)
    #dbg_value(i32 0, !5558, !DIExpression(), !5610)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 5, !dbg !5624
  %16 = load i8, ptr addrspace(271) %15, align 1, !dbg !5625
  switch i8 %16, label %67 [
    i8 0, label %39
    i8 1, label %17
    i8 2, label %18
    i8 3, label %19
    i8 4, label %20
    i8 5, label %21
    i8 6, label %22
    i8 7, label %23
    i8 8, label %25
  ], !dbg !5626

17:                                               ; preds = %14
  store i32 212, ptr %3, align 16, !dbg !5627, !DIAssignID !5629
    #dbg_assign(i32 212, !5536, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !5629, ptr %3, !DIExpression(), !5610)
    #dbg_value(i32 1, !5557, !DIExpression(), !5610)
  br label %26, !dbg !5630

18:                                               ; preds = %14
  store i32 213, ptr %3, align 16, !dbg !5631, !DIAssignID !5632
    #dbg_assign(i32 213, !5536, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !5632, ptr %3, !DIExpression(), !5610)
    #dbg_value(i32 1, !5557, !DIExpression(), !5610)
  br label %26, !dbg !5633

19:                                               ; preds = %14
  store i32 208, ptr %3, align 16, !dbg !5634, !DIAssignID !5635
    #dbg_assign(i32 208, !5536, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !5635, ptr %3, !DIExpression(), !5610)
    #dbg_value(i32 1, !5557, !DIExpression(), !5610)
  br label %26, !dbg !5636

20:                                               ; preds = %14
  store i32 205, ptr %3, align 16, !dbg !5637, !DIAssignID !5638
    #dbg_assign(i32 205, !5536, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !5638, ptr %3, !DIExpression(), !5610)
    #dbg_value(i32 1, !5557, !DIExpression(), !5610)
  br label %26, !dbg !5639

21:                                               ; preds = %14
  store i32 203, ptr %3, align 16, !dbg !5640, !DIAssignID !5641
    #dbg_assign(i32 203, !5536, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !5641, ptr %3, !DIExpression(), !5610)
    #dbg_value(i32 1, !5557, !DIExpression(), !5610)
  br label %26, !dbg !5642

22:                                               ; preds = %14
  store i32 198, ptr %3, align 16, !dbg !5643, !DIAssignID !5644
    #dbg_assign(i32 198, !5536, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !5644, ptr %3, !DIExpression(), !5610)
    #dbg_value(i32 1, !5557, !DIExpression(), !5610)
  br label %26, !dbg !5645

23:                                               ; preds = %14
  store i32 199, ptr %3, align 16, !dbg !5646, !DIAssignID !5647
    #dbg_assign(i32 199, !5536, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !5647, ptr %3, !DIExpression(), !5610)
  %24 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !5648
  store i32 200, ptr %24, align 4, !dbg !5649, !DIAssignID !5650
    #dbg_assign(i32 200, !5536, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !5650, ptr %24, !DIExpression(), !5610)
    #dbg_value(i32 2, !5557, !DIExpression(), !5610)
  br label %26, !dbg !5651

25:                                               ; preds = %14
  store i32 206, ptr %3, align 16, !dbg !5652, !DIAssignID !5653
    #dbg_assign(i32 206, !5536, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !5653, ptr %3, !DIExpression(), !5610)
    #dbg_value(i32 1, !5557, !DIExpression(), !5610)
  br label %26, !dbg !5654

26:                                               ; preds = %17, %18, %19, %20, %21, %22, %23, %25
  %27 = phi i64 [ 1, %25 ], [ 2, %23 ], [ 1, %22 ], [ 1, %21 ], [ 1, %20 ], [ 1, %19 ], [ 1, %18 ], [ 1, %17 ]
    #dbg_value(i64 %27, !5557, !DIExpression(), !5610)
    #dbg_value(i32 0, !5558, !DIExpression(), !5610)
  %28 = tail call i32 @BtlChar_IsFlagRaised(ptr noundef %0, i32 noundef 91) #5, !dbg !5655
  %29 = icmp eq i32 %28, 0, !dbg !5657
  br i1 %29, label %33, label %67, !dbg !5658

30:                                               ; preds = %33
  %31 = add nuw nsw i64 %34, 1, !dbg !5659
    #dbg_value(i64 %31, !5559, !DIExpression(), !5610)
  %32 = icmp eq i64 %31, %27, !dbg !5661
  br i1 %32, label %67, label %33, !dbg !5662, !llvm.loop !5663

33:                                               ; preds = %26, %30
  %34 = phi i64 [ %31, %30 ], [ 0, %26 ]
    #dbg_value(i64 %34, !5559, !DIExpression(), !5610)
  %35 = tail call i32 @BtlOpp_GetSeenAction(ptr noundef %0) #5, !dbg !5666
  %36 = getelementptr inbounds nuw i32, ptr %3, i64 %34, !dbg !5669
  %37 = load i32, ptr %36, align 4, !dbg !5669
  %38 = icmp eq i32 %35, %37, !dbg !5670
    #dbg_value(i64 %34, !5559, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !5610)
  br i1 %38, label %39, label %30, !dbg !5671

39:                                               ; preds = %33, %14
  tail call void @BtlColl_AddActionBit(ptr noundef %0, i32 noundef %1) #5, !dbg !5672
    #dbg_value(i32 -1, !5560, !DIExpression(), !5610)
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 2, !dbg !5673
  %41 = load i8, ptr addrspace(271) %40, align 1, !dbg !5674
  %42 = add i8 %41, -1, !dbg !5675
  %43 = icmp ult i8 %42, 9, !dbg !5675
  br i1 %43, label %44, label %49, !dbg !5675

44:                                               ; preds = %39
  %45 = add nuw nsw i8 %41, 78, !dbg !5675
  %46 = zext nneg i8 %45 to i32, !dbg !5675
    #dbg_value(i32 %46, !5560, !DIExpression(), !5610)
  %47 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef %46, i32 noundef 1) #5, !dbg !5676
  %48 = icmp eq i32 %47, 0, !dbg !5678
  br i1 %48, label %67, label %49, !dbg !5679

49:                                               ; preds = %39, %44
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 1, !dbg !5680
  %51 = load i8, ptr addrspace(271) %50, align 1, !dbg !5681
  switch i8 %51, label %64 [
    i8 9, label %63
    i8 1, label %52
    i8 2, label %53
    i8 3, label %54
    i8 4, label %55
    i8 5, label %59
    i8 6, label %60
    i8 7, label %61
    i8 8, label %62
  ], !dbg !5682

52:                                               ; preds = %49
    #dbg_value(i32 1, !5538, !DIExpression(), !5610)
    #dbg_value(i32 0, !5561, !DIExpression(), !5683)
    #dbg_value(ptr %0, !5564, !DIExpression(), !5683)
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 43) #5, !dbg !5684
  br label %64, !dbg !5685

53:                                               ; preds = %49
    #dbg_value(i32 1, !5538, !DIExpression(), !5610)
    #dbg_value(i32 0, !5565, !DIExpression(), !5686)
    #dbg_value(ptr %0, !5567, !DIExpression(), !5686)
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 43) #5, !dbg !5687
    #dbg_value(i32 2, !5538, !DIExpression(), !5610)
    #dbg_value(i32 1, !5568, !DIExpression(), !5688)
    #dbg_value(ptr %0, !5570, !DIExpression(), !5688)
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 1, i32 noundef 45) #5, !dbg !5689
  br label %64, !dbg !5690

54:                                               ; preds = %49
    #dbg_value(i32 1, !5538, !DIExpression(), !5610)
    #dbg_value(i32 0, !5571, !DIExpression(), !5691)
    #dbg_value(ptr %0, !5573, !DIExpression(), !5691)
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 43) #5, !dbg !5692
    #dbg_value(i32 2, !5538, !DIExpression(), !5610)
    #dbg_value(i32 1, !5574, !DIExpression(), !5693)
    #dbg_value(ptr %0, !5576, !DIExpression(), !5693)
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 1, i32 noundef 46) #5, !dbg !5694
  br label %64, !dbg !5695

55:                                               ; preds = %49
  %56 = tail call i32 @BtlChar_FrameMod(i32 noundef 2) #5, !dbg !5696
  %57 = icmp eq i32 %56, 0, !dbg !5696
  %58 = select i1 %57, i32 34, i32 33, !dbg !5697
    #dbg_value(i32 %58, !5577, !DIExpression(), !5698)
    #dbg_value(i32 1, !5538, !DIExpression(), !5610)
    #dbg_value(i32 0, !5579, !DIExpression(), !5698)
    #dbg_value(ptr %0, !5580, !DIExpression(), !5698)
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef %58) #5, !dbg !5699
  br label %64, !dbg !5700

59:                                               ; preds = %49
    #dbg_value(i32 1, !5538, !DIExpression(), !5610)
    #dbg_value(i32 0, !5581, !DIExpression(), !5701)
    #dbg_value(ptr %0, !5583, !DIExpression(), !5701)
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 43) #5, !dbg !5702
    #dbg_value(i32 2, !5538, !DIExpression(), !5610)
    #dbg_value(i32 1, !5584, !DIExpression(), !5703)
    #dbg_value(ptr %0, !5586, !DIExpression(), !5703)
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 1, i32 noundef 47) #5, !dbg !5704
  br label %64, !dbg !5705

60:                                               ; preds = %49
    #dbg_value(i32 1, !5538, !DIExpression(), !5610)
    #dbg_value(i32 0, !5587, !DIExpression(), !5706)
    #dbg_value(ptr %0, !5589, !DIExpression(), !5706)
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 49) #5, !dbg !5707
  br label %64, !dbg !5708

61:                                               ; preds = %49
    #dbg_value(i32 1, !5538, !DIExpression(), !5610)
    #dbg_value(i32 0, !5590, !DIExpression(), !5709)
    #dbg_value(ptr %0, !5592, !DIExpression(), !5709)
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 50) #5, !dbg !5710
  br label %64, !dbg !5711

62:                                               ; preds = %49
    #dbg_value(i32 1, !5538, !DIExpression(), !5610)
    #dbg_value(i32 0, !5593, !DIExpression(), !5712)
    #dbg_value(ptr %0, !5595, !DIExpression(), !5712)
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 43) #5, !dbg !5713
    #dbg_value(i32 2, !5538, !DIExpression(), !5610)
    #dbg_value(i32 1, !5596, !DIExpression(), !5714)
    #dbg_value(ptr %0, !5598, !DIExpression(), !5714)
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 1, i32 noundef 48) #5, !dbg !5715
  br label %64, !dbg !5716

63:                                               ; preds = %49
    #dbg_value(i32 1, !5538, !DIExpression(), !5610)
    #dbg_value(i32 0, !5599, !DIExpression(), !5717)
    #dbg_value(ptr %0, !5601, !DIExpression(), !5717)
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 0, i32 noundef 44) #5, !dbg !5718
    #dbg_value(i32 2, !5538, !DIExpression(), !5610)
    #dbg_value(i32 1, !5602, !DIExpression(), !5719)
    #dbg_value(ptr %0, !5604, !DIExpression(), !5719)
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef 1, i32 noundef 45) #5, !dbg !5720
  br label %64, !dbg !5721

64:                                               ; preds = %49, %63, %62, %61, %60, %59, %55, %54, %53, %52
  %65 = phi i32 [ 0, %49 ], [ 2, %63 ], [ 1, %52 ], [ 2, %53 ], [ 2, %54 ], [ 1, %55 ], [ 2, %59 ], [ 1, %60 ], [ 1, %61 ], [ 2, %62 ], !dbg !5610
    #dbg_value(i32 %65, !5538, !DIExpression(), !5610)
    #dbg_value(i32 %1, !5605, !DIExpression(), !5722)
  %66 = add nuw nsw i32 %65, 1, !dbg !5723
    #dbg_value(i32 %66, !5538, !DIExpression(), !5610)
    #dbg_value(i32 %65, !5607, !DIExpression(), !5722)
    #dbg_value(ptr %0, !5608, !DIExpression(), !5722)
  tail call void @BtlAct_SetQueue(ptr noundef %0, i32 noundef %65, i32 noundef %1) #5, !dbg !5724
  tail call void @BtlAct_PrepareAttack(ptr noundef %0, i32 noundef %1) #5, !dbg !5725
  br label %67, !dbg !5726

67:                                               ; preds = %30, %14, %44, %26, %6, %2, %64
  %68 = phi i32 [ 0, %6 ], [ %66, %64 ], [ 0, %14 ], [ 0, %26 ], [ 0, %2 ], [ 0, %44 ], [ 0, %30 ], !dbg !5610
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6, !dbg !5727
  ret i32 %68, !dbg !5728
}

; Function Attrs: noimplicitfloat
declare !dbg !5729 dso_local i32 @BtlParam_GetFlags3(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5730 dso_local i32 @BtlChar_TestMemberUnk70(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5731 dso_local i32 @BtlAct_QueueComboFinish(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5732 dso_local i32 @BtlParam_GetUnk88(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5733 dso_local i32 @BtlAct_IsAttackId(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5734 dso_local i32 @BtlAct_TestAttackSkill(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5735 dso_local i32 @BtlChar_IsFlagRaised(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5736 dso_local void @BtlAct_PrepareAttack(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5737 dso_local i32 @Port_DefuseReady(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5738 dso_local void @Port_DefuseHoldCamera(ptr noundef) local_unnamed_addr #2

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #4

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #5 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #6 = { nounwind }
attributes #7 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!111}
!llvm.module.flags = !{!331, !332, !333, !334, !335, !336, !337}
!llvm.ident = !{!338}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "tick", scope: !2, file: !3, line: 1221, type: !277, isLocal: true, isDefinition: true)
!2 = distinct !DISubprogram(name: "BtlAct_Fusion", scope: !3, file: !3, line: 1218, type: !4, scopeLine: 1218, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !111, retainedNodes: !291, keyInstructions: true)
!3 = !DIFile(filename: "src/battle/btl_act_h_b.c", directory: "/tmp/bt3-regresiones-ea69fb99-v2")
!4 = !DISubroutineType(types: !5)
!5 = !{!6, !9, !6}
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !7, line: 17, baseType: !8)
!7 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3-regresiones-ea69fb99-v2")
!8 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!9 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 64)
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlActHChr", file: !11, line: 93, baseType: !12)
!11 = !DIFile(filename: "include/battle/btl_act_h.h", directory: "/tmp/bt3-regresiones-ea69fb99-v2")
!12 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlActHChr", file: !11, line: 63, size: 45056, elements: !13)
!13 = !{!14, !15, !16, !17, !18, !24, !28, !32, !35, !39, !40, !44, !45, !49, !50, !51, !52, !53, !54, !55, !59, !60, !61, !65, !66, !70, !86, !90, !107}
!14 = !DIDerivedType(tag: DW_TAG_member, name: "player", scope: !12, file: !11, line: 64, baseType: !6, size: 32)
!15 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !12, file: !11, line: 65, baseType: !6, size: 32, offset: 32)
!16 = !DIDerivedType(tag: DW_TAG_member, name: "side", scope: !12, file: !11, line: 66, baseType: !6, size: 32, offset: 64)
!17 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !12, file: !11, line: 67, baseType: !6, size: 32, offset: 96)
!18 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !12, file: !11, line: 68, baseType: !19, size: 7680, offset: 128)
!19 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 7680, elements: !22)
!20 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !7, line: 14, baseType: !21)
!21 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!22 = !{!23}
!23 = !DISubrange(count: 960)
!24 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !12, file: !11, line: 69, baseType: !25, size: 640, offset: 7808)
!25 = !DICompositeType(tag: DW_TAG_array_type, baseType: !6, size: 640, elements: !26)
!26 = !{!27}
!27 = !DISubrange(count: 20)
!28 = !DIDerivedType(tag: DW_TAG_member, name: "unk420", scope: !12, file: !11, line: 70, baseType: !29, size: 1088, offset: 8448)
!29 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 1088, elements: !30)
!30 = !{!31}
!31 = !DISubrange(count: 136)
!32 = !DIDerivedType(tag: DW_TAG_member, name: "camSide", scope: !12, file: !11, line: 71, baseType: !33, size: 32, offset: 9536)
!33 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !7, line: 21, baseType: !34)
!34 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!35 = !DIDerivedType(tag: DW_TAG_member, name: "unk4AC", scope: !12, file: !11, line: 72, baseType: !36, size: 9664, offset: 9568)
!36 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 9664, elements: !37)
!37 = !{!38}
!38 = !DISubrange(count: 1208)
!39 = !DIDerivedType(tag: DW_TAG_member, name: "actionFrame", scope: !12, file: !11, line: 73, baseType: !6, size: 32, offset: 19232)
!40 = !DIDerivedType(tag: DW_TAG_member, name: "unk968", scope: !12, file: !11, line: 74, baseType: !41, size: 64, offset: 19264)
!41 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 64, elements: !42)
!42 = !{!43}
!43 = !DISubrange(count: 8)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "holdAction", scope: !12, file: !11, line: 75, baseType: !6, size: 32, offset: 19328)
!45 = !DIDerivedType(tag: DW_TAG_member, name: "unk974", scope: !12, file: !11, line: 76, baseType: !46, size: 6976, offset: 19360)
!46 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 6976, elements: !47)
!47 = !{!48}
!48 = !DISubrange(count: 872)
!49 = !DIDerivedType(tag: DW_TAG_member, name: "switchChara", scope: !12, file: !11, line: 77, baseType: !6, size: 32, offset: 26336)
!50 = !DIDerivedType(tag: DW_TAG_member, name: "switchCostume", scope: !12, file: !11, line: 78, baseType: !6, size: 32, offset: 26368)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "switchVariant", scope: !12, file: !11, line: 79, baseType: !6, size: 32, offset: 26400)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "switchAnimChara", scope: !12, file: !11, line: 80, baseType: !6, size: 32, offset: 26432)
!53 = !DIDerivedType(tag: DW_TAG_member, name: "switchUnk18", scope: !12, file: !11, line: 81, baseType: !6, size: 32, offset: 26464)
!54 = !DIDerivedType(tag: DW_TAG_member, name: "switchVoiceChara", scope: !12, file: !11, line: 82, baseType: !6, size: 32, offset: 26496)
!55 = !DIDerivedType(tag: DW_TAG_member, name: "unkCF4", scope: !12, file: !11, line: 83, baseType: !56, size: 1632, offset: 26528)
!56 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 1632, elements: !57)
!57 = !{!58}
!58 = !DISubrange(count: 204)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "drainFrom", scope: !12, file: !11, line: 84, baseType: !6, size: 32, offset: 28160)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "drainTo", scope: !12, file: !11, line: 85, baseType: !6, size: 32, offset: 28192)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "unkDC8", scope: !12, file: !11, line: 86, baseType: !62, size: 1216, offset: 28224)
!62 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 1216, elements: !63)
!63 = !{!64}
!64 = !DISubrange(count: 152)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "unkE60", scope: !12, file: !11, line: 87, baseType: !6, size: 32, offset: 29440)
!66 = !DIDerivedType(tag: DW_TAG_member, name: "unkE64", scope: !12, file: !11, line: 88, baseType: !67, size: 2656, offset: 29472)
!67 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 2656, elements: !68)
!68 = !{!69}
!69 = !DISubrange(count: 332)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "react", scope: !12, file: !11, line: 89, baseType: !71, size: 384, offset: 32128)
!71 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlActHReact", file: !11, line: 43, baseType: !72)
!72 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlActHReact", file: !11, line: 33, size: 384, elements: !73)
!73 = !{!74, !75, !76, !77, !78, !79, !80, !84, !85}
!74 = !DIDerivedType(tag: DW_TAG_member, name: "reaction", scope: !72, file: !11, line: 34, baseType: !6, size: 32)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !72, file: !11, line: 35, baseType: !6, size: 32, offset: 32)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !72, file: !11, line: 36, baseType: !6, size: 32, offset: 64)
!77 = !DIDerivedType(tag: DW_TAG_member, name: "back", scope: !72, file: !11, line: 37, baseType: !6, size: 32, offset: 96)
!78 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !72, file: !11, line: 38, baseType: !6, size: 32, offset: 128)
!79 = !DIDerivedType(tag: DW_TAG_member, name: "silent", scope: !72, file: !11, line: 39, baseType: !6, size: 32, offset: 160)
!80 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !72, file: !11, line: 40, baseType: !81, size: 128, offset: 192)
!81 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 128, elements: !82)
!82 = !{!83}
!83 = !DISubrange(count: 16)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "launchA", scope: !72, file: !11, line: 41, baseType: !33, size: 32, offset: 320)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "launchB", scope: !72, file: !11, line: 42, baseType: !33, size: 32, offset: 352)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "unkFE0", scope: !12, file: !11, line: 90, baseType: !87, size: 5984, offset: 32512)
!87 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 5984, elements: !88)
!88 = !{!89}
!89 = !DISubrange(count: 748)
!90 = !DIDerivedType(tag: DW_TAG_member, name: "form", scope: !12, file: !11, line: 91, baseType: !91, size: 416, offset: 38496)
!91 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlActHForm", file: !11, line: 60, baseType: !92)
!92 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlActHForm", file: !11, line: 46, size: 416, elements: !93)
!93 = !{!94, !95, !96, !97, !98, !99, !100, !101, !102, !103, !104, !105, !106}
!94 = !DIDerivedType(tag: DW_TAG_member, name: "index", scope: !92, file: !11, line: 47, baseType: !6, size: 32)
!95 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !92, file: !11, line: 48, baseType: !6, size: 32, offset: 32)
!96 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !92, file: !11, line: 49, baseType: !6, size: 32, offset: 64)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "cost", scope: !92, file: !11, line: 50, baseType: !6, size: 32, offset: 96)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !92, file: !11, line: 51, baseType: !6, size: 32, offset: 128)
!99 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !92, file: !11, line: 52, baseType: !6, size: 32, offset: 160)
!100 = !DIDerivedType(tag: DW_TAG_member, name: "animChara", scope: !92, file: !11, line: 53, baseType: !6, size: 32, offset: 192)
!101 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !92, file: !11, line: 54, baseType: !6, size: 32, offset: 224)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "voiceChara", scope: !92, file: !11, line: 55, baseType: !6, size: 32, offset: 256)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !92, file: !11, line: 56, baseType: !6, size: 32, offset: 288)
!104 = !DIDerivedType(tag: DW_TAG_member, name: "objCostume", scope: !92, file: !11, line: 57, baseType: !6, size: 32, offset: 320)
!105 = !DIDerivedType(tag: DW_TAG_member, name: "partner", scope: !92, file: !11, line: 58, baseType: !6, size: 32, offset: 352)
!106 = !DIDerivedType(tag: DW_TAG_member, name: "objVariant", scope: !92, file: !11, line: 59, baseType: !6, size: 32, offset: 384)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "unk1300", scope: !12, file: !11, line: 92, baseType: !108, size: 6144, offset: 38912)
!108 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 6144, elements: !109)
!109 = !{!110}
!110 = !DISubrange(count: 768)
!111 = distinct !DICompileUnit(language: DW_LANG_C89, file: !112, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !113, globals: !274, splitDebugInlining: false, nameTableKind: None)
!112 = !DIFile(filename: "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_act_h_b.c", directory: "/tmp/bt3-regresiones-ea69fb99-v2")
!113 = !{!114, !128, !119, !129, !131, !213, !216, !219, !222, !225, !228, !231, !234, !237, !256, !259, !271}
!114 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !115, size: 32)
!115 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlActHTrack", file: !11, line: 100, baseType: !116)
!116 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlActHTrack", file: !11, line: 96, size: 224, elements: !117)
!117 = !{!118, !121, !122}
!118 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !116, file: !11, line: 97, baseType: !119, size: 16)
!119 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !7, line: 16, baseType: !120)
!120 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!121 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !116, file: !11, line: 98, baseType: !119, size: 16, offset: 16)
!122 = !DIDerivedType(tag: DW_TAG_member, name: "key", scope: !116, file: !11, line: 99, baseType: !123, size: 192, offset: 32)
!123 = !DICompositeType(tag: DW_TAG_array_type, baseType: !124, size: 192, elements: !126)
!124 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !7, line: 18, baseType: !125)
!125 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!126 = !{!127}
!127 = !DISubrange(count: 6)
!128 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !124, size: 32)
!129 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !7, line: 20, baseType: !130)
!130 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!131 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !132, size: 32)
!132 = !DISubroutineType(types: !133)
!133 = !{null, !134, !6, !33}
!134 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !135, size: 64)
!135 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlActIChr", file: !136, line: 219, baseType: !137)
!136 = !DIFile(filename: "include/battle/btl_act_i.h", directory: "/tmp/bt3-regresiones-ea69fb99-v2")
!137 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlActIChr", file: !136, line: 174, size: 45056, elements: !138)
!138 = !{!139, !140, !144, !145, !149, !150, !154, !155, !156, !157, !158, !159, !160, !164, !165, !166, !167, !168, !169, !170, !174, !175, !179, !180, !181, !182, !183, !184, !185, !186, !187, !188, !189, !190, !191, !192, !193, !197, !198, !199, !203, !204, !208, !209}
!139 = !DIDerivedType(tag: DW_TAG_member, name: "player", scope: !137, file: !136, line: 175, baseType: !6, size: 32)
!140 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !137, file: !136, line: 176, baseType: !141, size: 7776, offset: 32)
!141 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 7776, elements: !142)
!142 = !{!143}
!143 = !DISubrange(count: 972)
!144 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !137, file: !136, line: 177, baseType: !25, size: 640, offset: 7808)
!145 = !DIDerivedType(tag: DW_TAG_member, name: "unk420", scope: !137, file: !136, line: 178, baseType: !146, size: 10784, offset: 8448)
!146 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 10784, elements: !147)
!147 = !{!148}
!148 = !DISubrange(count: 1348)
!149 = !DIDerivedType(tag: DW_TAG_member, name: "actionFrame", scope: !137, file: !136, line: 179, baseType: !6, size: 32, offset: 19232)
!150 = !DIDerivedType(tag: DW_TAG_member, name: "unk968", scope: !137, file: !136, line: 180, baseType: !151, size: 7072, offset: 19264)
!151 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 7072, elements: !152)
!152 = !{!153}
!153 = !DISubrange(count: 884)
!154 = !DIDerivedType(tag: DW_TAG_member, name: "switchChara", scope: !137, file: !136, line: 181, baseType: !6, size: 32, offset: 26336)
!155 = !DIDerivedType(tag: DW_TAG_member, name: "switchCostume", scope: !137, file: !136, line: 182, baseType: !6, size: 32, offset: 26368)
!156 = !DIDerivedType(tag: DW_TAG_member, name: "switchVariant", scope: !137, file: !136, line: 183, baseType: !6, size: 32, offset: 26400)
!157 = !DIDerivedType(tag: DW_TAG_member, name: "switchAnimChara", scope: !137, file: !136, line: 184, baseType: !6, size: 32, offset: 26432)
!158 = !DIDerivedType(tag: DW_TAG_member, name: "switchUnk18", scope: !137, file: !136, line: 185, baseType: !6, size: 32, offset: 26464)
!159 = !DIDerivedType(tag: DW_TAG_member, name: "switchVoiceChara", scope: !137, file: !136, line: 186, baseType: !6, size: 32, offset: 26496)
!160 = !DIDerivedType(tag: DW_TAG_member, name: "unkCF4", scope: !137, file: !136, line: 187, baseType: !161, size: 864, offset: 26528)
!161 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 864, elements: !162)
!162 = !{!163}
!163 = !DISubrange(count: 108)
!164 = !DIDerivedType(tag: DW_TAG_member, name: "unkD60", scope: !137, file: !136, line: 188, baseType: !6, size: 32, offset: 27392)
!165 = !DIDerivedType(tag: DW_TAG_member, name: "unkD64", scope: !137, file: !136, line: 189, baseType: !6, size: 32, offset: 27424)
!166 = !DIDerivedType(tag: DW_TAG_member, name: "unkD68", scope: !137, file: !136, line: 190, baseType: !6, size: 32, offset: 27456)
!167 = !DIDerivedType(tag: DW_TAG_member, name: "unkD6C", scope: !137, file: !136, line: 191, baseType: !6, size: 32, offset: 27488)
!168 = !DIDerivedType(tag: DW_TAG_member, name: "unkD70", scope: !137, file: !136, line: 192, baseType: !6, size: 32, offset: 27520)
!169 = !DIDerivedType(tag: DW_TAG_member, name: "unkD74", scope: !137, file: !136, line: 193, baseType: !6, size: 32, offset: 27552)
!170 = !DIDerivedType(tag: DW_TAG_member, name: "unkD78", scope: !137, file: !136, line: 194, baseType: !171, size: 832, offset: 27584)
!171 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 832, elements: !172)
!172 = !{!173}
!173 = !DISubrange(count: 104)
!174 = !DIDerivedType(tag: DW_TAG_member, name: "unkDE0", scope: !137, file: !136, line: 195, baseType: !6, size: 32, offset: 28416)
!175 = !DIDerivedType(tag: DW_TAG_member, name: "unkDE4", scope: !137, file: !136, line: 196, baseType: !176, size: 224, offset: 28448)
!176 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 224, elements: !177)
!177 = !{!178}
!178 = !DISubrange(count: 28)
!179 = !DIDerivedType(tag: DW_TAG_member, name: "skillStackA", scope: !137, file: !136, line: 197, baseType: !6, size: 32, offset: 28672)
!180 = !DIDerivedType(tag: DW_TAG_member, name: "skillStackB", scope: !137, file: !136, line: 198, baseType: !6, size: 32, offset: 28704)
!181 = !DIDerivedType(tag: DW_TAG_member, name: "skillTimer", scope: !137, file: !136, line: 199, baseType: !6, size: 32, offset: 28736)
!182 = !DIDerivedType(tag: DW_TAG_member, name: "skillSlot", scope: !137, file: !136, line: 200, baseType: !6, size: 32, offset: 28768)
!183 = !DIDerivedType(tag: DW_TAG_member, name: "skillKiRate", scope: !137, file: !136, line: 201, baseType: !6, size: 32, offset: 28800)
!184 = !DIDerivedType(tag: DW_TAG_member, name: "skillTimerC", scope: !137, file: !136, line: 202, baseType: !6, size: 32, offset: 28832)
!185 = !DIDerivedType(tag: DW_TAG_member, name: "skillTimerD", scope: !137, file: !136, line: 203, baseType: !6, size: 32, offset: 28864)
!186 = !DIDerivedType(tag: DW_TAG_member, name: "skillTimerE", scope: !137, file: !136, line: 204, baseType: !6, size: 32, offset: 28896)
!187 = !DIDerivedType(tag: DW_TAG_member, name: "skillValE", scope: !137, file: !136, line: 205, baseType: !6, size: 32, offset: 28928)
!188 = !DIDerivedType(tag: DW_TAG_member, name: "skillTimerF", scope: !137, file: !136, line: 206, baseType: !6, size: 32, offset: 28960)
!189 = !DIDerivedType(tag: DW_TAG_member, name: "skillValF", scope: !137, file: !136, line: 207, baseType: !6, size: 32, offset: 28992)
!190 = !DIDerivedType(tag: DW_TAG_member, name: "unkE2C", scope: !137, file: !136, line: 208, baseType: !6, size: 32, offset: 29024)
!191 = !DIDerivedType(tag: DW_TAG_member, name: "kind2On", scope: !137, file: !136, line: 209, baseType: !6, size: 32, offset: 29056)
!192 = !DIDerivedType(tag: DW_TAG_member, name: "kind3On", scope: !137, file: !136, line: 210, baseType: !6, size: 32, offset: 29088)
!193 = !DIDerivedType(tag: DW_TAG_member, name: "slotOn", scope: !137, file: !136, line: 211, baseType: !194, size: 64, offset: 29120)
!194 = !DICompositeType(tag: DW_TAG_array_type, baseType: !6, size: 64, elements: !195)
!195 = !{!196}
!196 = !DISubrange(count: 2)
!197 = !DIDerivedType(tag: DW_TAG_member, name: "unkE40", scope: !137, file: !136, line: 212, baseType: !176, size: 224, offset: 29184)
!198 = !DIDerivedType(tag: DW_TAG_member, name: "skillCount3", scope: !137, file: !136, line: 213, baseType: !6, size: 32, offset: 29408)
!199 = !DIDerivedType(tag: DW_TAG_member, name: "unkE60", scope: !137, file: !136, line: 214, baseType: !200, size: 3072, offset: 29440)
!200 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 3072, elements: !201)
!201 = !{!202}
!202 = !DISubrange(count: 384)
!203 = !DIDerivedType(tag: DW_TAG_member, name: "stunTimer", scope: !137, file: !136, line: 215, baseType: !6, size: 32, offset: 32512)
!204 = !DIDerivedType(tag: DW_TAG_member, name: "unkFE4", scope: !137, file: !136, line: 216, baseType: !205, size: 1248, offset: 32544)
!205 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 1248, elements: !206)
!206 = !{!207}
!207 = !DISubrange(count: 156)
!208 = !DIDerivedType(tag: DW_TAG_member, name: "unk1080", scope: !137, file: !136, line: 217, baseType: !6, size: 32, offset: 33792)
!209 = !DIDerivedType(tag: DW_TAG_member, name: "unk1084", scope: !137, file: !136, line: 218, baseType: !210, size: 11232, offset: 33824)
!210 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 11232, elements: !211)
!211 = !{!212}
!212 = !DISubrange(count: 1404)
!213 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !214, size: 32)
!214 = !DISubroutineType(types: !215)
!215 = !{null, !134, !6, !6, !6, !33, !33}
!216 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !217, size: 32)
!217 = !DISubroutineType(types: !218)
!218 = !{null, !134}
!219 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !220, size: 32)
!220 = !DISubroutineType(types: !221)
!221 = !{null, !134, !6}
!222 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !223, size: 32)
!223 = !DISubroutineType(types: !224)
!224 = !{null, !134, !6, !6}
!225 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !226, size: 32)
!226 = !DISubroutineType(types: !227)
!227 = !{!6, !134}
!228 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !229, size: 32)
!229 = !DISubroutineType(types: !230)
!230 = !{!6, !134, !6, !33, !6}
!231 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !232, size: 32)
!232 = !DISubroutineType(types: !233)
!233 = !{!33, !134}
!234 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !235, size: 32)
!235 = !DISubroutineType(types: !236)
!236 = !{!6, !134, !6}
!237 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !238, size: 32)
!238 = !DISubroutineType(types: !239)
!239 = !{!240, !134}
!240 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !241, size: 32)
!241 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlActIPose", file: !136, line: 227, baseType: !242)
!242 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlActIPose", file: !136, line: 222, size: 1280, elements: !243)
!243 = !{!244, !253, !254, !255}
!244 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !242, file: !136, line: 223, baseType: !245, size: 128)
!245 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !246, line: 13, baseType: !247)
!246 = !DIFile(filename: "include/sys/math3d.h", directory: "/tmp/bt3-regresiones-ea69fb99-v2")
!247 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !246, line: 8, size: 128, elements: !248)
!248 = !{!249, !250, !251, !252}
!249 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !247, file: !246, line: 9, baseType: !34, size: 32)
!250 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !247, file: !246, line: 10, baseType: !34, size: 32, offset: 32)
!251 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !247, file: !246, line: 11, baseType: !34, size: 32, offset: 64)
!252 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !247, file: !246, line: 12, baseType: !34, size: 32, offset: 96)
!253 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !242, file: !136, line: 224, baseType: !29, size: 1088, offset: 128)
!254 = !DIDerivedType(tag: DW_TAG_member, name: "unk98", scope: !242, file: !136, line: 225, baseType: !33, size: 32, offset: 1216)
!255 = !DIDerivedType(tag: DW_TAG_member, name: "unk9C", scope: !242, file: !136, line: 226, baseType: !33, size: 32, offset: 1248)
!256 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !257, size: 32)
!257 = !DISubroutineType(types: !258)
!258 = !{null, !134, !33, !33}
!259 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !260, size: 32)
!260 = !DISubroutineType(types: !261)
!261 = !{!262, !134}
!262 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !263, size: 32)
!263 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlActIObj", file: !136, line: 233, baseType: !264)
!264 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlActIObj", file: !136, line: 230, size: 21024, elements: !265)
!265 = !{!266, !270}
!266 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !264, file: !136, line: 231, baseType: !267, size: 20992)
!267 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 20992, elements: !268)
!268 = !{!269}
!269 = !DISubrange(count: 2624)
!270 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !264, file: !136, line: 232, baseType: !124, size: 32, offset: 20992)
!271 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !272, size: 32)
!272 = !DISubroutineType(types: !273)
!273 = !{!6, !134, !33}
!274 = !{!0, !275, !280, !282, !286}
!275 = !DIGlobalVariableExpression(var: !276, expr: !DIExpression())
!276 = distinct !DIGlobalVariable(name: "anim", scope: !2, file: !3, line: 1221, type: !277, isLocal: true, isDefinition: true)
!277 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 384, elements: !278)
!278 = !{!279}
!279 = !DISubrange(count: 12)
!280 = !DIGlobalVariableExpression(var: !281, expr: !DIExpression())
!281 = distinct !DIGlobalVariable(name: "loaded", scope: !2, file: !3, line: 1221, type: !277, isLocal: true, isDefinition: true)
!282 = !DIGlobalVariableExpression(var: !283, expr: !DIExpression())
!283 = distinct !DIGlobalVariable(scope: null, file: !3, line: 1223, type: !284, isLocal: true, isDefinition: true)
!284 = !DICompositeType(tag: DW_TAG_array_type, baseType: !285, size: 48, elements: !126)
!285 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!286 = !DIGlobalVariableExpression(var: !287, expr: !DIExpression())
!287 = distinct !DIGlobalVariable(scope: null, file: !3, line: 1223, type: !288, isLocal: true, isDefinition: true)
!288 = !DICompositeType(tag: DW_TAG_array_type, baseType: !285, size: 72, elements: !289)
!289 = !{!290}
!290 = !DISubrange(count: 9)
!291 = !{!292, !293, !294, !296, !297, !298, !299, !303, !304, !305, !306, !307, !308, !309, !310, !312, !316, !317, !318, !325, !326, !330}
!292 = !DILocalVariable(name: "chr", arg: 1, scope: !2, file: !3, line: 1218, type: !9)
!293 = !DILocalVariable(name: "phase", arg: 2, scope: !2, file: !3, line: 1218, type: !6)
!294 = !DILocalVariable(name: "p", scope: !295, file: !3, line: 1221, type: !8)
!295 = distinct !DILexicalBlock(scope: !2, file: !3, line: 1220, column: 5)
!296 = !DILocalVariable(name: "now", scope: !295, file: !3, line: 1221, type: !8)
!297 = !DILocalVariable(name: "a", scope: !295, file: !3, line: 1221, type: !8)
!298 = !DILocalVariable(name: "l", scope: !295, file: !3, line: 1221, type: !8)
!299 = !DILocalVariable(name: "__r2l92", scope: !300, file: !3, line: 1223, type: !6)
!300 = distinct !DILexicalBlock(scope: !301, file: !3, line: 1223, column: 8)
!301 = distinct !DILexicalBlock(scope: !302, file: !3, line: 1222, column: 88)
!302 = distinct !DILexicalBlock(scope: !295, file: !3, line: 1222, column: 9)
!303 = !DILocalVariable(name: "__r2l93", scope: !300, file: !3, line: 1223, type: !6)
!304 = !DILocalVariable(name: "__r2l94", scope: !300, file: !3, line: 1223, type: !6)
!305 = !DILocalVariable(name: "__r2l95", scope: !300, file: !3, line: 1223, type: !8)
!306 = !DILocalVariable(name: "__r2l96", scope: !300, file: !3, line: 1223, type: !8)
!307 = !DILocalVariable(name: "__r2l97", scope: !300, file: !3, line: 1223, type: !6)
!308 = !DILocalVariable(name: "__r2l98", scope: !300, file: !3, line: 1223, type: !6)
!309 = !DILocalVariable(name: "__r2l99", scope: !300, file: !3, line: 1223, type: !8)
!310 = !DILocalVariable(name: "__r2l100", scope: !300, file: !3, line: 1223, type: !311)
!311 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !285, size: 64)
!312 = !DILocalVariable(name: "__r2l101", scope: !313, file: !3, line: 1230, type: !34)
!313 = distinct !DILexicalBlock(scope: !314, file: !3, line: 1230, column: 10)
!314 = distinct !DILexicalBlock(scope: !315, file: !3, line: 1226, column: 21)
!315 = distinct !DILexicalBlock(scope: !2, file: !3, line: 1226, column: 9)
!316 = !DILocalVariable(name: "__r2l102", scope: !313, file: !3, line: 1230, type: !34)
!317 = !DILocalVariable(name: "__r2l103", scope: !313, file: !3, line: 1230, type: !9)
!318 = !DILocalVariable(name: "__r2l104", scope: !319, file: !3, line: 1273, type: !6)
!319 = distinct !DILexicalBlock(scope: !320, file: !3, line: 1273, column: 18)
!320 = distinct !DILexicalBlock(scope: !321, file: !3, line: 1271, column: 37)
!321 = distinct !DILexicalBlock(scope: !322, file: !3, line: 1271, column: 17)
!322 = distinct !DILexicalBlock(scope: !323, file: !3, line: 1243, column: 37)
!323 = distinct !DILexicalBlock(scope: !324, file: !3, line: 1236, column: 21)
!324 = distinct !DILexicalBlock(scope: !2, file: !3, line: 1236, column: 9)
!325 = !DILocalVariable(name: "__r2l105", scope: !319, file: !3, line: 1273, type: !9)
!326 = !DILocalVariable(name: "__r2l106", scope: !327, file: !3, line: 1292, type: !8)
!327 = distinct !DILexicalBlock(scope: !328, file: !3, line: 1292, column: 18)
!328 = distinct !DILexicalBlock(scope: !329, file: !3, line: 1290, column: 80)
!329 = distinct !DILexicalBlock(scope: !322, file: !3, line: 1290, column: 17)
!330 = !DILocalVariable(name: "__r2l107", scope: !327, file: !3, line: 1292, type: !9)
!331 = !{i32 7, !"Dwarf Version", i32 4}
!332 = !{i32 2, !"Debug Info Version", i32 3}
!333 = !{i32 1, !"wchar_size", i32 2}
!334 = !{i32 8, !"PIC Level", i32 2}
!335 = !{i32 7, !"uwtable", i32 2}
!336 = !{i32 1, !"MaxTLSAlign", i32 65536}
!337 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!338 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!339 = distinct !DISubprogram(name: "BtlAct_Throw", scope: !3, file: !3, line: 23, type: !4, scopeLine: 23, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !111, retainedNodes: !340, keyInstructions: true)
!340 = !{!341, !342, !343, !344, !345, !346, !352}
!341 = !DILocalVariable(name: "chr", arg: 1, scope: !339, file: !3, line: 23, type: !9)
!342 = !DILocalVariable(name: "phase", arg: 2, scope: !339, file: !3, line: 23, type: !6)
!343 = !DILocalVariable(name: "alt", scope: !339, file: !3, line: 24, type: !6)
!344 = !DILocalVariable(name: "radius", scope: !339, file: !3, line: 25, type: !33)
!345 = !DILocalVariable(name: "dist", scope: !339, file: !3, line: 26, type: !33)
!346 = !DILocalVariable(name: "__r2l1", scope: !347, file: !3, line: 35, type: !8)
!347 = distinct !DILexicalBlock(scope: !348, file: !3, line: 35, column: 14)
!348 = distinct !DILexicalBlock(scope: !349, file: !3, line: 34, column: 55)
!349 = distinct !DILexicalBlock(scope: !350, file: !3, line: 34, column: 13)
!350 = distinct !DILexicalBlock(scope: !351, file: !3, line: 28, column: 21)
!351 = distinct !DILexicalBlock(scope: !339, file: !3, line: 28, column: 9)
!352 = !DILocalVariable(name: "__r2l2", scope: !347, file: !3, line: 35, type: !9)
!353 = !DILocation(line: 0, scope: !339)
!354 = !DILocation(line: 28, column: 15, scope: !351, atomGroup: 1, atomRank: 1)
!355 = !DILocation(line: 29, column: 15, scope: !350)
!356 = !DILocation(line: 29, column: 38, scope: !350, atomGroup: 2, atomRank: 3)
!357 = !DILocation(line: 30, column: 27, scope: !350)
!358 = !DILocation(line: 30, column: 58, scope: !350)
!359 = !DILocation(line: 30, column: 64, scope: !350)
!360 = !DILocation(line: 30, column: 47, scope: !350)
!361 = !DILocation(line: 30, column: 9, scope: !350)
!362 = !DILocation(line: 31, column: 9, scope: !350)
!363 = !DILocation(line: 32, column: 9, scope: !350)
!364 = !DILocation(line: 33, column: 9, scope: !350)
!365 = !DILocation(line: 34, column: 18, scope: !349, atomGroup: 3, atomRank: 1)
!366 = !DILocation(line: 34, column: 23, scope: !349)
!367 = !DILocation(line: 34, column: 44, scope: !349)
!368 = !DILocation(line: 34, column: 44, scope: !349, atomGroup: 4, atomRank: 2)
!369 = !DILocation(line: 34, column: 18, scope: !349, atomGroup: 4, atomRank: 1)
!370 = !DILocation(line: 35, column: 38, scope: !347)
!371 = !DILocation(line: 35, column: 38, scope: !347, atomGroup: 5, atomRank: 2)
!372 = !DILocation(line: 0, scope: !347)
!373 = !DILocation(line: 35, column: 96, scope: !347)
!374 = !DILocation(line: 36, column: 9, scope: !348)
!375 = !DILocation(line: 37, column: 29, scope: !376)
!376 = distinct !DILexicalBlock(scope: !350, file: !3, line: 37, column: 13)
!377 = !DILocation(line: 37, column: 13, scope: !376)
!378 = !DILocation(line: 37, column: 58, scope: !376, atomGroup: 7, atomRank: 2)
!379 = !DILocation(line: 37, column: 58, scope: !376, atomGroup: 7, atomRank: 1)
!380 = !DILocation(line: 38, column: 22, scope: !381, atomGroup: 8, atomRank: 2)
!381 = distinct !DILexicalBlock(scope: !376, file: !3, line: 37, column: 75)
!382 = !DILocation(line: 39, column: 38, scope: !381)
!383 = !DILocation(line: 39, column: 20, scope: !381, atomGroup: 9, atomRank: 2)
!384 = !DILocation(line: 40, column: 24, scope: !385)
!385 = distinct !DILexicalBlock(scope: !381, file: !3, line: 40, column: 17)
!386 = !DILocation(line: 40, column: 40, scope: !385, atomGroup: 10, atomRank: 2)
!387 = !DILocation(line: 40, column: 40, scope: !385, atomGroup: 10, atomRank: 1)
!388 = !DILocation(line: 41, column: 38, scope: !389)
!389 = distinct !DILexicalBlock(scope: !385, file: !3, line: 40, column: 48)
!390 = !DILocation(line: 41, column: 17, scope: !389)
!391 = !DILocation(line: 42, column: 13, scope: !389)
!392 = !DILocation(line: 44, column: 13, scope: !393)
!393 = distinct !DILexicalBlock(scope: !350, file: !3, line: 44, column: 13)
!394 = !DILocation(line: 44, column: 39, scope: !393)
!395 = !DILocation(line: 44, column: 45, scope: !393, atomGroup: 11, atomRank: 2)
!396 = !DILocation(line: 44, column: 53, scope: !393, atomGroup: 11, atomRank: 1)
!397 = !DILocation(line: 44, column: 58, scope: !393)
!398 = !DILocation(line: 44, column: 84, scope: !393)
!399 = !DILocation(line: 44, column: 84, scope: !393, atomGroup: 12, atomRank: 2)
!400 = !DILocation(line: 44, column: 53, scope: !393, atomGroup: 12, atomRank: 1)
!401 = !DILocation(line: 45, column: 46, scope: !402)
!402 = distinct !DILexicalBlock(scope: !393, file: !3, line: 44, column: 93)
!403 = !DILocation(line: 45, column: 53, scope: !402)
!404 = !DILocation(line: 45, column: 27, scope: !402, atomGroup: 13, atomRank: 2)
!405 = !DILocation(line: 45, column: 25, scope: !402, atomGroup: 13, atomRank: 1)
!406 = !DILocation(line: 46, column: 9, scope: !402)
!407 = !DILocation(line: 49, column: 17, scope: !408, atomGroup: 15, atomRank: 2)
!408 = distinct !DILexicalBlock(scope: !409, file: !3, line: 48, column: 21)
!409 = distinct !DILexicalBlock(scope: !339, file: !3, line: 48, column: 9)
!410 = !DILocation(line: 49, column: 9, scope: !408, atomGroup: 15, atomRank: 1)
!411 = !DILocation(line: 51, column: 13, scope: !412)
!412 = distinct !DILexicalBlock(scope: !408, file: !3, line: 49, column: 37)
!413 = !DILocation(line: 52, column: 13, scope: !412)
!414 = !DILocation(line: 53, column: 13, scope: !412, atomGroup: 16, atomRank: 1)
!415 = !DILocation(line: 55, column: 13, scope: !412)
!416 = !DILocation(line: 56, column: 13, scope: !412)
!417 = !DILocation(line: 57, column: 13, scope: !412, atomGroup: 17, atomRank: 1)
!418 = !DILocation(line: 60, column: 17, scope: !419)
!419 = distinct !DILexicalBlock(scope: !412, file: !3, line: 60, column: 17)
!420 = !DILocation(line: 60, column: 17, scope: !419, atomGroup: 18, atomRank: 2)
!421 = !DILocation(line: 60, column: 17, scope: !419, atomGroup: 18, atomRank: 1)
!422 = !DILocation(line: 61, column: 17, scope: !423)
!423 = distinct !DILexicalBlock(scope: !419, file: !3, line: 60, column: 42)
!424 = !DILocation(line: 62, column: 13, scope: !423)
!425 = !DILocation(line: 65, column: 9, scope: !408)
!426 = !DILocation(line: 66, column: 9, scope: !408)
!427 = !DILocation(line: 67, column: 9, scope: !408)
!428 = !DILocation(line: 68, column: 9, scope: !408)
!429 = !DILocation(line: 69, column: 9, scope: !408)
!430 = !DILocation(line: 70, column: 9, scope: !408)
!431 = !DILocation(line: 71, column: 9, scope: !408)
!432 = !DILocation(line: 72, column: 9, scope: !408)
!433 = !DILocation(line: 73, column: 13, scope: !434)
!434 = distinct !DILexicalBlock(scope: !408, file: !3, line: 73, column: 13)
!435 = !DILocation(line: 73, column: 34, scope: !434)
!436 = !DILocation(line: 73, column: 34, scope: !434, atomGroup: 20, atomRank: 2)
!437 = !DILocation(line: 73, column: 34, scope: !434, atomGroup: 20, atomRank: 1)
!438 = !DILocation(line: 74, column: 13, scope: !439)
!439 = distinct !DILexicalBlock(scope: !434, file: !3, line: 73, column: 43)
!440 = !DILocation(line: 75, column: 9, scope: !439)
!441 = !DILocation(line: 76, column: 18, scope: !442)
!442 = distinct !DILexicalBlock(scope: !408, file: !3, line: 76, column: 13)
!443 = !DILocation(line: 76, column: 28, scope: !442, atomGroup: 21, atomRank: 2)
!444 = !DILocation(line: 76, column: 33, scope: !442, atomGroup: 21, atomRank: 1)
!445 = !DILocation(line: 76, column: 41, scope: !442)
!446 = !DILocation(line: 76, column: 49, scope: !442, atomGroup: 22, atomRank: 2)
!447 = !DILocation(line: 76, column: 33, scope: !442, atomGroup: 22, atomRank: 1)
!448 = !DILocation(line: 77, column: 43, scope: !449)
!449 = distinct !DILexicalBlock(scope: !450, file: !3, line: 77, column: 17)
!450 = distinct !DILexicalBlock(scope: !442, file: !3, line: 76, column: 55)
!451 = !DILocation(line: 77, column: 59, scope: !449)
!452 = !DILocation(line: 77, column: 17, scope: !449)
!453 = !DILocation(line: 77, column: 17, scope: !449, atomGroup: 23, atomRank: 2)
!454 = !DILocation(line: 77, column: 17, scope: !449, atomGroup: 23, atomRank: 1)
!455 = !DILocation(line: 78, column: 17, scope: !456)
!456 = distinct !DILexicalBlock(scope: !449, file: !3, line: 77, column: 74)
!457 = !DILocation(line: 79, column: 17, scope: !456)
!458 = !DILocation(line: 80, column: 13, scope: !456)
!459 = !DILocation(line: 81, column: 47, scope: !460)
!460 = distinct !DILexicalBlock(scope: !450, file: !3, line: 81, column: 17)
!461 = !DILocation(line: 81, column: 42, scope: !460)
!462 = !DILocation(line: 81, column: 17, scope: !460)
!463 = !DILocation(line: 81, column: 17, scope: !460, atomGroup: 24, atomRank: 2)
!464 = !DILocation(line: 81, column: 17, scope: !460, atomGroup: 24, atomRank: 1)
!465 = !DILocation(line: 82, column: 17, scope: !466)
!466 = distinct !DILexicalBlock(scope: !460, file: !3, line: 81, column: 57)
!467 = !DILocation(line: 83, column: 13, scope: !466)
!468 = !DILocation(line: 84, column: 17, scope: !469)
!469 = distinct !DILexicalBlock(scope: !450, file: !3, line: 84, column: 17)
!470 = !DILocation(line: 84, column: 38, scope: !469)
!471 = !DILocation(line: 84, column: 38, scope: !469, atomGroup: 25, atomRank: 2)
!472 = !DILocation(line: 84, column: 38, scope: !469, atomGroup: 25, atomRank: 1)
!473 = !DILocation(line: 85, column: 17, scope: !474)
!474 = distinct !DILexicalBlock(scope: !469, file: !3, line: 84, column: 52)
!475 = !DILocation(line: 86, column: 13, scope: !474)
!476 = !DILocation(line: 90, column: 9, scope: !477)
!477 = distinct !DILexicalBlock(scope: !478, file: !3, line: 89, column: 21)
!478 = distinct !DILexicalBlock(scope: !339, file: !3, line: 89, column: 9)
!479 = !DILocation(line: 91, column: 9, scope: !477)
!480 = !DILocation(line: 92, column: 9, scope: !477, atomGroup: 27, atomRank: 1)
!481 = !DILocation(line: 94, column: 1, scope: !339, atomGroup: 28, atomRank: 1)
!482 = !DISubprogram(name: "BtlAct_GetCurrent", scope: !11, file: !11, line: 200, type: !483, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!483 = !DISubroutineType(types: !484)
!484 = !{!6, !9}
!485 = !DISubprogram(name: "BtlAnim_Play", scope: !11, file: !11, line: 171, type: !486, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!486 = !DISubroutineType(types: !487)
!487 = !{null, !9, !6, !33}
!488 = !DISubprogram(name: "BtlChar_PlayVoice", scope: !11, file: !11, line: 147, type: !489, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!489 = !DISubroutineType(types: !490)
!490 = !{null, !9, !6}
!491 = !DISubprogram(name: "BtlChar_SetHeldFlag", scope: !11, file: !11, line: 145, type: !489, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!492 = !DISubprogram(name: "BtlActThrow_SetupDamage", scope: !11, file: !11, line: 231, type: !489, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!493 = !DISubprogram(name: "BtlAtk_GetFlags", scope: !11, file: !11, line: 238, type: !494, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!494 = !DISubroutineType(types: !495)
!495 = !{!124, !9}
!496 = !DISubprogram(name: "BtlChar_FrameMod", scope: !11, file: !11, line: 153, type: !497, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!497 = !DISubroutineType(types: !498)
!498 = !{!6, !6}
!499 = !DISubprogram(name: "ChrCam_RequestCut", scope: !11, file: !11, line: 163, type: !500, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!500 = !DISubroutineType(types: !501)
!501 = !{null, !9, !6, !6}
!502 = !DISubprogram(name: "BtlAtk_GetLaunchAngleA", scope: !11, file: !11, line: 239, type: !503, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!503 = !DISubroutineType(types: !504)
!504 = !{!33, !9}
!505 = !DISubprogram(name: "BtlStage_GetInnerRadius", scope: !11, file: !11, line: 243, type: !506, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!506 = !DISubroutineType(types: !507)
!507 = !{!33}
!508 = !DISubprogram(name: "BtlUtil_LengthXZ", scope: !11, file: !11, line: 136, type: !509, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!509 = !DISubroutineType(types: !510)
!510 = !{!33, !511}
!511 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !245, size: 64)
!512 = !DISubprogram(name: "BtlChar_GetPos", scope: !11, file: !11, line: 140, type: !513, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!513 = !DISubroutineType(types: !514)
!514 = !{!515, !9}
!515 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !516, size: 64)
!516 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlActHPose", file: !11, line: 30, baseType: !517)
!517 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlActHPose", file: !11, line: 20, size: 1280, elements: !518)
!518 = !{!519, !520, !521, !525, !526, !530, !531, !532, !533}
!519 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !517, file: !11, line: 21, baseType: !245, size: 128)
!520 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !517, file: !11, line: 22, baseType: !245, size: 128, offset: 128)
!521 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !517, file: !11, line: 23, baseType: !522, size: 512, offset: 256)
!522 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 512, elements: !523)
!523 = !{!524}
!524 = !DISubrange(count: 64)
!525 = !DIDerivedType(tag: DW_TAG_member, name: "rootRot", scope: !517, file: !11, line: 24, baseType: !245, size: 128, offset: 768)
!526 = !DIDerivedType(tag: DW_TAG_member, name: "unk70", scope: !517, file: !11, line: 25, baseType: !527, size: 256, offset: 896)
!527 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 256, elements: !528)
!528 = !{!529}
!529 = !DISubrange(count: 32)
!530 = !DIDerivedType(tag: DW_TAG_member, name: "pitch", scope: !517, file: !11, line: 26, baseType: !33, size: 32, offset: 1152)
!531 = !DIDerivedType(tag: DW_TAG_member, name: "facing", scope: !517, file: !11, line: 27, baseType: !33, size: 32, offset: 1184)
!532 = !DIDerivedType(tag: DW_TAG_member, name: "unk98", scope: !517, file: !11, line: 28, baseType: !33, size: 32, offset: 1216)
!533 = !DIDerivedType(tag: DW_TAG_member, name: "unk9C", scope: !517, file: !11, line: 29, baseType: !33, size: 32, offset: 1248)
!534 = !DISubprogram(name: "BtlMove_TurnYaw", scope: !11, file: !11, line: 190, type: !486, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!535 = !DISubprogram(name: "BtlMember_GetActive", scope: !11, file: !11, line: 207, type: !536, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!536 = !DISubroutineType(types: !537)
!537 = !{!538, !9}
!538 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !539, size: 64)
!539 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlActHMember", file: !11, line: 117, baseType: !540)
!540 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlActHMember", file: !11, line: 114, size: 64, elements: !541)
!541 = !{!542, !543}
!542 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !540, file: !11, line: 115, baseType: !6, size: 32)
!543 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !540, file: !11, line: 116, baseType: !6, size: 32, offset: 32)
!544 = !DISubprogram(name: "BtlOpp_GetParamWord0", scope: !11, file: !11, line: 214, type: !483, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!545 = !DISubprogram(name: "BtlUtil_Clamp", scope: !11, file: !11, line: 137, type: !546, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!546 = !DISubroutineType(types: !547)
!547 = !{!6, !6, !6, !6}
!548 = !DISubprogram(name: "BtlAnim_GetId", scope: !11, file: !11, line: 177, type: !483, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!549 = !DISubprogram(name: "BtlAnim_AdvanceThen", scope: !11, file: !11, line: 181, type: !550, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!550 = !DISubroutineType(types: !551)
!551 = !{!6, !9, !6, !33, !6}
!552 = !DISubprogram(name: "BtlChar_SetFlag", scope: !11, file: !11, line: 144, type: !489, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!553 = !DISubprogram(name: "BtlAnim_Advance", scope: !11, file: !11, line: 180, type: !4, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!554 = !DISubprogram(name: "BtlAct_Request", scope: !11, file: !11, line: 199, type: !489, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!555 = !DISubprogram(name: "BtlMove_Step", scope: !11, file: !11, line: 189, type: !556, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!556 = !DISubroutineType(types: !557)
!557 = !{null, !9, !6, !6, !6, !33, !33}
!558 = !DISubprogram(name: "BtlMove_ApplyGravity", scope: !11, file: !11, line: 195, type: !559, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!559 = !DISubroutineType(types: !560)
!560 = !{null, !9}
!561 = !DISubprogram(name: "BtlAnim_InFrameRange", scope: !11, file: !11, line: 185, type: !562, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!562 = !DISubroutineType(types: !563)
!563 = !{!6, !9, !33, !33}
!564 = !DISubprogram(name: "BtlCharSnd_PlayCommon", scope: !11, file: !11, line: 157, type: !489, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!565 = !DISubprogram(name: "BtlChar_SetFxBit", scope: !11, file: !11, line: 146, type: !489, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!566 = !DISubprogram(name: "BtlAnim_PassedFrame", scope: !11, file: !11, line: 184, type: !567, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!567 = !DISubroutineType(types: !568)
!568 = !{!6, !9, !33}
!569 = distinct !DISubprogram(name: "BtlAct_Thrown", scope: !3, file: !3, line: 101, type: !4, scopeLine: 101, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !111, retainedNodes: !570, keyInstructions: true)
!570 = !{!571, !572, !573, !577, !578, !579, !585, !586, !590}
!571 = !DILocalVariable(name: "chr", arg: 1, scope: !569, file: !3, line: 101, type: !9)
!572 = !DILocalVariable(name: "phase", arg: 2, scope: !569, file: !3, line: 101, type: !6)
!573 = !DILocalVariable(name: "__r2l3", scope: !574, file: !3, line: 103, type: !34)
!574 = distinct !DILexicalBlock(scope: !575, file: !3, line: 103, column: 10)
!575 = distinct !DILexicalBlock(scope: !576, file: !3, line: 102, column: 21)
!576 = distinct !DILexicalBlock(scope: !569, file: !3, line: 102, column: 9)
!577 = !DILocalVariable(name: "__r2l4", scope: !574, file: !3, line: 103, type: !8)
!578 = !DILocalVariable(name: "__r2l5", scope: !574, file: !3, line: 103, type: !9)
!579 = !DILocalVariable(name: "__r2l6", scope: !580, file: !3, line: 116, type: !6)
!580 = distinct !DILexicalBlock(scope: !581, file: !3, line: 116, column: 14)
!581 = distinct !DILexicalBlock(scope: !582, file: !3, line: 108, column: 38)
!582 = distinct !DILexicalBlock(scope: !583, file: !3, line: 108, column: 13)
!583 = distinct !DILexicalBlock(scope: !584, file: !3, line: 107, column: 21)
!584 = distinct !DILexicalBlock(scope: !569, file: !3, line: 107, column: 9)
!585 = !DILocalVariable(name: "__r2l7", scope: !580, file: !3, line: 116, type: !9)
!586 = !DILocalVariable(name: "__r2l8", scope: !587, file: !3, line: 139, type: !33)
!587 = distinct !DILexicalBlock(scope: !588, file: !3, line: 139, column: 14)
!588 = distinct !DILexicalBlock(scope: !589, file: !3, line: 138, column: 31)
!589 = distinct !DILexicalBlock(scope: !583, file: !3, line: 138, column: 13)
!590 = !DILocalVariable(name: "__r2l9", scope: !587, file: !3, line: 139, type: !9)
!591 = !DILocation(line: 0, scope: !569)
!592 = !DILocation(line: 102, column: 15, scope: !576, atomGroup: 1, atomRank: 1)
!593 = !DILocation(line: 103, column: 45, scope: !574)
!594 = !DILocation(line: 103, column: 51, scope: !574)
!595 = !DILocation(line: 103, column: 34, scope: !574, atomGroup: 2, atomRank: 2)
!596 = !DILocation(line: 0, scope: !574)
!597 = !DILocation(line: 103, column: 105, scope: !574)
!598 = !DILocation(line: 103, column: 128, scope: !574)
!599 = !DILocation(line: 103, column: 105, scope: !574, atomGroup: 3, atomRank: 2)
!600 = !DILocation(line: 103, column: 181, scope: !574)
!601 = !DILocation(line: 104, column: 9, scope: !575)
!602 = !DILocation(line: 105, column: 9, scope: !575)
!603 = !DILocation(line: 107, column: 15, scope: !584, atomGroup: 5, atomRank: 1)
!604 = !DILocation(line: 108, column: 13, scope: !582)
!605 = !DILocation(line: 108, column: 13, scope: !582, atomGroup: 6, atomRank: 2)
!606 = !DILocation(line: 108, column: 13, scope: !582, atomGroup: 6, atomRank: 1)
!607 = !DILocation(line: 109, column: 28, scope: !608)
!608 = distinct !DILexicalBlock(scope: !581, file: !3, line: 109, column: 17)
!609 = !DILocation(line: 109, column: 35, scope: !608, atomGroup: 7, atomRank: 2)
!610 = !DILocation(line: 109, column: 35, scope: !608, atomGroup: 7, atomRank: 1)
!611 = !DILocation(line: 110, column: 17, scope: !612)
!612 = distinct !DILexicalBlock(scope: !608, file: !3, line: 109, column: 41)
!613 = !DILocation(line: 111, column: 13, scope: !612)
!614 = !DILocation(line: 112, column: 28, scope: !615)
!615 = distinct !DILexicalBlock(scope: !581, file: !3, line: 112, column: 17)
!616 = !DILocation(line: 112, column: 33, scope: !615, atomGroup: 8, atomRank: 2)
!617 = !DILocation(line: 112, column: 33, scope: !615, atomGroup: 8, atomRank: 1)
!618 = !DILocation(line: 113, column: 17, scope: !619)
!619 = distinct !DILexicalBlock(scope: !615, file: !3, line: 112, column: 39)
!620 = !DILocation(line: 114, column: 13, scope: !619)
!621 = !DILocation(line: 115, column: 50, scope: !581)
!622 = !DILocation(line: 115, column: 13, scope: !581)
!623 = !DILocation(line: 116, column: 38, scope: !580, atomGroup: 9, atomRank: 2)
!624 = !DILocation(line: 0, scope: !580)
!625 = !DILocation(line: 116, column: 90, scope: !580)
!626 = !DILocation(line: 117, column: 9, scope: !581)
!627 = !DILocation(line: 118, column: 9, scope: !583)
!628 = !DILocation(line: 119, column: 9, scope: !583)
!629 = !DILocation(line: 120, column: 9, scope: !583)
!630 = !DILocation(line: 121, column: 9, scope: !583)
!631 = !DILocation(line: 122, column: 9, scope: !583)
!632 = !DILocation(line: 123, column: 9, scope: !583)
!633 = !DILocation(line: 124, column: 9, scope: !583)
!634 = !DILocation(line: 125, column: 9, scope: !583)
!635 = !DILocation(line: 126, column: 9, scope: !583)
!636 = !DILocation(line: 127, column: 9, scope: !583)
!637 = !DILocation(line: 128, column: 9, scope: !583)
!638 = !DILocation(line: 129, column: 24, scope: !639)
!639 = distinct !DILexicalBlock(scope: !583, file: !3, line: 129, column: 13)
!640 = !DILocation(line: 129, column: 31, scope: !639, atomGroup: 11, atomRank: 2)
!641 = !DILocation(line: 129, column: 31, scope: !639, atomGroup: 11, atomRank: 1)
!642 = !DILocation(line: 130, column: 13, scope: !643)
!643 = distinct !DILexicalBlock(scope: !639, file: !3, line: 129, column: 37)
!644 = !DILocation(line: 131, column: 9, scope: !643)
!645 = !DILocation(line: 132, column: 9, scope: !583)
!646 = !DILocation(line: 133, column: 9, scope: !583)
!647 = !DILocation(line: 134, column: 14, scope: !648)
!648 = distinct !DILexicalBlock(scope: !583, file: !3, line: 134, column: 13)
!649 = !DILocation(line: 134, column: 14, scope: !648, atomGroup: 12, atomRank: 2)
!650 = !DILocation(line: 134, column: 42, scope: !648, atomGroup: 12, atomRank: 1)
!651 = !DILocation(line: 134, column: 45, scope: !648)
!652 = !DILocation(line: 134, column: 45, scope: !648, atomGroup: 13, atomRank: 2)
!653 = !DILocation(line: 134, column: 42, scope: !648, atomGroup: 13, atomRank: 1)
!654 = !DILocation(line: 135, column: 13, scope: !655)
!655 = distinct !DILexicalBlock(scope: !648, file: !3, line: 134, column: 78)
!656 = !DILocation(line: 136, column: 18, scope: !655)
!657 = !DILocation(line: 136, column: 26, scope: !655)
!658 = !DILocation(line: 136, column: 26, scope: !655, atomGroup: 14, atomRank: 2)
!659 = !DILocation(line: 136, column: 26, scope: !655, atomGroup: 14, atomRank: 1)
!660 = !DILocation(line: 137, column: 9, scope: !655)
!661 = !DILocation(line: 138, column: 18, scope: !589)
!662 = !DILocation(line: 138, column: 13, scope: !589)
!663 = !DILocation(line: 138, column: 26, scope: !589)
!664 = !DILocation(line: 138, column: 26, scope: !589, atomGroup: 15, atomRank: 2)
!665 = !DILocation(line: 138, column: 26, scope: !589, atomGroup: 15, atomRank: 1)
!666 = !DILocation(line: 139, column: 39, scope: !587)
!667 = !DILocation(line: 139, column: 60, scope: !587)
!668 = !DILocation(line: 139, column: 38, scope: !587, atomGroup: 16, atomRank: 2)
!669 = !DILocation(line: 0, scope: !587)
!670 = !DILocation(line: 139, column: 96, scope: !587)
!671 = !DILocation(line: 140, column: 9, scope: !588)
!672 = !DILocation(line: 143, column: 9, scope: !673)
!673 = distinct !DILexicalBlock(scope: !674, file: !3, line: 142, column: 21)
!674 = distinct !DILexicalBlock(scope: !569, file: !3, line: 142, column: 9)
!675 = !DILocation(line: 145, column: 39, scope: !676)
!676 = distinct !DILexicalBlock(scope: !673, file: !3, line: 145, column: 13)
!677 = !DILocation(line: 145, column: 13, scope: !676)
!678 = !DILocation(line: 145, column: 13, scope: !676, atomGroup: 19, atomRank: 2)
!679 = !DILocation(line: 145, column: 13, scope: !676, atomGroup: 19, atomRank: 1)
!680 = !DILocation(line: 148, column: 20, scope: !681)
!681 = distinct !DILexicalBlock(scope: !673, file: !3, line: 148, column: 13)
!682 = !DILocation(line: 148, column: 15, scope: !681)
!683 = !DILocation(line: 148, column: 28, scope: !681)
!684 = !DILocation(line: 148, column: 28, scope: !681, atomGroup: 21, atomRank: 2)
!685 = !DILocation(line: 148, column: 13, scope: !681, atomGroup: 21, atomRank: 1)
!686 = !DILocation(line: 149, column: 13, scope: !687)
!687 = distinct !DILexicalBlock(scope: !681, file: !3, line: 148, column: 34)
!688 = !DILocation(line: 150, column: 13, scope: !687, atomGroup: 22, atomRank: 1)
!689 = !DILocation(line: 153, column: 1, scope: !569, atomGroup: 23, atomRank: 1)
!690 = !DISubprogram(name: "BtlActThrow_TurnByRootYaw", scope: !11, file: !11, line: 232, type: !559, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!691 = !DISubprogram(name: "BtlAct_QueueReaction", scope: !11, file: !11, line: 233, type: !489, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!692 = !DISubprogram(name: "BtlAct_GetQueued", scope: !11, file: !11, line: 202, type: !483, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!693 = !DISubprogram(name: "BtlChar_TestFlag", scope: !11, file: !11, line: 142, type: !4, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!694 = !DISubprogram(name: "BtlChar_TestPrevFlag", scope: !11, file: !11, line: 143, type: !4, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!695 = !DISubprogram(name: "BtlActThrow_SetReleaseHeading", scope: !11, file: !11, line: 250, type: !559, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!696 = !DISubprogram(name: "BtlMove_SetLeanX", scope: !11, file: !11, line: 196, type: !697, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!697 = !DISubroutineType(types: !698)
!698 = !{null, !9, !33}
!699 = !DISubprogram(name: "Port_GrabInterrupted", scope: !700, file: !700, line: 7, type: !701, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!700 = !DIFile(filename: "port/include/mod_grab_interrupt.h", directory: "/tmp/bt3-regresiones-ea69fb99-v2")
!701 = !DISubroutineType(types: !702)
!702 = !{!8, !8}
!703 = distinct !DISubprogram(name: "BtlAct_SlamThrow", scope: !3, file: !3, line: 162, type: !489, scopeLine: 162, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !111, retainedNodes: !704, keyInstructions: true)
!704 = !{!705, !706, !707, !709, !710, !711, !712, !713, !720}
!705 = !DILocalVariable(name: "chr", arg: 1, scope: !703, file: !3, line: 162, type: !9)
!706 = !DILocalVariable(name: "phase", arg: 2, scope: !703, file: !3, line: 162, type: !6)
!707 = !DILocalVariable(name: "timer", scope: !703, file: !3, line: 163, type: !708)
!708 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 32)
!709 = !DILocalVariable(name: "rise", scope: !703, file: !3, line: 164, type: !6)
!710 = !DILocalVariable(name: "end", scope: !703, file: !3, line: 165, type: !6)
!711 = !DILocalVariable(name: "top", scope: !703, file: !3, line: 166, type: !33)
!712 = !DILocalVariable(name: "room", scope: !703, file: !3, line: 167, type: !33)
!713 = !DILocalVariable(name: "__r2l10", scope: !714, file: !3, line: 189, type: !6)
!714 = distinct !DILexicalBlock(scope: !715, file: !3, line: 189, column: 18)
!715 = distinct !DILexicalBlock(scope: !716, file: !3, line: 188, column: 37)
!716 = distinct !DILexicalBlock(scope: !717, file: !3, line: 188, column: 17)
!717 = distinct !DILexicalBlock(scope: !718, file: !3, line: 178, column: 37)
!718 = distinct !DILexicalBlock(scope: !719, file: !3, line: 176, column: 21)
!719 = distinct !DILexicalBlock(scope: !703, file: !3, line: 176, column: 9)
!720 = !DILocalVariable(name: "__r2l11", scope: !714, file: !3, line: 189, type: !9)
!721 = distinct !DIAssignID()
!722 = !DILocation(line: 0, scope: !703)
!723 = !DILocation(line: 163, column: 35, scope: !703, atomGroup: 1, atomRank: 3)
!724 = !DILocation(line: 163, column: 34, scope: !703, atomGroup: 1, atomRank: 2)
!725 = !DILocation(line: 166, column: 5, scope: !703)
!726 = !DILocation(line: 169, column: 15, scope: !727, atomGroup: 2, atomRank: 1)
!727 = distinct !DILexicalBlock(scope: !703, file: !3, line: 169, column: 9)
!728 = !DILocation(line: 170, column: 44, scope: !729)
!729 = distinct !DILexicalBlock(scope: !727, file: !3, line: 169, column: 21)
!730 = !DILocation(line: 170, column: 50, scope: !729)
!731 = !DILocation(line: 170, column: 33, scope: !729)
!732 = !DILocation(line: 170, column: 9, scope: !729)
!733 = !DILocation(line: 171, column: 9, scope: !729)
!734 = !DILocation(line: 172, column: 9, scope: !729)
!735 = !DILocation(line: 173, column: 9, scope: !729)
!736 = !DILocation(line: 174, column: 9, scope: !729)
!737 = !DILocation(line: 176, column: 15, scope: !719, atomGroup: 3, atomRank: 1)
!738 = !DILocation(line: 178, column: 17, scope: !718, atomGroup: 5, atomRank: 2)
!739 = !DILocation(line: 178, column: 9, scope: !718, atomGroup: 5, atomRank: 1)
!740 = !DILocation(line: 180, column: 13, scope: !717)
!741 = !DILocation(line: 181, column: 17, scope: !742)
!742 = distinct !DILexicalBlock(scope: !717, file: !3, line: 181, column: 17)
!743 = !DILocation(line: 181, column: 42, scope: !742, atomGroup: 6, atomRank: 2)
!744 = !DILocation(line: 184, column: 13, scope: !717)
!745 = !DILocation(line: 206, column: 9, scope: !718)
!746 = !DILocation(line: 207, column: 13, scope: !747, atomGroup: 16, atomRank: 1)
!747 = distinct !DILexicalBlock(scope: !718, file: !3, line: 207, column: 13)
!748 = !DILocation(line: 187, column: 13, scope: !717)
!749 = !DILocation(line: 188, column: 17, scope: !716)
!750 = !DILocation(line: 188, column: 17, scope: !716, atomGroup: 9, atomRank: 2)
!751 = !DILocation(line: 188, column: 17, scope: !716, atomGroup: 9, atomRank: 1)
!752 = !DILocation(line: 189, column: 43, scope: !714, atomGroup: 10, atomRank: 2)
!753 = !DILocation(line: 0, scope: !714)
!754 = !DILocation(line: 189, column: 101, scope: !714)
!755 = !DILocation(line: 190, column: 17, scope: !715)
!756 = !DILocation(line: 191, column: 17, scope: !715)
!757 = !DILocation(line: 192, column: 17, scope: !715)
!758 = !DILocation(line: 193, column: 13, scope: !715)
!759 = !DILocation(line: 194, column: 17, scope: !760)
!760 = distinct !DILexicalBlock(scope: !716, file: !3, line: 193, column: 20)
!761 = !DILocation(line: 196, column: 13, scope: !717)
!762 = !DILocation(line: 197, column: 13, scope: !717)
!763 = !DILocation(line: 201, column: 17, scope: !764)
!764 = distinct !DILexicalBlock(scope: !717, file: !3, line: 201, column: 17)
!765 = !DILocation(line: 201, column: 17, scope: !764, atomGroup: 14, atomRank: 2)
!766 = !DILocation(line: 201, column: 17, scope: !764, atomGroup: 14, atomRank: 1)
!767 = !DILocation(line: 202, column: 17, scope: !768)
!768 = distinct !DILexicalBlock(scope: !764, file: !3, line: 201, column: 42)
!769 = !DILocation(line: 203, column: 13, scope: !768)
!770 = !DILocation(line: 208, column: 13, scope: !771)
!771 = distinct !DILexicalBlock(scope: !747, file: !3, line: 207, column: 19)
!772 = !DILocation(line: 209, column: 9, scope: !771)
!773 = !DILocation(line: 210, column: 13, scope: !774)
!774 = distinct !DILexicalBlock(scope: !747, file: !3, line: 209, column: 16)
!775 = !DILocation(line: 212, column: 9, scope: !718)
!776 = !DILocation(line: 213, column: 9, scope: !718)
!777 = !DILocation(line: 214, column: 9, scope: !718)
!778 = !DILocation(line: 215, column: 9, scope: !718)
!779 = !DILocation(line: 216, column: 9, scope: !718)
!780 = !DILocation(line: 217, column: 9, scope: !718)
!781 = !DILocation(line: 219, column: 15, scope: !782, atomGroup: 17, atomRank: 1)
!782 = distinct !DILexicalBlock(scope: !703, file: !3, line: 219, column: 9)
!783 = !DILocation(line: 220, column: 17, scope: !784, atomGroup: 18, atomRank: 2)
!784 = distinct !DILexicalBlock(scope: !782, file: !3, line: 219, column: 21)
!785 = !DILocation(line: 220, column: 9, scope: !784, atomGroup: 18, atomRank: 1)
!786 = !DILocation(line: 225, column: 19, scope: !787)
!787 = distinct !DILexicalBlock(scope: !784, file: !3, line: 220, column: 37)
!788 = !DILocation(line: 225, column: 46, scope: !787, atomGroup: 20, atomRank: 3)
!789 = !DILocation(line: 226, column: 17, scope: !790)
!790 = distinct !DILexicalBlock(scope: !787, file: !3, line: 226, column: 17)
!791 = !DILocation(line: 226, column: 17, scope: !790, atomGroup: 21, atomRank: 2)
!792 = !DILocation(line: 229, column: 17, scope: !793)
!793 = distinct !DILexicalBlock(scope: !787, file: !3, line: 229, column: 17)
!794 = !DILocation(line: 229, column: 43, scope: !793, atomGroup: 23, atomRank: 2)
!795 = !DILocation(line: 229, column: 43, scope: !793, atomGroup: 23, atomRank: 1)
!796 = !DILocation(line: 232, column: 17, scope: !797)
!797 = distinct !DILexicalBlock(scope: !787, file: !3, line: 232, column: 17)
!798 = !DILocation(line: 232, column: 17, scope: !797, atomGroup: 25, atomRank: 2)
!799 = !DILocation(line: 232, column: 40, scope: !797, atomGroup: 25, atomRank: 1)
!800 = !DILocation(line: 232, column: 43, scope: !797)
!801 = !DILocation(line: 232, column: 43, scope: !797, atomGroup: 26, atomRank: 2)
!802 = !DILocation(line: 232, column: 40, scope: !797, atomGroup: 26, atomRank: 1)
!803 = !DILocation(line: 0, scope: !787)
!804 = !DILocation(line: 235, column: 17, scope: !805)
!805 = distinct !DILexicalBlock(scope: !787, file: !3, line: 235, column: 17)
!806 = !DILocation(line: 235, column: 17, scope: !805, atomGroup: 28, atomRank: 2)
!807 = !DILocation(line: 235, column: 17, scope: !805, atomGroup: 28, atomRank: 1)
!808 = !DILocation(line: 235, column: 26, scope: !805, atomGroup: 29, atomRank: 2)
!809 = !DILocation(line: 235, column: 26, scope: !805, atomGroup: 29, atomRank: 1)
!810 = !DILocation(line: 236, column: 28, scope: !811, atomGroup: 30, atomRank: 2)
!811 = distinct !DILexicalBlock(scope: !812, file: !3, line: 236, column: 21)
!812 = distinct !DILexicalBlock(scope: !805, file: !3, line: 235, column: 32)
!813 = !DILocation(line: 236, column: 28, scope: !811, atomGroup: 30, atomRank: 1)
!814 = !DILocation(line: 239, column: 21, scope: !815)
!815 = distinct !DILexicalBlock(scope: !812, file: !3, line: 239, column: 21)
!816 = !DILocation(line: 239, column: 44, scope: !815)
!817 = !DILocation(line: 239, column: 44, scope: !815, atomGroup: 32, atomRank: 2)
!818 = !DILocation(line: 239, column: 44, scope: !815, atomGroup: 32, atomRank: 1)
!819 = !DILocation(line: 240, column: 25, scope: !820)
!820 = distinct !DILexicalBlock(scope: !821, file: !3, line: 240, column: 25)
!821 = distinct !DILexicalBlock(scope: !815, file: !3, line: 239, column: 53)
!822 = !DILocation(line: 240, column: 25, scope: !820, atomGroup: 33, atomRank: 2)
!823 = !DILocation(line: 240, column: 25, scope: !820, atomGroup: 33, atomRank: 1)
!824 = !DILocation(line: 241, column: 32, scope: !825)
!825 = distinct !DILexicalBlock(scope: !820, file: !3, line: 240, column: 55)
!826 = !DILocation(line: 241, column: 38, scope: !825)
!827 = !DILocation(line: 241, column: 63, scope: !825)
!828 = !DILocation(line: 241, column: 36, scope: !825, atomGroup: 34, atomRank: 2)
!829 = !DILocation(line: 242, column: 62, scope: !830)
!830 = distinct !DILexicalBlock(scope: !825, file: !3, line: 242, column: 29)
!831 = !DILocation(line: 242, column: 36, scope: !830)
!832 = !DILocation(line: 242, column: 69, scope: !830)
!833 = !DILocation(line: 242, column: 34, scope: !830, atomGroup: 35, atomRank: 2)
!834 = !DILocation(line: 242, column: 34, scope: !830, atomGroup: 35, atomRank: 1)
!835 = !DILocation(line: 248, column: 17, scope: !836, atomGroup: 37, atomRank: 2)
!836 = distinct !DILexicalBlock(scope: !787, file: !3, line: 248, column: 17)
!837 = !DILocation(line: 248, column: 17, scope: !836, atomGroup: 37, atomRank: 1)
!838 = !DILocation(line: 249, column: 17, scope: !839)
!839 = distinct !DILexicalBlock(scope: !836, file: !3, line: 248, column: 22)
!840 = !DILocation(line: 250, column: 17, scope: !839)
!841 = !DILocation(line: 250, column: 38, scope: !839)
!842 = !DILocation(line: 250, column: 44, scope: !839, atomGroup: 38, atomRank: 1)
!843 = !DILocation(line: 251, column: 13, scope: !839)
!844 = !DILocation(line: 255, column: 1, scope: !703)
!845 = !DILocation(line: 255, column: 1, scope: !703, atomGroup: 40, atomRank: 1)
!846 = !DISubprogram(name: "BtlAnim_GetProgress", scope: !11, file: !11, line: 179, type: !503, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!847 = !DISubprogram(name: "BtlAnim_AdvanceLoop", scope: !11, file: !11, line: 182, type: !489, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!848 = !DISubprogram(name: "BtlAnim_IsNew", scope: !11, file: !11, line: 186, type: !483, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!849 = !DISubprogram(name: "BtlParam_GetDashSound", scope: !11, file: !11, line: 241, type: !483, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!850 = !DISubprogram(name: "BtlChar_Vibrate", scope: !11, file: !11, line: 148, type: !851, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!851 = !DISubroutineType(types: !852)
!852 = !{null, !9, !33, !33}
!853 = !DISubprogram(name: "BtlChar_SetVibration", scope: !11, file: !11, line: 149, type: !851, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!854 = !DISubprogram(name: "BtlMove_MoveVertical", scope: !11, file: !11, line: 193, type: !851, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!855 = !DISubprogram(name: "BtlMove_BrakeVertical", scope: !11, file: !11, line: 194, type: !559, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!856 = !DISubprogram(name: "BtlOpp_GetSeenAction", scope: !11, file: !11, line: 213, type: !483, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!857 = !DISubprogram(name: "BtlChar_IsStage4Or27", scope: !11, file: !11, line: 152, type: !858, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!858 = !DISubroutineType(types: !859)
!859 = !{!6}
!860 = !DISubprogram(name: "BtlParam_GetFlags", scope: !11, file: !11, line: 240, type: !494, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!861 = !DISubprogram(name: "BtlStage_GetWaterLevel", scope: !11, file: !11, line: 246, type: !862, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!862 = !DISubroutineType(types: !863)
!863 = !{!6, !864}
!864 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !33, size: 64)
!865 = !DISubprogram(name: "BtlCharApi_GetHeight", scope: !11, file: !11, line: 235, type: !866, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!866 = !DISubroutineType(types: !867)
!867 = !{!33, !6}
!868 = !DISubprogram(name: "BtlAnim_Request", scope: !11, file: !11, line: 173, type: !486, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!869 = distinct !DISubprogram(name: "BtlAct_SlamThrown", scope: !3, file: !3, line: 263, type: !4, scopeLine: 263, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !111, retainedNodes: !870, keyInstructions: true)
!870 = !{!871, !872, !873, !881, !882, !890, !891, !892, !893, !894, !895, !904, !906, !908, !909, !910, !918, !922, !923, !924, !925, !926, !928, !929, !930, !931}
!871 = !DILocalVariable(name: "chr", arg: 1, scope: !869, file: !3, line: 263, type: !9)
!872 = !DILocalVariable(name: "phase", arg: 2, scope: !869, file: !3, line: 263, type: !6)
!873 = !DILocalVariable(name: "anim", scope: !869, file: !3, line: 264, type: !874)
!874 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !875, size: 32)
!875 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlActHAnim", file: !11, line: 105, baseType: !876)
!876 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlActHAnim", file: !11, line: 102, size: 64, elements: !877)
!877 = !{!878, !880}
!878 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !876, file: !11, line: 103, baseType: !879, size: 48)
!879 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 48, elements: !126)
!880 = !DIDerivedType(tag: DW_TAG_member, name: "rootTrack", scope: !876, file: !11, line: 104, baseType: !119, size: 16, offset: 48)
!881 = !DILocalVariable(name: "track", scope: !869, file: !3, line: 265, type: !114)
!882 = !DILocalVariable(name: "q", scope: !869, file: !3, line: 266, type: !883)
!883 = !DIDerivedType(tag: DW_TAG_typedef, name: "Quat", file: !246, line: 21, baseType: !884)
!884 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Quat", file: !246, line: 16, size: 128, elements: !885)
!885 = !{!886, !887, !888, !889}
!886 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !884, file: !246, line: 17, baseType: !34, size: 32)
!887 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !884, file: !246, line: 18, baseType: !34, size: 32, offset: 32)
!888 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !884, file: !246, line: 19, baseType: !34, size: 32, offset: 64)
!889 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !884, file: !246, line: 20, baseType: !34, size: 32, offset: 96)
!890 = !DILocalVariable(name: "euler", scope: !869, file: !3, line: 267, type: !245)
!891 = !DILocalVariable(name: "rise", scope: !869, file: !3, line: 268, type: !6)
!892 = !DILocalVariable(name: "yaw", scope: !869, file: !3, line: 269, type: !33)
!893 = !DILocalVariable(name: "count", scope: !869, file: !3, line: 270, type: !6)
!894 = !DILocalVariable(name: "packed", scope: !869, file: !3, line: 271, type: !129)
!895 = !DILocalVariable(name: "key", scope: !896, file: !3, line: 283, type: !128)
!896 = distinct !DILexicalBlock(scope: !897, file: !3, line: 282, column: 46)
!897 = distinct !DILexicalBlock(scope: !898, file: !3, line: 282, column: 21)
!898 = distinct !DILexicalBlock(scope: !899, file: !3, line: 281, column: 28)
!899 = distinct !DILexicalBlock(scope: !900, file: !3, line: 281, column: 17)
!900 = distinct !DILexicalBlock(scope: !901, file: !3, line: 277, column: 48)
!901 = distinct !DILexicalBlock(scope: !902, file: !3, line: 277, column: 13)
!902 = distinct !DILexicalBlock(scope: !903, file: !3, line: 273, column: 21)
!903 = distinct !DILexicalBlock(scope: !869, file: !3, line: 273, column: 9)
!904 = !DILocalVariable(name: "key", scope: !905, file: !3, line: 287, type: !128)
!905 = distinct !DILexicalBlock(scope: !897, file: !3, line: 286, column: 24)
!906 = !DILocalVariable(name: "__r2l12", scope: !907, file: !3, line: 295, type: !34)
!907 = distinct !DILexicalBlock(scope: !900, file: !3, line: 295, column: 14)
!908 = !DILocalVariable(name: "__r2l13", scope: !907, file: !3, line: 295, type: !33)
!909 = !DILocalVariable(name: "__r2l14", scope: !907, file: !3, line: 295, type: !9)
!910 = !DILocalVariable(name: "__r2l15", scope: !911, file: !3, line: 347, type: !9)
!911 = distinct !DILexicalBlock(scope: !912, file: !3, line: 347, column: 18)
!912 = distinct !DILexicalBlock(scope: !913, file: !3, line: 345, column: 77)
!913 = distinct !DILexicalBlock(scope: !914, file: !3, line: 345, column: 17)
!914 = distinct !DILexicalBlock(scope: !915, file: !3, line: 335, column: 41)
!915 = distinct !DILexicalBlock(scope: !916, file: !3, line: 335, column: 13)
!916 = distinct !DILexicalBlock(scope: !917, file: !3, line: 334, column: 21)
!917 = distinct !DILexicalBlock(scope: !869, file: !3, line: 334, column: 9)
!918 = !DILocalVariable(name: "__r2l16", scope: !919, file: !3, line: 354, type: !34)
!919 = distinct !DILexicalBlock(scope: !920, file: !3, line: 354, column: 14)
!920 = distinct !DILexicalBlock(scope: !921, file: !3, line: 350, column: 32)
!921 = distinct !DILexicalBlock(scope: !916, file: !3, line: 350, column: 13)
!922 = !DILocalVariable(name: "__r2l17", scope: !919, file: !3, line: 354, type: !34)
!923 = !DILocalVariable(name: "__r2l18", scope: !919, file: !3, line: 354, type: !34)
!924 = !DILocalVariable(name: "__r2l19", scope: !919, file: !3, line: 354, type: !34)
!925 = !DILocalVariable(name: "__r2l20", scope: !919, file: !3, line: 354, type: !511)
!926 = !DILocalVariable(name: "__r2l21", scope: !927, file: !3, line: 355, type: !34)
!927 = distinct !DILexicalBlock(scope: !920, file: !3, line: 355, column: 14)
!928 = !DILocalVariable(name: "__r2l22", scope: !927, file: !3, line: 355, type: !34)
!929 = !DILocalVariable(name: "__r2l23", scope: !927, file: !3, line: 355, type: !34)
!930 = !DILocalVariable(name: "__r2l24", scope: !927, file: !3, line: 355, type: !34)
!931 = !DILocalVariable(name: "__r2l25", scope: !927, file: !3, line: 355, type: !511)
!932 = distinct !DIAssignID()
!933 = !DILocation(line: 0, scope: !869)
!934 = distinct !DIAssignID()
!935 = !DILocation(line: 266, column: 5, scope: !869)
!936 = !DILocation(line: 267, column: 5, scope: !869)
!937 = !DILocation(line: 273, column: 15, scope: !903, atomGroup: 1, atomRank: 1)
!938 = !DILocation(line: 274, column: 44, scope: !902)
!939 = !DILocation(line: 274, column: 50, scope: !902)
!940 = !DILocation(line: 274, column: 33, scope: !902)
!941 = !DILocation(line: 274, column: 9, scope: !902)
!942 = !DILocation(line: 275, column: 9, scope: !902)
!943 = !DILocation(line: 276, column: 16, scope: !902)
!944 = !DILocation(line: 276, column: 37, scope: !902)
!945 = !DILocation(line: 276, column: 37, scope: !902, atomGroup: 2, atomRank: 2)
!946 = !DILocation(line: 277, column: 18, scope: !901, atomGroup: 3, atomRank: 2)
!947 = !DILocation(line: 277, column: 23, scope: !901, atomGroup: 3, atomRank: 1)
!948 = !DILocation(line: 277, column: 32, scope: !901)
!949 = !DILocation(line: 277, column: 42, scope: !901, atomGroup: 4, atomRank: 2)
!950 = !DILocation(line: 277, column: 23, scope: !901, atomGroup: 4, atomRank: 1)
!951 = !DILocation(line: 277, column: 26, scope: !901)
!952 = !DILocation(line: 279, column: 82, scope: !900, atomGroup: 6, atomRank: 2)
!953 = !DILocation(line: 280, column: 28, scope: !900)
!954 = !DILocation(line: 280, column: 28, scope: !900, atomGroup: 7, atomRank: 3)
!955 = !DILocation(line: 281, column: 23, scope: !899, atomGroup: 8, atomRank: 2)
!956 = !DILocation(line: 281, column: 23, scope: !899, atomGroup: 8, atomRank: 1)
!957 = !DILocation(line: 282, column: 34, scope: !897)
!958 = !DILocation(line: 282, column: 40, scope: !897)
!959 = !DILocation(line: 282, column: 21, scope: !897, atomGroup: 9, atomRank: 2)
!960 = !DILocation(line: 0, scope: !897)
!961 = !DILocation(line: 291, column: 17, scope: !898)
!962 = !DILocation(line: 292, column: 17, scope: !898)
!963 = !DILocation(line: 293, column: 29, scope: !898)
!964 = !DILocation(line: 293, column: 29, scope: !898, atomGroup: 14, atomRank: 2)
!965 = !DILocation(line: 294, column: 13, scope: !898)
!966 = !DILocation(line: 0, scope: !900)
!967 = !DILocation(line: 0, scope: !907)
!968 = !DILocation(line: 295, column: 89, scope: !907)
!969 = !DILocation(line: 295, column: 110, scope: !907)
!970 = !DILocation(line: 295, column: 117, scope: !907)
!971 = !DILocation(line: 295, column: 71, scope: !907, atomGroup: 16, atomRank: 2)
!972 = !DILocation(line: 295, column: 155, scope: !907)
!973 = !DILocation(line: 296, column: 9, scope: !900)
!974 = !DILocation(line: 300, column: 17, scope: !975, atomGroup: 20, atomRank: 2)
!975 = distinct !DILexicalBlock(scope: !976, file: !3, line: 298, column: 21)
!976 = distinct !DILexicalBlock(scope: !869, file: !3, line: 298, column: 9)
!977 = !DILocation(line: 300, column: 9, scope: !975, atomGroup: 20, atomRank: 1)
!978 = !DILocation(line: 302, column: 13, scope: !979)
!979 = distinct !DILexicalBlock(scope: !975, file: !3, line: 300, column: 37)
!980 = !DILocation(line: 303, column: 13, scope: !979)
!981 = !DILocation(line: 304, column: 13, scope: !979, atomGroup: 21, atomRank: 1)
!982 = !DILocation(line: 306, column: 13, scope: !979)
!983 = !DILocation(line: 307, column: 13, scope: !979)
!984 = !DILocation(line: 308, column: 13, scope: !979)
!985 = !DILocation(line: 317, column: 9, scope: !975)
!986 = !DILocation(line: 319, column: 13, scope: !987)
!987 = distinct !DILexicalBlock(scope: !988, file: !3, line: 318, column: 19)
!988 = distinct !DILexicalBlock(scope: !975, file: !3, line: 318, column: 13)
!989 = !DILocation(line: 320, column: 9, scope: !987)
!990 = !DILocation(line: 312, column: 17, scope: !991)
!991 = distinct !DILexicalBlock(scope: !979, file: !3, line: 312, column: 17)
!992 = !DILocation(line: 312, column: 17, scope: !991, atomGroup: 24, atomRank: 2)
!993 = !DILocation(line: 312, column: 17, scope: !991, atomGroup: 24, atomRank: 1)
!994 = !DILocation(line: 313, column: 17, scope: !995)
!995 = distinct !DILexicalBlock(scope: !991, file: !3, line: 312, column: 42)
!996 = !DILocation(line: 313, column: 30, scope: !995, atomGroup: 25, atomRank: 1)
!997 = !DILocation(line: 314, column: 13, scope: !995)
!998 = !DILocation(line: 321, column: 13, scope: !999)
!999 = distinct !DILexicalBlock(scope: !988, file: !3, line: 320, column: 16)
!1000 = !DILocation(line: 323, column: 9, scope: !975)
!1001 = !DILocation(line: 324, column: 9, scope: !975)
!1002 = !DILocation(line: 325, column: 9, scope: !975)
!1003 = !DILocation(line: 326, column: 9, scope: !975)
!1004 = !DILocation(line: 327, column: 9, scope: !975)
!1005 = !DILocation(line: 328, column: 9, scope: !975)
!1006 = !DILocation(line: 329, column: 9, scope: !975)
!1007 = !DILocation(line: 330, column: 9, scope: !975)
!1008 = !DILocation(line: 331, column: 9, scope: !975)
!1009 = !DILocation(line: 332, column: 9, scope: !975)
!1010 = !DILocation(line: 334, column: 15, scope: !917, atomGroup: 28, atomRank: 1)
!1011 = !DILocation(line: 335, column: 13, scope: !915)
!1012 = !DILocation(line: 335, column: 32, scope: !915, atomGroup: 29, atomRank: 2)
!1013 = !DILocation(line: 335, column: 32, scope: !915, atomGroup: 29, atomRank: 1)
!1014 = !DILocation(line: 336, column: 17, scope: !1015)
!1015 = distinct !DILexicalBlock(scope: !914, file: !3, line: 336, column: 17)
!1016 = !DILocation(line: 336, column: 17, scope: !1015, atomGroup: 30, atomRank: 2)
!1017 = !DILocation(line: 336, column: 17, scope: !1015, atomGroup: 30, atomRank: 1)
!1018 = !DILocation(line: 337, column: 17, scope: !1019)
!1019 = distinct !DILexicalBlock(scope: !1015, file: !3, line: 336, column: 46)
!1020 = !DILocation(line: 338, column: 13, scope: !1019)
!1021 = !DILocation(line: 339, column: 17, scope: !1022)
!1022 = distinct !DILexicalBlock(scope: !914, file: !3, line: 339, column: 17)
!1023 = !DILocation(line: 339, column: 17, scope: !1022, atomGroup: 31, atomRank: 2)
!1024 = !DILocation(line: 339, column: 40, scope: !1022, atomGroup: 31, atomRank: 1)
!1025 = !DILocation(line: 339, column: 43, scope: !1022)
!1026 = !DILocation(line: 339, column: 43, scope: !1022, atomGroup: 32, atomRank: 2)
!1027 = !DILocation(line: 339, column: 40, scope: !1022, atomGroup: 32, atomRank: 1)
!1028 = !DILocation(line: 340, column: 17, scope: !1029)
!1029 = distinct !DILexicalBlock(scope: !1022, file: !3, line: 339, column: 72)
!1030 = !DILocation(line: 341, column: 13, scope: !1029)
!1031 = !DILocation(line: 342, column: 17, scope: !1032)
!1032 = distinct !DILexicalBlock(scope: !914, file: !3, line: 342, column: 17)
!1033 = !DILocation(line: 342, column: 43, scope: !1032, atomGroup: 33, atomRank: 2)
!1034 = !DILocation(line: 342, column: 43, scope: !1032, atomGroup: 33, atomRank: 1)
!1035 = !DILocation(line: 343, column: 17, scope: !1036)
!1036 = distinct !DILexicalBlock(scope: !1032, file: !3, line: 342, column: 52)
!1037 = !DILocation(line: 344, column: 13, scope: !1036)
!1038 = !DILocation(line: 345, column: 18, scope: !913)
!1039 = !DILocation(line: 345, column: 18, scope: !913, atomGroup: 34, atomRank: 2)
!1040 = !DILocation(line: 345, column: 46, scope: !913, atomGroup: 34, atomRank: 1)
!1041 = !DILocation(line: 345, column: 49, scope: !913)
!1042 = !DILocation(line: 345, column: 49, scope: !913, atomGroup: 35, atomRank: 2)
!1043 = !DILocation(line: 345, column: 46, scope: !913, atomGroup: 35, atomRank: 1)
!1044 = !DILocation(line: 346, column: 17, scope: !912)
!1045 = !DILocation(line: 347, column: 55, scope: !911)
!1046 = !DILocation(line: 347, column: 43, scope: !911, atomGroup: 36, atomRank: 2)
!1047 = !DILocation(line: 0, scope: !911)
!1048 = !DILocation(line: 347, column: 80, scope: !911)
!1049 = !DILocation(line: 348, column: 13, scope: !912)
!1050 = !DILocation(line: 350, column: 13, scope: !921)
!1051 = !DILocation(line: 350, column: 26, scope: !921, atomGroup: 37, atomRank: 2)
!1052 = !DILocation(line: 350, column: 26, scope: !921, atomGroup: 37, atomRank: 1)
!1053 = !DILocation(line: 351, column: 28, scope: !1054)
!1054 = distinct !DILexicalBlock(scope: !920, file: !3, line: 351, column: 17)
!1055 = !DILocation(line: 351, column: 33, scope: !1054, atomGroup: 38, atomRank: 2)
!1056 = !DILocation(line: 351, column: 33, scope: !1054, atomGroup: 38, atomRank: 1)
!1057 = !DILocation(line: 352, column: 17, scope: !1058)
!1058 = distinct !DILexicalBlock(scope: !1054, file: !3, line: 351, column: 39)
!1059 = !DILocation(line: 353, column: 13, scope: !1058)
!1060 = !DILocation(line: 0, scope: !919)
!1061 = !DILocation(line: 354, column: 196, scope: !919)
!1062 = !DILocation(line: 354, column: 223, scope: !919)
!1063 = !DILocation(line: 0, scope: !927)
!1064 = !DILocation(line: 355, column: 196, scope: !927)
!1065 = !DILocation(line: 355, column: 223, scope: !927)
!1066 = !DILocation(line: 356, column: 13, scope: !920)
!1067 = !DILocation(line: 357, column: 9, scope: !920)
!1068 = !DILocation(line: 360, column: 9, scope: !1069)
!1069 = distinct !DILexicalBlock(scope: !1070, file: !3, line: 359, column: 21)
!1070 = distinct !DILexicalBlock(scope: !869, file: !3, line: 359, column: 9)
!1071 = !DILocation(line: 361, column: 5, scope: !1069)
!1072 = !DILocation(line: 362, column: 1, scope: !869)
!1073 = !DILocation(line: 362, column: 1, scope: !869, atomGroup: 50, atomRank: 1)
!1074 = !DISubprogram(name: "BtlChar_GetObj", scope: !11, file: !11, line: 141, type: !1075, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1075 = !DISubroutineType(types: !1076)
!1076 = !{!1077, !9}
!1077 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1078, size: 64)
!1078 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlActHObj", file: !11, line: 111, baseType: !1079)
!1079 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlActHObj", file: !11, line: 108, size: 23072, elements: !1080)
!1080 = !{!1081, !1085}
!1081 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !1079, file: !11, line: 109, baseType: !1082, size: 23040)
!1082 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 23040, elements: !1083)
!1083 = !{!1084}
!1084 = !DISubrange(count: 2880)
!1085 = !DIDerivedType(tag: DW_TAG_member, name: "anim", scope: !1079, file: !11, line: 110, baseType: !874, size: 32, offset: 23040)
!1086 = !DISubprogram(name: "Quat_Unpack", scope: !246, file: !246, line: 45, type: !1087, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1087 = !DISubroutineType(types: !1088)
!1088 = !{null, !1089, !129}
!1089 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !883, size: 64)
!1090 = !DISubprogram(name: "Quat_ToEuler", scope: !246, file: !246, line: 49, type: !1091, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1091 = !DISubroutineType(types: !1092)
!1092 = !{null, !511, !1089}
!1093 = !DISubprogram(name: "BtlUtil_WrapAngle", scope: !11, file: !11, line: 135, type: !1094, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1094 = !DISubroutineType(types: !1095)
!1095 = !{!33, !33}
!1096 = !DISubprogram(name: "BtlMove_SetHeading", scope: !11, file: !11, line: 191, type: !851, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1097 = !DISubprogram(name: "BtlChar_Get", scope: !11, file: !11, line: 139, type: !1098, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1098 = !DISubroutineType(types: !1099)
!1099 = !{!9, !6}
!1100 = !DISubprogram(name: "BtlOpp_GetPlayer", scope: !11, file: !11, line: 212, type: !483, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1101 = !DISubprogram(name: "BtlCharApi_ShakeCamsNear", scope: !11, file: !11, line: 159, type: !1102, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1102 = !DISubroutineType(types: !1103)
!1103 = !{null, !511, !33, !33, !33, !33}
!1104 = !DISubprogram(name: "BtlCharApi_RumbleNear", scope: !11, file: !11, line: 160, type: !1102, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1105 = distinct !DISubprogram(name: "BtlAct_DragDown", scope: !3, file: !3, line: 369, type: !4, scopeLine: 369, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !111, retainedNodes: !1106, keyInstructions: true)
!1106 = !{!1107, !1108, !1109, !1110, !1111}
!1107 = !DILocalVariable(name: "chr", arg: 1, scope: !1105, file: !3, line: 369, type: !9)
!1108 = !DILocalVariable(name: "phase", arg: 2, scope: !1105, file: !3, line: 369, type: !6)
!1109 = !DILocalVariable(name: "lean", scope: !1105, file: !3, line: 370, type: !33)
!1110 = !DILocalVariable(name: "speed", scope: !1105, file: !3, line: 371, type: !33)
!1111 = !DILocalVariable(name: "dropped", scope: !1112, file: !3, line: 418, type: !6)
!1112 = distinct !DILexicalBlock(scope: !1113, file: !3, line: 417, column: 66)
!1113 = distinct !DILexicalBlock(scope: !1114, file: !3, line: 417, column: 13)
!1114 = distinct !DILexicalBlock(scope: !1115, file: !3, line: 416, column: 21)
!1115 = distinct !DILexicalBlock(scope: !1105, file: !3, line: 416, column: 9)
!1116 = !DILocation(line: 0, scope: !1105)
!1117 = !DILocation(line: 373, column: 15, scope: !1118, atomGroup: 1, atomRank: 1)
!1118 = distinct !DILexicalBlock(scope: !1105, file: !3, line: 373, column: 9)
!1119 = !DILocation(line: 374, column: 9, scope: !1120)
!1120 = distinct !DILexicalBlock(scope: !1118, file: !3, line: 373, column: 21)
!1121 = !DILocation(line: 375, column: 40, scope: !1120)
!1122 = !DILocation(line: 375, column: 48, scope: !1120)
!1123 = !DILocation(line: 375, column: 35, scope: !1120)
!1124 = !DILocation(line: 375, column: 9, scope: !1120)
!1125 = !DILocation(line: 377, column: 15, scope: !1126, atomGroup: 2, atomRank: 1)
!1126 = distinct !DILexicalBlock(scope: !1105, file: !3, line: 377, column: 9)
!1127 = !DILocation(line: 380, column: 17, scope: !1128, atomGroup: 5, atomRank: 2)
!1128 = distinct !DILexicalBlock(scope: !1126, file: !3, line: 377, column: 21)
!1129 = !DILocation(line: 380, column: 9, scope: !1128, atomGroup: 5, atomRank: 1)
!1130 = !DILocation(line: 382, column: 13, scope: !1131)
!1131 = distinct !DILexicalBlock(scope: !1128, file: !3, line: 380, column: 37)
!1132 = !DILocation(line: 385, column: 13, scope: !1131)
!1133 = !DILocation(line: 386, column: 13, scope: !1131, atomGroup: 8, atomRank: 1)
!1134 = !DILocation(line: 388, column: 13, scope: !1131)
!1135 = !DILocation(line: 390, column: 36, scope: !1131)
!1136 = !DILocation(line: 390, column: 34, scope: !1131, atomGroup: 10, atomRank: 2)
!1137 = !DILocation(line: 391, column: 13, scope: !1131)
!1138 = !DILocation(line: 411, column: 36, scope: !1128)
!1139 = !DILocation(line: 392, column: 13, scope: !1131, atomGroup: 11, atomRank: 1)
!1140 = !DILocation(line: 394, column: 17, scope: !1141)
!1141 = distinct !DILexicalBlock(scope: !1131, file: !3, line: 394, column: 17)
!1142 = !DILocation(line: 394, column: 17, scope: !1141, atomGroup: 12, atomRank: 2)
!1143 = !DILocation(line: 394, column: 17, scope: !1141, atomGroup: 12, atomRank: 1)
!1144 = !DILocation(line: 395, column: 17, scope: !1145)
!1145 = distinct !DILexicalBlock(scope: !1141, file: !3, line: 394, column: 42)
!1146 = !DILocation(line: 396, column: 13, scope: !1145)
!1147 = !DILocation(line: 398, column: 17, scope: !1148)
!1148 = distinct !DILexicalBlock(scope: !1131, file: !3, line: 398, column: 17)
!1149 = !DILocation(line: 398, column: 42, scope: !1148, atomGroup: 14, atomRank: 2)
!1150 = !DILocation(line: 398, column: 42, scope: !1148, atomGroup: 14, atomRank: 1)
!1151 = !DILocation(line: 399, column: 25, scope: !1152, atomGroup: 15, atomRank: 2)
!1152 = distinct !DILexicalBlock(scope: !1148, file: !3, line: 398, column: 59)
!1153 = !DILocation(line: 400, column: 13, scope: !1152)
!1154 = !DILocation(line: 0, scope: !1131)
!1155 = !DILocation(line: 401, column: 13, scope: !1131)
!1156 = !DILocation(line: 402, column: 13, scope: !1131, atomGroup: 16, atomRank: 1)
!1157 = !DILocation(line: 0, scope: !1128)
!1158 = !DILocation(line: 404, column: 9, scope: !1128)
!1159 = !DILocation(line: 405, column: 9, scope: !1128)
!1160 = !DILocation(line: 406, column: 9, scope: !1128)
!1161 = !DILocation(line: 407, column: 9, scope: !1128)
!1162 = !DILocation(line: 408, column: 9, scope: !1128)
!1163 = !DILocation(line: 409, column: 9, scope: !1128)
!1164 = !DILocation(line: 410, column: 9, scope: !1128)
!1165 = !DILocation(line: 411, column: 9, scope: !1128)
!1166 = !DILocation(line: 412, column: 13, scope: !1167)
!1167 = distinct !DILexicalBlock(scope: !1128, file: !3, line: 412, column: 13)
!1168 = !DILocation(line: 412, column: 13, scope: !1167, atomGroup: 17, atomRank: 2)
!1169 = !DILocation(line: 412, column: 13, scope: !1167, atomGroup: 17, atomRank: 1)
!1170 = !DILocation(line: 413, column: 13, scope: !1171)
!1171 = distinct !DILexicalBlock(scope: !1167, file: !3, line: 412, column: 38)
!1172 = !DILocation(line: 414, column: 9, scope: !1171)
!1173 = !DILocation(line: 417, column: 13, scope: !1113)
!1174 = !DILocation(line: 417, column: 32, scope: !1113, atomGroup: 19, atomRank: 2)
!1175 = !DILocation(line: 417, column: 41, scope: !1113, atomGroup: 19, atomRank: 1)
!1176 = !DILocation(line: 417, column: 49, scope: !1113)
!1177 = !DILocation(line: 417, column: 61, scope: !1113, atomGroup: 20, atomRank: 2)
!1178 = !DILocation(line: 417, column: 41, scope: !1113, atomGroup: 20, atomRank: 1)
!1179 = !DILocation(line: 418, column: 27, scope: !1112)
!1180 = !DILocation(line: 418, column: 53, scope: !1112, atomGroup: 21, atomRank: 3)
!1181 = !DILocation(line: 0, scope: !1112)
!1182 = !DILocation(line: 420, column: 17, scope: !1183, atomGroup: 22, atomRank: 1)
!1183 = distinct !DILexicalBlock(scope: !1112, file: !3, line: 420, column: 17)
!1184 = !DILocation(line: 421, column: 17, scope: !1185)
!1185 = distinct !DILexicalBlock(scope: !1183, file: !3, line: 420, column: 26)
!1186 = !DILocation(line: 422, column: 17, scope: !1185)
!1187 = !DILocation(line: 423, column: 13, scope: !1185)
!1188 = !DILocation(line: 426, column: 1, scope: !1105, atomGroup: 23, atomRank: 1)
!1189 = !DISubprogram(name: "BtlMoveParam_GetSpeed", scope: !11, file: !11, line: 242, type: !1190, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1190 = !DISubroutineType(types: !1191)
!1191 = !{!33, !9, !6}
!1192 = !DISubprogram(name: "ChrCam_IsCutActive", scope: !11, file: !11, line: 165, type: !483, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1193 = !DISubprogram(name: "ChrCam_EndCut", scope: !11, file: !11, line: 164, type: !559, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1194 = distinct !DISubprogram(name: "BtlAct_DraggedDown", scope: !3, file: !3, line: 434, type: !4, scopeLine: 434, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !111, retainedNodes: !1195, keyInstructions: true)
!1195 = !{!1196, !1197, !1198, !1200, !1201, !1202, !1203, !1204, !1205, !1206, !1207, !1208, !1214, !1215, !1216, !1217, !1218, !1220, !1221, !1222, !1223}
!1196 = !DILocalVariable(name: "chr", arg: 1, scope: !1194, file: !3, line: 434, type: !9)
!1197 = !DILocalVariable(name: "phase", arg: 2, scope: !1194, file: !3, line: 434, type: !6)
!1198 = !DILocalVariable(name: "pose", scope: !1194, file: !3, line: 435, type: !1199)
!1199 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !516, size: 32)
!1200 = !DILocalVariable(name: "pos", scope: !1194, file: !3, line: 436, type: !245)
!1201 = !DILocalVariable(name: "node0", scope: !1194, file: !3, line: 437, type: !245)
!1202 = !DILocalVariable(name: "node16", scope: !1194, file: !3, line: 438, type: !245)
!1203 = !DILocalVariable(name: "offset", scope: !1194, file: !3, line: 439, type: !245)
!1204 = !DILocalVariable(name: "target", scope: !1194, file: !3, line: 440, type: !245)
!1205 = !DILocalVariable(name: "move", scope: !1194, file: !3, line: 441, type: !245)
!1206 = !DILocalVariable(name: "air", scope: !1194, file: !3, line: 442, type: !6)
!1207 = !DILocalVariable(name: "startAir", scope: !1194, file: !3, line: 443, type: !6)
!1208 = !DILocalVariable(name: "__r2l26", scope: !1209, file: !3, line: 490, type: !34)
!1209 = distinct !DILexicalBlock(scope: !1210, file: !3, line: 490, column: 14)
!1210 = distinct !DILexicalBlock(scope: !1211, file: !3, line: 487, column: 72)
!1211 = distinct !DILexicalBlock(scope: !1212, file: !3, line: 487, column: 13)
!1212 = distinct !DILexicalBlock(scope: !1213, file: !3, line: 486, column: 21)
!1213 = distinct !DILexicalBlock(scope: !1194, file: !3, line: 486, column: 9)
!1214 = !DILocalVariable(name: "__r2l27", scope: !1209, file: !3, line: 490, type: !34)
!1215 = !DILocalVariable(name: "__r2l28", scope: !1209, file: !3, line: 490, type: !34)
!1216 = !DILocalVariable(name: "__r2l29", scope: !1209, file: !3, line: 490, type: !34)
!1217 = !DILocalVariable(name: "__r2l30", scope: !1209, file: !3, line: 490, type: !511)
!1218 = !DILocalVariable(name: "__r2l31", scope: !1219, file: !3, line: 491, type: !34)
!1219 = distinct !DILexicalBlock(scope: !1210, file: !3, line: 491, column: 14)
!1220 = !DILocalVariable(name: "__r2l32", scope: !1219, file: !3, line: 491, type: !34)
!1221 = !DILocalVariable(name: "__r2l33", scope: !1219, file: !3, line: 491, type: !34)
!1222 = !DILocalVariable(name: "__r2l34", scope: !1219, file: !3, line: 491, type: !34)
!1223 = !DILocalVariable(name: "__r2l35", scope: !1219, file: !3, line: 491, type: !511)
!1224 = distinct !DIAssignID()
!1225 = !DILocation(line: 0, scope: !1194)
!1226 = distinct !DIAssignID()
!1227 = distinct !DIAssignID()
!1228 = distinct !DIAssignID()
!1229 = distinct !DIAssignID()
!1230 = distinct !DIAssignID()
!1231 = !DILocation(line: 435, column: 41, scope: !1194, atomGroup: 1, atomRank: 3)
!1232 = !DILocation(line: 435, column: 41, scope: !1194, atomGroup: 1, atomRank: 2)
!1233 = !DILocation(line: 436, column: 5, scope: !1194)
!1234 = !DILocation(line: 437, column: 5, scope: !1194)
!1235 = !DILocation(line: 438, column: 5, scope: !1194)
!1236 = !DILocation(line: 439, column: 5, scope: !1194)
!1237 = !DILocation(line: 440, column: 5, scope: !1194)
!1238 = !DILocation(line: 441, column: 5, scope: !1194)
!1239 = !DILocation(line: 445, column: 15, scope: !1240, atomGroup: 2, atomRank: 1)
!1240 = distinct !DILexicalBlock(scope: !1194, file: !3, line: 445, column: 9)
!1241 = !DILocation(line: 446, column: 20, scope: !1242, atomGroup: 3, atomRank: 2)
!1242 = distinct !DILexicalBlock(scope: !1240, file: !3, line: 445, column: 21)
!1243 = !DILocation(line: 447, column: 13, scope: !1244)
!1244 = distinct !DILexicalBlock(scope: !1242, file: !3, line: 447, column: 13)
!1245 = !DILocation(line: 447, column: 33, scope: !1244, atomGroup: 4, atomRank: 2)
!1246 = !DILocation(line: 447, column: 33, scope: !1244, atomGroup: 4, atomRank: 1)
!1247 = !DILocation(line: 449, column: 19, scope: !1248)
!1248 = distinct !DILexicalBlock(scope: !1249, file: !3, line: 449, column: 17)
!1249 = distinct !DILexicalBlock(scope: !1244, file: !3, line: 447, column: 42)
!1250 = !DILocation(line: 449, column: 40, scope: !1248)
!1251 = !DILocation(line: 449, column: 46, scope: !1248, atomGroup: 6, atomRank: 2)
!1252 = !DILocation(line: 449, column: 17, scope: !1248, atomGroup: 6, atomRank: 1)
!1253 = !DILocation(line: 453, column: 27, scope: !1242)
!1254 = !DILocation(line: 453, column: 9, scope: !1242)
!1255 = !DILocation(line: 454, column: 15, scope: !1242)
!1256 = !DILocation(line: 454, column: 21, scope: !1242, atomGroup: 8, atomRank: 1)
!1257 = !DILocation(line: 455, column: 15, scope: !1242)
!1258 = !DILocation(line: 455, column: 21, scope: !1242, atomGroup: 9, atomRank: 1)
!1259 = !DILocation(line: 457, column: 15, scope: !1260, atomGroup: 10, atomRank: 1)
!1260 = distinct !DILexicalBlock(scope: !1194, file: !3, line: 457, column: 9)
!1261 = !DILocation(line: 458, column: 15, scope: !1262, atomGroup: 11, atomRank: 2)
!1262 = distinct !DILexicalBlock(scope: !1260, file: !3, line: 457, column: 21)
!1263 = !DILocation(line: 459, column: 9, scope: !1262)
!1264 = !DILocation(line: 460, column: 9, scope: !1262)
!1265 = !DILocation(line: 461, column: 9, scope: !1262)
!1266 = !DILocation(line: 462, column: 13, scope: !1267)
!1267 = distinct !DILexicalBlock(scope: !1262, file: !3, line: 462, column: 13)
!1268 = !DILocation(line: 462, column: 39, scope: !1267, atomGroup: 12, atomRank: 2)
!1269 = !DILocation(line: 462, column: 47, scope: !1267, atomGroup: 12, atomRank: 1)
!1270 = !DILocation(line: 462, column: 55, scope: !1267)
!1271 = !DILocation(line: 462, column: 67, scope: !1267, atomGroup: 13, atomRank: 2)
!1272 = !DILocation(line: 462, column: 47, scope: !1267, atomGroup: 13, atomRank: 1)
!1273 = !DILocation(line: 463, column: 13, scope: !1274)
!1274 = distinct !DILexicalBlock(scope: !1267, file: !3, line: 462, column: 73)
!1275 = !DILocation(line: 464, column: 13, scope: !1274)
!1276 = !DILocation(line: 465, column: 13, scope: !1274)
!1277 = !DILocation(line: 466, column: 22, scope: !1274)
!1278 = !DILocation(line: 466, column: 44, scope: !1274)
!1279 = !DILocation(line: 466, column: 17, scope: !1274)
!1280 = !DILocation(line: 466, column: 19, scope: !1274)
!1281 = !DILocation(line: 466, column: 19, scope: !1274, atomGroup: 14, atomRank: 2)
!1282 = !DILocation(line: 466, column: 19, scope: !1274, atomGroup: 14, atomRank: 1)
!1283 = distinct !DIAssignID()
!1284 = !DILocation(line: 467, column: 40, scope: !1274)
!1285 = !DILocation(line: 467, column: 13, scope: !1274)
!1286 = !DILocation(line: 468, column: 40, scope: !1274)
!1287 = !DILocation(line: 468, column: 13, scope: !1274)
!1288 = !DILocation(line: 469, column: 13, scope: !1274)
!1289 = !DILocation(line: 470, column: 13, scope: !1274)
!1290 = !DILocation(line: 471, column: 13, scope: !1274)
!1291 = !DILocation(line: 472, column: 9, scope: !1274)
!1292 = !DILocation(line: 473, column: 9, scope: !1262)
!1293 = !DILocation(line: 474, column: 9, scope: !1262)
!1294 = !DILocation(line: 475, column: 9, scope: !1262)
!1295 = !DILocation(line: 476, column: 9, scope: !1262)
!1296 = !DILocation(line: 477, column: 9, scope: !1262)
!1297 = !DILocation(line: 478, column: 9, scope: !1262)
!1298 = !DILocation(line: 479, column: 9, scope: !1262)
!1299 = !DILocation(line: 480, column: 9, scope: !1262)
!1300 = !DILocation(line: 481, column: 9, scope: !1262)
!1301 = !DILocation(line: 482, column: 9, scope: !1262)
!1302 = !DILocation(line: 483, column: 9, scope: !1262)
!1303 = !DILocation(line: 484, column: 31, scope: !1262)
!1304 = !DILocation(line: 484, column: 9, scope: !1262)
!1305 = !DILocation(line: 486, column: 15, scope: !1213, atomGroup: 15, atomRank: 1)
!1306 = !DILocation(line: 487, column: 13, scope: !1211)
!1307 = !DILocation(line: 487, column: 13, scope: !1211, atomGroup: 16, atomRank: 2)
!1308 = !DILocation(line: 487, column: 41, scope: !1211, atomGroup: 16, atomRank: 1)
!1309 = !DILocation(line: 487, column: 44, scope: !1211)
!1310 = !DILocation(line: 487, column: 44, scope: !1211, atomGroup: 17, atomRank: 2)
!1311 = !DILocation(line: 487, column: 41, scope: !1211, atomGroup: 17, atomRank: 1)
!1312 = !DILocation(line: 488, column: 13, scope: !1210)
!1313 = !DILocation(line: 489, column: 13, scope: !1210)
!1314 = !DILocation(line: 0, scope: !1209)
!1315 = !DILocation(line: 490, column: 196, scope: !1209)
!1316 = !DILocation(line: 490, column: 223, scope: !1209)
!1317 = !DILocation(line: 0, scope: !1219)
!1318 = !DILocation(line: 491, column: 196, scope: !1219)
!1319 = !DILocation(line: 491, column: 223, scope: !1219)
!1320 = !DILocation(line: 492, column: 9, scope: !1210)
!1321 = !DILocation(line: 493, column: 13, scope: !1322)
!1322 = distinct !DILexicalBlock(scope: !1212, file: !3, line: 493, column: 13)
!1323 = !DILocation(line: 493, column: 13, scope: !1322, atomGroup: 28, atomRank: 2)
!1324 = !DILocation(line: 493, column: 13, scope: !1322, atomGroup: 28, atomRank: 1)
!1325 = !DILocation(line: 494, column: 13, scope: !1326)
!1326 = distinct !DILexicalBlock(scope: !1322, file: !3, line: 493, column: 42)
!1327 = !DILocation(line: 495, column: 9, scope: !1326)
!1328 = !DILocation(line: 496, column: 13, scope: !1329)
!1329 = distinct !DILexicalBlock(scope: !1212, file: !3, line: 496, column: 13)
!1330 = !DILocation(line: 496, column: 13, scope: !1329, atomGroup: 29, atomRank: 2)
!1331 = !DILocation(line: 496, column: 13, scope: !1329, atomGroup: 29, atomRank: 1)
!1332 = !DILocation(line: 497, column: 17, scope: !1333)
!1333 = distinct !DILexicalBlock(scope: !1334, file: !3, line: 497, column: 17)
!1334 = distinct !DILexicalBlock(scope: !1329, file: !3, line: 496, column: 42)
!1335 = !DILocation(line: 497, column: 17, scope: !1333, atomGroup: 30, atomRank: 2)
!1336 = !DILocation(line: 0, scope: !1333)
!1337 = !DILocation(line: 503, column: 13, scope: !1338)
!1338 = distinct !DILexicalBlock(scope: !1212, file: !3, line: 503, column: 13)
!1339 = !DILocation(line: 503, column: 13, scope: !1338, atomGroup: 31, atomRank: 2)
!1340 = !DILocation(line: 503, column: 13, scope: !1338, atomGroup: 31, atomRank: 1)
!1341 = !DILocation(line: 504, column: 17, scope: !1342)
!1342 = distinct !DILexicalBlock(scope: !1343, file: !3, line: 504, column: 17)
!1343 = distinct !DILexicalBlock(scope: !1338, file: !3, line: 503, column: 37)
!1344 = !DILocation(line: 504, column: 17, scope: !1342, atomGroup: 32, atomRank: 2)
!1345 = !DILocation(line: 504, column: 17, scope: !1342, atomGroup: 32, atomRank: 1)
!1346 = !DILocation(line: 505, column: 17, scope: !1347)
!1347 = distinct !DILexicalBlock(scope: !1342, file: !3, line: 504, column: 46)
!1348 = !DILocation(line: 506, column: 13, scope: !1347)
!1349 = !DILocation(line: 507, column: 17, scope: !1350)
!1350 = distinct !DILexicalBlock(scope: !1343, file: !3, line: 507, column: 17)
!1351 = !DILocation(line: 507, column: 17, scope: !1350, atomGroup: 33, atomRank: 2)
!1352 = !DILocation(line: 507, column: 17, scope: !1350, atomGroup: 33, atomRank: 1)
!1353 = !DILocation(line: 508, column: 21, scope: !1354)
!1354 = distinct !DILexicalBlock(scope: !1355, file: !3, line: 508, column: 21)
!1355 = distinct !DILexicalBlock(scope: !1350, file: !3, line: 507, column: 46)
!1356 = !DILocation(line: 508, column: 21, scope: !1354, atomGroup: 34, atomRank: 2)
!1357 = !DILocation(line: 508, column: 21, scope: !1354, atomGroup: 34, atomRank: 1)
!1358 = !DILocation(line: 509, column: 21, scope: !1359)
!1359 = distinct !DILexicalBlock(scope: !1354, file: !3, line: 508, column: 42)
!1360 = !DILocation(line: 510, column: 17, scope: !1359)
!1361 = !DILocation(line: 511, column: 21, scope: !1362)
!1362 = distinct !DILexicalBlock(scope: !1354, file: !3, line: 510, column: 24)
!1363 = !DILocation(line: 516, column: 1, scope: !1194)
!1364 = !DILocation(line: 516, column: 1, scope: !1194, atomGroup: 35, atomRank: 1)
!1365 = !DISubprogram(name: "BtlAct_IsAirMotion", scope: !11, file: !11, line: 204, type: !4, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1366 = !DISubprogram(name: "BtlAct_GetPrev", scope: !11, file: !11, line: 201, type: !483, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1367 = !DISubprogram(name: "BtlOpp_GetTargetPos", scope: !11, file: !11, line: 216, type: !1368, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1368 = !DISubroutineType(types: !1369)
!1369 = !{null, !9, !511}
!1370 = !DISubprogram(name: "BtlOpp_GetPoseVec30", scope: !11, file: !11, line: 217, type: !1368, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1371 = !DISubprogram(name: "Vec4_Add", scope: !11, file: !11, line: 128, type: !1372, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1372 = !DISubroutineType(types: !1373)
!1373 = !{null, !511, !511, !511}
!1374 = !DISubprogram(name: "BtlOpp_GetHeight", scope: !11, file: !11, line: 215, type: !503, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1375 = !DISubprogram(name: "BtlCharApi_GetNodePos", scope: !11, file: !11, line: 236, type: !1376, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1376 = !DISubroutineType(types: !1377)
!1377 = !{null, !6, !6, !511}
!1378 = !DISubprogram(name: "Vec4_Sub", scope: !11, file: !11, line: 129, type: !1372, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1379 = !DISubprogram(name: "Vec4_Copy", scope: !11, file: !11, line: 127, type: !1380, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1380 = !DISubroutineType(types: !1381)
!1381 = !{null, !511, !511}
!1382 = !DISubprogram(name: "BtlMember_Damage", scope: !11, file: !11, line: 208, type: !1383, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1383 = !DISubroutineType(types: !1384)
!1384 = !{!6, !9, !6, !6}
!1385 = !DISubprogram(name: "BtlChar_IsDead", scope: !11, file: !11, line: 151, type: !483, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1386 = distinct !DISubprogram(name: "BtlActChange_SetFlags", scope: !3, file: !3, line: 522, type: !559, scopeLine: 522, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !111, retainedNodes: !1387, keyInstructions: true)
!1387 = !{!1388}
!1388 = !DILocalVariable(name: "chr", arg: 1, scope: !1386, file: !3, line: 522, type: !9)
!1389 = !DILocation(line: 0, scope: !1386)
!1390 = !DILocation(line: 523, column: 5, scope: !1386)
!1391 = !DILocation(line: 524, column: 5, scope: !1386)
!1392 = !DILocation(line: 525, column: 5, scope: !1386)
!1393 = !DILocation(line: 526, column: 5, scope: !1386)
!1394 = !DILocation(line: 527, column: 5, scope: !1386)
!1395 = !DILocation(line: 528, column: 5, scope: !1386)
!1396 = !DILocation(line: 529, column: 5, scope: !1386)
!1397 = !DILocation(line: 530, column: 5, scope: !1386)
!1398 = !DILocation(line: 531, column: 5, scope: !1386)
!1399 = !DILocation(line: 532, column: 5, scope: !1386)
!1400 = !DILocation(line: 533, column: 5, scope: !1386)
!1401 = !DILocation(line: 534, column: 5, scope: !1386)
!1402 = !DILocation(line: 535, column: 5, scope: !1386)
!1403 = !DILocation(line: 536, column: 10, scope: !1386)
!1404 = !DILocation(line: 536, column: 21, scope: !1386, atomGroup: 1, atomRank: 1)
!1405 = !DILocation(line: 537, column: 1, scope: !1386, atomGroup: 2, atomRank: 1)
!1406 = distinct !DISubprogram(name: "BtlActChange_PushBack", scope: !3, file: !3, line: 540, type: !559, scopeLine: 540, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !111, retainedNodes: !1407, keyInstructions: true)
!1407 = !{!1408, !1409, !1411, !1412, !1413}
!1408 = !DILocalVariable(name: "chr", arg: 1, scope: !1406, file: !3, line: 540, type: !9)
!1409 = !DILocalVariable(name: "__r2l36", scope: !1410, file: !3, line: 541, type: !34)
!1410 = distinct !DILexicalBlock(scope: !1406, file: !3, line: 541, column: 6)
!1411 = !DILocalVariable(name: "__r2l37", scope: !1410, file: !3, line: 541, type: !34)
!1412 = !DILocalVariable(name: "__r2l38", scope: !1410, file: !3, line: 541, type: !33)
!1413 = !DILocalVariable(name: "__r2l39", scope: !1410, file: !3, line: 541, type: !9)
!1414 = !DILocation(line: 0, scope: !1406)
!1415 = !DILocation(line: 0, scope: !1410)
!1416 = !DILocation(line: 541, column: 127, scope: !1410)
!1417 = !DILocation(line: 541, column: 152, scope: !1410)
!1418 = !DILocation(line: 541, column: 154, scope: !1410)
!1419 = !DILocation(line: 541, column: 109, scope: !1410, atomGroup: 3, atomRank: 2)
!1420 = !DILocation(line: 541, column: 202, scope: !1410)
!1421 = !DILocation(line: 542, column: 1, scope: !1406, atomGroup: 5, atomRank: 1)
!1422 = !DISubprogram(name: "BtlAct_PushAngle", scope: !11, file: !11, line: 205, type: !1423, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1423 = !DISubroutineType(types: !1424)
!1424 = !{null, !9, !33, !33, !33}
!1425 = distinct !DISubprogram(name: "BtlActSwitch_SaveEntryPlacement", scope: !3, file: !3, line: 549, type: !559, scopeLine: 549, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !111, retainedNodes: !1426, keyInstructions: true)
!1426 = !{!1427, !1428, !1429, !1430, !1431, !1432, !1433, !1434, !1435, !1436, !1438, !1439}
!1427 = !DILocalVariable(name: "chr", arg: 1, scope: !1425, file: !3, line: 549, type: !9)
!1428 = !DILocalVariable(name: "own", scope: !1425, file: !3, line: 550, type: !245)
!1429 = !DILocalVariable(name: "opp", scope: !1425, file: !3, line: 551, type: !245)
!1430 = !DILocalVariable(name: "pos", scope: !1425, file: !3, line: 552, type: !245)
!1431 = !DILocalVariable(name: "rot", scope: !1425, file: !3, line: 553, type: !245)
!1432 = !DILocalVariable(name: "dir", scope: !1425, file: !3, line: 554, type: !245)
!1433 = !DILocalVariable(name: "limit", scope: !1425, file: !3, line: 555, type: !33)
!1434 = !DILocalVariable(name: "t", scope: !1425, file: !3, line: 556, type: !33)
!1435 = !DILocalVariable(name: "len", scope: !1425, file: !3, line: 557, type: !33)
!1436 = !DILocalVariable(name: "__r2l40", scope: !1437, file: !3, line: 560, type: !511)
!1437 = distinct !DILexicalBlock(scope: !1425, file: !3, line: 560, column: 6)
!1438 = !DILocalVariable(name: "__r2l41", scope: !1437, file: !3, line: 560, type: !511)
!1439 = !DILocalVariable(name: "__r2l42", scope: !1437, file: !3, line: 560, type: !6)
!1440 = distinct !DIAssignID()
!1441 = !DILocation(line: 0, scope: !1425)
!1442 = distinct !DIAssignID()
!1443 = distinct !DIAssignID()
!1444 = distinct !DIAssignID()
!1445 = distinct !DIAssignID()
!1446 = !DILocation(line: 550, column: 5, scope: !1425)
!1447 = !DILocation(line: 551, column: 5, scope: !1425)
!1448 = !DILocation(line: 552, column: 5, scope: !1425)
!1449 = !DILocation(line: 553, column: 5, scope: !1425)
!1450 = !DILocation(line: 554, column: 5, scope: !1425)
!1451 = !DILocation(line: 559, column: 33, scope: !1425)
!1452 = !DILocation(line: 559, column: 5, scope: !1425)
!1453 = !DILocation(line: 0, scope: !1437)
!1454 = !DILocation(line: 560, column: 91, scope: !1437, atomGroup: 3, atomRank: 2)
!1455 = !DILocation(line: 560, column: 115, scope: !1437)
!1456 = !DILocation(line: 561, column: 13, scope: !1425, atomGroup: 4, atomRank: 2)
!1457 = !DILocation(line: 562, column: 17, scope: !1425)
!1458 = !DILocation(line: 562, column: 25, scope: !1425)
!1459 = !DILocation(line: 562, column: 19, scope: !1425, atomGroup: 5, atomRank: 2)
!1460 = !DILocation(line: 562, column: 11, scope: !1425, atomGroup: 5, atomRank: 1)
!1461 = distinct !DIAssignID()
!1462 = !DILocation(line: 563, column: 17, scope: !1425)
!1463 = !DILocation(line: 563, column: 25, scope: !1425)
!1464 = !DILocation(line: 563, column: 19, scope: !1425, atomGroup: 6, atomRank: 2)
!1465 = !DILocation(line: 563, column: 9, scope: !1425)
!1466 = !DILocation(line: 563, column: 11, scope: !1425, atomGroup: 6, atomRank: 1)
!1467 = distinct !DIAssignID()
!1468 = !DILocation(line: 564, column: 10, scope: !1425)
!1469 = !DILocation(line: 564, column: 9, scope: !1425, atomGroup: 7, atomRank: 2)
!1470 = !DILocation(line: 565, column: 32, scope: !1425)
!1471 = !DILocation(line: 565, column: 34, scope: !1425)
!1472 = !DILocation(line: 565, column: 48, scope: !1425)
!1473 = !DILocation(line: 565, column: 50, scope: !1425)
!1474 = !DILocation(line: 565, column: 42, scope: !1425)
!1475 = !DILocation(line: 565, column: 17, scope: !1425)
!1476 = !DILocation(line: 565, column: 15, scope: !1425, atomGroup: 8, atomRank: 2)
!1477 = !DILocation(line: 565, column: 9, scope: !1425)
!1478 = !DILocation(line: 565, column: 11, scope: !1425, atomGroup: 8, atomRank: 1)
!1479 = distinct !DIAssignID()
!1480 = !DILocation(line: 566, column: 9, scope: !1481)
!1481 = distinct !DILexicalBlock(scope: !1425, file: !3, line: 566, column: 9)
!1482 = !DILocation(line: 566, column: 27, scope: !1481, atomGroup: 9, atomRank: 2)
!1483 = !DILocation(line: 566, column: 27, scope: !1481, atomGroup: 9, atomRank: 1)
!1484 = !DILocation(line: 567, column: 15, scope: !1485, atomGroup: 10, atomRank: 1)
!1485 = distinct !DILexicalBlock(scope: !1481, file: !3, line: 566, column: 44)
!1486 = distinct !DIAssignID()
!1487 = !DILocation(line: 568, column: 18, scope: !1485)
!1488 = !DILocation(line: 568, column: 17, scope: !1485, atomGroup: 11, atomRank: 2)
!1489 = !DILocation(line: 568, column: 15, scope: !1485, atomGroup: 11, atomRank: 1)
!1490 = distinct !DIAssignID()
!1491 = !DILocation(line: 569, column: 17, scope: !1485, atomGroup: 12, atomRank: 2)
!1492 = !DILocation(line: 569, column: 15, scope: !1485, atomGroup: 12, atomRank: 1)
!1493 = distinct !DIAssignID()
!1494 = !DILocation(line: 570, column: 5, scope: !1485)
!1495 = !DILocation(line: 571, column: 9, scope: !1496)
!1496 = distinct !DILexicalBlock(scope: !1481, file: !3, line: 570, column: 12)
!1497 = !DILocation(line: 579, column: 25, scope: !1425)
!1498 = !DILocation(line: 573, column: 22, scope: !1425)
!1499 = !DILocation(line: 573, column: 16, scope: !1425)
!1500 = !DILocation(line: 573, column: 31, scope: !1425)
!1501 = !DILocation(line: 573, column: 25, scope: !1425, atomGroup: 13, atomRank: 2)
!1502 = !DILocation(line: 574, column: 11, scope: !1503, atomGroup: 14, atomRank: 2)
!1503 = distinct !DILexicalBlock(scope: !1425, file: !3, line: 574, column: 9)
!1504 = !DILocation(line: 574, column: 11, scope: !1503, atomGroup: 14, atomRank: 1)
!1505 = !DILocation(line: 577, column: 17, scope: !1425)
!1506 = !DILocation(line: 577, column: 25, scope: !1425)
!1507 = !DILocation(line: 577, column: 27, scope: !1425)
!1508 = !DILocation(line: 577, column: 19, scope: !1425, atomGroup: 16, atomRank: 2)
!1509 = !DILocation(line: 577, column: 11, scope: !1425, atomGroup: 16, atomRank: 1)
!1510 = distinct !DIAssignID()
!1511 = !DILocation(line: 578, column: 27, scope: !1425)
!1512 = !DILocation(line: 578, column: 19, scope: !1425, atomGroup: 17, atomRank: 2)
!1513 = !DILocation(line: 578, column: 9, scope: !1425)
!1514 = !DILocation(line: 578, column: 11, scope: !1425, atomGroup: 17, atomRank: 1)
!1515 = distinct !DIAssignID()
!1516 = !DILocation(line: 579, column: 17, scope: !1425)
!1517 = !DILocation(line: 579, column: 27, scope: !1425)
!1518 = !DILocation(line: 579, column: 19, scope: !1425, atomGroup: 18, atomRank: 2)
!1519 = !DILocation(line: 579, column: 9, scope: !1425)
!1520 = !DILocation(line: 579, column: 11, scope: !1425, atomGroup: 18, atomRank: 1)
!1521 = distinct !DIAssignID()
!1522 = !DILocation(line: 580, column: 11, scope: !1425, atomGroup: 19, atomRank: 1)
!1523 = distinct !DIAssignID()
!1524 = !DILocation(line: 581, column: 13, scope: !1425, atomGroup: 20, atomRank: 2)
!1525 = !DILocation(line: 581, column: 9, scope: !1425)
!1526 = !DILocation(line: 581, column: 11, scope: !1425, atomGroup: 20, atomRank: 1)
!1527 = distinct !DIAssignID()
!1528 = !DILocation(line: 582, column: 9, scope: !1425)
!1529 = !DILocation(line: 582, column: 11, scope: !1425, atomGroup: 21, atomRank: 1)
!1530 = distinct !DIAssignID()
!1531 = !DILocation(line: 583, column: 9, scope: !1425)
!1532 = !DILocation(line: 583, column: 63, scope: !1425)
!1533 = !DILocation(line: 583, column: 37, scope: !1425)
!1534 = !DILocation(line: 583, column: 35, scope: !1425, atomGroup: 22, atomRank: 2)
!1535 = !DILocation(line: 584, column: 28, scope: !1425)
!1536 = !DILocation(line: 584, column: 44, scope: !1425)
!1537 = !DILocation(line: 584, column: 36, scope: !1425)
!1538 = !DILocation(line: 584, column: 11, scope: !1425, atomGroup: 23, atomRank: 2)
!1539 = !DILocation(line: 585, column: 11, scope: !1540, atomGroup: 24, atomRank: 2)
!1540 = distinct !DILexicalBlock(scope: !1425, file: !3, line: 585, column: 9)
!1541 = !DILocation(line: 585, column: 11, scope: !1540, atomGroup: 24, atomRank: 1)
!1542 = !DILocation(line: 586, column: 11, scope: !1543, atomGroup: 25, atomRank: 2)
!1543 = distinct !DILexicalBlock(scope: !1540, file: !3, line: 585, column: 18)
!1544 = !DILocation(line: 587, column: 15, scope: !1543, atomGroup: 26, atomRank: 2)
!1545 = !DILocation(line: 587, column: 15, scope: !1543, atomGroup: 26, atomRank: 1)
!1546 = distinct !DIAssignID()
!1547 = !DILocation(line: 588, column: 15, scope: !1543, atomGroup: 27, atomRank: 2)
!1548 = !DILocation(line: 588, column: 15, scope: !1543, atomGroup: 27, atomRank: 1)
!1549 = distinct !DIAssignID()
!1550 = !DILocation(line: 589, column: 5, scope: !1543)
!1551 = !DILocation(line: 590, column: 5, scope: !1425)
!1552 = !DILocation(line: 591, column: 1, scope: !1425)
!1553 = !DILocation(line: 591, column: 1, scope: !1425, atomGroup: 28, atomRank: 1)
!1554 = !DISubprogram(name: "BtlStage_GetStartPlace", scope: !11, file: !11, line: 247, type: !1555, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1555 = !DISubroutineType(types: !1556)
!1556 = !{null, !6, !511, !511, !6}
!1557 = !DISubprogram(name: "BtlStage_GetTop", scope: !11, file: !11, line: 244, type: !506, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1558 = !DISubprogram(name: "Mathf_Tan", scope: !11, file: !11, line: 126, type: !1094, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1559 = !DISubprogram(name: "Port_sqrtf", scope: !11, file: !11, line: 122, type: !1560, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1560 = !DISubroutineType(types: !1561)
!1561 = !{!34, !33}
!1562 = !DISubprogram(name: "Vec3_Length", scope: !11, file: !11, line: 130, type: !509, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1563 = !DISubprogram(name: "Mathf_Sin", scope: !11, file: !11, line: 124, type: !1094, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1564 = !DISubprogram(name: "Mathf_Cos", scope: !11, file: !11, line: 125, type: !1094, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1565 = !DISubprogram(name: "Vec3_Normalize", scope: !11, file: !11, line: 131, type: !1380, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1566 = !DISubprogram(name: "Port_atan2f", scope: !11, file: !11, line: 123, type: !1567, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1567 = !DISubroutineType(types: !1568)
!1568 = !{!34, !33, !33}
!1569 = !DISubprogram(name: "BtlCharApi_GetRadius", scope: !11, file: !11, line: 237, type: !866, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1570 = !DISubprogram(name: "BtlChar_SetSavedPlacement", scope: !11, file: !11, line: 155, type: !1571, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1571 = !DISubroutineType(types: !1572)
!1572 = !{null, !9, !511, !511, !511, !6, !6}
!1573 = distinct !DISubprogram(name: "BtlActSwitch_SetLeaveCut", scope: !3, file: !3, line: 597, type: !483, scopeLine: 597, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !111, retainedNodes: !1574, keyInstructions: true)
!1574 = !{!1575, !1576, !1577, !1578, !1579, !1580, !1581, !1585, !1586, !1587, !1588, !1589, !1590, !1591, !1592, !1593, !1594, !1595, !1596}
!1575 = !DILocalVariable(name: "chr", arg: 1, scope: !1573, file: !3, line: 597, type: !9)
!1576 = !DILocalVariable(name: "pos", scope: !1573, file: !3, line: 598, type: !245)
!1577 = !DILocalVariable(name: "rot", scope: !1573, file: !3, line: 599, type: !245)
!1578 = !DILocalVariable(name: "hidden", scope: !1573, file: !3, line: 600, type: !6)
!1579 = !DILocalVariable(name: "pose", scope: !1573, file: !3, line: 601, type: !1199)
!1580 = !DILocalVariable(name: "onFighter", scope: !1573, file: !3, line: 602, type: !6)
!1581 = !DILocalVariable(name: "__r2l43", scope: !1582, file: !3, line: 614, type: !34)
!1582 = distinct !DILexicalBlock(scope: !1583, file: !3, line: 614, column: 10)
!1583 = distinct !DILexicalBlock(scope: !1584, file: !3, line: 613, column: 20)
!1584 = distinct !DILexicalBlock(scope: !1573, file: !3, line: 613, column: 9)
!1585 = !DILocalVariable(name: "__r2l44", scope: !1582, file: !3, line: 614, type: !34)
!1586 = !DILocalVariable(name: "__r2l45", scope: !1582, file: !3, line: 614, type: !34)
!1587 = !DILocalVariable(name: "__r2l46", scope: !1582, file: !3, line: 614, type: !34)
!1588 = !DILocalVariable(name: "__r2l47", scope: !1582, file: !3, line: 614, type: !34)
!1589 = !DILocalVariable(name: "__r2l48", scope: !1582, file: !3, line: 614, type: !34)
!1590 = !DILocalVariable(name: "__r2l49", scope: !1582, file: !3, line: 614, type: !511)
!1591 = !DILocalVariable(name: "__r2l50", scope: !1582, file: !3, line: 614, type: !511)
!1592 = !DILocalVariable(name: "__r2l51", scope: !1582, file: !3, line: 614, type: !511)
!1593 = !DILocalVariable(name: "__r2l52", scope: !1582, file: !3, line: 614, type: !511)
!1594 = !DILocalVariable(name: "__r2l53", scope: !1582, file: !3, line: 614, type: !511)
!1595 = !DILocalVariable(name: "__r2l54", scope: !1582, file: !3, line: 614, type: !511)
!1596 = !DILocalVariable(name: "__r2l55", scope: !1582, file: !3, line: 614, type: !9)
!1597 = distinct !DIAssignID()
!1598 = !DILocation(line: 0, scope: !1573)
!1599 = distinct !DIAssignID()
!1600 = !DILocation(line: 598, column: 5, scope: !1573)
!1601 = !DILocation(line: 599, column: 5, scope: !1573)
!1602 = !DILocation(line: 601, column: 41, scope: !1573, atomGroup: 2, atomRank: 3)
!1603 = !DILocation(line: 601, column: 41, scope: !1573, atomGroup: 2, atomRank: 2)
!1604 = !DILocation(line: 605, column: 9, scope: !1605)
!1605 = distinct !DILexicalBlock(scope: !1573, file: !3, line: 605, column: 9)
!1606 = !DILocation(line: 605, column: 42, scope: !1605)
!1607 = !DILocation(line: 605, column: 30, scope: !1605, atomGroup: 4, atomRank: 2)
!1608 = !DILocation(line: 609, column: 9, scope: !1609)
!1609 = distinct !DILexicalBlock(scope: !1573, file: !3, line: 609, column: 9)
!1610 = !DILocation(line: 609, column: 29, scope: !1609, atomGroup: 7, atomRank: 2)
!1611 = !DILocation(line: 613, column: 9, scope: !1584, atomGroup: 10, atomRank: 1)
!1612 = !DILocation(line: 614, column: 61, scope: !1582)
!1613 = !DILocation(line: 614, column: 35, scope: !1582)
!1614 = !DILocation(line: 614, column: 68, scope: !1582, atomGroup: 11, atomRank: 2)
!1615 = !DILocation(line: 0, scope: !1582)
!1616 = !DILocation(line: 614, column: 135, scope: !1582)
!1617 = !DILocation(line: 614, column: 109, scope: !1582)
!1618 = !DILocation(line: 614, column: 142, scope: !1582, atomGroup: 12, atomRank: 2)
!1619 = !DILocation(line: 614, column: 566, scope: !1582)
!1620 = !DILocation(line: 615, column: 5, scope: !1583)
!1621 = !DILocation(line: 616, column: 9, scope: !1622)
!1622 = distinct !DILexicalBlock(scope: !1584, file: !3, line: 615, column: 12)
!1623 = !DILocation(line: 617, column: 13, scope: !1622)
!1624 = !DILocation(line: 617, column: 15, scope: !1622)
!1625 = !DILocation(line: 617, column: 15, scope: !1622, atomGroup: 24, atomRank: 2)
!1626 = !DILocation(line: 617, column: 15, scope: !1622, atomGroup: 24, atomRank: 1)
!1627 = distinct !DIAssignID()
!1628 = !DILocation(line: 618, column: 9, scope: !1622)
!1629 = !DILocation(line: 609, column: 29, scope: !1609, atomGroup: 7, atomRank: 1)
!1630 = !DILocation(line: 622, column: 1, scope: !1573)
!1631 = !DILocation(line: 621, column: 5, scope: !1573, atomGroup: 26, atomRank: 1)
!1632 = !DISubprogram(name: "BtlStage_GetBottom", scope: !11, file: !11, line: 245, type: !506, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1633 = !DISubprogram(name: "ChrCam_SetCut", scope: !11, file: !11, line: 167, type: !1634, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1634 = !DISubroutineType(types: !1635)
!1635 = !{null, !9, !511, !511, !511, !511, !511, !511, !6, !33, !33, !33, !33, !33, !33, !6, !6, !6, !6, !6}
!1636 = !DISubprogram(name: "BtlStage_GetPlace", scope: !11, file: !11, line: 248, type: !1380, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1637 = distinct !DISubprogram(name: "BtlActSwitch_SetEnterCut", scope: !3, file: !3, line: 625, type: !559, scopeLine: 625, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !111, retainedNodes: !1638, keyInstructions: true)
!1638 = !{!1639, !1640, !1641, !1642, !1643, !1644, !1646, !1647, !1648, !1649, !1650, !1651, !1652, !1653, !1654, !1655, !1656, !1657}
!1639 = !DILocalVariable(name: "chr", arg: 1, scope: !1637, file: !3, line: 625, type: !9)
!1640 = !DILocalVariable(name: "pos", scope: !1637, file: !3, line: 626, type: !245)
!1641 = !DILocalVariable(name: "rot", scope: !1637, file: !3, line: 627, type: !245)
!1642 = !DILocalVariable(name: "a", scope: !1637, file: !3, line: 628, type: !245)
!1643 = !DILocalVariable(name: "b", scope: !1637, file: !3, line: 629, type: !245)
!1644 = !DILocalVariable(name: "__r2l56", scope: !1645, file: !3, line: 638, type: !34)
!1645 = distinct !DILexicalBlock(scope: !1637, file: !3, line: 638, column: 6)
!1646 = !DILocalVariable(name: "__r2l57", scope: !1645, file: !3, line: 638, type: !34)
!1647 = !DILocalVariable(name: "__r2l58", scope: !1645, file: !3, line: 638, type: !34)
!1648 = !DILocalVariable(name: "__r2l59", scope: !1645, file: !3, line: 638, type: !34)
!1649 = !DILocalVariable(name: "__r2l60", scope: !1645, file: !3, line: 638, type: !34)
!1650 = !DILocalVariable(name: "__r2l61", scope: !1645, file: !3, line: 638, type: !33)
!1651 = !DILocalVariable(name: "__r2l62", scope: !1645, file: !3, line: 638, type: !511)
!1652 = !DILocalVariable(name: "__r2l63", scope: !1645, file: !3, line: 638, type: !511)
!1653 = !DILocalVariable(name: "__r2l64", scope: !1645, file: !3, line: 638, type: !511)
!1654 = !DILocalVariable(name: "__r2l65", scope: !1645, file: !3, line: 638, type: !511)
!1655 = !DILocalVariable(name: "__r2l66", scope: !1645, file: !3, line: 638, type: !511)
!1656 = !DILocalVariable(name: "__r2l67", scope: !1645, file: !3, line: 638, type: !511)
!1657 = !DILocalVariable(name: "__r2l68", scope: !1645, file: !3, line: 638, type: !9)
!1658 = distinct !DIAssignID()
!1659 = !DILocation(line: 0, scope: !1637)
!1660 = distinct !DIAssignID()
!1661 = distinct !DIAssignID()
!1662 = distinct !DIAssignID()
!1663 = !DILocation(line: 626, column: 5, scope: !1637)
!1664 = !DILocation(line: 627, column: 5, scope: !1637)
!1665 = !DILocation(line: 628, column: 5, scope: !1637)
!1666 = !DILocation(line: 629, column: 5, scope: !1637)
!1667 = !DILocation(line: 631, column: 33, scope: !1637)
!1668 = !DILocation(line: 631, column: 5, scope: !1637)
!1669 = !DILocation(line: 632, column: 15, scope: !1637, atomGroup: 1, atomRank: 2)
!1670 = !DILocation(line: 632, column: 9, scope: !1637, atomGroup: 1, atomRank: 1)
!1671 = distinct !DIAssignID()
!1672 = !DILocation(line: 633, column: 15, scope: !1637)
!1673 = !DILocation(line: 633, column: 45, scope: !1637)
!1674 = !DILocation(line: 633, column: 19, scope: !1637)
!1675 = !DILocation(line: 633, column: 52, scope: !1637)
!1676 = !DILocation(line: 633, column: 17, scope: !1637, atomGroup: 2, atomRank: 2)
!1677 = !DILocation(line: 633, column: 7, scope: !1637)
!1678 = !DILocation(line: 633, column: 9, scope: !1637, atomGroup: 2, atomRank: 1)
!1679 = distinct !DIAssignID()
!1680 = !DILocation(line: 634, column: 15, scope: !1637)
!1681 = !DILocation(line: 634, column: 15, scope: !1637, atomGroup: 3, atomRank: 2)
!1682 = !DILocation(line: 634, column: 7, scope: !1637)
!1683 = !DILocation(line: 634, column: 9, scope: !1637, atomGroup: 3, atomRank: 1)
!1684 = distinct !DIAssignID()
!1685 = !DILocation(line: 635, column: 9, scope: !1637, atomGroup: 4, atomRank: 1)
!1686 = distinct !DIAssignID()
!1687 = !DILocation(line: 636, column: 43, scope: !1637)
!1688 = !DILocation(line: 636, column: 17, scope: !1637)
!1689 = !DILocation(line: 636, column: 50, scope: !1637)
!1690 = !DILocation(line: 636, column: 15, scope: !1637, atomGroup: 5, atomRank: 2)
!1691 = !DILocation(line: 636, column: 7, scope: !1637)
!1692 = !DILocation(line: 636, column: 9, scope: !1637, atomGroup: 5, atomRank: 1)
!1693 = distinct !DIAssignID()
!1694 = !DILocation(line: 637, column: 7, scope: !1637)
!1695 = !DILocation(line: 637, column: 9, scope: !1637, atomGroup: 6, atomRank: 1)
!1696 = distinct !DIAssignID()
!1697 = !DILocation(line: 0, scope: !1645)
!1698 = !DILocation(line: 638, column: 89, scope: !1645)
!1699 = !DILocation(line: 638, column: 63, scope: !1645)
!1700 = !DILocation(line: 638, column: 96, scope: !1645, atomGroup: 8, atomRank: 2)
!1701 = !DILocation(line: 638, column: 251, scope: !1645)
!1702 = !DILocation(line: 638, column: 272, scope: !1645)
!1703 = !DILocation(line: 638, column: 279, scope: !1645)
!1704 = !DILocation(line: 638, column: 233, scope: !1645, atomGroup: 12, atomRank: 2)
!1705 = !DILocation(line: 638, column: 522, scope: !1645)
!1706 = !DILocation(line: 639, column: 1, scope: !1637)
!1707 = !DILocation(line: 639, column: 1, scope: !1637, atomGroup: 20, atomRank: 1)
!1708 = distinct !DISubprogram(name: "BtlActChange_Finish", scope: !3, file: !3, line: 642, type: !559, scopeLine: 642, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !111, retainedNodes: !1709, keyInstructions: true)
!1709 = !{!1710, !1711, !1715}
!1710 = !DILocalVariable(name: "chr", arg: 1, scope: !1708, file: !3, line: 642, type: !9)
!1711 = !DILocalVariable(name: "__r2l69", scope: !1712, file: !3, line: 645, type: !6)
!1712 = distinct !DILexicalBlock(scope: !1713, file: !3, line: 645, column: 10)
!1713 = distinct !DILexicalBlock(scope: !1714, file: !3, line: 644, column: 39)
!1714 = distinct !DILexicalBlock(scope: !1708, file: !3, line: 644, column: 9)
!1715 = !DILocalVariable(name: "__r2l70", scope: !1712, file: !3, line: 645, type: !9)
!1716 = !DILocation(line: 0, scope: !1708)
!1717 = !DILocation(line: 643, column: 5, scope: !1708)
!1718 = !DILocation(line: 644, column: 9, scope: !1714)
!1719 = !DILocation(line: 644, column: 9, scope: !1714, atomGroup: 1, atomRank: 2)
!1720 = !DILocation(line: 644, column: 9, scope: !1714, atomGroup: 1, atomRank: 1)
!1721 = !DILocation(line: 645, column: 35, scope: !1712, atomGroup: 2, atomRank: 2)
!1722 = !DILocation(line: 0, scope: !1712)
!1723 = !DILocation(line: 645, column: 88, scope: !1712)
!1724 = !DILocation(line: 646, column: 5, scope: !1713)
!1725 = !DILocation(line: 647, column: 1, scope: !1708, atomGroup: 4, atomRank: 1)
!1726 = !DISubprogram(name: "BtlAct_CheckStoryForced", scope: !11, file: !11, line: 234, type: !483, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1727 = distinct !DISubprogram(name: "BtlAct_TransformA", scope: !3, file: !3, line: 737, type: !4, scopeLine: 737, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !111, retainedNodes: !1728, keyInstructions: true)
!1728 = !{!1729, !1730, !1731, !1732, !1733, !1740, !1741}
!1729 = !DILocalVariable(name: "chr", arg: 1, scope: !1727, file: !3, line: 737, type: !9)
!1730 = !DILocalVariable(name: "phase", arg: 2, scope: !1727, file: !3, line: 737, type: !6)
!1731 = !DILocalVariable(name: "pose", scope: !1727, file: !3, line: 738, type: !1199)
!1732 = !DILocalVariable(name: "waiting", scope: !1727, file: !3, line: 739, type: !6)
!1733 = !DILocalVariable(name: "__r2l79", scope: !1734, file: !3, line: 787, type: !8)
!1734 = distinct !DILexicalBlock(scope: !1735, file: !3, line: 787, column: 18)
!1735 = distinct !DILexicalBlock(scope: !1736, file: !3, line: 785, column: 53)
!1736 = distinct !DILexicalBlock(scope: !1737, file: !3, line: 785, column: 17)
!1737 = distinct !DILexicalBlock(scope: !1738, file: !3, line: 773, column: 37)
!1738 = distinct !DILexicalBlock(scope: !1739, file: !3, line: 764, column: 21)
!1739 = distinct !DILexicalBlock(scope: !1727, file: !3, line: 764, column: 9)
!1740 = !DILocalVariable(name: "__r2l80", scope: !1734, file: !3, line: 787, type: !9)
!1741 = !DILabel(scope: !1727, name: "decide", file: !3, line: 826, column: 1)
!1742 = !DILocation(line: 0, scope: !1727)
!1743 = !DILocation(line: 744, column: 13, scope: !1744)
!1744 = distinct !DILexicalBlock(scope: !1745, file: !3, line: 744, column: 13)
!1745 = distinct !DILexicalBlock(scope: !1727, file: !3, line: 742, column: 5)
!1746 = !DILocation(line: 744, column: 13, scope: !1744, atomGroup: 1, atomRank: 2)
!1747 = !DILocation(line: 744, column: 13, scope: !1744, atomGroup: 1, atomRank: 1)
!1748 = !DILocalVariable(name: "chr", arg: 1, scope: !1749, file: !3, line: 667, type: !9)
!1749 = distinct !DISubprogram(name: "BtlAct_DefusePresent", scope: !3, file: !3, line: 667, type: !4, scopeLine: 667, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !111, retainedNodes: !1750, keyInstructions: true)
!1750 = !{!1748, !1751, !1752, !1756, !1757, !1758, !1765, !1766, !1767, !1769}
!1751 = !DILocalVariable(name: "phase", arg: 2, scope: !1749, file: !3, line: 667, type: !6)
!1752 = !DILocalVariable(name: "__r2l71", scope: !1753, file: !3, line: 672, type: !34)
!1753 = distinct !DILexicalBlock(scope: !1754, file: !3, line: 672, column: 10)
!1754 = distinct !DILexicalBlock(scope: !1755, file: !3, line: 668, column: 21)
!1755 = distinct !DILexicalBlock(scope: !1749, file: !3, line: 668, column: 9)
!1756 = !DILocalVariable(name: "__r2l72", scope: !1753, file: !3, line: 672, type: !34)
!1757 = !DILocalVariable(name: "__r2l73", scope: !1753, file: !3, line: 672, type: !9)
!1758 = !DILocalVariable(name: "__r2l74", scope: !1759, file: !3, line: 695, type: !34)
!1759 = distinct !DILexicalBlock(scope: !1760, file: !3, line: 695, column: 18)
!1760 = distinct !DILexicalBlock(scope: !1761, file: !3, line: 693, column: 105)
!1761 = distinct !DILexicalBlock(scope: !1762, file: !3, line: 693, column: 17)
!1762 = distinct !DILexicalBlock(scope: !1763, file: !3, line: 688, column: 37)
!1763 = distinct !DILexicalBlock(scope: !1764, file: !3, line: 681, column: 21)
!1764 = distinct !DILexicalBlock(scope: !1749, file: !3, line: 681, column: 9)
!1765 = !DILocalVariable(name: "__r2l75", scope: !1759, file: !3, line: 695, type: !8)
!1766 = !DILocalVariable(name: "__r2l76", scope: !1759, file: !3, line: 695, type: !9)
!1767 = !DILocalVariable(name: "__r2l77", scope: !1768, file: !3, line: 696, type: !8)
!1768 = distinct !DILexicalBlock(scope: !1760, file: !3, line: 696, column: 18)
!1769 = !DILocalVariable(name: "__r2l78", scope: !1768, file: !3, line: 696, type: !9)
!1770 = !DILocation(line: 0, scope: !1749, inlinedAt: !1771)
!1771 = distinct !DILocation(line: 745, column: 13, scope: !1772)
!1772 = distinct !DILexicalBlock(scope: !1744, file: !3, line: 744, column: 43)
!1773 = !DILocation(line: 668, column: 15, scope: !1755, inlinedAt: !1771, atomGroup: 1, atomRank: 1)
!1774 = !DILocation(line: 669, column: 9, scope: !1754, inlinedAt: !1771)
!1775 = !DILocation(line: 670, column: 9, scope: !1754, inlinedAt: !1771)
!1776 = !DILocation(line: 670, column: 30, scope: !1754, inlinedAt: !1771)
!1777 = !DILocation(line: 670, column: 36, scope: !1754, inlinedAt: !1771, atomGroup: 2, atomRank: 1)
!1778 = !DILocation(line: 671, column: 9, scope: !1754, inlinedAt: !1771)
!1779 = !DILocation(line: 671, column: 30, scope: !1754, inlinedAt: !1771)
!1780 = !DILocation(line: 671, column: 36, scope: !1754, inlinedAt: !1771, atomGroup: 3, atomRank: 1)
!1781 = !DILocation(line: 0, scope: !1753, inlinedAt: !1771)
!1782 = !DILocation(line: 672, column: 67, scope: !1753, inlinedAt: !1771)
!1783 = !DILocation(line: 672, column: 92, scope: !1753, inlinedAt: !1771)
!1784 = !DILocation(line: 672, column: 92, scope: !1753, inlinedAt: !1771, atomGroup: 5, atomRank: 2)
!1785 = !DILocation(line: 672, column: 125, scope: !1753, inlinedAt: !1771)
!1786 = !DILocation(line: 673, column: 9, scope: !1754, inlinedAt: !1771)
!1787 = !DILocation(line: 674, column: 9, scope: !1754, inlinedAt: !1771)
!1788 = !DILocation(line: 675, column: 9, scope: !1754, inlinedAt: !1771)
!1789 = !DILocation(line: 676, column: 9, scope: !1754, inlinedAt: !1771)
!1790 = !DILocation(line: 677, column: 9, scope: !1754, inlinedAt: !1771)
!1791 = !DILocation(line: 678, column: 9, scope: !1754, inlinedAt: !1771)
!1792 = !DILocation(line: 679, column: 29, scope: !1754, inlinedAt: !1771)
!1793 = !DILocation(line: 679, column: 9, scope: !1754, inlinedAt: !1771)
!1794 = !DILocation(line: 681, column: 15, scope: !1764, inlinedAt: !1771, atomGroup: 7, atomRank: 1)
!1795 = !DILocation(line: 682, column: 18, scope: !1796, inlinedAt: !1771)
!1796 = distinct !DILexicalBlock(scope: !1763, file: !3, line: 682, column: 13)
!1797 = !DILocation(line: 682, column: 30, scope: !1796, inlinedAt: !1771, atomGroup: 8, atomRank: 2)
!1798 = !DILocation(line: 682, column: 30, scope: !1796, inlinedAt: !1771, atomGroup: 8, atomRank: 1)
!1799 = !DILocation(line: 683, column: 13, scope: !1800, inlinedAt: !1771)
!1800 = distinct !DILexicalBlock(scope: !1796, file: !3, line: 682, column: 36)
!1801 = !DILocation(line: 684, column: 13, scope: !1800, inlinedAt: !1771)
!1802 = !DILocation(line: 685, column: 41, scope: !1800, inlinedAt: !1771)
!1803 = !DILocation(line: 685, column: 59, scope: !1800, inlinedAt: !1771)
!1804 = !DILocation(line: 685, column: 76, scope: !1800, inlinedAt: !1771)
!1805 = !DILocation(line: 685, column: 95, scope: !1800, inlinedAt: !1771)
!1806 = !DILocation(line: 686, column: 46, scope: !1800, inlinedAt: !1771)
!1807 = !DILocation(line: 686, column: 67, scope: !1800, inlinedAt: !1771)
!1808 = !DILocation(line: 686, column: 84, scope: !1800, inlinedAt: !1771)
!1809 = !DILocation(line: 685, column: 13, scope: !1800, inlinedAt: !1771)
!1810 = !DILocation(line: 687, column: 9, scope: !1800, inlinedAt: !1771)
!1811 = !DILocation(line: 688, column: 17, scope: !1763, inlinedAt: !1771, atomGroup: 9, atomRank: 2)
!1812 = !DILocation(line: 688, column: 9, scope: !1763, inlinedAt: !1771, atomGroup: 9, atomRank: 1)
!1813 = !DILocation(line: 690, column: 13, scope: !1762, inlinedAt: !1771)
!1814 = !DILocation(line: 691, column: 13, scope: !1762, inlinedAt: !1771, atomGroup: 10, atomRank: 1)
!1815 = !DILocation(line: 693, column: 17, scope: !1761, inlinedAt: !1771)
!1816 = !DILocation(line: 693, column: 17, scope: !1761, inlinedAt: !1771, atomGroup: 11, atomRank: 2)
!1817 = !DILocation(line: 693, column: 41, scope: !1761, inlinedAt: !1771, atomGroup: 11, atomRank: 1)
!1818 = !DILocation(line: 693, column: 71, scope: !1761, inlinedAt: !1771)
!1819 = !DILocation(line: 693, column: 44, scope: !1761, inlinedAt: !1771)
!1820 = !DILocation(line: 693, column: 44, scope: !1761, inlinedAt: !1771, atomGroup: 12, atomRank: 2)
!1821 = !DILocation(line: 693, column: 79, scope: !1761, inlinedAt: !1771, atomGroup: 12, atomRank: 1)
!1822 = !DILocation(line: 693, column: 82, scope: !1761, inlinedAt: !1771)
!1823 = !DILocation(line: 693, column: 82, scope: !1761, inlinedAt: !1771, atomGroup: 13, atomRank: 2)
!1824 = !DILocation(line: 693, column: 79, scope: !1761, inlinedAt: !1771, atomGroup: 13, atomRank: 1)
!1825 = !DILocation(line: 694, column: 17, scope: !1760, inlinedAt: !1771)
!1826 = !DILocation(line: 0, scope: !1759, inlinedAt: !1771)
!1827 = !DILocation(line: 695, column: 75, scope: !1759, inlinedAt: !1771)
!1828 = !DILocation(line: 695, column: 75, scope: !1759, inlinedAt: !1771, atomGroup: 15, atomRank: 2)
!1829 = !DILocation(line: 695, column: 147, scope: !1759, inlinedAt: !1771)
!1830 = !DILocation(line: 696, column: 78, scope: !1768, inlinedAt: !1771)
!1831 = !DILocation(line: 696, column: 43, scope: !1768, inlinedAt: !1771, atomGroup: 17, atomRank: 2)
!1832 = !DILocation(line: 0, scope: !1768, inlinedAt: !1771)
!1833 = !DILocation(line: 696, column: 115, scope: !1768, inlinedAt: !1771)
!1834 = !DILocation(line: 697, column: 41, scope: !1760, inlinedAt: !1771)
!1835 = !DILocation(line: 697, column: 17, scope: !1760, inlinedAt: !1771)
!1836 = !DILocation(line: 698, column: 13, scope: !1760, inlinedAt: !1771)
!1837 = !DILocation(line: 702, column: 17, scope: !1838, inlinedAt: !1771)
!1838 = distinct !DILexicalBlock(scope: !1762, file: !3, line: 702, column: 17)
!1839 = !DILocation(line: 702, column: 17, scope: !1838, inlinedAt: !1771, atomGroup: 20, atomRank: 2)
!1840 = !DILocation(line: 702, column: 17, scope: !1838, inlinedAt: !1771, atomGroup: 20, atomRank: 1)
!1841 = !DILocation(line: 703, column: 40, scope: !1842, inlinedAt: !1771)
!1842 = distinct !DILexicalBlock(scope: !1838, file: !3, line: 702, column: 37)
!1843 = !DILocation(line: 703, column: 17, scope: !1842, inlinedAt: !1771)
!1844 = !DILocation(line: 704, column: 17, scope: !1842, inlinedAt: !1771)
!1845 = !DILocation(line: 705, column: 17, scope: !1842, inlinedAt: !1771)
!1846 = !DILocation(line: 706, column: 17, scope: !1842, inlinedAt: !1771)
!1847 = !DILocation(line: 707, column: 17, scope: !1842, inlinedAt: !1771)
!1848 = !DILocation(line: 711, column: 17, scope: !1842, inlinedAt: !1771)
!1849 = !DILocation(line: 711, column: 30, scope: !1842, inlinedAt: !1771, atomGroup: 21, atomRank: 1)
!1850 = !DILocation(line: 712, column: 13, scope: !1842, inlinedAt: !1771)
!1851 = !DILocation(line: 713, column: 17, scope: !1852, inlinedAt: !1771)
!1852 = distinct !DILexicalBlock(scope: !1762, file: !3, line: 713, column: 17)
!1853 = !DILocation(line: 713, column: 17, scope: !1852, inlinedAt: !1771, atomGroup: 22, atomRank: 2)
!1854 = !DILocation(line: 713, column: 17, scope: !1852, inlinedAt: !1771, atomGroup: 22, atomRank: 1)
!1855 = !DILocation(line: 714, column: 17, scope: !1856, inlinedAt: !1771)
!1856 = distinct !DILexicalBlock(scope: !1852, file: !3, line: 713, column: 38)
!1857 = !DILocation(line: 715, column: 17, scope: !1856, inlinedAt: !1771)
!1858 = !DILocation(line: 716, column: 13, scope: !1856, inlinedAt: !1771)
!1859 = !DILocation(line: 717, column: 17, scope: !1860, inlinedAt: !1771)
!1860 = distinct !DILexicalBlock(scope: !1762, file: !3, line: 717, column: 17)
!1861 = !DILocation(line: 717, column: 17, scope: !1860, inlinedAt: !1771, atomGroup: 23, atomRank: 2)
!1862 = !DILocation(line: 717, column: 17, scope: !1860, inlinedAt: !1771, atomGroup: 23, atomRank: 1)
!1863 = !DILocation(line: 718, column: 17, scope: !1864, inlinedAt: !1771)
!1864 = distinct !DILexicalBlock(scope: !1860, file: !3, line: 717, column: 42)
!1865 = !DILocation(line: 718, column: 30, scope: !1864, inlinedAt: !1771, atomGroup: 24, atomRank: 1)
!1866 = !DILocation(line: 719, column: 37, scope: !1864, inlinedAt: !1771)
!1867 = !DILocation(line: 719, column: 17, scope: !1864, inlinedAt: !1771)
!1868 = !DILocation(line: 720, column: 17, scope: !1864, inlinedAt: !1771)
!1869 = !DILocation(line: 721, column: 13, scope: !1864, inlinedAt: !1771)
!1870 = !DILocation(line: 724, column: 9, scope: !1763, inlinedAt: !1771)
!1871 = !DILocation(line: 725, column: 9, scope: !1763, inlinedAt: !1771)
!1872 = !DILocation(line: 726, column: 9, scope: !1763, inlinedAt: !1771)
!1873 = !DILocation(line: 727, column: 9, scope: !1763, inlinedAt: !1771)
!1874 = !DILocation(line: 728, column: 5, scope: !1763, inlinedAt: !1771)
!1875 = !DILocation(line: 750, column: 15, scope: !1876, atomGroup: 3, atomRank: 1)
!1876 = distinct !DILexicalBlock(scope: !1727, file: !3, line: 750, column: 9)
!1877 = !DILocation(line: 751, column: 16, scope: !1878, atomGroup: 4, atomRank: 3)
!1878 = distinct !DILexicalBlock(scope: !1876, file: !3, line: 750, column: 21)
!1879 = !DILocation(line: 751, column: 16, scope: !1878, atomGroup: 4, atomRank: 2)
!1880 = !DILocation(line: 752, column: 9, scope: !1878)
!1881 = !DILocation(line: 753, column: 9, scope: !1878)
!1882 = !DILocation(line: 754, column: 15, scope: !1878)
!1883 = !DILocation(line: 754, column: 21, scope: !1878, atomGroup: 5, atomRank: 1)
!1884 = !DILocation(line: 755, column: 15, scope: !1878)
!1885 = !DILocation(line: 755, column: 21, scope: !1878, atomGroup: 6, atomRank: 1)
!1886 = !DILocation(line: 756, column: 43, scope: !1878)
!1887 = !DILocation(line: 756, column: 9, scope: !1878)
!1888 = !DILocation(line: 757, column: 9, scope: !1878)
!1889 = !DILocation(line: 758, column: 9, scope: !1878)
!1890 = !DILocation(line: 759, column: 9, scope: !1878)
!1891 = !DILocation(line: 760, column: 9, scope: !1878)
!1892 = !DILocation(line: 761, column: 9, scope: !1878)
!1893 = !DILocation(line: 762, column: 29, scope: !1878)
!1894 = !DILocation(line: 762, column: 9, scope: !1878)
!1895 = !DILocation(line: 764, column: 15, scope: !1739, atomGroup: 7, atomRank: 1)
!1896 = !DILocation(line: 766, column: 18, scope: !1897)
!1897 = distinct !DILexicalBlock(scope: !1738, file: !3, line: 766, column: 13)
!1898 = !DILocation(line: 766, column: 30, scope: !1897, atomGroup: 9, atomRank: 2)
!1899 = !DILocation(line: 766, column: 30, scope: !1897, atomGroup: 9, atomRank: 1)
!1900 = !DILocation(line: 767, column: 13, scope: !1901)
!1901 = distinct !DILexicalBlock(scope: !1897, file: !3, line: 766, column: 36)
!1902 = !DILocation(line: 768, column: 13, scope: !1901)
!1903 = !DILocation(line: 769, column: 13, scope: !1901)
!1904 = !DILocation(line: 770, column: 41, scope: !1901)
!1905 = !DILocation(line: 770, column: 59, scope: !1901)
!1906 = !DILocation(line: 770, column: 76, scope: !1901)
!1907 = !DILocation(line: 770, column: 95, scope: !1901)
!1908 = !DILocation(line: 771, column: 46, scope: !1901)
!1909 = !DILocation(line: 771, column: 67, scope: !1901)
!1910 = !DILocation(line: 771, column: 84, scope: !1901)
!1911 = !DILocation(line: 770, column: 13, scope: !1901)
!1912 = !DILocation(line: 772, column: 9, scope: !1901)
!1913 = !DILocation(line: 773, column: 17, scope: !1738, atomGroup: 10, atomRank: 2)
!1914 = !DILocation(line: 773, column: 9, scope: !1738, atomGroup: 10, atomRank: 1)
!1915 = !DILocation(line: 775, column: 17, scope: !1916)
!1916 = distinct !DILexicalBlock(scope: !1737, file: !3, line: 775, column: 17)
!1917 = !DILocation(line: 775, column: 17, scope: !1916, atomGroup: 11, atomRank: 2)
!1918 = !DILocation(line: 775, column: 17, scope: !1916, atomGroup: 11, atomRank: 1)
!1919 = !DILocation(line: 776, column: 17, scope: !1920)
!1920 = distinct !DILexicalBlock(scope: !1916, file: !3, line: 775, column: 42)
!1921 = !DILocation(line: 777, column: 13, scope: !1920)
!1922 = !DILocation(line: 778, column: 13, scope: !1737)
!1923 = !DILocation(line: 780, column: 13, scope: !1737, atomGroup: 13, atomRank: 1)
!1924 = !DILocation(line: 782, column: 13, scope: !1737)
!1925 = !DILocation(line: 784, column: 13, scope: !1737)
!1926 = !DILocation(line: 785, column: 44, scope: !1736)
!1927 = !DILocation(line: 785, column: 17, scope: !1736)
!1928 = !DILocation(line: 785, column: 17, scope: !1736, atomGroup: 15, atomRank: 2)
!1929 = !DILocation(line: 785, column: 17, scope: !1736, atomGroup: 15, atomRank: 1)
!1930 = !DILocation(line: 786, column: 17, scope: !1735)
!1931 = !DILocation(line: 787, column: 78, scope: !1734)
!1932 = !DILocation(line: 787, column: 43, scope: !1734, atomGroup: 16, atomRank: 2)
!1933 = !DILocation(line: 0, scope: !1734)
!1934 = !DILocation(line: 787, column: 115, scope: !1734)
!1935 = !DILocation(line: 788, column: 41, scope: !1735)
!1936 = !DILocation(line: 788, column: 17, scope: !1735)
!1937 = !DILocation(line: 789, column: 13, scope: !1735)
!1938 = !DILocation(line: 792, column: 17, scope: !1939)
!1939 = distinct !DILexicalBlock(scope: !1737, file: !3, line: 792, column: 17)
!1940 = !DILocation(line: 792, column: 17, scope: !1939, atomGroup: 19, atomRank: 2)
!1941 = !DILocation(line: 792, column: 17, scope: !1939, atomGroup: 19, atomRank: 1)
!1942 = !DILocation(line: 793, column: 40, scope: !1943)
!1943 = distinct !DILexicalBlock(scope: !1939, file: !3, line: 792, column: 37)
!1944 = !DILocation(line: 793, column: 17, scope: !1943)
!1945 = !DILocation(line: 794, column: 17, scope: !1943)
!1946 = !DILocation(line: 795, column: 17, scope: !1943)
!1947 = !DILocation(line: 796, column: 17, scope: !1943)
!1948 = !DILocation(line: 797, column: 17, scope: !1943)
!1949 = !DILocation(line: 798, column: 17, scope: !1943)
!1950 = !DILocation(line: 799, column: 21, scope: !1951)
!1951 = distinct !DILexicalBlock(scope: !1943, file: !3, line: 799, column: 21)
!1952 = !DILocation(line: 799, column: 44, scope: !1951)
!1953 = !DILocation(line: 799, column: 44, scope: !1951, atomGroup: 20, atomRank: 2)
!1954 = !DILocation(line: 0, scope: !1951)
!1955 = !DILocation(line: 805, column: 17, scope: !1956)
!1956 = distinct !DILexicalBlock(scope: !1737, file: !3, line: 805, column: 17)
!1957 = !DILocation(line: 805, column: 17, scope: !1956, atomGroup: 21, atomRank: 2)
!1958 = !DILocation(line: 805, column: 17, scope: !1956, atomGroup: 21, atomRank: 1)
!1959 = !DILocation(line: 806, column: 17, scope: !1960)
!1960 = distinct !DILexicalBlock(scope: !1956, file: !3, line: 805, column: 38)
!1961 = !DILocation(line: 807, column: 17, scope: !1960)
!1962 = !DILocation(line: 808, column: 13, scope: !1960)
!1963 = !DILocation(line: 809, column: 17, scope: !1964)
!1964 = distinct !DILexicalBlock(scope: !1737, file: !3, line: 809, column: 17)
!1965 = !DILocation(line: 809, column: 17, scope: !1964, atomGroup: 22, atomRank: 2)
!1966 = !DILocation(line: 809, column: 17, scope: !1964, atomGroup: 22, atomRank: 1)
!1967 = !DILocation(line: 810, column: 17, scope: !1968)
!1968 = distinct !DILexicalBlock(scope: !1964, file: !3, line: 809, column: 42)
!1969 = !DILocation(line: 810, column: 30, scope: !1968, atomGroup: 23, atomRank: 1)
!1970 = !DILocation(line: 811, column: 37, scope: !1968)
!1971 = !DILocation(line: 811, column: 17, scope: !1968)
!1972 = !DILocation(line: 812, column: 17, scope: !1968)
!1973 = !DILocation(line: 813, column: 13, scope: !1968)
!1974 = !DILocation(line: 816, column: 9, scope: !1738)
!1975 = !DILocation(line: 817, column: 9, scope: !1738)
!1976 = !DILocation(line: 818, column: 9, scope: !1738)
!1977 = !DILocation(line: 819, column: 9, scope: !1738)
!1978 = !DILocation(line: 820, column: 9, scope: !1738)
!1979 = !DILocation(line: 821, column: 25, scope: !1980)
!1980 = distinct !DILexicalBlock(scope: !1738, file: !3, line: 821, column: 13)
!1981 = !DILocation(line: 821, column: 25, scope: !1980, atomGroup: 26, atomRank: 2)
!1982 = !DILocation(line: 821, column: 21, scope: !1980, atomGroup: 26, atomRank: 1)
!1983 = !DILocation(line: 822, column: 13, scope: !1984)
!1984 = distinct !DILexicalBlock(scope: !1980, file: !3, line: 821, column: 50)
!1985 = !DILocation(line: 823, column: 9, scope: !1984)
!1986 = !DILocation(line: 821, column: 21, scope: !1980, atomGroup: 25, atomRank: 1)
!1987 = !DILocation(line: 828, column: 23, scope: !1988)
!1988 = distinct !DILexicalBlock(scope: !1727, file: !3, line: 828, column: 9)
!1989 = !DILocation(line: 828, column: 36, scope: !1988, atomGroup: 28, atomRank: 2)
!1990 = !DILocation(line: 828, column: 20, scope: !1988, atomGroup: 28, atomRank: 1)
!1991 = !DILocation(line: 0, scope: !1708, inlinedAt: !1992)
!1992 = distinct !DILocation(line: 829, column: 9, scope: !1993)
!1993 = distinct !DILexicalBlock(scope: !1988, file: !3, line: 828, column: 42)
!1994 = !DILocation(line: 643, column: 5, scope: !1708, inlinedAt: !1992)
!1995 = !DILocation(line: 644, column: 9, scope: !1714, inlinedAt: !1992)
!1996 = !DILocation(line: 644, column: 9, scope: !1714, inlinedAt: !1992, atomGroup: 1, atomRank: 2)
!1997 = !DILocation(line: 644, column: 9, scope: !1714, inlinedAt: !1992, atomGroup: 1, atomRank: 1)
!1998 = !DILocation(line: 645, column: 35, scope: !1712, inlinedAt: !1992, atomGroup: 2, atomRank: 2)
!1999 = !DILocation(line: 0, scope: !1712, inlinedAt: !1992)
!2000 = !DILocation(line: 645, column: 88, scope: !1712, inlinedAt: !1992)
!2001 = !DILocation(line: 646, column: 5, scope: !1713, inlinedAt: !1992)
!2002 = !DILocation(line: 832, column: 9, scope: !2003)
!2003 = distinct !DILexicalBlock(scope: !2004, file: !3, line: 831, column: 21)
!2004 = distinct !DILexicalBlock(scope: !1727, file: !3, line: 831, column: 9)
!2005 = !DILocation(line: 833, column: 29, scope: !2003)
!2006 = !DILocation(line: 833, column: 9, scope: !2003)
!2007 = !DILocation(line: 834, column: 9, scope: !2003)
!2008 = !DILocation(line: 835, column: 9, scope: !2003, atomGroup: 30, atomRank: 1)
!2009 = !DILocation(line: 837, column: 1, scope: !1727, atomGroup: 31, atomRank: 1)
!2010 = !DISubprogram(name: "Port_DefuseStyle", scope: !3, file: !3, line: 743, type: !4, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2011 = !DISubprogram(name: "BtlAnim_PlaySub", scope: !11, file: !11, line: 172, type: !489, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2012 = !DISubprogram(name: "BtlChar_SavePlacement", scope: !11, file: !11, line: 154, type: !559, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2013 = !DISubprogram(name: "BtlChar_ResetLook", scope: !11, file: !11, line: 156, type: !559, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2014 = !DISubprogram(name: "BtlEvent_Raise", scope: !11, file: !11, line: 161, type: !2015, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2015 = !DISubroutineType(types: !2016)
!2016 = !{null, !6, !6}
!2017 = !DISubprogram(name: "BtlChange_RequestChara", scope: !11, file: !11, line: 224, type: !2018, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2018 = !DISubroutineType(types: !2019)
!2019 = !{null, !6, !6, !6, !6, !6, !6, !6}
!2020 = !DISubprogram(name: "BtlAnim_RequestSubToMain", scope: !11, file: !11, line: 174, type: !559, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2021 = !DISubprogram(name: "BtlChange_IsLoadedFor", scope: !11, file: !11, line: 226, type: !497, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2022 = !DISubprogram(name: "Port_EggTransformPay", scope: !3, file: !3, line: 2, type: !2023, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2023 = !DISubroutineType(types: !2024)
!2024 = !{!8, !2025, !8}
!2025 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!2026 = !DISubprogram(name: "BtlMember_SubBlast", scope: !11, file: !11, line: 209, type: !489, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2027 = !DISubprogram(name: "BtlChange_SetReady", scope: !11, file: !11, line: 227, type: !2028, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2028 = !DISubroutineType(types: !2029)
!2029 = !{null, !6}
!2030 = !DISubprogram(name: "BtlChange_SetDone", scope: !11, file: !11, line: 228, type: !2028, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2031 = !DISubprogram(name: "BtlAnim_WasNew", scope: !11, file: !11, line: 187, type: !483, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2032 = !DISubprogram(name: "ChrCam_AddShake", scope: !11, file: !11, line: 166, type: !851, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2033 = !DISubprogram(name: "BtlChar_AddStageTimer", scope: !11, file: !11, line: 150, type: !2034, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2034 = !DISubroutineType(types: !2035)
!2035 = !{null, !33}
!2036 = distinct !DISubprogram(name: "BtlAct_TransformB", scope: !3, file: !3, line: 843, type: !4, scopeLine: 843, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !111, retainedNodes: !2037, keyInstructions: true)
!2037 = !{!2038, !2039, !2040, !2041, !2048}
!2038 = !DILocalVariable(name: "chr", arg: 1, scope: !2036, file: !3, line: 843, type: !9)
!2039 = !DILocalVariable(name: "phase", arg: 2, scope: !2036, file: !3, line: 843, type: !6)
!2040 = !DILocalVariable(name: "pose", scope: !2036, file: !3, line: 844, type: !1199)
!2041 = !DILocalVariable(name: "__r2l81", scope: !2042, file: !3, line: 874, type: !8)
!2042 = distinct !DILexicalBlock(scope: !2043, file: !3, line: 874, column: 18)
!2043 = distinct !DILexicalBlock(scope: !2044, file: !3, line: 872, column: 53)
!2044 = distinct !DILexicalBlock(scope: !2045, file: !3, line: 872, column: 17)
!2045 = distinct !DILexicalBlock(scope: !2046, file: !3, line: 864, column: 37)
!2046 = distinct !DILexicalBlock(scope: !2047, file: !3, line: 863, column: 21)
!2047 = distinct !DILexicalBlock(scope: !2036, file: !3, line: 863, column: 9)
!2048 = !DILocalVariable(name: "__r2l82", scope: !2042, file: !3, line: 874, type: !9)
!2049 = !DILocation(line: 0, scope: !2036)
!2050 = !DILocation(line: 846, column: 15, scope: !2051, atomGroup: 1, atomRank: 1)
!2051 = distinct !DILexicalBlock(scope: !2036, file: !3, line: 846, column: 9)
!2052 = !DILocation(line: 847, column: 16, scope: !2053, atomGroup: 2, atomRank: 3)
!2053 = distinct !DILexicalBlock(scope: !2051, file: !3, line: 846, column: 21)
!2054 = !DILocation(line: 847, column: 16, scope: !2053, atomGroup: 2, atomRank: 2)
!2055 = !DILocation(line: 848, column: 9, scope: !2053)
!2056 = !DILocation(line: 849, column: 9, scope: !2053)
!2057 = !DILocation(line: 850, column: 15, scope: !2053)
!2058 = !DILocation(line: 850, column: 21, scope: !2053, atomGroup: 3, atomRank: 1)
!2059 = !DILocation(line: 851, column: 15, scope: !2053)
!2060 = !DILocation(line: 851, column: 21, scope: !2053, atomGroup: 4, atomRank: 1)
!2061 = !DILocation(line: 852, column: 43, scope: !2053)
!2062 = !DILocation(line: 852, column: 9, scope: !2053)
!2063 = !DILocation(line: 853, column: 9, scope: !2053)
!2064 = !DILocation(line: 854, column: 9, scope: !2053)
!2065 = !DILocation(line: 855, column: 9, scope: !2053)
!2066 = !DILocation(line: 856, column: 9, scope: !2053)
!2067 = !DILocation(line: 857, column: 9, scope: !2053)
!2068 = !DILocation(line: 858, column: 37, scope: !2053)
!2069 = !DILocation(line: 858, column: 55, scope: !2053)
!2070 = !DILocation(line: 858, column: 72, scope: !2053)
!2071 = !DILocation(line: 858, column: 91, scope: !2053)
!2072 = !DILocation(line: 858, column: 110, scope: !2053)
!2073 = !DILocation(line: 859, column: 42, scope: !2053)
!2074 = !DILocation(line: 859, column: 59, scope: !2053)
!2075 = !DILocation(line: 858, column: 9, scope: !2053)
!2076 = !DILocation(line: 860, column: 9, scope: !2053)
!2077 = !DILocation(line: 861, column: 29, scope: !2053)
!2078 = !DILocation(line: 861, column: 9, scope: !2053)
!2079 = !DILocation(line: 863, column: 15, scope: !2047, atomGroup: 5, atomRank: 1)
!2080 = !DILocation(line: 864, column: 17, scope: !2046, atomGroup: 6, atomRank: 2)
!2081 = !DILocation(line: 864, column: 9, scope: !2046, atomGroup: 6, atomRank: 1)
!2082 = !DILocation(line: 866, column: 17, scope: !2083)
!2083 = distinct !DILexicalBlock(scope: !2045, file: !3, line: 866, column: 17)
!2084 = !DILocation(line: 866, column: 17, scope: !2083, atomGroup: 7, atomRank: 2)
!2085 = !DILocation(line: 866, column: 17, scope: !2083, atomGroup: 7, atomRank: 1)
!2086 = !DILocation(line: 867, column: 17, scope: !2087)
!2087 = distinct !DILexicalBlock(scope: !2083, file: !3, line: 866, column: 42)
!2088 = !DILocation(line: 868, column: 13, scope: !2087)
!2089 = !DILocation(line: 871, column: 13, scope: !2045)
!2090 = !DILocation(line: 872, column: 44, scope: !2044)
!2091 = !DILocation(line: 872, column: 17, scope: !2044)
!2092 = !DILocation(line: 872, column: 17, scope: !2044, atomGroup: 9, atomRank: 2)
!2093 = !DILocation(line: 872, column: 17, scope: !2044, atomGroup: 9, atomRank: 1)
!2094 = !DILocation(line: 873, column: 17, scope: !2043)
!2095 = !DILocation(line: 874, column: 78, scope: !2042)
!2096 = !DILocation(line: 874, column: 43, scope: !2042, atomGroup: 10, atomRank: 2)
!2097 = !DILocation(line: 0, scope: !2042)
!2098 = !DILocation(line: 874, column: 115, scope: !2042)
!2099 = !DILocation(line: 875, column: 41, scope: !2043)
!2100 = !DILocation(line: 875, column: 17, scope: !2043)
!2101 = !DILocation(line: 876, column: 13, scope: !2043)
!2102 = !DILocation(line: 879, column: 17, scope: !2103)
!2103 = distinct !DILexicalBlock(scope: !2045, file: !3, line: 879, column: 17)
!2104 = !DILocation(line: 879, column: 17, scope: !2103, atomGroup: 13, atomRank: 2)
!2105 = !DILocation(line: 879, column: 17, scope: !2103, atomGroup: 13, atomRank: 1)
!2106 = !DILocation(line: 880, column: 40, scope: !2107)
!2107 = distinct !DILexicalBlock(scope: !2103, file: !3, line: 879, column: 37)
!2108 = !DILocation(line: 880, column: 17, scope: !2107)
!2109 = !DILocation(line: 881, column: 17, scope: !2107)
!2110 = !DILocation(line: 882, column: 17, scope: !2107)
!2111 = !DILocation(line: 883, column: 17, scope: !2107)
!2112 = !DILocation(line: 884, column: 17, scope: !2107)
!2113 = !DILocation(line: 885, column: 13, scope: !2107)
!2114 = !DILocation(line: 886, column: 17, scope: !2115)
!2115 = distinct !DILexicalBlock(scope: !2045, file: !3, line: 886, column: 17)
!2116 = !DILocation(line: 886, column: 39, scope: !2115, atomGroup: 14, atomRank: 2)
!2117 = !DILocation(line: 886, column: 39, scope: !2115, atomGroup: 14, atomRank: 1)
!2118 = !DILocation(line: 887, column: 17, scope: !2119)
!2119 = distinct !DILexicalBlock(scope: !2115, file: !3, line: 886, column: 56)
!2120 = !DILocation(line: 888, column: 13, scope: !2119)
!2121 = !DILocation(line: 889, column: 17, scope: !2122)
!2122 = distinct !DILexicalBlock(scope: !2045, file: !3, line: 889, column: 17)
!2123 = !DILocation(line: 889, column: 17, scope: !2122, atomGroup: 15, atomRank: 2)
!2124 = !DILocation(line: 889, column: 17, scope: !2122, atomGroup: 15, atomRank: 1)
!2125 = !DILocation(line: 890, column: 17, scope: !2126)
!2126 = distinct !DILexicalBlock(scope: !2122, file: !3, line: 889, column: 42)
!2127 = !DILocation(line: 890, column: 30, scope: !2126, atomGroup: 16, atomRank: 1)
!2128 = !DILocation(line: 891, column: 37, scope: !2126)
!2129 = !DILocation(line: 891, column: 17, scope: !2126)
!2130 = !DILocation(line: 892, column: 13, scope: !2126)
!2131 = !DILocation(line: 895, column: 9, scope: !2046)
!2132 = !DILocation(line: 896, column: 9, scope: !2046)
!2133 = !DILocation(line: 897, column: 9, scope: !2046)
!2134 = !DILocation(line: 898, column: 9, scope: !2046)
!2135 = !DILocation(line: 900, column: 20, scope: !2136, atomGroup: 18, atomRank: 1)
!2136 = distinct !DILexicalBlock(scope: !2036, file: !3, line: 900, column: 9)
!2137 = !DILocation(line: 900, column: 23, scope: !2136)
!2138 = !DILocation(line: 900, column: 36, scope: !2136, atomGroup: 19, atomRank: 2)
!2139 = !DILocation(line: 900, column: 20, scope: !2136, atomGroup: 19, atomRank: 1)
!2140 = !DILocation(line: 0, scope: !1708, inlinedAt: !2141)
!2141 = distinct !DILocation(line: 901, column: 9, scope: !2142)
!2142 = distinct !DILexicalBlock(scope: !2136, file: !3, line: 900, column: 42)
!2143 = !DILocation(line: 643, column: 5, scope: !1708, inlinedAt: !2141)
!2144 = !DILocation(line: 644, column: 9, scope: !1714, inlinedAt: !2141)
!2145 = !DILocation(line: 644, column: 9, scope: !1714, inlinedAt: !2141, atomGroup: 1, atomRank: 2)
!2146 = !DILocation(line: 644, column: 9, scope: !1714, inlinedAt: !2141, atomGroup: 1, atomRank: 1)
!2147 = !DILocation(line: 645, column: 35, scope: !1712, inlinedAt: !2141, atomGroup: 2, atomRank: 2)
!2148 = !DILocation(line: 0, scope: !1712, inlinedAt: !2141)
!2149 = !DILocation(line: 645, column: 88, scope: !1712, inlinedAt: !2141)
!2150 = !DILocation(line: 646, column: 5, scope: !1713, inlinedAt: !2141)
!2151 = !DILocation(line: 904, column: 9, scope: !2152)
!2152 = distinct !DILexicalBlock(scope: !2153, file: !3, line: 903, column: 21)
!2153 = distinct !DILexicalBlock(scope: !2036, file: !3, line: 903, column: 9)
!2154 = !DILocation(line: 905, column: 29, scope: !2152)
!2155 = !DILocation(line: 905, column: 9, scope: !2152)
!2156 = !DILocation(line: 906, column: 9, scope: !2152, atomGroup: 21, atomRank: 1)
!2157 = !DILocation(line: 908, column: 1, scope: !2036, atomGroup: 22, atomRank: 1)
!2158 = !DISubprogram(name: "BtlCharSnd_PlayStream", scope: !11, file: !11, line: 158, type: !489, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2159 = !DISubprogram(name: "BtlAnim_GetFrame", scope: !11, file: !11, line: 178, type: !503, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2160 = distinct !DISubprogram(name: "BtlAct_TransformC", scope: !3, file: !3, line: 915, type: !4, scopeLine: 915, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !111, retainedNodes: !2161, keyInstructions: true)
!2161 = !{!2162, !2163, !2164, !2168, !2169, !2170, !2179}
!2162 = !DILocalVariable(name: "chr", arg: 1, scope: !2160, file: !3, line: 915, type: !9)
!2163 = !DILocalVariable(name: "phase", arg: 2, scope: !2160, file: !3, line: 915, type: !6)
!2164 = !DILocalVariable(name: "__r2l83", scope: !2165, file: !3, line: 920, type: !34)
!2165 = distinct !DILexicalBlock(scope: !2166, file: !3, line: 920, column: 10)
!2166 = distinct !DILexicalBlock(scope: !2167, file: !3, line: 916, column: 21)
!2167 = distinct !DILexicalBlock(scope: !2160, file: !3, line: 916, column: 9)
!2168 = !DILocalVariable(name: "__r2l84", scope: !2165, file: !3, line: 920, type: !34)
!2169 = !DILocalVariable(name: "__r2l85", scope: !2165, file: !3, line: 920, type: !9)
!2170 = !DILocalVariable(name: "__r2l86", scope: !2171, file: !3, line: 939, type: !8)
!2171 = distinct !DILexicalBlock(scope: !2172, file: !3, line: 939, column: 22)
!2172 = distinct !DILexicalBlock(scope: !2173, file: !3, line: 937, column: 57)
!2173 = distinct !DILexicalBlock(scope: !2174, file: !3, line: 937, column: 21)
!2174 = distinct !DILexicalBlock(scope: !2175, file: !3, line: 936, column: 42)
!2175 = distinct !DILexicalBlock(scope: !2176, file: !3, line: 936, column: 17)
!2176 = distinct !DILexicalBlock(scope: !2177, file: !3, line: 934, column: 37)
!2177 = distinct !DILexicalBlock(scope: !2178, file: !3, line: 927, column: 21)
!2178 = distinct !DILexicalBlock(scope: !2160, file: !3, line: 927, column: 9)
!2179 = !DILocalVariable(name: "__r2l87", scope: !2171, file: !3, line: 939, type: !9)
!2180 = !DILocation(line: 0, scope: !2160)
!2181 = !DILocation(line: 916, column: 15, scope: !2167, atomGroup: 1, atomRank: 1)
!2182 = !DILocation(line: 917, column: 9, scope: !2166)
!2183 = !DILocation(line: 918, column: 9, scope: !2166)
!2184 = !DILocation(line: 918, column: 30, scope: !2166)
!2185 = !DILocation(line: 918, column: 36, scope: !2166, atomGroup: 2, atomRank: 1)
!2186 = !DILocation(line: 919, column: 9, scope: !2166)
!2187 = !DILocation(line: 919, column: 30, scope: !2166)
!2188 = !DILocation(line: 919, column: 36, scope: !2166, atomGroup: 3, atomRank: 1)
!2189 = !DILocation(line: 0, scope: !2165)
!2190 = !DILocation(line: 920, column: 67, scope: !2165)
!2191 = !DILocation(line: 920, column: 92, scope: !2165)
!2192 = !DILocation(line: 920, column: 92, scope: !2165, atomGroup: 5, atomRank: 2)
!2193 = !DILocation(line: 920, column: 125, scope: !2165)
!2194 = !DILocation(line: 921, column: 9, scope: !2166)
!2195 = !DILocation(line: 922, column: 9, scope: !2166)
!2196 = !DILocation(line: 923, column: 9, scope: !2166)
!2197 = !DILocation(line: 924, column: 9, scope: !2166)
!2198 = !DILocation(line: 925, column: 29, scope: !2166)
!2199 = !DILocation(line: 925, column: 9, scope: !2166)
!2200 = !DILocation(line: 927, column: 15, scope: !2178, atomGroup: 7, atomRank: 1)
!2201 = !DILocation(line: 928, column: 18, scope: !2202)
!2202 = distinct !DILexicalBlock(scope: !2177, file: !3, line: 928, column: 13)
!2203 = !DILocation(line: 928, column: 30, scope: !2202, atomGroup: 8, atomRank: 2)
!2204 = !DILocation(line: 928, column: 30, scope: !2202, atomGroup: 8, atomRank: 1)
!2205 = !DILocation(line: 929, column: 13, scope: !2206)
!2206 = distinct !DILexicalBlock(scope: !2202, file: !3, line: 928, column: 36)
!2207 = !DILocation(line: 930, column: 13, scope: !2206)
!2208 = !DILocation(line: 931, column: 41, scope: !2206)
!2209 = !DILocation(line: 931, column: 59, scope: !2206)
!2210 = !DILocation(line: 931, column: 76, scope: !2206)
!2211 = !DILocation(line: 931, column: 95, scope: !2206)
!2212 = !DILocation(line: 932, column: 46, scope: !2206)
!2213 = !DILocation(line: 932, column: 67, scope: !2206)
!2214 = !DILocation(line: 932, column: 84, scope: !2206)
!2215 = !DILocation(line: 931, column: 13, scope: !2206)
!2216 = !DILocation(line: 933, column: 9, scope: !2206)
!2217 = !DILocation(line: 934, column: 17, scope: !2177, atomGroup: 9, atomRank: 2)
!2218 = !DILocation(line: 934, column: 9, scope: !2177, atomGroup: 9, atomRank: 1)
!2219 = !DILocation(line: 936, column: 17, scope: !2175)
!2220 = !DILocation(line: 936, column: 17, scope: !2175, atomGroup: 10, atomRank: 2)
!2221 = !DILocation(line: 936, column: 17, scope: !2175, atomGroup: 10, atomRank: 1)
!2222 = !DILocation(line: 937, column: 48, scope: !2173)
!2223 = !DILocation(line: 937, column: 21, scope: !2173)
!2224 = !DILocation(line: 937, column: 21, scope: !2173, atomGroup: 11, atomRank: 2)
!2225 = !DILocation(line: 937, column: 21, scope: !2173, atomGroup: 11, atomRank: 1)
!2226 = !DILocation(line: 938, column: 21, scope: !2172)
!2227 = !DILocation(line: 939, column: 82, scope: !2171)
!2228 = !DILocation(line: 939, column: 47, scope: !2171, atomGroup: 12, atomRank: 2)
!2229 = !DILocation(line: 0, scope: !2171)
!2230 = !DILocation(line: 939, column: 119, scope: !2171)
!2231 = !DILocation(line: 940, column: 45, scope: !2172)
!2232 = !DILocation(line: 940, column: 21, scope: !2172)
!2233 = !DILocation(line: 941, column: 17, scope: !2172)
!2234 = !DILocation(line: 943, column: 13, scope: !2176)
!2235 = !DILocation(line: 944, column: 13, scope: !2176)
!2236 = !DILocation(line: 945, column: 13, scope: !2176, atomGroup: 14, atomRank: 1)
!2237 = !DILocation(line: 947, column: 17, scope: !2238)
!2238 = distinct !DILexicalBlock(scope: !2176, file: !3, line: 947, column: 17)
!2239 = !DILocation(line: 947, column: 17, scope: !2238, atomGroup: 15, atomRank: 2)
!2240 = !DILocation(line: 947, column: 17, scope: !2238, atomGroup: 15, atomRank: 1)
!2241 = !DILocation(line: 948, column: 40, scope: !2242)
!2242 = distinct !DILexicalBlock(scope: !2238, file: !3, line: 947, column: 37)
!2243 = !DILocation(line: 948, column: 17, scope: !2242)
!2244 = !DILocation(line: 949, column: 17, scope: !2242)
!2245 = !DILocation(line: 950, column: 17, scope: !2242)
!2246 = !DILocation(line: 951, column: 17, scope: !2242)
!2247 = !DILocation(line: 952, column: 17, scope: !2242)
!2248 = !DILocation(line: 953, column: 17, scope: !2242)
!2249 = !DILocation(line: 954, column: 13, scope: !2242)
!2250 = !DILocation(line: 955, column: 17, scope: !2251)
!2251 = distinct !DILexicalBlock(scope: !2176, file: !3, line: 955, column: 17)
!2252 = !DILocation(line: 955, column: 17, scope: !2251, atomGroup: 16, atomRank: 2)
!2253 = !DILocation(line: 955, column: 17, scope: !2251, atomGroup: 16, atomRank: 1)
!2254 = !DILocation(line: 956, column: 17, scope: !2255)
!2255 = distinct !DILexicalBlock(scope: !2251, file: !3, line: 955, column: 42)
!2256 = !DILocation(line: 956, column: 30, scope: !2255, atomGroup: 17, atomRank: 1)
!2257 = !DILocation(line: 957, column: 37, scope: !2255)
!2258 = !DILocation(line: 957, column: 17, scope: !2255)
!2259 = !DILocation(line: 958, column: 17, scope: !2255)
!2260 = !DILocation(line: 959, column: 13, scope: !2255)
!2261 = !DILocation(line: 962, column: 9, scope: !2177)
!2262 = !DILocation(line: 963, column: 9, scope: !2177)
!2263 = !DILocation(line: 964, column: 9, scope: !2177)
!2264 = !DILocation(line: 965, column: 9, scope: !2177)
!2265 = !DILocation(line: 966, column: 9, scope: !2177)
!2266 = !DILocation(line: 967, column: 23, scope: !2267)
!2267 = distinct !DILexicalBlock(scope: !2177, file: !3, line: 967, column: 13)
!2268 = !DILocation(line: 967, column: 28, scope: !2267, atomGroup: 19, atomRank: 2)
!2269 = !DILocation(line: 967, column: 28, scope: !2267, atomGroup: 19, atomRank: 1)
!2270 = !DILocation(line: 968, column: 13, scope: !2271)
!2271 = distinct !DILexicalBlock(scope: !2267, file: !3, line: 967, column: 34)
!2272 = !DILocation(line: 970, column: 23, scope: !2273)
!2273 = distinct !DILexicalBlock(scope: !2177, file: !3, line: 970, column: 13)
!2274 = !DILocation(line: 969, column: 9, scope: !2271)
!2275 = !DILocation(line: 970, column: 28, scope: !2273, atomGroup: 20, atomRank: 2)
!2276 = !DILocation(line: 970, column: 28, scope: !2273, atomGroup: 20, atomRank: 1)
!2277 = !DILocation(line: 971, column: 13, scope: !2278)
!2278 = distinct !DILexicalBlock(scope: !2273, file: !3, line: 970, column: 34)
!2279 = !DILocation(line: 972, column: 9, scope: !2278)
!2280 = !DILocation(line: 974, column: 23, scope: !2281)
!2281 = distinct !DILexicalBlock(scope: !2160, file: !3, line: 974, column: 9)
!2282 = !DILocation(line: 974, column: 36, scope: !2281, atomGroup: 22, atomRank: 2)
!2283 = !DILocation(line: 974, column: 20, scope: !2281, atomGroup: 22, atomRank: 1)
!2284 = !DILocation(line: 0, scope: !1708, inlinedAt: !2285)
!2285 = distinct !DILocation(line: 975, column: 9, scope: !2286)
!2286 = distinct !DILexicalBlock(scope: !2281, file: !3, line: 974, column: 42)
!2287 = !DILocation(line: 643, column: 5, scope: !1708, inlinedAt: !2285)
!2288 = !DILocation(line: 644, column: 9, scope: !1714, inlinedAt: !2285)
!2289 = !DILocation(line: 644, column: 9, scope: !1714, inlinedAt: !2285, atomGroup: 1, atomRank: 2)
!2290 = !DILocation(line: 644, column: 9, scope: !1714, inlinedAt: !2285, atomGroup: 1, atomRank: 1)
!2291 = !DILocation(line: 645, column: 35, scope: !1712, inlinedAt: !2285, atomGroup: 2, atomRank: 2)
!2292 = !DILocation(line: 0, scope: !1712, inlinedAt: !2285)
!2293 = !DILocation(line: 645, column: 88, scope: !1712, inlinedAt: !2285)
!2294 = !DILocation(line: 646, column: 5, scope: !1713, inlinedAt: !2285)
!2295 = !DILocation(line: 978, column: 9, scope: !2296)
!2296 = distinct !DILexicalBlock(scope: !2297, file: !3, line: 977, column: 21)
!2297 = distinct !DILexicalBlock(scope: !2160, file: !3, line: 977, column: 9)
!2298 = !DILocation(line: 979, column: 14, scope: !2299)
!2299 = distinct !DILexicalBlock(scope: !2296, file: !3, line: 979, column: 13)
!2300 = !DILocation(line: 979, column: 14, scope: !2299, atomGroup: 24, atomRank: 2)
!2301 = !DILocation(line: 979, column: 42, scope: !2299, atomGroup: 24, atomRank: 1)
!2302 = !DILocation(line: 979, column: 46, scope: !2299)
!2303 = !DILocation(line: 979, column: 46, scope: !2299, atomGroup: 25, atomRank: 2)
!2304 = !DILocation(line: 979, column: 42, scope: !2299, atomGroup: 25, atomRank: 1)
!2305 = !DILocation(line: 980, column: 13, scope: !2306)
!2306 = distinct !DILexicalBlock(scope: !2299, file: !3, line: 979, column: 75)
!2307 = !DILocation(line: 981, column: 13, scope: !2306)
!2308 = !DILocation(line: 982, column: 9, scope: !2306)
!2309 = !DILocation(line: 983, column: 9, scope: !2296)
!2310 = !DILocation(line: 984, column: 29, scope: !2296)
!2311 = !DILocation(line: 984, column: 9, scope: !2296)
!2312 = !DILocation(line: 985, column: 9, scope: !2296)
!2313 = !DILocation(line: 986, column: 9, scope: !2296, atomGroup: 26, atomRank: 1)
!2314 = !DILocation(line: 988, column: 1, scope: !2160, atomGroup: 27, atomRank: 1)
!2315 = distinct !DISubprogram(name: "BtlAct_TransformD", scope: !3, file: !3, line: 995, type: !4, scopeLine: 995, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !111, retainedNodes: !2316, keyInstructions: true)
!2316 = !{!2317, !2318, !2319, !2320, !2321, !2328}
!2317 = !DILocalVariable(name: "chr", arg: 1, scope: !2315, file: !3, line: 995, type: !9)
!2318 = !DILocalVariable(name: "phase", arg: 2, scope: !2315, file: !3, line: 995, type: !6)
!2319 = !DILocalVariable(name: "timer", scope: !2315, file: !3, line: 996, type: !708)
!2320 = !DILocalVariable(name: "pose", scope: !2315, file: !3, line: 997, type: !1199)
!2321 = !DILocalVariable(name: "__r2l88", scope: !2322, file: !3, line: 1050, type: !8)
!2322 = distinct !DILexicalBlock(scope: !2323, file: !3, line: 1050, column: 18)
!2323 = distinct !DILexicalBlock(scope: !2324, file: !3, line: 1048, column: 80)
!2324 = distinct !DILexicalBlock(scope: !2325, file: !3, line: 1048, column: 17)
!2325 = distinct !DILexicalBlock(scope: !2326, file: !3, line: 1018, column: 37)
!2326 = distinct !DILexicalBlock(scope: !2327, file: !3, line: 1011, column: 21)
!2327 = distinct !DILexicalBlock(scope: !2315, file: !3, line: 1011, column: 9)
!2328 = !DILocalVariable(name: "__r2l89", scope: !2322, file: !3, line: 1050, type: !9)
!2329 = !DILocation(line: 0, scope: !2315)
!2330 = !DILocation(line: 996, column: 35, scope: !2315, atomGroup: 1, atomRank: 3)
!2331 = !DILocation(line: 996, column: 34, scope: !2315, atomGroup: 1, atomRank: 2)
!2332 = !DILocation(line: 999, column: 15, scope: !2333, atomGroup: 2, atomRank: 1)
!2333 = distinct !DILexicalBlock(scope: !2315, file: !3, line: 999, column: 9)
!2334 = !DILocation(line: 1000, column: 16, scope: !2335, atomGroup: 3, atomRank: 3)
!2335 = distinct !DILexicalBlock(scope: !2333, file: !3, line: 999, column: 21)
!2336 = !DILocation(line: 1000, column: 16, scope: !2335, atomGroup: 3, atomRank: 2)
!2337 = !DILocation(line: 1001, column: 9, scope: !2335)
!2338 = !DILocation(line: 1002, column: 9, scope: !2335)
!2339 = !DILocation(line: 1003, column: 15, scope: !2335)
!2340 = !DILocation(line: 1003, column: 21, scope: !2335, atomGroup: 4, atomRank: 1)
!2341 = !DILocation(line: 1004, column: 15, scope: !2335)
!2342 = !DILocation(line: 1004, column: 21, scope: !2335, atomGroup: 5, atomRank: 1)
!2343 = !DILocation(line: 1005, column: 43, scope: !2335)
!2344 = !DILocation(line: 1005, column: 9, scope: !2335)
!2345 = !DILocation(line: 1006, column: 9, scope: !2335)
!2346 = !DILocation(line: 1007, column: 9, scope: !2335)
!2347 = !DILocation(line: 1008, column: 9, scope: !2335)
!2348 = !DILocation(line: 1009, column: 29, scope: !2335)
!2349 = !DILocation(line: 1009, column: 9, scope: !2335)
!2350 = !DILocation(line: 1011, column: 15, scope: !2327, atomGroup: 6, atomRank: 1)
!2351 = !DILocation(line: 1012, column: 18, scope: !2352)
!2352 = distinct !DILexicalBlock(scope: !2326, file: !3, line: 1012, column: 13)
!2353 = !DILocation(line: 1012, column: 30, scope: !2352, atomGroup: 7, atomRank: 2)
!2354 = !DILocation(line: 1012, column: 30, scope: !2352, atomGroup: 7, atomRank: 1)
!2355 = !DILocation(line: 1013, column: 13, scope: !2356)
!2356 = distinct !DILexicalBlock(scope: !2352, file: !3, line: 1012, column: 36)
!2357 = !DILocation(line: 1014, column: 42, scope: !2356)
!2358 = !DILocation(line: 1014, column: 60, scope: !2356)
!2359 = !DILocation(line: 1014, column: 77, scope: !2356)
!2360 = !DILocation(line: 1014, column: 13, scope: !2356)
!2361 = !DILocation(line: 1015, column: 41, scope: !2356)
!2362 = !DILocation(line: 1015, column: 59, scope: !2356)
!2363 = !DILocation(line: 1015, column: 76, scope: !2356)
!2364 = !DILocation(line: 1015, column: 95, scope: !2356)
!2365 = !DILocation(line: 1016, column: 46, scope: !2356)
!2366 = !DILocation(line: 1016, column: 67, scope: !2356)
!2367 = !DILocation(line: 1016, column: 84, scope: !2356)
!2368 = !DILocation(line: 1015, column: 13, scope: !2356)
!2369 = !DILocation(line: 1017, column: 9, scope: !2356)
!2370 = !DILocation(line: 1018, column: 17, scope: !2326, atomGroup: 8, atomRank: 2)
!2371 = !DILocation(line: 1018, column: 9, scope: !2326, atomGroup: 8, atomRank: 1)
!2372 = !DILocation(line: 1020, column: 17, scope: !2373)
!2373 = distinct !DILexicalBlock(scope: !2325, file: !3, line: 1020, column: 17)
!2374 = !DILocation(line: 1020, column: 17, scope: !2373, atomGroup: 9, atomRank: 2)
!2375 = !DILocation(line: 1020, column: 17, scope: !2373, atomGroup: 9, atomRank: 1)
!2376 = !DILocation(line: 1021, column: 17, scope: !2377)
!2377 = distinct !DILexicalBlock(scope: !2373, file: !3, line: 1020, column: 42)
!2378 = !DILocation(line: 1022, column: 13, scope: !2377)
!2379 = !DILocation(line: 1023, column: 13, scope: !2325)
!2380 = !DILocation(line: 1024, column: 13, scope: !2325)
!2381 = !DILocation(line: 1025, column: 13, scope: !2325, atomGroup: 10, atomRank: 1)
!2382 = !DILocation(line: 1027, column: 17, scope: !2383)
!2383 = distinct !DILexicalBlock(scope: !2325, file: !3, line: 1027, column: 17)
!2384 = !DILocation(line: 1027, column: 17, scope: !2383, atomGroup: 11, atomRank: 2)
!2385 = !DILocation(line: 1027, column: 17, scope: !2383, atomGroup: 11, atomRank: 1)
!2386 = !DILocation(line: 1028, column: 17, scope: !2387)
!2387 = distinct !DILexicalBlock(scope: !2383, file: !3, line: 1027, column: 37)
!2388 = !DILocation(line: 1029, column: 17, scope: !2387)
!2389 = !DILocation(line: 1030, column: 17, scope: !2387)
!2390 = !DILocation(line: 1031, column: 13, scope: !2387)
!2391 = !DILocation(line: 1032, column: 13, scope: !2325)
!2392 = !DILocation(line: 1033, column: 13, scope: !2325)
!2393 = !DILocation(line: 1034, column: 17, scope: !2394)
!2394 = distinct !DILexicalBlock(scope: !2325, file: !3, line: 1034, column: 17)
!2395 = !DILocation(line: 1034, column: 17, scope: !2394, atomGroup: 12, atomRank: 2)
!2396 = !DILocation(line: 1034, column: 17, scope: !2394, atomGroup: 12, atomRank: 1)
!2397 = !DILocation(line: 1034, column: 26, scope: !2394, atomGroup: 13, atomRank: 2)
!2398 = !DILocation(line: 1034, column: 31, scope: !2394, atomGroup: 13, atomRank: 1)
!2399 = !DILocation(line: 1034, column: 61, scope: !2394)
!2400 = !DILocation(line: 1034, column: 34, scope: !2394)
!2401 = !DILocation(line: 1034, column: 34, scope: !2394, atomGroup: 14, atomRank: 2)
!2402 = !DILocation(line: 1034, column: 31, scope: !2394, atomGroup: 14, atomRank: 1)
!2403 = !DILocation(line: 1035, column: 17, scope: !2404)
!2404 = distinct !DILexicalBlock(scope: !2394, file: !3, line: 1034, column: 70)
!2405 = !DILocation(line: 1036, column: 41, scope: !2404)
!2406 = !DILocation(line: 1036, column: 17, scope: !2404)
!2407 = !DILocation(line: 1037, column: 13, scope: !2404)
!2408 = !DILocation(line: 1038, column: 13, scope: !2325)
!2409 = !DILocation(line: 1039, column: 13, scope: !2325, atomGroup: 15, atomRank: 1)
!2410 = !DILocation(line: 1041, column: 17, scope: !2411)
!2411 = distinct !DILexicalBlock(scope: !2325, file: !3, line: 1041, column: 17)
!2412 = !DILocation(line: 1041, column: 17, scope: !2411, atomGroup: 16, atomRank: 2)
!2413 = !DILocation(line: 1041, column: 17, scope: !2411, atomGroup: 16, atomRank: 1)
!2414 = !DILocation(line: 1042, column: 40, scope: !2415)
!2415 = distinct !DILexicalBlock(scope: !2411, file: !3, line: 1041, column: 37)
!2416 = !DILocation(line: 1042, column: 17, scope: !2415)
!2417 = !DILocation(line: 1043, column: 17, scope: !2415)
!2418 = !DILocation(line: 1044, column: 17, scope: !2415)
!2419 = !DILocation(line: 1045, column: 17, scope: !2415)
!2420 = !DILocation(line: 1046, column: 17, scope: !2415)
!2421 = !DILocation(line: 1047, column: 13, scope: !2415)
!2422 = !DILocation(line: 1048, column: 17, scope: !2324)
!2423 = !DILocation(line: 1048, column: 17, scope: !2324, atomGroup: 17, atomRank: 2)
!2424 = !DILocation(line: 1048, column: 41, scope: !2324, atomGroup: 17, atomRank: 1)
!2425 = !DILocation(line: 1048, column: 71, scope: !2324)
!2426 = !DILocation(line: 1048, column: 44, scope: !2324)
!2427 = !DILocation(line: 1048, column: 44, scope: !2324, atomGroup: 18, atomRank: 2)
!2428 = !DILocation(line: 1048, column: 41, scope: !2324, atomGroup: 18, atomRank: 1)
!2429 = !DILocation(line: 1049, column: 17, scope: !2323)
!2430 = !DILocation(line: 1050, column: 78, scope: !2322)
!2431 = !DILocation(line: 1050, column: 43, scope: !2322, atomGroup: 19, atomRank: 2)
!2432 = !DILocation(line: 0, scope: !2322)
!2433 = !DILocation(line: 1050, column: 115, scope: !2322)
!2434 = !DILocation(line: 1051, column: 41, scope: !2323)
!2435 = !DILocation(line: 1051, column: 17, scope: !2323)
!2436 = !DILocation(line: 1052, column: 13, scope: !2323)
!2437 = !DILocation(line: 1053, column: 13, scope: !2325)
!2438 = !DILocation(line: 1054, column: 13, scope: !2325)
!2439 = !DILocation(line: 1055, column: 13, scope: !2325)
!2440 = !DILocation(line: 1056, column: 13, scope: !2325)
!2441 = !DILocation(line: 1057, column: 13, scope: !2325, atomGroup: 21, atomRank: 1)
!2442 = !DILocation(line: 1059, column: 17, scope: !2443)
!2443 = distinct !DILexicalBlock(scope: !2325, file: !3, line: 1059, column: 17)
!2444 = !DILocation(line: 1059, column: 17, scope: !2443, atomGroup: 22, atomRank: 2)
!2445 = !DILocation(line: 1059, column: 17, scope: !2443, atomGroup: 22, atomRank: 1)
!2446 = !DILocation(line: 1060, column: 17, scope: !2447)
!2447 = distinct !DILexicalBlock(scope: !2443, file: !3, line: 1059, column: 37)
!2448 = !DILocation(line: 1061, column: 17, scope: !2447)
!2449 = !DILocation(line: 1062, column: 17, scope: !2447)
!2450 = !DILocation(line: 1063, column: 17, scope: !2447)
!2451 = !DILocation(line: 1064, column: 17, scope: !2447)
!2452 = !DILocation(line: 1065, column: 13, scope: !2447)
!2453 = !DILocation(line: 1066, column: 17, scope: !2454)
!2454 = distinct !DILexicalBlock(scope: !2325, file: !3, line: 1066, column: 17)
!2455 = !DILocation(line: 1066, column: 17, scope: !2454, atomGroup: 23, atomRank: 2)
!2456 = !DILocation(line: 1066, column: 17, scope: !2454, atomGroup: 23, atomRank: 1)
!2457 = !DILocation(line: 1067, column: 17, scope: !2458)
!2458 = distinct !DILexicalBlock(scope: !2454, file: !3, line: 1066, column: 58)
!2459 = !DILocation(line: 1068, column: 13, scope: !2458)
!2460 = !DILocation(line: 1069, column: 17, scope: !2461)
!2461 = distinct !DILexicalBlock(scope: !2325, file: !3, line: 1069, column: 17)
!2462 = !DILocation(line: 1069, column: 17, scope: !2461, atomGroup: 24, atomRank: 2)
!2463 = !DILocation(line: 1069, column: 17, scope: !2461, atomGroup: 24, atomRank: 1)
!2464 = !DILocation(line: 1070, column: 40, scope: !2465)
!2465 = distinct !DILexicalBlock(scope: !2461, file: !3, line: 1069, column: 42)
!2466 = !DILocation(line: 1070, column: 17, scope: !2465)
!2467 = !DILocation(line: 1071, column: 17, scope: !2465)
!2468 = !DILocation(line: 1072, column: 17, scope: !2465)
!2469 = !DILocation(line: 1072, column: 30, scope: !2465, atomGroup: 25, atomRank: 1)
!2470 = !DILocation(line: 1073, column: 37, scope: !2465)
!2471 = !DILocation(line: 1073, column: 17, scope: !2465)
!2472 = !DILocation(line: 1074, column: 13, scope: !2465)
!2473 = !DILocation(line: 1075, column: 13, scope: !2325)
!2474 = !DILocation(line: 1076, column: 13, scope: !2325, atomGroup: 26, atomRank: 1)
!2475 = !DILocation(line: 1078, column: 9, scope: !2326)
!2476 = !DILocation(line: 1079, column: 9, scope: !2326)
!2477 = !DILocation(line: 1080, column: 9, scope: !2326)
!2478 = !DILocation(line: 1082, column: 20, scope: !2479, atomGroup: 27, atomRank: 1)
!2479 = distinct !DILexicalBlock(scope: !2315, file: !3, line: 1082, column: 9)
!2480 = !DILocation(line: 1082, column: 23, scope: !2479)
!2481 = !DILocation(line: 1082, column: 36, scope: !2479, atomGroup: 28, atomRank: 2)
!2482 = !DILocation(line: 1082, column: 20, scope: !2479, atomGroup: 28, atomRank: 1)
!2483 = !DILocation(line: 0, scope: !1708, inlinedAt: !2484)
!2484 = distinct !DILocation(line: 1083, column: 9, scope: !2485)
!2485 = distinct !DILexicalBlock(scope: !2479, file: !3, line: 1082, column: 42)
!2486 = !DILocation(line: 643, column: 5, scope: !1708, inlinedAt: !2484)
!2487 = !DILocation(line: 644, column: 9, scope: !1714, inlinedAt: !2484)
!2488 = !DILocation(line: 644, column: 9, scope: !1714, inlinedAt: !2484, atomGroup: 1, atomRank: 2)
!2489 = !DILocation(line: 644, column: 9, scope: !1714, inlinedAt: !2484, atomGroup: 1, atomRank: 1)
!2490 = !DILocation(line: 645, column: 35, scope: !1712, inlinedAt: !2484, atomGroup: 2, atomRank: 2)
!2491 = !DILocation(line: 0, scope: !1712, inlinedAt: !2484)
!2492 = !DILocation(line: 645, column: 88, scope: !1712, inlinedAt: !2484)
!2493 = !DILocation(line: 646, column: 5, scope: !1713, inlinedAt: !2484)
!2494 = !DILocation(line: 1086, column: 9, scope: !2495)
!2495 = distinct !DILexicalBlock(scope: !2496, file: !3, line: 1085, column: 21)
!2496 = distinct !DILexicalBlock(scope: !2315, file: !3, line: 1085, column: 9)
!2497 = !DILocation(line: 1087, column: 14, scope: !2498)
!2498 = distinct !DILexicalBlock(scope: !2495, file: !3, line: 1087, column: 13)
!2499 = !DILocation(line: 1087, column: 14, scope: !2498, atomGroup: 30, atomRank: 2)
!2500 = !DILocation(line: 1087, column: 42, scope: !2498, atomGroup: 30, atomRank: 1)
!2501 = !DILocation(line: 1087, column: 46, scope: !2498)
!2502 = !DILocation(line: 1087, column: 46, scope: !2498, atomGroup: 31, atomRank: 2)
!2503 = !DILocation(line: 1087, column: 42, scope: !2498, atomGroup: 31, atomRank: 1)
!2504 = !DILocation(line: 1088, column: 13, scope: !2505)
!2505 = distinct !DILexicalBlock(scope: !2498, file: !3, line: 1087, column: 75)
!2506 = !DILocation(line: 1089, column: 13, scope: !2505)
!2507 = !DILocation(line: 1090, column: 9, scope: !2505)
!2508 = !DILocation(line: 1091, column: 9, scope: !2495)
!2509 = !DILocation(line: 1092, column: 9, scope: !2495)
!2510 = !DILocation(line: 1093, column: 9, scope: !2495)
!2511 = !DILocation(line: 1094, column: 29, scope: !2495)
!2512 = !DILocation(line: 1094, column: 9, scope: !2495)
!2513 = !DILocation(line: 1095, column: 9, scope: !2495)
!2514 = !DILocation(line: 1096, column: 9, scope: !2495, atomGroup: 32, atomRank: 1)
!2515 = !DILocation(line: 1098, column: 1, scope: !2315, atomGroup: 33, atomRank: 1)
!2516 = !DISubprogram(name: "BtlChange_RequestObject", scope: !11, file: !11, line: 225, type: !2517, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2517 = !DISubroutineType(types: !2518)
!2518 = !{null, !6, !6, !6, !6, !6}
!2519 = !DISubprogram(name: "BtlPartner_PlayAnim", scope: !11, file: !11, line: 219, type: !489, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2520 = !DISubprogram(name: "BtlPartner_StepAnim", scope: !11, file: !11, line: 220, type: !483, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2521 = !DISubprogram(name: "BtlPartner_Release", scope: !11, file: !11, line: 221, type: !559, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2522 = !DISubprogram(name: "BtlAnim_PassedRatio", scope: !11, file: !11, line: 183, type: !567, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2523 = distinct !DISubprogram(name: "BtlAct_TransformE", scope: !3, file: !3, line: 1104, type: !4, scopeLine: 1104, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !111, retainedNodes: !2524, keyInstructions: true)
!2524 = !{!2525, !2526, !2527, !2528, !2529, !2536}
!2525 = !DILocalVariable(name: "chr", arg: 1, scope: !2523, file: !3, line: 1104, type: !9)
!2526 = !DILocalVariable(name: "phase", arg: 2, scope: !2523, file: !3, line: 1104, type: !6)
!2527 = !DILocalVariable(name: "pose", scope: !2523, file: !3, line: 1105, type: !1199)
!2528 = !DILocalVariable(name: "waiting", scope: !2523, file: !3, line: 1106, type: !6)
!2529 = !DILocalVariable(name: "__r2l90", scope: !2530, file: !3, line: 1151, type: !8)
!2530 = distinct !DILexicalBlock(scope: !2531, file: !3, line: 1151, column: 18)
!2531 = distinct !DILexicalBlock(scope: !2532, file: !3, line: 1149, column: 53)
!2532 = distinct !DILexicalBlock(scope: !2533, file: !3, line: 1149, column: 17)
!2533 = distinct !DILexicalBlock(scope: !2534, file: !3, line: 1130, column: 37)
!2534 = distinct !DILexicalBlock(scope: !2535, file: !3, line: 1122, column: 21)
!2535 = distinct !DILexicalBlock(scope: !2523, file: !3, line: 1122, column: 9)
!2536 = !DILocalVariable(name: "__r2l91", scope: !2530, file: !3, line: 1151, type: !9)
!2537 = !DILocation(line: 0, scope: !2523)
!2538 = !DILocation(line: 1108, column: 15, scope: !2539, atomGroup: 1, atomRank: 1)
!2539 = distinct !DILexicalBlock(scope: !2523, file: !3, line: 1108, column: 9)
!2540 = !DILocation(line: 1109, column: 16, scope: !2541, atomGroup: 2, atomRank: 3)
!2541 = distinct !DILexicalBlock(scope: !2539, file: !3, line: 1108, column: 21)
!2542 = !DILocation(line: 1109, column: 16, scope: !2541, atomGroup: 2, atomRank: 2)
!2543 = !DILocation(line: 1110, column: 9, scope: !2541)
!2544 = !DILocation(line: 1111, column: 9, scope: !2541)
!2545 = !DILocation(line: 1112, column: 15, scope: !2541)
!2546 = !DILocation(line: 1112, column: 21, scope: !2541, atomGroup: 3, atomRank: 1)
!2547 = !DILocation(line: 1113, column: 15, scope: !2541)
!2548 = !DILocation(line: 1113, column: 21, scope: !2541, atomGroup: 4, atomRank: 1)
!2549 = !DILocation(line: 1114, column: 43, scope: !2541)
!2550 = !DILocation(line: 1114, column: 9, scope: !2541)
!2551 = !DILocation(line: 1115, column: 9, scope: !2541)
!2552 = !DILocation(line: 1116, column: 9, scope: !2541)
!2553 = !DILocation(line: 1117, column: 9, scope: !2541)
!2554 = !DILocation(line: 1118, column: 9, scope: !2541)
!2555 = !DILocation(line: 1119, column: 9, scope: !2541)
!2556 = !DILocation(line: 1120, column: 29, scope: !2541)
!2557 = !DILocation(line: 1120, column: 9, scope: !2541)
!2558 = !DILocation(line: 1122, column: 15, scope: !2535, atomGroup: 5, atomRank: 1)
!2559 = !DILocation(line: 1124, column: 18, scope: !2560)
!2560 = distinct !DILexicalBlock(scope: !2534, file: !3, line: 1124, column: 13)
!2561 = !DILocation(line: 1124, column: 30, scope: !2560, atomGroup: 7, atomRank: 2)
!2562 = !DILocation(line: 1124, column: 30, scope: !2560, atomGroup: 7, atomRank: 1)
!2563 = !DILocation(line: 1125, column: 13, scope: !2564)
!2564 = distinct !DILexicalBlock(scope: !2560, file: !3, line: 1124, column: 36)
!2565 = !DILocation(line: 1126, column: 13, scope: !2564)
!2566 = !DILocation(line: 1127, column: 41, scope: !2564)
!2567 = !DILocation(line: 1127, column: 59, scope: !2564)
!2568 = !DILocation(line: 1127, column: 76, scope: !2564)
!2569 = !DILocation(line: 1127, column: 95, scope: !2564)
!2570 = !DILocation(line: 1128, column: 46, scope: !2564)
!2571 = !DILocation(line: 1128, column: 67, scope: !2564)
!2572 = !DILocation(line: 1128, column: 84, scope: !2564)
!2573 = !DILocation(line: 1127, column: 13, scope: !2564)
!2574 = !DILocation(line: 1129, column: 9, scope: !2564)
!2575 = !DILocation(line: 1130, column: 17, scope: !2534, atomGroup: 8, atomRank: 2)
!2576 = !DILocation(line: 1130, column: 9, scope: !2534, atomGroup: 8, atomRank: 1)
!2577 = !DILocation(line: 1132, column: 17, scope: !2578)
!2578 = distinct !DILexicalBlock(scope: !2533, file: !3, line: 1132, column: 17)
!2579 = !DILocation(line: 1132, column: 17, scope: !2578, atomGroup: 9, atomRank: 2)
!2580 = !DILocation(line: 1132, column: 17, scope: !2578, atomGroup: 9, atomRank: 1)
!2581 = !DILocation(line: 1133, column: 17, scope: !2582)
!2582 = distinct !DILexicalBlock(scope: !2578, file: !3, line: 1132, column: 42)
!2583 = !DILocation(line: 1134, column: 13, scope: !2582)
!2584 = !DILocation(line: 1136, column: 17, scope: !2585)
!2585 = distinct !DILexicalBlock(scope: !2533, file: !3, line: 1136, column: 17)
!2586 = !DILocation(line: 1136, column: 17, scope: !2585, atomGroup: 11, atomRank: 2)
!2587 = !DILocation(line: 1136, column: 17, scope: !2585, atomGroup: 11, atomRank: 1)
!2588 = !DILocation(line: 1137, column: 17, scope: !2589)
!2589 = distinct !DILexicalBlock(scope: !2585, file: !3, line: 1136, column: 58)
!2590 = !DILocation(line: 1138, column: 13, scope: !2589)
!2591 = !DILocation(line: 1139, column: 17, scope: !2592)
!2592 = distinct !DILexicalBlock(scope: !2533, file: !3, line: 1139, column: 17)
!2593 = !DILocation(line: 1139, column: 17, scope: !2592, atomGroup: 12, atomRank: 2)
!2594 = !DILocation(line: 1139, column: 17, scope: !2592, atomGroup: 12, atomRank: 1)
!2595 = !DILocation(line: 1140, column: 17, scope: !2596)
!2596 = distinct !DILexicalBlock(scope: !2592, file: !3, line: 1139, column: 58)
!2597 = !DILocation(line: 1141, column: 13, scope: !2596)
!2598 = !DILocation(line: 1142, column: 17, scope: !2599)
!2599 = distinct !DILexicalBlock(scope: !2533, file: !3, line: 1142, column: 17)
!2600 = !DILocation(line: 1142, column: 17, scope: !2599, atomGroup: 13, atomRank: 2)
!2601 = !DILocation(line: 1142, column: 17, scope: !2599, atomGroup: 13, atomRank: 1)
!2602 = !DILocation(line: 1143, column: 17, scope: !2603)
!2603 = distinct !DILexicalBlock(scope: !2599, file: !3, line: 1142, column: 58)
!2604 = !DILocation(line: 1144, column: 13, scope: !2603)
!2605 = !DILocation(line: 1147, column: 13, scope: !2533)
!2606 = !DILocation(line: 1149, column: 44, scope: !2532)
!2607 = !DILocation(line: 1149, column: 17, scope: !2532)
!2608 = !DILocation(line: 1149, column: 17, scope: !2532, atomGroup: 16, atomRank: 2)
!2609 = !DILocation(line: 1149, column: 17, scope: !2532, atomGroup: 16, atomRank: 1)
!2610 = !DILocation(line: 1150, column: 17, scope: !2531)
!2611 = !DILocation(line: 1151, column: 78, scope: !2530)
!2612 = !DILocation(line: 1151, column: 43, scope: !2530, atomGroup: 17, atomRank: 2)
!2613 = !DILocation(line: 0, scope: !2530)
!2614 = !DILocation(line: 1151, column: 115, scope: !2530)
!2615 = !DILocation(line: 1152, column: 41, scope: !2531)
!2616 = !DILocation(line: 1152, column: 17, scope: !2531)
!2617 = !DILocation(line: 1153, column: 13, scope: !2531)
!2618 = !DILocation(line: 1156, column: 17, scope: !2619)
!2619 = distinct !DILexicalBlock(scope: !2533, file: !3, line: 1156, column: 17)
!2620 = !DILocation(line: 1156, column: 17, scope: !2619, atomGroup: 20, atomRank: 2)
!2621 = !DILocation(line: 1156, column: 17, scope: !2619, atomGroup: 20, atomRank: 1)
!2622 = !DILocation(line: 1157, column: 40, scope: !2623)
!2623 = distinct !DILexicalBlock(scope: !2619, file: !3, line: 1156, column: 37)
!2624 = !DILocation(line: 1157, column: 17, scope: !2623)
!2625 = !DILocation(line: 1158, column: 17, scope: !2623)
!2626 = !DILocation(line: 1159, column: 17, scope: !2623)
!2627 = !DILocation(line: 1160, column: 17, scope: !2623)
!2628 = !DILocation(line: 1161, column: 17, scope: !2623)
!2629 = !DILocation(line: 1162, column: 17, scope: !2623)
!2630 = !DILocation(line: 1163, column: 13, scope: !2623)
!2631 = !DILocation(line: 1164, column: 17, scope: !2632)
!2632 = distinct !DILexicalBlock(scope: !2533, file: !3, line: 1164, column: 17)
!2633 = !DILocation(line: 1164, column: 17, scope: !2632, atomGroup: 21, atomRank: 2)
!2634 = !DILocation(line: 1164, column: 17, scope: !2632, atomGroup: 21, atomRank: 1)
!2635 = !DILocation(line: 1165, column: 17, scope: !2636)
!2636 = distinct !DILexicalBlock(scope: !2632, file: !3, line: 1164, column: 42)
!2637 = !DILocation(line: 1165, column: 30, scope: !2636, atomGroup: 22, atomRank: 1)
!2638 = !DILocation(line: 1166, column: 37, scope: !2636)
!2639 = !DILocation(line: 1166, column: 17, scope: !2636)
!2640 = !DILocation(line: 1167, column: 17, scope: !2636)
!2641 = !DILocation(line: 1168, column: 13, scope: !2636)
!2642 = !DILocation(line: 1169, column: 17, scope: !2643)
!2643 = distinct !DILexicalBlock(scope: !2533, file: !3, line: 1169, column: 17)
!2644 = !DILocation(line: 1169, column: 17, scope: !2643, atomGroup: 23, atomRank: 2)
!2645 = !DILocation(line: 1169, column: 17, scope: !2643, atomGroup: 23, atomRank: 1)
!2646 = !DILocation(line: 1170, column: 21, scope: !2647)
!2647 = distinct !DILexicalBlock(scope: !2648, file: !3, line: 1170, column: 21)
!2648 = distinct !DILexicalBlock(scope: !2643, file: !3, line: 1169, column: 58)
!2649 = !DILocation(line: 1170, column: 43, scope: !2647, atomGroup: 24, atomRank: 2)
!2650 = !DILocation(line: 1170, column: 43, scope: !2647, atomGroup: 24, atomRank: 1)
!2651 = !DILocation(line: 1171, column: 21, scope: !2652)
!2652 = distinct !DILexicalBlock(scope: !2647, file: !3, line: 1170, column: 60)
!2653 = !DILocation(line: 1172, column: 21, scope: !2652)
!2654 = !DILocation(line: 1173, column: 21, scope: !2652)
!2655 = !DILocation(line: 1174, column: 17, scope: !2652)
!2656 = !DILocation(line: 1176, column: 17, scope: !2657)
!2657 = distinct !DILexicalBlock(scope: !2533, file: !3, line: 1176, column: 17)
!2658 = !DILocation(line: 1176, column: 17, scope: !2657, atomGroup: 25, atomRank: 2)
!2659 = !DILocation(line: 1176, column: 17, scope: !2657, atomGroup: 25, atomRank: 1)
!2660 = !DILocation(line: 1177, column: 17, scope: !2661)
!2661 = distinct !DILexicalBlock(scope: !2657, file: !3, line: 1176, column: 58)
!2662 = !DILocation(line: 1178, column: 17, scope: !2661)
!2663 = !DILocation(line: 1179, column: 17, scope: !2661)
!2664 = !DILocation(line: 1180, column: 13, scope: !2661)
!2665 = !DILocation(line: 1181, column: 17, scope: !2666)
!2666 = distinct !DILexicalBlock(scope: !2533, file: !3, line: 1181, column: 17)
!2667 = !DILocation(line: 1181, column: 17, scope: !2666, atomGroup: 26, atomRank: 2)
!2668 = !DILocation(line: 1181, column: 17, scope: !2666, atomGroup: 26, atomRank: 1)
!2669 = !DILocation(line: 1182, column: 17, scope: !2670)
!2670 = distinct !DILexicalBlock(scope: !2666, file: !3, line: 1181, column: 58)
!2671 = !DILocation(line: 1183, column: 17, scope: !2670)
!2672 = !DILocation(line: 1184, column: 17, scope: !2670)
!2673 = !DILocation(line: 1185, column: 13, scope: !2670)
!2674 = !DILocation(line: 1186, column: 17, scope: !2675)
!2675 = distinct !DILexicalBlock(scope: !2533, file: !3, line: 1186, column: 17)
!2676 = !DILocation(line: 1186, column: 17, scope: !2675, atomGroup: 27, atomRank: 2)
!2677 = !DILocation(line: 1186, column: 17, scope: !2675, atomGroup: 27, atomRank: 1)
!2678 = !DILocation(line: 1187, column: 17, scope: !2679)
!2679 = distinct !DILexicalBlock(scope: !2675, file: !3, line: 1186, column: 58)
!2680 = !DILocation(line: 1188, column: 17, scope: !2679)
!2681 = !DILocation(line: 1189, column: 13, scope: !2679)
!2682 = !DILocation(line: 1192, column: 9, scope: !2534)
!2683 = !DILocation(line: 1193, column: 9, scope: !2534)
!2684 = !DILocation(line: 1194, column: 9, scope: !2534)
!2685 = !DILocation(line: 1195, column: 9, scope: !2534)
!2686 = !DILocation(line: 1196, column: 9, scope: !2534)
!2687 = !DILocation(line: 1197, column: 25, scope: !2688)
!2688 = distinct !DILexicalBlock(scope: !2534, file: !3, line: 1197, column: 13)
!2689 = !DILocation(line: 1197, column: 25, scope: !2688, atomGroup: 30, atomRank: 2)
!2690 = !DILocation(line: 1197, column: 21, scope: !2688, atomGroup: 30, atomRank: 1)
!2691 = !DILocation(line: 1198, column: 13, scope: !2692)
!2692 = distinct !DILexicalBlock(scope: !2688, file: !3, line: 1197, column: 50)
!2693 = !DILocation(line: 1199, column: 9, scope: !2692)
!2694 = !DILocation(line: 1197, column: 21, scope: !2688, atomGroup: 29, atomRank: 1)
!2695 = !DILocation(line: 1201, column: 23, scope: !2696)
!2696 = distinct !DILexicalBlock(scope: !2523, file: !3, line: 1201, column: 9)
!2697 = !DILocation(line: 1201, column: 36, scope: !2696, atomGroup: 32, atomRank: 2)
!2698 = !DILocation(line: 1201, column: 20, scope: !2696, atomGroup: 32, atomRank: 1)
!2699 = !DILocation(line: 0, scope: !1708, inlinedAt: !2700)
!2700 = distinct !DILocation(line: 1202, column: 9, scope: !2701)
!2701 = distinct !DILexicalBlock(scope: !2696, file: !3, line: 1201, column: 42)
!2702 = !DILocation(line: 643, column: 5, scope: !1708, inlinedAt: !2700)
!2703 = !DILocation(line: 644, column: 9, scope: !1714, inlinedAt: !2700)
!2704 = !DILocation(line: 644, column: 9, scope: !1714, inlinedAt: !2700, atomGroup: 1, atomRank: 2)
!2705 = !DILocation(line: 644, column: 9, scope: !1714, inlinedAt: !2700, atomGroup: 1, atomRank: 1)
!2706 = !DILocation(line: 645, column: 35, scope: !1712, inlinedAt: !2700, atomGroup: 2, atomRank: 2)
!2707 = !DILocation(line: 0, scope: !1712, inlinedAt: !2700)
!2708 = !DILocation(line: 645, column: 88, scope: !1712, inlinedAt: !2700)
!2709 = !DILocation(line: 646, column: 5, scope: !1713, inlinedAt: !2700)
!2710 = !DILocation(line: 1205, column: 9, scope: !2711)
!2711 = distinct !DILexicalBlock(scope: !2712, file: !3, line: 1204, column: 21)
!2712 = distinct !DILexicalBlock(scope: !2523, file: !3, line: 1204, column: 9)
!2713 = !DILocation(line: 1206, column: 29, scope: !2711)
!2714 = !DILocation(line: 1206, column: 9, scope: !2711)
!2715 = !DILocation(line: 1207, column: 9, scope: !2711)
!2716 = !DILocation(line: 1208, column: 9, scope: !2711, atomGroup: 34, atomRank: 1)
!2717 = !DILocation(line: 1210, column: 1, scope: !2523, atomGroup: 35, atomRank: 1)
!2718 = !DISubprogram(name: "BtlAct_GetHeight", scope: !11, file: !11, line: 203, type: !503, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2719 = !DILocation(line: 0, scope: !2)
!2720 = !DILocation(line: 1221, column: 57, scope: !295, atomGroup: 1, atomRank: 2)
!2721 = !DILocation(line: 0, scope: !295)
!2722 = !DILocation(line: 1221, column: 68, scope: !295, atomGroup: 2, atomRank: 2)
!2723 = !DILocation(line: 1221, column: 99, scope: !295, atomGroup: 3, atomRank: 2)
!2724 = !DILocation(line: 1221, column: 120, scope: !295, atomGroup: 4, atomRank: 2)
!2725 = !DILocation(line: 1222, column: 13, scope: !302, atomGroup: 5, atomRank: 1)
!2726 = !DILocation(line: 1222, column: 27, scope: !302, atomGroup: 7, atomRank: 2)
!2727 = !DILocation(line: 0, scope: !302)
!2728 = !DILocation(line: 1222, column: 30, scope: !302, atomGroup: 7, atomRank: 1)
!2729 = !DILocation(line: 1222, column: 35, scope: !302)
!2730 = !DILocation(line: 1222, column: 33, scope: !302, atomGroup: 8, atomRank: 2)
!2731 = !DILocation(line: 1222, column: 42, scope: !302, atomGroup: 8, atomRank: 1)
!2732 = !DILocation(line: 1222, column: 47, scope: !302)
!2733 = !DILocation(line: 1222, column: 45, scope: !302, atomGroup: 9, atomRank: 2)
!2734 = !DILocation(line: 1222, column: 56, scope: !302, atomGroup: 9, atomRank: 1)
!2735 = !DILocation(line: 1222, column: 62, scope: !302)
!2736 = !DILocation(line: 1222, column: 61, scope: !302)
!2737 = !DILocation(line: 1222, column: 69, scope: !302, atomGroup: 10, atomRank: 2)
!2738 = !DILocation(line: 1222, column: 73, scope: !302, atomGroup: 10, atomRank: 1)
!2739 = !DILocation(line: 1223, column: 43, scope: !300)
!2740 = !DILocation(line: 1223, column: 43, scope: !300, atomGroup: 12, atomRank: 2)
!2741 = !DILocation(line: 0, scope: !300)
!2742 = !DILocation(line: 1223, column: 86, scope: !300)
!2743 = !DILocation(line: 1223, column: 86, scope: !300, atomGroup: 13, atomRank: 2)
!2744 = !DILocation(line: 1223, column: 127, scope: !300)
!2745 = !DILocation(line: 1223, column: 127, scope: !300, atomGroup: 14, atomRank: 2)
!2746 = !DILocation(line: 1223, column: 217, scope: !300)
!2747 = !DILocation(line: 1223, column: 217, scope: !300, atomGroup: 17, atomRank: 2)
!2748 = !DILocation(line: 1223, column: 254, scope: !300, atomGroup: 18, atomRank: 2)
!2749 = !DILocation(line: 1223, column: 360, scope: !300)
!2750 = !DILocation(line: 1223, column: 466, scope: !301)
!2751 = !DILocation(line: 1223, column: 473, scope: !301, atomGroup: 21, atomRank: 1)
!2752 = !DILocation(line: 1223, column: 478, scope: !301)
!2753 = !DILocation(line: 1223, column: 485, scope: !301, atomGroup: 22, atomRank: 1)
!2754 = !DILocation(line: 1223, column: 488, scope: !301)
!2755 = !DILocation(line: 1223, column: 497, scope: !301, atomGroup: 23, atomRank: 1)
!2756 = !DILocation(line: 1224, column: 6, scope: !301)
!2757 = !DILocation(line: 1226, column: 15, scope: !315, atomGroup: 24, atomRank: 1)
!2758 = !DILocation(line: 1227, column: 9, scope: !314)
!2759 = !DILocation(line: 1228, column: 9, scope: !314)
!2760 = !DILocation(line: 1228, column: 30, scope: !314)
!2761 = !DILocation(line: 1228, column: 36, scope: !314, atomGroup: 25, atomRank: 1)
!2762 = !DILocation(line: 1229, column: 9, scope: !314)
!2763 = !DILocation(line: 1229, column: 30, scope: !314)
!2764 = !DILocation(line: 1229, column: 36, scope: !314, atomGroup: 26, atomRank: 1)
!2765 = !DILocation(line: 0, scope: !313)
!2766 = !DILocation(line: 1230, column: 69, scope: !313)
!2767 = !DILocation(line: 1230, column: 94, scope: !313)
!2768 = !DILocation(line: 1230, column: 94, scope: !313, atomGroup: 28, atomRank: 2)
!2769 = !DILocation(line: 1230, column: 128, scope: !313)
!2770 = !DILocation(line: 1231, column: 9, scope: !314)
!2771 = !DILocation(line: 1232, column: 9, scope: !314)
!2772 = !DILocation(line: 1233, column: 9, scope: !314)
!2773 = !DILocation(line: 1234, column: 29, scope: !314)
!2774 = !DILocation(line: 1234, column: 9, scope: !314)
!2775 = !DILocation(line: 1236, column: 15, scope: !324, atomGroup: 30, atomRank: 1)
!2776 = !DILocation(line: 1237, column: 18, scope: !2777)
!2777 = distinct !DILexicalBlock(scope: !323, file: !3, line: 1237, column: 13)
!2778 = !DILocation(line: 1237, column: 30, scope: !2777, atomGroup: 31, atomRank: 2)
!2779 = !DILocation(line: 1237, column: 30, scope: !2777, atomGroup: 31, atomRank: 1)
!2780 = !DILocation(line: 1238, column: 13, scope: !2781)
!2781 = distinct !DILexicalBlock(scope: !2777, file: !3, line: 1237, column: 36)
!2782 = !DILocation(line: 1239, column: 42, scope: !2781)
!2783 = !DILocation(line: 1239, column: 60, scope: !2781)
!2784 = !DILocation(line: 1239, column: 77, scope: !2781)
!2785 = !DILocation(line: 1239, column: 99, scope: !2781)
!2786 = !DILocation(line: 1239, column: 13, scope: !2781)
!2787 = !DILocation(line: 1240, column: 41, scope: !2781)
!2788 = !DILocation(line: 1240, column: 59, scope: !2781)
!2789 = !DILocation(line: 1240, column: 76, scope: !2781)
!2790 = !DILocation(line: 1240, column: 95, scope: !2781)
!2791 = !DILocation(line: 1241, column: 46, scope: !2781)
!2792 = !DILocation(line: 1241, column: 67, scope: !2781)
!2793 = !DILocation(line: 1241, column: 84, scope: !2781)
!2794 = !DILocation(line: 1240, column: 13, scope: !2781)
!2795 = !DILocation(line: 1242, column: 9, scope: !2781)
!2796 = !DILocation(line: 1243, column: 17, scope: !323, atomGroup: 32, atomRank: 2)
!2797 = !DILocation(line: 1243, column: 9, scope: !323, atomGroup: 32, atomRank: 1)
!2798 = !DILocation(line: 1245, column: 13, scope: !322)
!2799 = !DILocation(line: 1246, column: 17, scope: !2800)
!2800 = distinct !DILexicalBlock(scope: !322, file: !3, line: 1246, column: 17)
!2801 = !DILocation(line: 1246, column: 42, scope: !2800, atomGroup: 33, atomRank: 2)
!2802 = !DILocation(line: 1246, column: 42, scope: !2800, atomGroup: 33, atomRank: 1)
!2803 = !DILocation(line: 1247, column: 17, scope: !2804)
!2804 = distinct !DILexicalBlock(scope: !2800, file: !3, line: 1246, column: 59)
!2805 = !DILocation(line: 1248, column: 13, scope: !2804)
!2806 = !DILocation(line: 1249, column: 17, scope: !2807)
!2807 = distinct !DILexicalBlock(scope: !2800, file: !3, line: 1248, column: 20)
!2808 = !DILocation(line: 1253, column: 17, scope: !2809)
!2809 = distinct !DILexicalBlock(scope: !322, file: !3, line: 1253, column: 17)
!2810 = !DILocation(line: 1253, column: 17, scope: !2809, atomGroup: 35, atomRank: 2)
!2811 = !DILocation(line: 1253, column: 17, scope: !2809, atomGroup: 35, atomRank: 1)
!2812 = !DILocation(line: 1254, column: 17, scope: !2813)
!2813 = distinct !DILexicalBlock(scope: !2809, file: !3, line: 1253, column: 42)
!2814 = !DILocation(line: 1255, column: 48, scope: !2815)
!2815 = distinct !DILexicalBlock(scope: !2813, file: !3, line: 1255, column: 21)
!2816 = !DILocation(line: 1255, column: 21, scope: !2815)
!2817 = !DILocation(line: 1255, column: 21, scope: !2815, atomGroup: 36, atomRank: 2)
!2818 = !DILocation(line: 1255, column: 21, scope: !2815, atomGroup: 36, atomRank: 1)
!2819 = !DILocation(line: 1256, column: 25, scope: !2820)
!2820 = distinct !DILexicalBlock(scope: !2821, file: !3, line: 1256, column: 25)
!2821 = distinct !DILexicalBlock(scope: !2815, file: !3, line: 1255, column: 57)
!2822 = !DILocation(line: 1256, column: 48, scope: !2820, atomGroup: 37, atomRank: 2)
!2823 = !DILocation(line: 0, scope: !2820)
!2824 = !DILocation(line: 1261, column: 21, scope: !2821)
!2825 = !DILocation(line: 1262, column: 45, scope: !2821)
!2826 = !DILocation(line: 1262, column: 21, scope: !2821)
!2827 = !DILocation(line: 1263, column: 17, scope: !2821)
!2828 = !DILocation(line: 1265, column: 17, scope: !2829)
!2829 = distinct !DILexicalBlock(scope: !2809, file: !3, line: 1264, column: 20)
!2830 = !DILocation(line: 1267, column: 13, scope: !322)
!2831 = !DILocation(line: 1268, column: 13, scope: !322, atomGroup: 38, atomRank: 1)
!2832 = !DILocation(line: 1271, column: 17, scope: !321)
!2833 = !DILocation(line: 1271, column: 17, scope: !321, atomGroup: 39, atomRank: 2)
!2834 = !DILocation(line: 1271, column: 17, scope: !321, atomGroup: 39, atomRank: 1)
!2835 = !DILocation(line: 1272, column: 40, scope: !320)
!2836 = !DILocation(line: 1272, column: 17, scope: !320)
!2837 = !DILocation(line: 1273, column: 44, scope: !319, atomGroup: 40, atomRank: 2)
!2838 = !DILocation(line: 0, scope: !319)
!2839 = !DILocation(line: 1273, column: 95, scope: !319)
!2840 = !DILocation(line: 1274, column: 59, scope: !2841)
!2841 = distinct !DILexicalBlock(scope: !320, file: !3, line: 1274, column: 21)
!2842 = !DILocation(line: 1274, column: 21, scope: !2841)
!2843 = !DILocation(line: 1274, column: 21, scope: !2841, atomGroup: 42, atomRank: 2)
!2844 = !DILocation(line: 1274, column: 21, scope: !2841, atomGroup: 42, atomRank: 1)
!2845 = !DILocation(line: 1275, column: 21, scope: !2846)
!2846 = distinct !DILexicalBlock(scope: !2841, file: !3, line: 1274, column: 75)
!2847 = !DILocation(line: 1276, column: 17, scope: !2846)
!2848 = !DILocation(line: 1277, column: 17, scope: !320)
!2849 = !DILocation(line: 1278, column: 17, scope: !320)
!2850 = !DILocation(line: 1279, column: 21, scope: !2851)
!2851 = distinct !DILexicalBlock(scope: !320, file: !3, line: 1279, column: 21)
!2852 = !DILocation(line: 1279, column: 44, scope: !2851, atomGroup: 43, atomRank: 2)
!2853 = !DILocation(line: 0, scope: !2851)
!2854 = !DILocation(line: 1285, column: 17, scope: !2855)
!2855 = distinct !DILexicalBlock(scope: !322, file: !3, line: 1285, column: 17)
!2856 = !DILocation(line: 1285, column: 40, scope: !2855, atomGroup: 44, atomRank: 2)
!2857 = !DILocation(line: 0, scope: !2855)
!2858 = !DILocation(line: 1290, column: 17, scope: !329)
!2859 = !DILocation(line: 1290, column: 17, scope: !329, atomGroup: 45, atomRank: 2)
!2860 = !DILocation(line: 1290, column: 41, scope: !329, atomGroup: 45, atomRank: 1)
!2861 = !DILocation(line: 1290, column: 71, scope: !329)
!2862 = !DILocation(line: 1290, column: 44, scope: !329)
!2863 = !DILocation(line: 1290, column: 44, scope: !329, atomGroup: 46, atomRank: 2)
!2864 = !DILocation(line: 1290, column: 41, scope: !329, atomGroup: 46, atomRank: 1)
!2865 = !DILocation(line: 1291, column: 17, scope: !328)
!2866 = !DILocation(line: 1292, column: 79, scope: !327)
!2867 = !DILocation(line: 1292, column: 44, scope: !327, atomGroup: 47, atomRank: 2)
!2868 = !DILocation(line: 0, scope: !327)
!2869 = !DILocation(line: 1292, column: 117, scope: !327)
!2870 = !DILocation(line: 1293, column: 41, scope: !328)
!2871 = !DILocation(line: 1293, column: 17, scope: !328)
!2872 = !DILocation(line: 1294, column: 13, scope: !328)
!2873 = !DILocation(line: 1295, column: 13, scope: !322)
!2874 = !DILocation(line: 1296, column: 13, scope: !322)
!2875 = !DILocation(line: 1297, column: 13, scope: !322)
!2876 = !DILocation(line: 1298, column: 13, scope: !322, atomGroup: 49, atomRank: 1)
!2877 = !DILocation(line: 1303, column: 17, scope: !2878)
!2878 = distinct !DILexicalBlock(scope: !322, file: !3, line: 1303, column: 17)
!2879 = !DILocation(line: 1303, column: 43, scope: !2878)
!2880 = !DILocation(line: 1303, column: 62, scope: !2878)
!2881 = !DILocation(line: 1303, column: 49, scope: !2878, atomGroup: 50, atomRank: 2)
!2882 = !DILocation(line: 1303, column: 49, scope: !2878, atomGroup: 50, atomRank: 1)
!2883 = !DILocation(line: 1305, column: 17, scope: !2884)
!2884 = distinct !DILexicalBlock(scope: !322, file: !3, line: 1305, column: 17)
!2885 = !DILocation(line: 1305, column: 17, scope: !2884, atomGroup: 52, atomRank: 2)
!2886 = !DILocation(line: 1305, column: 17, scope: !2884, atomGroup: 52, atomRank: 1)
!2887 = !DILocation(line: 1306, column: 17, scope: !2888)
!2888 = distinct !DILexicalBlock(scope: !2884, file: !3, line: 1305, column: 37)
!2889 = !DILocation(line: 1307, column: 17, scope: !2888)
!2890 = !DILocation(line: 1308, column: 17, scope: !2888)
!2891 = !DILocation(line: 1309, column: 17, scope: !2888)
!2892 = !DILocation(line: 1310, column: 17, scope: !2888)
!2893 = !DILocation(line: 1311, column: 21, scope: !2894)
!2894 = distinct !DILexicalBlock(scope: !2888, file: !3, line: 1311, column: 21)
!2895 = !DILocation(line: 1311, column: 44, scope: !2894, atomGroup: 53, atomRank: 2)
!2896 = !DILocation(line: 0, scope: !2894)
!2897 = !DILocation(line: 1317, column: 17, scope: !2898)
!2898 = distinct !DILexicalBlock(scope: !322, file: !3, line: 1317, column: 17)
!2899 = !DILocation(line: 1317, column: 17, scope: !2898, atomGroup: 54, atomRank: 2)
!2900 = !DILocation(line: 1317, column: 17, scope: !2898, atomGroup: 54, atomRank: 1)
!2901 = !DILocation(line: 1318, column: 17, scope: !2902)
!2902 = distinct !DILexicalBlock(scope: !2898, file: !3, line: 1317, column: 58)
!2903 = !DILocation(line: 1319, column: 13, scope: !2902)
!2904 = !DILocation(line: 1320, column: 17, scope: !2905)
!2905 = distinct !DILexicalBlock(scope: !322, file: !3, line: 1320, column: 17)
!2906 = !DILocation(line: 1320, column: 17, scope: !2905, atomGroup: 55, atomRank: 2)
!2907 = !DILocation(line: 1320, column: 17, scope: !2905, atomGroup: 55, atomRank: 1)
!2908 = !DILocation(line: 1321, column: 40, scope: !2909)
!2909 = distinct !DILexicalBlock(scope: !2905, file: !3, line: 1320, column: 42)
!2910 = !DILocation(line: 1321, column: 17, scope: !2909)
!2911 = !DILocation(line: 1322, column: 17, scope: !2909)
!2912 = !DILocation(line: 1323, column: 17, scope: !2909)
!2913 = !DILocation(line: 1323, column: 30, scope: !2909, atomGroup: 56, atomRank: 1)
!2914 = !DILocation(line: 1324, column: 37, scope: !2909)
!2915 = !DILocation(line: 1324, column: 17, scope: !2909)
!2916 = !DILocation(line: 1325, column: 13, scope: !2909)
!2917 = !DILocation(line: 1326, column: 13, scope: !322)
!2918 = !DILocation(line: 1327, column: 13, scope: !322, atomGroup: 57, atomRank: 1)
!2919 = !DILocation(line: 1329, column: 9, scope: !323)
!2920 = !DILocation(line: 1330, column: 9, scope: !323)
!2921 = !DILocation(line: 1331, column: 9, scope: !323)
!2922 = !DILocation(line: 1333, column: 20, scope: !2923, atomGroup: 58, atomRank: 1)
!2923 = distinct !DILexicalBlock(scope: !2, file: !3, line: 1333, column: 9)
!2924 = !DILocation(line: 1333, column: 23, scope: !2923)
!2925 = !DILocation(line: 1333, column: 36, scope: !2923, atomGroup: 59, atomRank: 2)
!2926 = !DILocation(line: 1333, column: 20, scope: !2923, atomGroup: 59, atomRank: 1)
!2927 = !DILocation(line: 0, scope: !1708, inlinedAt: !2928)
!2928 = distinct !DILocation(line: 1334, column: 9, scope: !2929)
!2929 = distinct !DILexicalBlock(scope: !2923, file: !3, line: 1333, column: 42)
!2930 = !DILocation(line: 643, column: 5, scope: !1708, inlinedAt: !2928)
!2931 = !DILocation(line: 644, column: 9, scope: !1714, inlinedAt: !2928)
!2932 = !DILocation(line: 644, column: 9, scope: !1714, inlinedAt: !2928, atomGroup: 1, atomRank: 2)
!2933 = !DILocation(line: 644, column: 9, scope: !1714, inlinedAt: !2928, atomGroup: 1, atomRank: 1)
!2934 = !DILocation(line: 645, column: 35, scope: !1712, inlinedAt: !2928, atomGroup: 2, atomRank: 2)
!2935 = !DILocation(line: 0, scope: !1712, inlinedAt: !2928)
!2936 = !DILocation(line: 645, column: 88, scope: !1712, inlinedAt: !2928)
!2937 = !DILocation(line: 646, column: 5, scope: !1713, inlinedAt: !2928)
!2938 = !DILocation(line: 1337, column: 9, scope: !2939)
!2939 = distinct !DILexicalBlock(scope: !2940, file: !3, line: 1336, column: 21)
!2940 = distinct !DILexicalBlock(scope: !2, file: !3, line: 1336, column: 9)
!2941 = !DILocation(line: 1338, column: 14, scope: !2942)
!2942 = distinct !DILexicalBlock(scope: !2939, file: !3, line: 1338, column: 13)
!2943 = !DILocation(line: 1338, column: 14, scope: !2942, atomGroup: 61, atomRank: 2)
!2944 = !DILocation(line: 1338, column: 42, scope: !2942, atomGroup: 61, atomRank: 1)
!2945 = !DILocation(line: 1338, column: 46, scope: !2942)
!2946 = !DILocation(line: 1338, column: 46, scope: !2942, atomGroup: 62, atomRank: 2)
!2947 = !DILocation(line: 1338, column: 42, scope: !2942, atomGroup: 62, atomRank: 1)
!2948 = !DILocation(line: 1339, column: 13, scope: !2949)
!2949 = distinct !DILexicalBlock(scope: !2942, file: !3, line: 1338, column: 75)
!2950 = !DILocation(line: 1340, column: 13, scope: !2949)
!2951 = !DILocation(line: 1341, column: 9, scope: !2949)
!2952 = !DILocation(line: 1342, column: 9, scope: !2939)
!2953 = !DILocation(line: 1343, column: 9, scope: !2939)
!2954 = !DILocation(line: 1344, column: 9, scope: !2939)
!2955 = !DILocation(line: 1345, column: 29, scope: !2939)
!2956 = !DILocation(line: 1345, column: 9, scope: !2939)
!2957 = !DILocation(line: 1346, column: 9, scope: !2939)
!2958 = !DILocation(line: 1347, column: 9, scope: !2939, atomGroup: 63, atomRank: 1)
!2959 = !DILocation(line: 1349, column: 1, scope: !2, atomGroup: 64, atomRank: 1)
!2960 = !DISubprogram(name: "Port_FusionStageLog", scope: !3, file: !3, line: 1220, type: !2961, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2961 = !DISubroutineType(types: !2962)
!2962 = !{null, !2963, !8, !8, !8, !8, !8, !8, !8, !8}
!2963 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2964, size: 64)
!2964 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !285)
!2965 = !DISubprogram(name: "BtlMember_HasAbilityOf", scope: !11, file: !11, line: 210, type: !1383, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2966 = !DISubprogram(name: "BtlPartner_SetFlag80", scope: !11, file: !11, line: 222, type: !489, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2967 = distinct !DISubprogram(name: "BtlAct_SwitchLeave", scope: !3, file: !3, line: 1356, type: !4, scopeLine: 1356, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !111, retainedNodes: !2968, keyInstructions: true)
!2968 = !{!2969, !2970, !2971, !2972, !2976, !2977, !2978, !2985}
!2969 = !DILocalVariable(name: "chr", arg: 1, scope: !2967, file: !3, line: 1356, type: !9)
!2970 = !DILocalVariable(name: "phase", arg: 2, scope: !2967, file: !3, line: 1356, type: !6)
!2971 = !DILocalVariable(name: "timer", scope: !2967, file: !3, line: 1357, type: !708)
!2972 = !DILocalVariable(name: "__r2l108", scope: !2973, file: !3, line: 1364, type: !34)
!2973 = distinct !DILexicalBlock(scope: !2974, file: !3, line: 1364, column: 10)
!2974 = distinct !DILexicalBlock(scope: !2975, file: !3, line: 1359, column: 21)
!2975 = distinct !DILexicalBlock(scope: !2967, file: !3, line: 1359, column: 9)
!2976 = !DILocalVariable(name: "__r2l109", scope: !2973, file: !3, line: 1364, type: !34)
!2977 = !DILocalVariable(name: "__r2l110", scope: !2973, file: !3, line: 1364, type: !9)
!2978 = !DILocalVariable(name: "__r2l111", scope: !2979, file: !3, line: 1382, type: !6)
!2979 = distinct !DILexicalBlock(scope: !2980, file: !3, line: 1382, column: 18)
!2980 = distinct !DILexicalBlock(scope: !2981, file: !3, line: 1378, column: 42)
!2981 = distinct !DILexicalBlock(scope: !2982, file: !3, line: 1378, column: 17)
!2982 = distinct !DILexicalBlock(scope: !2983, file: !3, line: 1376, column: 37)
!2983 = distinct !DILexicalBlock(scope: !2984, file: !3, line: 1370, column: 21)
!2984 = distinct !DILexicalBlock(scope: !2967, file: !3, line: 1370, column: 9)
!2985 = !DILocalVariable(name: "__r2l112", scope: !2979, file: !3, line: 1382, type: !9)
!2986 = !DILocation(line: 0, scope: !2967)
!2987 = !DILocation(line: 1357, column: 35, scope: !2967, atomGroup: 1, atomRank: 3)
!2988 = !DILocation(line: 1357, column: 34, scope: !2967, atomGroup: 1, atomRank: 2)
!2989 = !DILocation(line: 1359, column: 15, scope: !2975, atomGroup: 2, atomRank: 1)
!2990 = !DILocation(line: 1360, column: 9, scope: !2974)
!2991 = !DILocation(line: 1361, column: 9, scope: !2974)
!2992 = !DILocation(line: 1362, column: 9, scope: !2974)
!2993 = !DILocation(line: 1362, column: 30, scope: !2974)
!2994 = !DILocation(line: 1362, column: 36, scope: !2974, atomGroup: 3, atomRank: 1)
!2995 = !DILocation(line: 1363, column: 9, scope: !2974)
!2996 = !DILocation(line: 1363, column: 30, scope: !2974)
!2997 = !DILocation(line: 1363, column: 36, scope: !2974, atomGroup: 4, atomRank: 1)
!2998 = !DILocation(line: 0, scope: !2973)
!2999 = !DILocation(line: 1364, column: 69, scope: !2973)
!3000 = !DILocation(line: 1364, column: 94, scope: !2973)
!3001 = !DILocation(line: 1364, column: 94, scope: !2973, atomGroup: 6, atomRank: 2)
!3002 = !DILocation(line: 1364, column: 128, scope: !2973)
!3003 = !DILocation(line: 1365, column: 9, scope: !2974)
!3004 = !DILocation(line: 1366, column: 9, scope: !2974)
!3005 = !DILocation(line: 1367, column: 9, scope: !2974)
!3006 = !DILocation(line: 1368, column: 9, scope: !2974)
!3007 = !DILocation(line: 1370, column: 15, scope: !2984, atomGroup: 8, atomRank: 1)
!3008 = !DILocation(line: 1371, column: 18, scope: !3009)
!3009 = distinct !DILexicalBlock(scope: !2983, file: !3, line: 1371, column: 13)
!3010 = !DILocation(line: 1371, column: 30, scope: !3009, atomGroup: 9, atomRank: 2)
!3011 = !DILocation(line: 1371, column: 30, scope: !3009, atomGroup: 9, atomRank: 1)
!3012 = !DILocation(line: 1372, column: 13, scope: !3013)
!3013 = distinct !DILexicalBlock(scope: !3009, file: !3, line: 1371, column: 36)
!3014 = !DILocation(line: 1373, column: 41, scope: !3013)
!3015 = !DILocation(line: 1373, column: 54, scope: !3013)
!3016 = !DILocation(line: 1373, column: 72, scope: !3013)
!3017 = !DILocation(line: 1373, column: 92, scope: !3013)
!3018 = !DILocation(line: 1374, column: 41, scope: !3013)
!3019 = !DILocation(line: 1374, column: 63, scope: !3013)
!3020 = !DILocation(line: 1374, column: 81, scope: !3013)
!3021 = !DILocation(line: 1373, column: 13, scope: !3013)
!3022 = !DILocation(line: 1375, column: 9, scope: !3013)
!3023 = !DILocation(line: 1376, column: 17, scope: !2983, atomGroup: 10, atomRank: 2)
!3024 = !DILocation(line: 1376, column: 9, scope: !2983, atomGroup: 10, atomRank: 1)
!3025 = !DILocation(line: 1378, column: 17, scope: !2981)
!3026 = !DILocation(line: 1378, column: 17, scope: !2981, atomGroup: 11, atomRank: 2)
!3027 = !DILocation(line: 1378, column: 17, scope: !2981, atomGroup: 11, atomRank: 1)
!3028 = !DILocation(line: 1379, column: 17, scope: !2980)
!3029 = !DILocation(line: 1380, column: 17, scope: !2980)
!3030 = !DILocation(line: 1381, column: 17, scope: !2980)
!3031 = !DILocation(line: 1382, column: 44, scope: !2979, atomGroup: 12, atomRank: 2)
!3032 = !DILocation(line: 0, scope: !2979)
!3033 = !DILocation(line: 1382, column: 103, scope: !2979)
!3034 = !DILocation(line: 1383, column: 13, scope: !2980)
!3035 = !DILocation(line: 1384, column: 13, scope: !2982)
!3036 = !DILocation(line: 1385, column: 13, scope: !2982, atomGroup: 14, atomRank: 1)
!3037 = !DILocation(line: 1387, column: 13, scope: !2982)
!3038 = !DILocation(line: 1388, column: 13, scope: !2982)
!3039 = !DILocation(line: 1389, column: 13, scope: !2982)
!3040 = !DILocation(line: 1390, column: 13, scope: !2982)
!3041 = !DILocation(line: 1391, column: 17, scope: !3042)
!3042 = distinct !DILexicalBlock(scope: !2982, file: !3, line: 1391, column: 17)
!3043 = !DILocation(line: 1391, column: 17, scope: !3042, atomGroup: 15, atomRank: 2)
!3044 = !DILocation(line: 1391, column: 17, scope: !3042, atomGroup: 15, atomRank: 1)
!3045 = !DILocation(line: 1391, column: 26, scope: !3042, atomGroup: 16, atomRank: 2)
!3046 = !DILocation(line: 1391, column: 26, scope: !3042, atomGroup: 16, atomRank: 1)
!3047 = !DILocation(line: 1392, column: 17, scope: !3048)
!3048 = distinct !DILexicalBlock(scope: !3042, file: !3, line: 1391, column: 32)
!3049 = !DILocation(line: 1393, column: 13, scope: !3048)
!3050 = !DILocation(line: 1394, column: 17, scope: !3051)
!3051 = distinct !DILexicalBlock(scope: !3042, file: !3, line: 1393, column: 20)
!3052 = !DILocation(line: 1396, column: 17, scope: !3053)
!3053 = distinct !DILexicalBlock(scope: !2982, file: !3, line: 1396, column: 17)
!3054 = !DILocation(line: 1396, column: 24, scope: !3053, atomGroup: 17, atomRank: 2)
!3055 = !DILocation(line: 1396, column: 24, scope: !3053, atomGroup: 17, atomRank: 1)
!3056 = !DILocation(line: 1397, column: 17, scope: !3057)
!3057 = distinct !DILexicalBlock(scope: !3053, file: !3, line: 1396, column: 31)
!3058 = !DILocation(line: 1398, column: 17, scope: !3057)
!3059 = !DILocation(line: 1400, column: 17, scope: !3060)
!3060 = distinct !DILexicalBlock(scope: !2982, file: !3, line: 1400, column: 17)
!3061 = !DILocation(line: 1399, column: 13, scope: !3057)
!3062 = !DILocation(line: 1400, column: 24, scope: !3060, atomGroup: 18, atomRank: 2)
!3063 = !DILocation(line: 1400, column: 24, scope: !3060, atomGroup: 18, atomRank: 1)
!3064 = !DILocation(line: 1401, column: 17, scope: !3065)
!3065 = distinct !DILexicalBlock(scope: !3060, file: !3, line: 1400, column: 31)
!3066 = !DILocation(line: 1403, column: 17, scope: !3067)
!3067 = distinct !DILexicalBlock(scope: !2982, file: !3, line: 1403, column: 17)
!3068 = !DILocation(line: 1403, column: 24, scope: !3067, atomGroup: 19, atomRank: 2)
!3069 = !DILocation(line: 1403, column: 30, scope: !3067, atomGroup: 19, atomRank: 1)
!3070 = !DILocation(line: 1403, column: 60, scope: !3067)
!3071 = !DILocation(line: 1403, column: 33, scope: !3067)
!3072 = !DILocation(line: 1403, column: 33, scope: !3067, atomGroup: 20, atomRank: 2)
!3073 = !DILocation(line: 1403, column: 30, scope: !3067, atomGroup: 20, atomRank: 1)
!3074 = !DILocation(line: 1404, column: 17, scope: !3075)
!3075 = distinct !DILexicalBlock(scope: !3067, file: !3, line: 1403, column: 69)
!3076 = !DILocation(line: 1405, column: 41, scope: !3075)
!3077 = !DILocation(line: 1405, column: 17, scope: !3075)
!3078 = !DILocation(line: 1406, column: 17, scope: !3075)
!3079 = !DILocation(line: 1407, column: 24, scope: !3075, atomGroup: 21, atomRank: 1)
!3080 = !DILocation(line: 1408, column: 13, scope: !3075)
!3081 = !DILocation(line: 1411, column: 9, scope: !2983)
!3082 = !DILocation(line: 1412, column: 9, scope: !2983)
!3083 = !DILocation(line: 1413, column: 9, scope: !2983)
!3084 = !DILocation(line: 1414, column: 9, scope: !2983)
!3085 = !DILocation(line: 1415, column: 5, scope: !2983)
!3086 = !DILocation(line: 1416, column: 1, scope: !2967, atomGroup: 23, atomRank: 1)
!3087 = !DISubprogram(name: "BtlAnim_SetBlend", scope: !11, file: !11, line: 175, type: !697, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3088 = !DISubprogram(name: "BtlMove_Fall", scope: !11, file: !11, line: 192, type: !559, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3089 = distinct !DISubprogram(name: "BtlAct_SwitchArriveWait", scope: !3, file: !3, line: 1632, type: !235, scopeLine: 1632, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !111, retainedNodes: !3090, keyInstructions: true)
!3090 = !{!3091, !3092}
!3091 = !DILocalVariable(name: "chr", arg: 1, scope: !3089, file: !3, line: 1632, type: !134)
!3092 = !DILocalVariable(name: "phase", arg: 2, scope: !3089, file: !3, line: 1632, type: !6)
!3093 = !DILocation(line: 0, scope: !3089)
!3094 = !DILocation(line: 1633, column: 15, scope: !3095, atomGroup: 1, atomRank: 1)
!3095 = distinct !DILexicalBlock(scope: !3089, file: !3, line: 1633, column: 9)
!3096 = !DILocation(line: 1634, column: 9, scope: !3097)
!3097 = distinct !DILexicalBlock(scope: !3095, file: !3, line: 1633, column: 21)
!3098 = !DILocation(line: 1635, column: 32, scope: !3097)
!3099 = !DILocation(line: 1635, column: 9, scope: !3097)
!3100 = !DILocation(line: 1637, column: 15, scope: !3101, atomGroup: 2, atomRank: 1)
!3101 = distinct !DILexicalBlock(scope: !3089, file: !3, line: 1637, column: 9)
!3102 = !DILocation(line: 1638, column: 9, scope: !3103)
!3103 = distinct !DILexicalBlock(scope: !3101, file: !3, line: 1637, column: 21)
!3104 = !DILocation(line: 1639, column: 9, scope: !3103)
!3105 = !DILocation(line: 1640, column: 9, scope: !3103)
!3106 = !DILocation(line: 1641, column: 9, scope: !3103)
!3107 = !DILocation(line: 1642, column: 9, scope: !3103)
!3108 = !DILocation(line: 1643, column: 9, scope: !3103)
!3109 = !DILocation(line: 1645, column: 15, scope: !3110, atomGroup: 3, atomRank: 1)
!3110 = distinct !DILexicalBlock(scope: !3089, file: !3, line: 1645, column: 9)
!3111 = !DILocation(line: 1646, column: 9, scope: !3112)
!3112 = distinct !DILexicalBlock(scope: !3110, file: !3, line: 1645, column: 21)
!3113 = !DILocation(line: 1647, column: 5, scope: !3112)
!3114 = !DILocation(line: 1648, column: 1, scope: !3089, atomGroup: 4, atomRank: 1)
!3115 = distinct !DISubprogram(name: "BtlAct_SwitchArriveLand", scope: !3, file: !3, line: 1656, type: !235, scopeLine: 1656, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !111, retainedNodes: !3116, keyInstructions: true)
!3116 = !{!3117, !3118, !3119}
!3117 = !DILocalVariable(name: "chr", arg: 1, scope: !3115, file: !3, line: 1656, type: !134)
!3118 = !DILocalVariable(name: "phase", arg: 2, scope: !3115, file: !3, line: 1656, type: !6)
!3119 = !DILocalVariable(name: "timer", scope: !3115, file: !3, line: 1657, type: !708)
!3120 = !DILocation(line: 0, scope: !3115)
!3121 = !DILocation(line: 1657, column: 35, scope: !3115, atomGroup: 1, atomRank: 3)
!3122 = !DILocation(line: 1657, column: 34, scope: !3115, atomGroup: 1, atomRank: 2)
!3123 = !DILocation(line: 1659, column: 15, scope: !3124, atomGroup: 2, atomRank: 1)
!3124 = distinct !DILexicalBlock(scope: !3115, file: !3, line: 1659, column: 9)
!3125 = !DILocation(line: 1660, column: 9, scope: !3126)
!3126 = distinct !DILexicalBlock(scope: !3124, file: !3, line: 1659, column: 21)
!3127 = !DILocation(line: 1661, column: 9, scope: !3126)
!3128 = !DILocation(line: 1662, column: 9, scope: !3126)
!3129 = !DILocation(line: 1664, column: 15, scope: !3130, atomGroup: 3, atomRank: 1)
!3130 = distinct !DILexicalBlock(scope: !3115, file: !3, line: 1664, column: 9)
!3131 = !DILocation(line: 1665, column: 17, scope: !3132, atomGroup: 4, atomRank: 2)
!3132 = distinct !DILexicalBlock(scope: !3130, file: !3, line: 1664, column: 21)
!3133 = !DILocation(line: 1665, column: 9, scope: !3132, atomGroup: 4, atomRank: 1)
!3134 = !DILocation(line: 1667, column: 17, scope: !3135)
!3135 = distinct !DILexicalBlock(scope: !3136, file: !3, line: 1667, column: 17)
!3136 = distinct !DILexicalBlock(scope: !3132, file: !3, line: 1665, column: 161)
!3137 = !DILocation(line: 1667, column: 17, scope: !3135, atomGroup: 5, atomRank: 2)
!3138 = !DILocation(line: 1667, column: 17, scope: !3135, atomGroup: 5, atomRank: 1)
!3139 = !DILocation(line: 1667, column: 26, scope: !3135, atomGroup: 6, atomRank: 2)
!3140 = !DILocation(line: 1667, column: 26, scope: !3135, atomGroup: 6, atomRank: 1)
!3141 = !DILocation(line: 1668, column: 21, scope: !3142)
!3142 = distinct !DILexicalBlock(scope: !3143, file: !3, line: 1668, column: 21)
!3143 = distinct !DILexicalBlock(scope: !3135, file: !3, line: 1667, column: 32)
!3144 = !DILocation(line: 1668, column: 21, scope: !3142, atomGroup: 7, atomRank: 2)
!3145 = !DILocation(line: 1668, column: 21, scope: !3142, atomGroup: 7, atomRank: 1)
!3146 = !DILocation(line: 1669, column: 21, scope: !3147)
!3147 = distinct !DILexicalBlock(scope: !3142, file: !3, line: 1668, column: 262)
!3148 = !DILocation(line: 1670, column: 21, scope: !3147)
!3149 = !DILocation(line: 1671, column: 21, scope: !3147)
!3150 = !DILocation(line: 1672, column: 17, scope: !3147)
!3151 = !DILocation(line: 1674, column: 17, scope: !3152)
!3152 = distinct !DILexicalBlock(scope: !3136, file: !3, line: 1674, column: 17)
!3153 = !DILocation(line: 1674, column: 172, scope: !3152, atomGroup: 8, atomRank: 2)
!3154 = !DILocation(line: 1674, column: 172, scope: !3152, atomGroup: 8, atomRank: 1)
!3155 = !DILocation(line: 1680, column: 13, scope: !3136)
!3156 = !DILocation(line: 1681, column: 17, scope: !3157)
!3157 = distinct !DILexicalBlock(scope: !3136, file: !3, line: 1681, column: 17)
!3158 = !DILocation(line: 1681, column: 172, scope: !3157, atomGroup: 10, atomRank: 2)
!3159 = !DILocation(line: 1681, column: 172, scope: !3157, atomGroup: 10, atomRank: 1)
!3160 = !DILocation(line: 1682, column: 17, scope: !3161)
!3161 = distinct !DILexicalBlock(scope: !3157, file: !3, line: 1681, column: 189)
!3162 = !DILocation(line: 1682, column: 30, scope: !3161, atomGroup: 11, atomRank: 1)
!3163 = !DILocation(line: 1683, column: 37, scope: !3161)
!3164 = !DILocation(line: 1683, column: 17, scope: !3161)
!3165 = !DILocation(line: 1685, column: 13, scope: !3161)
!3166 = !DILocation(line: 0, scope: !3136)
!3167 = !DILocation(line: 1688, column: 9, scope: !3132)
!3168 = !DILocation(line: 1689, column: 9, scope: !3132)
!3169 = !DILocation(line: 1690, column: 9, scope: !3132)
!3170 = !DILocation(line: 1691, column: 9, scope: !3132)
!3171 = !DILocation(line: 1692, column: 9, scope: !3132)
!3172 = !DILocation(line: 1694, column: 20, scope: !3173, atomGroup: 13, atomRank: 1)
!3173 = distinct !DILexicalBlock(scope: !3115, file: !3, line: 1694, column: 9)
!3174 = !DILocation(line: 1694, column: 23, scope: !3173)
!3175 = !DILocation(line: 1694, column: 36, scope: !3173, atomGroup: 14, atomRank: 2)
!3176 = !DILocation(line: 1694, column: 20, scope: !3173, atomGroup: 14, atomRank: 1)
!3177 = !DILocation(line: 0, scope: !1708, inlinedAt: !3178)
!3178 = distinct !DILocation(line: 1695, column: 9, scope: !3179)
!3179 = distinct !DILexicalBlock(scope: !3173, file: !3, line: 1694, column: 42)
!3180 = !DILocation(line: 643, column: 5, scope: !1708, inlinedAt: !3178)
!3181 = !DILocation(line: 644, column: 9, scope: !1714, inlinedAt: !3178)
!3182 = !DILocation(line: 644, column: 9, scope: !1714, inlinedAt: !3178, atomGroup: 1, atomRank: 2)
!3183 = !DILocation(line: 644, column: 9, scope: !1714, inlinedAt: !3178, atomGroup: 1, atomRank: 1)
!3184 = !DILocation(line: 645, column: 35, scope: !1712, inlinedAt: !3178, atomGroup: 2, atomRank: 2)
!3185 = !DILocation(line: 0, scope: !1712, inlinedAt: !3178)
!3186 = !DILocation(line: 645, column: 88, scope: !1712, inlinedAt: !3178)
!3187 = !DILocation(line: 646, column: 5, scope: !1713, inlinedAt: !3178)
!3188 = !DILocation(line: 1698, column: 9, scope: !3189)
!3189 = distinct !DILexicalBlock(scope: !3190, file: !3, line: 1697, column: 21)
!3190 = distinct !DILexicalBlock(scope: !3115, file: !3, line: 1697, column: 9)
!3191 = !DILocation(line: 1699, column: 14, scope: !3192)
!3192 = distinct !DILexicalBlock(scope: !3189, file: !3, line: 1699, column: 13)
!3193 = !DILocation(line: 1699, column: 14, scope: !3192, atomGroup: 16, atomRank: 2)
!3194 = !DILocation(line: 1699, column: 183, scope: !3192, atomGroup: 16, atomRank: 1)
!3195 = !DILocation(line: 1699, column: 187, scope: !3192)
!3196 = !DILocation(line: 1699, column: 187, scope: !3192, atomGroup: 17, atomRank: 2)
!3197 = !DILocation(line: 1699, column: 183, scope: !3192, atomGroup: 17, atomRank: 1)
!3198 = !DILocation(line: 1700, column: 13, scope: !3199)
!3199 = distinct !DILexicalBlock(scope: !3192, file: !3, line: 1699, column: 357)
!3200 = !DILocation(line: 1701, column: 13, scope: !3199)
!3201 = !DILocation(line: 1702, column: 9, scope: !3199)
!3202 = !DILocation(line: 1703, column: 29, scope: !3189)
!3203 = !DILocation(line: 1703, column: 9, scope: !3189)
!3204 = !DILocation(line: 1704, column: 9, scope: !3189)
!3205 = !DILocation(line: 1705, column: 9, scope: !3189, atomGroup: 18, atomRank: 1)
!3206 = !DILocation(line: 1707, column: 1, scope: !3115, atomGroup: 19, atomRank: 1)
!3207 = distinct !DISubprogram(name: "BtlAct_KoSwitchLoad", scope: !3, file: !3, line: 1710, type: !235, scopeLine: 1710, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !111, retainedNodes: !3208, keyInstructions: true)
!3208 = !{!3209, !3210, !3211, !3215, !3216}
!3209 = !DILocalVariable(name: "chr", arg: 1, scope: !3207, file: !3, line: 1710, type: !134)
!3210 = !DILocalVariable(name: "phase", arg: 2, scope: !3207, file: !3, line: 1710, type: !6)
!3211 = !DILocalVariable(name: "__r2l113", scope: !3212, file: !3, line: 1712, type: !34)
!3212 = distinct !DILexicalBlock(scope: !3213, file: !3, line: 1712, column: 10)
!3213 = distinct !DILexicalBlock(scope: !3214, file: !3, line: 1711, column: 21)
!3214 = distinct !DILexicalBlock(scope: !3207, file: !3, line: 1711, column: 9)
!3215 = !DILocalVariable(name: "__r2l114", scope: !3212, file: !3, line: 1712, type: !8)
!3216 = !DILocalVariable(name: "__r2l115", scope: !3212, file: !3, line: 1712, type: !134)
!3217 = !DILocation(line: 0, scope: !3207)
!3218 = !DILocation(line: 1711, column: 15, scope: !3214, atomGroup: 1, atomRank: 1)
!3219 = !DILocation(line: 0, scope: !3212)
!3220 = !DILocation(line: 1712, column: 69, scope: !3212)
!3221 = !DILocation(line: 1712, column: 69, scope: !3212, atomGroup: 3, atomRank: 2)
!3222 = !DILocation(line: 1712, column: 284, scope: !3212)
!3223 = !DILocation(line: 1713, column: 9, scope: !3213)
!3224 = !DILocation(line: 1713, column: 205, scope: !3213)
!3225 = !DILocation(line: 1713, column: 211, scope: !3213, atomGroup: 5, atomRank: 1)
!3226 = !DILocation(line: 1714, column: 9, scope: !3213)
!3227 = !DILocation(line: 1714, column: 205, scope: !3213)
!3228 = !DILocation(line: 1714, column: 211, scope: !3213, atomGroup: 6, atomRank: 1)
!3229 = !DILocation(line: 1715, column: 9, scope: !3213)
!3230 = !DILocation(line: 1716, column: 13, scope: !3231)
!3231 = distinct !DILexicalBlock(scope: !3213, file: !3, line: 1716, column: 13)
!3232 = !DILocation(line: 1716, column: 13, scope: !3231, atomGroup: 7, atomRank: 2)
!3233 = !DILocation(line: 1716, column: 13, scope: !3231, atomGroup: 7, atomRank: 1)
!3234 = !DILocation(line: 1717, column: 18, scope: !3235)
!3235 = distinct !DILexicalBlock(scope: !3231, file: !3, line: 1716, column: 179)
!3236 = !DILocation(line: 1717, column: 26, scope: !3235)
!3237 = !DILocation(line: 1717, column: 26, scope: !3235, atomGroup: 8, atomRank: 2)
!3238 = !DILocation(line: 1717, column: 26, scope: !3235, atomGroup: 8, atomRank: 1)
!3239 = !DILocation(line: 1718, column: 9, scope: !3235)
!3240 = !DILocation(line: 1719, column: 9, scope: !3213)
!3241 = !DILocation(line: 1721, column: 15, scope: !3242, atomGroup: 9, atomRank: 1)
!3242 = distinct !DILexicalBlock(scope: !3207, file: !3, line: 1721, column: 9)
!3243 = !DILocation(line: 1722, column: 18, scope: !3244)
!3244 = distinct !DILexicalBlock(scope: !3245, file: !3, line: 1722, column: 13)
!3245 = distinct !DILexicalBlock(scope: !3242, file: !3, line: 1721, column: 21)
!3246 = !DILocation(line: 1722, column: 30, scope: !3244, atomGroup: 10, atomRank: 2)
!3247 = !DILocation(line: 1722, column: 30, scope: !3244, atomGroup: 10, atomRank: 1)
!3248 = !DILocation(line: 1723, column: 41, scope: !3249)
!3249 = distinct !DILexicalBlock(scope: !3244, file: !3, line: 1722, column: 36)
!3250 = !DILocation(line: 1723, column: 54, scope: !3249)
!3251 = !DILocation(line: 1723, column: 72, scope: !3249)
!3252 = !DILocation(line: 1723, column: 92, scope: !3249)
!3253 = !DILocation(line: 1724, column: 41, scope: !3249)
!3254 = !DILocation(line: 1724, column: 63, scope: !3249)
!3255 = !DILocation(line: 1724, column: 81, scope: !3249)
!3256 = !DILocation(line: 1723, column: 13, scope: !3249)
!3257 = !DILocation(line: 1725, column: 9, scope: !3249)
!3258 = !DILocation(line: 1725, column: 37, scope: !3259, atomGroup: 11, atomRank: 2)
!3259 = distinct !DILexicalBlock(scope: !3244, file: !3, line: 1725, column: 20)
!3260 = !DILocation(line: 1725, column: 42, scope: !3259, atomGroup: 11, atomRank: 1)
!3261 = !DILocation(line: 1725, column: 72, scope: !3259)
!3262 = !DILocation(line: 1725, column: 45, scope: !3259)
!3263 = !DILocation(line: 1725, column: 45, scope: !3259, atomGroup: 12, atomRank: 2)
!3264 = !DILocation(line: 1725, column: 42, scope: !3259, atomGroup: 12, atomRank: 1)
!3265 = !DILocation(line: 1726, column: 13, scope: !3266)
!3266 = distinct !DILexicalBlock(scope: !3259, file: !3, line: 1725, column: 81)
!3267 = !DILocation(line: 1727, column: 37, scope: !3266)
!3268 = !DILocation(line: 1727, column: 13, scope: !3266)
!3269 = !DILocation(line: 1728, column: 9, scope: !3266)
!3270 = !DILocation(line: 1729, column: 9, scope: !3245)
!3271 = !DILocation(line: 1730, column: 9, scope: !3245)
!3272 = !DILocation(line: 1731, column: 9, scope: !3245)
!3273 = !DILocation(line: 1732, column: 9, scope: !3245)
!3274 = !DILocation(line: 1733, column: 9, scope: !3245)
!3275 = !DILocation(line: 1734, column: 9, scope: !3245)
!3276 = !DILocation(line: 1735, column: 18, scope: !3277)
!3277 = distinct !DILexicalBlock(scope: !3245, file: !3, line: 1735, column: 13)
!3278 = !DILocation(line: 1735, column: 13, scope: !3277)
!3279 = !DILocation(line: 1735, column: 26, scope: !3277)
!3280 = !DILocation(line: 1735, column: 26, scope: !3277, atomGroup: 13, atomRank: 2)
!3281 = !DILocation(line: 1735, column: 26, scope: !3277, atomGroup: 13, atomRank: 1)
!3282 = !DILocation(line: 1736, column: 13, scope: !3283)
!3283 = distinct !DILexicalBlock(scope: !3277, file: !3, line: 1735, column: 31)
!3284 = !DILocation(line: 1737, column: 9, scope: !3283)
!3285 = !DILocation(line: 1740, column: 9, scope: !3286)
!3286 = distinct !DILexicalBlock(scope: !3287, file: !3, line: 1739, column: 21)
!3287 = distinct !DILexicalBlock(scope: !3207, file: !3, line: 1739, column: 9)
!3288 = !DILocation(line: 1741, column: 9, scope: !3286, atomGroup: 15, atomRank: 1)
!3289 = !DILocation(line: 1743, column: 1, scope: !3207, atomGroup: 16, atomRank: 1)
!3290 = !DISubprogram(name: "BtlAct_PrepareSwitch", scope: !3, file: !3, line: 1553, type: !217, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3291 = !DISubprogram(name: "BtlChar_ClearFlag", scope: !3, file: !3, line: 1506, type: !220, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3292 = distinct !DISubprogram(name: "BtlAct_KoSwitchEnterWait", scope: !3, file: !3, line: 1746, type: !235, scopeLine: 1746, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !111, retainedNodes: !3293, keyInstructions: true)
!3293 = !{!3294, !3295}
!3294 = !DILocalVariable(name: "chr", arg: 1, scope: !3292, file: !3, line: 1746, type: !134)
!3295 = !DILocalVariable(name: "phase", arg: 2, scope: !3292, file: !3, line: 1746, type: !6)
!3296 = !DILocation(line: 0, scope: !3292)
!3297 = !DILocation(line: 1747, column: 15, scope: !3298, atomGroup: 1, atomRank: 1)
!3298 = distinct !DILexicalBlock(scope: !3292, file: !3, line: 1747, column: 9)
!3299 = !DILocation(line: 1748, column: 9, scope: !3300)
!3300 = distinct !DILexicalBlock(scope: !3298, file: !3, line: 1747, column: 21)
!3301 = !DILocation(line: 1749, column: 32, scope: !3300)
!3302 = !DILocation(line: 1749, column: 9, scope: !3300)
!3303 = !DILocation(line: 1750, column: 9, scope: !3300)
!3304 = !DILocation(line: 1751, column: 9, scope: !3300)
!3305 = !DILocation(line: 1752, column: 9, scope: !3300)
!3306 = !DILocation(line: 1754, column: 15, scope: !3307, atomGroup: 2, atomRank: 1)
!3307 = distinct !DILexicalBlock(scope: !3292, file: !3, line: 1754, column: 9)
!3308 = !DILocation(line: 1755, column: 9, scope: !3309)
!3309 = distinct !DILexicalBlock(scope: !3307, file: !3, line: 1754, column: 21)
!3310 = !DILocation(line: 1756, column: 9, scope: !3309)
!3311 = !DILocation(line: 1757, column: 9, scope: !3309)
!3312 = !DILocation(line: 1758, column: 9, scope: !3309)
!3313 = !DILocation(line: 1759, column: 9, scope: !3309)
!3314 = !DILocation(line: 1760, column: 9, scope: !3309)
!3315 = !DILocation(line: 1762, column: 15, scope: !3316, atomGroup: 3, atomRank: 1)
!3316 = distinct !DILexicalBlock(scope: !3292, file: !3, line: 1762, column: 9)
!3317 = !DILocation(line: 1763, column: 9, scope: !3318)
!3318 = distinct !DILexicalBlock(scope: !3316, file: !3, line: 1762, column: 21)
!3319 = !DILocation(line: 1764, column: 5, scope: !3318)
!3320 = !DILocation(line: 1765, column: 1, scope: !3292, atomGroup: 4, atomRank: 1)
!3321 = distinct !DISubprogram(name: "BtlAct_KoSwitchFlyIn", scope: !3, file: !3, line: 1777, type: !235, scopeLine: 1777, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !111, retainedNodes: !3322, keyInstructions: true)
!3322 = !{!3323, !3324, !3325, !3326, !3327, !3328, !3332, !3333}
!3323 = !DILocalVariable(name: "chr", arg: 1, scope: !3321, file: !3, line: 1777, type: !134)
!3324 = !DILocalVariable(name: "phase", arg: 2, scope: !3321, file: !3, line: 1777, type: !6)
!3325 = !DILocalVariable(name: "pos", scope: !3321, file: !3, line: 1778, type: !245)
!3326 = !DILocalVariable(name: "rot", scope: !3321, file: !3, line: 1779, type: !245)
!3327 = !DILocalVariable(name: "timer", scope: !3321, file: !3, line: 1780, type: !708)
!3328 = !DILocalVariable(name: "__r2l116", scope: !3329, file: !3, line: 1787, type: !6)
!3329 = distinct !DILexicalBlock(scope: !3330, file: !3, line: 1787, column: 10)
!3330 = distinct !DILexicalBlock(scope: !3331, file: !3, line: 1782, column: 21)
!3331 = distinct !DILexicalBlock(scope: !3321, file: !3, line: 1782, column: 9)
!3332 = !DILocalVariable(name: "__r2l117", scope: !3329, file: !3, line: 1787, type: !134)
!3333 = !DILocalVariable(name: "landed", scope: !3334, file: !3, line: 1819, type: !6)
!3334 = distinct !DILexicalBlock(scope: !3335, file: !3, line: 1818, column: 20)
!3335 = distinct !DILexicalBlock(scope: !3336, file: !3, line: 1817, column: 161)
!3336 = distinct !DILexicalBlock(scope: !3337, file: !3, line: 1816, column: 21)
!3337 = distinct !DILexicalBlock(scope: !3321, file: !3, line: 1816, column: 9)
!3338 = distinct !DIAssignID()
!3339 = !DILocation(line: 0, scope: !3321)
!3340 = distinct !DIAssignID()
!3341 = !DILocation(line: 1778, column: 5, scope: !3321)
!3342 = !DILocation(line: 1779, column: 5, scope: !3321)
!3343 = !DILocation(line: 1780, column: 35, scope: !3321, atomGroup: 1, atomRank: 3)
!3344 = !DILocation(line: 1780, column: 34, scope: !3321, atomGroup: 1, atomRank: 2)
!3345 = !DILocation(line: 1782, column: 15, scope: !3331, atomGroup: 2, atomRank: 1)
!3346 = !DILocation(line: 1783, column: 9, scope: !3330)
!3347 = !DILocation(line: 1784, column: 37, scope: !3330)
!3348 = !DILocation(line: 1784, column: 9, scope: !3330)
!3349 = !DILocation(line: 1785, column: 9, scope: !3330)
!3350 = !DILocation(line: 1786, column: 9, scope: !3330)
!3351 = !DILocation(line: 1787, column: 36, scope: !3329, atomGroup: 3, atomRank: 2)
!3352 = !DILocation(line: 0, scope: !3329)
!3353 = !DILocation(line: 1787, column: 227, scope: !3329)
!3354 = !DILocation(line: 1788, column: 9, scope: !3330)
!3355 = !DILocation(line: 1790, column: 15, scope: !3356, atomGroup: 5, atomRank: 1)
!3356 = distinct !DILexicalBlock(scope: !3321, file: !3, line: 1790, column: 9)
!3357 = !DILocation(line: 1791, column: 17, scope: !3358, atomGroup: 6, atomRank: 2)
!3358 = distinct !DILexicalBlock(scope: !3356, file: !3, line: 1790, column: 21)
!3359 = !DILocation(line: 1791, column: 9, scope: !3358, atomGroup: 6, atomRank: 1)
!3360 = !DILocation(line: 1793, column: 13, scope: !3361)
!3361 = distinct !DILexicalBlock(scope: !3358, file: !3, line: 1791, column: 161)
!3362 = !DILocation(line: 1794, column: 13, scope: !3361)
!3363 = !DILocation(line: 1795, column: 13, scope: !3361)
!3364 = !DILocation(line: 1796, column: 13, scope: !3361)
!3365 = !DILocation(line: 1797, column: 13, scope: !3361)
!3366 = !DILocation(line: 1798, column: 13, scope: !3361)
!3367 = !DILocation(line: 1799, column: 13, scope: !3361)
!3368 = !DILocation(line: 1800, column: 13, scope: !3361, atomGroup: 7, atomRank: 1)
!3369 = !DILocation(line: 1802, column: 13, scope: !3361)
!3370 = !DILocation(line: 1803, column: 13, scope: !3361)
!3371 = !DILocation(line: 1804, column: 13, scope: !3361)
!3372 = !DILocation(line: 1805, column: 13, scope: !3361, atomGroup: 8, atomRank: 1)
!3373 = !DILocation(line: 1807, column: 13, scope: !3361)
!3374 = !DILocation(line: 1808, column: 13, scope: !3361)
!3375 = !DILocation(line: 1809, column: 13, scope: !3361)
!3376 = !DILocation(line: 1810, column: 13, scope: !3361, atomGroup: 9, atomRank: 1)
!3377 = !DILocation(line: 1812, column: 9, scope: !3358)
!3378 = !DILocation(line: 1813, column: 9, scope: !3358)
!3379 = !DILocation(line: 1814, column: 9, scope: !3358)
!3380 = !DILocation(line: 1816, column: 15, scope: !3337, atomGroup: 10, atomRank: 1)
!3381 = !DILocation(line: 1817, column: 17, scope: !3336, atomGroup: 11, atomRank: 2)
!3382 = !DILocation(line: 1817, column: 9, scope: !3336, atomGroup: 11, atomRank: 1)
!3383 = !DILocation(line: 1819, column: 26, scope: !3334)
!3384 = !DILocation(line: 1819, column: 194, scope: !3334, atomGroup: 12, atomRank: 3)
!3385 = !DILocation(line: 0, scope: !3334)
!3386 = !DILocation(line: 1821, column: 17, scope: !3387)
!3387 = distinct !DILexicalBlock(scope: !3334, file: !3, line: 1821, column: 17)
!3388 = !DILocation(line: 1821, column: 17, scope: !3387, atomGroup: 13, atomRank: 2)
!3389 = !DILocation(line: 1821, column: 186, scope: !3387, atomGroup: 13, atomRank: 1)
!3390 = !DILocation(line: 1821, column: 190, scope: !3387)
!3391 = !DILocation(line: 1821, column: 190, scope: !3387, atomGroup: 14, atomRank: 2)
!3392 = !DILocation(line: 1821, column: 186, scope: !3387, atomGroup: 14, atomRank: 1)
!3393 = !DILocation(line: 1824, column: 17, scope: !3394, atomGroup: 269, atomRank: 1)
!3394 = distinct !DILexicalBlock(scope: !3334, file: !3, line: 1824, column: 17)
!3395 = !DILocation(line: 1824, column: 17, scope: !3394, atomGroup: 16, atomRank: 1)
!3396 = !DILocation(line: 1825, column: 17, scope: !3397)
!3397 = distinct !DILexicalBlock(scope: !3394, file: !3, line: 1824, column: 25)
!3398 = !DILocation(line: 1826, column: 17, scope: !3397)
!3399 = !DILocation(line: 1827, column: 17, scope: !3397)
!3400 = !DILocation(line: 1828, column: 17, scope: !3397)
!3401 = !DILocation(line: 1829, column: 17, scope: !3397)
!3402 = !DILocation(line: 1829, column: 213, scope: !3397)
!3403 = !DILocation(line: 1829, column: 219, scope: !3397, atomGroup: 17, atomRank: 1)
!3404 = !DILocation(line: 1830, column: 17, scope: !3397)
!3405 = !DILocation(line: 1831, column: 17, scope: !3397)
!3406 = !DILocation(line: 1832, column: 13, scope: !3397)
!3407 = !DILocation(line: 1838, column: 17, scope: !3408)
!3408 = distinct !DILexicalBlock(scope: !3335, file: !3, line: 1838, column: 17)
!3409 = !DILocation(line: 1838, column: 17, scope: !3408, atomGroup: 19, atomRank: 2)
!3410 = !DILocation(line: 1838, column: 17, scope: !3408, atomGroup: 19, atomRank: 1)
!3411 = !DILocation(line: 1838, column: 26, scope: !3408, atomGroup: 20, atomRank: 2)
!3412 = !DILocation(line: 1838, column: 26, scope: !3408, atomGroup: 20, atomRank: 1)
!3413 = !DILocation(line: 1839, column: 37, scope: !3414)
!3414 = distinct !DILexicalBlock(scope: !3408, file: !3, line: 1838, column: 35)
!3415 = !DILocation(line: 1839, column: 17, scope: !3414)
!3416 = !DILocation(line: 1841, column: 17, scope: !3417)
!3417 = distinct !DILexicalBlock(scope: !3335, file: !3, line: 1841, column: 17)
!3418 = !DILocation(line: 1840, column: 13, scope: !3414)
!3419 = !DILocation(line: 1841, column: 24, scope: !3417, atomGroup: 21, atomRank: 2)
!3420 = !DILocation(line: 1841, column: 24, scope: !3417, atomGroup: 21, atomRank: 1)
!3421 = !DILocation(line: 1842, column: 17, scope: !3422)
!3422 = distinct !DILexicalBlock(scope: !3417, file: !3, line: 1841, column: 32)
!3423 = !DILocation(line: 1843, column: 37, scope: !3422)
!3424 = !DILocation(line: 1843, column: 17, scope: !3422)
!3425 = !DILocation(line: 1844, column: 13, scope: !3422)
!3426 = !DILocation(line: 1848, column: 1, scope: !3321)
!3427 = !DILocation(line: 1848, column: 1, scope: !3321, atomGroup: 23, atomRank: 1)
!3428 = !DISubprogram(name: "BtlMove_TurnToPoint", scope: !3, file: !3, line: 1537, type: !3429, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3429 = !DISubroutineType(types: !3430)
!3430 = !{null, !134, !511, !33, !33}
!3431 = !DISubprogram(name: "BtlMove_TurnModelYaw", scope: !3, file: !3, line: 1538, type: !257, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3432 = distinct !DISubprogram(name: "BtlAct_RoundReset", scope: !3, file: !3, line: 1851, type: !235, scopeLine: 1851, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !111, retainedNodes: !3433, keyInstructions: true)
!3433 = !{!3434, !3435}
!3434 = !DILocalVariable(name: "chr", arg: 1, scope: !3432, file: !3, line: 1851, type: !134)
!3435 = !DILocalVariable(name: "phase", arg: 2, scope: !3432, file: !3, line: 1851, type: !6)
!3436 = !DILocation(line: 0, scope: !3432)
!3437 = !DILocation(line: 1852, column: 15, scope: !3438, atomGroup: 1, atomRank: 1)
!3438 = distinct !DILexicalBlock(scope: !3432, file: !3, line: 1852, column: 9)
!3439 = !DILocation(line: 0, scope: !1708, inlinedAt: !3440)
!3440 = distinct !DILocation(line: 1853, column: 9, scope: !3441)
!3441 = distinct !DILexicalBlock(scope: !3438, file: !3, line: 1852, column: 21)
!3442 = !DILocation(line: 643, column: 5, scope: !1708, inlinedAt: !3440)
!3443 = !DILocation(line: 644, column: 9, scope: !1714, inlinedAt: !3440)
!3444 = !DILocation(line: 644, column: 9, scope: !1714, inlinedAt: !3440, atomGroup: 1, atomRank: 2)
!3445 = !DILocation(line: 644, column: 9, scope: !1714, inlinedAt: !3440, atomGroup: 1, atomRank: 1)
!3446 = !DILocation(line: 645, column: 35, scope: !1712, inlinedAt: !3440, atomGroup: 2, atomRank: 2)
!3447 = !DILocation(line: 0, scope: !1712, inlinedAt: !3440)
!3448 = !DILocation(line: 645, column: 88, scope: !1712, inlinedAt: !3440)
!3449 = !DILocation(line: 646, column: 5, scope: !1713, inlinedAt: !3440)
!3450 = !DILocation(line: 1856, column: 9, scope: !3451)
!3451 = distinct !DILexicalBlock(scope: !3452, file: !3, line: 1855, column: 21)
!3452 = distinct !DILexicalBlock(scope: !3432, file: !3, line: 1855, column: 9)
!3453 = !DILocation(line: 1857, column: 9, scope: !3451)
!3454 = !DILocation(line: 1858, column: 9, scope: !3451)
!3455 = !DILocation(line: 1859, column: 9, scope: !3451)
!3456 = !DILocation(line: 1860, column: 9, scope: !3451)
!3457 = !DILocation(line: 1861, column: 9, scope: !3451, atomGroup: 3, atomRank: 1)
!3458 = !DILocation(line: 1863, column: 1, scope: !3432, atomGroup: 4, atomRank: 1)
!3459 = distinct !DISubprogram(name: "BtlSkill_PlayAnim", scope: !3, file: !3, line: 1866, type: !220, scopeLine: 1866, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !111, retainedNodes: !3460, keyInstructions: true)
!3460 = !{!3461, !3462, !3463}
!3461 = !DILocalVariable(name: "chr", arg: 1, scope: !3459, file: !3, line: 1866, type: !134)
!3462 = !DILocalVariable(name: "cls", arg: 2, scope: !3459, file: !3, line: 1866, type: !6)
!3463 = !DILocalVariable(name: "anim", scope: !3459, file: !3, line: 1867, type: !6)
!3464 = !DILocation(line: 0, scope: !3459)
!3465 = !DILocation(line: 1869, column: 5, scope: !3459, atomGroup: 2, atomRank: 1)
!3466 = !DILocation(line: 1877, column: 5, scope: !3459)
!3467 = !DILocation(line: 1878, column: 1, scope: !3459, atomGroup: 7, atomRank: 1)
!3468 = distinct !DISubprogram(name: "BtlSkill_SetFxBit", scope: !3, file: !3, line: 1881, type: !220, scopeLine: 1881, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !111, retainedNodes: !3469, keyInstructions: true)
!3469 = !{!3470, !3471, !3472}
!3470 = !DILocalVariable(name: "chr", arg: 1, scope: !3468, file: !3, line: 1881, type: !134)
!3471 = !DILocalVariable(name: "cls", arg: 2, scope: !3468, file: !3, line: 1881, type: !6)
!3472 = !DILocalVariable(name: "bit", scope: !3468, file: !3, line: 1882, type: !6)
!3473 = !DILocation(line: 0, scope: !3468)
!3474 = !DILocation(line: 1884, column: 5, scope: !3468, atomGroup: 2, atomRank: 1)
!3475 = !DILocation(line: 1892, column: 5, scope: !3468)
!3476 = !DILocation(line: 1893, column: 1, scope: !3468, atomGroup: 7, atomRank: 1)
!3477 = distinct !DISubprogram(name: "BtlSkill_SetFlag", scope: !3, file: !3, line: 1896, type: !220, scopeLine: 1896, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !111, retainedNodes: !3478, keyInstructions: true)
!3478 = !{!3479, !3480, !3481}
!3479 = !DILocalVariable(name: "chr", arg: 1, scope: !3477, file: !3, line: 1896, type: !134)
!3480 = !DILocalVariable(name: "cls", arg: 2, scope: !3477, file: !3, line: 1896, type: !6)
!3481 = !DILocalVariable(name: "flag", scope: !3477, file: !3, line: 1897, type: !6)
!3482 = !DILocation(line: 0, scope: !3477)
!3483 = !DILocation(line: 1899, column: 5, scope: !3477, atomGroup: 2, atomRank: 1)
!3484 = !DILocation(line: 1907, column: 5, scope: !3477)
!3485 = !DILocation(line: 1908, column: 1, scope: !3477, atomGroup: 7, atomRank: 1)
!3486 = distinct !DISubprogram(name: "BtlSkill_Apply", scope: !3, file: !3, line: 1914, type: !220, scopeLine: 1914, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !111, retainedNodes: !3487, keyInstructions: true)
!3487 = !{!3488, !3489, !3490, !3491, !3492, !3493, !3494, !3495, !3496, !3497, !3498, !3499, !3500, !3501, !3502, !3503, !3504, !3506}
!3488 = !DILocalVariable(name: "chr", arg: 1, scope: !3486, file: !3, line: 1914, type: !134)
!3489 = !DILocalVariable(name: "slot", arg: 2, scope: !3486, file: !3, line: 1914, type: !6)
!3490 = !DILocalVariable(name: "idx", scope: !3486, file: !3, line: 1915, type: !6)
!3491 = !DILocalVariable(name: "id", scope: !3486, file: !3, line: 1916, type: !6)
!3492 = !DILocalVariable(name: "attr", scope: !3486, file: !3, line: 1917, type: !6)
!3493 = !DILocalVariable(name: "health", scope: !3486, file: !3, line: 1918, type: !6)
!3494 = !DILocalVariable(name: "ki", scope: !3486, file: !3, line: 1919, type: !6)
!3495 = !DILocalVariable(name: "time", scope: !3486, file: !3, line: 1920, type: !6)
!3496 = !DILocalVariable(name: "kind", scope: !3486, file: !3, line: 1921, type: !6)
!3497 = !DILocalVariable(name: "lv0", scope: !3486, file: !3, line: 1922, type: !6)
!3498 = !DILocalVariable(name: "lv1", scope: !3486, file: !3, line: 1923, type: !6)
!3499 = !DILocalVariable(name: "lv2", scope: !3486, file: !3, line: 1924, type: !6)
!3500 = !DILocalVariable(name: "lv3", scope: !3486, file: !3, line: 1925, type: !6)
!3501 = !DILocalVariable(name: "valE", scope: !3486, file: !3, line: 1926, type: !6)
!3502 = !DILocalVariable(name: "valF", scope: !3486, file: !3, line: 1927, type: !6)
!3503 = !DILocalVariable(name: "add", scope: !3486, file: !3, line: 1928, type: !6)
!3504 = !DILocalVariable(name: "__r2l118", scope: !3505, file: !3, line: 2068, type: !6)
!3505 = distinct !DILexicalBlock(scope: !3486, file: !3, line: 2068, column: 6)
!3506 = !DILocalVariable(name: "__r2l119", scope: !3505, file: !3, line: 2068, type: !134)
!3507 = !DILocation(line: 0, scope: !3486)
!3508 = !DILocation(line: 1915, column: 20, scope: !3486, atomGroup: 1, atomRank: 3)
!3509 = !DILocation(line: 1915, column: 20, scope: !3486, atomGroup: 1, atomRank: 2)
!3510 = !DILocation(line: 1916, column: 14, scope: !3486, atomGroup: 2, atomRank: 2)
!3511 = !DILocation(line: 1917, column: 16, scope: !3486, atomGroup: 3, atomRank: 2)
!3512 = !DILocation(line: 1930, column: 5, scope: !3486)
!3513 = !DILocation(line: 1931, column: 14, scope: !3486, atomGroup: 4, atomRank: 2)
!3514 = !DILocation(line: 1932, column: 10, scope: !3486, atomGroup: 5, atomRank: 2)
!3515 = !DILocation(line: 1933, column: 12, scope: !3486, atomGroup: 6, atomRank: 2)
!3516 = !DILocation(line: 1934, column: 12, scope: !3486, atomGroup: 7, atomRank: 2)
!3517 = !DILocation(line: 1935, column: 11, scope: !3486, atomGroup: 8, atomRank: 2)
!3518 = !DILocation(line: 1936, column: 11, scope: !3486, atomGroup: 9, atomRank: 2)
!3519 = !DILocation(line: 1937, column: 11, scope: !3486, atomGroup: 10, atomRank: 2)
!3520 = !DILocation(line: 1938, column: 11, scope: !3486, atomGroup: 11, atomRank: 2)
!3521 = !DILocation(line: 1939, column: 12, scope: !3486, atomGroup: 12, atomRank: 2)
!3522 = !DILocation(line: 1940, column: 12, scope: !3486, atomGroup: 13, atomRank: 2)
!3523 = !DILocation(line: 1941, column: 17, scope: !3486)
!3524 = !DILocation(line: 1941, column: 23, scope: !3486, atomGroup: 14, atomRank: 2)
!3525 = !DILocation(line: 1943, column: 5, scope: !3486, atomGroup: 15, atomRank: 1)
!3526 = !DILocation(line: 1946, column: 13, scope: !3527, atomGroup: 16, atomRank: 2)
!3527 = distinct !DILexicalBlock(scope: !3528, file: !3, line: 1946, column: 13)
!3528 = distinct !DILexicalBlock(scope: !3486, file: !3, line: 1943, column: 17)
!3529 = !DILocation(line: 0, scope: !3527)
!3530 = !DILocation(line: 1946, column: 13, scope: !3527, atomGroup: 16, atomRank: 1)
!3531 = !DILocation(line: 1947, column: 49, scope: !3532)
!3532 = distinct !DILexicalBlock(scope: !3527, file: !3, line: 1946, column: 18)
!3533 = !DILocation(line: 1947, column: 61, scope: !3532)
!3534 = !DILocation(line: 1947, column: 32, scope: !3532, atomGroup: 17, atomRank: 2)
!3535 = !DILocation(line: 1948, column: 9, scope: !3532)
!3536 = !DILocation(line: 1951, column: 14, scope: !3528)
!3537 = !DILocation(line: 1951, column: 24, scope: !3528, atomGroup: 19, atomRank: 1)
!3538 = !DILocation(line: 1952, column: 9, scope: !3528, atomGroup: 20, atomRank: 1)
!3539 = !DILocation(line: 1954, column: 14, scope: !3528)
!3540 = !DILocation(line: 1954, column: 25, scope: !3528, atomGroup: 21, atomRank: 1)
!3541 = !DILocation(line: 1955, column: 14, scope: !3528)
!3542 = !DILocation(line: 1955, column: 24, scope: !3528, atomGroup: 22, atomRank: 1)
!3543 = !DILocation(line: 1956, column: 9, scope: !3528, atomGroup: 23, atomRank: 1)
!3544 = !DILocation(line: 1958, column: 13, scope: !3545, atomGroup: 24, atomRank: 2)
!3545 = distinct !DILexicalBlock(scope: !3528, file: !3, line: 1958, column: 13)
!3546 = !DILocation(line: 0, scope: !3545)
!3547 = !DILocation(line: 1958, column: 13, scope: !3545, atomGroup: 24, atomRank: 1)
!3548 = !DILocation(line: 1959, column: 49, scope: !3549)
!3549 = distinct !DILexicalBlock(scope: !3545, file: !3, line: 1958, column: 18)
!3550 = !DILocation(line: 1959, column: 61, scope: !3549)
!3551 = !DILocation(line: 1959, column: 32, scope: !3549, atomGroup: 25, atomRank: 2)
!3552 = !DILocation(line: 1960, column: 9, scope: !3549)
!3553 = !DILocation(line: 1963, column: 14, scope: !3528)
!3554 = !DILocation(line: 1963, column: 24, scope: !3528, atomGroup: 27, atomRank: 1)
!3555 = !DILocation(line: 1964, column: 9, scope: !3528, atomGroup: 28, atomRank: 1)
!3556 = !DILocation(line: 1967, column: 9, scope: !3528, atomGroup: 30, atomRank: 1)
!3557 = !DILocation(line: 1969, column: 9, scope: !3528)
!3558 = !DILocation(line: 1970, column: 9, scope: !3528)
!3559 = !DILocation(line: 1971, column: 14, scope: !3528)
!3560 = !DILocation(line: 1971, column: 45, scope: !3528)
!3561 = !DILocation(line: 1971, column: 45, scope: !3528, atomGroup: 31, atomRank: 2)
!3562 = !DILocation(line: 1972, column: 18, scope: !3563, atomGroup: 32, atomRank: 2)
!3563 = distinct !DILexicalBlock(scope: !3528, file: !3, line: 1972, column: 13)
!3564 = !DILocation(line: 1972, column: 18, scope: !3563, atomGroup: 32, atomRank: 1)
!3565 = !DILocation(line: 1973, column: 35, scope: !3566, atomGroup: 33, atomRank: 2)
!3566 = distinct !DILexicalBlock(scope: !3563, file: !3, line: 1972, column: 23)
!3567 = !DILocation(line: 1973, column: 18, scope: !3566)
!3568 = !DILocation(line: 1973, column: 30, scope: !3566, atomGroup: 33, atomRank: 1)
!3569 = !DILocation(line: 1974, column: 9, scope: !3566)
!3570 = !DILocation(line: 1977, column: 47, scope: !3528)
!3571 = !DILocation(line: 1977, column: 59, scope: !3528)
!3572 = !DILocation(line: 1977, column: 28, scope: !3528, atomGroup: 35, atomRank: 2)
!3573 = !DILocation(line: 1977, column: 26, scope: !3528, atomGroup: 35, atomRank: 1)
!3574 = !DILocation(line: 1978, column: 9, scope: !3528, atomGroup: 36, atomRank: 1)
!3575 = !DILocation(line: 1981, column: 14, scope: !3576)
!3576 = distinct !DILexicalBlock(scope: !3486, file: !3, line: 1981, column: 9)
!3577 = !DILocation(line: 1981, column: 14, scope: !3576, atomGroup: 37, atomRank: 2)
!3578 = !DILocation(line: 1981, column: 14, scope: !3576, atomGroup: 37, atomRank: 1)
!3579 = !DILocation(line: 1982, column: 14, scope: !3580)
!3580 = distinct !DILexicalBlock(scope: !3576, file: !3, line: 1981, column: 23)
!3581 = !DILocation(line: 1982, column: 45, scope: !3580)
!3582 = !DILocation(line: 1982, column: 45, scope: !3580, atomGroup: 38, atomRank: 2)
!3583 = !DILocation(line: 1983, column: 9, scope: !3580)
!3584 = !DILocation(line: 1984, column: 9, scope: !3580)
!3585 = !DILocation(line: 1985, column: 9, scope: !3580)
!3586 = !DILocation(line: 1986, column: 5, scope: !3580)
!3587 = !DILocation(line: 1987, column: 14, scope: !3588)
!3588 = distinct !DILexicalBlock(scope: !3486, file: !3, line: 1987, column: 9)
!3589 = !DILocation(line: 1987, column: 14, scope: !3588, atomGroup: 39, atomRank: 2)
!3590 = !DILocation(line: 1987, column: 14, scope: !3588, atomGroup: 39, atomRank: 1)
!3591 = !DILocation(line: 1988, column: 9, scope: !3592)
!3592 = distinct !DILexicalBlock(scope: !3588, file: !3, line: 1987, column: 26)
!3593 = !DILocation(line: 1989, column: 5, scope: !3592)
!3594 = !DILocation(line: 1990, column: 14, scope: !3595)
!3595 = distinct !DILexicalBlock(scope: !3486, file: !3, line: 1990, column: 9)
!3596 = !DILocation(line: 1990, column: 14, scope: !3595, atomGroup: 40, atomRank: 2)
!3597 = !DILocation(line: 1990, column: 14, scope: !3595, atomGroup: 40, atomRank: 1)
!3598 = !DILocation(line: 1991, column: 9, scope: !3599, atomGroup: 41, atomRank: 1)
!3599 = distinct !DILexicalBlock(scope: !3595, file: !3, line: 1990, column: 23)
!3600 = !DILocation(line: 1999, column: 13, scope: !3601, atomGroup: 45, atomRank: 1)
!3601 = distinct !DILexicalBlock(scope: !3599, file: !3, line: 1991, column: 23)
!3602 = !DILocation(line: 2002, column: 13, scope: !3601, atomGroup: 47, atomRank: 1)
!3603 = !DILocation(line: 0, scope: !3601)
!3604 = !DILocation(line: 2007, column: 14, scope: !3605)
!3605 = distinct !DILexicalBlock(scope: !3486, file: !3, line: 2007, column: 9)
!3606 = !DILocation(line: 2007, column: 14, scope: !3605, atomGroup: 48, atomRank: 2)
!3607 = !DILocation(line: 2007, column: 14, scope: !3605, atomGroup: 48, atomRank: 1)
!3608 = !DILocation(line: 2008, column: 14, scope: !3609)
!3609 = distinct !DILexicalBlock(scope: !3605, file: !3, line: 2007, column: 23)
!3610 = !DILocation(line: 2008, column: 26, scope: !3609, atomGroup: 49, atomRank: 1)
!3611 = !DILocation(line: 2009, column: 5, scope: !3609)
!3612 = !DILocation(line: 2010, column: 16, scope: !3613, atomGroup: 50, atomRank: 2)
!3613 = distinct !DILexicalBlock(scope: !3486, file: !3, line: 2010, column: 9)
!3614 = !DILocation(line: 2010, column: 16, scope: !3613, atomGroup: 50, atomRank: 1)
!3615 = !DILocation(line: 2011, column: 9, scope: !3616)
!3616 = distinct !DILexicalBlock(scope: !3613, file: !3, line: 2010, column: 21)
!3617 = !DILocation(line: 2013, column: 16, scope: !3618, atomGroup: 270, atomRank: 1)
!3618 = distinct !DILexicalBlock(scope: !3486, file: !3, line: 2013, column: 9)
!3619 = !DILocation(line: 2013, column: 16, scope: !3618, atomGroup: 51, atomRank: 2)
!3620 = !DILocation(line: 2013, column: 16, scope: !3618, atomGroup: 51, atomRank: 1)
!3621 = !DILocation(line: 2014, column: 206, scope: !3622)
!3622 = distinct !DILexicalBlock(scope: !3618, file: !3, line: 2013, column: 21)
!3623 = !DILocation(line: 2014, column: 9, scope: !3622)
!3624 = !DILocation(line: 2015, column: 5, scope: !3622)
!3625 = !DILocation(line: 2016, column: 12, scope: !3626, atomGroup: 52, atomRank: 2)
!3626 = distinct !DILexicalBlock(scope: !3486, file: !3, line: 2016, column: 9)
!3627 = !DILocation(line: 2016, column: 12, scope: !3626, atomGroup: 52, atomRank: 1)
!3628 = !DILocation(line: 2017, column: 9, scope: !3629)
!3629 = distinct !DILexicalBlock(scope: !3626, file: !3, line: 2016, column: 17)
!3630 = !DILocation(line: 2019, column: 12, scope: !3631, atomGroup: 271, atomRank: 1)
!3631 = distinct !DILexicalBlock(scope: !3486, file: !3, line: 2019, column: 9)
!3632 = !DILocation(line: 2019, column: 12, scope: !3631, atomGroup: 53, atomRank: 2)
!3633 = !DILocation(line: 2019, column: 12, scope: !3631, atomGroup: 53, atomRank: 1)
!3634 = !DILocation(line: 2020, column: 32, scope: !3635)
!3635 = distinct !DILexicalBlock(scope: !3631, file: !3, line: 2019, column: 17)
!3636 = !DILocation(line: 2020, column: 9, scope: !3635)
!3637 = !DILocation(line: 2021, column: 5, scope: !3635)
!3638 = !DILocation(line: 2023, column: 5, scope: !3486, atomGroup: 54, atomRank: 1)
!3639 = !DILocation(line: 2025, column: 9, scope: !3640)
!3640 = distinct !DILexicalBlock(scope: !3486, file: !3, line: 2023, column: 19)
!3641 = !DILocation(line: 2026, column: 9, scope: !3640)
!3642 = !DILocation(line: 2027, column: 9, scope: !3640)
!3643 = !DILocation(line: 2028, column: 9, scope: !3640)
!3644 = !DILocation(line: 2029, column: 9, scope: !3640, atomGroup: 55, atomRank: 1)
!3645 = !DILocation(line: 2031, column: 9, scope: !3640)
!3646 = !DILocation(line: 2032, column: 9, scope: !3640)
!3647 = !DILocation(line: 2033, column: 9, scope: !3640)
!3648 = !DILocation(line: 2034, column: 9, scope: !3640)
!3649 = !DILocation(line: 2035, column: 9, scope: !3640, atomGroup: 56, atomRank: 1)
!3650 = !DILocation(line: 2037, column: 9, scope: !3640)
!3651 = !DILocation(line: 2038, column: 9, scope: !3640)
!3652 = !DILocation(line: 2039, column: 9, scope: !3640)
!3653 = !DILocation(line: 2040, column: 9, scope: !3640)
!3654 = !DILocation(line: 2041, column: 9, scope: !3640, atomGroup: 57, atomRank: 1)
!3655 = !DILocation(line: 2043, column: 9, scope: !3640)
!3656 = !DILocation(line: 2044, column: 9, scope: !3640)
!3657 = !DILocation(line: 2045, column: 9, scope: !3640)
!3658 = !DILocation(line: 2046, column: 9, scope: !3640)
!3659 = !DILocation(line: 2047, column: 9, scope: !3640, atomGroup: 58, atomRank: 1)
!3660 = !DILocation(line: 2049, column: 9, scope: !3640)
!3661 = !DILocation(line: 2050, column: 9, scope: !3640)
!3662 = !DILocation(line: 2051, column: 9, scope: !3640)
!3663 = !DILocation(line: 2052, column: 9, scope: !3640)
!3664 = !DILocation(line: 2053, column: 9, scope: !3640, atomGroup: 59, atomRank: 1)
!3665 = !DILocation(line: 2056, column: 14, scope: !3666, atomGroup: 60, atomRank: 2)
!3666 = distinct !DILexicalBlock(scope: !3486, file: !3, line: 2056, column: 9)
!3667 = !DILocation(line: 2056, column: 14, scope: !3666, atomGroup: 60, atomRank: 1)
!3668 = !DILocation(line: 2057, column: 14, scope: !3669)
!3669 = distinct !DILexicalBlock(scope: !3666, file: !3, line: 2056, column: 19)
!3670 = !DILocation(line: 2057, column: 24, scope: !3669, atomGroup: 61, atomRank: 1)
!3671 = !DILocation(line: 2058, column: 14, scope: !3669)
!3672 = !DILocation(line: 2058, column: 26, scope: !3669, atomGroup: 62, atomRank: 1)
!3673 = !DILocation(line: 2059, column: 5, scope: !3669)
!3674 = !DILocation(line: 2060, column: 14, scope: !3675, atomGroup: 63, atomRank: 2)
!3675 = distinct !DILexicalBlock(scope: !3486, file: !3, line: 2060, column: 9)
!3676 = !DILocation(line: 2060, column: 14, scope: !3675, atomGroup: 63, atomRank: 1)
!3677 = !DILocation(line: 2061, column: 14, scope: !3678)
!3678 = distinct !DILexicalBlock(scope: !3675, file: !3, line: 2060, column: 19)
!3679 = !DILocation(line: 2061, column: 24, scope: !3678, atomGroup: 64, atomRank: 1)
!3680 = !DILocation(line: 2062, column: 14, scope: !3678)
!3681 = !DILocation(line: 2062, column: 26, scope: !3678, atomGroup: 65, atomRank: 1)
!3682 = !DILocation(line: 2063, column: 5, scope: !3678)
!3683 = !DILocation(line: 2064, column: 5, scope: !3486)
!3684 = !DILocation(line: 2064, column: 36, scope: !3486)
!3685 = !DILocation(line: 2064, column: 51, scope: !3486)
!3686 = !DILocation(line: 2064, column: 51, scope: !3486, atomGroup: 66, atomRank: 2)
!3687 = !DILocation(line: 2064, column: 51, scope: !3486, atomGroup: 66, atomRank: 1)
!3688 = !DILocation(line: 2065, column: 14, scope: !3689, atomGroup: 67, atomRank: 2)
!3689 = distinct !DILexicalBlock(scope: !3486, file: !3, line: 2065, column: 9)
!3690 = !DILocation(line: 2065, column: 14, scope: !3689, atomGroup: 67, atomRank: 1)
!3691 = !DILocation(line: 2066, column: 14, scope: !3692)
!3692 = distinct !DILexicalBlock(scope: !3689, file: !3, line: 2065, column: 20)
!3693 = !DILocation(line: 2066, column: 9, scope: !3692)
!3694 = !DILocation(line: 2066, column: 26, scope: !3692, atomGroup: 68, atomRank: 1)
!3695 = !DILocation(line: 2067, column: 5, scope: !3692)
!3696 = !DILocation(line: 2068, column: 32, scope: !3505, atomGroup: 69, atomRank: 2)
!3697 = !DILocation(line: 0, scope: !3505)
!3698 = !DILocation(line: 2068, column: 97, scope: !3505)
!3699 = !DILocation(line: 2069, column: 1, scope: !3486, atomGroup: 71, atomRank: 1)
!3700 = !DISubprogram(name: "BtlSkill_GetId", scope: !3, file: !3, line: 1609, type: !235, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3701 = !DISubprogram(name: "BtlSkill_GetFlags", scope: !3, file: !3, line: 1608, type: !235, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3702 = !DISubprogram(name: "BtlSkill_GetBlastCost", scope: !3, file: !3, line: 1611, type: !235, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3703 = !DISubprogram(name: "BtlSkill_GetHealthChange", scope: !3, file: !3, line: 1617, type: !235, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3704 = !DISubprogram(name: "BtlSkill_GetKiChange", scope: !3, file: !3, line: 1618, type: !235, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3705 = !DISubprogram(name: "BtlSkill_GetFrames", scope: !3, file: !3, line: 1616, type: !235, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3706 = !DISubprogram(name: "BtlSkill_GetStatKind", scope: !3, file: !3, line: 1610, type: !235, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3707 = !DISubprogram(name: "BtlSkill_GetStatLevel0", scope: !3, file: !3, line: 1612, type: !235, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3708 = !DISubprogram(name: "BtlSkill_GetStatLevel1", scope: !3, file: !3, line: 1613, type: !235, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3709 = !DISubprogram(name: "BtlSkill_GetStatLevel2", scope: !3, file: !3, line: 1614, type: !235, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3710 = !DISubprogram(name: "BtlSkill_GetStatLevel3", scope: !3, file: !3, line: 1615, type: !235, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3711 = !DISubprogram(name: "BtlSkill_GetValE", scope: !3, file: !3, line: 1620, type: !235, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3712 = !DISubprogram(name: "BtlSkill_GetValF", scope: !3, file: !3, line: 1619, type: !235, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3713 = !DISubprogram(name: "BtlUtil_Min", scope: !3, file: !3, line: 1520, type: !3714, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3714 = !DISubroutineType(types: !3715)
!3715 = !{!6, !6, !6}
!3716 = !DISubprogram(name: "BtlMember_GetActiveGauge", scope: !3, file: !3, line: 1574, type: !3717, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3717 = !DISubroutineType(types: !3718)
!3718 = !{!3719, !134}
!3719 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3720, size: 64)
!3720 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlActIGauge", file: !136, line: 261, baseType: !3721)
!3721 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlActIGauge", file: !136, line: 253, size: 512, elements: !3722)
!3722 = !{!3723, !3724, !3725, !3726, !3727, !3728, !3732}
!3723 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !3721, file: !136, line: 254, baseType: !6, size: 32)
!3724 = !DIDerivedType(tag: DW_TAG_member, name: "healthMax", scope: !3721, file: !136, line: 255, baseType: !6, size: 32, offset: 32)
!3725 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !3721, file: !136, line: 256, baseType: !6, size: 32, offset: 64)
!3726 = !DIDerivedType(tag: DW_TAG_member, name: "ki", scope: !3721, file: !136, line: 257, baseType: !6, size: 32, offset: 96)
!3727 = !DIDerivedType(tag: DW_TAG_member, name: "kiMax", scope: !3721, file: !136, line: 258, baseType: !6, size: 32, offset: 128)
!3728 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !3721, file: !136, line: 259, baseType: !3729, size: 288, offset: 160)
!3729 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 288, elements: !3730)
!3730 = !{!3731}
!3731 = !DISubrange(count: 36)
!3732 = !DIDerivedType(tag: DW_TAG_member, name: "skillUses", scope: !3721, file: !136, line: 260, baseType: !194, size: 64, offset: 448)
!3733 = !DISubprogram(name: "BtlMember_AddMaxPower", scope: !3, file: !3, line: 1579, type: !220, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3734 = !DISubprogram(name: "BtlStat_SetPenalty", scope: !3, file: !3, line: 1590, type: !3735, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3735 = !DISubroutineType(types: !3736)
!3736 = !{null, !134, !6, !6, !6}
!3737 = !DISubprogram(name: "BtlMember_AddHealth", scope: !3, file: !3, line: 1580, type: !220, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3738 = !DISubprogram(name: "BtlMember_AddKi", scope: !3, file: !3, line: 1582, type: !235, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3739 = !DISubprogram(name: "BtlMember_SpendKi", scope: !3, file: !3, line: 1583, type: !3740, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3740 = !DISubroutineType(types: !3741)
!3741 = !{!6, !134, !6, !6}
!3742 = !DISubprogram(name: "BtlStat_SetBase", scope: !3, file: !3, line: 1585, type: !3743, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3743 = !DISubroutineType(types: !3744)
!3744 = !{null, !134, !6, !6, !6, !6}
!3745 = !DISubprogram(name: "BtlStat_SetTimed", scope: !3, file: !3, line: 1586, type: !3746, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3746 = !DISubroutineType(types: !3747)
!3747 = !{null, !134, !6, !6, !6, !6, !6}
!3748 = !DISubprogram(name: "BtlStat_SetKind2", scope: !3, file: !3, line: 1587, type: !3743, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3749 = !DISubprogram(name: "BtlStat_SetKind3", scope: !3, file: !3, line: 1588, type: !3743, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3750 = !DISubprogram(name: "BtlStat_SetKind4", scope: !3, file: !3, line: 1589, type: !3743, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3751 = distinct !DISubprogram(name: "BtlSkill_UpdateTimers", scope: !3, file: !3, line: 2072, type: !217, scopeLine: 2072, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !111, retainedNodes: !3752, keyInstructions: true)
!3752 = !{!3753}
!3753 = !DILocalVariable(name: "chr", arg: 1, scope: !3751, file: !3, line: 2072, type: !134)
!3754 = !DILocation(line: 0, scope: !3751)
!3755 = !DILocation(line: 2073, column: 9, scope: !3756)
!3756 = distinct !DILexicalBlock(scope: !3751, file: !3, line: 2073, column: 9)
!3757 = !DILocation(line: 2073, column: 9, scope: !3756, atomGroup: 1, atomRank: 2)
!3758 = !DILocation(line: 2073, column: 9, scope: !3756, atomGroup: 1, atomRank: 1)
!3759 = !DILocation(line: 2076, column: 16, scope: !3760)
!3760 = distinct !DILexicalBlock(scope: !3751, file: !3, line: 2076, column: 9)
!3761 = !DILocation(line: 2076, column: 9, scope: !3760)
!3762 = !DILocation(line: 2076, column: 9, scope: !3760, atomGroup: 3, atomRank: 2)
!3763 = !DILocation(line: 2076, column: 9, scope: !3760, atomGroup: 3, atomRank: 1)
!3764 = !DILocation(line: 2076, column: 28, scope: !3760, atomGroup: 4, atomRank: 2)
!3765 = !DILocation(line: 2076, column: 28, scope: !3760, atomGroup: 4, atomRank: 1)
!3766 = !DILocation(line: 2077, column: 26, scope: !3767, atomGroup: 5, atomRank: 1)
!3767 = distinct !DILexicalBlock(scope: !3760, file: !3, line: 2076, column: 33)
!3768 = !DILocation(line: 2078, column: 14, scope: !3767)
!3769 = !DILocation(line: 2078, column: 24, scope: !3767, atomGroup: 6, atomRank: 1)
!3770 = !DILocation(line: 2079, column: 5, scope: !3767)
!3771 = !DILocation(line: 2080, column: 16, scope: !3772)
!3772 = distinct !DILexicalBlock(scope: !3751, file: !3, line: 2080, column: 9)
!3773 = !DILocation(line: 2080, column: 9, scope: !3772)
!3774 = !DILocation(line: 2080, column: 9, scope: !3772, atomGroup: 7, atomRank: 2)
!3775 = !DILocation(line: 2080, column: 9, scope: !3772, atomGroup: 7, atomRank: 1)
!3776 = !DILocation(line: 2080, column: 28, scope: !3772, atomGroup: 8, atomRank: 2)
!3777 = !DILocation(line: 2080, column: 28, scope: !3772, atomGroup: 8, atomRank: 1)
!3778 = !DILocation(line: 2081, column: 26, scope: !3779, atomGroup: 9, atomRank: 1)
!3779 = distinct !DILexicalBlock(scope: !3772, file: !3, line: 2080, column: 33)
!3780 = !DILocation(line: 2082, column: 14, scope: !3779)
!3781 = !DILocation(line: 2082, column: 24, scope: !3779, atomGroup: 10, atomRank: 1)
!3782 = !DILocation(line: 2083, column: 5, scope: !3779)
!3783 = !DILocation(line: 2084, column: 10, scope: !3751)
!3784 = !DILocation(line: 2084, column: 21, scope: !3751)
!3785 = !DILocation(line: 2085, column: 26, scope: !3786, atomGroup: 12, atomRank: 1)
!3786 = distinct !DILexicalBlock(scope: !3751, file: !3, line: 2085, column: 9)
!3787 = !DILocation(line: 2088, column: 14, scope: !3788)
!3788 = distinct !DILexicalBlock(scope: !3751, file: !3, line: 2088, column: 9)
!3789 = !DILocation(line: 2088, column: 22, scope: !3788, atomGroup: 14, atomRank: 2)
!3790 = !DILocation(line: 2091, column: 14, scope: !3791)
!3791 = distinct !DILexicalBlock(scope: !3751, file: !3, line: 2091, column: 9)
!3792 = !DILocation(line: 2091, column: 22, scope: !3791, atomGroup: 16, atomRank: 2)
!3793 = !DILocation(line: 2091, column: 22, scope: !3791, atomGroup: 16, atomRank: 1)
!3794 = !DILocation(line: 0, scope: !3791)
!3795 = !DILocation(line: 2094, column: 10, scope: !3751)
!3796 = !DILocation(line: 2094, column: 21, scope: !3751)
!3797 = !DILocation(line: 2095, column: 26, scope: !3798, atomGroup: 19, atomRank: 1)
!3798 = distinct !DILexicalBlock(scope: !3751, file: !3, line: 2095, column: 9)
!3799 = !DILocation(line: 2098, column: 14, scope: !3800)
!3800 = distinct !DILexicalBlock(scope: !3751, file: !3, line: 2098, column: 9)
!3801 = !DILocation(line: 2098, column: 25, scope: !3800, atomGroup: 21, atomRank: 2)
!3802 = !DILocation(line: 2098, column: 25, scope: !3800, atomGroup: 21, atomRank: 1)
!3803 = !DILocation(line: 2099, column: 24, scope: !3804, atomGroup: 22, atomRank: 2)
!3804 = distinct !DILexicalBlock(scope: !3800, file: !3, line: 2098, column: 30)
!3805 = !DILocation(line: 2099, column: 24, scope: !3804, atomGroup: 22, atomRank: 1)
!3806 = !DILocation(line: 2100, column: 9, scope: !3804)
!3807 = !DILocation(line: 2101, column: 5, scope: !3804)
!3808 = !DILocation(line: 2102, column: 1, scope: !3751, atomGroup: 23, atomRank: 1)
!3809 = !DISubprogram(name: "BtlChars_IsTimeStopped", scope: !3, file: !3, line: 1569, type: !858, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3810 = distinct !DISubprogram(name: "BtlAct_SkillBasic", scope: !3, file: !3, line: 2108, type: !235, scopeLine: 2108, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !111, retainedNodes: !3811, keyInstructions: true)
!3811 = !{!3812, !3813, !3814, !3815, !3816}
!3812 = !DILocalVariable(name: "chr", arg: 1, scope: !3810, file: !3, line: 2108, type: !134)
!3813 = !DILocalVariable(name: "phase", arg: 2, scope: !3810, file: !3, line: 2108, type: !6)
!3814 = !DILocalVariable(name: "cls", scope: !3810, file: !3, line: 2109, type: !6)
!3815 = !DILocalVariable(name: "attr", scope: !3810, file: !3, line: 2110, type: !6)
!3816 = !DILocalVariable(name: "obj", scope: !3817, file: !3, line: 2178, type: !262)
!3817 = distinct !DILexicalBlock(scope: !3818, file: !3, line: 2177, column: 188)
!3818 = distinct !DILexicalBlock(scope: !3819, file: !3, line: 2177, column: 17)
!3819 = distinct !DILexicalBlock(scope: !3820, file: !3, line: 2175, column: 43)
!3820 = distinct !DILexicalBlock(scope: !3821, file: !3, line: 2174, column: 21)
!3821 = distinct !DILexicalBlock(scope: !3810, file: !3, line: 2174, column: 9)
!3822 = !DILocation(line: 0, scope: !3810)
!3823 = !DILocation(line: 2109, column: 15, scope: !3810, atomGroup: 1, atomRank: 2)
!3824 = !DILocation(line: 2110, column: 16, scope: !3810, atomGroup: 2, atomRank: 2)
!3825 = !DILocation(line: 2112, column: 15, scope: !3826, atomGroup: 3, atomRank: 1)
!3826 = distinct !DILexicalBlock(scope: !3810, file: !3, line: 2112, column: 9)
!3827 = !DILocation(line: 0, scope: !3459, inlinedAt: !3828)
!3828 = distinct !DILocation(line: 2113, column: 9, scope: !3829)
!3829 = distinct !DILexicalBlock(scope: !3826, file: !3, line: 2112, column: 21)
!3830 = !DILocation(line: 1869, column: 5, scope: !3459, inlinedAt: !3828, atomGroup: 2, atomRank: 1)
!3831 = !DILocation(line: 1877, column: 5, scope: !3459, inlinedAt: !3828)
!3832 = !DILocation(line: 0, scope: !3468, inlinedAt: !3833)
!3833 = distinct !DILocation(line: 2114, column: 9, scope: !3829)
!3834 = !DILocation(line: 1884, column: 5, scope: !3468, inlinedAt: !3833, atomGroup: 2, atomRank: 1)
!3835 = !DILocation(line: 1892, column: 5, scope: !3468, inlinedAt: !3833)
!3836 = !DILocation(line: 0, scope: !3477, inlinedAt: !3837)
!3837 = distinct !DILocation(line: 2115, column: 9, scope: !3829)
!3838 = !DILocation(line: 1899, column: 5, scope: !3477, inlinedAt: !3837, atomGroup: 2, atomRank: 1)
!3839 = !DILocation(line: 1907, column: 5, scope: !3477, inlinedAt: !3837)
!3840 = !DILocation(line: 2116, column: 20, scope: !3841)
!3841 = distinct !DILexicalBlock(scope: !3829, file: !3, line: 2116, column: 13)
!3842 = !DILocation(line: 2116, column: 20, scope: !3841, atomGroup: 4, atomRank: 2)
!3843 = !DILocation(line: 2116, column: 13, scope: !3841, atomGroup: 4, atomRank: 1)
!3844 = !DILocation(line: 2117, column: 13, scope: !3845)
!3845 = distinct !DILexicalBlock(scope: !3841, file: !3, line: 2116, column: 29)
!3846 = !DILocation(line: 2118, column: 9, scope: !3845)
!3847 = !DILocation(line: 2119, column: 18, scope: !3848)
!3848 = distinct !DILexicalBlock(scope: !3829, file: !3, line: 2119, column: 13)
!3849 = !DILocation(line: 2119, column: 18, scope: !3848, atomGroup: 5, atomRank: 2)
!3850 = !DILocation(line: 2119, column: 18, scope: !3848, atomGroup: 5, atomRank: 1)
!3851 = !DILocation(line: 2120, column: 13, scope: !3852)
!3852 = distinct !DILexicalBlock(scope: !3848, file: !3, line: 2119, column: 23)
!3853 = !DILocation(line: 2121, column: 13, scope: !3852)
!3854 = !DILocation(line: 2122, column: 9, scope: !3852)
!3855 = !DILocation(line: 2123, column: 18, scope: !3856)
!3856 = distinct !DILexicalBlock(scope: !3829, file: !3, line: 2123, column: 13)
!3857 = !DILocation(line: 2123, column: 18, scope: !3856, atomGroup: 6, atomRank: 2)
!3858 = !DILocation(line: 2123, column: 18, scope: !3856, atomGroup: 6, atomRank: 1)
!3859 = !DILocation(line: 2124, column: 13, scope: !3860)
!3860 = distinct !DILexicalBlock(scope: !3856, file: !3, line: 2123, column: 23)
!3861 = !DILocation(line: 2125, column: 13, scope: !3860)
!3862 = !DILocation(line: 2126, column: 13, scope: !3860)
!3863 = !DILocation(line: 2127, column: 9, scope: !3860)
!3864 = !DILocation(line: 2128, column: 18, scope: !3865)
!3865 = distinct !DILexicalBlock(scope: !3829, file: !3, line: 2128, column: 13)
!3866 = !DILocation(line: 2128, column: 18, scope: !3865, atomGroup: 7, atomRank: 2)
!3867 = !DILocation(line: 2128, column: 18, scope: !3865, atomGroup: 7, atomRank: 1)
!3868 = !DILocation(line: 2129, column: 13, scope: !3869)
!3869 = distinct !DILexicalBlock(scope: !3865, file: !3, line: 2128, column: 29)
!3870 = !DILocation(line: 2130, column: 9, scope: !3869)
!3871 = !DILocation(line: 2133, column: 14, scope: !3872)
!3872 = distinct !DILexicalBlock(scope: !3873, file: !3, line: 2133, column: 13)
!3873 = distinct !DILexicalBlock(scope: !3874, file: !3, line: 2132, column: 21)
!3874 = distinct !DILexicalBlock(scope: !3810, file: !3, line: 2132, column: 9)
!3875 = !DILocation(line: 2133, column: 14, scope: !3872, atomGroup: 9, atomRank: 2)
!3876 = !DILocation(line: 2133, column: 182, scope: !3872, atomGroup: 9, atomRank: 1)
!3877 = !DILocation(line: 2133, column: 186, scope: !3872)
!3878 = !DILocation(line: 2133, column: 186, scope: !3872, atomGroup: 10, atomRank: 2)
!3879 = !DILocation(line: 2133, column: 182, scope: !3872, atomGroup: 10, atomRank: 1)
!3880 = !DILocation(line: 2134, column: 13, scope: !3881)
!3881 = distinct !DILexicalBlock(scope: !3872, file: !3, line: 2133, column: 355)
!3882 = !DILocation(line: 2135, column: 9, scope: !3881)
!3883 = !DILocation(line: 2136, column: 13, scope: !3884)
!3884 = distinct !DILexicalBlock(scope: !3873, file: !3, line: 2136, column: 13)
!3885 = !DILocation(line: 2136, column: 13, scope: !3884, atomGroup: 11, atomRank: 2)
!3886 = !DILocation(line: 2136, column: 13, scope: !3884, atomGroup: 11, atomRank: 1)
!3887 = !DILocation(line: 2137, column: 13, scope: !3888)
!3888 = distinct !DILexicalBlock(scope: !3884, file: !3, line: 2136, column: 186)
!3889 = !DILocation(line: 2138, column: 22, scope: !3890)
!3890 = distinct !DILexicalBlock(scope: !3888, file: !3, line: 2138, column: 17)
!3891 = !DILocation(line: 2138, column: 22, scope: !3890, atomGroup: 12, atomRank: 2)
!3892 = !DILocation(line: 2138, column: 22, scope: !3890, atomGroup: 12, atomRank: 1)
!3893 = !DILocation(line: 2139, column: 17, scope: !3894)
!3894 = distinct !DILexicalBlock(scope: !3890, file: !3, line: 2138, column: 30)
!3895 = !DILocation(line: 2140, column: 13, scope: !3894)
!3896 = !DILocation(line: 2141, column: 13, scope: !3888)
!3897 = !DILocation(line: 2142, column: 9, scope: !3888)
!3898 = !DILocation(line: 2143, column: 9, scope: !3873)
!3899 = !DILocation(line: 2144, column: 9, scope: !3873)
!3900 = !DILocation(line: 2145, column: 13, scope: !3901)
!3901 = distinct !DILexicalBlock(scope: !3873, file: !3, line: 2145, column: 13)
!3902 = !DILocation(line: 2145, column: 41, scope: !3901)
!3903 = !DILocation(line: 2145, column: 41, scope: !3901, atomGroup: 13, atomRank: 2)
!3904 = !DILocation(line: 2145, column: 41, scope: !3901, atomGroup: 13, atomRank: 1)
!3905 = !DILocation(line: 2146, column: 13, scope: !3906)
!3906 = distinct !DILexicalBlock(scope: !3901, file: !3, line: 2145, column: 54)
!3907 = !DILocation(line: 2147, column: 13, scope: !3906)
!3908 = !DILocation(line: 2148, column: 9, scope: !3906)
!3909 = !DILocation(line: 2149, column: 13, scope: !3910)
!3910 = distinct !DILexicalBlock(scope: !3873, file: !3, line: 2149, column: 13)
!3911 = !DILocation(line: 2149, column: 41, scope: !3910)
!3912 = !DILocation(line: 2149, column: 41, scope: !3910, atomGroup: 14, atomRank: 2)
!3913 = !DILocation(line: 2149, column: 41, scope: !3910, atomGroup: 14, atomRank: 1)
!3914 = !DILocation(line: 2150, column: 13, scope: !3915)
!3915 = distinct !DILexicalBlock(scope: !3910, file: !3, line: 2149, column: 54)
!3916 = !DILocation(line: 2151, column: 9, scope: !3915)
!3917 = !DILocation(line: 2152, column: 13, scope: !3918)
!3918 = distinct !DILexicalBlock(scope: !3873, file: !3, line: 2152, column: 13)
!3919 = !DILocation(line: 2152, column: 41, scope: !3918)
!3920 = !DILocation(line: 2152, column: 41, scope: !3918, atomGroup: 15, atomRank: 2)
!3921 = !DILocation(line: 2152, column: 41, scope: !3918, atomGroup: 15, atomRank: 1)
!3922 = !DILocation(line: 2153, column: 13, scope: !3923)
!3923 = distinct !DILexicalBlock(scope: !3918, file: !3, line: 2152, column: 54)
!3924 = !DILocation(line: 2154, column: 9, scope: !3923)
!3925 = !DILocation(line: 2155, column: 13, scope: !3926)
!3926 = distinct !DILexicalBlock(scope: !3873, file: !3, line: 2155, column: 13)
!3927 = !DILocation(line: 2155, column: 41, scope: !3926)
!3928 = !DILocation(line: 2155, column: 41, scope: !3926, atomGroup: 16, atomRank: 2)
!3929 = !DILocation(line: 2155, column: 41, scope: !3926, atomGroup: 16, atomRank: 1)
!3930 = !DILocation(line: 2156, column: 13, scope: !3931)
!3931 = distinct !DILexicalBlock(scope: !3926, file: !3, line: 2155, column: 54)
!3932 = !DILocation(line: 2157, column: 9, scope: !3931)
!3933 = !DILocation(line: 2158, column: 9, scope: !3873)
!3934 = !DILocation(line: 2159, column: 18, scope: !3935)
!3935 = distinct !DILexicalBlock(scope: !3873, file: !3, line: 2159, column: 13)
!3936 = !DILocation(line: 2159, column: 18, scope: !3935, atomGroup: 17, atomRank: 2)
!3937 = !DILocation(line: 2159, column: 18, scope: !3935, atomGroup: 17, atomRank: 1)
!3938 = !DILocation(line: 2160, column: 13, scope: !3939)
!3939 = distinct !DILexicalBlock(scope: !3935, file: !3, line: 2159, column: 29)
!3940 = !DILocation(line: 2161, column: 13, scope: !3939)
!3941 = !DILocation(line: 2162, column: 13, scope: !3939)
!3942 = !DILocation(line: 2163, column: 13, scope: !3939)
!3943 = !DILocation(line: 2164, column: 13, scope: !3939)
!3944 = !DILocation(line: 2165, column: 13, scope: !3939)
!3945 = !DILocation(line: 2166, column: 13, scope: !3939)
!3946 = !DILocation(line: 2167, column: 13, scope: !3939)
!3947 = !DILocation(line: 2168, column: 13, scope: !3939)
!3948 = !DILocation(line: 2169, column: 9, scope: !3939)
!3949 = !DILocation(line: 2170, column: 13, scope: !3950)
!3950 = distinct !DILexicalBlock(scope: !3873, file: !3, line: 2170, column: 13)
!3951 = !DILocation(line: 2170, column: 38, scope: !3950, atomGroup: 18, atomRank: 2)
!3952 = !DILocation(line: 2170, column: 38, scope: !3950, atomGroup: 18, atomRank: 1)
!3953 = !DILocation(line: 2171, column: 13, scope: !3954)
!3954 = distinct !DILexicalBlock(scope: !3950, file: !3, line: 2170, column: 44)
!3955 = !DILocation(line: 2172, column: 9, scope: !3954)
!3956 = !DILocation(line: 2175, column: 17, scope: !3820, atomGroup: 20, atomRank: 2)
!3957 = !DILocation(line: 2175, column: 9, scope: !3820, atomGroup: 20, atomRank: 1)
!3958 = !DILocation(line: 2177, column: 18, scope: !3818)
!3959 = !DILocation(line: 2177, column: 18, scope: !3818, atomGroup: 21, atomRank: 2)
!3960 = !DILocation(line: 2177, column: 17, scope: !3818, atomGroup: 21, atomRank: 1)
!3961 = !DILocation(line: 2178, column: 51, scope: !3817, atomGroup: 22, atomRank: 2)
!3962 = !DILocation(line: 0, scope: !3817)
!3963 = !DILocation(line: 2180, column: 26, scope: !3964)
!3964 = distinct !DILexicalBlock(scope: !3817, file: !3, line: 2180, column: 21)
!3965 = !DILocation(line: 2180, column: 32, scope: !3964)
!3966 = !DILocation(line: 2180, column: 32, scope: !3964, atomGroup: 23, atomRank: 2)
!3967 = !DILocation(line: 2180, column: 32, scope: !3964, atomGroup: 23, atomRank: 1)
!3968 = !DILocation(line: 2181, column: 41, scope: !3969)
!3969 = distinct !DILexicalBlock(scope: !3964, file: !3, line: 2180, column: 43)
!3970 = !DILocation(line: 2181, column: 21, scope: !3969)
!3971 = !DILocation(line: 2187, column: 188, scope: !3819)
!3972 = !DILocation(line: 2187, column: 13, scope: !3819)
!3973 = !DILocation(line: 2188, column: 13, scope: !3819, atomGroup: 26, atomRank: 1)
!3974 = !DILocation(line: 2191, column: 1, scope: !3810, atomGroup: 27, atomRank: 1)
!3975 = !DISubprogram(name: "BtlAct_GetCurrentClass", scope: !3, file: !3, line: 1552, type: !226, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3976 = !DISubprogram(name: "BtlMove_TurnPitch", scope: !3, file: !3, line: 1540, type: !132, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3977 = !DISubprogram(name: "BtlObj_SetColorMode", scope: !3, file: !3, line: 1571, type: !3978, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3978 = !DISubroutineType(types: !3979)
!3979 = !{null, !3980, !6, !6}
!3980 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !263, size: 64)
!3981 = distinct !DISubprogram(name: "BtlAct_SkillTeleport", scope: !3, file: !3, line: 2197, type: !235, scopeLine: 2197, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !111, retainedNodes: !3982, keyInstructions: true)
!3982 = !{!3983, !3984, !3985, !3986}
!3983 = !DILocalVariable(name: "chr", arg: 1, scope: !3981, file: !3, line: 2197, type: !134)
!3984 = !DILocalVariable(name: "phase", arg: 2, scope: !3981, file: !3, line: 2197, type: !6)
!3985 = !DILocalVariable(name: "timer", scope: !3981, file: !3, line: 2198, type: !708)
!3986 = !DILocalVariable(name: "cls", scope: !3981, file: !3, line: 2199, type: !6)
!3987 = !DILocation(line: 0, scope: !3981)
!3988 = !DILocation(line: 2198, column: 35, scope: !3981, atomGroup: 1, atomRank: 3)
!3989 = !DILocation(line: 2198, column: 34, scope: !3981, atomGroup: 1, atomRank: 2)
!3990 = !DILocation(line: 2199, column: 15, scope: !3981, atomGroup: 2, atomRank: 2)
!3991 = !DILocation(line: 2201, column: 15, scope: !3992, atomGroup: 3, atomRank: 1)
!3992 = distinct !DILexicalBlock(scope: !3981, file: !3, line: 2201, column: 9)
!3993 = !DILocation(line: 0, scope: !3459, inlinedAt: !3994)
!3994 = distinct !DILocation(line: 2202, column: 9, scope: !3995)
!3995 = distinct !DILexicalBlock(scope: !3992, file: !3, line: 2201, column: 21)
!3996 = !DILocation(line: 1869, column: 5, scope: !3459, inlinedAt: !3994, atomGroup: 2, atomRank: 1)
!3997 = !DILocation(line: 1877, column: 5, scope: !3459, inlinedAt: !3994)
!3998 = !DILocation(line: 0, scope: !3477, inlinedAt: !3999)
!3999 = distinct !DILocation(line: 2203, column: 9, scope: !3995)
!4000 = !DILocation(line: 1899, column: 5, scope: !3477, inlinedAt: !3999, atomGroup: 2, atomRank: 1)
!4001 = !DILocation(line: 1907, column: 5, scope: !3477, inlinedAt: !3999)
!4002 = !DILocation(line: 2204, column: 9, scope: !3995)
!4003 = !DILocation(line: 2205, column: 9, scope: !3995)
!4004 = !DILocation(line: 2207, column: 15, scope: !4005, atomGroup: 4, atomRank: 1)
!4005 = distinct !DILexicalBlock(scope: !3981, file: !3, line: 2207, column: 9)
!4006 = !DILocation(line: 2208, column: 14, scope: !4007)
!4007 = distinct !DILexicalBlock(scope: !4008, file: !3, line: 2208, column: 13)
!4008 = distinct !DILexicalBlock(scope: !4005, file: !3, line: 2207, column: 21)
!4009 = !DILocation(line: 2208, column: 14, scope: !4007, atomGroup: 5, atomRank: 2)
!4010 = !DILocation(line: 2208, column: 13, scope: !4007, atomGroup: 5, atomRank: 1)
!4011 = !DILocation(line: 2209, column: 13, scope: !4012)
!4012 = distinct !DILexicalBlock(scope: !4007, file: !3, line: 2208, column: 184)
!4013 = !DILocation(line: 2210, column: 17, scope: !4014)
!4014 = distinct !DILexicalBlock(scope: !4012, file: !3, line: 2210, column: 17)
!4015 = !DILocation(line: 2210, column: 17, scope: !4014, atomGroup: 6, atomRank: 2)
!4016 = !DILocation(line: 2210, column: 17, scope: !4014, atomGroup: 6, atomRank: 1)
!4017 = !DILocation(line: 2211, column: 17, scope: !4018)
!4018 = distinct !DILexicalBlock(scope: !4014, file: !3, line: 2210, column: 210)
!4019 = !DILocation(line: 2212, column: 17, scope: !4018)
!4020 = !DILocation(line: 2213, column: 17, scope: !4018)
!4021 = !DILocation(line: 2214, column: 13, scope: !4018)
!4022 = !DILocation(line: 2215, column: 13, scope: !4012)
!4023 = !DILocation(line: 2216, column: 13, scope: !4012)
!4024 = !DILocation(line: 2217, column: 9, scope: !4012)
!4025 = !DILocation(line: 2218, column: 13, scope: !4026)
!4026 = distinct !DILexicalBlock(scope: !4007, file: !3, line: 2217, column: 16)
!4027 = !DILocation(line: 2219, column: 13, scope: !4026)
!4028 = !DILocation(line: 2220, column: 13, scope: !4026)
!4029 = !DILocation(line: 2221, column: 13, scope: !4026)
!4030 = !DILocation(line: 2222, column: 13, scope: !4026)
!4031 = !DILocation(line: 2223, column: 13, scope: !4026)
!4032 = !DILocation(line: 2223, column: 209, scope: !4026)
!4033 = !DILocation(line: 2223, column: 215, scope: !4026, atomGroup: 7, atomRank: 1)
!4034 = !DILocation(line: 2224, column: 13, scope: !4026)
!4035 = !DILocation(line: 2224, column: 209, scope: !4026)
!4036 = !DILocation(line: 2224, column: 215, scope: !4026, atomGroup: 8, atomRank: 1)
!4037 = !DILocation(line: 2225, column: 29, scope: !4026, atomGroup: 10, atomRank: 2)
!4038 = !DILocation(line: 2225, column: 29, scope: !4026, atomGroup: 9, atomRank: 2)
!4039 = !DILocation(line: 2225, column: 29, scope: !4026, atomGroup: 9, atomRank: 1)
!4040 = !DILocation(line: 2225, column: 13, scope: !4026, atomGroup: 10, atomRank: 1)
!4041 = !DILocation(line: 2227, column: 21, scope: !4042)
!4042 = distinct !DILexicalBlock(scope: !4043, file: !3, line: 2227, column: 21)
!4043 = distinct !DILexicalBlock(scope: !4026, file: !3, line: 2225, column: 33)
!4044 = !DILocation(line: 2227, column: 21, scope: !4042, atomGroup: 11, atomRank: 2)
!4045 = !DILocation(line: 2227, column: 21, scope: !4042, atomGroup: 11, atomRank: 1)
!4046 = !DILocation(line: 2228, column: 21, scope: !4047)
!4047 = distinct !DILexicalBlock(scope: !4042, file: !3, line: 2227, column: 188)
!4048 = !DILocation(line: 2229, column: 21, scope: !4047)
!4049 = !DILocation(line: 2230, column: 17, scope: !4047)
!4050 = !DILocation(line: 2233, column: 21, scope: !4051)
!4051 = distinct !DILexicalBlock(scope: !4043, file: !3, line: 2233, column: 21)
!4052 = !DILocation(line: 2233, column: 21, scope: !4051, atomGroup: 13, atomRank: 2)
!4053 = !DILocation(line: 2233, column: 21, scope: !4051, atomGroup: 13, atomRank: 1)
!4054 = !DILocation(line: 2234, column: 21, scope: !4055)
!4055 = distinct !DILexicalBlock(scope: !4051, file: !3, line: 2233, column: 188)
!4056 = !DILocation(line: 2235, column: 21, scope: !4055)
!4057 = !DILocation(line: 2236, column: 21, scope: !4055)
!4058 = !DILocation(line: 2237, column: 21, scope: !4055)
!4059 = !DILocation(line: 2238, column: 21, scope: !4055)
!4060 = !DILocation(line: 2239, column: 21, scope: !4055)
!4061 = !DILocation(line: 2240, column: 21, scope: !4055)
!4062 = !DILocation(line: 2241, column: 21, scope: !4055)
!4063 = !DILocation(line: 2242, column: 21, scope: !4055)
!4064 = !DILocation(line: 2243, column: 17, scope: !4055)
!4065 = !DILocation(line: 2246, column: 21, scope: !4066)
!4066 = distinct !DILexicalBlock(scope: !4043, file: !3, line: 2246, column: 21)
!4067 = !DILocation(line: 2246, column: 21, scope: !4066, atomGroup: 15, atomRank: 2)
!4068 = !DILocation(line: 2246, column: 21, scope: !4066, atomGroup: 15, atomRank: 1)
!4069 = !DILocation(line: 2247, column: 21, scope: !4070)
!4070 = distinct !DILexicalBlock(scope: !4066, file: !3, line: 2246, column: 188)
!4071 = !DILocation(line: 2248, column: 21, scope: !4070)
!4072 = !DILocation(line: 2249, column: 17, scope: !4070)
!4073 = !DILocation(line: 2252, column: 17, scope: !4043)
!4074 = !DILocation(line: 2253, column: 17, scope: !4043, atomGroup: 17, atomRank: 1)
!4075 = !DILocation(line: 2255, column: 17, scope: !4076)
!4076 = distinct !DILexicalBlock(scope: !4026, file: !3, line: 2255, column: 17)
!4077 = !DILocation(line: 2255, column: 24, scope: !4076, atomGroup: 18, atomRank: 2)
!4078 = !DILocation(line: 2255, column: 24, scope: !4076, atomGroup: 18, atomRank: 1)
!4079 = !DILocation(line: 2256, column: 17, scope: !4080)
!4080 = distinct !DILexicalBlock(scope: !4076, file: !3, line: 2255, column: 30)
!4081 = !DILocation(line: 2258, column: 17, scope: !4082)
!4082 = distinct !DILexicalBlock(scope: !4026, file: !3, line: 2258, column: 17)
!4083 = !DILocation(line: 2258, column: 24, scope: !4082, atomGroup: 19, atomRank: 2)
!4084 = !DILocation(line: 2258, column: 24, scope: !4082, atomGroup: 19, atomRank: 1)
!4085 = !DILocation(line: 2259, column: 17, scope: !4086)
!4086 = distinct !DILexicalBlock(scope: !4082, file: !3, line: 2258, column: 29)
!4087 = !DILocation(line: 2260, column: 13, scope: !4086)
!4088 = !DILocation(line: 2263, column: 1, scope: !3981, atomGroup: 20, atomRank: 1)
!4089 = !DISubprogram(name: "BtlChar_SetSmallVibration", scope: !3, file: !3, line: 1510, type: !4090, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4090 = !DISubroutineType(types: !4091)
!4091 = !{null, !134, !33}
!4092 = !DISubprogram(name: "BtlMove_SnapToOpponent", scope: !3, file: !3, line: 1541, type: !217, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4093 = !DISubprogram(name: "BtlMove_WarpBehindOpponent", scope: !3, file: !3, line: 1542, type: !4090, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4094 = !DISubprogram(name: "BtlMove_SetDirection", scope: !3, file: !3, line: 1543, type: !220, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4095 = distinct !DISubprogram(name: "BtlAct_SkillInstant", scope: !3, file: !3, line: 2266, type: !235, scopeLine: 2266, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !111, retainedNodes: !4096, keyInstructions: true)
!4096 = !{!4097, !4098, !4099, !4100, !4106}
!4097 = !DILocalVariable(name: "chr", arg: 1, scope: !4095, file: !3, line: 2266, type: !134)
!4098 = !DILocalVariable(name: "phase", arg: 2, scope: !4095, file: !3, line: 2266, type: !6)
!4099 = !DILocalVariable(name: "cls", scope: !4095, file: !3, line: 2267, type: !6)
!4100 = !DILocalVariable(name: "__r2l120", scope: !4101, file: !3, line: 2280, type: !6)
!4101 = distinct !DILexicalBlock(scope: !4102, file: !3, line: 2280, column: 14)
!4102 = distinct !DILexicalBlock(scope: !4103, file: !3, line: 2279, column: 43)
!4103 = distinct !DILexicalBlock(scope: !4104, file: !3, line: 2279, column: 13)
!4104 = distinct !DILexicalBlock(scope: !4105, file: !3, line: 2277, column: 21)
!4105 = distinct !DILexicalBlock(scope: !4095, file: !3, line: 2277, column: 9)
!4106 = !DILocalVariable(name: "__r2l121", scope: !4101, file: !3, line: 2280, type: !134)
!4107 = !DILocation(line: 0, scope: !4095)
!4108 = !DILocation(line: 2267, column: 15, scope: !4095, atomGroup: 1, atomRank: 2)
!4109 = !DILocation(line: 2269, column: 15, scope: !4110, atomGroup: 2, atomRank: 1)
!4110 = distinct !DILexicalBlock(scope: !4095, file: !3, line: 2269, column: 9)
!4111 = !DILocation(line: 2270, column: 9, scope: !4112)
!4112 = distinct !DILexicalBlock(scope: !4110, file: !3, line: 2269, column: 21)
!4113 = !DILocation(line: 2272, column: 15, scope: !4114, atomGroup: 3, atomRank: 1)
!4114 = distinct !DILexicalBlock(scope: !4095, file: !3, line: 2272, column: 9)
!4115 = !DILocation(line: 2273, column: 9, scope: !4116)
!4116 = distinct !DILexicalBlock(scope: !4114, file: !3, line: 2272, column: 21)
!4117 = !DILocation(line: 2274, column: 9, scope: !4116)
!4118 = !DILocation(line: 2275, column: 9, scope: !4116)
!4119 = !DILocation(line: 2277, column: 15, scope: !4105, atomGroup: 4, atomRank: 1)
!4120 = !DILocation(line: 2278, column: 9, scope: !4104)
!4121 = !DILocation(line: 2279, column: 13, scope: !4103)
!4122 = !DILocation(line: 2279, column: 13, scope: !4103, atomGroup: 5, atomRank: 2)
!4123 = !DILocation(line: 2279, column: 13, scope: !4103, atomGroup: 5, atomRank: 1)
!4124 = !DILocation(line: 2280, column: 40, scope: !4101, atomGroup: 6, atomRank: 2)
!4125 = !DILocation(line: 0, scope: !4101)
!4126 = !DILocation(line: 2280, column: 221, scope: !4101)
!4127 = !DILocation(line: 2281, column: 9, scope: !4102)
!4128 = !DILocation(line: 2283, column: 1, scope: !4095, atomGroup: 8, atomRank: 1)
!4129 = distinct !DISubprogram(name: "BtlDecide_Main", scope: !3, file: !3, line: 2317, type: !235, scopeLine: 2317, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !111, retainedNodes: !4130, keyInstructions: true)
!4130 = !{!4131, !4132, !4133, !4136, !4139, !4140, !4143, !4144, !4148}
!4131 = !DILocalVariable(name: "chr", arg: 1, scope: !4129, file: !3, line: 2317, type: !134)
!4132 = !DILocalVariable(name: "mask", arg: 2, scope: !4129, file: !3, line: 2317, type: !6)
!4133 = !DILocalVariable(name: "ok", scope: !4134, file: !3, line: 2339, type: !6)
!4134 = distinct !DILexicalBlock(scope: !4135, file: !3, line: 2338, column: 229)
!4135 = distinct !DILexicalBlock(scope: !4129, file: !3, line: 2338, column: 9)
!4136 = !DILocalVariable(name: "__r2l122", scope: !4137, file: !3, line: 2401, type: !6)
!4137 = distinct !DILexicalBlock(scope: !4138, file: !3, line: 2401, column: 13)
!4138 = distinct !DILexicalBlock(scope: !4129, file: !3, line: 2400, column: 9)
!4139 = !DILocalVariable(name: "__r2l123", scope: !4137, file: !3, line: 2401, type: !134)
!4140 = !DILocalVariable(name: "__r2l124", scope: !4141, file: !3, line: 2420, type: !6)
!4141 = distinct !DILexicalBlock(scope: !4142, file: !3, line: 2420, column: 13)
!4142 = distinct !DILexicalBlock(scope: !4129, file: !3, line: 2419, column: 9)
!4143 = !DILocalVariable(name: "__r2l125", scope: !4141, file: !3, line: 2420, type: !134)
!4144 = !DILocalVariable(name: "__r2l126", scope: !4145, file: !3, line: 2478, type: !6)
!4145 = distinct !DILexicalBlock(scope: !4146, file: !3, line: 2478, column: 10)
!4146 = distinct !DILexicalBlock(scope: !4147, file: !3, line: 2477, column: 405)
!4147 = distinct !DILexicalBlock(scope: !4129, file: !3, line: 2477, column: 9)
!4148 = !DILocalVariable(name: "__r2l127", scope: !4145, file: !3, line: 2478, type: !134)
!4149 = !DILocation(line: 0, scope: !4129)
!4150 = !DILocation(line: 2318, column: 10, scope: !4151)
!4151 = distinct !DILexicalBlock(scope: !4129, file: !3, line: 2318, column: 9)
!4152 = !DILocation(line: 2318, column: 10, scope: !4151, atomGroup: 1, atomRank: 2)
!4153 = !DILocation(line: 2318, column: 9, scope: !4151, atomGroup: 1, atomRank: 1)
!4154 = !DILocation(line: 2321, column: 15, scope: !4155)
!4155 = distinct !DILexicalBlock(scope: !4129, file: !3, line: 2321, column: 9)
!4156 = !DILocation(line: 2321, column: 15, scope: !4155, atomGroup: 3, atomRank: 2)
!4157 = !DILocation(line: 2321, column: 29, scope: !4155, atomGroup: 3, atomRank: 1)
!4158 = !DILocation(line: 2321, column: 32, scope: !4155)
!4159 = !DILocation(line: 2321, column: 32, scope: !4155, atomGroup: 4, atomRank: 2)
!4160 = !DILocation(line: 2321, column: 29, scope: !4155, atomGroup: 4, atomRank: 1)
!4161 = !DILocation(line: 2322, column: 9, scope: !4162)
!4162 = distinct !DILexicalBlock(scope: !4155, file: !3, line: 2321, column: 64)
!4163 = !DILocation(line: 2323, column: 13, scope: !4164)
!4164 = distinct !DILexicalBlock(scope: !4162, file: !3, line: 2323, column: 13)
!4165 = !DILocation(line: 2323, column: 13, scope: !4164, atomGroup: 5, atomRank: 2)
!4166 = !DILocation(line: 2323, column: 13, scope: !4164, atomGroup: 5, atomRank: 1)
!4167 = !DILocation(line: 2324, column: 13, scope: !4168)
!4168 = distinct !DILexicalBlock(scope: !4164, file: !3, line: 2323, column: 48)
!4169 = !DILocation(line: 2325, column: 13, scope: !4168, atomGroup: 6, atomRank: 1)
!4170 = !DILocation(line: 2328, column: 15, scope: !4171)
!4171 = distinct !DILexicalBlock(scope: !4129, file: !3, line: 2328, column: 9)
!4172 = !DILocation(line: 2328, column: 15, scope: !4171, atomGroup: 7, atomRank: 2)
!4173 = !DILocation(line: 2328, column: 24, scope: !4171, atomGroup: 7, atomRank: 1)
!4174 = !DILocation(line: 2328, column: 27, scope: !4171)
!4175 = !DILocation(line: 2328, column: 27, scope: !4171, atomGroup: 8, atomRank: 2)
!4176 = !DILocation(line: 2328, column: 24, scope: !4171, atomGroup: 8, atomRank: 1)
!4177 = !DILocation(line: 2329, column: 13, scope: !4178)
!4178 = distinct !DILexicalBlock(scope: !4179, file: !3, line: 2329, column: 13)
!4179 = distinct !DILexicalBlock(scope: !4171, file: !3, line: 2328, column: 55)
!4180 = !DILocation(line: 2329, column: 13, scope: !4178, atomGroup: 9, atomRank: 2)
!4181 = !DILocation(line: 2329, column: 13, scope: !4178, atomGroup: 9, atomRank: 1)
!4182 = !DILocation(line: 2330, column: 13, scope: !4183)
!4183 = distinct !DILexicalBlock(scope: !4178, file: !3, line: 2329, column: 48)
!4184 = !DILocation(line: 2331, column: 13, scope: !4183, atomGroup: 10, atomRank: 1)
!4185 = !DILocation(line: 2333, column: 13, scope: !4186)
!4186 = distinct !DILexicalBlock(scope: !4179, file: !3, line: 2333, column: 13)
!4187 = !DILocation(line: 2333, column: 13, scope: !4186, atomGroup: 11, atomRank: 2)
!4188 = !DILocation(line: 2333, column: 179, scope: !4186, atomGroup: 11, atomRank: 1)
!4189 = !DILocation(line: 2333, column: 182, scope: !4186)
!4190 = !DILocation(line: 2333, column: 182, scope: !4186, atomGroup: 12, atomRank: 2)
!4191 = !DILocation(line: 2333, column: 179, scope: !4186, atomGroup: 12, atomRank: 1)
!4192 = !DILocation(line: 2334, column: 13, scope: !4193)
!4193 = distinct !DILexicalBlock(scope: !4186, file: !3, line: 2333, column: 217)
!4194 = !DILocation(line: 2335, column: 13, scope: !4193, atomGroup: 13, atomRank: 1)
!4195 = !DILocation(line: 2338, column: 15, scope: !4135)
!4196 = !DILocation(line: 2338, column: 15, scope: !4135, atomGroup: 14, atomRank: 2)
!4197 = !DILocation(line: 2338, column: 28, scope: !4135, atomGroup: 14, atomRank: 1)
!4198 = !DILocation(line: 2338, column: 31, scope: !4135)
!4199 = !DILocation(line: 2338, column: 31, scope: !4135, atomGroup: 15, atomRank: 2)
!4200 = !DILocation(line: 2338, column: 59, scope: !4135, atomGroup: 15, atomRank: 1)
!4201 = !DILocation(line: 2338, column: 62, scope: !4135)
!4202 = !DILocation(line: 2338, column: 62, scope: !4135, atomGroup: 16, atomRank: 2)
!4203 = !DILocation(line: 2338, column: 59, scope: !4135, atomGroup: 16, atomRank: 1)
!4204 = !DILocation(line: 0, scope: !4134)
!4205 = !DILocation(line: 2341, column: 14, scope: !4206)
!4206 = distinct !DILexicalBlock(scope: !4134, file: !3, line: 2341, column: 13)
!4207 = !DILocation(line: 2341, column: 14, scope: !4206, atomGroup: 18, atomRank: 2)
!4208 = !DILocation(line: 2344, column: 13, scope: !4209)
!4209 = distinct !DILexicalBlock(scope: !4134, file: !3, line: 2344, column: 13)
!4210 = !DILocation(line: 2344, column: 170, scope: !4209, atomGroup: 20, atomRank: 2)
!4211 = !DILocation(line: 2347, column: 13, scope: !4212, atomGroup: 22, atomRank: 2)
!4212 = distinct !DILexicalBlock(scope: !4134, file: !3, line: 2347, column: 13)
!4213 = !DILocation(line: 2347, column: 16, scope: !4212, atomGroup: 22, atomRank: 1)
!4214 = !DILocation(line: 2347, column: 19, scope: !4212)
!4215 = !DILocation(line: 2347, column: 19, scope: !4212, atomGroup: 23, atomRank: 2)
!4216 = !DILocation(line: 2347, column: 16, scope: !4212, atomGroup: 23, atomRank: 1)
!4217 = !DILocation(line: 2348, column: 13, scope: !4218)
!4218 = distinct !DILexicalBlock(scope: !4212, file: !3, line: 2347, column: 54)
!4219 = !DILocation(line: 2357, column: 17, scope: !4220)
!4220 = distinct !DILexicalBlock(scope: !4221, file: !3, line: 2357, column: 11)
!4221 = distinct !DILexicalBlock(scope: !4129, file: !3, line: 2356, column: 5)
!4222 = !DILocation(line: 2357, column: 17, scope: !4220, atomGroup: 25, atomRank: 2)
!4223 = !DILocation(line: 2357, column: 26, scope: !4220, atomGroup: 25, atomRank: 1)
!4224 = !DILocation(line: 2357, column: 29, scope: !4220)
!4225 = !DILocation(line: 2357, column: 29, scope: !4220, atomGroup: 26, atomRank: 2)
!4226 = !DILocation(line: 2357, column: 26, scope: !4220, atomGroup: 26, atomRank: 1)
!4227 = !DILocation(line: 2358, column: 17, scope: !4228)
!4228 = distinct !DILexicalBlock(scope: !4221, file: !3, line: 2358, column: 11)
!4229 = !DILocation(line: 2358, column: 17, scope: !4228, atomGroup: 28, atomRank: 2)
!4230 = !DILocation(line: 2358, column: 26, scope: !4228, atomGroup: 28, atomRank: 1)
!4231 = !DILocation(line: 2358, column: 29, scope: !4228)
!4232 = !DILocation(line: 2358, column: 29, scope: !4228, atomGroup: 29, atomRank: 2)
!4233 = !DILocation(line: 2358, column: 26, scope: !4228, atomGroup: 29, atomRank: 1)
!4234 = !DILocation(line: 2360, column: 15, scope: !4235)
!4235 = distinct !DILexicalBlock(scope: !4129, file: !3, line: 2360, column: 9)
!4236 = !DILocation(line: 2360, column: 15, scope: !4235, atomGroup: 31, atomRank: 2)
!4237 = !DILocation(line: 2360, column: 24, scope: !4235, atomGroup: 31, atomRank: 1)
!4238 = !DILocation(line: 2360, column: 27, scope: !4235)
!4239 = !DILocation(line: 2360, column: 27, scope: !4235, atomGroup: 32, atomRank: 2)
!4240 = !DILocation(line: 2360, column: 24, scope: !4235, atomGroup: 32, atomRank: 1)
!4241 = !DILocation(line: 2361, column: 9, scope: !4242)
!4242 = distinct !DILexicalBlock(scope: !4235, file: !3, line: 2360, column: 61)
!4243 = !DILocation(line: 2362, column: 9, scope: !4242, atomGroup: 33, atomRank: 1)
!4244 = !DILocation(line: 2364, column: 15, scope: !4245)
!4245 = distinct !DILexicalBlock(scope: !4129, file: !3, line: 2364, column: 9)
!4246 = !DILocation(line: 2364, column: 15, scope: !4245, atomGroup: 34, atomRank: 2)
!4247 = !DILocation(line: 2364, column: 25, scope: !4245, atomGroup: 34, atomRank: 1)
!4248 = !DILocation(line: 2364, column: 29, scope: !4245)
!4249 = !DILocation(line: 2364, column: 29, scope: !4245, atomGroup: 35, atomRank: 2)
!4250 = !DILocation(line: 2364, column: 197, scope: !4245, atomGroup: 35, atomRank: 1)
!4251 = !DILocation(line: 2364, column: 200, scope: !4245)
!4252 = !DILocation(line: 2364, column: 200, scope: !4245, atomGroup: 36, atomRank: 2)
!4253 = !DILocation(line: 2364, column: 197, scope: !4245, atomGroup: 36, atomRank: 1)
!4254 = !DILocation(line: 2365, column: 9, scope: !4255)
!4255 = distinct !DILexicalBlock(scope: !4245, file: !3, line: 2364, column: 235)
!4256 = !DILocation(line: 2366, column: 9, scope: !4255, atomGroup: 37, atomRank: 1)
!4257 = !DILocation(line: 2368, column: 15, scope: !4258)
!4258 = distinct !DILexicalBlock(scope: !4129, file: !3, line: 2368, column: 9)
!4259 = !DILocation(line: 2368, column: 15, scope: !4258, atomGroup: 38, atomRank: 2)
!4260 = !DILocation(line: 2368, column: 20, scope: !4258, atomGroup: 38, atomRank: 1)
!4261 = !DILocation(line: 2368, column: 23, scope: !4258)
!4262 = !DILocation(line: 2368, column: 23, scope: !4258, atomGroup: 39, atomRank: 2)
!4263 = !DILocation(line: 2368, column: 191, scope: !4258, atomGroup: 39, atomRank: 1)
!4264 = !DILocation(line: 2368, column: 195, scope: !4258)
!4265 = !DILocation(line: 2368, column: 195, scope: !4258, atomGroup: 40, atomRank: 2)
!4266 = !DILocation(line: 2368, column: 364, scope: !4258, atomGroup: 40, atomRank: 1)
!4267 = !DILocation(line: 2368, column: 368, scope: !4258)
!4268 = !DILocation(line: 2368, column: 368, scope: !4258, atomGroup: 41, atomRank: 2)
!4269 = !DILocation(line: 2369, column: 9, scope: !4258, atomGroup: 41, atomRank: 1)
!4270 = !DILocation(line: 2369, column: 12, scope: !4258)
!4271 = !DILocation(line: 2369, column: 12, scope: !4258, atomGroup: 42, atomRank: 2)
!4272 = !DILocation(line: 2369, column: 9, scope: !4258, atomGroup: 42, atomRank: 1)
!4273 = !DILocation(line: 2370, column: 18, scope: !4274)
!4274 = distinct !DILexicalBlock(scope: !4275, file: !3, line: 2370, column: 13)
!4275 = distinct !DILexicalBlock(scope: !4258, file: !3, line: 2369, column: 44)
!4276 = !DILocation(line: 2370, column: 18, scope: !4274, atomGroup: 43, atomRank: 2)
!4277 = !DILocation(line: 2370, column: 18, scope: !4274, atomGroup: 43, atomRank: 1)
!4278 = !DILocation(line: 2371, column: 13, scope: !4279)
!4279 = distinct !DILexicalBlock(scope: !4274, file: !3, line: 2370, column: 23)
!4280 = !DILocation(line: 2372, column: 9, scope: !4279)
!4281 = !DILocation(line: 2373, column: 13, scope: !4282)
!4282 = distinct !DILexicalBlock(scope: !4274, file: !3, line: 2372, column: 16)
!4283 = !DILocation(line: 2377, column: 15, scope: !4284)
!4284 = distinct !DILexicalBlock(scope: !4129, file: !3, line: 2377, column: 9)
!4285 = !DILocation(line: 2377, column: 15, scope: !4284, atomGroup: 45, atomRank: 2)
!4286 = !DILocation(line: 2377, column: 23, scope: !4284, atomGroup: 45, atomRank: 1)
!4287 = !DILocation(line: 2377, column: 28, scope: !4284)
!4288 = !DILocation(line: 2377, column: 28, scope: !4284, atomGroup: 46, atomRank: 2)
!4289 = !DILocation(line: 2377, column: 197, scope: !4284, atomGroup: 46, atomRank: 1)
!4290 = !DILocation(line: 2377, column: 218, scope: !4284)
!4291 = !DILocation(line: 2377, column: 218, scope: !4284, atomGroup: 48, atomRank: 2)
!4292 = !DILocation(line: 2377, column: 215, scope: !4284, atomGroup: 48, atomRank: 1)
!4293 = !DILocation(line: 2378, column: 9, scope: !4294)
!4294 = distinct !DILexicalBlock(scope: !4284, file: !3, line: 2377, column: 250)
!4295 = !DILocation(line: 2379, column: 9, scope: !4294, atomGroup: 49, atomRank: 1)
!4296 = !DILocation(line: 2381, column: 15, scope: !4297)
!4297 = distinct !DILexicalBlock(scope: !4129, file: !3, line: 2381, column: 9)
!4298 = !DILocation(line: 2381, column: 15, scope: !4297, atomGroup: 50, atomRank: 2)
!4299 = !DILocation(line: 2381, column: 25, scope: !4297, atomGroup: 50, atomRank: 1)
!4300 = !DILocation(line: 2381, column: 28, scope: !4297)
!4301 = !DILocation(line: 2381, column: 28, scope: !4297, atomGroup: 51, atomRank: 2)
!4302 = !DILocation(line: 2381, column: 194, scope: !4297, atomGroup: 51, atomRank: 1)
!4303 = !DILocation(line: 2381, column: 198, scope: !4297)
!4304 = !DILocation(line: 2381, column: 367, scope: !4297, atomGroup: 52, atomRank: 1)
!4305 = !DILocation(line: 2382, column: 13, scope: !4306)
!4306 = distinct !DILexicalBlock(scope: !4307, file: !3, line: 2382, column: 13)
!4307 = distinct !DILexicalBlock(scope: !4297, file: !3, line: 2381, column: 388)
!4308 = !DILocation(line: 2382, column: 13, scope: !4306, atomGroup: 54, atomRank: 2)
!4309 = !DILocation(line: 2382, column: 13, scope: !4306, atomGroup: 54, atomRank: 1)
!4310 = !DILocation(line: 2383, column: 13, scope: !4311)
!4311 = distinct !DILexicalBlock(scope: !4306, file: !3, line: 2382, column: 48)
!4312 = !DILocation(line: 2384, column: 13, scope: !4311, atomGroup: 55, atomRank: 1)
!4313 = !DILocation(line: 2386, column: 13, scope: !4314)
!4314 = distinct !DILexicalBlock(scope: !4307, file: !3, line: 2386, column: 13)
!4315 = !DILocation(line: 2386, column: 13, scope: !4314, atomGroup: 56, atomRank: 2)
!4316 = !DILocation(line: 2386, column: 13, scope: !4314, atomGroup: 56, atomRank: 1)
!4317 = !DILocation(line: 2387, column: 13, scope: !4318)
!4318 = distinct !DILexicalBlock(scope: !4314, file: !3, line: 2386, column: 48)
!4319 = !DILocation(line: 2388, column: 13, scope: !4318, atomGroup: 57, atomRank: 1)
!4320 = !DILocation(line: 2390, column: 13, scope: !4321)
!4321 = distinct !DILexicalBlock(scope: !4307, file: !3, line: 2390, column: 13)
!4322 = !DILocation(line: 2390, column: 13, scope: !4321, atomGroup: 58, atomRank: 2)
!4323 = !DILocation(line: 2390, column: 13, scope: !4321, atomGroup: 58, atomRank: 1)
!4324 = !DILocation(line: 2391, column: 13, scope: !4325)
!4325 = distinct !DILexicalBlock(scope: !4321, file: !3, line: 2390, column: 48)
!4326 = !DILocation(line: 2392, column: 13, scope: !4325, atomGroup: 59, atomRank: 1)
!4327 = !DILocation(line: 2395, column: 15, scope: !4328)
!4328 = distinct !DILexicalBlock(scope: !4129, file: !3, line: 2395, column: 9)
!4329 = !DILocation(line: 2395, column: 15, scope: !4328, atomGroup: 60, atomRank: 2)
!4330 = !DILocation(line: 2395, column: 26, scope: !4328, atomGroup: 60, atomRank: 1)
!4331 = !DILocation(line: 2395, column: 30, scope: !4328)
!4332 = !DILocation(line: 2395, column: 54, scope: !4328)
!4333 = !DILocation(line: 2395, column: 54, scope: !4328, atomGroup: 61, atomRank: 2)
!4334 = !DILocation(line: 2395, column: 59, scope: !4328, atomGroup: 61, atomRank: 1)
!4335 = !DILocation(line: 2395, column: 62, scope: !4328)
!4336 = !DILocation(line: 2395, column: 62, scope: !4328, atomGroup: 62, atomRank: 2)
!4337 = !DILocation(line: 2396, column: 9, scope: !4328, atomGroup: 62, atomRank: 1)
!4338 = !DILocation(line: 2396, column: 13, scope: !4328)
!4339 = !DILocation(line: 2396, column: 182, scope: !4328, atomGroup: 63, atomRank: 1)
!4340 = !DILocation(line: 2396, column: 206, scope: !4328)
!4341 = !DILocation(line: 2396, column: 206, scope: !4328, atomGroup: 65, atomRank: 2)
!4342 = !DILocation(line: 2396, column: 203, scope: !4328, atomGroup: 65, atomRank: 1)
!4343 = !DILocation(line: 2397, column: 9, scope: !4344)
!4344 = distinct !DILexicalBlock(scope: !4328, file: !3, line: 2396, column: 241)
!4345 = !DILocation(line: 2398, column: 9, scope: !4344, atomGroup: 66, atomRank: 1)
!4346 = !DILocation(line: 2400, column: 15, scope: !4138)
!4347 = !DILocation(line: 2400, column: 15, scope: !4138, atomGroup: 67, atomRank: 2)
!4348 = !DILocation(line: 2400, column: 26, scope: !4138, atomGroup: 67, atomRank: 1)
!4349 = !DILocation(line: 2400, column: 30, scope: !4138)
!4350 = !DILocation(line: 2400, column: 54, scope: !4138)
!4351 = !DILocation(line: 2400, column: 54, scope: !4138, atomGroup: 68, atomRank: 2)
!4352 = !DILocation(line: 2400, column: 59, scope: !4138, atomGroup: 68, atomRank: 1)
!4353 = !DILocation(line: 2400, column: 62, scope: !4138)
!4354 = !DILocation(line: 2400, column: 62, scope: !4138, atomGroup: 69, atomRank: 2)
!4355 = !DILocation(line: 2401, column: 9, scope: !4138, atomGroup: 69, atomRank: 1)
!4356 = !DILocation(line: 2401, column: 39, scope: !4137, atomGroup: 70, atomRank: 2)
!4357 = !DILocation(line: 0, scope: !4137)
!4358 = !DILocation(line: 2401, column: 96, scope: !4137)
!4359 = !DILocation(line: 2401, column: 12, scope: !4138, atomGroup: 72, atomRank: 2)
!4360 = !DILocation(line: 2401, column: 9, scope: !4138, atomGroup: 72, atomRank: 1)
!4361 = !DILocation(line: 2402, column: 13, scope: !4362)
!4362 = distinct !DILexicalBlock(scope: !4363, file: !3, line: 2402, column: 13)
!4363 = distinct !DILexicalBlock(scope: !4138, file: !3, line: 2401, column: 137)
!4364 = !DILocation(line: 2402, column: 13, scope: !4362, atomGroup: 73, atomRank: 2)
!4365 = !DILocation(line: 2402, column: 13, scope: !4362, atomGroup: 73, atomRank: 1)
!4366 = !DILocation(line: 2403, column: 13, scope: !4367)
!4367 = distinct !DILexicalBlock(scope: !4362, file: !3, line: 2402, column: 48)
!4368 = !DILocation(line: 2404, column: 13, scope: !4367, atomGroup: 74, atomRank: 1)
!4369 = !DILocation(line: 2406, column: 13, scope: !4370)
!4370 = distinct !DILexicalBlock(scope: !4363, file: !3, line: 2406, column: 13)
!4371 = !DILocation(line: 2406, column: 13, scope: !4370, atomGroup: 75, atomRank: 2)
!4372 = !DILocation(line: 2406, column: 13, scope: !4370, atomGroup: 75, atomRank: 1)
!4373 = !DILocation(line: 2407, column: 13, scope: !4374)
!4374 = distinct !DILexicalBlock(scope: !4370, file: !3, line: 2406, column: 48)
!4375 = !DILocation(line: 2408, column: 13, scope: !4374, atomGroup: 76, atomRank: 1)
!4376 = !DILocation(line: 2410, column: 13, scope: !4377)
!4377 = distinct !DILexicalBlock(scope: !4363, file: !3, line: 2410, column: 13)
!4378 = !DILocation(line: 2410, column: 13, scope: !4377, atomGroup: 77, atomRank: 2)
!4379 = !DILocation(line: 2410, column: 13, scope: !4377, atomGroup: 77, atomRank: 1)
!4380 = !DILocation(line: 2411, column: 13, scope: !4381)
!4381 = distinct !DILexicalBlock(scope: !4377, file: !3, line: 2410, column: 48)
!4382 = !DILocation(line: 2412, column: 13, scope: !4381, atomGroup: 78, atomRank: 1)
!4383 = !DILocation(line: 2414, column: 13, scope: !4384)
!4384 = distinct !DILexicalBlock(scope: !4363, file: !3, line: 2414, column: 13)
!4385 = !DILocation(line: 2414, column: 13, scope: !4384, atomGroup: 79, atomRank: 2)
!4386 = !DILocation(line: 2414, column: 13, scope: !4384, atomGroup: 79, atomRank: 1)
!4387 = !DILocation(line: 2415, column: 13, scope: !4388)
!4388 = distinct !DILexicalBlock(scope: !4384, file: !3, line: 2414, column: 48)
!4389 = !DILocation(line: 2416, column: 13, scope: !4388, atomGroup: 80, atomRank: 1)
!4390 = !DILocation(line: 2419, column: 15, scope: !4142)
!4391 = !DILocation(line: 2419, column: 15, scope: !4142, atomGroup: 81, atomRank: 2)
!4392 = !DILocation(line: 2419, column: 26, scope: !4142, atomGroup: 81, atomRank: 1)
!4393 = !DILocation(line: 2419, column: 29, scope: !4142)
!4394 = !DILocation(line: 2419, column: 29, scope: !4142, atomGroup: 82, atomRank: 2)
!4395 = !DILocation(line: 2419, column: 195, scope: !4142, atomGroup: 82, atomRank: 1)
!4396 = !DILocation(line: 2419, column: 198, scope: !4142)
!4397 = !DILocation(line: 2419, column: 198, scope: !4142, atomGroup: 83, atomRank: 2)
!4398 = !DILocation(line: 2420, column: 9, scope: !4142, atomGroup: 83, atomRank: 1)
!4399 = !DILocation(line: 2420, column: 39, scope: !4141, atomGroup: 84, atomRank: 2)
!4400 = !DILocation(line: 0, scope: !4141)
!4401 = !DILocation(line: 2420, column: 96, scope: !4141)
!4402 = !DILocation(line: 2420, column: 12, scope: !4142, atomGroup: 86, atomRank: 2)
!4403 = !DILocation(line: 2420, column: 136, scope: !4142, atomGroup: 86, atomRank: 1)
!4404 = !DILocation(line: 2420, column: 139, scope: !4142)
!4405 = !DILocation(line: 2420, column: 139, scope: !4142, atomGroup: 87, atomRank: 2)
!4406 = !DILocation(line: 2420, column: 308, scope: !4142, atomGroup: 87, atomRank: 1)
!4407 = !DILocation(line: 2420, column: 316, scope: !4142)
!4408 = !DILocation(line: 2420, column: 324, scope: !4142, atomGroup: 88, atomRank: 2)
!4409 = !DILocation(line: 2420, column: 308, scope: !4142, atomGroup: 88, atomRank: 1)
!4410 = !DILocation(line: 2421, column: 9, scope: !4411)
!4411 = distinct !DILexicalBlock(scope: !4142, file: !3, line: 2420, column: 329)
!4412 = !DILocation(line: 2422, column: 13, scope: !4413)
!4413 = distinct !DILexicalBlock(scope: !4411, file: !3, line: 2422, column: 13)
!4414 = !DILocation(line: 2422, column: 13, scope: !4413, atomGroup: 89, atomRank: 2)
!4415 = !DILocation(line: 2422, column: 13, scope: !4413, atomGroup: 89, atomRank: 1)
!4416 = !DILocation(line: 2423, column: 13, scope: !4417)
!4417 = distinct !DILexicalBlock(scope: !4413, file: !3, line: 2422, column: 48)
!4418 = !DILocation(line: 2424, column: 13, scope: !4417, atomGroup: 90, atomRank: 1)
!4419 = !DILocation(line: 2427, column: 15, scope: !4420)
!4420 = distinct !DILexicalBlock(scope: !4129, file: !3, line: 2427, column: 9)
!4421 = !DILocation(line: 2427, column: 15, scope: !4420, atomGroup: 91, atomRank: 2)
!4422 = !DILocation(line: 2427, column: 29, scope: !4420, atomGroup: 91, atomRank: 1)
!4423 = !DILocation(line: 2427, column: 32, scope: !4420)
!4424 = !DILocation(line: 2427, column: 32, scope: !4420, atomGroup: 92, atomRank: 2)
!4425 = !DILocation(line: 2427, column: 64, scope: !4420, atomGroup: 92, atomRank: 1)
!4426 = !DILocation(line: 2427, column: 67, scope: !4420)
!4427 = !DILocation(line: 2427, column: 67, scope: !4420, atomGroup: 93, atomRank: 2)
!4428 = !DILocation(line: 2427, column: 64, scope: !4420, atomGroup: 93, atomRank: 1)
!4429 = !DILocation(line: 2428, column: 9, scope: !4430)
!4430 = distinct !DILexicalBlock(scope: !4420, file: !3, line: 2427, column: 102)
!4431 = !DILocation(line: 2429, column: 9, scope: !4430, atomGroup: 94, atomRank: 1)
!4432 = !DILocation(line: 2431, column: 15, scope: !4433)
!4433 = distinct !DILexicalBlock(scope: !4129, file: !3, line: 2431, column: 9)
!4434 = !DILocation(line: 2431, column: 15, scope: !4433, atomGroup: 95, atomRank: 2)
!4435 = !DILocation(line: 2431, column: 27, scope: !4433, atomGroup: 95, atomRank: 1)
!4436 = !DILocation(line: 2431, column: 30, scope: !4433)
!4437 = !DILocation(line: 2431, column: 30, scope: !4433, atomGroup: 96, atomRank: 2)
!4438 = !DILocation(line: 2431, column: 27, scope: !4433, atomGroup: 96, atomRank: 1)
!4439 = !DILocation(line: 2434, column: 15, scope: !4440)
!4440 = distinct !DILexicalBlock(scope: !4129, file: !3, line: 2434, column: 9)
!4441 = !DILocation(line: 2434, column: 15, scope: !4440, atomGroup: 98, atomRank: 2)
!4442 = !DILocation(line: 2434, column: 27, scope: !4440, atomGroup: 98, atomRank: 1)
!4443 = !DILocation(line: 2434, column: 30, scope: !4440)
!4444 = !DILocation(line: 2434, column: 30, scope: !4440, atomGroup: 99, atomRank: 2)
!4445 = !DILocation(line: 2434, column: 27, scope: !4440, atomGroup: 99, atomRank: 1)
!4446 = !DILocation(line: 2437, column: 15, scope: !4447)
!4447 = distinct !DILexicalBlock(scope: !4129, file: !3, line: 2437, column: 9)
!4448 = !DILocation(line: 2437, column: 15, scope: !4447, atomGroup: 101, atomRank: 2)
!4449 = !DILocation(line: 2437, column: 23, scope: !4447, atomGroup: 101, atomRank: 1)
!4450 = !DILocation(line: 2437, column: 27, scope: !4447)
!4451 = !DILocation(line: 2437, column: 27, scope: !4447, atomGroup: 102, atomRank: 2)
!4452 = !DILocation(line: 2437, column: 193, scope: !4447, atomGroup: 102, atomRank: 1)
!4453 = !DILocation(line: 2437, column: 197, scope: !4447)
!4454 = !DILocation(line: 2437, column: 197, scope: !4447, atomGroup: 103, atomRank: 2)
!4455 = !DILocation(line: 2437, column: 193, scope: !4447, atomGroup: 103, atomRank: 1)
!4456 = !DILocation(line: 2438, column: 13, scope: !4457)
!4457 = distinct !DILexicalBlock(scope: !4458, file: !3, line: 2438, column: 13)
!4458 = distinct !DILexicalBlock(scope: !4447, file: !3, line: 2437, column: 367)
!4459 = !DILocation(line: 2438, column: 35, scope: !4457)
!4460 = !DILocation(line: 2438, column: 35, scope: !4457, atomGroup: 104, atomRank: 2)
!4461 = !DILocation(line: 2438, column: 35, scope: !4457, atomGroup: 104, atomRank: 1)
!4462 = !DILocation(line: 2439, column: 17, scope: !4463)
!4463 = distinct !DILexicalBlock(scope: !4464, file: !3, line: 2439, column: 17)
!4464 = distinct !DILexicalBlock(scope: !4457, file: !3, line: 2438, column: 43)
!4465 = !DILocation(line: 2439, column: 17, scope: !4463, atomGroup: 105, atomRank: 2)
!4466 = !DILocation(line: 2439, column: 41, scope: !4463, atomGroup: 105, atomRank: 1)
!4467 = !DILocation(line: 2439, column: 44, scope: !4463)
!4468 = !DILocation(line: 2439, column: 44, scope: !4463, atomGroup: 106, atomRank: 2)
!4469 = !DILocation(line: 2439, column: 76, scope: !4463, atomGroup: 106, atomRank: 1)
!4470 = !DILocation(line: 2439, column: 79, scope: !4463)
!4471 = !DILocation(line: 2439, column: 79, scope: !4463, atomGroup: 107, atomRank: 2)
!4472 = !DILocation(line: 2439, column: 76, scope: !4463, atomGroup: 107, atomRank: 1)
!4473 = !DILocation(line: 2440, column: 17, scope: !4474)
!4474 = distinct !DILexicalBlock(scope: !4463, file: !3, line: 2439, column: 114)
!4475 = !DILocation(line: 2441, column: 17, scope: !4474, atomGroup: 108, atomRank: 1)
!4476 = !DILocation(line: 2443, column: 20, scope: !4477)
!4477 = distinct !DILexicalBlock(scope: !4457, file: !3, line: 2443, column: 20)
!4478 = !DILocation(line: 2443, column: 20, scope: !4477, atomGroup: 109, atomRank: 2)
!4479 = !DILocation(line: 2443, column: 20, scope: !4477, atomGroup: 109, atomRank: 1)
!4480 = !DILocation(line: 2444, column: 13, scope: !4481)
!4481 = distinct !DILexicalBlock(scope: !4477, file: !3, line: 2443, column: 55)
!4482 = !DILocation(line: 2445, column: 13, scope: !4481, atomGroup: 110, atomRank: 1)
!4483 = !DILocation(line: 2448, column: 15, scope: !4484)
!4484 = distinct !DILexicalBlock(scope: !4129, file: !3, line: 2448, column: 9)
!4485 = !DILocation(line: 2448, column: 15, scope: !4484, atomGroup: 111, atomRank: 2)
!4486 = !DILocation(line: 2448, column: 28, scope: !4484, atomGroup: 111, atomRank: 1)
!4487 = !DILocation(line: 2448, column: 32, scope: !4484)
!4488 = !DILocation(line: 2448, column: 56, scope: !4484)
!4489 = !DILocation(line: 2448, column: 56, scope: !4484, atomGroup: 112, atomRank: 2)
!4490 = !DILocation(line: 2448, column: 28, scope: !4484, atomGroup: 112, atomRank: 1)
!4491 = !DILocation(line: 2449, column: 13, scope: !4492)
!4492 = distinct !DILexicalBlock(scope: !4493, file: !3, line: 2449, column: 13)
!4493 = distinct !DILexicalBlock(scope: !4484, file: !3, line: 2448, column: 65)
!4494 = !DILocation(line: 2449, column: 164, scope: !4492)
!4495 = !DILocation(line: 2449, column: 164, scope: !4492, atomGroup: 113, atomRank: 2)
!4496 = !DILocation(line: 2449, column: 164, scope: !4492, atomGroup: 113, atomRank: 1)
!4497 = !DILocation(line: 2450, column: 17, scope: !4498)
!4498 = distinct !DILexicalBlock(scope: !4499, file: !3, line: 2450, column: 17)
!4499 = distinct !DILexicalBlock(scope: !4492, file: !3, line: 2449, column: 169)
!4500 = !DILocation(line: 2450, column: 17, scope: !4498, atomGroup: 114, atomRank: 2)
!4501 = !DILocation(line: 2450, column: 70, scope: !4498, atomGroup: 114, atomRank: 1)
!4502 = !DILocation(line: 2450, column: 73, scope: !4498)
!4503 = !DILocation(line: 2450, column: 73, scope: !4498, atomGroup: 115, atomRank: 2)
!4504 = !DILocation(line: 2450, column: 70, scope: !4498, atomGroup: 115, atomRank: 1)
!4505 = !DILocation(line: 2451, column: 17, scope: !4506)
!4506 = distinct !DILexicalBlock(scope: !4498, file: !3, line: 2450, column: 108)
!4507 = !DILocation(line: 2452, column: 17, scope: !4506, atomGroup: 116, atomRank: 1)
!4508 = !DILocation(line: 2454, column: 20, scope: !4509)
!4509 = distinct !DILexicalBlock(scope: !4492, file: !3, line: 2454, column: 20)
!4510 = !DILocation(line: 2454, column: 20, scope: !4509, atomGroup: 117, atomRank: 2)
!4511 = !DILocation(line: 2454, column: 73, scope: !4509, atomGroup: 117, atomRank: 1)
!4512 = !DILocation(line: 2454, column: 76, scope: !4509)
!4513 = !DILocation(line: 2454, column: 76, scope: !4509, atomGroup: 118, atomRank: 2)
!4514 = !DILocation(line: 2454, column: 73, scope: !4509, atomGroup: 118, atomRank: 1)
!4515 = !DILocation(line: 2455, column: 13, scope: !4516)
!4516 = distinct !DILexicalBlock(scope: !4509, file: !3, line: 2454, column: 111)
!4517 = !DILocation(line: 2456, column: 13, scope: !4516, atomGroup: 119, atomRank: 1)
!4518 = !DILocation(line: 2459, column: 15, scope: !4519)
!4519 = distinct !DILexicalBlock(scope: !4129, file: !3, line: 2459, column: 9)
!4520 = !DILocation(line: 2459, column: 15, scope: !4519, atomGroup: 120, atomRank: 2)
!4521 = !DILocation(line: 2459, column: 28, scope: !4519, atomGroup: 120, atomRank: 1)
!4522 = !DILocation(line: 2459, column: 32, scope: !4519)
!4523 = !DILocation(line: 2459, column: 56, scope: !4519)
!4524 = !DILocation(line: 2459, column: 56, scope: !4519, atomGroup: 121, atomRank: 2)
!4525 = !DILocation(line: 2459, column: 64, scope: !4519, atomGroup: 121, atomRank: 1)
!4526 = !DILocation(line: 2459, column: 67, scope: !4519)
!4527 = !DILocation(line: 2459, column: 67, scope: !4519, atomGroup: 122, atomRank: 2)
!4528 = !DILocation(line: 2460, column: 9, scope: !4519, atomGroup: 122, atomRank: 1)
!4529 = !DILocation(line: 2460, column: 12, scope: !4519)
!4530 = !DILocation(line: 2460, column: 12, scope: !4519, atomGroup: 123, atomRank: 2)
!4531 = !DILocation(line: 2460, column: 9, scope: !4519, atomGroup: 123, atomRank: 1)
!4532 = !DILocation(line: 2461, column: 9, scope: !4533)
!4533 = distinct !DILexicalBlock(scope: !4519, file: !3, line: 2460, column: 47)
!4534 = !DILocation(line: 2462, column: 9, scope: !4533, atomGroup: 124, atomRank: 1)
!4535 = !DILocation(line: 2464, column: 15, scope: !4536)
!4536 = distinct !DILexicalBlock(scope: !4129, file: !3, line: 2464, column: 9)
!4537 = !DILocation(line: 2464, column: 15, scope: !4536, atomGroup: 125, atomRank: 2)
!4538 = !DILocation(line: 2464, column: 26, scope: !4536, atomGroup: 125, atomRank: 1)
!4539 = !DILocation(line: 2464, column: 29, scope: !4536)
!4540 = !DILocation(line: 2464, column: 29, scope: !4536, atomGroup: 126, atomRank: 2)
!4541 = !DILocation(line: 2464, column: 26, scope: !4536, atomGroup: 126, atomRank: 1)
!4542 = !DILocation(line: 2465, column: 13, scope: !4543)
!4543 = distinct !DILexicalBlock(scope: !4544, file: !3, line: 2465, column: 13)
!4544 = distinct !DILexicalBlock(scope: !4536, file: !3, line: 2464, column: 64)
!4545 = !DILocation(line: 2465, column: 13, scope: !4543, atomGroup: 127, atomRank: 2)
!4546 = !DILocation(line: 2465, column: 13, scope: !4543, atomGroup: 127, atomRank: 1)
!4547 = !DILocation(line: 2466, column: 33, scope: !4548)
!4548 = distinct !DILexicalBlock(scope: !4549, file: !3, line: 2466, column: 17)
!4549 = distinct !DILexicalBlock(scope: !4543, file: !3, line: 2465, column: 180)
!4550 = !DILocation(line: 2466, column: 17, scope: !4548)
!4551 = !DILocation(line: 2466, column: 63, scope: !4548, atomGroup: 128, atomRank: 2)
!4552 = !DILocation(line: 2466, column: 63, scope: !4548, atomGroup: 128, atomRank: 1)
!4553 = !DILocation(line: 2467, column: 17, scope: !4554)
!4554 = distinct !DILexicalBlock(scope: !4548, file: !3, line: 2466, column: 80)
!4555 = !DILocation(line: 2468, column: 17, scope: !4554)
!4556 = !DILocation(line: 2469, column: 17, scope: !4554, atomGroup: 129, atomRank: 1)
!4557 = !DILocation(line: 2471, column: 13, scope: !4549)
!4558 = !DILocation(line: 2472, column: 13, scope: !4549, atomGroup: 130, atomRank: 1)
!4559 = !DILocation(line: 2474, column: 9, scope: !4544)
!4560 = !DILocation(line: 2475, column: 9, scope: !4544, atomGroup: 131, atomRank: 1)
!4561 = !DILocation(line: 2477, column: 15, scope: !4147)
!4562 = !DILocation(line: 2477, column: 15, scope: !4147, atomGroup: 132, atomRank: 2)
!4563 = !DILocation(line: 2477, column: 23, scope: !4147, atomGroup: 132, atomRank: 1)
!4564 = !DILocation(line: 2477, column: 27, scope: !4147)
!4565 = !DILocation(line: 2477, column: 27, scope: !4147, atomGroup: 133, atomRank: 2)
!4566 = !DILocation(line: 2477, column: 195, scope: !4147, atomGroup: 133, atomRank: 1)
!4567 = !DILocation(line: 2477, column: 198, scope: !4147)
!4568 = !DILocation(line: 2477, column: 198, scope: !4147, atomGroup: 134, atomRank: 2)
!4569 = !DILocation(line: 2477, column: 368, scope: !4147, atomGroup: 134, atomRank: 1)
!4570 = !DILocation(line: 2477, column: 371, scope: !4147)
!4571 = !DILocation(line: 2477, column: 371, scope: !4147, atomGroup: 135, atomRank: 2)
!4572 = !DILocation(line: 2477, column: 368, scope: !4147, atomGroup: 135, atomRank: 1)
!4573 = !DILocation(line: 2478, column: 36, scope: !4145, atomGroup: 136, atomRank: 2)
!4574 = !DILocation(line: 0, scope: !4145)
!4575 = !DILocation(line: 2478, column: 96, scope: !4145)
!4576 = !DILocation(line: 2479, column: 9, scope: !4146, atomGroup: 138, atomRank: 1)
!4577 = !DILocation(line: 2481, column: 15, scope: !4578)
!4578 = distinct !DILexicalBlock(scope: !4129, file: !3, line: 2481, column: 9)
!4579 = !DILocation(line: 2481, column: 15, scope: !4578, atomGroup: 139, atomRank: 2)
!4580 = !DILocation(line: 2481, column: 23, scope: !4578, atomGroup: 139, atomRank: 1)
!4581 = !DILocation(line: 2481, column: 27, scope: !4578)
!4582 = !DILocation(line: 2481, column: 27, scope: !4578, atomGroup: 140, atomRank: 2)
!4583 = !DILocation(line: 2481, column: 195, scope: !4578, atomGroup: 140, atomRank: 1)
!4584 = !DILocation(line: 2481, column: 198, scope: !4578)
!4585 = !DILocation(line: 2481, column: 198, scope: !4578, atomGroup: 141, atomRank: 2)
!4586 = !DILocation(line: 2481, column: 368, scope: !4578, atomGroup: 141, atomRank: 1)
!4587 = !DILocation(line: 2481, column: 372, scope: !4578)
!4588 = !DILocation(line: 2481, column: 372, scope: !4578, atomGroup: 142, atomRank: 2)
!4589 = !DILocation(line: 2481, column: 368, scope: !4578, atomGroup: 142, atomRank: 1)
!4590 = !DILocation(line: 2482, column: 14, scope: !4591)
!4591 = distinct !DILexicalBlock(scope: !4592, file: !3, line: 2482, column: 13)
!4592 = distinct !DILexicalBlock(scope: !4578, file: !3, line: 2481, column: 541)
!4593 = !DILocation(line: 2482, column: 14, scope: !4591, atomGroup: 143, atomRank: 2)
!4594 = !DILocation(line: 2482, column: 35, scope: !4591, atomGroup: 143, atomRank: 1)
!4595 = !DILocation(line: 2482, column: 39, scope: !4591)
!4596 = !DILocation(line: 2482, column: 39, scope: !4591, atomGroup: 144, atomRank: 2)
!4597 = !DILocation(line: 2482, column: 35, scope: !4591, atomGroup: 144, atomRank: 1)
!4598 = !DILocation(line: 2483, column: 17, scope: !4599)
!4599 = distinct !DILexicalBlock(scope: !4600, file: !3, line: 2483, column: 17)
!4600 = distinct !DILexicalBlock(scope: !4591, file: !3, line: 2482, column: 209)
!4601 = !DILocation(line: 2483, column: 17, scope: !4599, atomGroup: 145, atomRank: 2)
!4602 = !DILocation(line: 2483, column: 17, scope: !4599, atomGroup: 145, atomRank: 1)
!4603 = !DILocation(line: 2484, column: 17, scope: !4604)
!4604 = distinct !DILexicalBlock(scope: !4599, file: !3, line: 2483, column: 51)
!4605 = !DILocation(line: 2485, column: 17, scope: !4604, atomGroup: 146, atomRank: 1)
!4606 = !DILocation(line: 2487, column: 20, scope: !4607)
!4607 = distinct !DILexicalBlock(scope: !4591, file: !3, line: 2487, column: 20)
!4608 = !DILocation(line: 2487, column: 20, scope: !4607, atomGroup: 147, atomRank: 2)
!4609 = !DILocation(line: 2487, column: 20, scope: !4607, atomGroup: 147, atomRank: 1)
!4610 = !DILocation(line: 2488, column: 13, scope: !4611)
!4611 = distinct !DILexicalBlock(scope: !4607, file: !3, line: 2487, column: 54)
!4612 = !DILocation(line: 2489, column: 13, scope: !4611, atomGroup: 148, atomRank: 1)
!4613 = !DILocation(line: 2492, column: 15, scope: !4614)
!4614 = distinct !DILexicalBlock(scope: !4129, file: !3, line: 2492, column: 9)
!4615 = !DILocation(line: 2492, column: 15, scope: !4614, atomGroup: 149, atomRank: 2)
!4616 = !DILocation(line: 2492, column: 27, scope: !4614, atomGroup: 149, atomRank: 1)
!4617 = !DILocation(line: 2492, column: 30, scope: !4614)
!4618 = !DILocation(line: 2492, column: 30, scope: !4614, atomGroup: 150, atomRank: 2)
!4619 = !DILocation(line: 2492, column: 27, scope: !4614, atomGroup: 150, atomRank: 1)
!4620 = !DILocation(line: 2495, column: 24, scope: !4621, atomGroup: 152, atomRank: 1)
!4621 = distinct !DILexicalBlock(scope: !4129, file: !3, line: 2495, column: 9)
!4622 = !DILocation(line: 2495, column: 27, scope: !4621)
!4623 = !DILocation(line: 2495, column: 27, scope: !4621, atomGroup: 153, atomRank: 2)
!4624 = !DILocation(line: 2495, column: 24, scope: !4621, atomGroup: 153, atomRank: 1)
!4625 = !DILocation(line: 2498, column: 24, scope: !4626, atomGroup: 155, atomRank: 1)
!4626 = distinct !DILexicalBlock(scope: !4129, file: !3, line: 2498, column: 9)
!4627 = !DILocation(line: 2498, column: 27, scope: !4626)
!4628 = !DILocation(line: 2498, column: 27, scope: !4626, atomGroup: 156, atomRank: 2)
!4629 = !DILocation(line: 2498, column: 24, scope: !4626, atomGroup: 156, atomRank: 1)
!4630 = !DILocation(line: 2501, column: 15, scope: !4631)
!4631 = distinct !DILexicalBlock(scope: !4129, file: !3, line: 2501, column: 9)
!4632 = !DILocation(line: 2501, column: 15, scope: !4631, atomGroup: 158, atomRank: 2)
!4633 = !DILocation(line: 2501, column: 20, scope: !4631, atomGroup: 158, atomRank: 1)
!4634 = !DILocation(line: 2501, column: 23, scope: !4631)
!4635 = !DILocation(line: 2501, column: 23, scope: !4631, atomGroup: 159, atomRank: 2)
!4636 = !DILocation(line: 2501, column: 20, scope: !4631, atomGroup: 159, atomRank: 1)
!4637 = !DILocation(line: 2502, column: 13, scope: !4638)
!4638 = distinct !DILexicalBlock(scope: !4639, file: !3, line: 2502, column: 13)
!4639 = distinct !DILexicalBlock(scope: !4631, file: !3, line: 2501, column: 55)
!4640 = !DILocation(line: 2502, column: 13, scope: !4638, atomGroup: 160, atomRank: 2)
!4641 = !DILocation(line: 0, scope: !4638)
!4642 = !DILocation(line: 2502, column: 13, scope: !4638, atomGroup: 160, atomRank: 1)
!4643 = !DILocation(line: 2503, column: 168, scope: !4644, atomGroup: 161, atomRank: 2)
!4644 = distinct !DILexicalBlock(scope: !4645, file: !3, line: 2503, column: 17)
!4645 = distinct !DILexicalBlock(scope: !4638, file: !3, line: 2502, column: 183)
!4646 = !DILocation(line: 2503, column: 168, scope: !4644, atomGroup: 161, atomRank: 1)
!4647 = !DILocation(line: 2504, column: 17, scope: !4648)
!4648 = distinct !DILexicalBlock(scope: !4644, file: !3, line: 2503, column: 176)
!4649 = !DILocation(line: 2505, column: 17, scope: !4648, atomGroup: 162, atomRank: 1)
!4650 = !DILocation(line: 2507, column: 171, scope: !4651, atomGroup: 163, atomRank: 2)
!4651 = distinct !DILexicalBlock(scope: !4638, file: !3, line: 2507, column: 20)
!4652 = !DILocation(line: 2507, column: 171, scope: !4651, atomGroup: 163, atomRank: 1)
!4653 = !DILocation(line: 2508, column: 13, scope: !4654)
!4654 = distinct !DILexicalBlock(scope: !4651, file: !3, line: 2507, column: 179)
!4655 = !DILocation(line: 2509, column: 13, scope: !4654, atomGroup: 164, atomRank: 1)
!4656 = !DILocation(line: 2512, column: 14, scope: !4657)
!4657 = distinct !DILexicalBlock(scope: !4129, file: !3, line: 2512, column: 9)
!4658 = !DILocation(line: 2512, column: 14, scope: !4657, atomGroup: 165, atomRank: 2)
!4659 = !DILocation(line: 2512, column: 14, scope: !4657, atomGroup: 165, atomRank: 1)
!4660 = !DILocation(line: 2513, column: 13, scope: !4661)
!4661 = distinct !DILexicalBlock(scope: !4662, file: !3, line: 2513, column: 13)
!4662 = distinct !DILexicalBlock(scope: !4657, file: !3, line: 2512, column: 26)
!4663 = !DILocation(line: 2513, column: 13, scope: !4661, atomGroup: 166, atomRank: 2)
!4664 = !DILocation(line: 2513, column: 13, scope: !4661, atomGroup: 166, atomRank: 1)
!4665 = !DILocation(line: 2516, column: 13, scope: !4666)
!4666 = distinct !DILexicalBlock(scope: !4662, file: !3, line: 2516, column: 13)
!4667 = !DILocation(line: 2516, column: 13, scope: !4666, atomGroup: 168, atomRank: 2)
!4668 = !DILocation(line: 2516, column: 13, scope: !4666, atomGroup: 168, atomRank: 1)
!4669 = !DILocation(line: 2519, column: 13, scope: !4670)
!4670 = distinct !DILexicalBlock(scope: !4662, file: !3, line: 2519, column: 13)
!4671 = !DILocation(line: 2519, column: 13, scope: !4670, atomGroup: 170, atomRank: 2)
!4672 = !DILocation(line: 2519, column: 13, scope: !4670, atomGroup: 170, atomRank: 1)
!4673 = !DILocation(line: 2520, column: 13, scope: !4674)
!4674 = distinct !DILexicalBlock(scope: !4670, file: !3, line: 2519, column: 180)
!4675 = !DILocation(line: 2521, column: 13, scope: !4674, atomGroup: 171, atomRank: 1)
!4676 = !DILocation(line: 2525, column: 1, scope: !4129, atomGroup: 173, atomRank: 1)
!4677 = distinct !DISubprogram(name: "BtlDecide_Common", scope: !3, file: !3, line: 2290, type: !235, scopeLine: 2290, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !111, retainedNodes: !4678, keyInstructions: true)
!4678 = !{!4679, !4680}
!4679 = !DILocalVariable(name: "chr", arg: 1, scope: !4677, file: !3, line: 2290, type: !134)
!4680 = !DILocalVariable(name: "mask", arg: 2, scope: !4677, file: !3, line: 2290, type: !6)
!4681 = !DILocation(line: 0, scope: !4677)
!4682 = !DILocation(line: 2291, column: 15, scope: !4683)
!4683 = distinct !DILexicalBlock(scope: !4677, file: !3, line: 2291, column: 9)
!4684 = !DILocation(line: 2291, column: 15, scope: !4683, atomGroup: 1, atomRank: 2)
!4685 = !DILocation(line: 2291, column: 20, scope: !4683, atomGroup: 1, atomRank: 1)
!4686 = !DILocation(line: 2291, column: 28, scope: !4683)
!4687 = !DILocation(line: 2291, column: 38, scope: !4683, atomGroup: 2, atomRank: 2)
!4688 = !DILocation(line: 2291, column: 20, scope: !4683, atomGroup: 2, atomRank: 1)
!4689 = !DILocation(line: 2295, column: 15, scope: !4690)
!4690 = distinct !DILexicalBlock(scope: !4677, file: !3, line: 2295, column: 9)
!4691 = !DILocation(line: 2295, column: 15, scope: !4690, atomGroup: 4, atomRank: 2)
!4692 = !DILocation(line: 2295, column: 20, scope: !4690, atomGroup: 4, atomRank: 1)
!4693 = !DILocation(line: 2295, column: 23, scope: !4690)
!4694 = !DILocation(line: 2295, column: 23, scope: !4690, atomGroup: 5, atomRank: 2)
!4695 = !DILocation(line: 2295, column: 20, scope: !4690, atomGroup: 5, atomRank: 1)
!4696 = !DILocation(line: 2299, column: 15, scope: !4697)
!4697 = distinct !DILexicalBlock(scope: !4677, file: !3, line: 2299, column: 9)
!4698 = !DILocation(line: 2299, column: 15, scope: !4697, atomGroup: 7, atomRank: 2)
!4699 = !DILocation(line: 2299, column: 20, scope: !4697, atomGroup: 7, atomRank: 1)
!4700 = !DILocation(line: 2299, column: 24, scope: !4697)
!4701 = !DILocation(line: 2299, column: 24, scope: !4697, atomGroup: 8, atomRank: 2)
!4702 = !DILocation(line: 2299, column: 192, scope: !4697, atomGroup: 8, atomRank: 1)
!4703 = !DILocation(line: 2299, column: 196, scope: !4697)
!4704 = !DILocation(line: 2299, column: 196, scope: !4697, atomGroup: 9, atomRank: 2)
!4705 = !DILocation(line: 2299, column: 364, scope: !4697, atomGroup: 9, atomRank: 1)
!4706 = !DILocation(line: 2299, column: 368, scope: !4697)
!4707 = !DILocation(line: 2299, column: 368, scope: !4697, atomGroup: 10, atomRank: 2)
!4708 = !DILocation(line: 2299, column: 364, scope: !4697, atomGroup: 10, atomRank: 1)
!4709 = !DILocation(line: 2303, column: 15, scope: !4710)
!4710 = distinct !DILexicalBlock(scope: !4677, file: !3, line: 2303, column: 9)
!4711 = !DILocation(line: 2303, column: 15, scope: !4710, atomGroup: 12, atomRank: 2)
!4712 = !DILocation(line: 2303, column: 20, scope: !4710, atomGroup: 12, atomRank: 1)
!4713 = !DILocation(line: 2303, column: 23, scope: !4710)
!4714 = !DILocation(line: 2303, column: 23, scope: !4710, atomGroup: 13, atomRank: 2)
!4715 = !DILocation(line: 2303, column: 20, scope: !4710, atomGroup: 13, atomRank: 1)
!4716 = !DILocation(line: 2308, column: 1, scope: !4677, atomGroup: 16, atomRank: 1)
!4717 = !DISubprogram(name: "BtlAct_SetQueue", scope: !3, file: !3, line: 1549, type: !4718, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4718 = !DISubroutineType(types: !4719)
!4719 = !{null, !134, !124, !6}
!4720 = !DISubprogram(name: "BtlChar_IsFree", scope: !3, file: !3, line: 1497, type: !226, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4721 = !DISubprogram(name: "BtlMember_HasHealth", scope: !3, file: !3, line: 1575, type: !235, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4722 = !DISubprogram(name: "BtlColl_AddActionBit", scope: !3, file: !3, line: 1516, type: !220, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4723 = !DISubprogram(name: "BtlInput_TestAction", scope: !3, file: !3, line: 1519, type: !3740, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4724 = !DISubprogram(name: "BtlMember_HasKi", scope: !3, file: !3, line: 1576, type: !235, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4725 = !DISubprogram(name: "Port_CpuCheckFusionInput", scope: !3, file: !3, line: 2356, type: !226, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4726 = !DISubprogram(name: "Port_CpuCheckTransformInput", scope: !3, file: !3, line: 2356, type: !226, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4727 = !DISubprogram(name: "BtlParam_GetFlags2", scope: !3, file: !3, line: 1595, type: !226, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4728 = !DISubprogram(name: "BtlParam_GetAmountA", scope: !3, file: !3, line: 1597, type: !226, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4729 = !DISubprogram(name: "BtlParam_GetAmountB", scope: !3, file: !3, line: 1598, type: !226, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4730 = !DISubprogram(name: "BtlAct_TestPoweredSkill", scope: !3, file: !3, line: 1557, type: !4731, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4731 = !DISubroutineType(types: !4732)
!4732 = !{!6, !134, !124}
!4733 = !DISubprogram(name: "BtlAct_CheckTechniqueInput", scope: !3, file: !3, line: 1627, type: !226, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4734 = !DISubprogram(name: "BtlAct_CheckSkillInput", scope: !3, file: !3, line: 1628, type: !226, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4735 = !DISubprogram(name: "BtlParam_GetUnk0", scope: !3, file: !3, line: 1593, type: !226, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4736 = !DISubprogram(name: "BtlMember_IsKiFull", scope: !3, file: !3, line: 1578, type: !226, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4737 = !DISubprogram(name: "BtlMember_HasBlast", scope: !3, file: !3, line: 1577, type: !235, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4738 = !DISubprogram(name: "BtlMove_IsBlastIncoming", scope: !3, file: !3, line: 1544, type: !4739, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4739 = !DISubroutineType(types: !4740)
!4740 = !{!6, !134, !6, !6, !6, !33}
!4741 = !DISubprogram(name: "BtlOpp_GetYawFromFacing", scope: !3, file: !3, line: 1518, type: !232, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4742 = !DISubprogram(name: "BtlAct_GetAction14or16", scope: !3, file: !3, line: 1629, type: !226, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4743 = !DISubprogram(name: "BtlParam_CanFly", scope: !3, file: !3, line: 1604, type: !226, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4744 = !DISubprogram(name: "BtlAct_CheckSwitchInput", scope: !3, file: !3, line: 1626, type: !226, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4745 = !DISubprogram(name: "BtlAct_CheckTransformInput", scope: !3, file: !3, line: 1624, type: !226, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4746 = !DISubprogram(name: "BtlAct_CheckFusionInput", scope: !3, file: !3, line: 1625, type: !226, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4747 = distinct !DISubprogram(name: "BtlDecide_Attack", scope: !3, file: !3, line: 2531, type: !235, scopeLine: 2531, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !111, retainedNodes: !4748, keyInstructions: true)
!4748 = !{!4749, !4750, !4751, !4754, !4755, !4758, !4759, !4762, !4763, !4766, !4767, !4770, !4771, !4774, !4775, !4780, !4781, !4782, !4787, !4788, !4789, !4792, !4795, !4796, !4797, !4798, !4799}
!4749 = !DILocalVariable(name: "chr", arg: 1, scope: !4747, file: !3, line: 2531, type: !134)
!4750 = !DILocalVariable(name: "mask", arg: 2, scope: !4747, file: !3, line: 2531, type: !6)
!4751 = !DILocalVariable(name: "__r2l128", scope: !4752, file: !3, line: 2624, type: !6)
!4752 = distinct !DILexicalBlock(scope: !4753, file: !3, line: 2624, column: 24)
!4753 = distinct !DILexicalBlock(scope: !4747, file: !3, line: 2624, column: 9)
!4754 = !DILocalVariable(name: "__r2l129", scope: !4752, file: !3, line: 2624, type: !134)
!4755 = !DILocalVariable(name: "__r2l130", scope: !4756, file: !3, line: 2641, type: !6)
!4756 = distinct !DILexicalBlock(scope: !4757, file: !3, line: 2641, column: 24)
!4757 = distinct !DILexicalBlock(scope: !4747, file: !3, line: 2641, column: 9)
!4758 = !DILocalVariable(name: "__r2l131", scope: !4756, file: !3, line: 2641, type: !134)
!4759 = !DILocalVariable(name: "__r2l132", scope: !4760, file: !3, line: 2649, type: !6)
!4760 = distinct !DILexicalBlock(scope: !4761, file: !3, line: 2649, column: 65)
!4761 = distinct !DILexicalBlock(scope: !4747, file: !3, line: 2649, column: 9)
!4762 = !DILocalVariable(name: "__r2l133", scope: !4760, file: !3, line: 2649, type: !134)
!4763 = !DILocalVariable(name: "__r2l134", scope: !4764, file: !3, line: 2657, type: !6)
!4764 = distinct !DILexicalBlock(scope: !4765, file: !3, line: 2657, column: 65)
!4765 = distinct !DILexicalBlock(scope: !4747, file: !3, line: 2657, column: 9)
!4766 = !DILocalVariable(name: "__r2l135", scope: !4764, file: !3, line: 2657, type: !134)
!4767 = !DILocalVariable(name: "__r2l136", scope: !4768, file: !3, line: 2669, type: !6)
!4768 = distinct !DILexicalBlock(scope: !4769, file: !3, line: 2669, column: 66)
!4769 = distinct !DILexicalBlock(scope: !4747, file: !3, line: 2669, column: 9)
!4770 = !DILocalVariable(name: "__r2l137", scope: !4768, file: !3, line: 2669, type: !134)
!4771 = !DILocalVariable(name: "__r2l138", scope: !4772, file: !3, line: 2677, type: !6)
!4772 = distinct !DILexicalBlock(scope: !4773, file: !3, line: 2677, column: 66)
!4773 = distinct !DILexicalBlock(scope: !4747, file: !3, line: 2677, column: 9)
!4774 = !DILocalVariable(name: "__r2l139", scope: !4772, file: !3, line: 2677, type: !134)
!4775 = !DILocalVariable(name: "list", scope: !4776, file: !3, line: 2695, type: !194)
!4776 = distinct !DILexicalBlock(scope: !4777, file: !3, line: 2694, column: 48)
!4777 = distinct !DILexicalBlock(scope: !4778, file: !3, line: 2694, column: 13)
!4778 = distinct !DILexicalBlock(scope: !4779, file: !3, line: 2692, column: 65)
!4779 = distinct !DILexicalBlock(scope: !4747, file: !3, line: 2692, column: 9)
!4780 = !DILocalVariable(name: "n", scope: !4776, file: !3, line: 2696, type: !6)
!4781 = !DILocalVariable(name: "i", scope: !4776, file: !3, line: 2697, type: !6)
!4782 = !DILocalVariable(name: "list", scope: !4783, file: !3, line: 2730, type: !194)
!4783 = distinct !DILexicalBlock(scope: !4784, file: !3, line: 2729, column: 48)
!4784 = distinct !DILexicalBlock(scope: !4785, file: !3, line: 2729, column: 13)
!4785 = distinct !DILexicalBlock(scope: !4786, file: !3, line: 2727, column: 67)
!4786 = distinct !DILexicalBlock(scope: !4747, file: !3, line: 2727, column: 9)
!4787 = !DILocalVariable(name: "n", scope: !4783, file: !3, line: 2731, type: !6)
!4788 = !DILocalVariable(name: "i", scope: !4783, file: !3, line: 2732, type: !6)
!4789 = !DILocalVariable(name: "act", scope: !4790, file: !3, line: 2756, type: !6)
!4790 = distinct !DILexicalBlock(scope: !4791, file: !3, line: 2755, column: 26)
!4791 = distinct !DILexicalBlock(scope: !4747, file: !3, line: 2755, column: 9)
!4792 = !DILocalVariable(name: "list", scope: !4793, file: !3, line: 2785, type: !194)
!4793 = distinct !DILexicalBlock(scope: !4794, file: !3, line: 2784, column: 27)
!4794 = distinct !DILexicalBlock(scope: !4747, file: !3, line: 2784, column: 9)
!4795 = !DILocalVariable(name: "n", scope: !4793, file: !3, line: 2786, type: !6)
!4796 = !DILocalVariable(name: "kind", scope: !4793, file: !3, line: 2787, type: !6)
!4797 = !DILocalVariable(name: "input", scope: !4793, file: !3, line: 2788, type: !6)
!4798 = !DILocalVariable(name: "i", scope: !4793, file: !3, line: 2789, type: !6)
!4799 = !DILocalVariable(name: "ret", scope: !4800, file: !3, line: 2877, type: !6)
!4800 = distinct !DILexicalBlock(scope: !4801, file: !3, line: 2876, column: 26)
!4801 = distinct !DILexicalBlock(scope: !4747, file: !3, line: 2876, column: 9)
!4802 = distinct !DIAssignID()
!4803 = !DILocation(line: 0, scope: !4776)
!4804 = distinct !DIAssignID()
!4805 = !DILocation(line: 0, scope: !4783)
!4806 = distinct !DIAssignID()
!4807 = !DILocation(line: 0, scope: !4793)
!4808 = !DILocation(line: 0, scope: !4747)
!4809 = !DILocation(line: 2532, column: 10, scope: !4810)
!4810 = distinct !DILexicalBlock(scope: !4747, file: !3, line: 2532, column: 9)
!4811 = !DILocation(line: 2532, column: 10, scope: !4810, atomGroup: 1, atomRank: 2)
!4812 = !DILocation(line: 2532, column: 9, scope: !4810, atomGroup: 1, atomRank: 1)
!4813 = !DILocation(line: 2535, column: 14, scope: !4814)
!4814 = distinct !DILexicalBlock(scope: !4747, file: !3, line: 2535, column: 9)
!4815 = !DILocation(line: 2535, column: 14, scope: !4814, atomGroup: 3, atomRank: 2)
!4816 = !DILocation(line: 2535, column: 14, scope: !4814, atomGroup: 3, atomRank: 1)
!4817 = !DILocation(line: 2536, column: 9, scope: !4818)
!4818 = distinct !DILexicalBlock(scope: !4814, file: !3, line: 2535, column: 19)
!4819 = !DILocation(line: 2537, column: 13, scope: !4820)
!4820 = distinct !DILexicalBlock(scope: !4818, file: !3, line: 2537, column: 13)
!4821 = !DILocation(line: 2537, column: 13, scope: !4820, atomGroup: 4, atomRank: 2)
!4822 = !DILocation(line: 2537, column: 13, scope: !4820, atomGroup: 4, atomRank: 1)
!4823 = !DILocation(line: 2538, column: 17, scope: !4824)
!4824 = distinct !DILexicalBlock(scope: !4825, file: !3, line: 2538, column: 17)
!4825 = distinct !DILexicalBlock(scope: !4820, file: !3, line: 2537, column: 48)
!4826 = !DILocation(line: 2538, column: 17, scope: !4824, atomGroup: 5, atomRank: 2)
!4827 = !DILocation(line: 2538, column: 17, scope: !4824, atomGroup: 5, atomRank: 1)
!4828 = !DILocation(line: 2539, column: 37, scope: !4829)
!4829 = distinct !DILexicalBlock(scope: !4830, file: !3, line: 2539, column: 21)
!4830 = distinct !DILexicalBlock(scope: !4824, file: !3, line: 2538, column: 184)
!4831 = !DILocation(line: 2539, column: 21, scope: !4829)
!4832 = !DILocation(line: 2539, column: 67, scope: !4829, atomGroup: 6, atomRank: 2)
!4833 = !DILocation(line: 2539, column: 67, scope: !4829, atomGroup: 6, atomRank: 1)
!4834 = !DILocation(line: 2540, column: 21, scope: !4835)
!4835 = distinct !DILexicalBlock(scope: !4829, file: !3, line: 2539, column: 84)
!4836 = !DILocation(line: 2541, column: 21, scope: !4835)
!4837 = !DILocation(line: 2542, column: 21, scope: !4835, atomGroup: 7, atomRank: 1)
!4838 = !DILocation(line: 2544, column: 17, scope: !4830)
!4839 = !DILocation(line: 2545, column: 17, scope: !4830, atomGroup: 8, atomRank: 1)
!4840 = !DILocation(line: 2547, column: 13, scope: !4825)
!4841 = !DILocation(line: 2548, column: 13, scope: !4825, atomGroup: 9, atomRank: 1)
!4842 = !DILocation(line: 2551, column: 14, scope: !4843)
!4843 = distinct !DILexicalBlock(scope: !4747, file: !3, line: 2551, column: 9)
!4844 = !DILocation(line: 2551, column: 14, scope: !4843, atomGroup: 10, atomRank: 2)
!4845 = !DILocation(line: 2551, column: 14, scope: !4843, atomGroup: 10, atomRank: 1)
!4846 = !DILocation(line: 2552, column: 9, scope: !4847)
!4847 = distinct !DILexicalBlock(scope: !4843, file: !3, line: 2551, column: 19)
!4848 = !DILocation(line: 2553, column: 13, scope: !4849)
!4849 = distinct !DILexicalBlock(scope: !4847, file: !3, line: 2553, column: 13)
!4850 = !DILocation(line: 2553, column: 13, scope: !4849, atomGroup: 11, atomRank: 2)
!4851 = !DILocation(line: 2553, column: 13, scope: !4849, atomGroup: 11, atomRank: 1)
!4852 = !DILocation(line: 2554, column: 13, scope: !4853)
!4853 = distinct !DILexicalBlock(scope: !4849, file: !3, line: 2553, column: 48)
!4854 = !DILocation(line: 2555, column: 13, scope: !4853, atomGroup: 12, atomRank: 1)
!4855 = !DILocation(line: 2557, column: 13, scope: !4856)
!4856 = distinct !DILexicalBlock(scope: !4847, file: !3, line: 2557, column: 13)
!4857 = !DILocation(line: 2557, column: 13, scope: !4856, atomGroup: 13, atomRank: 2)
!4858 = !DILocation(line: 2557, column: 13, scope: !4856, atomGroup: 13, atomRank: 1)
!4859 = !DILocation(line: 2558, column: 13, scope: !4860)
!4860 = distinct !DILexicalBlock(scope: !4856, file: !3, line: 2557, column: 48)
!4861 = !DILocation(line: 2559, column: 13, scope: !4860, atomGroup: 14, atomRank: 1)
!4862 = !DILocation(line: 2561, column: 13, scope: !4863)
!4863 = distinct !DILexicalBlock(scope: !4847, file: !3, line: 2561, column: 13)
!4864 = !DILocation(line: 2561, column: 13, scope: !4863, atomGroup: 15, atomRank: 2)
!4865 = !DILocation(line: 2561, column: 13, scope: !4863, atomGroup: 15, atomRank: 1)
!4866 = !DILocation(line: 2562, column: 13, scope: !4867)
!4867 = distinct !DILexicalBlock(scope: !4863, file: !3, line: 2561, column: 48)
!4868 = !DILocation(line: 2563, column: 13, scope: !4867, atomGroup: 16, atomRank: 1)
!4869 = !DILocation(line: 2565, column: 13, scope: !4870)
!4870 = distinct !DILexicalBlock(scope: !4847, file: !3, line: 2565, column: 13)
!4871 = !DILocation(line: 2565, column: 13, scope: !4870, atomGroup: 17, atomRank: 2)
!4872 = !DILocation(line: 2565, column: 13, scope: !4870, atomGroup: 17, atomRank: 1)
!4873 = !DILocation(line: 2566, column: 13, scope: !4874)
!4874 = distinct !DILexicalBlock(scope: !4870, file: !3, line: 2565, column: 48)
!4875 = !DILocation(line: 2567, column: 13, scope: !4874, atomGroup: 18, atomRank: 1)
!4876 = !DILocation(line: 2569, column: 13, scope: !4877)
!4877 = distinct !DILexicalBlock(scope: !4847, file: !3, line: 2569, column: 13)
!4878 = !DILocation(line: 2569, column: 13, scope: !4877, atomGroup: 19, atomRank: 2)
!4879 = !DILocation(line: 2569, column: 13, scope: !4877, atomGroup: 19, atomRank: 1)
!4880 = !DILocation(line: 2570, column: 22, scope: !4881)
!4881 = distinct !DILexicalBlock(scope: !4882, file: !3, line: 2570, column: 17)
!4882 = distinct !DILexicalBlock(scope: !4877, file: !3, line: 2569, column: 48)
!4883 = !DILocation(line: 2570, column: 29, scope: !4881, atomGroup: 20, atomRank: 2)
!4884 = !DILocation(line: 2570, column: 29, scope: !4881, atomGroup: 20, atomRank: 1)
!4885 = !DILocation(line: 2571, column: 17, scope: !4886)
!4886 = distinct !DILexicalBlock(scope: !4881, file: !3, line: 2570, column: 34)
!4887 = !DILocation(line: 2572, column: 13, scope: !4886)
!4888 = !DILocation(line: 2573, column: 17, scope: !4889)
!4889 = distinct !DILexicalBlock(scope: !4881, file: !3, line: 2572, column: 20)
!4890 = !DILocation(line: 2578, column: 14, scope: !4891)
!4891 = distinct !DILexicalBlock(scope: !4747, file: !3, line: 2578, column: 9)
!4892 = !DILocation(line: 2578, column: 14, scope: !4891, atomGroup: 22, atomRank: 2)
!4893 = !DILocation(line: 2578, column: 14, scope: !4891, atomGroup: 22, atomRank: 1)
!4894 = !DILocation(line: 2579, column: 9, scope: !4895)
!4895 = distinct !DILexicalBlock(scope: !4891, file: !3, line: 2578, column: 24)
!4896 = !DILocation(line: 2580, column: 13, scope: !4897)
!4897 = distinct !DILexicalBlock(scope: !4895, file: !3, line: 2580, column: 13)
!4898 = !DILocation(line: 2580, column: 13, scope: !4897, atomGroup: 23, atomRank: 2)
!4899 = !DILocation(line: 2580, column: 13, scope: !4897, atomGroup: 23, atomRank: 1)
!4900 = !DILocation(line: 2581, column: 13, scope: !4901)
!4901 = distinct !DILexicalBlock(scope: !4897, file: !3, line: 2580, column: 48)
!4902 = !DILocation(line: 2582, column: 13, scope: !4901, atomGroup: 24, atomRank: 1)
!4903 = !DILocation(line: 2584, column: 13, scope: !4904)
!4904 = distinct !DILexicalBlock(scope: !4895, file: !3, line: 2584, column: 13)
!4905 = !DILocation(line: 2584, column: 13, scope: !4904, atomGroup: 25, atomRank: 2)
!4906 = !DILocation(line: 2584, column: 13, scope: !4904, atomGroup: 25, atomRank: 1)
!4907 = !DILocation(line: 2585, column: 13, scope: !4908)
!4908 = distinct !DILexicalBlock(scope: !4904, file: !3, line: 2584, column: 48)
!4909 = !DILocation(line: 2586, column: 13, scope: !4908, atomGroup: 26, atomRank: 1)
!4910 = !DILocation(line: 2588, column: 13, scope: !4911)
!4911 = distinct !DILexicalBlock(scope: !4895, file: !3, line: 2588, column: 13)
!4912 = !DILocation(line: 2588, column: 13, scope: !4911, atomGroup: 27, atomRank: 2)
!4913 = !DILocation(line: 2588, column: 13, scope: !4911, atomGroup: 27, atomRank: 1)
!4914 = !DILocation(line: 2589, column: 13, scope: !4915)
!4915 = distinct !DILexicalBlock(scope: !4911, file: !3, line: 2588, column: 48)
!4916 = !DILocation(line: 2590, column: 13, scope: !4915, atomGroup: 28, atomRank: 1)
!4917 = !DILocation(line: 2592, column: 13, scope: !4918)
!4918 = distinct !DILexicalBlock(scope: !4895, file: !3, line: 2592, column: 13)
!4919 = !DILocation(line: 2592, column: 13, scope: !4918, atomGroup: 29, atomRank: 2)
!4920 = !DILocation(line: 2592, column: 13, scope: !4918, atomGroup: 29, atomRank: 1)
!4921 = !DILocation(line: 2593, column: 13, scope: !4922)
!4922 = distinct !DILexicalBlock(scope: !4918, file: !3, line: 2592, column: 48)
!4923 = !DILocation(line: 2594, column: 13, scope: !4922, atomGroup: 30, atomRank: 1)
!4924 = !DILocation(line: 2596, column: 13, scope: !4925)
!4925 = distinct !DILexicalBlock(scope: !4895, file: !3, line: 2596, column: 13)
!4926 = !DILocation(line: 2596, column: 13, scope: !4925, atomGroup: 31, atomRank: 2)
!4927 = !DILocation(line: 2596, column: 13, scope: !4925, atomGroup: 31, atomRank: 1)
!4928 = !DILocation(line: 2597, column: 13, scope: !4929)
!4929 = distinct !DILexicalBlock(scope: !4925, file: !3, line: 2596, column: 48)
!4930 = !DILocation(line: 2598, column: 13, scope: !4929, atomGroup: 32, atomRank: 1)
!4931 = !DILocation(line: 2601, column: 15, scope: !4932)
!4932 = distinct !DILexicalBlock(scope: !4747, file: !3, line: 2601, column: 9)
!4933 = !DILocation(line: 2601, column: 15, scope: !4932, atomGroup: 33, atomRank: 2)
!4934 = !DILocation(line: 2601, column: 28, scope: !4932, atomGroup: 33, atomRank: 1)
!4935 = !DILocation(line: 2601, column: 32, scope: !4932)
!4936 = !DILocation(line: 2601, column: 56, scope: !4932)
!4937 = !DILocation(line: 2601, column: 56, scope: !4932, atomGroup: 34, atomRank: 2)
!4938 = !DILocation(line: 2601, column: 28, scope: !4932, atomGroup: 34, atomRank: 1)
!4939 = !DILocation(line: 2602, column: 9, scope: !4940)
!4940 = distinct !DILexicalBlock(scope: !4932, file: !3, line: 2601, column: 68)
!4941 = !DILocation(line: 2603, column: 13, scope: !4942)
!4942 = distinct !DILexicalBlock(scope: !4940, file: !3, line: 2603, column: 13)
!4943 = !DILocation(line: 2603, column: 13, scope: !4942, atomGroup: 35, atomRank: 2)
!4944 = !DILocation(line: 2603, column: 13, scope: !4942, atomGroup: 35, atomRank: 1)
!4945 = !DILocation(line: 2604, column: 13, scope: !4946)
!4946 = distinct !DILexicalBlock(scope: !4942, file: !3, line: 2603, column: 48)
!4947 = !DILocation(line: 2605, column: 13, scope: !4946, atomGroup: 36, atomRank: 1)
!4948 = !DILocation(line: 2607, column: 13, scope: !4949)
!4949 = distinct !DILexicalBlock(scope: !4940, file: !3, line: 2607, column: 13)
!4950 = !DILocation(line: 2607, column: 13, scope: !4949, atomGroup: 37, atomRank: 2)
!4951 = !DILocation(line: 2607, column: 13, scope: !4949, atomGroup: 37, atomRank: 1)
!4952 = !DILocation(line: 2608, column: 13, scope: !4953)
!4953 = distinct !DILexicalBlock(scope: !4949, file: !3, line: 2607, column: 48)
!4954 = !DILocation(line: 2609, column: 13, scope: !4953, atomGroup: 38, atomRank: 1)
!4955 = !DILocation(line: 2611, column: 13, scope: !4956)
!4956 = distinct !DILexicalBlock(scope: !4940, file: !3, line: 2611, column: 13)
!4957 = !DILocation(line: 2611, column: 13, scope: !4956, atomGroup: 39, atomRank: 2)
!4958 = !DILocation(line: 2611, column: 13, scope: !4956, atomGroup: 39, atomRank: 1)
!4959 = !DILocation(line: 2612, column: 13, scope: !4960)
!4960 = distinct !DILexicalBlock(scope: !4956, file: !3, line: 2611, column: 48)
!4961 = !DILocation(line: 2613, column: 13, scope: !4960, atomGroup: 40, atomRank: 1)
!4962 = !DILocation(line: 2615, column: 13, scope: !4963)
!4963 = distinct !DILexicalBlock(scope: !4940, file: !3, line: 2615, column: 13)
!4964 = !DILocation(line: 2615, column: 13, scope: !4963, atomGroup: 41, atomRank: 2)
!4965 = !DILocation(line: 2615, column: 13, scope: !4963, atomGroup: 41, atomRank: 1)
!4966 = !DILocation(line: 2616, column: 13, scope: !4967)
!4967 = distinct !DILexicalBlock(scope: !4963, file: !3, line: 2615, column: 48)
!4968 = !DILocation(line: 2617, column: 13, scope: !4967, atomGroup: 42, atomRank: 1)
!4969 = !DILocation(line: 2619, column: 13, scope: !4970)
!4970 = distinct !DILexicalBlock(scope: !4940, file: !3, line: 2619, column: 13)
!4971 = !DILocation(line: 2619, column: 13, scope: !4970, atomGroup: 43, atomRank: 2)
!4972 = !DILocation(line: 2619, column: 13, scope: !4970, atomGroup: 43, atomRank: 1)
!4973 = !DILocation(line: 2620, column: 13, scope: !4974)
!4974 = distinct !DILexicalBlock(scope: !4970, file: !3, line: 2619, column: 48)
!4975 = !DILocation(line: 2621, column: 13, scope: !4974, atomGroup: 44, atomRank: 1)
!4976 = !DILocation(line: 2624, column: 15, scope: !4753)
!4977 = !DILocation(line: 2624, column: 15, scope: !4753, atomGroup: 45, atomRank: 2)
!4978 = !DILocation(line: 2624, column: 20, scope: !4753, atomGroup: 45, atomRank: 1)
!4979 = !DILocation(line: 2624, column: 50, scope: !4752, atomGroup: 46, atomRank: 2)
!4980 = !DILocation(line: 0, scope: !4752)
!4981 = !DILocation(line: 2624, column: 113, scope: !4752)
!4982 = !DILocation(line: 2624, column: 23, scope: !4753, atomGroup: 48, atomRank: 2)
!4983 = !DILocation(line: 2624, column: 153, scope: !4753, atomGroup: 48, atomRank: 1)
!4984 = !DILocation(line: 2624, column: 161, scope: !4753)
!4985 = !DILocation(line: 2624, column: 170, scope: !4753)
!4986 = !DILocation(line: 2624, column: 168, scope: !4753, atomGroup: 49, atomRank: 2)
!4987 = !DILocation(line: 2625, column: 9, scope: !4753, atomGroup: 49, atomRank: 1)
!4988 = !DILocation(line: 2625, column: 12, scope: !4753)
!4989 = !DILocation(line: 2625, column: 12, scope: !4753, atomGroup: 50, atomRank: 2)
!4990 = !DILocation(line: 2625, column: 9, scope: !4753, atomGroup: 50, atomRank: 1)
!4991 = !DILocation(line: 2626, column: 9, scope: !4992)
!4992 = distinct !DILexicalBlock(scope: !4753, file: !3, line: 2625, column: 45)
!4993 = !DILocation(line: 2627, column: 13, scope: !4994)
!4994 = distinct !DILexicalBlock(scope: !4992, file: !3, line: 2627, column: 13)
!4995 = !DILocation(line: 2627, column: 13, scope: !4994, atomGroup: 51, atomRank: 2)
!4996 = !DILocation(line: 2627, column: 13, scope: !4994, atomGroup: 51, atomRank: 1)
!4997 = !DILocation(line: 2628, column: 17, scope: !4998)
!4998 = distinct !DILexicalBlock(scope: !4999, file: !3, line: 2628, column: 17)
!4999 = distinct !DILexicalBlock(scope: !4994, file: !3, line: 2627, column: 48)
!5000 = !DILocation(line: 2628, column: 17, scope: !4998, atomGroup: 52, atomRank: 2)
!5001 = !DILocation(line: 2628, column: 17, scope: !4998, atomGroup: 52, atomRank: 1)
!5002 = !DILocation(line: 2629, column: 37, scope: !5003)
!5003 = distinct !DILexicalBlock(scope: !5004, file: !3, line: 2629, column: 21)
!5004 = distinct !DILexicalBlock(scope: !4998, file: !3, line: 2628, column: 184)
!5005 = !DILocation(line: 2629, column: 21, scope: !5003)
!5006 = !DILocation(line: 2629, column: 67, scope: !5003, atomGroup: 53, atomRank: 2)
!5007 = !DILocation(line: 2629, column: 67, scope: !5003, atomGroup: 53, atomRank: 1)
!5008 = !DILocation(line: 2630, column: 21, scope: !5009)
!5009 = distinct !DILexicalBlock(scope: !5003, file: !3, line: 2629, column: 84)
!5010 = !DILocation(line: 2631, column: 21, scope: !5009)
!5011 = !DILocation(line: 2632, column: 21, scope: !5009, atomGroup: 54, atomRank: 1)
!5012 = !DILocation(line: 2634, column: 17, scope: !5004)
!5013 = !DILocation(line: 2635, column: 17, scope: !5004, atomGroup: 55, atomRank: 1)
!5014 = !DILocation(line: 2637, column: 13, scope: !4999)
!5015 = !DILocation(line: 2638, column: 13, scope: !4999, atomGroup: 56, atomRank: 1)
!5016 = !DILocation(line: 2641, column: 15, scope: !4757)
!5017 = !DILocation(line: 2641, column: 15, scope: !4757, atomGroup: 57, atomRank: 2)
!5018 = !DILocation(line: 2641, column: 20, scope: !4757, atomGroup: 57, atomRank: 1)
!5019 = !DILocation(line: 2641, column: 50, scope: !4756, atomGroup: 58, atomRank: 2)
!5020 = !DILocation(line: 0, scope: !4756)
!5021 = !DILocation(line: 2641, column: 113, scope: !4756)
!5022 = !DILocation(line: 2641, column: 23, scope: !4757, atomGroup: 60, atomRank: 2)
!5023 = !DILocation(line: 2641, column: 153, scope: !4757, atomGroup: 60, atomRank: 1)
!5024 = !DILocation(line: 2641, column: 161, scope: !4757)
!5025 = !DILocation(line: 2641, column: 170, scope: !4757)
!5026 = !DILocation(line: 2641, column: 168, scope: !4757, atomGroup: 61, atomRank: 2)
!5027 = !DILocation(line: 2642, column: 9, scope: !4757, atomGroup: 61, atomRank: 1)
!5028 = !DILocation(line: 2642, column: 12, scope: !4757)
!5029 = !DILocation(line: 2642, column: 12, scope: !4757, atomGroup: 62, atomRank: 2)
!5030 = !DILocation(line: 2642, column: 9, scope: !4757, atomGroup: 62, atomRank: 1)
!5031 = !DILocation(line: 2643, column: 9, scope: !5032)
!5032 = distinct !DILexicalBlock(scope: !4757, file: !3, line: 2642, column: 45)
!5033 = !DILocation(line: 2644, column: 13, scope: !5034)
!5034 = distinct !DILexicalBlock(scope: !5032, file: !3, line: 2644, column: 13)
!5035 = !DILocation(line: 2644, column: 13, scope: !5034, atomGroup: 63, atomRank: 2)
!5036 = !DILocation(line: 2644, column: 13, scope: !5034, atomGroup: 63, atomRank: 1)
!5037 = !DILocation(line: 2645, column: 13, scope: !5038)
!5038 = distinct !DILexicalBlock(scope: !5034, file: !3, line: 2644, column: 48)
!5039 = !DILocation(line: 2646, column: 13, scope: !5038, atomGroup: 64, atomRank: 1)
!5040 = !DILocation(line: 2649, column: 15, scope: !4761)
!5041 = !DILocation(line: 2649, column: 15, scope: !4761, atomGroup: 65, atomRank: 2)
!5042 = !DILocation(line: 2649, column: 25, scope: !4761, atomGroup: 65, atomRank: 1)
!5043 = !DILocation(line: 2649, column: 29, scope: !4761)
!5044 = !DILocation(line: 2649, column: 53, scope: !4761)
!5045 = !DILocation(line: 2649, column: 53, scope: !4761, atomGroup: 66, atomRank: 2)
!5046 = !DILocation(line: 2649, column: 61, scope: !4761, atomGroup: 66, atomRank: 1)
!5047 = !DILocation(line: 2649, column: 91, scope: !4760, atomGroup: 67, atomRank: 2)
!5048 = !DILocation(line: 0, scope: !4760)
!5049 = !DILocation(line: 2649, column: 154, scope: !4760)
!5050 = !DILocation(line: 2649, column: 64, scope: !4761, atomGroup: 69, atomRank: 2)
!5051 = !DILocation(line: 2650, column: 9, scope: !4761, atomGroup: 69, atomRank: 1)
!5052 = !DILocation(line: 2650, column: 17, scope: !4761)
!5053 = !DILocation(line: 2650, column: 26, scope: !4761)
!5054 = !DILocation(line: 2650, column: 24, scope: !4761, atomGroup: 70, atomRank: 2)
!5055 = !DILocation(line: 2650, column: 51, scope: !4761, atomGroup: 70, atomRank: 1)
!5056 = !DILocation(line: 2650, column: 54, scope: !4761)
!5057 = !DILocation(line: 2650, column: 54, scope: !4761, atomGroup: 71, atomRank: 2)
!5058 = !DILocation(line: 2650, column: 51, scope: !4761, atomGroup: 71, atomRank: 1)
!5059 = !DILocation(line: 2651, column: 9, scope: !5060)
!5060 = distinct !DILexicalBlock(scope: !4761, file: !3, line: 2650, column: 87)
!5061 = !DILocation(line: 2652, column: 13, scope: !5062)
!5062 = distinct !DILexicalBlock(scope: !5060, file: !3, line: 2652, column: 13)
!5063 = !DILocation(line: 2652, column: 13, scope: !5062, atomGroup: 72, atomRank: 2)
!5064 = !DILocation(line: 2652, column: 13, scope: !5062, atomGroup: 72, atomRank: 1)
!5065 = !DILocation(line: 2653, column: 13, scope: !5066)
!5066 = distinct !DILexicalBlock(scope: !5062, file: !3, line: 2652, column: 48)
!5067 = !DILocation(line: 2654, column: 13, scope: !5066, atomGroup: 73, atomRank: 1)
!5068 = !DILocation(line: 2657, column: 15, scope: !4765)
!5069 = !DILocation(line: 2657, column: 15, scope: !4765, atomGroup: 74, atomRank: 2)
!5070 = !DILocation(line: 2657, column: 25, scope: !4765, atomGroup: 74, atomRank: 1)
!5071 = !DILocation(line: 2657, column: 29, scope: !4765)
!5072 = !DILocation(line: 2657, column: 53, scope: !4765)
!5073 = !DILocation(line: 2657, column: 53, scope: !4765, atomGroup: 75, atomRank: 2)
!5074 = !DILocation(line: 2657, column: 61, scope: !4765, atomGroup: 75, atomRank: 1)
!5075 = !DILocation(line: 2657, column: 91, scope: !4764, atomGroup: 76, atomRank: 2)
!5076 = !DILocation(line: 0, scope: !4764)
!5077 = !DILocation(line: 2657, column: 154, scope: !4764)
!5078 = !DILocation(line: 2657, column: 64, scope: !4765, atomGroup: 78, atomRank: 2)
!5079 = !DILocation(line: 2658, column: 9, scope: !4765, atomGroup: 78, atomRank: 1)
!5080 = !DILocation(line: 2658, column: 17, scope: !4765)
!5081 = !DILocation(line: 2658, column: 26, scope: !4765)
!5082 = !DILocation(line: 2658, column: 24, scope: !4765, atomGroup: 79, atomRank: 2)
!5083 = !DILocation(line: 2658, column: 51, scope: !4765, atomGroup: 79, atomRank: 1)
!5084 = !DILocation(line: 2658, column: 54, scope: !4765)
!5085 = !DILocation(line: 2658, column: 54, scope: !4765, atomGroup: 80, atomRank: 2)
!5086 = !DILocation(line: 2658, column: 51, scope: !4765, atomGroup: 80, atomRank: 1)
!5087 = !DILocation(line: 2659, column: 9, scope: !5088)
!5088 = distinct !DILexicalBlock(scope: !4765, file: !3, line: 2658, column: 87)
!5089 = !DILocation(line: 2660, column: 13, scope: !5090)
!5090 = distinct !DILexicalBlock(scope: !5088, file: !3, line: 2660, column: 13)
!5091 = !DILocation(line: 2660, column: 13, scope: !5090, atomGroup: 81, atomRank: 2)
!5092 = !DILocation(line: 2660, column: 13, scope: !5090, atomGroup: 81, atomRank: 1)
!5093 = !DILocation(line: 2661, column: 13, scope: !5094)
!5094 = distinct !DILexicalBlock(scope: !5090, file: !3, line: 2660, column: 48)
!5095 = !DILocation(line: 2662, column: 13, scope: !5094, atomGroup: 82, atomRank: 1)
!5096 = !DILocation(line: 2665, column: 15, scope: !5097)
!5097 = distinct !DILexicalBlock(scope: !4747, file: !3, line: 2665, column: 9)
!5098 = !DILocation(line: 2665, column: 15, scope: !5097, atomGroup: 83, atomRank: 2)
!5099 = !DILocation(line: 2665, column: 26, scope: !5097, atomGroup: 83, atomRank: 1)
!5100 = !DILocation(line: 2665, column: 29, scope: !5097)
!5101 = !DILocation(line: 2665, column: 29, scope: !5097, atomGroup: 84, atomRank: 2)
!5102 = !DILocation(line: 2665, column: 26, scope: !5097, atomGroup: 84, atomRank: 1)
!5103 = !DILocation(line: 2666, column: 9, scope: !5104)
!5104 = distinct !DILexicalBlock(scope: !5097, file: !3, line: 2665, column: 64)
!5105 = !DILocation(line: 2667, column: 9, scope: !5104, atomGroup: 85, atomRank: 1)
!5106 = !DILocation(line: 2669, column: 15, scope: !4769)
!5107 = !DILocation(line: 2669, column: 15, scope: !4769, atomGroup: 86, atomRank: 2)
!5108 = !DILocation(line: 2669, column: 26, scope: !4769, atomGroup: 86, atomRank: 1)
!5109 = !DILocation(line: 2669, column: 30, scope: !4769)
!5110 = !DILocation(line: 2669, column: 54, scope: !4769)
!5111 = !DILocation(line: 2669, column: 54, scope: !4769, atomGroup: 87, atomRank: 2)
!5112 = !DILocation(line: 2669, column: 62, scope: !4769, atomGroup: 87, atomRank: 1)
!5113 = !DILocation(line: 2669, column: 92, scope: !4768, atomGroup: 88, atomRank: 2)
!5114 = !DILocation(line: 0, scope: !4768)
!5115 = !DILocation(line: 2669, column: 155, scope: !4768)
!5116 = !DILocation(line: 2669, column: 65, scope: !4769, atomGroup: 90, atomRank: 2)
!5117 = !DILocation(line: 2670, column: 9, scope: !4769, atomGroup: 90, atomRank: 1)
!5118 = !DILocation(line: 2670, column: 17, scope: !4769)
!5119 = !DILocation(line: 2670, column: 26, scope: !4769)
!5120 = !DILocation(line: 2670, column: 24, scope: !4769, atomGroup: 91, atomRank: 2)
!5121 = !DILocation(line: 2670, column: 51, scope: !4769, atomGroup: 91, atomRank: 1)
!5122 = !DILocation(line: 2670, column: 54, scope: !4769)
!5123 = !DILocation(line: 2670, column: 54, scope: !4769, atomGroup: 92, atomRank: 2)
!5124 = !DILocation(line: 2670, column: 51, scope: !4769, atomGroup: 92, atomRank: 1)
!5125 = !DILocation(line: 2671, column: 9, scope: !5126)
!5126 = distinct !DILexicalBlock(scope: !4769, file: !3, line: 2670, column: 87)
!5127 = !DILocation(line: 2672, column: 13, scope: !5128)
!5128 = distinct !DILexicalBlock(scope: !5126, file: !3, line: 2672, column: 13)
!5129 = !DILocation(line: 2672, column: 13, scope: !5128, atomGroup: 93, atomRank: 2)
!5130 = !DILocation(line: 2672, column: 13, scope: !5128, atomGroup: 93, atomRank: 1)
!5131 = !DILocation(line: 2673, column: 13, scope: !5132)
!5132 = distinct !DILexicalBlock(scope: !5128, file: !3, line: 2672, column: 48)
!5133 = !DILocation(line: 2674, column: 13, scope: !5132, atomGroup: 94, atomRank: 1)
!5134 = !DILocation(line: 2677, column: 15, scope: !4773)
!5135 = !DILocation(line: 2677, column: 15, scope: !4773, atomGroup: 95, atomRank: 2)
!5136 = !DILocation(line: 2677, column: 26, scope: !4773, atomGroup: 95, atomRank: 1)
!5137 = !DILocation(line: 2677, column: 30, scope: !4773)
!5138 = !DILocation(line: 2677, column: 54, scope: !4773)
!5139 = !DILocation(line: 2677, column: 54, scope: !4773, atomGroup: 96, atomRank: 2)
!5140 = !DILocation(line: 2677, column: 62, scope: !4773, atomGroup: 96, atomRank: 1)
!5141 = !DILocation(line: 2677, column: 92, scope: !4772, atomGroup: 97, atomRank: 2)
!5142 = !DILocation(line: 0, scope: !4772)
!5143 = !DILocation(line: 2677, column: 157, scope: !4772)
!5144 = !DILocation(line: 2677, column: 65, scope: !4773, atomGroup: 99, atomRank: 2)
!5145 = !DILocation(line: 2678, column: 9, scope: !4773, atomGroup: 99, atomRank: 1)
!5146 = !DILocation(line: 2678, column: 17, scope: !4773)
!5147 = !DILocation(line: 2678, column: 26, scope: !4773)
!5148 = !DILocation(line: 2678, column: 24, scope: !4773, atomGroup: 100, atomRank: 2)
!5149 = !DILocation(line: 2678, column: 51, scope: !4773, atomGroup: 100, atomRank: 1)
!5150 = !DILocation(line: 2678, column: 54, scope: !4773)
!5151 = !DILocation(line: 2678, column: 54, scope: !4773, atomGroup: 101, atomRank: 2)
!5152 = !DILocation(line: 2678, column: 51, scope: !4773, atomGroup: 101, atomRank: 1)
!5153 = !DILocation(line: 2679, column: 9, scope: !5154)
!5154 = distinct !DILexicalBlock(scope: !4773, file: !3, line: 2678, column: 87)
!5155 = !DILocation(line: 2680, column: 13, scope: !5156)
!5156 = distinct !DILexicalBlock(scope: !5154, file: !3, line: 2680, column: 13)
!5157 = !DILocation(line: 2680, column: 13, scope: !5156, atomGroup: 102, atomRank: 2)
!5158 = !DILocation(line: 2680, column: 13, scope: !5156, atomGroup: 102, atomRank: 1)
!5159 = !DILocation(line: 2681, column: 13, scope: !5160)
!5160 = distinct !DILexicalBlock(scope: !5156, file: !3, line: 2680, column: 48)
!5161 = !DILocation(line: 2682, column: 13, scope: !5160, atomGroup: 103, atomRank: 1)
!5162 = !DILocation(line: 2685, column: 15, scope: !5163)
!5163 = distinct !DILexicalBlock(scope: !4747, file: !3, line: 2685, column: 9)
!5164 = !DILocation(line: 2685, column: 15, scope: !5163, atomGroup: 104, atomRank: 2)
!5165 = !DILocation(line: 2685, column: 23, scope: !5163, atomGroup: 104, atomRank: 1)
!5166 = !DILocation(line: 2685, column: 27, scope: !5163)
!5167 = !DILocation(line: 2685, column: 51, scope: !5163)
!5168 = !DILocation(line: 2685, column: 51, scope: !5163, atomGroup: 105, atomRank: 2)
!5169 = !DILocation(line: 2685, column: 23, scope: !5163, atomGroup: 105, atomRank: 1)
!5170 = !DILocation(line: 2686, column: 9, scope: !5171)
!5171 = distinct !DILexicalBlock(scope: !5163, file: !3, line: 2685, column: 61)
!5172 = !DILocation(line: 2687, column: 13, scope: !5173)
!5173 = distinct !DILexicalBlock(scope: !5171, file: !3, line: 2687, column: 13)
!5174 = !DILocation(line: 2687, column: 13, scope: !5173, atomGroup: 106, atomRank: 2)
!5175 = !DILocation(line: 2687, column: 13, scope: !5173, atomGroup: 106, atomRank: 1)
!5176 = !DILocation(line: 2688, column: 13, scope: !5177)
!5177 = distinct !DILexicalBlock(scope: !5173, file: !3, line: 2687, column: 48)
!5178 = !DILocation(line: 2689, column: 13, scope: !5177, atomGroup: 107, atomRank: 1)
!5179 = !DILocation(line: 2692, column: 15, scope: !4779)
!5180 = !DILocation(line: 2692, column: 15, scope: !4779, atomGroup: 108, atomRank: 2)
!5181 = !DILocation(line: 2692, column: 27, scope: !4779, atomGroup: 108, atomRank: 1)
!5182 = !DILocation(line: 2692, column: 31, scope: !4779)
!5183 = !DILocation(line: 2692, column: 55, scope: !4779)
!5184 = !DILocation(line: 2692, column: 55, scope: !4779, atomGroup: 109, atomRank: 2)
!5185 = !DILocation(line: 2692, column: 27, scope: !4779, atomGroup: 109, atomRank: 1)
!5186 = !DILocation(line: 2693, column: 9, scope: !4778)
!5187 = !DILocation(line: 2694, column: 13, scope: !4777)
!5188 = !DILocation(line: 2694, column: 13, scope: !4777, atomGroup: 110, atomRank: 2)
!5189 = !DILocation(line: 2694, column: 13, scope: !4777, atomGroup: 110, atomRank: 1)
!5190 = !DILocation(line: 2695, column: 13, scope: !4776)
!5191 = !DILocation(line: 2699, column: 13, scope: !4776)
!5192 = !DILocation(line: 2701, column: 21, scope: !4776, atomGroup: 112, atomRank: 2)
!5193 = !DILocation(line: 2701, column: 13, scope: !4776, atomGroup: 112, atomRank: 1)
!5194 = !DILocation(line: 2718, column: 9, scope: !4777)
!5195 = !DILocation(line: 2703, column: 25, scope: !5196, atomGroup: 113, atomRank: 1)
!5196 = distinct !DILexicalBlock(scope: !4776, file: !3, line: 2701, column: 48)
!5197 = distinct !DIAssignID()
!5198 = !DILocation(line: 2705, column: 17, scope: !5196, atomGroup: 115, atomRank: 1)
!5199 = !DILocation(line: 2707, column: 25, scope: !5196, atomGroup: 116, atomRank: 1)
!5200 = distinct !DIAssignID()
!5201 = !DILocation(line: 2708, column: 17, scope: !5196)
!5202 = !DILocation(line: 2708, column: 25, scope: !5196, atomGroup: 117, atomRank: 1)
!5203 = distinct !DIAssignID()
!5204 = !DILocation(line: 2710, column: 17, scope: !5196, atomGroup: 119, atomRank: 1)
!5205 = !DILocation(line: 2713, column: 31, scope: !5206, atomGroup: 122, atomRank: 1)
!5206 = distinct !DILexicalBlock(scope: !5207, file: !3, line: 2713, column: 17)
!5207 = distinct !DILexicalBlock(scope: !5208, file: !3, line: 2712, column: 24)
!5208 = distinct !DILexicalBlock(scope: !4776, file: !3, line: 2712, column: 17)
!5209 = !DILocation(line: 2713, column: 17, scope: !5207, atomGroup: 279, atomRank: 1)
!5210 = !DILocation(line: 2714, column: 45, scope: !5211)
!5211 = distinct !DILexicalBlock(scope: !5206, file: !3, line: 2713, column: 41)
!5212 = !DILocation(line: 2714, column: 21, scope: !5211)
!5213 = !DILocation(line: 2713, column: 37, scope: !5206, atomGroup: 124, atomRank: 2)
!5214 = !DILocation(line: 2713, column: 17, scope: !5207, atomGroup: 123, atomRank: 1)
!5215 = distinct !{!5215, !5216, !5217}
!5216 = !DILocation(line: 2713, column: 17, scope: !5207)
!5217 = !DILocation(line: 2715, column: 17, scope: !5207)
!5218 = !DILocation(line: 2720, column: 15, scope: !5219)
!5219 = distinct !DILexicalBlock(scope: !4747, file: !3, line: 2720, column: 9)
!5220 = !DILocation(line: 2720, column: 15, scope: !5219, atomGroup: 127, atomRank: 2)
!5221 = !DILocation(line: 2720, column: 23, scope: !5219, atomGroup: 127, atomRank: 1)
!5222 = !DILocation(line: 2720, column: 27, scope: !5219)
!5223 = !DILocation(line: 2720, column: 51, scope: !5219)
!5224 = !DILocation(line: 2720, column: 51, scope: !5219, atomGroup: 128, atomRank: 2)
!5225 = !DILocation(line: 2720, column: 23, scope: !5219, atomGroup: 128, atomRank: 1)
!5226 = !DILocation(line: 2721, column: 9, scope: !5227)
!5227 = distinct !DILexicalBlock(scope: !5219, file: !3, line: 2720, column: 62)
!5228 = !DILocation(line: 2722, column: 13, scope: !5229)
!5229 = distinct !DILexicalBlock(scope: !5227, file: !3, line: 2722, column: 13)
!5230 = !DILocation(line: 2722, column: 13, scope: !5229, atomGroup: 129, atomRank: 2)
!5231 = !DILocation(line: 2722, column: 13, scope: !5229, atomGroup: 129, atomRank: 1)
!5232 = !DILocation(line: 2723, column: 13, scope: !5233)
!5233 = distinct !DILexicalBlock(scope: !5229, file: !3, line: 2722, column: 48)
!5234 = !DILocation(line: 2724, column: 13, scope: !5233, atomGroup: 130, atomRank: 1)
!5235 = !DILocation(line: 2727, column: 15, scope: !4786)
!5236 = !DILocation(line: 2727, column: 15, scope: !4786, atomGroup: 131, atomRank: 2)
!5237 = !DILocation(line: 2727, column: 28, scope: !4786, atomGroup: 131, atomRank: 1)
!5238 = !DILocation(line: 2727, column: 32, scope: !4786)
!5239 = !DILocation(line: 2727, column: 56, scope: !4786)
!5240 = !DILocation(line: 2727, column: 56, scope: !4786, atomGroup: 132, atomRank: 2)
!5241 = !DILocation(line: 2727, column: 28, scope: !4786, atomGroup: 132, atomRank: 1)
!5242 = !DILocation(line: 2728, column: 9, scope: !4785)
!5243 = !DILocation(line: 2729, column: 13, scope: !4784)
!5244 = !DILocation(line: 2729, column: 13, scope: !4784, atomGroup: 133, atomRank: 2)
!5245 = !DILocation(line: 2729, column: 13, scope: !4784, atomGroup: 133, atomRank: 1)
!5246 = !DILocation(line: 2730, column: 13, scope: !4783)
!5247 = !DILocation(line: 2734, column: 13, scope: !4783)
!5248 = !DILocation(line: 2736, column: 21, scope: !4783, atomGroup: 135, atomRank: 2)
!5249 = !DILocation(line: 2736, column: 13, scope: !4783, atomGroup: 135, atomRank: 1)
!5250 = !DILocation(line: 2753, column: 9, scope: !4784)
!5251 = !DILocation(line: 2738, column: 25, scope: !5252, atomGroup: 136, atomRank: 1)
!5252 = distinct !DILexicalBlock(scope: !4783, file: !3, line: 2736, column: 48)
!5253 = distinct !DIAssignID()
!5254 = !DILocation(line: 2740, column: 17, scope: !5252, atomGroup: 138, atomRank: 1)
!5255 = !DILocation(line: 2742, column: 25, scope: !5252, atomGroup: 139, atomRank: 1)
!5256 = distinct !DIAssignID()
!5257 = !DILocation(line: 2743, column: 17, scope: !5252)
!5258 = !DILocation(line: 2743, column: 25, scope: !5252, atomGroup: 140, atomRank: 1)
!5259 = distinct !DIAssignID()
!5260 = !DILocation(line: 2745, column: 17, scope: !5252, atomGroup: 142, atomRank: 1)
!5261 = !DILocation(line: 2748, column: 31, scope: !5262, atomGroup: 145, atomRank: 1)
!5262 = distinct !DILexicalBlock(scope: !5263, file: !3, line: 2748, column: 17)
!5263 = distinct !DILexicalBlock(scope: !5264, file: !3, line: 2747, column: 24)
!5264 = distinct !DILexicalBlock(scope: !4783, file: !3, line: 2747, column: 17)
!5265 = !DILocation(line: 2748, column: 17, scope: !5263, atomGroup: 281, atomRank: 1)
!5266 = !DILocation(line: 2749, column: 45, scope: !5267)
!5267 = distinct !DILexicalBlock(scope: !5262, file: !3, line: 2748, column: 41)
!5268 = !DILocation(line: 2749, column: 21, scope: !5267)
!5269 = !DILocation(line: 2748, column: 37, scope: !5262, atomGroup: 147, atomRank: 2)
!5270 = !DILocation(line: 2748, column: 17, scope: !5263, atomGroup: 146, atomRank: 1)
!5271 = distinct !{!5271, !5272, !5273}
!5272 = !DILocation(line: 2748, column: 17, scope: !5263)
!5273 = !DILocation(line: 2750, column: 17, scope: !5263)
!5274 = !DILocation(line: 2755, column: 14, scope: !4791)
!5275 = !DILocation(line: 2755, column: 14, scope: !4791, atomGroup: 150, atomRank: 2)
!5276 = !DILocation(line: 2755, column: 14, scope: !4791, atomGroup: 150, atomRank: 1)
!5277 = !DILocation(line: 0, scope: !4790)
!5278 = !DILocation(line: 2758, column: 46, scope: !4790)
!5279 = !DILocation(line: 2758, column: 53, scope: !4790)
!5280 = !DILocation(line: 2758, column: 58, scope: !4790)
!5281 = !DILocation(line: 2758, column: 17, scope: !4790, atomGroup: 152, atomRank: 2)
!5282 = !DILocation(line: 2758, column: 9, scope: !4790, atomGroup: 152, atomRank: 1)
!5283 = !DILocation(line: 2761, column: 13, scope: !5284, atomGroup: 154, atomRank: 1)
!5284 = distinct !DILexicalBlock(scope: !4790, file: !3, line: 2758, column: 64)
!5285 = !DILocation(line: 2764, column: 13, scope: !5284, atomGroup: 156, atomRank: 1)
!5286 = !DILocation(line: 2767, column: 13, scope: !5284, atomGroup: 158, atomRank: 1)
!5287 = !DILocation(line: 2770, column: 13, scope: !5284, atomGroup: 160, atomRank: 1)
!5288 = !DILocation(line: 2773, column: 13, scope: !5284, atomGroup: 162, atomRank: 1)
!5289 = !DILocation(line: 2775, column: 19, scope: !5284)
!5290 = !DILocation(line: 2775, column: 19, scope: !5284, atomGroup: 163, atomRank: 2)
!5291 = !DILocation(line: 2776, column: 13, scope: !5284, atomGroup: 164, atomRank: 1)
!5292 = !DILocation(line: 2778, column: 9, scope: !4790)
!5293 = !DILocation(line: 2779, column: 13, scope: !5294)
!5294 = distinct !DILexicalBlock(scope: !4790, file: !3, line: 2779, column: 13)
!5295 = !DILocation(line: 2779, column: 13, scope: !5294, atomGroup: 165, atomRank: 2)
!5296 = !DILocation(line: 2779, column: 13, scope: !5294, atomGroup: 165, atomRank: 1)
!5297 = !DILocation(line: 2780, column: 13, scope: !5298)
!5298 = distinct !DILexicalBlock(scope: !5294, file: !3, line: 2779, column: 48)
!5299 = !DILocation(line: 2784, column: 14, scope: !4794)
!5300 = !DILocation(line: 2784, column: 14, scope: !4794, atomGroup: 167, atomRank: 2)
!5301 = !DILocation(line: 2784, column: 14, scope: !4794, atomGroup: 167, atomRank: 1)
!5302 = !DILocation(line: 2785, column: 9, scope: !4793)
!5303 = !DILocation(line: 2791, column: 9, scope: !4793)
!5304 = !DILocation(line: 2795, column: 18, scope: !5305)
!5305 = distinct !DILexicalBlock(scope: !4793, file: !3, line: 2795, column: 13)
!5306 = !DILocation(line: 2795, column: 18, scope: !5305, atomGroup: 171, atomRank: 2)
!5307 = !DILocation(line: 2795, column: 18, scope: !5305, atomGroup: 171, atomRank: 1)
!5308 = !DILocation(line: 2798, column: 25, scope: !5309)
!5309 = distinct !DILexicalBlock(scope: !5305, file: !3, line: 2798, column: 20)
!5310 = !DILocation(line: 2798, column: 25, scope: !5309, atomGroup: 174, atomRank: 2)
!5311 = !DILocation(line: 2798, column: 25, scope: !5309, atomGroup: 174, atomRank: 1)
!5312 = !DILocation(line: 2801, column: 20, scope: !5313)
!5313 = distinct !DILexicalBlock(scope: !5309, file: !3, line: 2801, column: 20)
!5314 = !DILocation(line: 2801, column: 45, scope: !5313, atomGroup: 177, atomRank: 2)
!5315 = !DILocation(line: 2801, column: 45, scope: !5313, atomGroup: 177, atomRank: 1)
!5316 = !DILocation(line: 2806, column: 21, scope: !5317, atomGroup: 181, atomRank: 2)
!5317 = distinct !DILexicalBlock(scope: !5318, file: !3, line: 2805, column: 24)
!5318 = distinct !DILexicalBlock(scope: !4793, file: !3, line: 2805, column: 13)
!5319 = !DILocation(line: 2806, column: 13, scope: !5317, atomGroup: 181, atomRank: 1)
!5320 = !DILocation(line: 2808, column: 25, scope: !5321, atomGroup: 182, atomRank: 1)
!5321 = distinct !DILexicalBlock(scope: !5317, file: !3, line: 2806, column: 51)
!5322 = distinct !DIAssignID()
!5323 = !DILocation(line: 2809, column: 17, scope: !5321)
!5324 = !DILocation(line: 2814, column: 25, scope: !5321, atomGroup: 187, atomRank: 1)
!5325 = distinct !DIAssignID()
!5326 = !DILocation(line: 2815, column: 17, scope: !5321)
!5327 = !DILocation(line: 2818, column: 17, scope: !5321, atomGroup: 191, atomRank: 1)
!5328 = !DILocation(line: 2820, column: 25, scope: !5321, atomGroup: 192, atomRank: 1)
!5329 = distinct !DIAssignID()
!5330 = !DILocation(line: 2821, column: 17, scope: !5321)
!5331 = !DILocation(line: 2824, column: 17, scope: !5321, atomGroup: 196, atomRank: 1)
!5332 = !DILocation(line: 2826, column: 25, scope: !5321, atomGroup: 197, atomRank: 1)
!5333 = distinct !DIAssignID()
!5334 = !DILocation(line: 2827, column: 17, scope: !5321)
!5335 = !DILocation(line: 2830, column: 17, scope: !5321, atomGroup: 201, atomRank: 1)
!5336 = !DILocation(line: 2832, column: 25, scope: !5321, atomGroup: 202, atomRank: 1)
!5337 = distinct !DIAssignID()
!5338 = !DILocation(line: 2833, column: 17, scope: !5321)
!5339 = !DILocation(line: 2836, column: 17, scope: !5321, atomGroup: 206, atomRank: 1)
!5340 = !DILocation(line: 2838, column: 25, scope: !5321, atomGroup: 207, atomRank: 1)
!5341 = distinct !DIAssignID()
!5342 = !DILocation(line: 2839, column: 17, scope: !5321)
!5343 = !DILocation(line: 2841, column: 29, scope: !5321)
!5344 = !DILocation(line: 2841, column: 29, scope: !5321, atomGroup: 209, atomRank: 2)
!5345 = !DILocation(line: 2842, column: 17, scope: !5321, atomGroup: 211, atomRank: 1)
!5346 = !DILocation(line: 0, scope: !5321)
!5347 = !DILocation(line: 2845, column: 43, scope: !5348)
!5348 = distinct !DILexicalBlock(scope: !5349, file: !3, line: 2844, column: 24)
!5349 = distinct !DILexicalBlock(scope: !5317, file: !3, line: 2844, column: 17)
!5350 = !DILocation(line: 2845, column: 17, scope: !5348)
!5351 = !DILocation(line: 2846, column: 21, scope: !5352)
!5352 = distinct !DILexicalBlock(scope: !5348, file: !3, line: 2846, column: 21)
!5353 = !DILocation(line: 2846, column: 21, scope: !5352, atomGroup: 213, atomRank: 2)
!5354 = !DILocation(line: 2846, column: 21, scope: !5352, atomGroup: 213, atomRank: 1)
!5355 = !DILocation(line: 2848, column: 49, scope: !5356)
!5356 = distinct !DILexicalBlock(scope: !5357, file: !3, line: 2847, column: 45)
!5357 = distinct !DILexicalBlock(scope: !5358, file: !3, line: 2847, column: 21)
!5358 = distinct !DILexicalBlock(scope: !5352, file: !3, line: 2846, column: 57)
!5359 = !DILocation(line: 2848, column: 25, scope: !5356)
!5360 = !DILocation(line: 2847, column: 41, scope: !5357, atomGroup: 217, atomRank: 2)
!5361 = !DILocation(line: 2847, column: 35, scope: !5357, atomGroup: 215, atomRank: 1)
!5362 = !DILocation(line: 2847, column: 21, scope: !5358, atomGroup: 216, atomRank: 1)
!5363 = distinct !{!5363, !5364, !5365}
!5364 = !DILocation(line: 2847, column: 21, scope: !5358)
!5365 = !DILocation(line: 2849, column: 21, scope: !5358)
!5366 = !DILocation(line: 2854, column: 5, scope: !4794)
!5367 = !DILocation(line: 2855, column: 15, scope: !5368)
!5368 = distinct !DILexicalBlock(scope: !4747, file: !3, line: 2855, column: 9)
!5369 = !DILocation(line: 2855, column: 15, scope: !5368, atomGroup: 220, atomRank: 2)
!5370 = !DILocation(line: 2855, column: 23, scope: !5368, atomGroup: 220, atomRank: 1)
!5371 = !DILocation(line: 2855, column: 27, scope: !5368)
!5372 = !DILocation(line: 2855, column: 196, scope: !5368, atomGroup: 221, atomRank: 1)
!5373 = !DILocation(line: 2856, column: 9, scope: !5374)
!5374 = distinct !DILexicalBlock(scope: !5368, file: !3, line: 2855, column: 215)
!5375 = !DILocation(line: 2857, column: 13, scope: !5376)
!5376 = distinct !DILexicalBlock(scope: !5374, file: !3, line: 2857, column: 13)
!5377 = !DILocation(line: 2857, column: 13, scope: !5376, atomGroup: 223, atomRank: 2)
!5378 = !DILocation(line: 2857, column: 13, scope: !5376, atomGroup: 223, atomRank: 1)
!5379 = !DILocation(line: 2858, column: 13, scope: !5380)
!5380 = distinct !DILexicalBlock(scope: !5376, file: !3, line: 2857, column: 48)
!5381 = !DILocation(line: 2859, column: 13, scope: !5380, atomGroup: 224, atomRank: 1)
!5382 = !DILocation(line: 2862, column: 15, scope: !5383)
!5383 = distinct !DILexicalBlock(scope: !4747, file: !3, line: 2862, column: 9)
!5384 = !DILocation(line: 2862, column: 15, scope: !5383, atomGroup: 225, atomRank: 2)
!5385 = !DILocation(line: 2862, column: 24, scope: !5383, atomGroup: 225, atomRank: 1)
!5386 = !DILocation(line: 2862, column: 28, scope: !5383)
!5387 = !DILocation(line: 2862, column: 197, scope: !5383, atomGroup: 226, atomRank: 1)
!5388 = !DILocation(line: 2862, column: 220, scope: !5383)
!5389 = !DILocation(line: 2862, column: 244, scope: !5383)
!5390 = !DILocation(line: 2862, column: 244, scope: !5383, atomGroup: 228, atomRank: 2)
!5391 = !DILocation(line: 2862, column: 216, scope: !5383, atomGroup: 228, atomRank: 1)
!5392 = !DILocation(line: 2863, column: 9, scope: !5393)
!5393 = distinct !DILexicalBlock(scope: !5383, file: !3, line: 2862, column: 256)
!5394 = !DILocation(line: 2864, column: 13, scope: !5395)
!5395 = distinct !DILexicalBlock(scope: !5393, file: !3, line: 2864, column: 13)
!5396 = !DILocation(line: 2864, column: 13, scope: !5395, atomGroup: 229, atomRank: 2)
!5397 = !DILocation(line: 2864, column: 13, scope: !5395, atomGroup: 229, atomRank: 1)
!5398 = !DILocation(line: 2865, column: 13, scope: !5399)
!5399 = distinct !DILexicalBlock(scope: !5395, file: !3, line: 2864, column: 48)
!5400 = !DILocation(line: 2866, column: 13, scope: !5399, atomGroup: 230, atomRank: 1)
!5401 = !DILocation(line: 2869, column: 15, scope: !5402)
!5402 = distinct !DILexicalBlock(scope: !4747, file: !3, line: 2869, column: 9)
!5403 = !DILocation(line: 2869, column: 15, scope: !5402, atomGroup: 231, atomRank: 2)
!5404 = !DILocation(line: 2869, column: 26, scope: !5402, atomGroup: 231, atomRank: 1)
!5405 = !DILocation(line: 2869, column: 34, scope: !5402)
!5406 = !DILocation(line: 2869, column: 48, scope: !5402)
!5407 = !DILocation(line: 2869, column: 41, scope: !5402, atomGroup: 232, atomRank: 2)
!5408 = !DILocation(line: 2869, column: 55, scope: !5402, atomGroup: 232, atomRank: 1)
!5409 = !DILocation(line: 2869, column: 58, scope: !5402)
!5410 = !DILocation(line: 2869, column: 58, scope: !5402, atomGroup: 233, atomRank: 2)
!5411 = !DILocation(line: 2869, column: 55, scope: !5402, atomGroup: 233, atomRank: 1)
!5412 = !DILocation(line: 2870, column: 9, scope: !5413)
!5413 = distinct !DILexicalBlock(scope: !5402, file: !3, line: 2869, column: 86)
!5414 = !DILocation(line: 2871, column: 13, scope: !5415)
!5415 = distinct !DILexicalBlock(scope: !5413, file: !3, line: 2871, column: 13)
!5416 = !DILocation(line: 2871, column: 13, scope: !5415, atomGroup: 234, atomRank: 2)
!5417 = !DILocation(line: 2871, column: 13, scope: !5415, atomGroup: 234, atomRank: 1)
!5418 = !DILocation(line: 2872, column: 13, scope: !5419)
!5419 = distinct !DILexicalBlock(scope: !5415, file: !3, line: 2871, column: 48)
!5420 = !DILocation(line: 2873, column: 13, scope: !5419, atomGroup: 235, atomRank: 1)
!5421 = !DILocation(line: 2876, column: 14, scope: !4801)
!5422 = !DILocation(line: 2876, column: 14, scope: !4801, atomGroup: 236, atomRank: 2)
!5423 = !DILocation(line: 2876, column: 14, scope: !4801, atomGroup: 236, atomRank: 1)
!5424 = !DILocation(line: 2877, column: 19, scope: !4800, atomGroup: 237, atomRank: 2)
!5425 = !DILocation(line: 0, scope: !4800)
!5426 = !DILocation(line: 2879, column: 17, scope: !5427, atomGroup: 238, atomRank: 2)
!5427 = distinct !DILexicalBlock(scope: !4800, file: !3, line: 2879, column: 13)
!5428 = !DILocation(line: 2879, column: 17, scope: !5427, atomGroup: 238, atomRank: 1)
!5429 = !DILocation(line: 2882, column: 18, scope: !5430)
!5430 = distinct !DILexicalBlock(scope: !4800, file: !3, line: 2882, column: 13)
!5431 = !DILocation(line: 2882, column: 32, scope: !5430)
!5432 = !DILocation(line: 2882, column: 25, scope: !5430, atomGroup: 240, atomRank: 2)
!5433 = !DILocation(line: 2882, column: 25, scope: !5430, atomGroup: 240, atomRank: 1)
!5434 = !DILocation(line: 2883, column: 17, scope: !5435)
!5435 = distinct !DILexicalBlock(scope: !5436, file: !3, line: 2883, column: 17)
!5436 = distinct !DILexicalBlock(scope: !5430, file: !3, line: 2882, column: 40)
!5437 = !DILocation(line: 2883, column: 41, scope: !5435)
!5438 = !DILocation(line: 2883, column: 41, scope: !5435, atomGroup: 241, atomRank: 2)
!5439 = !DILocation(line: 2883, column: 41, scope: !5435, atomGroup: 241, atomRank: 1)
!5440 = !DILocation(line: 2884, column: 17, scope: !5441)
!5441 = distinct !DILexicalBlock(scope: !5435, file: !3, line: 2883, column: 51)
!5442 = !DILocation(line: 2885, column: 21, scope: !5443)
!5443 = distinct !DILexicalBlock(scope: !5441, file: !3, line: 2885, column: 21)
!5444 = !DILocation(line: 2885, column: 21, scope: !5443, atomGroup: 242, atomRank: 2)
!5445 = !DILocation(line: 2885, column: 21, scope: !5443, atomGroup: 242, atomRank: 1)
!5446 = !DILocation(line: 2886, column: 21, scope: !5447)
!5447 = distinct !DILexicalBlock(scope: !5443, file: !3, line: 2885, column: 56)
!5448 = !DILocation(line: 2887, column: 21, scope: !5447, atomGroup: 243, atomRank: 1)
!5449 = !DILocation(line: 2889, column: 21, scope: !5450)
!5450 = distinct !DILexicalBlock(scope: !5441, file: !3, line: 2889, column: 21)
!5451 = !DILocation(line: 2889, column: 21, scope: !5450, atomGroup: 244, atomRank: 2)
!5452 = !DILocation(line: 2889, column: 21, scope: !5450, atomGroup: 244, atomRank: 1)
!5453 = !DILocation(line: 2890, column: 21, scope: !5454)
!5454 = distinct !DILexicalBlock(scope: !5450, file: !3, line: 2889, column: 56)
!5455 = !DILocation(line: 2891, column: 21, scope: !5454, atomGroup: 245, atomRank: 1)
!5456 = !DILocation(line: 2893, column: 21, scope: !5457)
!5457 = distinct !DILexicalBlock(scope: !5441, file: !3, line: 2893, column: 21)
!5458 = !DILocation(line: 2893, column: 21, scope: !5457, atomGroup: 246, atomRank: 2)
!5459 = !DILocation(line: 2893, column: 21, scope: !5457, atomGroup: 246, atomRank: 1)
!5460 = !DILocation(line: 2894, column: 21, scope: !5461)
!5461 = distinct !DILexicalBlock(scope: !5457, file: !3, line: 2893, column: 56)
!5462 = !DILocation(line: 2895, column: 21, scope: !5461, atomGroup: 247, atomRank: 1)
!5463 = !DILocation(line: 2897, column: 21, scope: !5464)
!5464 = distinct !DILexicalBlock(scope: !5441, file: !3, line: 2897, column: 21)
!5465 = !DILocation(line: 2897, column: 21, scope: !5464, atomGroup: 248, atomRank: 2)
!5466 = !DILocation(line: 2897, column: 21, scope: !5464, atomGroup: 248, atomRank: 1)
!5467 = !DILocation(line: 2898, column: 21, scope: !5468)
!5468 = distinct !DILexicalBlock(scope: !5464, file: !3, line: 2897, column: 56)
!5469 = !DILocation(line: 2899, column: 21, scope: !5468, atomGroup: 249, atomRank: 1)
!5470 = !DILocation(line: 2902, column: 21, scope: !5471)
!5471 = distinct !DILexicalBlock(scope: !5430, file: !3, line: 2902, column: 20)
!5472 = !DILocation(line: 2902, column: 45, scope: !5471)
!5473 = !DILocation(line: 2902, column: 45, scope: !5471, atomGroup: 250, atomRank: 2)
!5474 = !DILocation(line: 2902, column: 55, scope: !5471, atomGroup: 250, atomRank: 1)
!5475 = !DILocation(line: 2902, column: 59, scope: !5471)
!5476 = !DILocation(line: 2902, column: 59, scope: !5471, atomGroup: 251, atomRank: 2)
!5477 = !DILocation(line: 2902, column: 55, scope: !5471, atomGroup: 251, atomRank: 1)
!5478 = !DILocation(line: 2903, column: 19, scope: !5479, atomGroup: 252, atomRank: 2)
!5479 = distinct !DILexicalBlock(scope: !5471, file: !3, line: 2902, column: 89)
!5480 = !DILocation(line: 2904, column: 21, scope: !5481, atomGroup: 253, atomRank: 2)
!5481 = distinct !DILexicalBlock(scope: !5479, file: !3, line: 2904, column: 17)
!5482 = !DILocation(line: 2904, column: 21, scope: !5481, atomGroup: 253, atomRank: 1)
!5483 = !DILocation(line: 2909, column: 15, scope: !5484)
!5484 = distinct !DILexicalBlock(scope: !4747, file: !3, line: 2909, column: 9)
!5485 = !DILocation(line: 2909, column: 15, scope: !5484, atomGroup: 255, atomRank: 2)
!5486 = !DILocation(line: 2909, column: 24, scope: !5484, atomGroup: 255, atomRank: 1)
!5487 = !DILocation(line: 2909, column: 27, scope: !5484)
!5488 = !DILocation(line: 2909, column: 27, scope: !5484, atomGroup: 256, atomRank: 2)
!5489 = !DILocation(line: 2909, column: 24, scope: !5484, atomGroup: 256, atomRank: 1)
!5490 = !DILocation(line: 2910, column: 9, scope: !5491)
!5491 = distinct !DILexicalBlock(scope: !5484, file: !3, line: 2909, column: 62)
!5492 = !DILocation(line: 2911, column: 9, scope: !5491, atomGroup: 257, atomRank: 1)
!5493 = !DILocation(line: 2913, column: 15, scope: !5494)
!5494 = distinct !DILexicalBlock(scope: !4747, file: !3, line: 2913, column: 9)
!5495 = !DILocation(line: 2913, column: 15, scope: !5494, atomGroup: 258, atomRank: 2)
!5496 = !DILocation(line: 2913, column: 25, scope: !5494, atomGroup: 258, atomRank: 1)
!5497 = !DILocation(line: 2913, column: 28, scope: !5494)
!5498 = !DILocation(line: 2913, column: 28, scope: !5494, atomGroup: 259, atomRank: 2)
!5499 = !DILocation(line: 2913, column: 25, scope: !5494, atomGroup: 259, atomRank: 1)
!5500 = !DILocation(line: 2914, column: 9, scope: !5501)
!5501 = distinct !DILexicalBlock(scope: !5494, file: !3, line: 2913, column: 63)
!5502 = !DILocation(line: 2915, column: 9, scope: !5501, atomGroup: 260, atomRank: 1)
!5503 = !DILocation(line: 2917, column: 15, scope: !5504)
!5504 = distinct !DILexicalBlock(scope: !4747, file: !3, line: 2917, column: 9)
!5505 = !DILocation(line: 2917, column: 15, scope: !5504, atomGroup: 261, atomRank: 2)
!5506 = !DILocation(line: 2917, column: 24, scope: !5504, atomGroup: 261, atomRank: 1)
!5507 = !DILocation(line: 2917, column: 27, scope: !5504)
!5508 = !DILocation(line: 2917, column: 27, scope: !5504, atomGroup: 262, atomRank: 2)
!5509 = !DILocation(line: 2917, column: 24, scope: !5504, atomGroup: 262, atomRank: 1)
!5510 = !DILocation(line: 2918, column: 13, scope: !5511)
!5511 = distinct !DILexicalBlock(scope: !5512, file: !3, line: 2918, column: 13)
!5512 = distinct !DILexicalBlock(scope: !5504, file: !3, line: 2917, column: 62)
!5513 = !DILocation(line: 2918, column: 39, scope: !5511, atomGroup: 263, atomRank: 2)
!5514 = !DILocation(line: 2918, column: 39, scope: !5511, atomGroup: 263, atomRank: 1)
!5515 = !DILocation(line: 2919, column: 13, scope: !5516)
!5516 = distinct !DILexicalBlock(scope: !5511, file: !3, line: 2918, column: 45)
!5517 = !DILocation(line: 2920, column: 13, scope: !5516, atomGroup: 264, atomRank: 1)
!5518 = !DILocation(line: 2922, column: 9, scope: !5512)
!5519 = !DILocation(line: 2923, column: 9, scope: !5512, atomGroup: 265, atomRank: 1)
!5520 = !DILocation(line: 2926, column: 1, scope: !4747, atomGroup: 267, atomRank: 1)
!5521 = !DISubprogram(name: "BtlKiBlast_GetKiCostOf", scope: !3, file: !3, line: 1605, type: !235, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5522 = !DISubprogram(name: "BtlParam_GetCount80", scope: !3, file: !3, line: 1599, type: !226, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5523 = !DISubprogram(name: "BtlMove_CanFireBlast", scope: !3, file: !3, line: 1545, type: !5524, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5524 = !DISubroutineType(types: !5525)
!5525 = !{!6, !134, !6, !5526}
!5526 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 64)
!5527 = !DISubprogram(name: "memset", scope: !3, file: !3, line: 1490, type: !5528, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5528 = !DISubroutineType(types: !5529)
!5529 = !{!2025, !2025, !6, !6}
!5530 = !DISubprogram(name: "BtlParam_GetUnk8A", scope: !3, file: !3, line: 1602, type: !235, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5531 = !DISubprogram(name: "BtlParam_GetUnk84", scope: !3, file: !3, line: 1600, type: !235, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5532 = distinct !DISubprogram(name: "BtlDecide_QueueAttack", scope: !3, file: !3, line: 2933, type: !235, scopeLine: 2933, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !111, retainedNodes: !5533, keyInstructions: true)
!5533 = !{!5534, !5535, !5536, !5538, !5539, !5556, !5557, !5558, !5559, !5560, !5561, !5564, !5565, !5567, !5568, !5570, !5571, !5573, !5574, !5576, !5577, !5579, !5580, !5581, !5583, !5584, !5586, !5587, !5589, !5590, !5592, !5593, !5595, !5596, !5598, !5599, !5601, !5602, !5604, !5605, !5607, !5608}
!5534 = !DILocalVariable(name: "chr", arg: 1, scope: !5532, file: !3, line: 2933, type: !134)
!5535 = !DILocalVariable(name: "id", arg: 2, scope: !5532, file: !3, line: 2933, type: !6)
!5536 = !DILocalVariable(name: "list", scope: !5532, file: !3, line: 2934, type: !5537)
!5537 = !DICompositeType(tag: DW_TAG_array_type, baseType: !6, size: 256, elements: !42)
!5538 = !DILocalVariable(name: "queued", scope: !5532, file: !3, line: 2935, type: !6)
!5539 = !DILocalVariable(name: "rec", scope: !5532, file: !3, line: 2936, type: !5540)
!5540 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5541, size: 32)
!5541 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlActIAttackRec", file: !136, line: 244, baseType: !5542)
!5542 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlActIAttackRec", file: !136, line: 236, size: 192, elements: !5543)
!5543 = !{!5544, !5545, !5548, !5549, !5550, !5551, !5552}
!5544 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !5542, file: !136, line: 237, baseType: !20, size: 8)
!5545 = !DIDerivedType(tag: DW_TAG_member, name: "leadIn", scope: !5542, file: !136, line: 238, baseType: !5546, size: 8, offset: 8)
!5546 = !DIDerivedType(tag: DW_TAG_typedef, name: "s8", file: !7, line: 13, baseType: !5547)
!5547 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!5548 = !DIDerivedType(tag: DW_TAG_member, name: "inputKind", scope: !5542, file: !136, line: 239, baseType: !5546, size: 8, offset: 16)
!5549 = !DIDerivedType(tag: DW_TAG_member, name: "unk3", scope: !5542, file: !136, line: 240, baseType: !20, size: 8, offset: 24)
!5550 = !DIDerivedType(tag: DW_TAG_member, name: "parts", scope: !5542, file: !136, line: 241, baseType: !5546, size: 8, offset: 32)
!5551 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !5542, file: !136, line: 242, baseType: !5546, size: 8, offset: 40)
!5552 = !DIDerivedType(tag: DW_TAG_member, name: "unk6", scope: !5542, file: !136, line: 243, baseType: !5553, size: 144, offset: 48)
!5553 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 144, elements: !5554)
!5554 = !{!5555}
!5555 = !DISubrange(count: 18)
!5556 = !DILocalVariable(name: "idx", scope: !5532, file: !3, line: 2937, type: !6)
!5557 = !DILocalVariable(name: "n", scope: !5532, file: !3, line: 2938, type: !6)
!5558 = !DILocalVariable(name: "ok", scope: !5532, file: !3, line: 2939, type: !6)
!5559 = !DILocalVariable(name: "i", scope: !5532, file: !3, line: 2940, type: !6)
!5560 = !DILocalVariable(name: "input", scope: !5532, file: !3, line: 2941, type: !6)
!5561 = !DILocalVariable(name: "__r2l140", scope: !5562, file: !3, line: 3041, type: !6)
!5562 = distinct !DILexicalBlock(scope: !5563, file: !3, line: 3041, column: 10)
!5563 = distinct !DILexicalBlock(scope: !5532, file: !3, line: 3037, column: 26)
!5564 = !DILocalVariable(name: "__r2l141", scope: !5562, file: !3, line: 3041, type: !134)
!5565 = !DILocalVariable(name: "__r2l142", scope: !5566, file: !3, line: 3044, type: !6)
!5566 = distinct !DILexicalBlock(scope: !5563, file: !3, line: 3044, column: 10)
!5567 = !DILocalVariable(name: "__r2l143", scope: !5566, file: !3, line: 3044, type: !134)
!5568 = !DILocalVariable(name: "__r2l144", scope: !5569, file: !3, line: 3045, type: !6)
!5569 = distinct !DILexicalBlock(scope: !5563, file: !3, line: 3045, column: 10)
!5570 = !DILocalVariable(name: "__r2l145", scope: !5569, file: !3, line: 3045, type: !134)
!5571 = !DILocalVariable(name: "__r2l146", scope: !5572, file: !3, line: 3048, type: !6)
!5572 = distinct !DILexicalBlock(scope: !5563, file: !3, line: 3048, column: 10)
!5573 = !DILocalVariable(name: "__r2l147", scope: !5572, file: !3, line: 3048, type: !134)
!5574 = !DILocalVariable(name: "__r2l148", scope: !5575, file: !3, line: 3049, type: !6)
!5575 = distinct !DILexicalBlock(scope: !5563, file: !3, line: 3049, column: 10)
!5576 = !DILocalVariable(name: "__r2l149", scope: !5575, file: !3, line: 3049, type: !134)
!5577 = !DILocalVariable(name: "__r2l150", scope: !5578, file: !3, line: 3052, type: !8)
!5578 = distinct !DILexicalBlock(scope: !5563, file: !3, line: 3052, column: 10)
!5579 = !DILocalVariable(name: "__r2l151", scope: !5578, file: !3, line: 3052, type: !6)
!5580 = !DILocalVariable(name: "__r2l152", scope: !5578, file: !3, line: 3052, type: !134)
!5581 = !DILocalVariable(name: "__r2l153", scope: !5582, file: !3, line: 3055, type: !6)
!5582 = distinct !DILexicalBlock(scope: !5563, file: !3, line: 3055, column: 10)
!5583 = !DILocalVariable(name: "__r2l154", scope: !5582, file: !3, line: 3055, type: !134)
!5584 = !DILocalVariable(name: "__r2l155", scope: !5585, file: !3, line: 3056, type: !6)
!5585 = distinct !DILexicalBlock(scope: !5563, file: !3, line: 3056, column: 10)
!5586 = !DILocalVariable(name: "__r2l156", scope: !5585, file: !3, line: 3056, type: !134)
!5587 = !DILocalVariable(name: "__r2l157", scope: !5588, file: !3, line: 3059, type: !6)
!5588 = distinct !DILexicalBlock(scope: !5563, file: !3, line: 3059, column: 10)
!5589 = !DILocalVariable(name: "__r2l158", scope: !5588, file: !3, line: 3059, type: !134)
!5590 = !DILocalVariable(name: "__r2l159", scope: !5591, file: !3, line: 3062, type: !6)
!5591 = distinct !DILexicalBlock(scope: !5563, file: !3, line: 3062, column: 10)
!5592 = !DILocalVariable(name: "__r2l160", scope: !5591, file: !3, line: 3062, type: !134)
!5593 = !DILocalVariable(name: "__r2l161", scope: !5594, file: !3, line: 3065, type: !6)
!5594 = distinct !DILexicalBlock(scope: !5563, file: !3, line: 3065, column: 10)
!5595 = !DILocalVariable(name: "__r2l162", scope: !5594, file: !3, line: 3065, type: !134)
!5596 = !DILocalVariable(name: "__r2l163", scope: !5597, file: !3, line: 3066, type: !6)
!5597 = distinct !DILexicalBlock(scope: !5563, file: !3, line: 3066, column: 10)
!5598 = !DILocalVariable(name: "__r2l164", scope: !5597, file: !3, line: 3066, type: !134)
!5599 = !DILocalVariable(name: "__r2l165", scope: !5600, file: !3, line: 3069, type: !6)
!5600 = distinct !DILexicalBlock(scope: !5563, file: !3, line: 3069, column: 10)
!5601 = !DILocalVariable(name: "__r2l166", scope: !5600, file: !3, line: 3069, type: !134)
!5602 = !DILocalVariable(name: "__r2l167", scope: !5603, file: !3, line: 3070, type: !6)
!5603 = distinct !DILexicalBlock(scope: !5563, file: !3, line: 3070, column: 10)
!5604 = !DILocalVariable(name: "__r2l168", scope: !5603, file: !3, line: 3070, type: !134)
!5605 = !DILocalVariable(name: "__r2l169", scope: !5606, file: !3, line: 3073, type: !6)
!5606 = distinct !DILexicalBlock(scope: !5532, file: !3, line: 3073, column: 6)
!5607 = !DILocalVariable(name: "__r2l170", scope: !5606, file: !3, line: 3073, type: !6)
!5608 = !DILocalVariable(name: "__r2l171", scope: !5606, file: !3, line: 3073, type: !134)
!5609 = distinct !DIAssignID()
!5610 = !DILocation(line: 0, scope: !5532)
!5611 = !DILocation(line: 2934, column: 5, scope: !5532)
!5612 = !DILocation(line: 2943, column: 10, scope: !5613)
!5613 = distinct !DILexicalBlock(scope: !5532, file: !3, line: 2943, column: 9)
!5614 = !DILocation(line: 2943, column: 10, scope: !5613, atomGroup: 2, atomRank: 2)
!5615 = !DILocation(line: 2943, column: 9, scope: !5613, atomGroup: 2, atomRank: 1)
!5616 = !DILocation(line: 2946, column: 14, scope: !5532, atomGroup: 4, atomRank: 2)
!5617 = !DILocation(line: 2947, column: 12, scope: !5532)
!5618 = !DILocation(line: 2947, column: 23, scope: !5532)
!5619 = !DILocation(line: 2947, column: 12, scope: !5532, atomGroup: 5, atomRank: 2)
!5620 = !DILocation(line: 2948, column: 10, scope: !5621)
!5621 = distinct !DILexicalBlock(scope: !5532, file: !3, line: 2948, column: 9)
!5622 = !DILocation(line: 2948, column: 10, scope: !5621, atomGroup: 6, atomRank: 2)
!5623 = !DILocation(line: 2948, column: 9, scope: !5621, atomGroup: 6, atomRank: 1)
!5624 = !DILocation(line: 2953, column: 18, scope: !5532)
!5625 = !DILocation(line: 2953, column: 18, scope: !5532, atomGroup: 10, atomRank: 3)
!5626 = !DILocation(line: 2953, column: 5, scope: !5532, atomGroup: 10, atomRank: 1)
!5627 = !DILocation(line: 2958, column: 17, scope: !5628, atomGroup: 13, atomRank: 1)
!5628 = distinct !DILexicalBlock(scope: !5532, file: !3, line: 2953, column: 24)
!5629 = distinct !DIAssignID()
!5630 = !DILocation(line: 2960, column: 9, scope: !5628, atomGroup: 15, atomRank: 1)
!5631 = !DILocation(line: 2962, column: 17, scope: !5628, atomGroup: 16, atomRank: 1)
!5632 = distinct !DIAssignID()
!5633 = !DILocation(line: 2964, column: 9, scope: !5628, atomGroup: 18, atomRank: 1)
!5634 = !DILocation(line: 2966, column: 17, scope: !5628, atomGroup: 19, atomRank: 1)
!5635 = distinct !DIAssignID()
!5636 = !DILocation(line: 2968, column: 9, scope: !5628, atomGroup: 21, atomRank: 1)
!5637 = !DILocation(line: 2970, column: 17, scope: !5628, atomGroup: 22, atomRank: 1)
!5638 = distinct !DIAssignID()
!5639 = !DILocation(line: 2972, column: 9, scope: !5628, atomGroup: 24, atomRank: 1)
!5640 = !DILocation(line: 2974, column: 17, scope: !5628, atomGroup: 25, atomRank: 1)
!5641 = distinct !DIAssignID()
!5642 = !DILocation(line: 2976, column: 9, scope: !5628, atomGroup: 27, atomRank: 1)
!5643 = !DILocation(line: 2978, column: 17, scope: !5628, atomGroup: 28, atomRank: 1)
!5644 = distinct !DIAssignID()
!5645 = !DILocation(line: 2980, column: 9, scope: !5628, atomGroup: 30, atomRank: 1)
!5646 = !DILocation(line: 2982, column: 17, scope: !5628, atomGroup: 31, atomRank: 1)
!5647 = distinct !DIAssignID()
!5648 = !DILocation(line: 2983, column: 9, scope: !5628)
!5649 = !DILocation(line: 2983, column: 17, scope: !5628, atomGroup: 32, atomRank: 1)
!5650 = distinct !DIAssignID()
!5651 = !DILocation(line: 2985, column: 9, scope: !5628, atomGroup: 34, atomRank: 1)
!5652 = !DILocation(line: 2987, column: 17, scope: !5628, atomGroup: 35, atomRank: 1)
!5653 = distinct !DIAssignID()
!5654 = !DILocation(line: 2989, column: 9, scope: !5628, atomGroup: 37, atomRank: 1)
!5655 = !DILocation(line: 2991, column: 18, scope: !5656)
!5656 = distinct !DILexicalBlock(scope: !5532, file: !3, line: 2991, column: 9)
!5657 = !DILocation(line: 2991, column: 18, scope: !5656, atomGroup: 39, atomRank: 2)
!5658 = !DILocation(line: 2991, column: 15, scope: !5656, atomGroup: 39, atomRank: 1)
!5659 = !DILocation(line: 2994, column: 25, scope: !5660, atomGroup: 47, atomRank: 2)
!5660 = distinct !DILexicalBlock(scope: !5532, file: !3, line: 2994, column: 5)
!5661 = !DILocation(line: 2994, column: 19, scope: !5660, atomGroup: 42, atomRank: 1)
!5662 = !DILocation(line: 2994, column: 5, scope: !5532, atomGroup: 43, atomRank: 1)
!5663 = distinct !{!5663, !5664, !5665}
!5664 = !DILocation(line: 2994, column: 5, scope: !5532)
!5665 = !DILocation(line: 2999, column: 5, scope: !5532)
!5666 = !DILocation(line: 2995, column: 13, scope: !5667)
!5667 = distinct !DILexicalBlock(scope: !5668, file: !3, line: 2995, column: 13)
!5668 = distinct !DILexicalBlock(scope: !5660, file: !3, line: 2994, column: 29)
!5669 = !DILocation(line: 2995, column: 173, scope: !5667)
!5670 = !DILocation(line: 2995, column: 170, scope: !5667, atomGroup: 44, atomRank: 2)
!5671 = !DILocation(line: 2995, column: 170, scope: !5667, atomGroup: 44, atomRank: 1)
!5672 = !DILocation(line: 3003, column: 5, scope: !5532)
!5673 = !DILocation(line: 3005, column: 18, scope: !5532)
!5674 = !DILocation(line: 3005, column: 18, scope: !5532, atomGroup: 52, atomRank: 3)
!5675 = !DILocation(line: 3005, column: 5, scope: !5532, atomGroup: 52, atomRank: 1)
!5676 = !DILocation(line: 3034, column: 24, scope: !5677)
!5677 = distinct !DILexicalBlock(scope: !5532, file: !3, line: 3034, column: 9)
!5678 = !DILocation(line: 3034, column: 24, scope: !5677, atomGroup: 72, atomRank: 2)
!5679 = !DILocation(line: 3034, column: 20, scope: !5677, atomGroup: 72, atomRank: 1)
!5680 = !DILocation(line: 3037, column: 18, scope: !5532)
!5681 = !DILocation(line: 3037, column: 18, scope: !5532, atomGroup: 74, atomRank: 3)
!5682 = !DILocation(line: 3037, column: 5, scope: !5532, atomGroup: 74, atomRank: 1)
!5683 = !DILocation(line: 0, scope: !5562)
!5684 = !DILocation(line: 3041, column: 77, scope: !5562)
!5685 = !DILocation(line: 3042, column: 9, scope: !5563, atomGroup: 78, atomRank: 1)
!5686 = !DILocation(line: 0, scope: !5566)
!5687 = !DILocation(line: 3044, column: 77, scope: !5566)
!5688 = !DILocation(line: 0, scope: !5569)
!5689 = !DILocation(line: 3045, column: 77, scope: !5569)
!5690 = !DILocation(line: 3046, column: 9, scope: !5563, atomGroup: 85, atomRank: 1)
!5691 = !DILocation(line: 0, scope: !5572)
!5692 = !DILocation(line: 3048, column: 77, scope: !5572)
!5693 = !DILocation(line: 0, scope: !5575)
!5694 = !DILocation(line: 3049, column: 77, scope: !5575)
!5695 = !DILocation(line: 3050, column: 9, scope: !5563, atomGroup: 92, atomRank: 1)
!5696 = !DILocation(line: 3052, column: 36, scope: !5578)
!5697 = !DILocation(line: 3052, column: 36, scope: !5578, atomGroup: 93, atomRank: 2)
!5698 = !DILocation(line: 0, scope: !5578)
!5699 = !DILocation(line: 3052, column: 137, scope: !5578)
!5700 = !DILocation(line: 3053, column: 9, scope: !5563, atomGroup: 97, atomRank: 1)
!5701 = !DILocation(line: 0, scope: !5582)
!5702 = !DILocation(line: 3055, column: 77, scope: !5582)
!5703 = !DILocation(line: 0, scope: !5585)
!5704 = !DILocation(line: 3056, column: 77, scope: !5585)
!5705 = !DILocation(line: 3057, column: 9, scope: !5563, atomGroup: 104, atomRank: 1)
!5706 = !DILocation(line: 0, scope: !5588)
!5707 = !DILocation(line: 3059, column: 77, scope: !5588)
!5708 = !DILocation(line: 3060, column: 9, scope: !5563, atomGroup: 108, atomRank: 1)
!5709 = !DILocation(line: 0, scope: !5591)
!5710 = !DILocation(line: 3062, column: 77, scope: !5591)
!5711 = !DILocation(line: 3063, column: 9, scope: !5563, atomGroup: 112, atomRank: 1)
!5712 = !DILocation(line: 0, scope: !5594)
!5713 = !DILocation(line: 3065, column: 77, scope: !5594)
!5714 = !DILocation(line: 0, scope: !5597)
!5715 = !DILocation(line: 3066, column: 77, scope: !5597)
!5716 = !DILocation(line: 3067, column: 9, scope: !5563, atomGroup: 119, atomRank: 1)
!5717 = !DILocation(line: 0, scope: !5600)
!5718 = !DILocation(line: 3069, column: 77, scope: !5600)
!5719 = !DILocation(line: 0, scope: !5603)
!5720 = !DILocation(line: 3070, column: 77, scope: !5603)
!5721 = !DILocation(line: 3071, column: 9, scope: !5563, atomGroup: 126, atomRank: 1)
!5722 = !DILocation(line: 0, scope: !5606)
!5723 = !DILocation(line: 3073, column: 67, scope: !5606, atomGroup: 129, atomRank: 2)
!5724 = !DILocation(line: 3073, column: 102, scope: !5606)
!5725 = !DILocation(line: 3074, column: 5, scope: !5532)
!5726 = !DILocation(line: 3075, column: 5, scope: !5532, atomGroup: 131, atomRank: 1)
!5727 = !DILocation(line: 3076, column: 1, scope: !5532)
!5728 = !DILocation(line: 3076, column: 1, scope: !5532, atomGroup: 132, atomRank: 1)
!5729 = !DISubprogram(name: "BtlParam_GetFlags3", scope: !3, file: !3, line: 1596, type: !226, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5730 = !DISubprogram(name: "BtlChar_TestMemberUnk70", scope: !3, file: !3, line: 1499, type: !226, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5731 = !DISubprogram(name: "BtlAct_QueueComboFinish", scope: !3, file: !3, line: 1623, type: !226, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5732 = !DISubprogram(name: "BtlParam_GetUnk88", scope: !3, file: !3, line: 1601, type: !235, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5733 = !DISubprogram(name: "BtlAct_IsAttackId", scope: !3, file: !3, line: 1554, type: !497, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5734 = !DISubprogram(name: "BtlAct_TestAttackSkill", scope: !3, file: !3, line: 1555, type: !235, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5735 = !DISubprogram(name: "BtlChar_IsFlagRaised", scope: !3, file: !3, line: 1503, type: !235, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5736 = !DISubprogram(name: "BtlAct_PrepareAttack", scope: !3, file: !3, line: 1556, type: !220, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5737 = !DISubprogram(name: "Port_DefuseReady", scope: !3, file: !3, line: 665, type: !483, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5738 = !DISubprogram(name: "Port_DefuseHoldCamera", scope: !3, file: !3, line: 666, type: !559, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
